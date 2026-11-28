# Audit: KingGame - Denial of Service (DoS)

## Summary
Severity: High
Contract: King.sol

The `becomeKing()` function pushes ETH to the previous king.
If the previous king is a malicious contract that rejects ETH,
the whole transaction reverts and no one can become king.

## Vulnerability
In `King.sol`:
```solidity
(bool sent, ) = king.call{value: msg.value}("");
require(sent, "Failed to pay previous king");
