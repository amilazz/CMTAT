# Solidity API

## CMTATBaseERC721Common

_CMTAT ERC-721 base with rule-engine validation and snapshot support._

### CMTAT_TransferModule_EmptyRecipients

```solidity
error CMTAT_TransferModule_EmptyRecipients()
```

Reverts when the recipients array is empty.

### CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch

```solidity
error CMTAT_TransferModule_RecipientsTokenIdsLengthMismatch()
```

Reverts when recipients and tokenIds arrays have mismatched lengths.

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

Initializes the proxy contract.

_The call will revert if the contract was deployed without a proxy._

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

_Calls the different initialize functions from the different modules._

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

_Initializes OpenZeppelin base contracts._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| ERC721Attributes_ | struct ICMTATConstructor.ERC721Attributes | ERC-721 name and symbol configuration. |

### __CMTAT_pausable_init_unchained

```solidity
function __CMTAT_pausable_init_unchained() internal virtual
```

_Hook to initialize Pausable-related state in derived contracts._

### __CMTAT_internal_init_unchained

```solidity
function __CMTAT_internal_init_unchained(struct ICMTATConstructor.Engine engines_) internal virtual
```

_Initializes internal CMTAT modules (override in derived contracts)._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| engines_ | struct ICMTATConstructor.Engine | External engines (rule, snapshot, document). |

### __CMTAT_modules_init_unchained

```solidity
function __CMTAT_modules_init_unchained(address admin, struct ICMTATConstructor.ERC721Attributes ERC721Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, struct ICMTATConstructor.Engine engines_) internal virtual
```

_Initializes wrapper modules and default metadata engines._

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

_TokenIds are sequential and start at `ERC721Attributes_.startTokenId`._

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

_Uses {transferFrom} for each tokenId so approvals and hooks are respected._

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

Transfers a token with validation checks.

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

Safely transfers a token with validation checks.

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

Returns the total number of minted tokens minus burned tokens.

_Non-standard ERC-721 helper used for snapshot integration._

### supportsInterface

```solidity
function supportsInterface(bytes4 interfaceId) public view virtual returns (bool)
```

_We can not use type(IERC5679).interfaceId instead of 0xd0017968
because IERC5679 inherits from two interfaces (IERC5679Burn and Mint)_

### _checkTransferred

```solidity
function _checkTransferred(address spender, address from, address to, uint256 tokenId) internal virtual
```

_Validation hook invoked before transfers, mints, and burns._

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

_Snapshot hook + total supply tracking._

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

_Mints with validation and auto-id synchronization._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| to | address | Recipient of the minted token. |
| tokenId | uint256 | TokenId to mint. |

### _burnOverride

```solidity
function _burnOverride(address owner, uint256 tokenId) internal virtual
```

_Burns with validation and ownership checks._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| owner | address | Expected current owner of the token. |
| tokenId | uint256 | TokenId to burn. |

### _authorizeMint

```solidity
function _authorizeMint() internal virtual
```

_Enforces {MINTER_ROLE} for minting._

### _authorizeBurn

```solidity
function _authorizeBurn() internal virtual
```

_Enforces {BURNER_ROLE} for burning._

### _authorizeDocumentManagement

```solidity
function _authorizeDocumentManagement() internal virtual
```

_Enforces {DOCUMENT_ROLE} for document management._

### _authorizeExtraInfoManagement

```solidity
function _authorizeExtraInfoManagement() internal virtual
```

_Enforces {EXTRA_INFORMATION_ROLE} for extra information management._

### _authorizeSnapshots

```solidity
function _authorizeSnapshots() internal virtual
```

_Enforces {SNAPSHOOTER_ROLE} for snapshot management._

