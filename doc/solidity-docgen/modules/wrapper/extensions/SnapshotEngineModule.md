# Solidity API

## SnapshotEngineModule

### SNAPSHOOTER_ROLE

```solidity
bytes32 SNAPSHOOTER_ROLE
```

### SnapshotEngineModuleStorage

```solidity
struct SnapshotEngineModuleStorage {
  contract ISnapshotEngine _snapshotEngine;
}
```

### onlySnapshooter

```solidity
modifier onlySnapshooter()
```

### __SnapshotEngineModule_init_unchained

```solidity
function __SnapshotEngineModule_init_unchained(contract ISnapshotEngine snapshotEngine_) internal virtual
```

@dev

- The grant to the admin role is done by AccessControlDefaultAdminRules
- The control of the zero address is done by AccessControlDefaultAdminRules

### setSnapshotEngine

```solidity
function setSnapshotEngine(contract ISnapshotEngine snapshotEngine_) public virtual
```

Sets the snapshot engine contract.
@custom:access-control
- The caller must have the `SNAPSHOOTER_ROLE`.

### snapshotEngine

```solidity
function snapshotEngine() public view virtual returns (contract ISnapshotEngine)
```

Returns the currently set snapshot engine.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | contract ISnapshotEngine | The address of the active snapshot engine contract. |

### _setSnapshotEngine

```solidity
function _setSnapshotEngine(struct SnapshotEngineModule.SnapshotEngineModuleStorage $, contract ISnapshotEngine snapshotEngine_) internal virtual
```

### _authorizeSnapshots

```solidity
function _authorizeSnapshots() internal virtual
```

