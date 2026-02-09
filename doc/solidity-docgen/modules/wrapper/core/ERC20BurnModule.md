# Solidity API

## ERC20BurnModule

_Contains all burn functions, inherits from ERC-20_

### BURNER_ROLE

```solidity
bytes32 BURNER_ROLE
```

### onlyBurner

```solidity
modifier onlyBurner()
```

_Modifier to restrict access to the burner functions_

### burn

```solidity
function burn(address account, uint256 value, bytes data) public virtual
```

Burns tokens using the IERC7551 interface.
@dev
@custom:access-control
- the caller must have the `BURNER_ROLE`.

### burn

```solidity
function burn(address account, uint256 value) public virtual
```

Burns tokens using the IERC3643 interface.
@custom:access-control
- the caller must have the `BURNER_ROLE`.

### batchBurn

```solidity
function batchBurn(address[] accounts, uint256[] values, bytes data) public virtual
```

Burns tokens from multiple accounts.
@custom:access-control
- the caller must have the `BURNER_ROLE`.

### batchBurn

```solidity
function batchBurn(address[] accounts, uint256[] values) public virtual
```

Burns tokens from multiple accounts using the IERC3643 interface.
@custom:access-control
- the caller must have the `BURNER_ROLE`.

### _burn

```solidity
function _burn(address account, uint256 value, bytes data) internal virtual
```

### _authorizeBurn

```solidity
function _authorizeBurn() internal virtual
```

