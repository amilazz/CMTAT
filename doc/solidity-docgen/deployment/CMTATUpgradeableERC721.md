# Solidity API

## CMTATUpgradeableERC721

Proxy-compatible CMTAT ERC-721 implementation for Transparent or Beacon proxies.

_This contract is meant to be used as an implementation behind a proxy. Its constructor
locks the implementation by disabling initializers, while the proxy calls {initialize}._

### constructor

```solidity
constructor(address forwarderIrrevocable) public
```

