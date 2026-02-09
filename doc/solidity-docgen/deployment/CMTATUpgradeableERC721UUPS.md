# Solidity API

## CMTATUpgradeableERC721UUPS

### PROXY_UPGRADE_ROLE

```solidity
bytes32 PROXY_UPGRADE_ROLE
```

Role required to authorize UUPS upgrades.

### constructor

```solidity
constructor(address forwarderIrrevocable) public
```

### _authorizeUpgrade

```solidity
function _authorizeUpgrade(address newImplementation) internal virtual
```

_Authorization hook for UUPS upgrades._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newImplementation | address | Address of the new implementation contract. |

