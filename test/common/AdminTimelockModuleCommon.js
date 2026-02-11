const { expect } = require('chai')
const { time } = require('@nomicfoundation/hardhat-network-helpers')

function AdminTimelockModuleCommon () {
  const DELAY = 3600

  context('AdminTimelockModule', function () {
    it('testAdminCallsRemainImmediateUntilTimelockIsActivated', async function () {
      const NEW_NAME = 'Immediate Name'

      await this.cmtat.connect(this.admin).setName(NEW_NAME)
      expect(await this.cmtat.name()).to.equal(NEW_NAME)
    })

    it('testAdminCallNeedsScheduleAndDelay', async function () {
      const NEW_NAME = 'Delayed Name'
      const NEW_SYMBOL = 'Delayed Symbol'
      const callData = this.cmtat.interface.encodeFunctionData('setName', [
        NEW_NAME
      ])

      await this.cmtat.connect(this.admin).scheduleAdminAction(callData)

      await expect(this.cmtat.connect(this.admin).setSymbol(NEW_SYMBOL))
        .to.be.revertedWithCustomError(
          this.cmtat,
          'CMTAT_AdminTimelockModule_ActionNotExecutable'
        )

      await expect(this.cmtat.connect(this.admin).setName(NEW_NAME))
        .to.be.revertedWithCustomError(
          this.cmtat,
          'CMTAT_AdminTimelockModule_ActionNotExecutable'
        )

      await time.increase(DELAY)

      await this.cmtat.connect(this.admin).setName(NEW_NAME)
      expect(await this.cmtat.name()).to.equal(NEW_NAME)

      await expect(this.cmtat.connect(this.admin).setName(NEW_NAME))
        .to.be.revertedWithCustomError(
          this.cmtat,
          'CMTAT_AdminTimelockModule_ActionNotExecutable'
        )
    })

    it('testScheduleIsBoundToExactCaller', async function () {
      const NEW_NAME = 'Caller Bound Name'
      const DEFAULT_ADMIN_ROLE = await this.cmtat.DEFAULT_ADMIN_ROLE()

      await this.cmtat
        .connect(this.admin)
        .grantRole(DEFAULT_ADMIN_ROLE, this.address1.address)

      const callData = this.cmtat.interface.encodeFunctionData('setName', [
        NEW_NAME
      ])
      await this.cmtat.connect(this.admin).scheduleAdminAction(callData)
      await time.increase(DELAY)

      await expect(this.cmtat.connect(this.address1).setName(NEW_NAME))
        .to.be.revertedWithCustomError(
          this.cmtat,
          'CMTAT_AdminTimelockModule_ActionNotExecutable'
        )

      await this.cmtat.connect(this.admin).setName(NEW_NAME)
      expect(await this.cmtat.name()).to.equal(NEW_NAME)
    })

    it('testScheduleIsBoundToExactCalldata', async function () {
      const SCHEDULED_NAME = 'Scheduled Name'
      const UNSCHEDULED_NAME = 'Unscheduled Name'

      const scheduledCallData = this.cmtat.interface.encodeFunctionData(
        'setName',
        [SCHEDULED_NAME]
      )
      await this.cmtat.connect(this.admin).scheduleAdminAction(scheduledCallData)
      await time.increase(DELAY)

      await expect(this.cmtat.connect(this.admin).setName(UNSCHEDULED_NAME))
        .to.be.revertedWithCustomError(
          this.cmtat,
          'CMTAT_AdminTimelockModule_ActionNotExecutable'
        )

      await this.cmtat.connect(this.admin).setName(SCHEDULED_NAME)
      expect(await this.cmtat.name()).to.equal(SCHEDULED_NAME)
    })

    it('testRescheduleSameActionRestartsDelay', async function () {
      const NEW_NAME = 'Rescheduled Name'
      const callData = this.cmtat.interface.encodeFunctionData('setName', [
        NEW_NAME
      ])

      await this.cmtat.connect(this.admin).scheduleAdminAction(callData)
      await time.increase(DELAY - 10)
      await this.cmtat.connect(this.admin).scheduleAdminAction(callData)
      await time.increase(10)

      await expect(this.cmtat.connect(this.admin).setName(NEW_NAME))
        .to.be.revertedWithCustomError(
          this.cmtat,
          'CMTAT_AdminTimelockModule_ActionNotExecutable'
        )

      await time.increase(DELAY)
      await this.cmtat.connect(this.admin).setName(NEW_NAME)
      expect(await this.cmtat.name()).to.equal(NEW_NAME)
    })

    it('testTransferAllowanceMintAndBurnRemainImmediate', async function () {
      const callData = this.cmtat.interface.encodeFunctionData('setName', [
        'Delayed Name'
      ])
      await this.cmtat.connect(this.admin).scheduleAdminAction(callData)

      await this.cmtat
        .connect(this.admin)
        ['mint(address,uint256)'](this.address1, 40)
      await this.cmtat
        .connect(this.admin)
        ['burn(address,uint256)'](this.address1, 5)

      await this.cmtat.connect(this.address1).approve(this.address2, 10)
      await this.cmtat.connect(this.address1).transfer(this.address2, 7)

      expect(await this.cmtat.balanceOf(this.address1)).to.equal(28n)
      expect(await this.cmtat.balanceOf(this.address2)).to.equal(7n)
      expect(await this.cmtat.allowance(this.address1, this.address2)).to.equal(
        10n
      )
    })
  })
}

module.exports = AdminTimelockModuleCommon
