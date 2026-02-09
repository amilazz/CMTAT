# Solidity API

## DebtModule

_Set Debt and Credit Events info_

### DEBT_ROLE

```solidity
bytes32 DEBT_ROLE
```

### DebtModuleStorage

```solidity
struct DebtModuleStorage {
  struct ICMTATDebt.DebtInformation _debt;
  struct ICMTATCreditEvents.CreditEvents _creditEvents;
  contract IDebtEngine _debtEngine;
}
```

### onlyDebtManager

```solidity
modifier onlyDebtManager()
```

### setCreditEvents

```solidity
function setCreditEvents(struct ICMTATCreditEvents.CreditEvents creditEvents_) public
```

Updates the credit events metadata.

_The values of all attributes will be changed even if the new values are the same as the current ones
@custom:access-control
- the caller must have the `DEBT_ROLE`._

### setDebt

```solidity
function setDebt(struct ICMTATDebt.DebtInformation debt_) public virtual
```

Updates the debt information.
@custom:access-control
- the caller must have the `DEBT_ROLE`.

### setDebtInstrument

```solidity
function setDebtInstrument(struct ICMTATDebt.DebtInstrument debtInstrument_) public virtual
```

Updates the debt instrument details.
@custom:access-control
- the caller must have the `DEBT_ROLE`.

### creditEvents

```solidity
function creditEvents() public view virtual returns (struct ICMTATCreditEvents.CreditEvents creditEvents_)
```

Returns credit events

### debt

```solidity
function debt() public view virtual returns (struct ICMTATDebt.DebtInformation debtInformation_)
```

Returns debt information

### _authorizeDebtManagement

```solidity
function _authorizeDebtManagement() internal virtual
```

### _getDebtModuleStorage

```solidity
function _getDebtModuleStorage() internal pure returns (struct DebtModule.DebtModuleStorage $)
```

