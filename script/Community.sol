// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {Community} from "../src/Community.sol";

contract CommunityScript is Script {
    Community public community;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        community = new Community("JikkaProject", address(0), address(0));

        vm.stopBroadcast();
    }
}
