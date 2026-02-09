# Solidity API

## RuleEngineMock

### _rules

```solidity
contract IRule[] _rules
```

### authorizedSpender

```solidity
address authorizedSpender
```

### RuleEngine_InvalidTransfer

```solidity
error RuleEngine_InvalidTransfer(address from, address to, uint256 value)
```

### constructor

```solidity
constructor(address spender) public
```

### setRules

```solidity
function setRules(contract IRule[] rules_) external
```

_define the rules, the precedent rules will be overwritten_

### rulesCount

```solidity
function rulesCount() external view returns (uint256)
```

_return the number of rules_

### rule

```solidity
function rule(uint256 ruleId) external view returns (contract IRule)
```

_return the rule at the index specified by ruleId_

### rules

```solidity
function rules() external view returns (contract IRule[])
```

_return all the rules_

### detectTransferRestriction

```solidity
function detectTransferRestriction(address from, address to, uint256 value) public view returns (uint8)
```

Returns a uint8 code to indicate if a transfer is restricted or not

_See {ERC-1404}
This function is where an issuer enforces the restriction logic of their token transfers. 
Some examples of this might include:
- checking if the token recipient is whitelisted, 
- checking if a sender's tokens are frozen in a lock-up period, etc._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | The address sending tokens. |
| to | address | The address receiving tokens. |
| value | uint256 | amount of tokens to transfer |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | uint8 | uint8 restricted code, 0 means the transfer is authorized |

### detectTransferRestrictionFrom

```solidity
function detectTransferRestrictionFrom(address spender, address from, address to, uint256 value) public view returns (uint8)
```

Returns a uint8 code to indicate if a transfer is restricted or not

_See {ERC-1404}
Add an additionnal argument `spender`
This function is where an issuer enforces the restriction logic of their token transfers. 
Some examples of this might include:
- checking if the token recipient is whitelisted, 
- checking if a sender's tokens are frozen in a lock-up period, etc._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | uint8 | uint8 restricted code, 0 means the transfer is authorized |

### canTransfer

```solidity
function canTransfer(address from, address to, uint256 value) public view returns (bool)
```

Returns true if the transfer is valid, and false otherwise.

_Don't check the balance and the user's right (access control)_

### canTransferFrom

```solidity
function canTransferFrom(address spender, address from, address to, uint256 value) public view returns (bool)
```

Checks if `spender` can transfer `value` tokens from `from` to `to` under compliance rules.

_Does not check balances or access rights (Access Control)._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| spender | address | The address performing the transfer. |
| from | address | The source address. |
| to | address | The destination address. |
| value | uint256 | The number of tokens to transfer. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | bool | isCompliant True if the transfer complies with policy. |

### transferred

```solidity
function transferred(address spender, address from, address to, uint256 value) public view
```

@notice
 Function called whenever tokens are transferred from one wallet to another
 @dev 
 Must revert if the transfer is invalid
 Same name as ERC-3643 but with one supplementary argument `spender`
 This function can be used to update state variables of the RuleEngine contract
 This function can be called ONLY by the token contract bound to the RuleEngine
 @param spender spender address (sender)
 @param from token holder address
 @param to receiver address
 @param value value of tokens involved in the transfer

### transferred

```solidity
function transferred(address from, address to, uint256 value) public view
```

@notice
 Function called whenever tokens are transferred
 from one wallet to another
 @dev 
 This function can be used to update state variables of the compliance contract
 This function can be called ONLY by the token contract bound to the compliance
 @param from The address of the sender
 @param to The address of the receiver
 @param value value of tokens involved in the transfer

### messageForTransferRestriction

```solidity
function messageForTransferRestriction(uint8 _restrictionCode) public view returns (string)
```

@dev
For all the rules, each restriction code has to be unique.

