# Solidity API

## ICMTATConstructor

interface to represent arguments used for CMTAT constructor / initialize

### Engine

```solidity
struct Engine {
  contract IRuleEngine ruleEngine;
  contract ISnapshotEngine snapshotEngine;
  contract IERC1643 documentEngine;
}
```

### ERC20Attributes

```solidity
struct ERC20Attributes {
  string name;
  string symbol;
  uint8 decimalsIrrevocable;
}
```

### ERC721Attributes

ERC-721 attributes used during deployment/initialization.

```solidity
struct ERC721Attributes {
  string name;
  string symbol;
  uint256 startTokenId;
}
```

### ExtraInformationAttributes

```solidity
struct ExtraInformationAttributes {
  string tokenId;
  struct IERC1643CMTAT.DocumentInfo terms;
  string information;
}
```

