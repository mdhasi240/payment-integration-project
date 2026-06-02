# Crypto Payment Integration Project

A simple and secure smart contract designed to accept cryptocurrency (Native Token) payments against specific order IDs on Ethereum or any EVM-compatible blockchain network. Developed, deployed, and verified using [Remix IDE](https://remix.ethereum.org/).

## Features

* **Order Tracking:** Track payments using a unique `orderId` for each transaction.
* **Secure Withdrawal:** Only the contract owner can withdraw the accumulated funds (secured by the `onlyOwner` modifier).
* **Event Logging:** Emits blockchain events (`PaymentReceived`, `Withdrawn`) upon successful payments and withdrawals for easy frontend tracking.
* **Balance Check:** Public function to easily check the current balance stored in the smart contract.

## Contract Details

* **Smart Contract Name:** `CryptoPayment`
* **Solidity Version:** `0.8.27`
* **Network:** Arc Network Testnet

## Functions Overview

1. **`payForOrder(string memory _orderId)`**: Allows users to send crypto payments along with an order ID. (Requires `Value` > 0).
2. **`withdraw()`**: Allows only the contract owner to withdraw the entire contract balance to their personal wallet.
3. **`getContractBalance()`**: A view function to check the current balance of the contract.

## How to Interact (Testing in Remix)

1. Open [Remix IDE](https://remix.ethereum.org/) and compile the `Payment.sol` file.
2. In the **Deploy & Run Transactions** tab, select `Injected Provider - MetaMask` as the Environment.
3. Deploy the contract or interact with the already deployed contract address.
4. To test a payment, go to the **Value** field at the top, enter an amount (e.g., `0.1`), and select `Ether` from the dropdown.
5. Scroll down to the `payForOrder` function, input your order ID (e.g., `Laptop_Pay_05`), click **Transact**, and confirm the transaction in your MetaMask wallet.
6. Click `getContractBalance` to verify that the balance has updated successfully.

## License

This project is open-source and available under the [MIT License](https://
