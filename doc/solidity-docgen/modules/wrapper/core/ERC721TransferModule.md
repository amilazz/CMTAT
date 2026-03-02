# Solidity API

## ERC721TransferModule

Batch transfer helper for ERC-721 tokens.

_This helper reuses {transferFrom} for each tokenId so derived contracts keep all
single-transfer checks and side effects during batch movement._

### CMTAT_TransferModule_EmptyRecipients

```solidity
error CMTAT_TransferModule_EmptyRecipients()
```

Reverts when the recipients array is empty during batch transfer.

### CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch

```solidity
error CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch()
```

Reverts when recipients and tokenIds arrays have mismatched lengths during batch transfer.

### batchTransferFrom

```solidity
function batchTransferFrom(address from, address[] recipients, uint256[] tokenIds) public virtual
```

Transfers multiple ERC-721 tokens in a single call.

_`recipients` and `tokenIds` must have the same non-zero length. The helper uses
{transferFrom} for each tokenId so approval checks, transfer restrictions, and hooks
remain identical to single transfers._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | Current owner of the tokens. |
| recipients | address[] | List of recipients for each tokenId. |
| tokenIds | uint256[] | TokenIds to transfer. |

