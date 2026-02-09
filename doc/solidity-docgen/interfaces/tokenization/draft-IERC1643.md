# Solidity API

## IERC1643

_Part of the ERC1400 Security Token Standards
Contrary to the original specification, use a struct Document to represent a Document_

### Document

_Struct used to represent a document and its metadata._

```solidity
struct Document {
  string uri;
  bytes32 documentHash;
  uint256 lastModified;
}
```

### getDocument

```solidity
function getDocument(string name) external view returns (struct IERC1643.Document document)
```

Retrieves a document by its registered name.

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| name | string | The unique name used to identify the document. |

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| document | struct IERC1643.Document | The associated document's metadata (URI, hash, timestamp). |

### getAllDocuments

```solidity
function getAllDocuments() external view returns (string[] documentNames_)
```

Returns the list of all document names registered in the contract.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| documentNames_ | string[] | An array of strings representing all document identifiers. |

