# Solidity API

## CMTATBaseERC1363

### __CMTAT_openzeppelin_init_unchained

```solidity
function __CMTAT_openzeppelin_init_unchained(struct ICMTATConstructor.ERC20Attributes ERC20Attributes_) internal virtual
```

_initializer function_

### transfer

```solidity
function transfer(address to, uint256 value) public virtual returns (bool)
```

### transferFrom

```solidity
function transferFrom(address sender, address recipient, uint256 amount) public virtual returns (bool)
```

### supportsInterface

```solidity
function supportsInterface(bytes4 interfaceId) public view virtual returns (bool)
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

### _update

```solidity
function _update(address from, address to, uint256 amount) internal
```

### _msgSender

```solidity
function _msgSender() internal view returns (address sender)
```

_This surcharge is not necessary if you do not use the 2771Module_

### _contextSuffixLength

```solidity
function _contextSuffixLength() internal view returns (uint256)
```

_This surcharge is not necessary if you do not use the 2771Module_

### _msgData

```solidity
function _msgData() internal view returns (bytes)
```

_This surcharge is not necessary if you do not use the 2771Module_

