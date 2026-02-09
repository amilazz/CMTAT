# Solidity API

## CMTATBaseERC20CrossChain

### transfer

```solidity
function transfer(address to, uint256 value) public virtual returns (bool)
```

### transferFrom

```solidity
function transferFrom(address from, address to, uint256 value) public virtual returns (bool)
```

### decimals

```solidity
function decimals() public view virtual returns (uint8)
```

Returns the number of decimals used to get its user representation.

_Returns the number of decimals used to get its user representation.
For example, if `decimals` equals `2`, a balance of `505` tokens should
be displayed to a user as `5.05` (`505 / 10 ** 2`).

Tokens usually opt for a value of 18, imitating the relationship between
Ether and Wei. This is the default value returned by this function, unless
it's overridden.

NOTE: This information is only used for _display_ purposes: it in
no way affects any of the arithmetic of the contract, including
{IERC20-balanceOf} and {IERC20-transfer}._

### name

```solidity
function name() public view virtual returns (string)
```

Returns the name of the token.

### symbol

```solidity
function symbol() public view virtual returns (string)
```

Returns the symbol of the token, usually a shorter version of the
name.

### supportsInterface

```solidity
function supportsInterface(bytes4 _interfaceId) public view virtual returns (bool)
```

### _mintOverride

```solidity
function _mintOverride(address account, uint256 value) internal virtual
```

_Check if the mint is valid_

### _burnOverride

```solidity
function _burnOverride(address account, uint256 value) internal virtual
```

_Check if the burn is valid_

### _minterTransferOverride

```solidity
function _minterTransferOverride(address from, address to, uint256 value) internal virtual
```

_Check if a minter transfer is valid_

### _authorizeCCIPSetAdmin

```solidity
function _authorizeCCIPSetAdmin() internal virtual
```

@custom:access-control
- the caller must have the `DEFAULT_ADMIN_ROLE`.

### _checkTokenBridge

```solidity
function _checkTokenBridge(address caller) internal virtual
```

_A cross-chain bridge could call the OpenZeppelin function `renounceRole` to lose their privileges (CROSS_CHAIN_ROLE)
While it is not intended,this has no other effect than depriving the bridge of burn/mint tokens
An attacker could use this to disrupt minting/burning if they can get the bridge to execute calls. 
However, in this case, the bridge should still be considered compromised and not used again.
@custom:access-control
- the caller must have the `CROSS_CHAIN_ROLE`._

### _authorizeBurnFrom

```solidity
function _authorizeBurnFrom() internal virtual
```

@custom:access-control
- the caller must have the `BURNER_FROM_ROLE`.
- We don't allow token holder to burn their own tokens if they don't have this role.

### _authorizeSelfBurn

```solidity
function _authorizeSelfBurn() internal virtual
```

@custom:access-control
- the caller must have the `BURNER_FROM_ROLE`.
- We don't allow token holder to burn their own tokens if they don't have this role.

### _update

```solidity
function _update(address from, address to, uint256 amount) internal virtual
```

