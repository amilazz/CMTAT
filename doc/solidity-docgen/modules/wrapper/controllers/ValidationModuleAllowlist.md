# Solidity API

## ValidationModuleAllowlist

_Validation module with allowlist.

Useful for to restrict and validate transfers_

### _canMintBurnByModule

```solidity
function _canMintBurnByModule(address target) internal view virtual returns (bool)
```

_Use forcedTransfer (or forcedBurn) to burn tokens from an non-allowlist address_

### _canTransferStandardByModule

```solidity
function _canTransferStandardByModule(address spender, address from, address to) internal view virtual returns (bool)
```

_Add allowlist check for standard transfer_

