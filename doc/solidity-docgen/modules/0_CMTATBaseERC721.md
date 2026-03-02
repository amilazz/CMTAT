# Solidity API

## CMTATBaseERC721Common

Shared ERC-721 foundation for CMTAT deployments.

_This base composes minting, burning, auto-generated tokenIds, document metadata,
snapshot integration, and access control. Compliance policy is intentionally left to
derived contracts through the {_checkTransferred} hook._

### CMTAT_TransferModule_EmptyRecipients

```solidity
error CMTAT_TransferModule_EmptyRecipients()
```

Reverts when the recipients array is empty during batch transfer.

### CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch

```solidity
error CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch()
```

Reverts when recipients and tokenIds arrays have mismatched lengths during batch transfer.

### ERC721SupplyStorage

_ERC-7201 storage layout for ERC-721 total supply._

```solidity
struct ERC721SupplyStorage {
  uint256 _totalSupply;
}
```

### initialize

```solidity
function initialize(address admin, struct ICMTATConstructor.ERC721Attributes ERC721Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, struct ICMTATConstructor.Engine engines_) public virtual
```

Initializes the ERC-721 CMTAT instance.

_This entrypoint is called by proxies during deployment and by the standalone
constructor during direct deployments._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| admin | address | Address of the admin of contract (access control). |
| ERC721Attributes_ | struct ICMTATConstructor.ERC721Attributes | ERC-721 name, symbol, and auto-mint start tokenId. |
| extraInformationAttributes_ | struct ICMTATConstructor.ExtraInformationAttributes | TokenId, terms, information metadata. |
| engines_ | struct ICMTATConstructor.Engine | External engines (rule, snapshot, document). |

### __CMTAT_init

```solidity
function __CMTAT_init(address admin, struct ICMTATConstructor.ERC721Attributes ERC721Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, struct ICMTATConstructor.Engine engines_) internal virtual
```

_Executes the full initialization sequence for the composed ERC-721 stack.
The sequence is split into OpenZeppelin state, internal validation hooks, and
wrapper modules so derived contracts can override each stage cleanly._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| admin | address | Address of the admin of contract (access control). |
| ERC721Attributes_ | struct ICMTATConstructor.ERC721Attributes | ERC-721 name, symbol, and auto-mint start tokenId. |
| extraInformationAttributes_ | struct ICMTATConstructor.ExtraInformationAttributes | TokenId, terms, information metadata. |
| engines_ | struct ICMTATConstructor.Engine | External engines (rule, snapshot, document). |

### __CMTAT_openzeppelin_init_unchained

```solidity
function __CMTAT_openzeppelin_init_unchained(struct ICMTATConstructor.ERC721Attributes ERC721Attributes_) internal virtual
```

_Initializes the OpenZeppelin inheritance tree for the ERC-721 deployment path._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| ERC721Attributes_ | struct ICMTATConstructor.ERC721Attributes | ERC-721 name and symbol configuration. |

### __CMTAT_pausable_init_unchained

```solidity
function __CMTAT_pausable_init_unchained() internal virtual
```

_Hook used by derived contracts to initialize pausable state when required._

### __CMTAT_internal_init_unchained

```solidity
function __CMTAT_internal_init_unchained(struct ICMTATConstructor.Engine engines_) internal virtual
```

_Initializes internal CMTAT modules.
Override this hook in derived contracts to wire additional internal modules such as
rule-engine validation._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| engines_ | struct ICMTATConstructor.Engine | External engines (rule, snapshot, document). |

### __CMTAT_modules_init_unchained

```solidity
function __CMTAT_modules_init_unchained(address admin, struct ICMTATConstructor.ERC721Attributes ERC721Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, struct ICMTATConstructor.Engine engines_) internal virtual
```

_Initializes wrapper modules and default metadata engines for the ERC-721 stack._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| admin | address | Address of the admin of contract (access control). |
| ERC721Attributes_ | struct ICMTATConstructor.ERC721Attributes | ERC-721 name, symbol, and auto-mint start tokenId. |
| extraInformationAttributes_ | struct ICMTATConstructor.ExtraInformationAttributes | TokenId, terms, information metadata. |
| engines_ | struct ICMTATConstructor.Engine | External engines (rule, snapshot, document). |

### mintAuto

```solidity
function mintAuto(address to) public virtual returns (uint256 tokenId)
```

Mints a new token using an auto-generated tokenId.

_TokenIds are sequential and start at the `startTokenId` configured during
initialization._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| to | address | Recipient of the minted token. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| tokenId | uint256 | The minted tokenId. @custom:access-control - the caller must have the `MINTER_ROLE`. |

### batchMintAuto

```solidity
function batchMintAuto(address[] recipients) public virtual returns (uint256[] tokenIds)
```

Mints multiple tokens using auto-generated tokenIds.

_TokenIds are allocated in order and returned in the same order as `recipients`._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| recipients | address[] | List of recipients. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| tokenIds | uint256[] | The minted tokenIds in the same order as `recipients`. @custom:access-control - the caller must have the `MINTER_ROLE`. |

### batchTransferFrom

```solidity
function batchTransferFrom(address from, address[] recipients, uint256[] tokenIds) public virtual
```

Transfers multiple ERC-721 tokens in a single call.

_Uses {transferFrom} for each tokenId so approval checks, transfer restrictions,
and receiver hooks all run exactly as they do for individual transfers._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | Current owner of the tokens. |
| recipients | address[] | List of recipients for each tokenId. |
| tokenIds | uint256[] | TokenIds to transfer. |

### transferFrom

```solidity
function transferFrom(address from, address to, uint256 tokenId) public virtual
```

Transfers a token with compliance validation.

_The transfer is validated through {_checkTransferred} before the underlying
ERC-721 transfer is executed._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | Current owner of the token. |
| to | address | Recipient of the token. |
| tokenId | uint256 | TokenId to transfer. |

### safeTransferFrom

```solidity
function safeTransferFrom(address from, address to, uint256 tokenId, bytes data) public virtual
```

Safely transfers a token with compliance validation.

_The transfer is validated through {_checkTransferred} before the underlying
ERC-721 safe transfer is executed._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | Current owner of the token. |
| to | address | Recipient of the token. |
| tokenId | uint256 | TokenId to transfer. |
| data | bytes | Optional data forwarded to the receiver contract. |

### totalSupply

```solidity
function totalSupply() public view returns (uint256)
```

Returns the current circulating NFT supply.

_This helper tracks total minted tokens minus burned tokens. It is separate from
enumerable extensions and is used by the snapshot integration._

### supportsInterface

```solidity
function supportsInterface(bytes4 interfaceId) public view virtual returns (bool)
```

Returns whether the contract implements an interface.

_Includes support for:
- the combined IERC5679 mint/burn interface id (`0xd0017968`)
- {IERC721Batch}
- inherited ERC-721 and access-control interfaces

The hard-coded IERC5679 id is used because the interface is split across mint and
burn sub-interfaces, so `type(IERC5679).interfaceId` is not directly available here._

### _checkTransferred

```solidity
function _checkTransferred(address spender, address from, address to, uint256 tokenId) internal virtual
```

_Validation hook invoked before transfers, mints, and burns.
Derived contracts use this to plug in compliance engines without changing the ERC-721
transfer surface._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| spender | address | Operator initiating the transfer. |
| from | address | Token owner (zero address for mints). |
| to | address | Token recipient (zero address for burns). |
| tokenId | uint256 | TokenId being transferred. |

### _update

```solidity
function _update(address to, uint256 tokenId, address auth) internal virtual returns (address)
```

_Applies the ERC-721 state update, tracks supply changes, and mirrors the
movement to the snapshot engine using pre-update balances and supply._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| to | address | Recipient of the token (zero address for burns). |
| tokenId | uint256 | TokenId being updated. |
| auth | address | Address that initiated the update. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | address | The previous owner of the token. |

### _mintOverride

```solidity
function _mintOverride(address to, uint256 tokenId) internal virtual
```

_Mints with validation and auto-id synchronization.
The next auto-generated tokenId is advanced when manual minting uses a tokenId that
would otherwise collide with future auto-mints._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| to | address | Recipient of the minted token. |
| tokenId | uint256 | TokenId to mint. |

### _burnOverride

```solidity
function _burnOverride(address owner, uint256 tokenId) internal virtual
```

_Burns with validation and explicit ownership checks.
This extra owner check preserves the batch burn contract by ensuring the provided
owner matches the current owner before the burn proceeds._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| owner | address | Expected current owner of the token. |
| tokenId | uint256 | TokenId to burn. |

### _authorizeMint

```solidity
function _authorizeMint() internal virtual
```

_Enforces {MINTER_ROLE} for minting operations._

### _authorizeBurn

```solidity
function _authorizeBurn() internal virtual
```

_Enforces {BURNER_ROLE} for burning operations._

### _authorizeDocumentManagement

```solidity
function _authorizeDocumentManagement() internal virtual
```

_Enforces {DOCUMENT_ROLE} for document engine management._

### _authorizeExtraInfoManagement

```solidity
function _authorizeExtraInfoManagement() internal virtual
```

_Enforces {EXTRA_INFORMATION_ROLE} for extra metadata management._

### _authorizeSnapshots

```solidity
function _authorizeSnapshots() internal virtual
```

_Enforces {SNAPSHOOTER_ROLE} for snapshot engine management._

