// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {Discussion} from "../src/Discussion.sol";

contract DiscussionScript is Script {
    Discussion public discussion;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        discussion = new Discussion(address(0));

        vm.stopBroadcast();
    }
}
