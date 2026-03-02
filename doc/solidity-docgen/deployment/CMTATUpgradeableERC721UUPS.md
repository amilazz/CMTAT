# Solidity API

## CMTATUpgradeableERC721UUPS

UUPS-upgradeable CMTAT ERC-721 implementation.

_This contract is designed for UUPS proxies. It behaves like the standard ERC-721
proxy implementation and additionally exposes the UUPS upgrade authorization hook guarded
by {PROXY_UPGRADE_ROLE}._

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

Authorizes an implementation upgrade.

_Authorization hook for UUPS upgrades._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newImplementation | address | Address of the new implementation contract. @custom:access-control - the caller must have the `PROXY_UPGRADE_ROLE`. |

