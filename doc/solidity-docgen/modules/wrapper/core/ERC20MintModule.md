# Solidity API

## ERC20MintModule

_Contains all mint functions, inherits from ERC-20_

### MINTER_ROLE

```solidity
bytes32 MINTER_ROLE
```

### onlyMinter

```solidity
modifier onlyMinter()
```

_Modifier to restrict access to the burner functions_

### mint

```solidity
function mint(address account, uint256 value, bytes data) public virtual
```

Mints tokens using the IERC5679 interface.
@custom:devimpl
Requirements:
- `account` cannot be the zero address (check made by _mint).
@custom:access-control
- the caller must have the `MINTER_ROLE`.

### mint

```solidity
function mint(address account, uint256 value) public virtual
```

Mints tokens using the IERC3643 interface.
@dev

Emits a {Mint} event.
Emits a {Transfer} event with `from` set to the zero address (emits inside _mint).

Requirements:
- `account` cannot be the zero address (check made by _mint).
@custom:access-control
- the caller must have the `MINTER_ROLE`.

### batchMint

```solidity
function batchMint(address[] accounts, uint256[] values) public virtual
```

Mints tokens to multiple accounts.
@custom:devimpl
Requirement 
- `accounts` cannot contain a zero address (check made by _mint).
@custom:access-control
- the caller must have the `MINTER_ROLE`.

### batchTransfer

```solidity
function batchTransfer(address[] tos, uint256[] values) public virtual returns (bool success_)
```

Transfers tokens to multiple recipients.
@custom:access-control
- the caller must have the `MINTER_ROLE`.

### _mint

```solidity
function _mint(address account, uint256 value, bytes data) internal virtual
```

### _authorizeMint

```solidity
function _authorizeMint() internal virtual
```

