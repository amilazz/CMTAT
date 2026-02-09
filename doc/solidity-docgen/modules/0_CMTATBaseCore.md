# Solidity API

## CMTATBaseCore

_CMTAT with core modules_

### CMTAT_BurnEnforcement_AddressIsNotFrozen

```solidity
error CMTAT_BurnEnforcement_AddressIsNotFrozen()
```

### onlyERC20ForcedBurnManager

```solidity
modifier onlyERC20ForcedBurnManager()
```

### initialize

```solidity
function initialize(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_) public virtual
```

@notice
initialize the proxy contract
The calls to this function will revert if the contract was deployed without a proxy

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| admin | address | address of the admin of contract (Access Control) |
| ERC20Attributes_ | struct ICMTATConstructor.ERC20Attributes | ERC20 name, symbol and decimals |

### __CMTAT_init

```solidity
function __CMTAT_init(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_) internal virtual
```

_calls the different initialize functions from the different modules_

### __CMTAT_openzeppelin_init_unchained

```solidity
function __CMTAT_openzeppelin_init_unchained() internal virtual
```

### __CMTAT_modules_init_unchained

```solidity
function __CMTAT_modules_init_unchained(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_) internal virtual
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

### symbol

```solidity
function symbol() public view virtual returns (string)
```

### supportsInterface

```solidity
function supportsInterface(bytes4 interfaceId) public view virtual returns (bool)
```

_We can not use type(IERC5679).interfaceId instead of 0xd0017968
because IERC5679 inherits from two interfaces (IERC5679Burn and Mint)_

### transfer

```solidity
function transfer(address to, uint256 value) public virtual returns (bool)
```

_See {IERC20-transfer}.

Requirements:

- `to` cannot be the zero address.
- the caller must have a balance of at least `value`._

### transferFrom

```solidity
function transferFrom(address from, address to, uint256 value) public virtual returns (bool)
```

### burnAndMint

```solidity
function burnAndMint(address from, address to, uint256 amountToBurn, uint256 amountToMint, bytes data) public virtual
```

Burns tokens from one account and mints tokens to another.

_- The access control is managed by the functions burn (ERC20BurnModule) and mint (ERC20MintModule)
- Input validation is also managed by the functions burn and mint
- You can mint more tokens than burnt
@custom:access-control
- See {burn} and {mint}_

### forcedBurn

```solidity
function forcedBurn(address account, uint256 value, bytes data) public virtual
```

Burns tokens from a frozen account without allowance.
@custom:access-control
- The caller must have the `DEFAULT_ADMIN_ROLE`.

### _mintOverride

```solidity
function _mintOverride(address account, uint256 value) internal virtual
```

@dev Can be override to emit event

### _burnOverride

```solidity
function _burnOverride(address account, uint256 value) internal virtual
```

_Internal function to burn
Can be override to perform supplementary check on burn action_

### _minterTransferOverride

```solidity
function _minterTransferOverride(address from, address to, uint256 value) internal virtual
```

_Check if a minter transfer is valid_

### _authorizeForcedBurn

```solidity
function _authorizeForcedBurn() internal virtual
```

### _authorizeMint

```solidity
function _authorizeMint() internal virtual
```

### _authorizeBurn

```solidity
function _authorizeBurn() internal virtual
```

### _authorizePause

```solidity
function _authorizePause() internal virtual
```

### _authorizeDeactivate

```solidity
function _authorizeDeactivate() internal virtual
```

### _authorizeFreeze

```solidity
function _authorizeFreeze() internal virtual
```

### _authorizeERC20AttributeManagement

```solidity
function _authorizeERC20AttributeManagement() internal virtual
```

