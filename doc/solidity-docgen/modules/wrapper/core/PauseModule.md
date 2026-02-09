# Solidity API

## PauseModule

_Put in pause or deactivate the contract
The issuer must be able to “pause” the smart contract, 
to prevent execution of transactions on the distributed ledger until the issuer puts an end to the pause. 

Useful for scenarios such as preventing trades until the end of an evaluation
period, or having an emergency switch for freezing all token transfers in the
event of a large bug._

### CMTAT_PauseModule_ContractIsDeactivated

```solidity
error CMTAT_PauseModule_ContractIsDeactivated()
```

### PAUSER_ROLE

```solidity
bytes32 PAUSER_ROLE
```

### PauseModuleStorage

```solidity
struct PauseModuleStorage {
  bool _isDeactivated;
}
```

### onlyPauseManager

```solidity
modifier onlyPauseManager()
```

_Modifier to restrict access to the burner functions_

### onlyDeactivateContractManager

```solidity
modifier onlyDeactivateContractManager()
```

### pause

```solidity
function pause() public virtual
```

Pauses the contract.
@custom:access-control
- the caller must have the `PAUSER_ROLE`.

### unpause

```solidity
function unpause() public virtual
```

Unpauses the contract when it is not deactivated.
@custom:access-control
- the caller must have the `PAUSER_ROLE`.

### deactivateContract

```solidity
function deactivateContract() public virtual
```

Permanently deactivates the contract while paused.
@custom:access-control
- the caller must have the `DEFAULT_ADMIN_ROLE`.
@custom:devimpl
With a proxy architecture, it is still possible to rollback by deploying a new implementation which sets the variable to false.

### paused

```solidity
function paused() public view virtual returns (bool)
```

Indicates whether the contract is currently paused.

_When paused, token transfers are disabled._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | True if the contract is paused, false otherwise. |

### deactivated

```solidity
function deactivated() public view virtual returns (bool)
```

Returns whether the contract has been permanently deactivated.

_Returns `true` if `deactivateContract()` has been successfully called._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool |  |

### _authorizePause

```solidity
function _authorizePause() internal virtual
```

### _authorizeDeactivate

```solidity
function _authorizeDeactivate() internal virtual
```

