// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Subscription {

    address public owner;
    uint256 public subscriptionPrice = 0.06 ether;
    uint256 public subscriptionDuration = 28 days;

    mapping(address => uint256) public subscriptionEnd;

    constructor() {
        owner = msg.sender;
    }

    function subscribe() public payable {
        require(msg.value >= subscriptionPrice, "Not enough ETH");

        subscriptionEnd[msg.sender] = block.timestamp + subscriptionDuration;
    }

    function isSubscribed(address user) public view returns (bool) {
        return subscriptionEnd[user] > block.timestamp;
    }

    function setSubscriptionPrice(uint256 newPrice) public {
        require(msg.sender == owner, "Only owner");
        subscriptionPrice = newPrice;
    }
}
