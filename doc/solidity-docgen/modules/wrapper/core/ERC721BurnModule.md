# Solidity API

## ERC721BurnModule

Public burn surface for the CMTAT ERC-721 flow.

_Exposes single and batch burn operations while delegating authorization and
ownership validation details to derived contracts._

### BURNER_ROLE

```solidity
bytes32 BURNER_ROLE
```

Role required to burn tokens.

### onlyBurner

```solidity
modifier onlyBurner()
```

_Restricts access to accounts authorized to burn._

### burn

```solidity
function burn(uint256 tokenId) public virtual
```

Burns a token by tokenId.

_The current owner is looked up before the burn hook is executed._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| tokenId | uint256 | The tokenId to burn. @custom:access-control - the caller must have the `BURNER_ROLE`. |

### burn

```solidity
function burn(address account, uint256 value, bytes data) public virtual
```

Burns a token using the IERC5679 interface.

_For ERC-721 deployments, `value` is interpreted as `tokenId`._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | Owner of the token to burn. |
| value | uint256 | TokenId to burn. |
| data | bytes | Unused data field for IERC5679 compatibility. @custom:access-control - the caller must have the `BURNER_ROLE`. |

### batchBurn

```solidity
function batchBurn(address[] owners, uint256[] tokenIds, bytes data) public virtual
```

Burns multiple tokens in a single call.

_`owners` and `tokenIds` must have the same non-zero length._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| owners | address[] | Owners of the tokens to burn. |
| tokenIds | uint256[] | TokenIds to burn. |
| data | bytes | Optional data emitted with the {BatchBurn} event. @custom:access-control - the caller must have the `BURNER_ROLE`. |

### _authorizeBurn

```solidity
function _authorizeBurn() internal virtual
```

_Authorization hook for burning. Must enforce {BURNER_ROLE}._

