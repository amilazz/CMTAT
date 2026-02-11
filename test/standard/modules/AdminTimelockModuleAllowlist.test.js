const { expect } = require('chai')
const { time } = require('@nomicfoundation/hardhat-network-helpers')
const {
  deployCMTATAllowlistStandalone,
  fixture,
  loadFixture
} = require('../../deploymentUtils')

describe('Standard - AdminTimelockModuleAllowlist', function () {
  const DELAY = 3600

  beforeEach(async function () {
    Object.assign(this, await loadFixture(fixture))
    this.cmtat = await deployCMTATAllowlistStandalone(
      this._.address,
      this.admin.address,
      this.deployerAddress.address
    )
  })

  it('testAdminTimelockUsesMsgDataPathOnAllowlistDeployment', async function () {
    const NEW_NAME = 'Allowlist Timelock Name'
    const callData = this.cmtat.interface.encodeFunctionData('setName', [
      NEW_NAME
    ])

    await this.cmtat.connect(this.admin).scheduleAdminAction(callData)
    await time.increase(DELAY)
    await this.cmtat.connect(this.admin).setName(NEW_NAME)

    expect(await this.cmtat.name()).to.equal(NEW_NAME)
  })
})
