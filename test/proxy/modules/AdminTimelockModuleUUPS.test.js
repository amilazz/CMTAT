const { expect } = require('chai')
const { time } = require('@nomicfoundation/hardhat-network-helpers')
const { upgrades, ethers } = require('hardhat')
const AdminTimelockModuleCommon = require('../../common/AdminTimelockModuleCommon')
const {
  deployCMTATUUPSProxy,
  fixture,
  loadFixture
} = require('../../deploymentUtils')

describe('Proxy UUPS - AdminTimelockModule', function () {
  const DELAY = 3600

  beforeEach(async function () {
    Object.assign(this, await loadFixture(fixture))
    this.cmtat = await deployCMTATUUPSProxy(
      this._.address,
      this.admin.address,
      this.deployerAddress.address
    )
  })

  AdminTimelockModuleCommon()

  it('testUpgradeNeedsScheduleAndDelayWhenTimelockIsActivated', async function () {
    const NewImplementationFactory = await ethers.getContractFactory(
      'CMTAT_PROXY_TEST_UUPS'
    )
    const newImplementation = await NewImplementationFactory.deploy(
      this._.address
    )
    await newImplementation.waitForDeployment()

    const newImplementationAddress = await newImplementation.getAddress()
    const callData = this.cmtat.interface.encodeFunctionData('upgradeToAndCall', [
      newImplementationAddress,
      '0x'
    ])

    await this.cmtat.connect(this.admin).scheduleAdminAction(callData)

    await expect(
      this.cmtat
        .connect(this.admin)
        .upgradeToAndCall(newImplementationAddress, '0x')
    ).to.be.revertedWithCustomError(
      this.cmtat,
      'CMTAT_AdminTimelockModule_ActionNotExecutable'
    )

    await time.increase(DELAY)
    await this.cmtat
      .connect(this.admin)
      .upgradeToAndCall(newImplementationAddress, '0x')

    const implementationAddress = await upgrades.erc1967.getImplementationAddress(
      this.cmtat.target
    )
    expect(implementationAddress).to.equal(newImplementationAddress)
  })
})
