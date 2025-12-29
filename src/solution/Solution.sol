// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract Solution {
    address private s_owner;
    int256 private s_number;

    constructor() {
        s_owner = msg.sender;
    }

    function setNumber(int256 _number) public {
        s_number = _number;
    }

    function owner() external view returns (address) {
        return s_owner;
    }

    function getNumber() external view returns (int256) {
        return s_number;
    }
}
