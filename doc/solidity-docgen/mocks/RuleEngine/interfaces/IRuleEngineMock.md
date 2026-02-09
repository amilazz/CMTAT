# Solidity API

## IRuleEngineMock

### setRules

```solidity
function setRules(contract IRule[] rules_) external
```

_define the rules, the precedent rules will be overwritten_

### rulesCount

```solidity
function rulesCount() external view returns (uint256)
```

_return the number of rules_

### rule

```solidity
function rule(uint256 ruleId) external view returns (contract IRule)
```

_return the rule at the index specified by ruleId_

### rules

```solidity
function rules() external view returns (contract IRule[])
```

_return all the rules_

