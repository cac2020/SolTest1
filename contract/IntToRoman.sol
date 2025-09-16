// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//import "hardhat/console.sol";
/**
 * @title IntToRoman
 * @dev 整数转罗马数字
 */
contract IntToRoman {
    // 定义罗马数字对应的数值和符号（从大到小排序）
    uint256[] private values = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
    string[] private symbols = ["M", "CM", "D", "CD", "C", "XC", "L", "XL", "X", "IX", "V", "IV", "I"];

    /**
     * @dev 将整数转换为罗马数字
     * @param num 要转换的整数（范围：1 <= num <= 3999）
     * @return 对应的罗马数字字符串
     */
     function intToRoman(uint256 num) public view returns(string memory){
        require(num > 0 && num <= 3999,"out of 1~3999");

        string memory result = "";

        for (uint256 i = 0; i < values.length; i++){
            while (num >= values[i]){
                result = string.concat(result,symbols[i]);
                num -= values[i];
            }

            if (num == 0){
                break;
            }
        }

        return result;
     }
    
}