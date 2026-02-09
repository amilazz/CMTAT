// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

/* ==== OpenZeppelin === */
import {ERC721Upgradeable} from "@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol";
/* ==== Technical === */
import {IERC721Batch} from "../../../interfaces/technical/IERC721Batch.sol";

/**
 * @title ERC721TransferModule
 * @dev Batch transfer helper for ERC-721 tokens.
 */
abstract contract ERC721TransferModule is ERC721Upgradeable, IERC721Batch {
    /// @notice Reverts when the recipients array is empty.
    error CMTAT_TransferModule_EmptyRecipients();
    /// @notice Reverts when recipients and tokenIds arrays have mismatched lengths.
    error CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch();

    /*//////////////////////////////////////////////////////////////
                            PUBLIC/EXTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/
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
}
