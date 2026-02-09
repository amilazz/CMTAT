// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

/* ==== Module === */
import {ERC721MintModuleInternal} from "../../internal/ERC721MintModuleInternal.sol";
/* ==== Technical === */
import {IERC721Batch} from "../../../interfaces/technical/IERC721Batch.sol";
/* ==== Tokenization === */
import {IERC5679Mint} from "../../../interfaces/technical/IERC5679.sol";

/**
 * @title ERC721MintModule
 * @dev Minting functions for ERC-721 tokens, including batch minting.
 */
abstract contract ERC721MintModule is ERC721MintModuleInternal, IERC5679Mint, IERC721Batch {
    /* ============ State Variables ============ */
    /// @notice Role required to mint tokens.
    bytes32 public constant MINTER_ROLE = keccak256("MINTER_ROLE");

    /* ============ Modifier ============ */
    /// @dev Restricts access to accounts authorized to mint.
    modifier onlyMinter() {
        _authorizeMint();
        _;
    }

    /*//////////////////////////////////////////////////////////////
                            PUBLIC/EXTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @notice Mints a token with a caller-specified tokenId.
     * @param to Recipient of the new token.
     * @param tokenId Unique tokenId to mint.
     * @custom:access-control
     * - the caller must have the `MINTER_ROLE`.
     */
    function mint(address to, uint256 tokenId) public virtual onlyMinter {
        _mintOverride(to, tokenId);
    }

    /**
     * @notice Mints a token using the IERC5679 interface.
     * @dev For ERC-721 deployments, `value` is interpreted as `tokenId`.
     * @param account Recipient of the minted token.
     * @param value TokenId to mint.
     * @param data Unused data field for IERC5679 compatibility.
     * @custom:access-control
     * - the caller must have the `MINTER_ROLE`.
     */
    function mint(address account, uint256 value, bytes calldata data) public virtual override(IERC5679Mint) onlyMinter {
        _mintOverride(account, value);
        // data is unused but kept for IERC5679 compatibility.
        data;
    }

    /**
     * @notice Mints multiple tokens in a single call.
     * @param recipients Recipients of the new tokens.
     * @param tokenIds TokenIds to mint.
     * @custom:access-control
     * - the caller must have the `MINTER_ROLE`.
     */
    function batchMint(address[] calldata recipients, uint256[] calldata tokenIds) public virtual override(IERC721Batch) onlyMinter {
        _batchMint(recipients, tokenIds);
        emit BatchMint(_msgSender(), recipients, tokenIds);
    }

    /*//////////////////////////////////////////////////////////////
                            INTERNAL/PRIVATE FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @dev Authorization hook for minting. Must enforce {MINTER_ROLE}.
     */
    function _authorizeMint() internal virtual;
}
