# Solidity API

## CCIPModule

_Implement CCIP specific functions to make CMTAT compatible with Chainlink CCIP (CCT standard)_

### CMTAT_CCIPModule_SameValue

```solidity
error CMTAT_CCIPModule_SameValue()
```

### CCIPModuleStorage

```solidity
struct CCIPModuleStorage {
  address s_ccipAdmin;
}
```

### onlyCCIPSetAdmin

```solidity
modifier onlyCCIPSetAdmin()
```

_Modifier to restrict access to the function setCCIPAdmin_

### setCCIPAdmin

```solidity
function setCCIPAdmin(address newAdmin) public virtual
```

Transfers the CCIPAdmin role to a new address

_only auhorised addresses (onlyCCIPSetAdmin) can call this function, NOT the current ccipAdmin, and 1-step ownership transfer is used._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newAdmin | address | The address to transfer the CCIPAdmin role to. Setting to address(0) is a valid way to revoke the role |

### getCCIPAdmin

```solidity
function getCCIPAdmin() public view virtual returns (address)
```

Returns the current CCIPAdmin

### _authorizeCCIPSetAdmin

```solidity
function _authorizeCCIPSetAdmin() internal virtual
```

### _getCCIPModuleStorage

```solidity
function _getCCIPModuleStorage() internal pure returns (struct CCIPModule.CCIPModuleStorage $)
```

