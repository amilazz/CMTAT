# Solidity API

## AllowlistModuleInternal

_Allowlist module internal.

Allows the issuer to freeze transfers from a given address_

### AllowlistModuleInternalStorage

```solidity
struct AllowlistModuleInternalStorage {
  bool _enableAllowlist;
  mapping(address => bool) _allowlist;
}
```

### __Allowlist_init_unchained

```solidity
function __Allowlist_init_unchained() internal
```

### _addToAllowlist

```solidity
function _addToAllowlist(address account, bool status, bytes data) internal virtual
```

### _addToAllowlist

```solidity
function _addToAllowlist(struct AllowlistModuleInternal.AllowlistModuleInternalStorage $, address account, bool status, bytes) internal virtual
```

### _addToAllowlist

```solidity
function _addToAllowlist(address[] accounts, bool[] status, bytes data) internal virtual
```

### _enableAllowlist

```solidity
function _enableAllowlist(bool status) internal virtual
```

_enable or disable the allowlist depending of `status` parameter_

### _isAllowlisted

```solidity
function _isAllowlisted(address account) internal view virtual returns (bool)
```

_Returns true if the account is listed, and false otherwise._

### _isAllowlistEnabled

```solidity
function _isAllowlistEnabled() internal view virtual returns (bool)
```

_Returns true if the list is enabled, false otherwise_

### _getAllowlistModuleInternalStorage

```solidity
function _getAllowlistModuleInternalStorage() internal pure returns (struct AllowlistModuleInternal.AllowlistModuleInternalStorage $)
```

