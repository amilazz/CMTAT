# Solidity API

## IERC20Allowance

Interface for emitting spend-related events in ERC-20 based tokens.

### Spend

```solidity
event Spend(address account, address spender, uint256 value)
```

Emitted when a `spender` spends a `value` amount of tokens on behalf of an `account`.

_- This event is similar in semantics to the ERC-20 `Approval` event.
Approval(address indexed _owner, address indexed _spender, uint256 _value)
- It represents a reduction in the spender’s allowance granted by the account.
- Can also be used for function which uses the allowance, e.g.`burnFrom_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The owner of the tokens whose allowance is being spent. |
| spender | address | The address authorized to spend the tokens. |
| value | uint256 | The amount of tokens that were spent. |

