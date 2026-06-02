// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CryptoPayment {
    address public owner;
    uint256 public totalPayments;

    event PaymentReceived(address indexed payer, uint256 amount, string orderId, uint256 timestamp);
    event Withdrawn(address indexed owner, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can call this function");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function payForOrder(string memory _orderId) public payable {
        require(msg.value > 0, "Payment amount must be greater than 0");
        
        totalPayments += msg.value;

        emit PaymentReceived(msg.sender, msg.value, _orderId, block.timestamp);
    }

    function withdraw() public onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No funds available to withdraw");

        payable(owner).transfer(balance);
        emit Withdrawn(owner, balance);
    }

    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
