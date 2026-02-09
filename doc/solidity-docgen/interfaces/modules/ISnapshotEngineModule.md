# Solidity API

## ISnapshotEngineModule

Minimal interface for integrating a snapshot engine module.

_Provides methods to set and retrieve a snapshot engine used for capturing and referencing token states._

### SnapshotEngine

```solidity
event SnapshotEngine(contract ISnapshotEngine newSnapshotEngine)
```

Emitted when a new snapshot engine is set.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newSnapshotEngine | contract ISnapshotEngine | The address of the newly assigned snapshot engine contract. |

### CMTAT_SnapshotModule_SameValue

```solidity
error CMTAT_SnapshotModule_SameValue()
```

_Reverts if the new snapshot engine is the same as the current one._

### setSnapshotEngine

```solidity
function setSnapshotEngine(contract ISnapshotEngine snapshotEngine_) external
```

Sets the address of the snapshot engine contract.

_The snapshot engine is responsible for recording historical balances and supply snapshots.
Emits a {SnapshotEngine} event.
Reverts with {CMTAT_SnapshotModule_SameValue} if the new engine is the same as the current one._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| snapshotEngine_ | contract ISnapshotEngine | The new snapshot engine contract address to set. |

### snapshotEngine

```solidity
function snapshotEngine() external view returns (contract ISnapshotEngine)
```

Returns the currently set snapshot engine.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | contract ISnapshotEngine | The address of the active snapshot engine contract. |

