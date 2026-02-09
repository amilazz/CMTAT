# Solidity API

## IRuleEngine

### transferred

```solidity
function transferred(address spender, address from, address to, uint256 value) external
```

@notice
 Function called whenever tokens are transferred from one wallet to another
 @dev 
 Must revert if the transfer is invalid
 Same name as ERC-3643 but with one supplementary argument `spender`
 This function can be used to update state variables of the RuleEngine contract
 This function can be called ONLY by the token contract bound to the RuleEngine
 @param spender spender address (sender)
 @param from token holder address
 @param to receiver address
 @param value value of tokens involved in the transfer

