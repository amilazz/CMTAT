# Solidity API

## ExtraInformationModule

### EXTRA_INFORMATION_ROLE

```solidity
bytes32 EXTRA_INFORMATION_ROLE
```

### ExtraInformationModuleStorage

```solidity
struct ExtraInformationModuleStorage {
  string _tokenId;
  struct ICMTATBase.CMTATTerms _terms;
  string _information;
}
```

### onlyExtraInfoManager

```solidity
modifier onlyExtraInfoManager()
```

### __ExtraInformationModule_init_unchained

```solidity
function __ExtraInformationModule_init_unchained(string tokenId_, struct IERC1643CMTAT.DocumentInfo terms_, string information_) internal virtual
```

_Sets the values for {tokenId}, {terms_} and {information}._

### setTokenId

```solidity
function setTokenId(string tokenId_) public virtual
```

_the tokenId will be changed even if the new value is the same as the current one
@custom:access-control
- the caller must have the `EXTRA_INFORMATION_ROLE`._

### setTerms

```solidity
function setTerms(struct IERC1643CMTAT.DocumentInfo terms_) public virtual
```

Updates the terms document.

_The terms will be changed even if the new value is the same as the current one
@custom:access-control
- the caller must have the `EXTRA_INFORMATION_ROLE`._

### setInformation

```solidity
function setInformation(string information_) public virtual
```

Updates the token information field.

_The information will be changed even if the new value is the same as the current one
@custom:access-control
- the caller must have the `EXTRA_INFORMATION_ROLE`._

### tokenId

```solidity
function tokenId() public view virtual returns (string tokenId_)
```

### terms

```solidity
function terms() public view virtual returns (struct ICMTATBase.CMTATTerms terms_)
```

### information

```solidity
function information() public view virtual returns (string information_)
```

### _setTerms

```solidity
function _setTerms(struct IERC1643CMTAT.DocumentInfo terms_) internal
```

### _setTokenId

```solidity
function _setTokenId(struct ExtraInformationModule.ExtraInformationModuleStorage $, string tokenId_) internal virtual
```

### _setTerms

```solidity
function _setTerms(struct ExtraInformationModule.ExtraInformationModuleStorage $, struct IERC1643CMTAT.DocumentInfo terms_) internal virtual
```

### _setInformation

```solidity
function _setInformation(struct ExtraInformationModule.ExtraInformationModuleStorage $, string information_) internal virtual
```

### _authorizeExtraInfoManagement

```solidity
function _authorizeExtraInfoManagement() internal virtual
```

