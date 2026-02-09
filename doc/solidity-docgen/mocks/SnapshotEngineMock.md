# Solidity API

## SnapshotEngineMock

### erc20

```solidity
contract ERC20Upgradeable erc20
```

### constructor

```solidity
constructor(contract ERC20Upgradeable erc20_, address admin) public
```

### SNAPSHOOTER_ROLE

```solidity
bytes32 SNAPSHOOTER_ROLE
```

### setERC20

```solidity
function setERC20(contract ERC20Upgradeable erc20_) public
```

### hasRole

```solidity
function hasRole(bytes32 role, address account) public view virtual returns (bool)
```

_Returns `true` if `account` has been granted `role`._

### operateOnTransfer

```solidity
function operateOnTransfer(address from, address to, uint256 balanceFrom, uint256 balanceTo, uint256 totalSupply) public
```

_Update balance and/or total supply snapshots before the values are modified. This is implemented
in the _beforeTokenTransfer hook, which is executed for _mint, _burn, and _transfer operations._

### snapshotInfo

```solidity
function snapshotInfo(uint256 time, address owner) public view returns (uint256 ownerBalance, uint256 totalSupply)
```

Return snapshotBalanceOf and snapshotTotalSupply to avoid multiple calls

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| ownerBalance | uint256 | ,  totalSupply - see snapshotBalanceOf and snapshotTotalSupply |
| totalSupply | uint256 |  |

### snapshotInfoBatch

```solidity
function snapshotInfoBatch(uint256 time, address[] addresses) public view returns (uint256[] ownerBalances, uint256 totalSupply)
```

Return snapshotBalanceOf for each address in the array and the total supply

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| ownerBalances | uint256[] | array with the balance of each address, the total supply |
| totalSupply | uint256 |  |

### snapshotInfoBatch

```solidity
function snapshotInfoBatch(uint256[] times, address[] addresses) public view returns (uint256[][] ownerBalances, uint256[] totalSupply)
```

Return snapshotBalanceOf for each address in the array and the total supply

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| ownerBalances | uint256[][] | array with the balance of each address, the total supply |
| totalSupply | uint256[] |  |

### snapshotBalanceOf

```solidity
function snapshotBalanceOf(uint256 time, address owner) public view returns (uint256)
```

Return the number of tokens owned by the given owner at the time when the snapshot with the given time was created.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | uint256 | value stored in the snapshot, or the actual balance if no snapshot |

### snapshotTotalSupply

```solidity
function snapshotTotalSupply(uint256 time) public view returns (uint256)
```

_See {OpenZeppelin - ERC20Snapshot}
Retrieves the total supply at the specified time._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | uint256 | value stored in the snapshot, or the actual totalSupply if no snapshot |

### scheduleSnapshot

```solidity
function scheduleSnapshot(uint256 time) public
```

Schedule a snapshot at the given time specified as a number of seconds since epoch.
The time cannot be before the time of the latest scheduled, but not yet created snapshot.

### scheduleSnapshotNotOptimized

```solidity
function scheduleSnapshotNotOptimized(uint256 time) public
```

Schedule a snapshot at the given time specified as a number of seconds since epoch.
The time cannot be before the time of the latest scheduled, but not yet created snapshot.

### rescheduleSnapshot

```solidity
function rescheduleSnapshot(uint256 oldTime, uint256 newTime) public
```

@notice
Reschedule the scheduled snapshot, but not yet created snapshot with the given oldTime to be created at the given newTime specified as a number of seconds since epoch. 
The newTime cannot be before the time of the previous scheduled, but not yet created snapshot, or after the time fo the next scheduled snapshot.

### unscheduleLastSnapshot

```solidity
function unscheduleLastSnapshot(uint256 time) public
```

Cancel creation of the scheduled snapshot, but not yet created snapshot with the given time. 
There should not be any other snapshots scheduled after this one.

### unscheduleSnapshotNotOptimized

```solidity
function unscheduleSnapshotNotOptimized(uint256 time) public
```

Cancel creation of the scheduled snapshot, but not yet created snapshot with the given time.

