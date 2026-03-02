# Solidity API

## CMTATStandaloneERC721

Standalone, non-upgradeable CMTAT ERC-721 deployment entrypoint.

_Use this contract when the token should be deployed without a proxy. The constructor
executes the full initializer chain immediately so the instance is initialized atomically
at deployment time._

### constructor

```solidity
constructor(address forwarderIrrevocable, address admin, struct ICMTATConstructor.ERC721Attributes ERC721Attributes_, struct ICMTATConstructor.ExtraInformationAttributes extraInformationAttributes_, struct ICMTATConstructor.Engine engines_) public
```

