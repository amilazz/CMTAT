# Solidity API

## SnapshotErrors

### CMTAT_SnapshotModule_SnapshotScheduledInThePast

```solidity
error CMTAT_SnapshotModule_SnapshotScheduledInThePast(uint256 time, uint256 timestamp)
```

### CMTAT_SnapshotModule_SnapshotTimestampBeforeLastSnapshot

```solidity
error CMTAT_SnapshotModule_SnapshotTimestampBeforeLastSnapshot(uint256 time, uint256 lastSnapshotTimestamp)
```

### CMTAT_SnapshotModule_SnapshotTimestampAfterNextSnapshot

```solidity
error CMTAT_SnapshotModule_SnapshotTimestampAfterNextSnapshot(uint256 time, uint256 nextSnapshotTimestamp)
```

### CMTAT_SnapshotModule_SnapshotTimestampBeforePreviousSnapshot

```solidity
error CMTAT_SnapshotModule_SnapshotTimestampBeforePreviousSnapshot(uint256 time, uint256 previousSnapshotTimestamp)
```

### CMTAT_SnapshotModule_SnapshotAlreadyExists

```solidity
error CMTAT_SnapshotModule_SnapshotAlreadyExists()
```

### CMTAT_SnapshotModule_SnapshotAlreadyDone

```solidity
error CMTAT_SnapshotModule_SnapshotAlreadyDone()
```

### CMTAT_SnapshotModule_NoSnapshotScheduled

```solidity
error CMTAT_SnapshotModule_NoSnapshotScheduled()
```

### CMTAT_SnapshotModule_SnapshotNotFound

```solidity
error CMTAT_SnapshotModule_SnapshotNotFound()
```

