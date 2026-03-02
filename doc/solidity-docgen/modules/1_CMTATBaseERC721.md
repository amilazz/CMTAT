# Solidity API

## CMTATBaseERC721

ERC-721 CMTAT base with pause, enforcement, and rule-engine validation.

_This layer completes the operational ERC-721 deployment path by wiring pausable
behavior and the external rule engine into {CMTATBaseERC721Common}._

### __CMTAT_pausable_init_unchained

```solidity
function __CMTAT_pausable_init_unchained() internal virtual
```

_Initializes pausable state for ERC-721 deployments._

### __CMTAT_internal_init_unchained

```solidity
function __CMTAT_internal_init_unchained(struct ICMTATConstructor.Engine engines_) internal virtual
```

_Initializes the rule engine used to validate mints, burns, and transfers._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| engines_ | struct ICMTATConstructor.Engine | External engines (rule, snapshot, document). |

### canTransfer

```solidity
function canTransfer(address from, address to, uint256 value) public view virtual returns (bool)
```

Returns whether a transfer is allowed.

_This preserves the ERC-20 style compliance surface used elsewhere in CMTAT.
The `value` parameter has no ERC-721 meaning, so the rule engine is queried with
an amount of `1`._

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

Returns whether a delegated transfer is allowed.

_This preserves the ERC-20 style compliance surface used elsewhere in CMTAT.
The `value` parameter has no ERC-721 meaning, so the rule engine is queried with
an amount of `1`._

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

_Validates mints, burns, and transfers using the rule engine.
The rule engine expects an amount-based interface, so ERC-721 operations are mapped
to an amount of `1`. The original `tokenId` is still preserved in the revert data._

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

_Enforces {PAUSER_ROLE} for pause and unpause operations._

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

