# Solidity API

## ERC721MintModule

Public minting surface for the CMTAT ERC-721 flow.

_Exposes single and batch mint operations while delegating authorization and
low-level mint semantics to derived contracts._

### MINTER_ROLE

```solidity
bytes32 MINTER_ROLE
```

Role required to mint tokens.

### onlyMinter

```solidity
modifier onlyMinter()
```

_Restricts access to accounts authorized to mint._

### mint

```solidity
function mint(address to, uint256 tokenId) public virtual
```

Mints a token with a caller-specified tokenId.

_This is the direct minting path for deployments that want externally supplied
tokenIds instead of auto-generated ones._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| to | address | Recipient of the new token. |
| tokenId | uint256 | Unique tokenId to mint. @custom:access-control - the caller must have the `MINTER_ROLE`. |

### mint

```solidity
function mint(address account, uint256 value, bytes data) public virtual
```

Mints a token using the IERC5679 interface.

_For ERC-721 deployments, `value` is interpreted as `tokenId`._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | Recipient of the minted token. |
| value | uint256 | TokenId to mint. |
| data | bytes | Unused data field for IERC5679 compatibility. @custom:access-control - the caller must have the `MINTER_ROLE`. |

### batchMint

```solidity
function batchMint(address[] recipients, uint256[] tokenIds) public virtual
```

Mints multiple tokens in a single call.

_`recipients` and `tokenIds` must have the same non-zero length._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| recipients | address[] | Recipients of the new tokens. |
| tokenIds | uint256[] | TokenIds to mint. @custom:access-control - the caller must have the `MINTER_ROLE`. |

### _authorizeMint

```solidity
function _authorizeMint() internal virtual
```

_Authorization hook for minting. Must enforce {MINTER_ROLE}._

