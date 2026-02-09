# Solidity API

## CMTATBaseAllowlist

### initialize

```solidity
function initialize(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, contract ISnapshotEngine snapshotEngine_, contract IERC1643 documentEngine_) public virtual
```

@notice
initialize the proxy contract
The calls to this function will revert if the contract was deployed without a proxy

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| admin | address | address of the admin of contract (Access Control) |
| ERC20Attributes_ | struct ICMTATConstructor.ERC20Attributes | ERC20 name, symbol and decimals |
| extraInformationAttributes_ | struct ICMTATConstructor.ExtraInformationAttributes | tokenId, terms, information |
| snapshotEngine_ | contract ISnapshotEngine | external contract |
| documentEngine_ | contract IERC1643 | external contract |

### __CMTAT_init

```solidity
function __CMTAT_init(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, contract ISnapshotEngine snapshotEngine_, contract IERC1643 documentEngine_) internal virtual
```

_calls the different initialize functions from the different modules_

### __CMTAT_openzeppelin_init_unchained

```solidity
function __CMTAT_openzeppelin_init_unchained(struct ICMTATConstructor.ERC20Attributes ERC20Attributes_) internal virtual
```

### __CMTAT_modules_init_unchained

```solidity
function __CMTAT_modules_init_unchained(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_, struct ICMTATConstructor.ExtraInformationAttributes ExtraInformationAttributes_, contract ISnapshotEngine snapshotEngine_, contract IERC1643 documentEngine_) internal virtual
```

### canTransfer

```solidity
function canTransfer(address from, address to, uint256 value) public view virtual returns (bool)
```

Returns true if the transfer is valid, and false otherwise.

_Don't check the balance and the user's right (access control)_

### canTransferFrom

```solidity
function canTransferFrom(address spender, address from, address to, uint256 value) public view virtual returns (bool)
```

Checks if `spender` can transfer `value` tokens from `from` to `to` under compliance rules.

_Does not check balances or access rights (Access Control)._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| spender | address | The address performing the transfer. |
| from | address | The source address. |
| to | address | The destination address. |
| value | uint256 | The number of tokens to transfer. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | isCompliant True if the transfer complies with policy. |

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

### _authorizeAllowlistManagement

```solidity
function _authorizeAllowlistManagement() internal virtual
```

### _canMintBurnByModule

```solidity
function _canMintBurnByModule(address target) internal view virtual returns (bool)
```

_Use forcedTransfer (or forcedBurn) to burn tokens from an non-allowlist address_

### _canTransferStandardByModule

```solidity
function _canTransferStandardByModule(address spender, address from, address to) internal view virtual returns (bool)
```

### _checkTransferred

```solidity
function _checkTransferred(address spender, address from, address to, uint256 value) internal virtual
```

### _msgSender

```solidity
function _msgSender() internal view virtual returns (address sender)
```

_This surcharge is not necessary if you do not use the ERC2771Module_

### _contextSuffixLength

```solidity
function _contextSuffixLength() internal view virtual returns (uint256)
```

_This surcharge is not necessary if you do not use the ERC2771Module_

### _msgData

```solidity
function _msgData() internal view virtual returns (bytes)
```

_This surcharge is not necessary if you do not use the ERC2771Module_

