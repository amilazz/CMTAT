const { expect } = require('chai')
const { ZERO_ADDRESS } = require('../utils')
const {
  DEPLOYMENT_DECIMAL,
  TERMS,
  deployCMTATProxyImplementation,
  deployCMTATProxyUUPSImplementation,
  fixture,
  loadFixture
} = require('../deploymentUtils')

describe('Deployment - Implementation Contracts', function () {
  beforeEach(async function () {
    Object.assign(this, await loadFixture(fixture))
  })

  it('testProxyImplementationIsInitializationLocked', async function () {
    const cmtatImplementation = await deployCMTATProxyImplementation(
      this.deployerAddress.address,
      this._.address
    )

    await expect(
      cmtatImplementation.initialize(
        this.admin.address,
        ['CMTA Token', 'CMTAT', DEPLOYMENT_DECIMAL],
        ['CMTAT_ISIN', TERMS, 'CMTAT_info'],
        [ZERO_ADDRESS, ZERO_ADDRESS, ZERO_ADDRESS]
      )
    ).to.be.revertedWithCustomError(cmtatImplementation, 'InvalidInitialization')
  })

  it('testUUPSImplementationIsInitializationLocked', async function () {
    const cmtatImplementation = await deployCMTATProxyUUPSImplementation(
      this.deployerAddress.address,
      this._.address
    )

    await expect(
      cmtatImplementation.initialize(
        this.admin.address,
        ['CMTA Token', 'CMTAT', DEPLOYMENT_DECIMAL],
        ['CMTAT_ISIN', TERMS, 'CMTAT_info'],
        [ZERO_ADDRESS, ZERO_ADDRESS, ZERO_ADDRESS]
      )
    ).to.be.revertedWithCustomError(cmtatImplementation, 'InvalidInitialization')
  })
})
