# verified-onchain-builder
Smart contract and proof of onchain activity for Talent Protocol verification
# 🧱 BuilderNFT

An onchain NFT smart contract proving real blockchain developer activity.  
Created as part of the **Talent Protocol – Verified Onchain Builder** challenge.

---

## 🚀 Overview

**BuilderNFT** is a minimalistic ERC721-style NFT smart contract that allows **any wallet** to mint exactly **one NFT** as a badge of onchain activity.

This contract is fully onchain, transparent, and designed for verifiable blockchain proof-of-work by builders.

---

## 📜 Contract Information

| Field | Details |
|-------|----------|
| **Name** | BuilderNFT |
| **Symbol** | BLDR |
| **Network** | Base Mainnet |
| **Language** | Solidity ^0.8.20 |
| **License** | MIT |
| **Source Code** | [`BuilderNFT.sol`](./BuilderNFT.sol) |

> 💡 After deployment, update this table with your contract address and BaseScan link.

Example:
https://basescan.org/address/0xc66b751c0b94958d142466a837fb8c0f1d25ea0b

---

## 🪙 How to Mint

1. Go to the verified contract page on [BaseScan](https://basescan.org).  
2. Connect your wallet via **“Write Contract → Connect to Web3”**.  
3. Find the function **`mint()`** and click **Write**.  
4. Confirm the transaction — your **BuilderNFT** will be minted 🎉.  

Each wallet can mint **only one NFT**.

---

## 🧾 Smart Contract Code (Simplified Overview)

```solidity
function mint() external {
    require(!hasMinted[msg.sender], "Already minted");
    totalSupply++;
    uint256 tokenId = totalSupply;
    ownerOf[tokenId] = msg.sender;
    hasMinted[msg.sender] = true;
    emit Mint(msg.sender, tokenId);
}
