// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract MyCoin is ERC20, Ownable {
    uint256 public immutable i_maxSupply;
    uint256 public immutable i_maxIcoSupply;

    error MyCoin__MaxSupplyReached();

    constructor(uint256 _totalSupply) ERC20("My Coin", "MYC") Ownable(msg.sender) {
        i_maxSupply = _totalSupply * 10 ** decimals();
        i_maxIcoSupply = (i_maxSupply * 40) / 100;

        uint256 deployerShare = i_maxSupply / 10;
        _mint(msg.sender, deployerShare);
    }

    function mint(address to, uint256 amount) public onlyOwner {
        require(totalSupply() + amount <= i_maxSupply, MyCoin__MaxSupplyReached());
        _mint(to, amount);
    }
}
