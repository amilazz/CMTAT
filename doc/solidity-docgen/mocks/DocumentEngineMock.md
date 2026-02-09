# Solidity API

## IERC1643Whole

### DocumentInfo

_uri The URI of the document
documentHash The hash of the document contents
lastModified The timestamp of the last modification_

```solidity
struct DocumentInfo {
  string name;
  string uri;
  bytes32 documentHash;
}
```

### setDocument

```solidity
function setDocument(struct IERC1643Whole.DocumentInfo doc) external
```

### removeDocument

```solidity
function removeDocument(string name) external
```

### DocumentRemoved

```solidity
event DocumentRemoved(string name, struct IERC1643.Document doc)
```

### DocumentUpdated

```solidity
event DocumentUpdated(string name, struct IERC1643.Document doc)
```

## DocumentEngineMock

### DocumentDoesNotExist

```solidity
error DocumentDoesNotExist()
```

_Error thrown when a document does not exist_

### getDocument

```solidity
function getDocument(string name) external view returns (struct IERC1643.Document doc)
```

Retrieves the document details by name

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| name | string | The name of the document |

### setDocument

```solidity
function setDocument(struct IERC1643Whole.DocumentInfo doc_) external
```

Sets or updates a document

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| doc_ | struct IERC1643Whole.DocumentInfo | the document |

### removeDocument

```solidity
function removeDocument(string name) external
```

Removes a document

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| name | string | The name of the document |

### getAllDocuments

```solidity
function getAllDocuments() external view returns (string[])
```

Retrieves all document names

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| [0] | string[] | An array of document names |

