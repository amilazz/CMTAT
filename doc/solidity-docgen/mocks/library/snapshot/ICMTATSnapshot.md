# Solidity API

## ICMTATSnapshot

minimum interface to represent a CMTAT with snapshot

### snapshotBalanceOf

```solidity
function snapshotBalanceOf(uint256 time, address owner) external view returns (uint256)
```

Return the number of tokens owned by the given owner at the time when the snapshot with the given time was created.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | uint256 | value stored in the snapshot, or the actual balance if no snapshot |

### snapshotTotalSupply

```solidity
function snapshotTotalSupply(uint256 time) external view returns (uint256)
```

_See {OpenZeppelin - ERC20Snapshot}
Retrieves the total supply at the specified time._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | uint256 | value stored in the snapshot, or the actual totalSupply if no snapshot |

### snapshotInfo

```solidity
function snapshotInfo(uint256 time, address owner) external view returns (uint256 ownerBalance, uint256 totalSupply)
```

Return snapshotBalanceOf and snapshotTotalSupply to avoid multiple calls

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| ownerBalance | uint256 | ,  totalSupply - see snapshotBalanceOf and snapshotTotalSupply |
| totalSupply | uint256 |  |

### snapshotInfoBatch

```solidity
function snapshotInfoBatch(uint256 time, address[] addresses) external view returns (uint256[] ownerBalances, uint256 totalSupply)
```

Return snapshotBalanceOf for each address in the array and the total supply

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| ownerBalances | uint256[] | array with the balance of each address, the total supply |
| totalSupply | uint256 |  |

### snapshotInfoBatch

```solidity
function snapshotInfoBatch(uint256[] times, address[] addresses) external view returns (uint256[][] ownerBalances, uint256[] totalSupply)
```

Return snapshotBalanceOf for each address in the array and the total supply

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| ownerBalances | uint256[][] | array with the balance of each address, the total supply |
| totalSupply | uint256[] |  |

