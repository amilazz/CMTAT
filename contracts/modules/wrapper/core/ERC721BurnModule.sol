// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

/* ==== Module === */
import {ERC721BurnModuleInternal} from "../../internal/ERC721BurnModuleInternal.sol";
/* ==== Technical === */
import {IERC721Batch} from "../../../interfaces/technical/IERC721Batch.sol";
/* ==== Tokenization === */
import {IERC5679Burn} from "../../../interfaces/technical/IERC5679.sol";

/**
 * @title ERC721BurnModule
 * @notice Public burn surface for the CMTAT ERC-721 flow.
 * @dev Exposes single and batch burn operations while delegating authorization and
 * ownership validation details to derived contracts.
 */
abstract contract ERC721BurnModule is ERC721BurnModuleInternal, IERC5679Burn, IERC721Batch {
    /* ============ State Variables ============ */
    /// @notice Role required to burn tokens.
    bytes32 public constant BURNER_ROLE = keccak256("BURNER_ROLE");

    /* ============ Modifier ============ */
    /// @dev Restricts access to accounts authorized to burn.
    modifier onlyBurner() {
        _authorizeBurn();
        _;
    }

    /*//////////////////////////////////////////////////////////////
                            PUBLIC/EXTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @notice Burns a token by tokenId.
     * @dev The current owner is looked up before the burn hook is executed.
     * @param tokenId The tokenId to burn.
     * @custom:access-control
     * - the caller must have the `BURNER_ROLE`.
     */
    function burn(uint256 tokenId) public virtual onlyBurner {
        _burnOverride(ownerOf(tokenId), tokenId);
    }

    /**
     * @notice Burns a token using the IERC5679 interface.
     * @dev For ERC-721 deployments, `value` is interpreted as `tokenId`.
     * @param account Owner of the token to burn.
     * @param value TokenId to burn.
     * @param data Unused data field for IERC5679 compatibility.
     * @custom:access-control
     * - the caller must have the `BURNER_ROLE`.
     */
    function burn(address account, uint256 value, bytes calldata data) public virtual override(IERC5679Burn) onlyBurner {
        _burnOverride(account, value);
        // data is unused but kept for IERC5679 compatibility.
        data;
    }

    /**
     * @notice Burns multiple tokens in a single call.
     * @dev `owners` and `tokenIds` must have the same non-zero length.
     * @param owners Owners of the tokens to burn.
     * @param tokenIds TokenIds to burn.
     * @param data Optional data emitted with the {BatchBurn} event.
     * @custom:access-control
     * - the caller must have the `BURNER_ROLE`.
     */
    function batchBurn(address[] calldata owners, uint256[] calldata tokenIds, bytes calldata data)
        public
        virtual
        override(IERC721Batch)
        onlyBurner
    {
        _batchBurn(owners, tokenIds);
        emit BatchBurn(_msgSender(), owners, tokenIds, data);
    }

    /*//////////////////////////////////////////////////////////////
                            INTERNAL/PRIVATE FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @dev Authorization hook for burning. Must enforce {BURNER_ROLE}.
     */
    function _authorizeBurn() internal virtual;
}
