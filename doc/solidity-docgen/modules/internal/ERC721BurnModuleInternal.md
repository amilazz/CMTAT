# Solidity API

## ERC721BurnModuleInternal

_Internal helpers for ERC-721 burn operations, including batch burning._

### CMTAT_BurnModule_EmptyOwners

```solidity
error CMTAT_BurnModule_EmptyOwners()
```

Reverts when the owners array is empty.

### CMTAT_BurnModule_OwnersTokenIdsLengthMismatch

```solidity
error CMTAT_BurnModule_OwnersTokenIdsLengthMismatch()
```

Reverts when owners and tokenIds arrays have mismatched lengths.

### _batchBurn

```solidity
function _batchBurn(address[] owners, uint256[] tokenIds) internal virtual
```

_Burns multiple ERC-721 tokens._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| owners | address[] | The expected owners for each tokenId. |
| tokenIds | uint256[] | The tokenIds to burn. |

### _burnOverride

```solidity
function _burnOverride(address owner, uint256 tokenId) internal virtual
```

_Hook for burning. Can be overridden to add validation or side effects._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| owner | address | Expected current owner of the token. |
| tokenId | uint256 | TokenId to burn. |

