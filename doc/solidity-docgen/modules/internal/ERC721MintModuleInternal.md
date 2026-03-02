# Solidity API

## ERC721MintModuleInternal

Internal mint helpers for the ERC-721 deployment path.

_This layer centralizes batch mint validation and exposes a hookable mint primitive
so higher layers can add compliance checks before minting._

### CMTAT_MintModule_EmptyRecipients

```solidity
error CMTAT_MintModule_EmptyRecipients()
```

Reverts when the recipients array is empty during batch minting.

### CMTAT_MintModule_RecipientsTokenIdsLengthMismatch

```solidity
error CMTAT_MintModule_RecipientsTokenIdsLengthMismatch()
```

Reverts when recipients and tokenIds arrays have mismatched lengths during batch minting.

### _batchMint

```solidity
function _batchMint(address[] recipients, uint256[] tokenIds) internal virtual
```

_Mints multiple ERC-721 tokens.
Both arrays must have the same non-zero length._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| recipients | address[] | The list of recipients. |
| tokenIds | uint256[] | The list of tokenIds to mint. |

### _mintOverride

```solidity
function _mintOverride(address to, uint256 tokenId) internal virtual
```

_Hook for minting. Override this to add validation or side effects before
the underlying ERC-721 mint is executed._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| to | address | Recipient of the minted token. |
| tokenId | uint256 | TokenId to mint. |

