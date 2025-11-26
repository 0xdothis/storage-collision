// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {LogicV1} from "../src/LogicV1.sol";

contract StorageCollisionScript is Script {
    LogicV1 public logicV1;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        logicV1 = new LogicV1();

        vm.stopBroadcast();
    }
}
