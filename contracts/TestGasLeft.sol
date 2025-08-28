// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract TestGasLeft {
    bool public isEntered = false;

    modifier gateOne() {
        require(msg.sender != 0xb5858B8EDE0030e46C0Ac1aaAedea8Fb71EF423C);
        _;
    }

    modifier gateTwo() {
        require(gasleft() % 8191 == 0, "Should modify gas limit");
        _;
    }

    function entrance() public gateOne gateTwo {
        isEntered = true;
    }
}