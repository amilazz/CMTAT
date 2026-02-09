# Solidity API

## ERC20EnforcementModule

_Contains all burn functions, inherits from ERC-20_

### ERC20ENFORCER_ROLE

```solidity
bytes32 ERC20ENFORCER_ROLE
```

### onlyERC20Enforcer

```solidity
modifier onlyERC20Enforcer()
```

_Modifier to restrict access to specific enforcer functions_

### onlyForcedTransferManager

```solidity
modifier onlyForcedTransferManager()
```

_Modifier to restrict access to forced transfer functions_

### getFrozenTokens

```solidity
function getFrozenTokens(address account) public view virtual returns (uint256 frozenBalance_)
```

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

### getActiveBalanceOf

```solidity
function getActiveBalanceOf(address account) public view returns (uint256 activeBalance_)
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address to query. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| activeBalance_ | uint256 | The amount of tokens that can be transferred using standard ERC-20 functions. |

### forcedTransfer

```solidity
function forcedTransfer(address from, address to, uint256 value, bytes data) public virtual returns (bool)
```

Forces a transfer without allowance checks using the IERC7551 interface.
@custom:access-control
- the caller must have the `DEFAULT_ADMIN_ROLE`.

### forcedTransfer

```solidity
function forcedTransfer(address from, address to, uint256 value) public virtual returns (bool)
```

Forces a transfer without allowance checks using the IERC3643 interface.
@custom:access-control
- the caller must have the `DEFAULT_ADMIN_ROLE`.

### freezePartialTokens

```solidity
function freezePartialTokens(address account, uint256 value) public virtual
```

Freezes a portion of tokens for an account using the IERC3643 interface.
@custom:access-control
- the caller must have the `ERC20ENFORCER_ROLE`.

### unfreezePartialTokens

```solidity
function unfreezePartialTokens(address account, uint256 value) public virtual
```

Unfreezes a portion of tokens for an account using the IERC3643 interface.
@custom:access-control
- the caller must have the `ERC20ENFORCER_ROLE`.

### freezePartialTokens

```solidity
function freezePartialTokens(address account, uint256 value, bytes data) public virtual
```

Freezes a portion of tokens for an account using the IERC7551 interface.
@custom:access-control
- the caller must have the `ERC20ENFORCER_ROLE`.

### unfreezePartialTokens

```solidity
function unfreezePartialTokens(address account, uint256 value, bytes data) public virtual
```

Unfreezes a portion of tokens for an account using the IERC7551 interface.
@custom:access-control
- the caller must have the `ERC20ENFORCER_ROLE`.

### _authorizeERC20Enforcer

```solidity
function _authorizeERC20Enforcer() internal virtual
```

### _authorizeForcedTransfer

```solidity
function _authorizeForcedTransfer() internal virtual
```

