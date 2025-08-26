// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ComplicatedBank {
    mapping(address => uint256) balances;
    address[] public accounts;
    uint256 public rate = 3;
    address public  owner;

    constructor() {
        owner = msg.sender;
    }

    function getSystemBalance () public view onlyOwner returns(uint256) {
        return address(this).balance;
    }

    function calculateInterest(address account) public view returns (uint256 interest) {
        interest = (balances[account] * rate) / 100;
    }

    modifier onlyOwner() {
            require(msg.sender == owner);
            _;
        }

    function getBalance() public view returns (uint256) {
        return balances[msg.sender];

    }

    function deposit() public payable {
        if (balances[msg.sender] == 0) {
            accounts.push(msg.sender);
        }
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) public   {
        require(balances[msg.sender] >= amount, "Insuffient money to withdraw!!!");
        balances[msg.sender] -= amount;
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Withdraw failed!!");
    }

    function totallnterestPerYear() public view onlyOwner returns  (uint256){
        uint256 totalInterest = 0;
        for (uint256 i = 0; i < accounts.length; i++) {
            totalInterest += calculateInterest(accounts[i]);
        }
        return totalInterest;
    }

}