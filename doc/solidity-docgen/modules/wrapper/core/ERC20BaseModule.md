# Solidity API

## ERC20BaseModule

_Contains ERC-20 base functions and extension
Inherits from ERC-20_

### Name

```solidity
event Name(string newNameIndexed, string newName)
```

### Symbol

```solidity
event Symbol(string newSymbolIndexed, string newSymbol)
```

### ERC20BaseModuleStorage

```solidity
struct ERC20BaseModuleStorage {
  uint8 _decimals;
  string _name;
  string _symbol;
}
```

### onlyERC20AttributeManager

```solidity
modifier onlyERC20AttributeManager()
```

### __ERC20BaseModule_init_unchained

```solidity
function __ERC20BaseModule_init_unchained(uint8 decimals_, string name_, string symbol_) internal virtual
```

_Initializers: Sets the values for decimals.

this value is immutable: it can only be set once during
construction/initialization._

### transferFrom

```solidity
function transferFrom(address from, address to, uint256 value) public virtual returns (bool)
```

Transfers `value` amount of tokens from address `from` to address `to`
@custom:devimpl
Emits a {Spend} event indicating the allowance spent.

_See {IERC20-transferFrom}.

Skips emitting an {Approval} event indicating an allowance update. This is not
required by the ERC. See {xref-ERC20-_approve-address-address-uint256-bool-}[_approve].

NOTE: Does not update the allowance if the current allowance
is the maximum `uint256`.

Requirements:

- `from` and `to` cannot be the zero address.
- `from` must have a balance of at least `value`.
- the caller must have allowance for ``from``'s tokens of at least
`value`._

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

### setName

```solidity
function setName(string name_) public virtual
```

@inheritdoc IERC3643ERC20Base
 @dev

### setSymbol

```solidity
function setSymbol(string symbol_) public virtual
```

Updates the symbol of the token.

_Can be used to change the token's symbol (e.g. for branding or reissuance)._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| symbol_ | string |  |

### batchBalanceOf

```solidity
function batchBalanceOf(address[] addresses) public view virtual returns (uint256[] balances, uint256 totalSupply_)
```

Returns the balances of multiple addresses and the total token supply.

_- Useful for scenarios like dividend distribution or performing on-chain balance snapshots.
- Optimizes gas costs by aggregating balance reads into one function call._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| addresses | address[] | The list of addresses to retrieve balances for. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| balances | uint256[] | An array of token balances corresponding to each address in the input list. |
| totalSupply_ | uint256 | The total supply of the token. |

### _authorizeERC20AttributeManagement

```solidity
function _authorizeERC20AttributeManagement() internal virtual
```

