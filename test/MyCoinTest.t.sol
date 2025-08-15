// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {Test, console2} from "forge-std/Test.sol";
import {MyCoin} from "../src/MyCoin.sol";

contract MyCoinTest is Test {
    MyCoin public myCoin;

    address public owner = makeAddr("owner");
    address public alice = makeAddr("alice");
    address public bob = makeAddr("bob");

    uint256 public constant TOTAL_SUPPLY = 1_000_000;
    
    function setup() public {
        vm.prank(owner);
        myCoin = new MyCoin(TOTAL_SUPPLY);
    }
}