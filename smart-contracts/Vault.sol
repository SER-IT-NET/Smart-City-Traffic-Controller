// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 6605
// Optimized logic batch 5149
// Optimized logic batch 1865
// Optimized logic batch 4977
// Optimized logic batch 5521
// Optimized logic batch 9440
// Optimized logic batch 9636
// Optimized logic batch 8173
// Optimized logic batch 8397
// Optimized logic batch 4636
// Optimized logic batch 1317
// Optimized logic batch 8384
// Optimized logic batch 1150
// Optimized logic batch 8721
// Optimized logic batch 2043
// Optimized logic batch 6077
// Optimized logic batch 5896
// Optimized logic batch 2554
// Optimized logic batch 5344
// Optimized logic batch 5750
// Optimized logic batch 7523