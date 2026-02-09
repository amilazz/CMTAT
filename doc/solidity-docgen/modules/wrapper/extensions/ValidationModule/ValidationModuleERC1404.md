# Solidity API

## ValidationModuleERC1404

_Validation module (ERC-1404)

Useful for to restrict and validate transfers_

### TEXT_TRANSFER_OK

```solidity
string TEXT_TRANSFER_OK
```

### TEXT_UNKNOWN_CODE

```solidity
string TEXT_UNKNOWN_CODE
```

### TEXT_TRANSFER_REJECTED_FROM_FROZEN

```solidity
string TEXT_TRANSFER_REJECTED_FROM_FROZEN
```

### TEXT_TRANSFER_REJECTED_TO_FROZEN

```solidity
string TEXT_TRANSFER_REJECTED_TO_FROZEN
```

### TEXT_TRANSFER_REJECTED_SPENDER_FROZEN

```solidity
string TEXT_TRANSFER_REJECTED_SPENDER_FROZEN
```

### TEXT_TRANSFER_REJECTED_PAUSED

```solidity
string TEXT_TRANSFER_REJECTED_PAUSED
```

### TEXT_TRANSFER_REJECTED_DEACTIVATED

```solidity
string TEXT_TRANSFER_REJECTED_DEACTIVATED
```

### messageForTransferRestriction

```solidity
function messageForTransferRestriction(uint8 restrictionCode) public view virtual returns (string message)
```

returns the human readable explanation 
corresponding to the error code returned by detectTransferRestriction

_see {ERC-1404}_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| restrictionCode | uint8 | The error code returned by detectTransferRestriction |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| message | string | The human readable explanation corresponding to the error code returned by detectTransferRestriction |

### detectTransferRestriction

```solidity
function detectTransferRestriction(address from, address to, uint256 value) public view virtual returns (uint8 code)
```

check if value token can be transferred from `from` to `to`

_see {ERC-1404}_

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| from | address | address The address which you want to send tokens from |
| to | address | address The address which you want to transfer to |
| value | uint256 | uint256 the amount of tokens to be transferred |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| code | uint8 | of the rejection reason |

### detectTransferRestrictionFrom

```solidity
function detectTransferRestrictionFrom(address spender, address from, address to, uint256 value) public view virtual returns (uint8 code)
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
| code | uint8 | uint8 restricted code, 0 means the transfer is authorized |

### _detectTransferRestriction

```solidity
function _detectTransferRestriction(address from, address to, uint256) internal view virtual returns (uint8 code)
```

_override this function to add further restriction_

