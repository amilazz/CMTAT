# Solidity API

## ValidationModule

_Useful for to restrict and validate transfers_

### _canTransferGenericByModule

```solidity
function _canTransferGenericByModule(address spender, address from, address to) internal view virtual returns (bool)
```

_Entrypoint to check mint/burn/standard transfer_

### _canMintBurnByModule

```solidity
function _canMintBurnByModule(address target) internal view virtual returns (bool)
```

_check if the contract is deactivated or the address is frozen
check relevant for mint and burn operations
Use forcedTransfer (or forcedBurn) to burn tokens from a frozen address_

### _canTransferStandardByModule

```solidity
function _canTransferStandardByModule(address spender, address from, address to) internal view virtual returns (bool)
```

_calls Pause and Enforcement module
check relevant for standard transfer
We don't check deactivated() because the contract must be in the pause state to be deactivated_

