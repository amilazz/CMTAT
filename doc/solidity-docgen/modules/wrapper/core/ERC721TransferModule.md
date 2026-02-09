# Solidity API

## ERC721TransferModule

_Batch transfer helper for ERC-721 tokens._

### CMTAT_TransferModule_EmptyRecipients

```solidity
error CMTAT_TransferModule_EmptyRecipients()
```

Reverts when the recipients array is empty.

### CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch

```solidity
error CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch()
```

Reverts when recipients and tokenIds arrays have mismatched lengths.

### batchTransferFrom

```solidity
function batchTransferFrom(address from, address[] recipients, uint256[] tokenIds) public virtual
```

Transfers multiple ERC-721 tokens in a single call.

_Uses {transferFrom} for each tokenId so approvals and hooks are respected._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | Current owner of the tokens. |
| recipients | address[] | List of recipients for each tokenId. |
| tokenIds | uint256[] | TokenIds to transfer. |

