# Solidity API

## IGetCCIPAdmin

### CCIPAdminTransferred

```solidity
event CCIPAdminTransferred(address previousAdmin, address newAdmin)
```

### getCCIPAdmin

```solidity
function getCCIPAdmin() external view returns (address)
```

Returns the admin of the token.

_This method is named to never conflict with existing methods._

