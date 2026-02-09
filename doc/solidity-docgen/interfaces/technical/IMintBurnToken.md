# Solidity API

## IMintBatchERC20Event

Standard interface for minting ERC-20 tokens.

### BatchMint

```solidity
event BatchMint(address minter, address[] accounts, uint256[] values)
```

Emitted when tokens are minted in batch by a single minter.

_The `values` array specifies the amount of tokens minted to each corresponding address in `accounts`._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| minter | address | The address that initiated the batch mint operation. |
| accounts | address[] | The list of addresses receiving minted tokens. |
| values | uint256[] | The amounts of tokens minted to each corresponding account. |

## IBurnMintERC20

standard interface for burn and mint atomically

### burnAndMint

```solidity
function burnAndMint(address from, address to, uint256 amountToBurn, uint256 amountToMint, bytes data) external
```

burn and mint atomically

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | current token holder to burn tokens |
| to | address | receiver to send the new minted tokens |
| amountToBurn | uint256 | number of tokens to burn |
| amountToMint | uint256 | number of tokens to mint |
| data | bytes |  |

## IForcedBurnERC20

### forcedBurn

```solidity
function forcedBurn(address account, uint256 value, bytes data) external
```

Allows the issuer to forcibly burn tokens from a frozen address.

_This function is typically restricted to authorized roles such as the issuer._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address from which tokens will be burned. |
| value | uint256 | The amount of tokens to burn. |
| data | bytes | Additional data providing context for the burn (e.g., reason or reference). |

## IBurnBatchERC20

Standard interface for token burning operations.

### BatchBurn

```solidity
event BatchBurn(address burner, address[] accounts, uint256[] values, bytes data)
```

Emitted when tokens are burned in a batch operation.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| burner | address | The address that initiated the batch burn. |
| accounts | address[] | The list of addresses from which tokens were burned. |
| values | uint256[] | The respective amounts of tokens burned from each address. |
| data | bytes | Additional data associated with the batch burn operation. |

### batchBurn

```solidity
function batchBurn(address[] accounts, uint256[] values, bytes data) external
```

Burns tokens from multiple accounts in a single transaction.

_Batch version of {burn}.
- For each burn, emits a `Transfer` event to the zero address.
- Emits a `burnBatch` event
- The `data` parameter applies uniformly to all burn operations in this batch.
- Requirements:
  - `accounts.length` must equal `values.length`._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| accounts | address[] | The list of addresses whose tokens will be burned. |
| values | uint256[] | The respective number of tokens to burn from each account. |
| data | bytes | Optional metadata or reason for the batch burn. |

## IBurnFromERC20

Standard interface for token burning operations with allowance.

### BurnFrom

```solidity
event BurnFrom(address burner, address account, address spender, uint256 value)
```

Emitted when a spender burns tokens on behalf of an account, reducing the spender's allowance.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| burner | address | The address that initiated the burn. |
| account | address | The owner address from which tokens were burned. |
| spender | address | The address authorized to burn tokens on behalf of the owner. |
| value | uint256 | The amount of tokens burned. |

### burnFrom

```solidity
function burnFrom(address account, uint256 value) external
```

Burns a specified amount of tokens from a given account, deducting from the caller's allowance.

_The caller must have allowance for `account`'s tokens of at least `value`.
- Emits a `Spend` event
- Emits a `BurnFrom` event
This function decreases the total supply.
Can be used to authorize a bridge (e.g. CCIP) to burn token owned by the bridge
No data parameter reason to be compatible with Bridge, e.g. CCIP_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address whose tokens will be burned. |
| value | uint256 | The number of tokens to burn. |

### burn

```solidity
function burn(uint256 value) external
```

Burns a specified amount of tokens from the caller's own balance.

_This function is restricted to authorized roles._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| value | uint256 | The number of tokens to burn. |

