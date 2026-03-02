//SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

/* ==== OpenZeppelin === */
import {ERC721Upgradeable} from "@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol";

/**
 * @title ERC721MintModuleInternal
 * @notice Internal mint helpers for the ERC-721 deployment path.
 * @dev This layer centralizes batch mint validation and exposes a hookable mint primitive
 * so higher layers can add compliance checks before minting.
 */
abstract contract ERC721MintModuleInternal is ERC721Upgradeable {
    /// @notice Reverts when the recipients array is empty during batch minting.
    error CMTAT_MintModule_EmptyRecipients();
    /// @notice Reverts when recipients and tokenIds arrays have mismatched lengths during batch minting.
    error CMTAT_MintModule_RecipientsTokenIdsLengthMismatch();

    /*//////////////////////////////////////////////////////////////
                            INTERNAL/PRIVATE FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @dev Mints multiple ERC-721 tokens.
     * Both arrays must have the same non-zero length.
     * @param recipients The list of recipients.
     * @param tokenIds The list of tokenIds to mint.
     */
    function _batchMint(address[] calldata recipients, uint256[] calldata tokenIds) internal virtual {
        require(recipients.length != 0, CMTAT_MintModule_EmptyRecipients());
        require(recipients.length == tokenIds.length, CMTAT_MintModule_RecipientsTokenIdsLengthMismatch());
        for (uint256 i = 0; i < recipients.length; ++i) {
            _mintOverride(recipients[i], tokenIds[i]);
        }
    }

    /**
     * @dev Hook for minting. Override this to add validation or side effects before
     * the underlying ERC-721 mint is executed.
     * @param to Recipient of the minted token.
     * @param tokenId TokenId to mint.
     */
    function _mintOverride(address to, uint256 tokenId) internal virtual {
        ERC721Upgradeable._mint(to, tokenId);
    }
}
