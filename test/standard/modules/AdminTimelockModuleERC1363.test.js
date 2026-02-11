const { expect } = require('chai')
const { time } = require('@nomicfoundation/hardhat-network-helpers')
const {
  deployCMTATERC1363Standalone,
  fixture,
  loadFixture
} = require('../../deploymentUtils')

describe('Standard - AdminTimelockModuleERC1363', function () {
  const DELAY = 3600

  beforeEach(async function () {
    Object.assign(this, await loadFixture(fixture))
    this.cmtat = await deployCMTATERC1363Standalone(
      this._.address,
      this.admin.address,
      this.deployerAddress.address
    )
  })

  it('testAdminTimelockUsesMsgDataPathOnERC1363Deployment', async function () {
    const NEW_NAME = 'ERC1363 Timelock Name'
    const callData = this.cmtat.interface.encodeFunctionData('setName', [
      NEW_NAME
    ])

    await this.cmtat.connect(this.admin).scheduleAdminAction(callData)
    await time.increase(DELAY)
    await this.cmtat.connect(this.admin).setName(NEW_NAME)

    expect(await this.cmtat.name()).to.equal(NEW_NAME)
  })
})
