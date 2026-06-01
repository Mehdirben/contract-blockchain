# Secure Voting System (Foundry Project)

---

### 🗺️ Workspace Navigation
* 🏠 **[Main Workspace Root README](../README.md)** (Architecture comparison & overview)
* 🌐 **[Remix Workspace Guide](../contract-remix/README.md)** (Details on the Remix workspace)
* 📝 **[Remix Step-by-Step Testing Guide](REMIX_TESTING.md)** (10 interactive scenarios)

---

A secure, decentralised, and transparent voting system smart contract implemented in Solidity and managed using the **Foundry** development framework.

This project enables a designated **Chairman** to manage voting candidates, control the voting state (active/inactive), and determine the winner once voting concludes. Voters are authenticated to prevent double-voting and enforce strict access control.

---

## 🏛️ Smart Contract Architecture

The core contract is [`SecureVotingSystem.sol`](src/SecureVoting.sol).

### Core Features
- **Chairman Authorization:** Modifiers to restrict key administrative capabilities to the deployer.
- **Double Vote Prevention:** Keeps track of voter addresses and ensures unique submissions.
- **Safe State Management:** Safeguards voting activity windows (no voting after end, no winner declarations while active).
- **Candidate Lookup & Dynamic Management:** Add and inspect candidates securely.

---

## 🛠️ Getting Started & Toolchain Setup

This folder is configured as a standalone **Foundry** project. Ensure you have Foundry installed on your machine.

### Installation
If you don't have Foundry installed:
```shell
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

### Setup & Compilation
Clone and navigate to the project directory, then run:
```shell
# Install dependencies
forge install

# Compile the contracts
forge build
```

---

## 🧪 Comprehensive Testing & Quality Assurance

This repository includes a robust unit and fuzz testing suite implemented in [`SecureVoting.t.sol`](test/SecureVoting.t.sol).

### Running Tests
Execute the local test suite using Forge:
```shell
forge test
```

### Detailed Test Verbosity
To see stack traces for failed/all tests:
```shell
forge test -vvv
```

### Fuzz Testing
The test suite utilizes property-based fuzzed inputs via Forge's fuzzer (e.g., `testFuzz_VoteOnce`) to guarantee security across arbitrary address combinations and candidate ranges.

---

## 📊 Development Commands

| Command | Action | Description |
|---|---|---|
| `forge build` | Compile | Compiles the smart contracts and updates artifacts |
| `forge test` | Test | Executes the Forge-standard unit & fuzz tests |
| `forge fmt` | Format | Standardizes styling and formatting across Solidity files |
| `forge snapshot` | Gas Profiling | Generates a detailed gas consumption snapshot |
| `anvil` | Local Node | Boots a high-performance local Ethereum development node |

---

## 🌐 Testing on Remix IDE
Prefer visual or manual interaction? The repository is fully prepped for testing in Remix. Read the detailed step-by-step interactive testing guide in [REMIX_TESTING.md](REMIX_TESTING.md).
