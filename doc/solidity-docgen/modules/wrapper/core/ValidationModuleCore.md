# Solidity API

## ValidationModuleCore

_Validation module Core

Useful for to restrict and validate transfers_

### canTransfer

```solidity
function canTransfer(address from, address to, uint256 value) public view virtual returns (bool)
```

Returns true if the transfer is valid, and false otherwise.

_Don't check the balance and the user's right (access control)_

### canTransferFrom

```solidity
function canTransferFrom(address spender, address from, address to, uint256 value) public view virtual returns (bool)
```

Checks if `spender` can transfer `value` tokens from `from` to `to` under compliance rules.

_Does not check balances or access rights (Access Control)._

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

### _canTransferByModule

```solidity
function _canTransferByModule(address spender, address from, address to, uint256) internal view virtual returns (bool)
```

_function used by canTransfer and operateOnTransfer_

