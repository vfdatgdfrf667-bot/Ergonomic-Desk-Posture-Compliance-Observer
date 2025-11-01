# Ergonomic Desk Posture Compliance Observer

A blockchain-based monitoring system that tracks ergonomic desk setup compliance and posture degradation over time using smart contracts on the Stacks blockchain.

## Overview

The Ergonomic Desk Posture Compliance Observer is a decentralized application that monitors how quickly perfect ergonomic setups devolve into suboptimal postures. This system leverages Clarity smart contracts to create an immutable record of workspace ergonomics and user behavior patterns.

## Problem Statement

Despite investing in ergonomic equipment, many professionals gradually abandon proper ergonomic practices:
- Forgetting optimal chair adjustments
- Abandoning standing desk routines
- Reverting to poor posture habits ("shrimp posture")
- Losing track of ergonomic milestones

## Solution

This project provides two core smart contracts that work together to create a comprehensive ergonomic monitoring system:

### 1. Chair Adjustment Amnesia Detector
Detects when users forget their optimal chair position settings and tracks adjustment history over time.

**Features:**
- Records optimal chair configurations
- Monitors adjustment patterns
- Detects deviation from optimal settings
- Maintains historical adjustment data
- Provides compliance scoring

### 2. Standing Desk Plateau Predictor
Forecasts when standing desk usage transitions from active standing to passive leaning.

**Features:**
- Tracks standing desk usage patterns
- Predicts plateau events
- Monitors time-in-position metrics
- Analyzes posture transition patterns
- Generates predictive alerts

## Technical Stack

- **Blockchain:** Stacks
- **Smart Contract Language:** Clarity
- **Development Framework:** Clarinet
- **Testing:** Clarinet test suite

## Smart Contract Architecture

### Data Models

Both contracts maintain comprehensive data structures for:
- User profiles and preferences
- Measurement timestamps
- Compliance metrics
- Historical trend data
- Alert thresholds

### Core Functions

- **Registration:** Onboard new users with baseline measurements
- **Recording:** Log ergonomic events and measurements
- **Analysis:** Calculate compliance scores and trends
- **Alerting:** Generate warnings for degrading ergonomics
- **Reporting:** Retrieve historical data and statistics

## Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Basic understanding of Clarity smart contracts
- Stacks wallet for deployment

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd Ergonomic-Desk-Posture-Compliance-Observer

# Check contracts
clarinet check

# Run tests
clarinet test
```

### Contract Deployment

```bash
# Deploy to devnet
clarinet integrate

# Deploy to testnet (configure settings/Testnet.toml first)
clarinet deploy --testnet

# Deploy to mainnet (configure settings/Mainnet.toml first)
clarinet deploy --mainnet
```

## Usage

### Chair Adjustment Amnesia Detector

```clarity
;; Register user with optimal chair settings
(contract-call? .chair-adjustment-amnesia-detector register-user optimal-height optimal-angle)

;; Record a chair adjustment
(contract-call? .chair-adjustment-amnesia-detector record-adjustment new-height new-angle)

;; Check compliance score
(contract-call? .chair-adjustment-amnesia-detector get-compliance-score user-principal)
```

### Standing Desk Plateau Predictor

```clarity
;; Register standing desk user
(contract-call? .standing-desk-plateau-predictor register-user target-standing-minutes)

;; Record standing session
(contract-call? .standing-desk-plateau-predictor record-session duration posture-quality)

;; Get plateau prediction
(contract-call? .standing-desk-plateau-predictor predict-plateau user-principal)
```

## Contract Functions

### Public Functions
- User registration and profile management
- Event recording and logging
- Data retrieval and queries
- Compliance calculations

### Read-Only Functions
- Fetch user statistics
- Calculate compliance scores
- Retrieve historical trends
- Generate reports

### Private Functions
- Internal validation logic
- Score calculation algorithms
- Data transformation utilities

## Data Privacy

All personal ergonomic data is stored on-chain with user consent. Users maintain control over their data through their Stacks wallet private keys.

## Testing

```bash
# Run all tests
clarinet test

# Run specific test file
clarinet test tests/chair-adjustment-amnesia-detector_test.ts
```

## Contributing

Contributions are welcome! Please follow these guidelines:
1. Fork the repository
2. Create a feature branch
3. Write tests for new features
4. Ensure all tests pass
5. Submit a pull request

## Security Considerations

- Input validation on all public functions
- Access control for sensitive operations
- Safe integer arithmetic to prevent overflows
- Proper error handling throughout

## Future Enhancements

- Integration with IoT sensors for automated data collection
- Machine learning models for improved predictions
- Gamification features to encourage good ergonomics
- Social features for team challenges
- NFT badges for ergonomic milestones

## License

MIT License - see LICENSE file for details

## Support

For questions or issues:
- Open an issue on GitHub
- Review documentation at [Stacks docs](https://docs.stacks.co)
- Check Clarinet documentation

## Acknowledgments

Built with [Clarinet](https://github.com/hirosystems/clarinet) and [Clarity](https://clarity-lang.org)

---

**Disclaimer:** This system is for monitoring and awareness purposes. Always consult with ergonomic professionals for personalized advice.
