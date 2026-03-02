# Solidity API

## CMTATBaseGeneric

_CMTAT with no-related ERC-20 modules_

### __CMTAT_init

```solidity
function __CMTAT_init(address admin, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, contract IERC1643 documentEngine_) internal virtual
```

_calls the different initialize functions from the different modules_

### __CMTATBaseGeneric_init

```solidity
function __CMTATBaseGeneric_init(address admin, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, contract IERC1643 documentEngine_) internal
```

Initializes the CMTAT base generic module.

_Wrapper to satisfy upgradeable initializer ordering checks._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| admin | address | Address of the admin of contract (access control). |
| extraInformationAttributes_ | struct ICMTATConstructor.ExtraInformationAttributes | TokenId, terms, information metadata. |
| documentEngine_ | contract IERC1643 | External document engine (IERC1643). |

### __CMTAT_openzeppelin_init_unchained

```solidity
function __CMTAT_openzeppelin_init_unchained() internal virtual
```

### __CMTAT_modules_init_unchained

```solidity
function __CMTAT_modules_init_unchained(address admin, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, contract IERC1643 documentEngine_) internal virtual
```

### _authorizeDocumentManagement

```solidity
function _authorizeDocumentManagement() internal virtual
```

### _authorizeExtraInfoManagement

```solidity
function _authorizeExtraInfoManagement() internal virtual
```

