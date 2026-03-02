# Solidity API

## CMTATBaseERC721ERC2771

Adds ERC-2771 meta-transaction support to the ERC-721 deployment path.

_This layer resolves the context overrides required when combining the CMTAT ERC-721
stack with OpenZeppelin's trusted-forwarder context._

### _msgSender

```solidity
function _msgSender() internal view virtual returns (address sender)
```

Returns the effective sender for the current call.

_When the trusted forwarder is used, this resolves the original signer instead of
the forwarder address._

### _contextSuffixLength

```solidity
function _contextSuffixLength() internal view virtual returns (uint256)
```

Returns the calldata suffix length reserved for ERC-2771 context.

_This is used by OpenZeppelin's ERC-2771 machinery to strip appended sender data._

### _msgData

```solidity
function _msgData() internal view virtual returns (bytes)
```

Returns calldata without the ERC-2771 context suffix.

_When forwarded calls are used, the appended sender bytes are excluded from the
application-visible calldata._

