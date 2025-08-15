// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import {MyCoin} from "../src/MyCoin.sol";
import {MyCoinICO} from "../src/MyCoinICO.sol";

contract DeployScript is Script {
    function run() external {
        // Set your desired total supply and Chainlink price feed address here
        uint256 totalSupply = 1_000_000; // 1 million tokens
        address priceFeed = 0x694AA1769357215DE4FAC081bf1f309aDC325306; // Testnet ETH/USD feed

        vm.startBroadcast();

        // Deploy MyCoin
        MyCoin myCoin = new MyCoin(totalSupply);

        // Deploy MyCoinICO
        MyCoinICO ico = new MyCoinICO(address(myCoin), priceFeed);

        // Transfer ownership of MyCoin to the ICO contract
        myCoin.transferOwnership(address(ico));

        vm.stopBroadcast();
    }
}
