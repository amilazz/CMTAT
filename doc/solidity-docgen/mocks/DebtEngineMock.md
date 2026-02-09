# Solidity API

## IDebtEngineMock

### setDebt

```solidity
function setDebt(struct ICMTATDebt.DebtInformation debt_) external
```

### setCreditEvents

```solidity
function setCreditEvents(struct ICMTATCreditEvents.CreditEvents creditEvents) external
```

## DebtEngineMock

### debt

```solidity
function debt() external view returns (struct ICMTATDebt.DebtInformation)
```

Returns debt information

### creditEvents

```solidity
function creditEvents() external view returns (struct ICMTATCreditEvents.CreditEvents)
```

Returns credit events

### setDebt

```solidity
function setDebt(struct ICMTATDebt.DebtInformation debt_) external
```

### setCreditEvents

```solidity
function setCreditEvents(struct ICMTATCreditEvents.CreditEvents creditEvents_) external
```

