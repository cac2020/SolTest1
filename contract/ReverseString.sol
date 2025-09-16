// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title ReverseString
 * @dev 反转一个字符串。输入 "abcde"，输出 "edcba"
 */
contract ReverseString {

    /**
     * @dev 反转一个字符串
     * @param str 要反转的字符串
     * @return 反转后的字符串
     */
    function reverse(string memory str) public pure returns(string memory){
        bytes memory bstr = bytes(str);
        uint len = bstr.length;
        if (len <= 1){
            return str;
        }
        for (uint i = 0; i < len/2; i++){
            bytes1 temp = bstr[i];
            bstr[i] = bstr[len - 1 - i];
            bstr[len - 1 - i] = temp;
        }
        return string(bstr);
    }

}