# Solidity API

## ERC721AutoIdModule

Provides sequential tokenId generation for ERC-721 deployments.

_This module tracks the next auto-generated tokenId in ERC-7201 storage so the
auto-mint sequence remains stable across upgrades._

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

_The configured value becomes the first tokenId returned by {mintAuto}._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| startTokenId | uint256 | The first tokenId to use for auto-minting. |

### nextTokenId

```solidity
function nextTokenId() public view returns (uint256 tokenId_)
```

Returns the next auto-generated tokenId.

_This function is read-only and does not consume the value._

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

_Ensures the next tokenId is strictly greater than the minted tokenId.
Manual minting can skip ahead in the sequence; this hook prevents a later auto-mint
from reusing an already-issued tokenId._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| mintedTokenId | uint256 | The tokenId just minted manually. |

