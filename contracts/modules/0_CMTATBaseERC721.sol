// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

/* ==== OpenZeppelin === */
/* ==== Wrapper === */
import {VersionModule} from "./wrapper/core/VersionModule.sol";
import {ERC721Upgradeable} from "@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol";
import {ERC721MintModule} from "./wrapper/core/ERC721MintModule.sol";
import {ERC721BurnModule} from "./wrapper/core/ERC721BurnModule.sol";
import {ERC721AutoIdModule} from "./wrapper/core/ERC721AutoIdModule.sol";
import {ERC721MintModuleInternal} from "./internal/ERC721MintModuleInternal.sol";
import {ERC721BurnModuleInternal} from "./internal/ERC721BurnModuleInternal.sol";
// Extensions
import {DocumentEngineModule, IERC1643} from "./wrapper/extensions/DocumentEngineModule.sol";
import {ExtraInformationModule} from "./wrapper/extensions/ExtraInformationModule.sol";
import {SnapshotEngineModule} from "./wrapper/extensions/SnapshotEngineModule.sol";
// Security
import {AccessControlModule, AccessControlUpgradeable} from "./wrapper/security/AccessControlModule.sol";

/* ==== Interface and other library === */
import {ICMTATConstructor} from "../interfaces/technical/ICMTATConstructor.sol";
import {ISnapshotEngine} from "../interfaces/engine/ISnapshotEngine.sol";
import {IERC721Batch} from "../interfaces/technical/IERC721Batch.sol";
import {Errors} from "../libraries/Errors.sol";

/**
 * @dev CMTAT ERC-721 base with rule-engine validation and snapshot support.
 */
abstract contract CMTATBaseERC721Common is
    VersionModule,
    ERC721MintModule,
    ERC721BurnModule,
    ERC721AutoIdModule,
    SnapshotEngineModule,
    DocumentEngineModule,
    ExtraInformationModule,
    AccessControlModule
{
    /// @notice Reverts when the recipients array is empty.
    error CMTAT_TransferModule_EmptyRecipients();
    /// @notice Reverts when recipients and tokenIds arrays have mismatched lengths.
    error CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch();

    /* ============ ERC-7201 ============ */
    // keccak256(abi.encode(uint256(keccak256("CMTAT.storage.ERC721Supply")) - 1)) & ~bytes32(uint256(0xff))
    /// @dev Storage slot for total supply tracking (ERC-7201).
    bytes32 private constant ERC721SupplyStorageLocation = 0x46db4f4a826c8ac1e1e3c1d2b6e7a4ad88666dcd0701f0fa1b6ea9e78fe4b000;

    /// @dev ERC-7201 storage layout for ERC-721 total supply.
    struct ERC721SupplyStorage {
        /// @dev Total minted tokens minus burned tokens.
        uint256 _totalSupply;
    }

    /*//////////////////////////////////////////////////////////////
                         INITIALIZER FUNCTION
    //////////////////////////////////////////////////////////////*/

    /**
     * @notice Initializes the proxy contract.
     * @dev The call will revert if the contract was deployed without a proxy.
     * @param admin Address of the admin of contract (access control).
     * @param ERC721Attributes_ ERC-721 name, symbol, and auto-mint start tokenId.
     * @param extraInformationAttributes_ TokenId, terms, information metadata.
     * @param engines_ External engines (rule, snapshot, document).
     */
    function initialize(
        address admin,
        ICMTATConstructor.ERC721Attributes memory ERC721Attributes_,
        ICMTATConstructor.ExtraInformationAttributes memory extraInformationAttributes_,
        ICMTATConstructor.Engine memory engines_
    ) public virtual initializer {
        __CMTAT_init(
            admin,
            ERC721Attributes_,
            extraInformationAttributes_,
            engines_
        );
    }

    /**
     * @dev Calls the different initialize functions from the different modules.
     * @param admin Address of the admin of contract (access control).
     * @param ERC721Attributes_ ERC-721 name, symbol, and auto-mint start tokenId.
     * @param extraInformationAttributes_ TokenId, terms, information metadata.
     * @param engines_ External engines (rule, snapshot, document).
     */
    function __CMTAT_init(
        address admin,
        ICMTATConstructor.ERC721Attributes memory ERC721Attributes_,
        ICMTATConstructor.ExtraInformationAttributes memory extraInformationAttributes_,
        ICMTATConstructor.Engine memory engines_
    ) internal virtual onlyInitializing {
        /* OpenZeppelin library */
        // OZ init_unchained functions are called firstly due to inheritance
        __Context_init_unchained();

        // AccessControlUpgradeable inherits from ERC165Upgradeable
        __ERC165_init_unchained();

        // Openzeppelin
        __CMTAT_openzeppelin_init_unchained(ERC721Attributes_);

        /* Internal Modules */
        __CMTAT_internal_init_unchained(engines_);

        /* Wrapper modules */
        __CMTAT_modules_init_unchained(admin, ERC721Attributes_, extraInformationAttributes_, engines_);
    }

    /**
     * @dev Initializes OpenZeppelin base contracts.
     * @param ERC721Attributes_ ERC-721 name and symbol configuration.
     */
    function __CMTAT_openzeppelin_init_unchained(
        ICMTATConstructor.ERC721Attributes memory ERC721Attributes_
    ) internal virtual onlyInitializing {
        // AccessControlModule inherits from AccessControlUpgradeable
        __AccessControl_init_unchained();
        __CMTAT_pausable_init_unchained();
        __ERC721_init_unchained(ERC721Attributes_.name, ERC721Attributes_.symbol);
    }

    /**
     * @dev Hook to initialize Pausable-related state in derived contracts.
     */
    function __CMTAT_pausable_init_unchained() internal virtual onlyInitializing {}

    /**
     * @dev Initializes internal CMTAT modules (override in derived contracts).
     * @param engines_ External engines (rule, snapshot, document).
     */
    function __CMTAT_internal_init_unchained(
        ICMTATConstructor.Engine memory engines_
    ) internal virtual onlyInitializing {
        engines_;
    }

    /**
     * @dev Initializes wrapper modules and default metadata engines.
     * @param admin Address of the admin of contract (access control).
     * @param ERC721Attributes_ ERC-721 name, symbol, and auto-mint start tokenId.
     * @param extraInformationAttributes_ TokenId, terms, information metadata.
     * @param engines_ External engines (rule, snapshot, document).
     */
    function __CMTAT_modules_init_unchained(
        address admin,
        ICMTATConstructor.ERC721Attributes memory ERC721Attributes_,
        ICMTATConstructor.ExtraInformationAttributes memory extraInformationAttributes_,
        ICMTATConstructor.Engine memory engines_
    ) internal virtual onlyInitializing {
        // AccessControlModule_init_unchained is called firstly due to inheritance
        __AccessControlModule_init_unchained(admin);
        __ERC721AutoIdModule_init_unchained(ERC721Attributes_.startTokenId);
        __ExtraInformationModule_init_unchained(
            extraInformationAttributes_.tokenId,
            extraInformationAttributes_.terms,
            extraInformationAttributes_.information
        );
        __SnapshotEngineModule_init_unchained(engines_.snapshotEngine);
        __DocumentEngineModule_init_unchained(engines_.documentEngine);
    }

    /*//////////////////////////////////////////////////////////////
                            PUBLIC/EXTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/

    /**
     * @notice Mints a new token using an auto-generated tokenId.
     * @dev TokenIds are sequential and start at `ERC721Attributes_.startTokenId`.
     * @param to Recipient of the minted token.
     * @return tokenId The minted tokenId.
     * @custom:access-control
     * - the caller must have the `MINTER_ROLE`.
     */
    function mintAuto(address to) public virtual onlyMinter returns (uint256 tokenId) {
        tokenId = _consumeNextTokenId();
        _mintOverride(to, tokenId);
    }

    /**
     * @notice Mints multiple tokens using auto-generated tokenIds.
     * @param recipients List of recipients.
     * @return tokenIds The minted tokenIds in the same order as `recipients`.
     * @custom:access-control
     * - the caller must have the `MINTER_ROLE`.
     */
    function batchMintAuto(address[] calldata recipients)
        public
        virtual
        onlyMinter
        returns (uint256[] memory tokenIds)
    {
        require(recipients.length != 0, CMTAT_MintModule_EmptyRecipients());
        tokenIds = new uint256[](recipients.length);
        for (uint256 i = 0; i < recipients.length; ++i) {
            uint256 tokenId = _consumeNextTokenId();
            tokenIds[i] = tokenId;
            _mintOverride(recipients[i], tokenId);
        }
        emit BatchMint(_msgSender(), recipients, tokenIds);
    }

    /**
     * @notice Transfers multiple ERC-721 tokens in a single call.
     * @dev Uses {transferFrom} for each tokenId so approvals and hooks are respected.
     * @param from Current owner of the tokens.
     * @param recipients List of recipients for each tokenId.
     * @param tokenIds TokenIds to transfer.
     */
    function batchTransferFrom(
        address from,
        address[] calldata recipients,
        uint256[] calldata tokenIds
    ) public virtual override(IERC721Batch) {
        require(recipients.length != 0, CMTAT_TransferModule_EmptyRecipients());
        require(recipients.length == tokenIds.length, CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch());
        for (uint256 i = 0; i < recipients.length; ++i) {
            transferFrom(from, recipients[i], tokenIds[i]);
        }
        emit BatchTransfer(_msgSender(), from, recipients, tokenIds);
    }

    /*//////////////////////////////////////////////////////////////
                ERC721 functions with compliance checks
    //////////////////////////////////////////////////////////////*/

    /**
     * @notice Transfers a token with validation checks.
     * @param from Current owner of the token.
     * @param to Recipient of the token.
     * @param tokenId TokenId to transfer.
     */
    function transferFrom(address from, address to, uint256 tokenId) public virtual override(ERC721Upgradeable) {
        _checkTransferred(_msgSender(), from, to, tokenId);
        ERC721Upgradeable.transferFrom(from, to, tokenId);
    }

    /**
     * @notice Safely transfers a token with validation checks.
     * @param from Current owner of the token.
     * @param to Recipient of the token.
     * @param tokenId TokenId to transfer.
     * @param data Optional data forwarded to the receiver contract.
     */
    function safeTransferFrom(address from, address to, uint256 tokenId, bytes memory data) public virtual override(ERC721Upgradeable) {
        _checkTransferred(_msgSender(), from, to, tokenId);
        ERC721Upgradeable.safeTransferFrom(from, to, tokenId, data);
    }

    /**
     * @notice Returns the total number of minted tokens minus burned tokens.
     * @dev Non-standard ERC-721 helper used for snapshot integration.
     */
    function totalSupply() public view returns (uint256) {
        ERC721SupplyStorage storage $ = _getERC721SupplyStorage();
        return $._totalSupply;
    }

    /**
     * @inheritdoc AccessControlUpgradeable
     * @dev 
     * We can not use type(IERC5679).interfaceId instead of 0xd0017968
     * because IERC5679 inherits from two interfaces (IERC5679Burn and Mint)
     */
    function supportsInterface(bytes4 interfaceId)
        public
        view
        virtual
        override(ERC721Upgradeable, AccessControlUpgradeable)
        returns (bool)
    {
        return
            interfaceId == 0xd0017968 ||
            interfaceId == type(IERC721Batch).interfaceId ||
            ERC721Upgradeable.supportsInterface(interfaceId) ||
            AccessControlUpgradeable.supportsInterface(interfaceId);
    }

    /*//////////////////////////////////////////////////////////////
                            INTERNAL/PRIVATE FUNCTIONS
    //////////////////////////////////////////////////////////////*/

    /**
     * @dev Validation hook invoked before transfers, mints, and burns.
     * @param spender Operator initiating the transfer.
     * @param from Token owner (zero address for mints).
     * @param to Token recipient (zero address for burns).
     * @param tokenId TokenId being transferred.
     */
    function _checkTransferred(address spender, address from, address to, uint256 tokenId) internal virtual;

    /**
     * @dev Snapshot hook + total supply tracking.
     * @param to Recipient of the token (zero address for burns).
     * @param tokenId TokenId being updated.
     * @param auth Address that initiated the update.
     * @return The previous owner of the token.
     */
    function _update(address to, uint256 tokenId, address auth)
        internal
        virtual
        override(ERC721Upgradeable)
        returns (address)
    {
        ISnapshotEngine snapshotEngineLocal = snapshotEngine();
        address from = _ownerOf(tokenId);

        uint256 fromBalanceBefore = from == address(0) ? 0 : balanceOf(from);
        uint256 toBalanceBefore = to == address(0) ? 0 : balanceOf(to);
        ERC721SupplyStorage storage $ = _getERC721SupplyStorage();
        uint256 totalSupplyBefore = $._totalSupply;

        address previousOwner = ERC721Upgradeable._update(to, tokenId, auth);

        if (from == address(0) && to != address(0)) {
            $._totalSupply = totalSupplyBefore + 1;
        } else if (from != address(0) && to == address(0)) {
            $._totalSupply = totalSupplyBefore - 1;
        }

        if (address(snapshotEngineLocal) != address(0)) {
            snapshotEngineLocal.operateOnTransfer(
                from,
                to,
                fromBalanceBefore,
                toBalanceBefore,
                totalSupplyBefore
            );
        }

        return previousOwner;
    }

    /* ==== Mint and Burn Operations ==== */
    /**
     * @dev Mints with validation and auto-id synchronization.
     * @param to Recipient of the minted token.
     * @param tokenId TokenId to mint.
     */
    function _mintOverride(address to, uint256 tokenId)
        internal
        virtual
        override(ERC721MintModuleInternal)
    {
        _checkTransferred(address(0), address(0), to, tokenId);
        ERC721MintModuleInternal._mintOverride(to, tokenId);
        _syncNextTokenId(tokenId);
    }

    /**
     * @dev Burns with validation and ownership checks.
     * @param owner Expected current owner of the token.
     * @param tokenId TokenId to burn.
     */
    function _burnOverride(address owner, uint256 tokenId)
        internal
        virtual
        override(ERC721BurnModuleInternal)
    {
        address currentOwner = ownerOf(tokenId);
        require(currentOwner == owner, Errors.CMTAT_InvalidTransfer(owner, address(0), tokenId));
        _checkTransferred(address(0), currentOwner, address(0), tokenId);
        ERC721BurnModuleInternal._burnOverride(owner, tokenId);
    }

    /* ==== Access Control Functions ==== */
    /// @dev Enforces {MINTER_ROLE} for minting.
    function _authorizeMint() internal virtual override(ERC721MintModule) onlyRole(MINTER_ROLE) {}
    /// @dev Enforces {BURNER_ROLE} for burning.
    function _authorizeBurn() internal virtual override(ERC721BurnModule) onlyRole(BURNER_ROLE) {}

    /// @dev Enforces {DOCUMENT_ROLE} for document management.
    function _authorizeDocumentManagement() internal virtual override(DocumentEngineModule) onlyRole(DOCUMENT_ROLE) {}
    /// @dev Enforces {EXTRA_INFORMATION_ROLE} for extra information management.
    function _authorizeExtraInfoManagement() internal virtual override(ExtraInformationModule) onlyRole(EXTRA_INFORMATION_ROLE) {}
    /// @dev Enforces {SNAPSHOOTER_ROLE} for snapshot management.
    function _authorizeSnapshots() internal virtual override(SnapshotEngineModule) onlyRole(SNAPSHOOTER_ROLE) {}

    /* ============ ERC-7201 ============ */
    /**
     * @dev Returns the ERC-7201 storage pointer for total supply.
     */
    function _getERC721SupplyStorage() private pure returns (ERC721SupplyStorage storage $) {
        assembly {
            $.slot := ERC721SupplyStorageLocation
        }
    }
}
