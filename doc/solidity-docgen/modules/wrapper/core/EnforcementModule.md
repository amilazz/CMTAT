# Solidity API

## EnforcementModule

### ENFORCER_ROLE

```solidity
bytes32 ENFORCER_ROLE
```

### onlyEnforcer

```solidity
modifier onlyEnforcer()
```

_Modifier to restrict access to the burner functions_

### setAddressFrozen

```solidity
function setAddressFrozen(address account, bool freeze) public virtual
```

Sets the frozen status of a specific account.
@custom:access-control
- the caller must have the `ENFORCER_ROLE`.

### setAddressFrozen

```solidity
function setAddressFrozen(address account, bool freeze, bytes data) public virtual
```

Sets the frozen status of a specific account.

_Extend ERC-3643 functions `setAddressFrozen` with a supplementary `data` parameter
- Freezing an account prevents it from transferring or receiving tokens depending on enforcement logic.
- Emits an `AddressFrozen` event._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose frozen status is being updated. |
| freeze | bool | Set to `true` to freeze the account, or `false` to unfreeze it. |
| data | bytes | Optional metadata providing context or justification for the action (e.g. compliance reason). @custom:access-control - the caller must have the `ENFORCER_ROLE`. |

### batchSetAddressFrozen

```solidity
function batchSetAddressFrozen(address[] accounts, bool[] freezes) public virtual
```

Sets the frozen status for multiple accounts.
@custom:access-control
- the caller must have the `ENFORCER_ROLE`.

### isFrozen

```solidity
function isFrozen(address account) public view virtual returns (bool isFrozen_)
```

Checks whether a given account is currently frozen.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address to query. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| isFrozen_ | bool | A boolean indicating if the account is frozen (`true`) or not (`false`). |

### _addAddressToTheList

```solidity
function _addAddressToTheList(struct EnforcementModuleInternal.EnforcementModuleInternalStorage $, address account, bool freeze, bytes data) internal
```

### _authorizeFreeze

```solidity
function _authorizeFreeze() internal virtual
```

