# Solidity API

## IDebtModule

interface to represent DebtModule (debt information and credit events.)

### DebtLogEvent

```solidity
event DebtLogEvent()
```

Emitted when the whole debt information are updated

### CreditEventsLogEvent

```solidity
event CreditEventsLogEvent()
```

Emitted when the credit events are updated.

### DebtInstrumentLogEvent

```solidity
event DebtInstrumentLogEvent()
```

Emitted when only the debt instrument is updated

### setDebtInstrument

```solidity
function setDebtInstrument(struct ICMTATDebt.DebtInstrument debtInstrument_) external
```

Sets only the debt instrument data.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| debtInstrument_ | struct ICMTATDebt.DebtInstrument | The debt instrument to store. |

### setDebt

```solidity
function setDebt(struct ICMTATDebt.DebtInformation debt_) external
```

Sets the debt information.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| debt_ | struct ICMTATDebt.DebtInformation | The debt data to store. |

### setCreditEvents

```solidity
function setCreditEvents(struct ICMTATCreditEvents.CreditEvents creditEvents_) external
```

Sets the credit events information.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| creditEvents_ | struct ICMTATCreditEvents.CreditEvents | The credit events to store. |

