# Solidity API

## SnapshotModuleBase

_Base for the Snapshot module

Useful to take a snapshot of token holder balance and total supply at a specific time
Inspired by Openzeppelin - ERC20Snapshot but use the time as Id instead of a counter.
Contrary to OpenZeppelin, the function _getCurrentSnapshotId is not available 
 because overriding this function can break the contract._

### Snapshots

```solidity
struct Snapshots {
  uint256[] ids;
  uint256[] values;
}
```

### SnapshotSchedule

```solidity
event SnapshotSchedule(uint256 oldTime, uint256 newTime)
```

Emitted when the snapshot with the specified oldTime was scheduled or rescheduled at the specified newTime.

### SnapshotUnschedule

```solidity
event SnapshotUnschedule(uint256 time)
```

Emitted when the scheduled snapshot with the specified time was cancelled.

### SnapshotModuleBaseStorage

```solidity
struct SnapshotModuleBaseStorage {
  mapping(address => struct SnapshotModuleBase.Snapshots) _accountBalanceSnapshots;
  struct SnapshotModuleBase.Snapshots _totalSupplySnapshots;
  uint256 _currentSnapshotTime;
  uint256 _currentSnapshotIndex;
  uint256[] _scheduledSnapshots;
}
```

### __SnapshotModuleBase_init_unchained

```solidity
function __SnapshotModuleBase_init_unchained() internal
```

### getAllSnapshots

```solidity
function getAllSnapshots() public view returns (uint256[])
```

Get all snapshots

### getNextSnapshots

```solidity
function getNextSnapshots() public view returns (uint256[])
```

_Get the next scheduled snapshots_

### _scheduleSnapshot

```solidity
function _scheduleSnapshot(uint256 time) internal
```

_schedule a snapshot at the specified time
You can only add a snapshot after the last previous_

### _scheduleSnapshotNotOptimized

```solidity
function _scheduleSnapshotNotOptimized(uint256 time) internal
```

_schedule a snapshot at the specified time_

### _rescheduleSnapshot

```solidity
function _rescheduleSnapshot(uint256 oldTime, uint256 newTime) internal
```

_reschedule a scheduled snapshot at the specified newTime_

### _unscheduleLastSnapshot

```solidity
function _unscheduleLastSnapshot(uint256 time) internal
```

_unschedule the last scheduled snapshot_

### _unscheduleSnapshotNotOptimized

```solidity
function _unscheduleSnapshotNotOptimized(uint256 time) internal
```

_unschedule (remove) a scheduled snapshot in three steps:
- search the snapshot in the list
- If found, move all next snapshots one position to the left
- Reduce the array size by deleting the last snapshot_

### _valueAt

```solidity
function _valueAt(uint256 time, struct SnapshotModuleBase.Snapshots snapshots) internal view returns (bool snapshotExist, uint256 value)
```

_See {OpenZeppelin - ERC20Snapshot}_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| time | uint256 | where we want a snapshot |
| snapshots | struct SnapshotModuleBase.Snapshots | the struct where are stored the snapshots |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| snapshotExist | bool | true if a snapshot is found, false otherwise value 0 if no snapshot, balance value if a snapshot exists |
| value | uint256 |  |

### _updateSnapshot

```solidity
function _updateSnapshot(struct SnapshotModuleBase.Snapshots snapshots, uint256 currentValue) internal
```

_Inside a struct Snapshots:
- Update the array ids to the current Snapshot time if this one is greater than the snapshot times stored in ids.
- Update the value to the corresponding value._

### _setCurrentSnapshot

```solidity
function _setCurrentSnapshot() internal
```

@dev
Set the currentSnapshotTime by retrieving the most recent snapshot
if a snapshot exists, clear all past scheduled snapshot

### _updateAccountSnapshot

```solidity
function _updateAccountSnapshot(address account, uint256 accountBalance) internal
```

_See {OpenZeppelin - ERC20Snapshot}_

### _updateTotalSupplySnapshot

```solidity
function _updateTotalSupplySnapshot(uint256 totalSupply) internal
```

_See {OpenZeppelin - ERC20Snapshot}_

### _snapshotBalanceOf

```solidity
function _snapshotBalanceOf(uint256 time, address owner, uint256 ownerBalance) internal view returns (uint256)
```

Return the number of tokens owned by the given owner at the time when the snapshot with the given time was created.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | uint256 | value stored in the snapshot, or the actual balance if no snapshot |

### _snapshotTotalSupply

```solidity
function _snapshotTotalSupply(uint256 time, uint256 totalSupply) internal view returns (uint256)
```

_See {OpenZeppelin - ERC20Snapshot}
Retrieves the total supply at the specified time._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | uint256 | value stored in the snapshot, or the actual totalSupply if no snapshot |

### _checkTimeInThePast

```solidity
function _checkTimeInThePast(uint256 time) internal view
```

### _checkTimeSnapshotAlreadyDone

```solidity
function _checkTimeSnapshotAlreadyDone(uint256 time) internal view
```

### _getSnapshotModuleBaseStorage

```solidity
function _getSnapshotModuleBaseStorage() internal pure returns (struct SnapshotModuleBase.SnapshotModuleBaseStorage $)
```

