# Solidity API

## ISnapshotEngine

### operateOnTransfer

```solidity
function operateOnTransfer(address from, address to, uint256 balanceFrom, uint256 balanceTo, uint256 totalSupply) external
```

Records balance and total supply snapshots before any token transfer occurs.

_This function should be called inside the {_update} hook so that
snapshots are updated prior to any state changes from {_mint}, {_burn}, or {_transfer}.
It ensures historical balances and total supply remain accurate for snapshot queries.
To avoid re-entrancy risk, you can store the different values (balance, totalSupply) in a local variable and
perform the call to the snapshotEngine after the {_update} hook by using the local variable_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | The address tokens are being transferred from (zero address if minting). |
| to | address | The address tokens are being transferred to (zero address if burning). |
| balanceFrom | uint256 | The current balance of `from` before the transfer (used to update snapshot). |
| balanceTo | uint256 | The current balance of `to` before the transfer (used to update snapshot). |
| totalSupply | uint256 | The current total supply before the transfer (used to update snapshot). |

## IERC20BatchBalance

Interface to query multiple account balances and the total supply in a single call.

### batchBalanceOf

```solidity
function batchBalanceOf(address[] addresses) external view returns (uint256[] balances, uint256 totalSupply_)
```

Returns the balances of multiple addresses and the total token supply.

_- Useful for scenarios like dividend distribution or performing on-chain balance snapshots.
- Optimizes gas costs by aggregating balance reads into one function call._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| addresses | address[] | The list of addresses to retrieve balances for. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| balances | uint256[] | An array of token balances corresponding to each address in the input list. |
| totalSupply_ | uint256 | The total supply of the token. |

