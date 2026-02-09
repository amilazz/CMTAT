# Solidity API

## CMTATBaseGeneric

_CMTAT with no-related ERC-20 modules_

### __CMTAT_init

```solidity
function __CMTAT_init(address admin, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, contract IERC1643 documentEngine_) internal virtual
```

_calls the different initialize functions from the different modules_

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

