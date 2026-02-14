# 🔐 SealBox — Confidential Access Control using FHE

SealBox is a proof-of-concept decentralized application that demonstrates how confidential access rules can be defined and evaluated on-chain using Fully Homomorphic Encryption (FHE) with the Zama Protocol.

The core idea is simple:

Access permissions should be computable without ever revealing them in plaintext to the blockchain.

---

## 🚀 What does SealBox do?

SealBox allows a user to:

- Define an encrypted access rule (granted / denied)
- Associate it with an encrypted expiry timestamp
- Evaluate access without exposing:
  - the access decision
  - the expiry time
  - or any intermediate values on-chain

All sensitive logic is expressed using FHE primitives.

---

## 🧠 Why is this important?

On traditional blockchains:
- Access rules are public
- Permissions and conditions are fully visible
- Privacy is impossible by design

With FHE:
- The blockchain executes logic on encrypted values
- Validators never see plaintext
- Confidential logic becomes possible on-chain

This unlocks new categories of applications such as:
- Private file access
- Confidential subscriptions
- Sealed permissions
- Privacy-preserving coordination

SealBox explores this design space.

---

## 🏗️ Architecture Overview

### Smart Contract
- Written in Solidity
- Uses `@fhevm/solidity` encrypted types
- Stores encrypted boolean (ebool) for access
- Stores encrypted uint (euint64) for expiry
- Access evaluation is performed using FHE operators

### Frontend
- Built with Next.js
- Uses ethers.js for wallet interaction
- Demonstrates how users interact with encrypted logic
- Clearly communicates execution context and limitations

---

## 🌐 Network & Execution Notes (Important)

- The contract is deployed on Ethereum Sepolia
- Public Sepolia does not provide fheVM precompiles
- As a result:
  - Contract deployment succeeds
  - Encrypted execution reverts on public Sepolia

This is an infrastructure limitation, not an application bug.

Encrypted execution requires:
- fheVM-enabled networks
- or Zama-hosted execution environments

This limitation is intentionally surfaced and explained in the UI.

---

## 🧪 What this demo demonstrates

- Correct usage of FHE primitives
- Confidential access logic design
- End-to-end encrypted computation flow
- Honest handling of infrastructure constraints

This project is not intended to be production-ready on public Ethereum at this stage.

---

## 📄 Contract Deployment

- Network: Ethereum Sepolia
- Contract: SealBox.sol
- Deployed address:

0xd135b3431C09C782135F8CbC550cd9F6DE21999f

---

## 🎯 Why this fits the Zama Builder Track

SealBox focuses on:
- Realistic use-cases for on-chain confidentiality
- Correct application of FHE concepts
- Clear separation between cryptographic logic and infrastructure readiness

The project is designed to explore what becomes possible when encryption is treated as a first-class primitive on blockchain.

---

## 📌 Future Work

- Deployment on fheVM-enabled networks
- Multi-user encrypted access rules
- Encrypted file metadata support
- DAO-controlled confidential permissions

---

## 👤 Author

Built as a solo project for the Zama Developer Program — Builder Track (Mainnet Season 1).

---

## 🧠 Final Note

SealBox is not about hiding bugs.  
It is about hiding data — correctly.
