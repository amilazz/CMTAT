# Solidity API

## ERC721BurnModuleInternal

Internal burn helpers for the ERC-721 deployment path.

_This layer centralizes batch burn validation and exposes a hookable burn primitive
so higher layers can add ownership and compliance checks before burning._

### CMTAT_BurnModule_EmptyOwners

```solidity
error CMTAT_BurnModule_EmptyOwners()
```

Reverts when the owners array is empty during batch burning.

### CMTAT_BurnModule_OwnersTokenIdsLengthMismatch

```solidity
error CMTAT_BurnModule_OwnersTokenIdsLengthMismatch()
```

Reverts when owners and tokenIds arrays have mismatched lengths during batch burning.

### _batchBurn

```solidity
function _batchBurn(address[] owners, uint256[] tokenIds) internal virtual
```

_Burns multiple ERC-721 tokens.
Both arrays must have the same non-zero length._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| owners | address[] | The expected owners for each tokenId. |
| tokenIds | uint256[] | The tokenIds to burn. |

### _burnOverride

```solidity
function _burnOverride(address owner, uint256 tokenId) internal virtual
```

_Hook for burning. Override this to add validation or side effects before
the underlying ERC-721 burn is executed._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| owner | address | Expected current owner of the token. |
| tokenId | uint256 | TokenId to burn. |

