# Solidity API

## CMTATUpgradeableUUPS

### PROXY_UPGRADE_ROLE

```solidity
bytes32 PROXY_UPGRADE_ROLE
```

### constructor

```solidity
constructor(address forwarderIrrevocable) public
```

### _authorizeUpgrade

```solidity
function _authorizeUpgrade(address newImplementation) internal virtual
```

_Function that should revert when `msg.sender` is not authorized to upgrade the contract. Called by
{upgradeToAndCall}.

Normally, this function will use an xref:access.adoc[access control] modifier such as {Ownable-onlyOwner}.

```solidity
function _authorizeUpgrade(address) internal onlyOwner {}
```_

