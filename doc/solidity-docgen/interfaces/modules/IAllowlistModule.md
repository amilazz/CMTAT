# Solidity API

## IAllowlistModule

### AddressAddedToAllowlist

```solidity
event AddressAddedToAllowlist(address account, bool status, address enforcer, bytes data)
```

Emitted when an address is added to or removed from the allowlist

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose status was changed |
| status | bool | True if added to the allowlist, false if removed |
| enforcer | address | The address that performed the action |
| data | bytes | Optional additional data |

### AllowlistEnableStatus

```solidity
event AllowlistEnableStatus(address operator, bool status)
```

Emitted when the allowlist is enabled or disabled

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| operator | address | The address that changed the status |
| status | bool | True if enabled, false if disabled |

### isAllowlisted

```solidity
function isAllowlisted(address account) external view returns (bool)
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

### setAddressAllowlist

```solidity
function setAddressAllowlist(address account, bool status) external
```

Adds or removes an address from the allowlist

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose status will be changed |
| status | bool | True to add to the allowlist, false to remove |

### setAddressAllowlist

```solidity
function setAddressAllowlist(address account, bool status, bytes data) external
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
function batchSetAddressAllowlist(address[] accounts, bool[] status) external
```

Batch version of {setAddressAllowlist}

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| accounts | address[] | The list of addresses to update the allowlist status |
| status | bool[] | The corresponding list of statuses (true to add, false to remove) |

### enableAllowlist

```solidity
function enableAllowlist(bool status) external
```

Enables or disables the allowlist

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| status | bool | True to enable, false to disable |

### isAllowlistEnabled

```solidity
function isAllowlistEnabled() external view returns (bool)
```

Returns whether the allowlist is currently enabled

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | True if the allowlist is enabled, false otherwise |

