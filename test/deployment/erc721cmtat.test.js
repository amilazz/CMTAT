const { expect } = require('chai')
const { ethers, upgrades } = require('hardhat')
const { fixture, loadFixture, TERMS } = require('../deploymentUtils')
const { ZERO_ADDRESS } = require('../utils')
// Core
const PauseModuleCommon = require('../common/PauseModuleCommon')
const EnforcementModuleCommon = require('../common/EnforcementModuleCommon')
const VersionModuleCommon = require('../common/VersionModuleCommon')
// Extensions
const DocumentModuleCommon = require('../common/DocumentModule/DocumentModuleCommon')
const ExtraInfoModuleCommon = require('../common/ExtraInfoModuleCommon')

describe('CMTAT ERC721', function () {
  const SYMBOL = 'CMTAT721'
  const NAME = 'CMTAT ERC721'
  const START_TOKEN_ID = 100

  async function deployProxy (ctx) {
    const factory = await ethers.getContractFactory('CMTATUpgradeableERC721')
    ctx.cmtat = await upgrades.deployProxy(
      factory,
      [
        ctx.admin.address,
        [NAME, SYMBOL, START_TOKEN_ID],
        ['CMTAT_ISIN', TERMS, 'CMTAT_info'],
        [ZERO_ADDRESS, ZERO_ADDRESS, ZERO_ADDRESS]
      ],
      {
        initializer: 'initialize',
        constructorArgs: [ZERO_ADDRESS],
        from: ctx.admin.address,
        unsafeAllow: ['missing-initializer']
      }
    )
  }

  async function deployStandalone (ctx) {
    ctx.cmtat = await ethers.deployContract('CMTATStandaloneERC721', [
      ZERO_ADDRESS,
      ctx.admin.address,
      [NAME, SYMBOL, START_TOKEN_ID],
      ['CMTAT_ISIN', TERMS, 'CMTAT_info'],
      [ZERO_ADDRESS, ZERO_ADDRESS, ZERO_ADDRESS]
    ])
  }

  context('Proxy deployment', function () {
    beforeEach(async function () {
      Object.assign(this, await loadFixture(fixture))
      await deployProxy(this)
      this.generic = true
      this.definedAtDeployment = false
    })

    it('testHasTheRightNameAndSymbol', async function () {
      expect(await this.cmtat.name()).to.equal(NAME)
      expect(await this.cmtat.symbol()).to.equal(SYMBOL)
    })

    it('testAutoMintIncrementsTokenId', async function () {
      expect(await this.cmtat.nextTokenId()).to.equal(START_TOKEN_ID)
      await expect(this.cmtat.connect(this.admin).mintAuto(this.address1))
        .to.emit(this.cmtat, 'Transfer')
        .withArgs(ZERO_ADDRESS, this.address1, START_TOKEN_ID)
      expect(await this.cmtat.nextTokenId()).to.equal(START_TOKEN_ID + 1)

      await this.cmtat.connect(this.admin).mintAuto(this.address2)
      expect(await this.cmtat.nextTokenId()).to.equal(START_TOKEN_ID + 2)
    })

    it('testManualMintSyncsNextTokenId', async function () {
      await this.cmtat.connect(this.admin).mint(this.address1, START_TOKEN_ID + 5)
      expect(await this.cmtat.ownerOf(START_TOKEN_ID + 5)).to.equal(
        this.address1
      )
      expect(await this.cmtat.nextTokenId()).to.equal(START_TOKEN_ID + 6)
    })

    it('testBatchMintAuto', async function () {
      const recipients = [this.address1, this.address2, this.address3]
      await expect(this.cmtat.connect(this.admin).batchMintAuto(recipients))
        .to.emit(this.cmtat, 'BatchMint')
        .withArgs(
          this.admin.address,
          recipients,
          [START_TOKEN_ID, START_TOKEN_ID + 1, START_TOKEN_ID + 2]
        )
      expect(await this.cmtat.ownerOf(START_TOKEN_ID)).to.equal(this.address1)
      expect(await this.cmtat.ownerOf(START_TOKEN_ID + 1)).to.equal(this.address2)
      expect(await this.cmtat.ownerOf(START_TOKEN_ID + 2)).to.equal(this.address3)
    })

    it('testBatchTransferFrom', async function () {
      await this.cmtat.connect(this.admin).mint(this.admin, START_TOKEN_ID + 10)
      await this.cmtat.connect(this.admin).mint(this.admin, START_TOKEN_ID + 11)

      await this.cmtat
        .connect(this.admin)
        .setApprovalForAll(this.address1, true)

      await this.cmtat
        .connect(this.address1)
        .batchTransferFrom(
          this.admin,
          [this.address2, this.address3],
          [START_TOKEN_ID + 10, START_TOKEN_ID + 11]
        )

      expect(await this.cmtat.ownerOf(START_TOKEN_ID + 10)).to.equal(
        this.address2
      )
      expect(await this.cmtat.ownerOf(START_TOKEN_ID + 11)).to.equal(
        this.address3
      )
    })

    it('testBatchBurn', async function () {
      await this.cmtat.connect(this.admin).mint(this.address1, START_TOKEN_ID + 20)
      await this.cmtat.connect(this.admin).mint(this.address1, START_TOKEN_ID + 21)

      await this.cmtat
        .connect(this.admin)
        .batchBurn(
          [this.address1, this.address1],
          [START_TOKEN_ID + 20, START_TOKEN_ID + 21],
          '0x'
        )

      await expect(
        this.cmtat.ownerOf(START_TOKEN_ID + 20)
      ).to.be.reverted
      await expect(
        this.cmtat.ownerOf(START_TOKEN_ID + 21)
      ).to.be.reverted
    })

    // Core
    EnforcementModuleCommon()
    VersionModuleCommon()
    PauseModuleCommon()
    // Extensions
    DocumentModuleCommon()
    ExtraInfoModuleCommon()
  })

  context('Standalone deployment', function () {
    beforeEach(async function () {
      Object.assign(this, await loadFixture(fixture))
      await deployStandalone(this)
      this.generic = true
      this.definedAtDeployment = false
    })

    it('testStandaloneAutoMint', async function () {
      await this.cmtat.connect(this.admin).mintAuto(this.address1)
      expect(await this.cmtat.ownerOf(START_TOKEN_ID)).to.equal(this.address1)
    })
  })
})
