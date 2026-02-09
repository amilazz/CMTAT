# Solidity API

## ICMTATDeactivate

The issuer must be able to “deactivate” the smart contract, to prevent execution of transactions on
the distributed ledger.
Contrary to the “burn” function, the “deactivateContract” function
affects all tokens in issuance, and not only some of them. 

a) This function is necessary to allow the issuer to carry out certain corporate actions 
(e.g. share splits, reverse splits or mergers), which 
require that all existing tokens are either canceled or immobilized and decoupled from the shares
(i.e. the tokens no longer represent shares).

b) The “deactivateContract” function can also be used if the issuer decides that it no longer wishes
to have its shares issued in the form of ledger-based securities

The “deactivateContract” function does not delete the smart contract’s 
storage and code, i.e. tokens are not burned by the function, however it permanently and
irreversibly deactivates the smart contract (unless a proxy is used).

### Deactivated

```solidity
event Deactivated(address account)
```

Emitted when the contract is permanently deactivated.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| account | address | The address that performed the deactivation. |

### deactivateContract

```solidity
function deactivateContract() external
```

### deactivated

```solidity
function deactivated() external view returns (bool isDeactivated)
```

Returns whether the contract has been permanently deactivated.

_Returns `true` if `deactivateContract()` has been successfully called._

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| isDeactivated | bool | A boolean indicating the deactivation status. |

## ICMTATBase

Defines base properties and metadata structure for a tokenized asset.

_Includes token ID, terms (using IERC1643-compliant document), and a general information field._

### CMTATTerms

```solidity
struct CMTATTerms {
  string name;
  struct IERC1643.Document doc;
}
```

### Information

```solidity
event Information(string newInformation)
```

Emitted when the general information field is updated.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newInformation | string | The newly assigned metadata or descriptive text. |

### Terms

```solidity
event Terms(struct ICMTATBase.CMTATTerms newTerm)
```

Emitted when new tokenization terms are set.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newTerm | struct ICMTATBase.CMTATTerms | The new Terms structure containing name and document reference. |

### TokenId

```solidity
event TokenId(string newTokenIdIndexed, string newTokenId)
```

Emitted when the token ID is set or updated.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newTokenIdIndexed | string | The token ID (indexed for filtering). |
| newTokenId | string | The full token ID string. |

### tokenId

```solidity
function tokenId() external view returns (string tokenId_)
```

### terms

```solidity
function terms() external view returns (struct ICMTATBase.CMTATTerms terms_)
```

### information

```solidity
function information() external view returns (string information_)
```

### setTokenId

```solidity
function setTokenId(string tokenId_) external
```

Sets a new tokenization token ID.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| tokenId_ | string | The token ID string to assign to the tokenized asset. |

### setTerms

```solidity
function setTerms(struct IERC1643CMTAT.DocumentInfo terms_) external
```

Sets new tokenization terms using a document reference.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| terms_ | struct IERC1643CMTAT.DocumentInfo | The `DocumentInfo` structure referencing the terms document (name + URI + hash). |

### setInformation

```solidity
function setInformation(string information_) external
```

Sets or updates the general information field.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| information_ | string | A string describing token attributes, usage, or metadata URI. |

## ICMTATCreditEvents

### creditEvents

```solidity
function creditEvents() external view returns (struct ICMTATCreditEvents.CreditEvents creditEvents_)
```

Returns credit events

### CreditEvents

```solidity
struct CreditEvents {
  bool flagDefault;
  bool flagRedeemed;
  string rating;
}
```

## ICMTATDebt

interface to represent debt tokens

### DebtInformation

```solidity
struct DebtInformation {
  struct ICMTATDebt.DebtIdentifier debtIdentifier;
  struct ICMTATDebt.DebtInstrument debtInstrument;
}
```

### DebtIdentifier

_Information on the issuer and other persons involved_

```solidity
struct DebtIdentifier {
  string issuerName;
  string issuerDescription;
  string guarantor;
  string debtHolder;
}
```

### DebtInstrument

dev Information on the Instruments

```solidity
struct DebtInstrument {
  uint256 interestRate;
  uint256 parValue;
  uint256 minimumDenomination;
  string issuanceDate;
  string maturityDate;
  string couponPaymentFrequency;
  string interestScheduleFormat;
  string interestPaymentDate;
  string dayCountConvention;
  string businessDayConvention;
  string currency;
  address currencyContract;
}
```

### debt

```solidity
function debt() external view returns (struct ICMTATDebt.DebtInformation debtInformation_)
```

Returns debt information

