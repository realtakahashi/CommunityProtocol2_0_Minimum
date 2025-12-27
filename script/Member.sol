// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {Member} from "../src/Member.sol";

contract MemberScript is Script {
    Member public member;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        member = new Member(msg.sender);

        vm.stopBroadcast();
    }
}
