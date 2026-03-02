const helpers = require('@nomicfoundation/hardhat-network-helpers')
const { expect } = require('chai')
const { ethers, upgrades } = require('hardhat')
const { fixture, loadFixture, TERMS } = require('../deploymentUtils')
const { PROXY_UPGRADE_ROLE, ZERO_ADDRESS } = require('../utils')
const { getDomain } = require('../../openzeppelin-contracts-upgradeable/test/helpers/eip712')
// Core
const PauseModuleCommon = require('../common/PauseModuleCommon')
const EnforcementModuleCommon = require('../common/EnforcementModuleCommon')
const VersionModuleCommon = require('../common/VersionModuleCommon')
// Extensions
const DocumentModuleCommon = require('../common/DocumentModule/DocumentModuleCommon')
const ExtraInfoModuleCommon = require('../common/ExtraInfoModuleCommon')

const IERC5679_INTERFACE_ID = '0xd0017968'
const IERC721_BATCH_INTERFACE_ID = ethers.toBeHex(
  [
    'batchMint(address[],uint256[])',
    'batchBurn(address[],uint256[],bytes)',
    'batchTransferFrom(address,address[],uint256[])'
  ].reduce((interfaceId, signature) => {
    const selector = new ethers.Interface([
      `function ${signature}`
    ]).getFunction(signature).selector
    return interfaceId ^ BigInt(selector)
  }, 0n),
  4
)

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

  async function deployUUPS (ctx) {
    const factory = await ethers.getContractFactory('CMTATUpgradeableERC721UUPS')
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
        kind: 'uups',
        constructorArgs: [ZERO_ADDRESS],
        from: ctx.admin.address,
        unsafeAllow: ['missing-initializer', 'missing-initializer-call']
      }
    )
  }

  async function deployProxyWithRuleEngine (ctx, ruleEngine) {
    const factory = await ethers.getContractFactory('CMTATUpgradeableERC721')
    ctx.cmtat = await upgrades.deployProxy(
      factory,
      [
        ctx.admin.address,
        [NAME, SYMBOL, START_TOKEN_ID],
        ['CMTAT_ISIN', TERMS, 'CMTAT_info'],
        [ruleEngine, ZERO_ADDRESS, ZERO_ADDRESS]
      ],
      {
        initializer: 'initialize',
        constructorArgs: [ZERO_ADDRESS],
        from: ctx.admin.address,
        unsafeAllow: ['missing-initializer']
      }
    )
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

    it('testCanTransferReturnsTrueWhenRuleEngineIsNotConfigured', async function () {
      expect(
        await this.cmtat.canTransfer(
          this.address1,
          this.address2,
          START_TOKEN_ID + 90
        )
      ).to.equal(true)
    })

    it('testCanTransferFromReturnsTrueWhenRuleEngineIsNotConfigured', async function () {
      expect(
        await this.cmtat.canTransferFrom(
          this.admin,
          this.address1,
          this.address2,
          START_TOKEN_ID + 91
        )
      ).to.equal(true)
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

    it('testManualMintBelowNextTokenIdKeepsSequence', async function () {
      await this.cmtat.connect(this.admin).mintAuto(this.address1)
      expect(await this.cmtat.nextTokenId()).to.equal(START_TOKEN_ID + 1)

      await this.cmtat.connect(this.admin).mint(this.address2, START_TOKEN_ID - 1)

      expect(await this.cmtat.nextTokenId()).to.equal(START_TOKEN_ID + 1)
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

    it('testIERC5679MintMintsByTokenId', async function () {
      const tokenId = START_TOKEN_ID + 30

      await this.cmtat
        .connect(this.admin)
        ['mint(address,uint256,bytes)'](this.address1, tokenId, '0x1234')

      expect(await this.cmtat.ownerOf(tokenId)).to.equal(this.address1)
    })

    it('testCannotBatchMintWithEmptyRecipients', async function () {
      await expect(
        this.cmtat.connect(this.admin).batchMint([], [])
      ).to.be.revertedWithCustomError(this.cmtat, 'CMTAT_MintModule_EmptyRecipients')
    })

    it('testCannotBatchMintWithLengthMismatch', async function () {
      await expect(
        this.cmtat
          .connect(this.admin)
          .batchMint([this.address1], [START_TOKEN_ID, START_TOKEN_ID + 1])
      ).to.be.revertedWithCustomError(
        this.cmtat,
        'CMTAT_MintModule_RecipientsTokenIdsLengthMismatch'
      )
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

    it('testCannotBatchTransferWithEmptyRecipients', async function () {
      await expect(
        this.cmtat.connect(this.admin).batchTransferFrom(this.admin, [], [])
      ).to.be.revertedWithCustomError(
        this.cmtat,
        'CMTAT_TransferModule_EmptyRecipients'
      )
    })

    it('testCannotBatchTransferWithLengthMismatch', async function () {
      await this.cmtat.connect(this.admin).mint(this.admin, START_TOKEN_ID + 12)

      await expect(
        this.cmtat
          .connect(this.admin)
          .batchTransferFrom(
            this.admin,
            [this.address1],
            [START_TOKEN_ID + 12, START_TOKEN_ID + 13]
          )
      ).to.be.revertedWithCustomError(
        this.cmtat,
        'CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch'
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

    it('testBurnByTokenId', async function () {
      const tokenId = START_TOKEN_ID + 22

      await this.cmtat.connect(this.admin).mint(this.address1, tokenId)
      await this.cmtat.connect(this.admin)['burn(uint256)'](tokenId)

      await expect(this.cmtat.ownerOf(tokenId)).to.be.reverted
    })

    it('testIERC5679BurnUsesTokenIdValue', async function () {
      const tokenId = START_TOKEN_ID + 23

      await this.cmtat.connect(this.admin).mint(this.address1, tokenId)
      await this.cmtat
        .connect(this.admin)
        ['burn(address,uint256,bytes)'](this.address1, tokenId, '0x')

      await expect(this.cmtat.ownerOf(tokenId)).to.be.reverted
    })

    it('testCannotBurnWhenOwnerArgumentDoesNotMatch', async function () {
      const tokenId = START_TOKEN_ID + 24

      await this.cmtat.connect(this.admin).mint(this.address1, tokenId)

      await expect(
        this.cmtat
          .connect(this.admin)
          ['burn(address,uint256,bytes)'](this.address2, tokenId, '0x')
      )
        .to.be.revertedWithCustomError(this.cmtat, 'CMTAT_InvalidTransfer')
        .withArgs(this.address2.address, ZERO_ADDRESS, tokenId)
    })

    it('testCannotBatchBurnWithEmptyOwners', async function () {
      await expect(
        this.cmtat.connect(this.admin).batchBurn([], [], '0x')
      ).to.be.revertedWithCustomError(this.cmtat, 'CMTAT_BurnModule_EmptyOwners')
    })

    it('testCannotBatchBurnWithLengthMismatch', async function () {
      await expect(
        this.cmtat
          .connect(this.admin)
          .batchBurn([this.address1], [START_TOKEN_ID, START_TOKEN_ID + 1], '0x')
      ).to.be.revertedWithCustomError(
        this.cmtat,
        'CMTAT_BurnModule_OwnersTokenIdsLengthMismatch'
      )
    })

    it('testTracksTotalSupplyAcrossMintAndBurn', async function () {
      expect(await this.cmtat.totalSupply()).to.equal(0)

      await this.cmtat.connect(this.admin).mintAuto(this.address1)
      await this.cmtat
        .connect(this.admin)
        .batchMint([this.address2, this.address3], [START_TOKEN_ID + 40, START_TOKEN_ID + 41])

      expect(await this.cmtat.totalSupply()).to.equal(3)

      await this.cmtat.connect(this.admin)['burn(uint256)'](START_TOKEN_ID)
      expect(await this.cmtat.totalSupply()).to.equal(2)

      await this.cmtat
        .connect(this.admin)
        .batchBurn([this.address2, this.address3], [START_TOKEN_ID + 40, START_TOKEN_ID + 41], '0x')

      expect(await this.cmtat.totalSupply()).to.equal(0)
    })

    it('testSupportsTheERC721BatchAndIERC5679Interfaces', async function () {
      expect(
        await this.cmtat.supportsInterface(IERC721_BATCH_INTERFACE_ID)
      ).to.be.true
      expect(
        await this.cmtat.supportsInterface(IERC5679_INTERFACE_ID)
      ).to.be.true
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

  context('UUPS deployment', function () {
    beforeEach(async function () {
      Object.assign(this, await loadFixture(fixture))
      await deployUUPS(this)
    })

    it('testUUPSImplementationDisablesInitializers', async function () {
      const implementation = await ethers.deployContract(
        'CMTATUpgradeableERC721UUPS',
        [ZERO_ADDRESS]
      )

      await expect(
        implementation.initialize(
          this.admin.address,
          [NAME, SYMBOL, START_TOKEN_ID],
          ['CMTAT_ISIN', TERMS, 'CMTAT_info'],
          [ZERO_ADDRESS, ZERO_ADDRESS, ZERO_ADDRESS]
        )
      ).to.be.reverted
    })

    it('testUUPSUpgradeRequiresProxyUpgradeRole', async function () {
      const implementationAddress = await upgrades.erc1967.getImplementationAddress(
        this.cmtat.target
      )

      await expect(
        this.cmtat
          .connect(this.address1)
          .upgradeToAndCall(implementationAddress, '0x')
      )
        .to.be.revertedWithCustomError(
          this.cmtat,
          'AccessControlUnauthorizedAccount'
        )
        .withArgs(this.address1.address, PROXY_UPGRADE_ROLE)
    })

    it('testProxyUpgradeRoleCanAuthorizeUUPSUpgrade', async function () {
      const implementationAddress = await upgrades.erc1967.getImplementationAddress(
        this.cmtat.target
      )

      await this.cmtat
        .connect(this.admin)
        .grantRole(PROXY_UPGRADE_ROLE, this.admin)

      await expect(
        this.cmtat
          .connect(this.admin)
          .upgradeToAndCall(implementationAddress, '0x')
      ).not.to.be.reverted
    })
  })

  context('Proxy deployment with rule engine', function () {
    beforeEach(async function () {
      Object.assign(this, await loadFixture(fixture))
      this.ruleEngineMock = await ethers.deployContract('RuleEngineMock', [
        this.admin.address
      ])
      await deployProxyWithRuleEngine(this, this.ruleEngineMock.target)
    })

    it('testCanTransferIgnoresValueArgumentForRuleEngineChecks', async function () {
      const tokenId = START_TOKEN_ID + 100

      expect(
        await this.ruleEngineMock.canTransfer(
          this.address1,
          this.address2,
          tokenId
        )
      ).to.equal(false)

      expect(
        await this.cmtat.canTransfer(
          this.address1,
          this.address2,
          tokenId
        )
      ).to.equal(true)
    })

    it('testCanTransferFromIgnoresValueArgumentForRuleEngineChecks', async function () {
      const tokenId = START_TOKEN_ID + 101

      expect(
        await this.ruleEngineMock.canTransferFrom(
          this.admin,
          this.address1,
          this.address2,
          tokenId
        )
      ).to.equal(false)

      expect(
        await this.cmtat.canTransferFrom(
          this.admin,
          this.address1,
          this.address2,
          tokenId
        )
      ).to.equal(true)
    })

    it('testCoreValidationBlocksTransferChecksBeforeTheRuleEngine', async function () {
      const tokenId = START_TOKEN_ID + 103

      await this.cmtat
        .connect(this.admin)
        ['setAddressFrozen(address,bool,bytes)'](this.address1, true, '0x')

      expect(
        await this.cmtat.canTransfer(
          this.address1,
          this.address2,
          tokenId
        )
      ).to.equal(false)

      expect(
        await this.cmtat.canTransferFrom(
          this.admin,
          this.address1,
          this.address2,
          tokenId
        )
      ).to.equal(false)
    })

    it('testTransferUsesTokenIdButRuleEngineChecksAmountOne', async function () {
      const tokenId = START_TOKEN_ID + 102

      await this.cmtat.connect(this.admin).mint(this.address1, tokenId)
      await this.cmtat.connect(this.address1).approve(this.admin, tokenId)

      expect(
        await this.ruleEngineMock.canTransfer(
          this.address1,
          this.address2,
          tokenId
        )
      ).to.equal(false)

      await this.cmtat
        .connect(this.admin)
        .transferFrom(this.address1, this.address2, tokenId)

      expect(await this.cmtat.ownerOf(tokenId)).to.equal(this.address2)
    })
  })

  context('ERC2771 context', function () {
    beforeEach(async function () {
      Object.assign(this, await loadFixture(fixture))
      this.forwarder = await ethers.deployContract('MinimalForwarderMock')
      await this.forwarder.initialize('ERC2771ForwarderDomain')
      this.harness = await ethers.deployContract('ERC721ERC2771ContextHarness', [
        this.forwarder.target,
        this.admin.address,
        [NAME, SYMBOL, START_TOKEN_ID],
        ['CMTAT_ISIN', TERMS, 'CMTAT_info'],
        [ZERO_ADDRESS, ZERO_ADDRESS, ZERO_ADDRESS]
      ])
      this.domain = await getDomain(this.forwarder)
      this.types = {
        ForwardRequest: [
          { name: 'from', type: 'address' },
          { name: 'to', type: 'address' },
          { name: 'value', type: 'uint256' },
          { name: 'gas', type: 'uint256' },
          { name: 'nonce', type: 'uint256' },
          { name: 'deadline', type: 'uint48' },
          { name: 'data', type: 'bytes' }
        ]
      }
    })

    it('testCaptureContextDirectlyUsesCurrentSenderAndData', async function () {
      const data = this.harness.interface.encodeFunctionData('captureContext')

      await this.harness.connect(this.admin).captureContext()

      expect(await this.harness.lastSender()).to.equal(this.admin.address)
      expect(await this.harness.lastData()).to.equal(data)
      expect(await this.harness.lastContextSuffixLength()).to.equal(20)
    })

    it('testCaptureContextThroughForwarderStripsAppendedSender', async function () {
      const data = this.harness.interface.encodeFunctionData('captureContext')
      const request = {
        from: this.address1.address,
        to: this.harness.target,
        value: 0n,
        data,
        gas: 100000n,
        deadline: (await helpers.time.latest()) + 60,
        nonce: await this.forwarder.nonces(this.address1)
      }
      request.signature = await this.address1.signTypedData(
        this.domain,
        this.types,
        request
      )

      await this.forwarder.connect(this.address3).execute(request)

      expect(await this.harness.lastSender()).to.equal(this.address1.address)
      expect(await this.harness.lastData()).to.equal(data)
      expect(await this.harness.lastContextSuffixLength()).to.equal(20)
    })
  })
})
