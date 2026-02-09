# Solidity API

## AccessControlModule

### CMTAT_AccessControlModule_AddressZeroNotAllowed

```solidity
error CMTAT_AccessControlModule_AddressZeroNotAllowed()
```

### __AccessControlModule_init_unchained

```solidity
function __AccessControlModule_init_unchained(address admin) internal
```

Internal initializer that sets the provided address as the default admin.
@dev
 - MUST be called only during initialization (`onlyInitializing`).
 - Reverts if `admin` is the zero address.
 - Grants `DEFAULT_ADMIN_ROLE` to `admin`.  
   The return value of `_grantRole` is intentionally ignored, as it returns `false`
   only when the role was already assigned.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| admin | address | The address that will receive the `DEFAULT_ADMIN_ROLE`. |

### hasRole

```solidity
function hasRole(bytes32 role, address account) public view virtual returns (bool)
```

_Returns `true` if `account` has been granted `role`._

