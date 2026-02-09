# Solidity API

## IERC1404

### detectTransferRestriction

```solidity
function detectTransferRestriction(address from, address to, uint256 value) external view returns (uint8)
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

### messageForTransferRestriction

```solidity
function messageForTransferRestriction(uint8 restrictionCode) external view returns (string)
```

_See {ERC-1404}
This function is effectively an accessor for the "message", 
a human-readable explanation as to why a transaction is restricted._

## IERC1404Extend

### REJECTED_CODE_BASE

```solidity
enum REJECTED_CODE_BASE {
  TRANSFER_OK,
  TRANSFER_REJECTED_DEACTIVATED,
  TRANSFER_REJECTED_PAUSED,
  TRANSFER_REJECTED_FROM_FROZEN,
  TRANSFER_REJECTED_TO_FROZEN,
  TRANSFER_REJECTED_SPENDER_FROZEN,
  TRANSFER_REJECTED_FROM_INSUFFICIENT_ACTIVE_BALANCE
}
```

### detectTransferRestrictionFrom

```solidity
function detectTransferRestrictionFrom(address spender, address from, address to, uint256 value) external view returns (uint8)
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

