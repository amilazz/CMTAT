# Solidity API

## CMTATBaseERC1404

### TEXT_TRANSFER_REJECTED_FROM_INSUFFICIENT_ACTIVE_BALANCE

```solidity
string TEXT_TRANSFER_REJECTED_FROM_INSUFFICIENT_ACTIVE_BALANCE
```

_ERC20EnforcementModule error text_

### messageForTransferRestriction

```solidity
function messageForTransferRestriction(uint8 restrictionCode) public view virtual returns (string message)
```

returns the human readable explanation 
corresponding to the error code returned by detectTransferRestriction

_see {ERC-1404}_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| restrictionCode | uint8 | The error code returned by detectTransferRestriction |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| message | string | The human readable explanation corresponding to the error code returned by detectTransferRestriction |

### canTransfer

```solidity
function canTransfer(address from, address to, uint256 value) public view virtual returns (bool)
```

Returns true if the transfer is valid, and false otherwise.

_call the ruleEngine if set_

### canTransferFrom

```solidity
function canTransferFrom(address spender, address from, address to, uint256 value) public view virtual returns (bool)
```

Checks if `spender` can transfer `value` tokens from `from` to `to` under compliance rules.

_call the ruleEngine if set_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| spender | address | The address performing the transfer. |
| from | address | The source address. |
| to | address | The destination address. |
| value | uint256 | The number of tokens to transfer. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | isCompliant True if the transfer complies with policy. |

### _detectTransferRestriction

```solidity
function _detectTransferRestriction(address from, address to, uint256 value) internal view virtual returns (uint8 code)
```

