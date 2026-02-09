# Solidity API

## ValidationModuleRuleEngine

_Validation module with RuleEngine

Useful for to restrict and validate transfers_

### CMTAT_ValidationModule_SameValue

```solidity
error CMTAT_ValidationModule_SameValue()
```

Reverts if attempting to set the RuleEngine to its current value.

### onlyRuleEngineManager

```solidity
modifier onlyRuleEngineManager()
```

### setRuleEngine

```solidity
function setRuleEngine(contract IRuleEngine ruleEngine_) public virtual
```

Updates the RuleEngine used for validation/compliance transfer logic.

_Reverts with `CMTAT_ValidationModule_SameValue` if the new RuleEngine is the same as the current one.
Requirements:
- Caller must have `DEFAULT_ADMIN_ROLE`.
Emits a {RuleEngine} event._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| ruleEngine_ | contract IRuleEngine | The new RuleEngine contract to set. @custom:access-control - The caller must have the `DEFAULT_ADMIN_ROLE`. |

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

### _canTransfer

```solidity
function _canTransfer(address from, address to, uint256 value) internal view virtual returns (bool)
```

### _canTransferFrom

```solidity
function _canTransferFrom(address spender, address from, address to, uint256 value) internal view virtual returns (bool)
```

### _canTransferFromWithRuleEngine

```solidity
function _canTransferFromWithRuleEngine(address spender, address from, address to, uint256 value) internal view virtual returns (bool)
```

### _canTransferWithRuleEngine

```solidity
function _canTransferWithRuleEngine(address from, address to, uint256 value) internal view virtual returns (bool)
```

### _authorizeRuleEngineManagement

```solidity
function _authorizeRuleEngineManagement() internal virtual
```

### _transferred

```solidity
function _transferred(address spender, address from, address to, uint256 value) internal virtual returns (bool)
```

