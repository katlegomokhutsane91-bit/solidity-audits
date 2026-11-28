// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract KingGameFixed {
    address public king;
    uint public prize;
    mapping(address => uint) public pendingWithdrawals;

    constructor() {
        king = msg.sender;
    }

    function becomeKing() external payable {
        require(msg.value > prize, "Need more ETH than prize");
        pendingWithdrawals[king] += prize;
        king = msg.sender;
        prize = msg.value;
    }

    function withdraw() external {
        uint amount = pendingWithdrawals[msg.sender];
        require(amount > 0, "Nothing to withdraw");
        pendingWithdrawals[msg.sender] = 0;
        (bool sent, ) = msg.sender.call{value: amount}("");
        require(sent, "Withdraw failed");
    }
}
