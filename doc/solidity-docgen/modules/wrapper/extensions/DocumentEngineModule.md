# Solidity API

## DocumentEngineModule

_Retrieve documents from a documentEngine_

### DOCUMENT_ROLE

```solidity
bytes32 DOCUMENT_ROLE
```

### DocumentEngineModuleStorage

```solidity
struct DocumentEngineModuleStorage {
  contract IERC1643 _documentEngine;
}
```

### onlyDocumentManager

```solidity
modifier onlyDocumentManager()
```

### __DocumentEngineModule_init_unchained

```solidity
function __DocumentEngineModule_init_unchained(contract IERC1643 documentEngine_) internal virtual
```

@dev

- set a DocumentEngine if address different from zero

### documentEngine

```solidity
function documentEngine() public view virtual returns (contract IERC1643 documentEngine_)
```

Returns the address of the current document engine.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| documentEngine_ | contract IERC1643 | The IERC1643 document engine currently in use. |

### getDocument

```solidity
function getDocument(string name) public view virtual returns (struct IERC1643.Document document)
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
function getAllDocuments() public view virtual returns (string[] documentNames_)
```

Returns the list of all document names registered in the contract.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| documentNames_ | string[] | An array of strings representing all document identifiers. |

### setDocumentEngine

```solidity
function setDocumentEngine(contract IERC1643 documentEngine_) public virtual
```

Sets a new document engine contract.

_Only changes the engine if the new address is different from the current one.
Throws {CMTAT_DocumentEngineModule_SameValue} if the same engine is provided._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| documentEngine_ | contract IERC1643 | The address of the new IERC1643-compliant document engine. |

### _setDocumentEngine

```solidity
function _setDocumentEngine(struct DocumentEngineModule.DocumentEngineModuleStorage $, contract IERC1643 documentEngine_) internal virtual
```

### _authorizeDocumentManagement

```solidity
function _authorizeDocumentManagement() internal virtual
```

