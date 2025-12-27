// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import { IMember } from "./IMember.sol";

/**
 * @title Memeber
 * @author RealTakahashi
 * @notice This contract manage the member
 */
contract Member is IMember {
    /**
     * @notice Memeber address list
     */
    mapping(address => uint256) public members;

    /**
     * @notice Number of members
     */
    uint256 public memberCount;
    
    /**
     * @notice Create the member list
     * @param _firstAddress The address of the first member
     */
    constructor(address _firstAddress) {
        if (_firstAddress == address(0)) {
            revert InvalidAddress();
        }
        memberCount = 1;
        members[_firstAddress] = memberCount;
        ++memberCount;
    }

    /**
     * @notice Is member
     * @param _address target address for checking
     * @return bool True if the address is a member, false otherwise
     */
    function isMember(address _address) external view returns (bool) {
        return _isMember(_address);
    }

    /**
     * @notice Is member(internal)
     * @param _address target address for checking
     * @return bool True if the address is a member, false otherwise
     */
    function _isMember(address _address) private view returns (bool) {
        return members[_address] > 0;
    }

    /**
     * @notice Add member
     * @param _address target address for checking
     */
    function addMember(address _address) external {
        if (!_isMember(msg.sender)) {
            revert OnlyMemeberCanDo();
        }
        if (_address == address(0)) {
            revert InvalidAddress();
        }
        if (_isMember(_address)) {
            revert AlreadyMember();
        }
        members[_address] = memberCount;
        ++memberCount;
    }

    /**
     * @notice Remove member
     * @param _address target address for checking
     */
    function removeMember(address _address) external {
        if (!_isMember(msg.sender)) {
            revert OnlyMemeberCanDo();
        }
        if (_address == address(0)) {
            revert InvalidAddress();
        }
        if (!_isMember(_address)) {
            revert NotMember();
        }
        members[_address] = 0;
    }


}
