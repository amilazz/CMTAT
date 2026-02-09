# Solidity API

## IDocumentEngineModule

Interface for modules that delegate document management to an external document engine.

_This interface extends IERC1643 to support standard document handling._

### DocumentEngine

```solidity
event DocumentEngine(contract IERC1643 newDocumentEngine)
```

Emitted when a new document engine is set.

_Indicates that the module now delegates document logic to a new external contract._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| newDocumentEngine | contract IERC1643 | The address of the newly assigned document engine. |

### CMTAT_DocumentEngineModule_SameValue

```solidity
error CMTAT_DocumentEngineModule_SameValue()
```

Thrown when attempting to set the same document engine as the current one.

### setDocumentEngine

```solidity
function setDocumentEngine(contract IERC1643 documentEngine_) external
```

Sets a new document engine contract.

_Only changes the engine if the new address is different from the current one.
Throws {CMTAT_DocumentEngineModule_SameValue} if the same engine is provided._

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| documentEngine_ | contract IERC1643 | The address of the new IERC1643-compliant document engine. |

### documentEngine

```solidity
function documentEngine() external view returns (contract IERC1643 documentEngine_)
```

Returns the address of the current document engine.

#### Return Values

| Name | Type | Description |
| ---- | ---- | ----------- |
| documentEngine_ | contract IERC1643 | The IERC1643 document engine currently in use. |

