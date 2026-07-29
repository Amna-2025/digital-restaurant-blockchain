# Digital Restaurant Ordering & Loyalty System

A blockchain-based Digital Restaurant Ordering System built on Ethereum using Solidity, deployed on the Sepolia testnet. Every order is recorded permanently on-chain for transparent, tamper-proof billing, and customers automatically earn loyalty points with every order.

## Tech Stack
- Solidity ^0.8.19
- Hardhat
- Ethers.js v5
- MetaMask
- Ethereum Sepolia Testnet

## Project Structure
```
restaurant-project/
├── contracts/
│   └── DigitalRestaurant.sol   # Main smart contract
├── scripts/
│   ├── deploy.js               # Deploys the contract to Sepolia
│   └── interact.js             # Places, completes, and views a sample order
├── index.html                  # Simple frontend (Ethers.js + MetaMask)
├── hardhat.config.js
├── package.json
├── .env.example
└── .gitignore
```

## Setup Instructions
1. `npm install`
2. Copy `.env.example` to `.env` and add your MetaMask private key
3. `npx hardhat compile`
4. `npx hardhat run scripts/deploy.js --network sepolia`
5. Update `contractAddress` in `scripts/interact.js` and `index.html` with the deployed address
6. `npx hardhat run scripts/interact.js --network sepolia`
7. `npx http-server -p 8000` then open `http://localhost:8000/index.html`

## Core Functions
- **placeOrder(customerName, itemName, price)** — owner-only, records a new order and awards loyalty points
- **viewOrder(orderId)** — public, free, returns order details
- **completeOrder(orderId)** — owner-only, marks an order as completed
- **cancelOrder(orderId)** — owner-only, marks an order as cancelled
- **loyaltyPoints(address)** — public mapping, tracks each customer's earned points
