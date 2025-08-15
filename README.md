# Chainlink Price Feed ICO

A decentralized Initial Coin Offering (ICO) smart contract that uses Chainlink oracles to fetch real-time ETH/USD price feeds, enabling users to purchase tokens at a fixed USD price regardless of ETH market fluctuations.

## 🔥 Key Features

- **Real-Time Price Feeds**: Integrates Chainlink's ETH/USD oracle for accurate, tamper-proof pricing
- **USD-Pegged Token Sale**: Fixed $2 USD per token price, automatically calculated based on current ETH price
- **Supply Management**: Enforces maximum supply limits and ICO allocation caps
- **Wallet Limits**: Individual purchase limits to ensure fair distribution
- **Time-Limited Sale**: 2-day ICO duration with automatic expiration
- **Security Features**: Reentrancy protection and comprehensive access controls

## 📋 Contract Overview

### MyCoin.sol
- ERC20 token contract with capped supply
- Owner-only minting functionality
- 10% of total supply allocated to deployer
- Configurable maximum supply

### MyCoinICO.sol
- Main ICO contract handling token purchases
- Chainlink price feed integration
- Automatic ETH to token conversion based on USD pricing
- Multi-layer validation (time, supply, wallet limits)

## 🛠 Technical Specifications

- **Token Price**: $2 USD (fixed)
- **Wallet Limit**: 500 tokens maximum per address
- **ICO Supply**: 40% of total token supply
- **ICO Duration**: 2 days from deployment
- **Price Feed**: Chainlink ETH/USD (8 decimals)
- **Token Decimals**: 18

## 🚀 Getting Started

### Prerequisites

- [Node.js](https://nodejs.org/) (v16+)
- [Foundry](https://getfoundry.sh/)
- [Git](https://git-scm.com/)

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/chainlink-price-feed-ico.git
cd chainlink-price-feed-ico

# Install dependencies
forge install

# Build contracts
forge build
```

### Running Tests

```bash
# Run all tests
forge test

# Run tests with verbosity
forge test -vvv

# Run fuzz tests specifically
forge test --match-contract MyCoinICOFuzzTest

# Run tests with gas reporting
forge test --gas-report
```

## 🔧 Deployment

### Local Deployment

```bash
# Start local blockchain
anvil

# Deploy contracts (in another terminal)
forge script script/DeployMyCoinICO.s.sol --rpc-url http://localhost:8545 --private-key <PRIVATE_KEY> --broadcast
```

### Testnet Deployment

```bash
# Sepolia testnet
forge script script/DeployMyCoinICO.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast --verify --etherscan-api-key $ETHERSCAN_API_KEY
```

### Environment Variables

Create a `.env` file:

```bash
PRIVATE_KEY=your_private_key_here
SEPOLIA_RPC_URL=https://sepolia.infura.io/v3/your_project_id
ETHERSCAN_API_KEY=your_etherscan_api_key
```

## 📊 Contract Addresses

### Sepolia Testnet
- **MyCoin Token**: `0x...` (Add after deployment)
- **ICO Contract**: `0x...` (Add after deployment)
- **ETH/USD Price Feed**: `0x694AA1769357215DE4FAC081bf1f309aDC325306`

## 💡 Usage Examples

### Purchasing Tokens

Send ETH directly to the ICO contract:

```solidity
// The contract automatically converts ETH to tokens based on current price
// Example: If ETH = $2000 and you send 0.01 ETH ($20), you get 10 tokens
```

### Checking Token Price

```solidity
// Get current ETH price from Chainlink
int256 ethPrice = icoContract.getChainlinkLatestRoundData();

// Calculate tokens for specific ETH amount
uint256 tokens = icoContract.amountToMint(ethAmount);
```

## 🧪 Testing Strategy

The project includes comprehensive test suites:

### Unit Tests
- Individual function testing
- State validation
- Error condition verification

### Fuzz Tests
- Random input testing across realistic ranges
- Edge case discovery
- Mathematical precision validation
- Multi-user interaction scenarios

### Integration Tests
- Cross-contract interactions
- Chainlink oracle integration
- End-to-end purchase flow

## 🔒 Security Features

- **Reentrancy Protection**: Custom modifier prevents reentrancy attacks
- **Access Control**: Owner-only functions for sensitive operations
- **Input Validation**: Comprehensive checks for all user inputs
- **Supply Caps**: Multiple layers of supply limit enforcement
- **Time-based Controls**: Automatic ICO expiration

## 🏗 Project Structure

```
├── src/
│   ├── MyCoin.sol              # ERC20 token contract
│   └── MyCoinICO.sol           # Main ICO contract
├── test/
│   ├── MyCoinTest.t.sol        # Token contract tests
│   ├── MyCoinICOTest.t.sol     # ICO contract tests
│   └── MyCoinICOFuzzTest.t.sol # Comprehensive fuzz tests
├── script/
│   └── DeployMyCoinICO.s.sol   # Deployment script
├── lib/                        # Dependencies (Forge)
└── foundry.toml               # Foundry configuration
```

## 📈 Price Calculation Logic

```
1. Fetch ETH/USD price from Chainlink (8 decimals)
2. Convert to 18 decimals: price * 10^10
3. Calculate ETH value in USD: ethAmount * ethPrice / 10^18
4. Calculate tokens: ethValueUSD * 10^18 / tokenPriceUSD
5. Validate against limits and mint tokens
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines

- Write comprehensive tests for new features
- Follow Solidity best practices and style guide
- Update documentation for any API changes
- Ensure all tests pass before submitting

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## ⚠️ Disclaimers

- This is an educational/demonstration project
- Not audited for production use
- Use at your own risk in any real-world scenarios
- Cryptocurrency investments carry inherent risks

## 📞 Support & Contact

- **Issues**: [GitHub Issues](https://github.com/yourusername/chainlink-price-feed-ico/issues)
- **Discussions**: [GitHub Discussions](https://github.com/yourusername/chainlink-price-feed-ico/discussions)

## 🙏 Acknowledgments

- [OpenZeppelin](https://openzeppelin.com/) for secure contract libraries
- [Chainlink](https://chain.link/) for reliable oracle infrastructure
- [Foundry](https://getfoundry.sh/) for the excellent development framework
- Ethereum community for continuous innovation

---

⭐ **Star this repository if you found it helpful!**