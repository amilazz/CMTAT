# Solidity API

## IERC721Batch

Batch operations for ERC-721 style tokens.

_This interface is specific to the CMTAT ERC-721 deployment path. Each batch
function preserves the semantics of the corresponding single-token operation while
reducing transaction overhead._

### BatchMint

```solidity
event BatchMint(address minter, address[] recipients, uint256[] tokenIds)
```

Emitted when tokens are minted in batch.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| minter | address | The address that initiated the batch mint. |
| recipients | address[] | The list of addresses receiving minted tokens. |
| tokenIds | uint256[] | The list of tokenIds minted to each recipient. |

### BatchBurn

```solidity
event BatchBurn(address burner, address[] owners, uint256[] tokenIds, bytes data)
```

Emitted when tokens are burned in batch.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| burner | address | The address that initiated the batch burn. |
| owners | address[] | The list of owners whose tokens were burned. |
| tokenIds | uint256[] | The list of tokenIds burned from each owner. |
| data | bytes | Optional metadata associated with the burn batch. |

### BatchTransfer

```solidity
event BatchTransfer(address operator, address from, address[] recipients, uint256[] tokenIds)
```

Emitted when tokens are transferred in batch.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| operator | address | The address that initiated the batch transfer. |
| from | address | The address that owned the tokens prior to transfer. |
| recipients | address[] | The list of recipients. |
| tokenIds | uint256[] | The list of tokenIds transferred. |

### batchMint

```solidity
function batchMint(address[] recipients, uint256[] tokenIds) external
```

Mints multiple ERC-721 tokens in a single transaction.

_`recipients` and `tokenIds` are expected to have the same non-zero length._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| recipients | address[] | The list of recipients. |
| tokenIds | uint256[] | The list of tokenIds to mint. |

### batchBurn

```solidity
function batchBurn(address[] owners, uint256[] tokenIds, bytes data) external
```

Burns multiple ERC-721 tokens in a single transaction.

_`owners` and `tokenIds` are expected to have the same non-zero length._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| owners | address[] | The list of owners expected to own each tokenId. |
| tokenIds | uint256[] | The list of tokenIds to burn. |
| data | bytes | Optional metadata associated with the burn batch. |

### batchTransferFrom

```solidity
function batchTransferFrom(address from, address[] recipients, uint256[] tokenIds) external
```

Transfers multiple ERC-721 tokens in a single transaction.

_`recipients` and `tokenIds` are expected to have the same non-zero length._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | The address that owns the tokens. |
| recipients | address[] | The list of recipients. |
| tokenIds | uint256[] | The list of tokenIds to transfer. |

