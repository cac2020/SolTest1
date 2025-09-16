// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title BinarySearch
 * @dev 在一个有序数组中查找目标值
 */
contract BinarySearch{

    /**
     * @dev 在一个有序数组中查找目标值
     * @param srcArr 传入的数组
     * @param target 目标值
     * @return 返回目标值的索引，如果不存在则返回-1
     */
    function binarySearch(int256[] calldata srcArr,int256 target) public pure returns(int256){
        int256 left  = 0;
        int256 right = int256(srcArr.length) - 1; 
        while(left <= right){
            //计算中间位置
            int256 mid = left + (right - left) / 2;
            int256 midVal = srcArr[uint256(mid)];
            if (midVal == target){
                return mid;
            } else if (midVal < target){
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }


        return -1;
    }

}