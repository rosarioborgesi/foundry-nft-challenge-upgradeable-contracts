// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {Solution} from "../src/solution/Solution.sol";

contract DeploySolution is Script {
    function run() public {
        vm.startBroadcast();
        Solution solution = new Solution();
        vm.stopBroadcast();
    }
}
