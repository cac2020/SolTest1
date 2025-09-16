// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//import "hardhat/console.sol";

/**
 * @title RomanToInt
 * @dev 罗马数字转整数
 */
contract RomanToInt {

    /**
     * @dev 将罗马数字字符串转换为整数
     * @param roman 罗马数字字符串
     * @return 罗马数字对应的整数  MCMXCIV=>1994
     */
    function romanToInt(string calldata roman) public pure returns(uint256){
        uint256 result = 0;
        bytes calldata br = bytes(roman);
        uint256 len = br.length;
        for (uint i = 0; i < len; i ++){
            uint256 cur = getIntVal(br[i]);
            //console.log("result=",result);
            //console.log("cur=",cur);
            if (i  < len - 1 && cur < getIntVal(br[i+1])) {
                result -= cur;
            }else{
                result += cur;
            }
            //console.log("result=", result);
        }

        return result;
    }

    /**
     * @dev 根据罗马字符获取对应的数值
     * @param c 罗马字符
     * @return 罗马字符对应的数值
     */
    function getIntVal(bytes1 c) public pure returns(uint256){
        if (c == 'I') return 1;
        if (c == 'V') return 5;
        if (c == 'X') return 10;
        if (c == 'L') return 50;
        if (c == 'C') return 100;
        if (c == 'D') return 500;
        if (c == 'M') return 1000;
        return 0;
    }

}