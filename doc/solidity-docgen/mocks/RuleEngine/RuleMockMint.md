# Solidity API

## RuleMockMint

### canTransfer

```solidity
function canTransfer(address _from, address _to, uint256 _amount) public pure returns (bool isValid)
```

### detectTransferRestriction

```solidity
function detectTransferRestriction(address _from, address, uint256 _amount) public pure returns (uint8)
```

_20 the limit of the maximum amount_

### detectTransferRestrictionFrom

```solidity
function detectTransferRestrictionFrom(address, address _from, address _to, uint256 _amount) public pure returns (uint8)
```

### canReturnTransferRestrictionCode

```solidity
function canReturnTransferRestrictionCode(uint8 _restrictionCode) public pure returns (bool)
```

_Returns true if the restriction code exists, and false otherwise._

### messageForTransferRestriction

```solidity
function messageForTransferRestriction(uint8 _restrictionCode) external pure returns (string)
```

