// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Voting
 * @dev 一个简单的投票合约，支持为候选人投票、查询得票数和重置投票
 */
contract Voting{
    //合约所有者
    address public owner; 

    //一个mapping来存储候选人的得票数
    mapping(address => uint256) public votes;
    //记录已投票的用户，防止重复投票
    mapping(address => bool) public voted;
    //适用数组来记录所有参与投票的人地址
    address[] public candidates;

    /**
     * @dev 构造函数，设置合约部署者为所有者
     */
    constructor() {
        owner = msg.sender;
    }

    /**
     * @dev 允许用户投票给某个候选人
     * @param addr 候选人地址
     */
    function vote(address addr) public {
        require(!voted[addr], "already voted");
        votes[addr] += 1;
        voted[addr] = true;
        candidates.push(addr);
    }

    /**
     * @dev 返回某个候选人的得票数
     * @param addr 候选人地址
     */
    function getVotes(address addr) public view returns (uint256){
        return votes[addr];
    }

    /**
     * @dev 重置所有候选人的得票数
     */
    function resetVotes() public {
        //检查调用者是否为所有者
        require(msg.sender == owner, "only owner can reset votes");

        uint256 len = candidates.length;
        if (len > 0){
            for (uint256 i = 0; i < len; i++) {
                votes[candidates[i]] = 0;
            }
        }
    }
}