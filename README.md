Escrow Smart Contract
 A decentralized escrow smart contract built with Solidity and Foundry.

Overview
 This project implements an escrow mechanism that facilitate secure transactions between a buyer and a seller using a smart contract.

 The contract holds deposited ETH until the agreed conditions are fulfilled. it also introduces a dispute resolution mechanism involving a trusted thrid party arbitrator.

 The goal is to demonstrate the implementation of escrow logi, access control, fund management, and secure ETH transfer using Solidity.

Features
- Buyer and seller role managment.
- ETH depsoited and escrow funding.
- Buyer-controlled delivery confirmation.
- Seller payment  release.
- Disputed initiation.
- Arbitrator-based disputed resolution.
- Conditional fund distribution.
- Protection against unauthorized access.
- Reentrancy protection for sensitive operations.

Contract Participants
Buyer
- Deposited ETH into the escrow contract.
- Confirms when the aggred delivery has been completed.
- Can raise a dispute when necessary.

Seller
- Receives payment after delivery is confirmed.
- Participated in the escrow aggrement

Arbitrator
- Acts as a trusted thrid party.
- Reviews disputes.
- Determines how escorwed funds sgould be distributed

Escrow Workflow
 1. The buyer funds the escrow contract.
 2. The contract holds the deposited ETH.
 3. The seller fulfills the agreed obligation.
 4. The buyer confirms delivery.
 5. The escrow releases the funds to the seller.

Disputed Resolution
If a dispute occurs:
 - An eligible participant raises a dispute.
 - The escrow enters the disputed state.
 - The arbitrator review the situation.
 - The arbitrator decides whether the funds should go to the buyer or seller.
 - The contract executes the appropriate payout.

Technologies Used
 - solidity.
 - Foundry.
 - OpenZeppelin.
 - Git.
 - Github.

Disclaimer
This project is developed for educational purposes and has not been professionally  audited. it should not be used to manage real funds without comprehensive testing and an independent security audit.

Author
Babajide Muiz.