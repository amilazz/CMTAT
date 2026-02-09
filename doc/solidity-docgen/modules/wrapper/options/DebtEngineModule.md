# Solidity API

## DebtEngineModule

_Retrieve debt and creditEvents information from a debtEngine_

### DebtEngine

```solidity
event DebtEngine(contract IDebtEngine newDebtEngine)
```

Emitted when a new DebtEngine is set.

_Indicates that the contract will delegate debt logic to a new external engine._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newDebtEngine | contract IDebtEngine | The address of the new debt engine contract. |

### CMTAT_DebtEngineModule_SameValue

```solidity
error CMTAT_DebtEngineModule_SameValue()
```

### setDebtEngine

```solidity
function setDebtEngine(contract IDebtEngine debtEngine_) public virtual
```

Sets a new external DebtEngine contract to delegate debt logic.

_Only callable by accounts with the `DEBT_ROLE`.
Emits a {DebtEngine} event upon successful update._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| debtEngine_ | contract IDebtEngine | The address of the new DebtEngine contract. @custom:access-control - the caller must have the `DEBT_ROLE`. |

### creditEvents

```solidity
function creditEvents() public view virtual returns (struct ICMTATCreditEvents.CreditEvents creditEvents_)
```

Returns the current credit events information.

_Delegates to the external DebtEngine if set; otherwise returns the base implementation from DebtModule._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| creditEvents_ | struct ICMTATCreditEvents.CreditEvents | The current credit events structure. |

### debt

```solidity
function debt() public view virtual returns (struct ICMTATDebt.DebtInformation debtInformation_)
```

Returns the current debt information.

_Delegates to the external DebtEngine if set; otherwise returns the base implementation from DebtModule._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| debtInformation_ | struct ICMTATDebt.DebtInformation | The current debt data structure. |

### debtEngine

```solidity
function debtEngine() public view virtual returns (contract IDebtEngine debtEngine_)
```

Returns the address of the currently active DebtEngine.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| debtEngine_ | contract IDebtEngine | The contract address of the debt engine in use. |

### _setDebtEngine

```solidity
function _setDebtEngine(struct DebtModule.DebtModuleStorage $, contract IDebtEngine debtEngine_) internal
```

