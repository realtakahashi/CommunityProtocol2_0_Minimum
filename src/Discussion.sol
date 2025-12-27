// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import { IDiscussion } from "./IDiscussion.sol";
import { IMember } from "./IMember.sol";

/**
 * @title Discussion
 * @author RealTakahashi
 * @notice This contract manage the discussion in the community
 */
contract Discussion is IDiscussion {
    /**
     * @notice Discussion list
     */
    mapping(uint256 => string) public discussions;

    /**
     * @notice Number of discussions
     */
    uint256 public discussionCount;

    /**
     * @notice Member contract address
     */
    address public member;

    /**
     * @notice Create the proposal list
     * @param _member address of the member contract
     */
    constructor(address _member) {
        if (_member == address(0)) {
            revert InvalidAddress();
        }
        member = _member;
        discussionCount = 1;
    }

    /**
     * @notice Store the new discussion
     * @param _content Content of the discussion
     */
    function storeDiscussion(string memory _content) public {
        IMember memberContract = IMember(member);
        if (!memberContract.isMember(msg.sender)) {
            revert OnlyMemeberCanDo();
        }
        discussions[discussionCount] = _content;
        ++discussionCount;
    }
}