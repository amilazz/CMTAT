# Solidity API

## IERC3643Pause

_Interface for pausing and unpausing token transfers.
Common interface shared between CMTAT and ERC3643 implementations._

### paused

```solidity
function paused() external view returns (bool)
```

Indicates whether the contract is currently paused.

_When paused, token transfers are disabled._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | True if the contract is paused, false otherwise. |

### pause

```solidity
function pause() external
```

Pauses all token transfers.

_Once paused, calls to transfer-related functions will revert.
Can only be called by an account with the appropriate permission.

Emits a {Paused} event._

### unpause

```solidity
function unpause() external
```

Unpauses token transfers.

_Restores normal token transfer behavior after a pause.
Can only be called by an account with the appropriate permission.

Emits an {Unpaused} event._

## IERC3643ERC20Base

_Provides functions to update token name and symbol._

### setName

```solidity
function setName(string name) external
```

Updates the name of the token.

_Can be used to rename the token post-deployment._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| name | string | The new name to assign to the token. |

### setSymbol

```solidity
function setSymbol(string symbol) external
```

Updates the symbol of the token.

_Can be used to change the token's symbol (e.g. for branding or reissuance)._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| symbol | string | The new symbol to assign to the token. |

## IERC3643BatchTransfer

Interface for batch token transfers under the ERC-3643 standard.

### batchTransfer

```solidity
function batchTransfer(address[] tos, uint256[] values) external returns (bool success_)
```

Transfers tokens to multiple recipient addresses in a single transaction.

_Batch version of `transfer`
- Each recipient receives the number of tokens specified in the `values` array.
Requirement:
- The `tos` array must not be empty.
- `tos.length` must equal `values.length`.
- `tos`cannot contain a zero address
- the caller must have a balance cooresponding to the total values
Events:
- Emits one `Transfer` event per recipient (i.e., `tos.length` total).

Enforcement-specific behavior:
- If `IERC3643Enforcement` is implemented: 
  - The sender (`msg.sender`) and each recipient in `tos` MUST NOT be frozen.
- If `IERC3643ERC20Enforcement` is implemented:
  - The total amount transferred MUST NOT exceed the sender's available (unfrozen) balance.

Note: This implementation differs from the base ERC-3643 specification by returning a `bool`
      value for compatibility with the ERC-20 `transfer` function semantics._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| tos | address[] | The list of recipient addresses. |
| values | uint256[] | The list of token amounts corresponding to each recipient. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| success_ | bool | A boolean indicating whether the batch transfer was successful. |

## IERC3643Version

Interface to retrieve version

### version

```solidity
function version() external view returns (string version_)
```

Returns the current version of the token contract.

_This value is useful to know which smart contract version has been used_

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| version_ | string | A string representing the version of the token implementation (e.g., "1.0.0"). |

## IERC3643EnforcementEvent

Interface defining the event for account freezing and unfreezing.

### AddressFrozen

```solidity
event AddressFrozen(address account, bool isFrozen, address enforcer, bytes data)
```

Emitted when an account's frozen status is changed.

_- `account` is the address whose status changed.
- `isFrozen` reflects the new status after the function execution:
   - `true`: account is frozen.
   - `false`: account is unfrozen.
- `enforcer` is the address that executed the freezing/unfreezing.
- `data` provides optional contextual information for auditing or documentation purposes.
The event is emitted by `setAddressFrozen` and `batchSetAddressFrozen` functions
Note: This event extends the ERC-3643 specification by including the `data` field._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address that was frozen or unfrozen. |
| isFrozen | bool | The resulting freeze status of the account. |
| enforcer | address | The address that initiated the change. |
| data | bytes | Additional data related to the freezing action. |

## IERC3643Enforcement

Interface for account-level freezing logic.

_Provides methods to check and update whether an address is frozen._

### isFrozen

```solidity
function isFrozen(address account) external view returns (bool isFrozen_)
```

Checks whether a given account is currently frozen.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address to query. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| isFrozen_ | bool | A boolean indicating if the account is frozen (`true`) or not (`false`). |

### setAddressFrozen

```solidity
function setAddressFrozen(address account, bool freeze) external
```

Sets the frozen status of a specific address.

_Emits an `AddressFrozen` event._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose frozen status is being updated. |
| freeze | bool | The new frozen status (`true` to freeze, `false` to unfreeze). |

### batchSetAddressFrozen

```solidity
function batchSetAddressFrozen(address[] accounts, bool[] freeze) external
```

Batch version of {setAddressFrozen}, allowing multiple addresses to be updated in one call.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| accounts | address[] | An array of addresses to update. |
| freeze | bool[] | An array of corresponding frozen statuses for each address. Requirements: - `accounts.length` must be equal to `freeze.length`. |

## IERC3643ERC20Enforcement

Interface for enforcing partial token freezes and forced transfers, typically used in compliance-sensitive ERC-1400 scenarios.

_For event definitions, see {IERC7551ERC20Enforcement}._

### getFrozenTokens

```solidity
function getFrozenTokens(address account) external view returns (uint256 frozenBalance_)
```

Returns the number of tokens that are currently frozen (i.e., non-transferable) for a given account.

_The frozen amount is always less than or equal to the total balance of the account._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address of the wallet being queried. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| frozenBalance_ | uint256 | The amount of frozen tokens held by the account. |

### freezePartialTokens

```solidity
function freezePartialTokens(address account, uint256 value) external
```

Freezes a specific amount of tokens for a given account.

_Emits a `TokensFrozen` event. Prevents the frozen amount from being transferred._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The wallet address whose tokens are to be frozen. |
| value | uint256 | The amount of tokens to freeze. |

### unfreezePartialTokens

```solidity
function unfreezePartialTokens(address account, uint256 value) external
```

@notice unfreezes token amount specified for given address
 @dev Emits a TokensUnfrozen event
 @param account The address for which to update frozen tokens
 @param value Amount of Tokens to be unfrozen

### forcedTransfer

```solidity
function forcedTransfer(address from, address to, uint256 value) external returns (bool success_)
```

@notice Triggers a forced transfer.
 @dev 
   *  Force a transfer of tokens between 2 token holders
 If IERC364320Enforcement is implemented:
     Require that the total value should not exceed available balance.
     In case the `from` address has not enough free tokens (unfrozen tokens)
     but has a total balance higher or equal to the `amount`
     the amount of frozen tokens is reduced in order to have enough free tokens
     to proceed the transfer, in such a case, the remaining balance on the `from`
     account is 100% composed of frozen tokens post-transfer.
     emits a `TokensUnfrozen` event if `value` is higher than the free balance of `from`
 Emits a `Transfer` event
 @param from The address of the token holder
 @param to The address of the receiver
 @param value amount of tokens to transfer
 @return success_ `true` if successful and revert if unsuccessful

## IERC3643Mint

_Interface for mintint ERC-20 compatible tokens under the ERC-3643 standard.
Implements both single and batch mint functionalities, with support for frozen address logic if enforced._

### mint

```solidity
function mint(address account, uint256 value) external
```

Creates (`mints`) a specified `value` of tokens and assigns them to the `account`.

_Tokens are minted by transferring them from the zero address (`address(0)`).
Emits a {Mint} event and a {Transfer} event with `from` set to `address(0)`.
Requirement:
Account must not be the zero address._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address that will receive the newly minted tokens. |
| value | uint256 | The amount of tokens to mint to `account`. |

### batchMint

```solidity
function batchMint(address[] accounts, uint256[] values) external
```

Batch version of {mint}, allowing multiple mint operations in a single transaction.
@dev
For each mint action:
  - Emits a {Mint} event.
  - Emits a {Transfer} event with `from` set to the zero address.
- Requires that `accounts` and `values` arrays have the same length.
- None of the addresses in `accounts` can be the zero address.
- Be cautious with large arrays as the transaction may run out of gas.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| accounts | address[] | The list of recipient addresses for the minted tokens. |
| values | uint256[] | The respective amounts of tokens to mint for each recipient. |

## IERC3643Burn

_Interface for burning ERC-20 compatible tokens under the ERC-3643 standard.
Implements both single and batch burn functionalities, with support for frozen token logic if enforced._

### burn

```solidity
function burn(address account, uint256 value) external
```

Burns a specified amount of tokens from a given account by transferring them to `address(0)`.

_- Decreases the total token supply by the specified `value`.
- Emits a `Transfer` event to indicate the burn (with `to` set to `address(0)`).
- If `IERC364320Enforcement` is implemented:
  - If the account has insufficient free (unfrozen) tokens but a sufficient total balance, 
    frozen tokens are reduced to complete the burn.
  - The remaining balance on the account will consist entirely of frozen tokens after the burn.
  - Emits a `TokensUnfrozen` event if frozen tokens are unfrozen to allow the burn._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address from which tokens will be burned. |
| value | uint256 | The amount of tokens to burn. |

### batchBurn

```solidity
function batchBurn(address[] accounts, uint256[] values) external
```

Performs a batch burn operation, removing tokens from multiple accounts in a single transaction.

_- Batch version of {burn}
- Executes the burn operation for each account in the `accounts` array, using corresponding amounts in the `values` array.
- Emits a `Transfer` event for each burn (with `to` set to `address(0)`).
- This operation is gas-intensive and may fail if the number of accounts (`accounts.length`) is too large, causing an "out of gas" error.
- Use with caution to avoid unnecessary transaction fees.
Requirement:
 - `accounts` and `values` must have the same length_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| accounts | address[] | An array of addresses from which tokens will be burned. |
| values | uint256[] | An array of token amounts to burn, corresponding to each address in `accounts`. |

## IERC3643ComplianceRead

### canTransfer

```solidity
function canTransfer(address from, address to, uint256 value) external view returns (bool isValid)
```

Returns true if the transfer is valid, and false otherwise.

_Don't check the balance and the user's right (access control)_

## IERC3643IComplianceContract

### transferred

```solidity
function transferred(address from, address to, uint256 value) external
```

@notice
 Function called whenever tokens are transferred
 from one wallet to another
 @dev 
 This function can be used to update state variables of the compliance contract
 This function can be called ONLY by the token contract bound to the compliance
 @param from The address of the sender
 @param to The address of the receiver
 @param value value of tokens involved in the transfer

