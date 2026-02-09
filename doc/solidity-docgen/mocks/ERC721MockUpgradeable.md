# Solidity API

## ERC721MockUpgradeable

_This is an example contract implementation of NFToken._

### CMTAT_InvalidTransfer

```solidity
error CMTAT_InvalidTransfer(address from, address to, uint256 tokenId)
```

### initialize

```solidity
function initialize(string name_, string symbol_, address admin, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, contract IERC1643 documentEngine) public virtual
```

### mint

```solidity
function mint(address to, uint256 tokenId) public
```

Mints a new NFT.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| to | address | The address that will own the minted NFT. |
| tokenId | uint256 | NFT tokenId |

### burn

```solidity
function burn(uint256 tokenId) external
```

### safeTransferFrom

```solidity
function safeTransferFrom(address from, address to, uint256 tokenId, bytes data) public virtual
```

_Safely transfers `tokenId` token from `from` to `to`.

Requirements:

- `from` cannot be the zero address.
- `to` cannot be the zero address.
- `tokenId` token must exist and be owned by `from`.
- If the caller is not `from`, it must be approved to move this token by either {approve} or {setApprovalForAll}.
- If `to` refers to a smart contract, it must implement {IERC721Receiver-onERC721Received}, which is called upon
  a safe transfer.

Emits a {Transfer} event._

### transferFrom

```solidity
function transferFrom(address from, address to, uint256 tokenId) public
```

_Transfers `tokenId` token from `from` to `to`.

WARNING: Note that the caller is responsible to confirm that the recipient is capable of receiving ERC-721
or else they may be permanently lost. Usage of {safeTransferFrom} prevents loss, though the caller must
understand this adds an external call which potentially creates a reentrancy vulnerability.

Requirements:

- `from` cannot be the zero address.
- `to` cannot be the zero address.
- `tokenId` token must be owned by `from`.
- If the caller is not `from`, it must be approved to move this token by either {approve} or {setApprovalForAll}.

Emits a {Transfer} event._

### supportsInterface

```solidity
function supportsInterface(bytes4 interfaceId) public view virtual returns (bool)
```

### _authorizePause

```solidity
function _authorizePause() internal virtual
```

### _authorizeDeactivate

```solidity
function _authorizeDeactivate() internal virtual
```

### _authorizeFreeze

```solidity
function _authorizeFreeze() internal virtual
```

