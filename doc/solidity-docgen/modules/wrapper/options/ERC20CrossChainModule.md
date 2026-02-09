# Solidity API

## ERC20CrossChainModule

_Contains all mint and burn functions, inherits from ERC-20_

### BURNER_FROM_ROLE

```solidity
bytes32 BURNER_FROM_ROLE
```

### BURNER_SELF_ROLE

```solidity
bytes32 BURNER_SELF_ROLE
```

### CROSS_CHAIN_ROLE

```solidity
bytes32 CROSS_CHAIN_ROLE
```

### onlyTokenBridge

```solidity
modifier onlyTokenBridge()
```

_Modifier to restrict access to the token bridge.
Source: OpenZeppelin v5.4.0 - draft-ERC20Bridgeable.sol_

### onlyBurnerFrom

```solidity
modifier onlyBurnerFrom()
```

_Modifier to restrict access to the burner functions_

### onlySelfBurn

```solidity
modifier onlySelfBurn()
```

_Modifier to restrict access to the burner functions_

### crosschainMint

```solidity
function crosschainMint(address to, uint256 value) public virtual
```

Mints tokens for cross-chain bridges.
@dev
Don't emit the same event as configured in the ERC20MintModule
@custom:access-control
Protected by the modifier onlyTokenBridge.

### crosschainBurn

```solidity
function crosschainBurn(address from, uint256 value) public virtual
```

Burns tokens for cross-chain bridges.
@dev
Don't emit the same event as configured in the ERC20BurnModule
Don't require allowance to follow Optimism Superchain ERC20 and OpenZeppelin implementation
@custom:access-control
- Protected by the modifier onlyTokenBridge.

### burnFrom

```solidity
function burnFrom(address account, uint256 value) public virtual
```

Burns tokens from an account using allowance.
@custom:access-control
- Protected by the modifier onlyBurnerFrom.

### burn

```solidity
function burn(uint256 value) public virtual
```

Burns tokens from the caller without allowance.
@custom:access-control
- Protected by the modifier onlyBurnerFrom

### supportsInterface

```solidity
function supportsInterface(bytes4 _interfaceId) public view virtual returns (bool)
```

### _burnFrom

```solidity
function _burnFrom(address sender, address account, uint256 value) internal virtual
```

### _burn

```solidity
function _burn(address sender, address account, uint256 value) internal virtual
```

### _checkTokenBridge

```solidity
function _checkTokenBridge(address caller) internal virtual
```

_Checks if the caller is a trusted token bridge. MUST revert otherwise.

Source: OpenZeppelin v5.4.0 - draft-ERC20Bridgeable.sol_

### _authorizeBurnFrom

```solidity
function _authorizeBurnFrom() internal virtual
```

### _authorizeSelfBurn

```solidity
function _authorizeSelfBurn() internal virtual
```

