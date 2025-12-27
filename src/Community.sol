// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/**
 * @title Community
 * @author RealTakahashi
 * @notice This contract manage the figure of community
 */
contract Community {
    /**
     * @notice Name of the community
    */
    string public name;

    /**
     * @notice Address of the member contract
    */
    address public member;

    /**
     * @notice Address of the discussion contract
    */
    address public discussion;
    
    error EmptyName();
    error InvalidMember();
    error InvalidDiscussion();

    /**
     * @notice Create the new community
     * @param _name Community name
     * @param _member Address of the member contract
     * @param _discussion Address of the discussion contract
     */
    constructor(string memory _name, address _member, address _discussion) {
        if (bytes(_name).length == 0) {
            revert EmptyName();
        }
        if (_member == address(0)) {
            revert InvalidMember();
        }
        if (_discussion == address(0)) {
            revert InvalidDiscussion();
        }

        name = _name;
        member = _member;
        discussion = _discussion;
    }
}
