# Solidity API

## ERC20BurnModuleInternal

_Contains all burn functions, inherits from ERC-20_

### CMTAT_BurnModule_EmptyAccounts

```solidity
error CMTAT_BurnModule_EmptyAccounts()
```

Reverts when the `accounts` array provided for a batch burn operation is empty.

### CMTAT_BurnModule_AccountsValueslengthMismatch

```solidity
error CMTAT_BurnModule_AccountsValueslengthMismatch()
```

Reverts when the `accounts` and `values` arrays provided for batch burning have mismatched lengths.

_Both arrays must contain the same number of elements._

### _batchBurn

```solidity
function _batchBurn(address[] accounts, uint256[] values) internal virtual
```

_internal function to burn in batch_

### _burnOverride

```solidity
function _burnOverride(address account, uint256 value) internal virtual
```

_Internal function to burn
Can be override to perform supplementary check on burn action_

