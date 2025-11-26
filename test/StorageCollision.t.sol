// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {LogicV1} from "../src/LogicV1.sol";
import {SimpleProxy} from "../src/SimpleProxy.sol";

contract StorageCollisionTest is Test {
    LogicV1 public logicV1;
    SimpleProxy public simpleProxy;
    address bob = makeAddr("Bob");

    function setUp() public {
        vm.startPrank(bob);
        logicV1 = new LogicV1();
        simpleProxy = new SimpleProxy(address(logicV1));

        vm.stopPrank();
    }

    function test_setX() public {
        vm.startPrank(bob);

        (bool success,) = address(simpleProxy).call(abi.encodeWithSignature("getX()"));

        if (!success) {
            revert();
        }

        (bool success2,) = address(simpleProxy).call(abi.encodeWithSignature("setX(uint256)", 123));

        if (!success2) {
            revert();
        }

        //console.log(value);

        assertEq(simpleProxy.implementation(), address(uint160(uint256(123))));
    }
}
