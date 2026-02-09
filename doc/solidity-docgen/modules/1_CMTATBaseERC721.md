# Solidity API

## CMTATBaseERC721

_CMTAT ERC-721 base with rule-engine validation._

### __CMTAT_pausable_init_unchained

```solidity
function __CMTAT_pausable_init_unchained() internal virtual
```

_Initializes Pausable state for ERC-721 deployments._

### __CMTAT_internal_init_unchained

```solidity
function __CMTAT_internal_init_unchained(struct ICMTATConstructor.Engine engines_) internal virtual
```

_Initializes rule engine state for ERC-721 deployments._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| engines_ | struct ICMTATConstructor.Engine | External engines (rule, snapshot, document). |

### canTransfer

```solidity
function canTransfer(address from, address to, uint256 value) public view virtual returns (bool)
```

Returns true if a transfer is allowed for the given addresses.

_The `value` parameter has no ERC-721 meaning; it is ignored and treated as 1._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | Token owner. |
| to | address | Token recipient. |
| value | uint256 | Ignored; treated as 1 for ERC-721. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | True if transfer is permitted by the rule engine. |

### canTransferFrom

```solidity
function canTransferFrom(address spender, address from, address to, uint256 value) public view virtual returns (bool)
```

Returns true if a transferFrom is allowed for the given addresses.

_The `value` parameter has no ERC-721 meaning; it is ignored and treated as 1._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| spender | address | Operator initiating the transfer. |
| from | address | Token owner. |
| to | address | Token recipient. |
| value | uint256 | Ignored; treated as 1 for ERC-721. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | True if transferFrom is permitted by the rule engine. |

### _checkTransferred

```solidity
function _checkTransferred(address spender, address from, address to, uint256 tokenId) internal virtual
```

_Validates transfers using the rule engine._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| spender | address | Operator initiating the transfer. |
| from | address | Token owner (zero address for mints). |
| to | address | Token recipient (zero address for burns). |
| tokenId | uint256 | TokenId being transferred. |

### _authorizePause

```solidity
function _authorizePause() internal virtual
```

_Enforces {PAUSER_ROLE} for pause/unpause operations._

### _authorizeDeactivate

```solidity
function _authorizeDeactivate() internal virtual
```

_Enforces {DEFAULT_ADMIN_ROLE} for deactivation._

### _authorizeFreeze

```solidity
function _authorizeFreeze() internal virtual
```

_Enforces {ENFORCER_ROLE} for enforcement actions._

### _authorizeRuleEngineManagement

```solidity
function _authorizeRuleEngineManagement() internal virtual
```

_Enforces {DEFAULT_ADMIN_ROLE} for rule engine management._

