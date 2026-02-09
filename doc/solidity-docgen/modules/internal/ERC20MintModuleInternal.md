# Solidity API

## ERC20MintModuleInternal

_Contains all mint functions, inherits from ERC-20_

### CMTAT_MintModule_EmptyAccounts

```solidity
error CMTAT_MintModule_EmptyAccounts()
```

Reverts when the `accounts` array provided for a mint batch operation is empty.

### CMTAT_MintModule_AccountsValueslengthMismatch

```solidity
error CMTAT_MintModule_AccountsValueslengthMismatch()
```

Reverts when the `accounts` and `values` arrays provided for batch minting have mismatched lengths.

_Both arrays must have the same number of elements._

### CMTAT_MintModule_EmptyTos

```solidity
error CMTAT_MintModule_EmptyTos()
```

Reverts when the `tos` array provided for a batch transfer is empty.

### CMTAT_MintModule_TosValueslengthMismatch

```solidity
error CMTAT_MintModule_TosValueslengthMismatch()
```

Reverts when the `tos` and `values` arrays provided for batch transfer have mismatched lengths.

_Both arrays must contain the same number of elements._

### _batchMint

```solidity
function _batchMint(address[] accounts, uint256[] values) internal virtual
```

### _batchTransfer

```solidity
function _batchTransfer(address[] tos, uint256[] values) internal virtual returns (bool success_)
```

### _mintOverride

```solidity
function _mintOverride(address account, uint256 value) internal virtual
```

@dev Can be override to emit event

### _minterTransferOverride

```solidity
function _minterTransferOverride(address from, address to, uint256 value) internal virtual
```

