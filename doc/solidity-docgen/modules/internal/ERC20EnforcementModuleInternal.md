# Solidity API

## ERC20EnforcementModuleInternal

_Contains specific ERC-20 enforcement actions_

### CMTAT_ERC20EnforcementModule_ValueExceedsAvailableBalance

```solidity
error CMTAT_ERC20EnforcementModule_ValueExceedsAvailableBalance()
```

### CMTAT_ERC20EnforcementModule_ValueExceedsActiveBalance

```solidity
error CMTAT_ERC20EnforcementModule_ValueExceedsActiveBalance()
```

### CMTAT_ERC20EnforcementModule_ValueExceedsFrozenBalance

```solidity
error CMTAT_ERC20EnforcementModule_ValueExceedsFrozenBalance()
```

### ERC20EnforcementModuleStorage

```solidity
struct ERC20EnforcementModuleStorage {
  mapping(address => uint256) _frozenTokens;
}
```

### _freezePartialTokens

```solidity
function _freezePartialTokens(address account, uint256 value, bytes data) internal virtual
```

### _unfreezePartialTokens

```solidity
function _unfreezePartialTokens(address account, uint256 value, bytes data) internal virtual
```

### _unfreezeTokens

```solidity
function _unfreezeTokens(address from, uint256 value, bytes data) internal virtual
```

_unfreeze tokens during a forced transfer/burn_

### _forcedTransfer

```solidity
function _forcedTransfer(address from, address to, uint256 value, bytes data) internal virtual
```

### _checkActiveBalanceAndRevert

```solidity
function _checkActiveBalanceAndRevert(address from, uint256 value) internal view virtual
```

### _checkActiveBalance

```solidity
function _checkActiveBalance(address from, uint256 value) internal view virtual returns (bool)
```

### _getFrozenTokens

```solidity
function _getFrozenTokens(address account) internal view virtual returns (uint256)
```

### _getActiveBalanceOf

```solidity
function _getActiveBalanceOf(address account) internal view returns (uint256)
```

