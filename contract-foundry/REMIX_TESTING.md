# Testing SecureVotingSystem with Remix IDE

---

### 🗺️ Workspace Navigation
* 🏠 **[Main Workspace Root README](../README.md)** (Architecture comparison & overview)
* ⚙️ **[Foundry Workspace Guide](README.md)** (Details on the Foundry workspace)
* 🌐 **[Remix Workspace Guide](../contract-remix/README.md)** (Details on the Remix workspace)

---

## 1. Open or Install Remix

### Option A: Using Web Remix IDE
Go to [https://remix.ethereum.org](https://remix.ethereum.org)

### Option B: Local Installation
If you prefer running Remix locally:
1. **Via NPM:**
   ```shell
   npm install -g @remix-project/remix-ide
   remix-ide
   ```
   Then open `http://localhost:8080` in your web browser.
2. **Via Desktop Application:** Download the installer for your OS from the [Remix Desktop Releases page](https://github.com/ethereum/remix-desktop/releases).

---

## 2. Create the Contract File

1. In the **File Explorer** (left panel), click the **"+"** icon under `contracts/`
2. Name the file `SecureVoting.sol`
3. Copy the content of `src/SecureVoting.sol` and paste it into the editor

## 3. Compile

1. Click the **Solidity Compiler** icon in the left sidebar (the "S" logo)
2. Set the compiler version to **0.8.19**
3. Click **Compile SecureVoting.sol**
4. Wait for the green checkmark to appear

## 4. Deploy

1. Click the **Deploy & Run Transactions** icon (Ethereum logo with arrow)
2. Set **Environment** to **Remix VM (Cancun)** — this is a simulated blockchain in your browser
3. Keep the default account as deployer (this will be the **chairman**)
4. Select **SecureVotingSystem** from the **Contract** dropdown
5. Click **Deploy**
6. The contract appears under **Deployed Contracts** at the bottom-left

---

## 5. Interactive Test Scenarios

### Scenario 1: Add Candidates (as Chairman)

| Step | Action |
|------|--------|
| 1 | Expand the deployed contract in "Deployed Contracts" |
| 2 | Find `addCandidate` — type `"Alice"` in the input field |
| 3 | Click the button |
| 4 | Repeat with `"Bob"` to add a second candidate |
| 5 | Click `getCandidatesCount` → should return `2` |
| 6 | Click `getCandidate` with input `0` → should return `(0, "Alice", 0)` |

### Scenario 2: Unauthorized Access (Non-Chairman)

| Step | Action |
|------|--------|
| 1 | Change the **Account** dropdown at the top to a different address |
| 2 | Call `addCandidate` with `"Eve"` |
| 3 | Expected: transaction **reverts** with message `"Only chairman can do this"` |

### Scenario 3: Vote

| Step | Action |
|------|--------|
| 1 | With a non-chairman account selected, call `vote` with input `0` (for Alice) |
| 2 | Click `hasVoted` with the voter's address → should return `true` |
| 3 | Click `voterChoice` with the voter's address → should return `0` |
| 4 | Click `getCandidate` with `0` → `voteCount` should be `1` |
| 5 | Click `totalVotes` → should return `1` |

### Scenario 4: Double Vote Prevention

| Step | Action |
|------|--------|
| 1 | With the same account that already voted, call `vote` with `0` again |
| 2 | Expected: transaction **reverts** with message `"You have already voted"` |

### Scenario 5: Multiple Voters

| Step | Action |
|------|--------|
| 1 | Switch to another account in the **Account** dropdown |
| 2 | Call `vote` with `1` (for Bob) |
| 3 | Switch to a third account |
| 4 | Call `vote` with `0` (for Alice) |
| 5 | Click `totalVotes` → should return `3` |
| 6 | Click `getCandidate` with `0` → Alice should have `2` votes |
| 7 | Click `getCandidate` with `1` → Bob should have `1` vote |

### Scenario 6: End Voting and Get Winner

| Step | Action |
|------|--------|
| 1 | Switch back to the **chairman** account (the deployer address) |
| 2 | Call `endVoting` |
| 3 | Click `votingActive` → should return `false` |
| 4 | Call `getWinner` → should return `("Alice", 2)` |

### Scenario 7: Vote After End

| Step | Action |
|------|--------|
| 1 | Switch to any voter account |
| 2 | Try calling `vote` with any candidate ID |
| 3 | Expected: transaction **reverts** with message `"Voting is not active"` |

### Scenario 8: Restart Voting

| Step | Action |
|------|--------|
| 1 | As chairman, call `startVoting` |
| 2 | Click `votingActive` → should return `true` |
| 3 | Call `startVoting` again |
| 4 | Expected: transaction **reverts** with message `"Voting already active"` |

### Scenario 9: Invalid Candidate

| Step | Action |
|------|--------|
| 1 | Make sure voting is active (call `startVoting` if needed) |
| 2 | Switch to a voter account that hasn't voted yet |
| 3 | Call `vote` with `99` |
| 4 | Expected: transaction **reverts** with message `"Invalid candidate"` |

### Scenario 10: View State Variables

| Step | Action |
|------|--------|
| 1 | Click `chairman` → returns the deployer address |
| 2 | Click `votingActive` → returns current voting status |
| 3 | Click `totalVotes` → returns total number of votes cast |
| 4 | Click `getCandidatesCount` → returns number of candidates |

---

## Tips

- **Switch accounts** using the **Account** dropdown at the top of the Deploy panel to test access control
- The **deployer account** is always the **chairman**
- Check the **terminal** at the bottom for transaction details, events, and revert messages
- Click the **debug** button on a failed transaction to see the revert reason
- Events emitted (`Voted`, `CandidateAdded`, `VotingStarted`, `VotingEnded`) are visible in the terminal logs
