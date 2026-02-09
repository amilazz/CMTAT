# Solidity API

## ERC7551Module

### ERC7551ModuleStorage

```solidity
struct ERC7551ModuleStorage {
  string _metadata;
}
```

### setMetaData

```solidity
function setMetaData(string metadata_) public virtual
```

Updates the metadata field.

_The metadata will be changed even if the new value is the same as the current one
@custom:access-control
- the caller must have the `EXTRA_INFORMATION_ROLE`._

### setTerms

```solidity
function setTerms(bytes32 hash_, string uri_) public virtual
```

Updates the terms document hash and URI.
@custom:access-control
- the caller must have the `EXTRA_INFORMATION_ROLE`.

### metaData

```solidity
function metaData() public view virtual returns (string metadata_)
```

Returns the metadata string (e.g. URL).

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| metadata_ | string | The metadata string. |

### termsHash

```solidity
function termsHash() public view virtual returns (bytes32 hash_)
```

@inheritdoc IERC7551Document

### _setMetaData

```solidity
function _setMetaData(struct ERC7551Module.ERC7551ModuleStorage $, string metadata_) internal virtual
```

