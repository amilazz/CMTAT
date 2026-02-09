# Solidity API

## AllowlistModule

### ALLOWLIST_ROLE

```solidity
bytes32 ALLOWLIST_ROLE
```

### onlyAllowlistManager

```solidity
modifier onlyAllowlistManager()
```

### setAddressAllowlist

```solidity
function setAddressAllowlist(address account, bool status) public virtual
```

Adds or removes an address from the allowlist

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose status will be changed |
| status | bool | True to add to the allowlist, false to remove |

### setAddressAllowlist

```solidity
function setAddressAllowlist(address account, bool status, bytes data) public virtual
```

Adds or removes an address from the allowlist with additional data

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose status will be changed |
| status | bool | True to add to the allowlist, false to remove |
| data | bytes | Additional data for the operation |

### batchSetAddressAllowlist

```solidity
function batchSetAddressAllowlist(address[] accounts, bool[] status) public virtual
```

Batch version of {setAddressAllowlist}

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| accounts | address[] | The list of addresses to update the allowlist status |
| status | bool[] | The corresponding list of statuses (true to add, false to remove) |

### enableAllowlist

```solidity
function enableAllowlist(bool status) public virtual
```

Enables or disables the allowlist

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| status | bool | True to enable, false to disable |

### isAllowlistEnabled

```solidity
function isAllowlistEnabled() public view virtual returns (bool)
```

Returns whether the allowlist is currently enabled

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | True if the allowlist is enabled, false otherwise |

### isAllowlisted

```solidity
function isAllowlisted(address account) public view virtual returns (bool)
```

Checks if an account is allowlisted

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address to check |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | True if the address is on the allowlist, false otherwise |

### _addToAllowlist

```solidity
function _addToAllowlist(struct AllowlistModuleInternal.AllowlistModuleInternalStorage $, address account, bool status, bytes data) internal
```

### _authorizeAllowlistManagement

```solidity
function _authorizeAllowlistManagement() internal virtual
```

