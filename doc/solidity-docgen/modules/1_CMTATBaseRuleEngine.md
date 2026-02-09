# Solidity API

## CMTATBaseRuleEngine

### initialize

```solidity
function initialize(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, struct ICMTATConstructor.Engine engines_) public virtual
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
| engines_ | struct ICMTATConstructor.Engine | external contract @dev If you override the public function initialize, call inside directly the internal function, not the public one which is protected by the initializer modifier |

### _initialize

```solidity
function _initialize(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, struct ICMTATConstructor.Engine engines_) internal virtual
```

_don't call the initializer modifer_

### __CMTAT_init

```solidity
function __CMTAT_init(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_, struct ICMTATConstructor.ExtraInformationAttributes ExtraInformationAttributes_, struct ICMTATConstructor.Engine engines_) internal virtual
```

_calls the different initialize functions from the different modules_

### __CMTAT_openzeppelin_init_unchained

```solidity
function __CMTAT_openzeppelin_init_unchained(struct ICMTATConstructor.ERC20Attributes ERC20Attributes_) internal virtual
```

### __CMTAT_internal_init_unchained

```solidity
function __CMTAT_internal_init_unchained(struct ICMTATConstructor.Engine engines_) internal virtual
```

### __CMTAT_modules_init_unchained

```solidity
function __CMTAT_modules_init_unchained(address admin, struct ICMTATConstructor.ERC20Attributes ERC20Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, struct ICMTATConstructor.Engine engines_) internal virtual
```

### canTransfer

```solidity
function canTransfer(address from, address to, uint256 value) public view virtual returns (bool)
```

Returns true if the transfer is valid, and false otherwise.

_call the ruleEngine if set_

### canTransferFrom

```solidity
function canTransferFrom(address spender, address from, address to, uint256 value) public view virtual returns (bool)
```

Checks if `spender` can transfer `value` tokens from `from` to `to` under compliance rules.

_call the ruleEngine if set_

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

### _authorizeRuleEngineManagement

```solidity
function _authorizeRuleEngineManagement() internal virtual
```

### _checkTransferred

```solidity
function _checkTransferred(address spender, address from, address to, uint256 value) internal virtual
```

