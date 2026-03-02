// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

/**
 * @title IERC721Batch
 * @notice Batch operations for ERC-721 style tokens.
 * @dev This interface is specific to the CMTAT ERC-721 deployment path. Each batch
 * function preserves the semantics of the corresponding single-token operation while
 * reducing transaction overhead.
 */
interface IERC721Batch {
    /**
     * @notice Emitted when tokens are minted in batch.
     * @param minter The address that initiated the batch mint.
     * @param recipients The list of addresses receiving minted tokens.
     * @param tokenIds The list of tokenIds minted to each recipient.
     */
    event BatchMint(address indexed minter, address[] recipients, uint256[] tokenIds);

    /**
     * @notice Emitted when tokens are burned in batch.
     * @param burner The address that initiated the batch burn.
     * @param owners The list of owners whose tokens were burned.
     * @param tokenIds The list of tokenIds burned from each owner.
     * @param data Optional metadata associated with the burn batch.
     */
    event BatchBurn(address indexed burner, address[] owners, uint256[] tokenIds, bytes data);

    /**
     * @notice Emitted when tokens are transferred in batch.
     * @param operator The address that initiated the batch transfer.
     * @param from The address that owned the tokens prior to transfer.
     * @param recipients The list of recipients.
     * @param tokenIds The list of tokenIds transferred.
     */
    event BatchTransfer(address indexed operator, address indexed from, address[] recipients, uint256[] tokenIds);

    /**
     * @notice Mints multiple ERC-721 tokens in a single transaction.
     * @dev `recipients` and `tokenIds` are expected to have the same non-zero length.
     * @param recipients The list of recipients.
     * @param tokenIds The list of tokenIds to mint.
     */
    function batchMint(address[] calldata recipients, uint256[] calldata tokenIds) external;

    /**
     * @notice Burns multiple ERC-721 tokens in a single transaction.
     * @dev `owners` and `tokenIds` are expected to have the same non-zero length.
     * @param owners The list of owners expected to own each tokenId.
     * @param tokenIds The list of tokenIds to burn.
     * @param data Optional metadata associated with the burn batch.
     */
    function batchBurn(address[] calldata owners, uint256[] calldata tokenIds, bytes calldata data) external;

    /**
     * @notice Transfers multiple ERC-721 tokens in a single transaction.
     * @dev `recipients` and `tokenIds` are expected to have the same non-zero length.
     * @param from The address that owns the tokens.
     * @param recipients The list of recipients.
     * @param tokenIds The list of tokenIds to transfer.
     */
    function batchTransferFrom(address from, address[] calldata recipients, uint256[] calldata tokenIds) external;
}
