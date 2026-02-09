# Solidity API

## CMTATBaseCommon

### __CMTAT_commonModules_init_unchained

```solidity
function __CMTAT_commonModules_init_unchained(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_, struct ICMTATConstructor.ExtraInformationAttributes ExtraInformationModuleAttributes_, contract ISnapshotEngine snapshotEngine_, contract IERC1643 documentEngine_) internal virtual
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

burn and mint atomically

_- The access control is managed by the functions burn (ERC20BurnModule) and mint (ERC20MintModule)
- Input validation is also managed by the functions burn and mint
- You can mint more tokens than burnt_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | current token holder to burn tokens |
| to | address | receiver to send the new minted tokens |
| amountToBurn | uint256 | number of tokens to burn |
| amountToMint | uint256 | number of tokens to mint |
| data | bytes |  |

### _checkTransferred

```solidity
function _checkTransferred(address, address from, address, uint256 value) internal virtual
```

### _update

```solidity
function _update(address from, address to, uint256 amount) internal virtual
```

_we don't check the transfer validity here_

### _mintOverride

```solidity
function _mintOverride(address account, uint256 value) internal virtual
```

_Mint path
Check if the mint is valid_

### _burnOverride

```solidity
function _burnOverride(address account, uint256 value) internal virtual
```

_Burn path
Check if the burn is valid_

### _minterTransferOverride

```solidity
function _minterTransferOverride(address from, address to, uint256 value) internal virtual
```

_Minter-initiated transfer path
Check if a minter transfer is valid_

### _authorizeERC20AttributeManagement

```solidity
function _authorizeERC20AttributeManagement() internal virtual
```

@custom:access-control
- the caller must have the `DEFAULT_ADMIN_ROLE`.

### _authorizeMint

```solidity
function _authorizeMint() internal virtual
```

@custom:access-control
- the caller must have the `MINTER_ROLE`.

### _authorizeBurn

```solidity
function _authorizeBurn() internal virtual
```

@custom:access-control
- The caller must have the `BURNER_ROLE`.

### _authorizeDocumentManagement

```solidity
function _authorizeDocumentManagement() internal virtual
```

@custom:access-control
- the caller must have the `DOCUMENT_ROLE`.

### _authorizeExtraInfoManagement

```solidity
function _authorizeExtraInfoManagement() internal virtual
```

@custom:access-control
- the caller must have the `EXTRA_INFORMATION_ROLE`.

### _authorizeERC20Enforcer

```solidity
function _authorizeERC20Enforcer() internal virtual
```

@custom:access-control
- the caller must have the `ERC20ENFORCER_ROLE`.

### _authorizeForcedTransfer

```solidity
function _authorizeForcedTransfer() internal virtual
```

@custom:access-control
- the caller must have the `DEFAULT_ADMIN_ROLE`.

### _authorizeSnapshots

```solidity
function _authorizeSnapshots() internal virtual
```

@custom:access-control
- the caller must have the `SNAPSHOOTER_ROLE`.

