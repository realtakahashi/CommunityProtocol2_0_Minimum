// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/**
 * @title IMemeber
 * @author RealTakahashi
 * @notice Interface of Member contract
 */
interface IMember {    
    error InvalidAddress();
    error AlreadyMember();
    error OnlyMemeberCanDo();
    error NotMember();

    /**
     * @notice Is member
     * @param _address target address for checking
     * @return bool True if the address is a member, false otherwise
     */
    function isMember(address _address) external view returns (bool);

    /**
     * @notice Add member
     * @param _address target address for checking
     */
    function addMember(address _address) external;

    /**
     * @notice Remove member
     * @param _address target address for checking
     */
    function removeMember(address _address) external;
}
