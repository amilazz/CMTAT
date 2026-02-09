# Solidity API

## CMTATBaseERC721ERC2771

### _msgSender

```solidity
function _msgSender() internal view virtual returns (address sender)
```

Returns the sender for ERC2771 meta-transactions.

_This override is only required when using ERC2771Module._

### _contextSuffixLength

```solidity
function _contextSuffixLength() internal view virtual returns (uint256)
```

Returns the ERC2771 context suffix length.

_This override is only required when using ERC2771Module._

### _msgData

```solidity
function _msgData() internal view virtual returns (bytes)
```

Returns the calldata excluding the ERC2771 context suffix.

_This override is only required when using ERC2771Module._

