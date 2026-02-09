# Solidity API

## EnforcementModuleInternal

_Enforcement module internal.

Allows the issuer to set an allowlist_

### EnforcementModuleInternalStorage

```solidity
struct EnforcementModuleInternalStorage {
  mapping(address => bool) _list;
}
```

### _addAddressToTheList

```solidity
function _addAddressToTheList(address account, bool status, bytes data) internal virtual
```

### _addAddressToTheList

```solidity
function _addAddressToTheList(struct EnforcementModuleInternal.EnforcementModuleInternalStorage $, address account, bool status, bytes) internal virtual
```

### _addAddressesToTheList

```solidity
function _addAddressesToTheList(address[] accounts, bool[] status, bytes data) internal virtual
```

### _addressIsListed

```solidity
function _addressIsListed(address account) internal view virtual returns (bool _isListed)
```

_Returns true if the account is frozen, and false otherwise._

### _getEnforcementModuleInternalStorage

```solidity
function _getEnforcementModuleInternalStorage() internal pure returns (struct EnforcementModuleInternal.EnforcementModuleInternalStorage $)
```

