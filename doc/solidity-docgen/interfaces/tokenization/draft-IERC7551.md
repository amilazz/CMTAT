# Solidity API

## IERC7551Mint

_Interface for token minting operations._

### Mint

```solidity
event Mint(address minter, address account, uint256 value, bytes data)
```

Emitted when new tokens are minted and assigned to an account.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| minter | address | The address that initiated the mint operation. |
| account | address | The address receiving the newly minted tokens. |
| value | uint256 | The amount of tokens created. |
| data | bytes | Optional metadata associated with the mint (e.g., reason, reference ID). |

## IERC7551Burn

### Burn

```solidity
event Burn(address burner, address account, uint256 value, bytes data)
```

Emitted when tokens are burned from an account.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| burner | address | The address that initiated the burn. |
| account | address | The address from which tokens were burned. |
| value | uint256 | The amount of tokens burned. |
| data | bytes | Additional data related to the burn. |

## IERC7551Pause

### paused

```solidity
function paused() external view returns (bool)
```

Returns true if token transfers are currently paused.

_If this function returns true, it MUST NOT be possible to transfer tokens to other accounts 
and the function canTransfer() MUST return false._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | True if paused, false otherwise. |

### pause

```solidity
function pause() external
```

Pauses token transfers.

_Reverts if already paused.
Emits a `Paused` event_

### unpause

```solidity
function unpause() external
```

Unpauses token transfers.

_Reverts if token is not in pause state.
emits an `Unpaused` event_

## IERC7551ERC20EnforcementEvent

### Enforcement

```solidity
event Enforcement(address enforcer, address account, uint256 amount, bytes data)
```

Emitted when a forced transfer or burn occurs.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| enforcer | address | The address that initiated the enforcement. |
| account | address | The address affected by the enforcement. |
| amount | uint256 | The number of tokens involved. |
| data | bytes | Additional data related to the enforcement. |

## IERC7551ERC20EnforcementTokenFrozenEvent

### TokensFrozen

```solidity
event TokensFrozen(address account, uint256 value, bytes data)
```

Emitted when a specific amount of tokens are frozen on an address.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose tokens are frozen. |
| value | uint256 | The number of tokens frozen. |
| data | bytes | Additional data related to the freezing action.  @dev  Same name as ERC-3643 but with a supplementary data parameter  The event is emitted by freezePartialTokens and batchFreezePartialTokens functions |

### TokensUnfrozen

```solidity
event TokensUnfrozen(address account, uint256 value, bytes data)
```

Emitted when a specific amount of tokens are unfrozen on an address.

_Same name as ERC-3643 but with a supplementary data parameter
The event is emitted by `unfreezePartialTokens`, `batchUnfreezePartialTokens`and potentially `forcedTransfer` functions_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose tokens are unfrozen. |
| value | uint256 | The number of tokens unfrozen. |
| data | bytes | Additional data related to the unfreezing action. |

## IERC7551ERC20Enforcement

### getActiveBalanceOf

```solidity
function getActiveBalanceOf(address account) external view returns (uint256 activeBalance_)
```

Returns the active (unfrozen) token balance of a given account.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address to query. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| activeBalance_ | uint256 | The amount of tokens that can be transferred using standard ERC-20 functions. |

### getFrozenTokens

```solidity
function getFrozenTokens(address account) external view returns (uint256 frozenBalance_)
```

Returns the frozen token balance of a given account.

_Frozen tokens cannot be transferred using standard ERC-20 functions.
Implementations MAY support transferring frozen tokens using other mechanisms like `forcedTransfer`.
If the active balance is insufficient to cover a transfer, `canTransfer` and `canTransferFrom` MUST return false._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address to query. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| frozenBalance_ | uint256 | The amount of tokens that are frozen and non-transferable via ERC-20 `transfer` and `transferFrom`. |

### freezePartialTokens

```solidity
function freezePartialTokens(address account, uint256 amount, bytes data) external
```

Freezes a specified amount of tokens for a given account.

_Emits a `TokensFrozen` event._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose tokens will be frozen. |
| amount | uint256 | The number of tokens to freeze. |
| data | bytes | Arbitrary additional data for logging or business logic. |

### unfreezePartialTokens

```solidity
function unfreezePartialTokens(address account, uint256 amount, bytes data) external
```

Unfreezes a specified amount of tokens for a given account.

_Emits a `TokensUnfrozen` event._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose tokens will be unfrozen. |
| amount | uint256 | The number of tokens to unfreeze. |
| data | bytes | Arbitrary additional data for logging or business logic. |

### forcedTransfer

```solidity
function forcedTransfer(address account, address to, uint256 value, bytes data) external returns (bool success_)
```

Executes a forced transfer of tokens from one account to another.

_Transfers `value` tokens from `account` to `to` without requiring the account’s consent.
If the `account` does not have enough active (unfrozen) tokens, frozen tokens may be automatically unfrozen to fulfill the transfer.
Emits a `Transfer` event. Emits a `TokensUnfrozen` event if frozen tokens are used._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address to debit tokens from. |
| to | address | The address to credit tokens to. |
| value | uint256 | The amount of tokens to transfer. |
| data | bytes | Optional additional metadata to accompany the transfer. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| success_ | bool | Returns true if the transfer was successful. |

## IERC7551Compliance

### canTransferFrom

```solidity
function canTransferFrom(address spender, address from, address to, uint256 value) external view returns (bool)
```

Checks if `spender` can transfer `value` tokens from `from` to `to` under compliance rules.

_Does not check balances or access rights (Access Control)._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| spender | address | The address performing the transfer. |
| from | address | The source address. |
| to | address | The destination address. |
| value | uint256 | The number of tokens to transfer. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | isCompliant True if the transfer complies with policy. |

## IERC7551Document

### Terms

```solidity
event Terms(bytes32 hash_, string uri_)
```

Emitted when the terms are updated.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| hash_ | bytes32 | The new hash value |
| uri_ | string | The new string uri |

### MetaData

```solidity
event MetaData(string newMetaData)
```

Emitted when the metadata string is updated.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newMetaData | string | The new metadata value (e.g. a URL or reference hash). |

### termsHash

```solidity
function termsHash() external view returns (bytes32 hash_)
```

Returns the hash of the "Terms" document.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| hash_ | bytes32 | The `bytes32` hash of the terms document. |

### setTerms

```solidity
function setTerms(bytes32 hash_, string uri_) external
```

Sets the terms hash and URI.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| hash_ | bytes32 | The new hash of the document. |
| uri_ | string | The corresponding URI. |

### metaData

```solidity
function metaData() external view returns (string metadata_)
```

Returns the metadata string (e.g. URL).

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| metadata_ | string | The metadata string. |

### setMetaData

```solidity
function setMetaData(string metaData_) external
```

Sets a new metadata string (e.g. URL).

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| metaData_ | string | The new metadata value. |

