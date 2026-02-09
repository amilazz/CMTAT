//SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

/* ==== OpenZeppelin === */
import {ERC721Upgradeable} from "@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol";

/**
 * @title ERC721BurnModuleInternal
 * @dev Internal helpers for ERC-721 burn operations, including batch burning.
 */
abstract contract ERC721BurnModuleInternal is ERC721Upgradeable {
    /// @notice Reverts when the owners array is empty.
    error CMTAT_BurnModule_EmptyOwners();
    /// @notice Reverts when owners and tokenIds arrays have mismatched lengths.
    error CMTAT_BurnModule_OwnersTokenIdsLengthMismatch();

    /*//////////////////////////////////////////////////////////////
                            INTERNAL/PRIVATE FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @dev Burns multiple ERC-721 tokens.
     * @param owners The expected owners for each tokenId.
     * @param tokenIds The tokenIds to burn.
     */
    function _batchBurn(address[] calldata owners, uint256[] calldata tokenIds) internal virtual {
        require(owners.length != 0, CMTAT_BurnModule_EmptyOwners());
        require(owners.length == tokenIds.length, CMTAT_BurnModule_OwnersTokenIdsLengthMismatch());
        for (uint256 i = 0; i < owners.length; ++i) {
            _burnOverride(owners[i], tokenIds[i]);
        }
    }

    /**
     * @dev Hook for burning. Can be overridden to add validation or side effects.
     * @param owner Expected current owner of the token.
     * @param tokenId TokenId to burn.
     */
    function _burnOverride(address owner, uint256 tokenId) internal virtual {
        // owner is provided to allow validation before burning; _burn does not verify ownership.
        owner;
        ERC721Upgradeable._burn(tokenId);
    }
}
