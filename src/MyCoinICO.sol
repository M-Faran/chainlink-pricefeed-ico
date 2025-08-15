// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {MyCoin} from "./MyCoin.sol";

contract MyCoinICO is Ownable {
    AggregatorV3Interface internal immutable i_priceFeed;
    MyCoin public immutable i_myCoin;

    mapping(address => uint256) public walletToTokensMinted;

    uint256 public icoSupplyMinted;

    uint256 public immutable ICO_DURATION;
    uint256 public constant TOKEN_DECIMALS = 18;
    uint256 public constant TOKEN_PRICE_IN_USD = 2 * 10 ** TOKEN_DECIMALS;
    uint256 public constant WALLET_LIMIT = 500 * 10 ** TOKEN_DECIMALS;

    bool private _locked;

    event BalanceWithdrawn();

    error MyCoinICO__ZeroEthSent();
    error MyCoinICO__CouldNotWithdraw();
    error MyCoinICO__WalletLimitExceeded();
    error MyCoinICO__IcoSupplyLimitExceeded();
    error MyCoinICO__IcoNotActive();

    modifier nonReentrant() {
        require(!_locked, "ReentrancyGuard: reentrant call");
        _locked = true;
        _;
        _locked = false;
    }

    constructor(address tokenAddress, address priceFeedAddress) Ownable(msg.sender) {
        i_myCoin = MyCoin(tokenAddress);
        i_priceFeed = AggregatorV3Interface(priceFeedAddress);
        ICO_DURATION = block.timestamp + 2 days;
    }
    // ETH/USD: priceFeedAddress -> 0x694AA1769357215DE4FAC081bf1f309aDC325306

    function getChainlinkLatestRoundData() public view returns (int256) {
        (, int256 price,,,) = i_priceFeed.latestRoundData();
        return price;
    }

    function amountToMint(uint256 amountInETH) public nonReentrant returns (uint256) {
        require(block.timestamp < ICO_DURATION, MyCoinICO__IcoNotActive());
        uint256 ethUsd = uint256(getChainlinkLatestRoundData()) * 10 ** 10;
        uint256 ethAmountInUSD = amountInETH * ethUsd / 10 ** 18;
        uint256 tokensToMint = (ethAmountInUSD * 10 ** TOKEN_DECIMALS) / TOKEN_PRICE_IN_USD;
        icoSupplyMinted = icoSupplyMinted + tokensToMint;
        if (icoSupplyMinted > i_myCoin.i_maxIcoSupply()) {
            revert MyCoinICO__IcoSupplyLimitExceeded();
        }

        walletToTokensMinted[msg.sender] += tokensToMint;
        if (walletToTokensMinted[msg.sender] > WALLET_LIMIT) {
            revert MyCoinICO__WalletLimitExceeded();
        }
        return tokensToMint;
    }

    receive() external payable {
        require(msg.value != 0, MyCoinICO__ZeroEthSent());
        i_myCoin.mint(msg.sender, amountToMint(msg.value));
    }

    function withdraw() external onlyOwner {
        (bool success,) = payable(owner()).call{value: address(this).balance}("");
        require(success, MyCoinICO__CouldNotWithdraw());
        emit BalanceWithdrawn();
    }
}
