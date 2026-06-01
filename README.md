# 🏛️ Secure Voting Smart Contract Blockchain Workspace

Welcome to the **Secure Voting Blockchain Workspace**. This repository contains a fully-featured, secure, and decentralized voting system implemented in Solidity (`SecureVotingSystem`).

---

### 🗺️ Workspace Navigation
Explore the individual project guides and files:
* ⚙️ **[Foundry Workspace README](contract-foundry/README.md)** — Guide to local CLI compilation, unit testing, and property-based fuzzing.
* 🌐 **[Remix Workspace README](contract-remix/README.md)** — Explains the Remix environment structure and local Remix IDE installation.
* 📝 **[Remix Step-by-Step Testing Guide](contract-foundry/REMIX_TESTING.md)** — A detailed breakdown of 10 interactive manual verification test cases.

---

## 🗂️ Workspace Structures & Comparison

| Feature | 🛠️ Foundry Environment (`contract-foundry/`) | 🌐 Remix Workspace (`contract-remix/`) |
| :--- | :--- | :--- |
| **Toolchain** | Local CLI (Foundry / Forge / Cast) | Web Browser or Local Desktop app (Remix IDE) |
| **Primary Use Case** | Automated testing, CI/CD, scripting, fuzzing | Interactive testing, visual debugging, quick iteration |
| **Test Engine** | Forge (Solidity-based testing framework) | Remix Unit Testing (Solidity / JS Mocha-Chai) |
| **Location** | [`contract-foundry/`](contract-foundry) | [`contract-remix/`](contract-remix) |
| **README** | [Foundry Guide](contract-foundry/README.md) | [Remix Guide](contract-remix/README.md) |

---

## 🗳️ Smart Contract: `SecureVotingSystem.sol`

Both workspaces share the same smart contract logic under the hood:
* **Role-Based Authorization:** A designated **Chairman** (deployer) holds administrative capabilities (start/end voting, adding candidates).
* **Double-Voting Guard:** Ensures each Ethereum address can vote at most once.
* **State Protection:** Restricts voting and candidate addition strictly to periods when voting is active, and locks results until voting has ended.

---

## 🚀 Quick Start Guide

### Option A: Local Development with Foundry
If you prefer standard CLI-first development, local compilation, and comprehensive unit/fuzz testing:
1. Navigate to the foundry directory:
   ```shell
   cd contract-foundry
   ```
2. Compile and run the automated test suite:
   ```shell
   forge build
   forge test
   ```
> Read the complete setup and testing instructions in the [Foundry README](contract-foundry/README.md).

### Option B: Interactive Verification with Remix IDE
If you prefer a visual interface (web or local app) to run manual testing scenarios:
1. **(Optional) Install Remix IDE Locally:**
   * **Via NPM:** Run `npm install -g @remix-project/remix-ide` and launch with `remix-ide` (accessible at `http://localhost:8080`).
   * **Via App:** Download the official wrapper from the [Remix Desktop Releases page](https://github.com/ethereum/remix-desktop/releases).
2. **Bridge Local Workspace using `remixd`:**
   ```shell
   npm install -g @remix-project/remixd
   remixd -s ./contract-remix --remix-url https://remix.ethereum.org
   ```
3. **Connect and Test:** Open Remix (online or local), choose **- connect to localhost -** under workspaces, and begin executing the 10 manual scenarios detailed in the [Remix Testing Guide](contract-foundry/REMIX_TESTING.md).
