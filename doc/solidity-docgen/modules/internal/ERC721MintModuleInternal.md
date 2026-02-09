# Solidity API

## ERC721MintModuleInternal

_Internal helpers for ERC-721 mint operations, including batch minting._

### CMTAT_MintModule_EmptyRecipients

```solidity
error CMTAT_MintModule_EmptyRecipients()
```

Reverts when the recipients array is empty.

### CMTAT_MintModule_RecipientsTokenIdsLengthMismatch

```solidity
error CMTAT_MintModule_RecipientsTokenIdsLengthMismatch()
```

Reverts when recipients and tokenIds arrays have mismatched lengths.

### _batchMint

```solidity
function _batchMint(address[] recipients, uint256[] tokenIds) internal virtual
```

_Mints multiple ERC-721 tokens._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| recipients | address[] | The list of recipients. |
| tokenIds | uint256[] | The list of tokenIds to mint. |

### _mintOverride

```solidity
function _mintOverride(address to, uint256 tokenId) internal virtual
```

_Hook for minting. Can be overridden to add validation or side effects._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| to | address | Recipient of the minted token. |
| tokenId | uint256 | TokenId to mint. |

