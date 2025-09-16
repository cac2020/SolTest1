// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title MergeSortedArray
 * @dev 合并两个有序数组
 */
contract MergeSortedArray{

    /**
     * @dev 合并两个有序数组
     * @param arr1 第一个有序数组
     * @param arr2 第二个有序数组
     * @return 返回合并后的有序数组
     */
    function merge(int[] memory arr1,int[] memory arr2) public pure returns(int[] memory){
        uint len1 = arr1.length;
        uint len2 = arr2.length;        
        int[] memory mergedArray = new int[](len1 + len2);
        uint cnt = len1 + len2;
        uint index = 0;
        uint index1 = 0;
        uint index2 = 0;
        while(index < cnt){
            if (index1 < len1 && index2 < len2){
                if (arr1[index1] < arr2[index2]){
                    mergedArray[index] = arr1[index1];
                    index1 ++;
                }else{
                    mergedArray[index] = arr2[index2];
                    index2 ++;
                }
            } else if(index1 < len1){
                mergedArray[index] = arr1[index1];
                index1 ++;
            } else if (index2 < len2){
                mergedArray[index] = arr2[index2];
                index2 ++;
            }
            index++;
        }

        return mergedArray;
    }

}