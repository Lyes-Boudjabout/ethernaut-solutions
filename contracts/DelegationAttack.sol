// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface IDelegation {}

contract DelegationAttack {
    address victim;

    constructor(address _victim) {
        victim = _victim;
    }

    function triggerFallback() public {
        //(bool success,) = victim.call(abi.encodeWithSignature("pwn()"));
        //(success);
    }
}