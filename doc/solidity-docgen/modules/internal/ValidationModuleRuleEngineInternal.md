# Solidity API

## ValidationModuleRuleEngineInternal

### RuleEngine

```solidity
event RuleEngine(contract IRuleEngine newRuleEngine)
```

Emitted when a new RuleEngine contract is set.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newRuleEngine | contract IRuleEngine | The address of the RuleEngine that was configured. |

### ValidationModuleRuleEngineStorage

```solidity
struct ValidationModuleRuleEngineStorage {
  contract IRuleEngine _ruleEngine;
}
```

### __ValidationRuleEngine_init_unchained

```solidity
function __ValidationRuleEngine_init_unchained(contract IRuleEngine ruleEngine_) internal
```

### ruleEngine

```solidity
function ruleEngine() public view returns (contract IRuleEngine)
```

Returns the current RuleEngine contract used for validation.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | contract IRuleEngine | ruleEngine_ The address of the active RuleEngine. |

### _setRuleEngine

```solidity
function _setRuleEngine(contract IRuleEngine ruleEngine_) internal virtual
```

