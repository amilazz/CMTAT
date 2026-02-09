# Solidity API

## ERC721AutoIdModule

Provides sequential tokenId generation for ERC-721 deployments.

### NextTokenId

```solidity
event NextTokenId(uint256 nextTokenId)
```

Emitted when the next tokenId value is updated.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| nextTokenId | uint256 | The next tokenId that will be assigned by auto-minting. |

### ERC721AutoIdModuleStorage

_ERC-7201 storage layout for auto-id state._

```solidity
struct ERC721AutoIdModuleStorage {
  uint256 _nextTokenId;
}
```

### __ERC721AutoIdModule_init_unchained

```solidity
function __ERC721AutoIdModule_init_unchained(uint256 startTokenId) internal
```

Initializes the auto-id state.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| startTokenId | uint256 | The first tokenId to use for auto-minting. |

### nextTokenId

```solidity
function nextTokenId() public view returns (uint256 tokenId_)
```

Returns the next auto-generated tokenId.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| tokenId_ | uint256 | The next tokenId that will be minted via auto-id functions. |

### _consumeNextTokenId

```solidity
function _consumeNextTokenId() internal returns (uint256 tokenId_)
```

_Consumes and increments the next tokenId, emitting {NextTokenId}._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| tokenId_ | uint256 | The tokenId to mint. |

### _syncNextTokenId

```solidity
function _syncNextTokenId(uint256 mintedTokenId) internal
```

_Ensures the next tokenId is strictly greater than the minted tokenId._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| mintedTokenId | uint256 | The tokenId just minted manually. |

