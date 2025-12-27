// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title IDiscussion
/// @author RealTakahashi
/// @notice Interface for Discussion contract
interface IDiscussion {
    /*//////////////////////////////////////////////////////////////
                                ERRORS
    //////////////////////////////////////////////////////////////*/
    error InvalidAddress();
    error AlreadyMember();
    error OnlyMemeberCanDo();
    error NotMember();

    /*//////////////////////////////////////////////////////////////
                            VIEW FUNCTIONS
    //////////////////////////////////////////////////////////////*/

    /// @notice Get discussion content by id
    /// @param id Discussion id
    /// @return content Discussion content
    function discussions(uint256 id) external view returns (string memory content);

    /// @notice Get total discussion count
    /// @return uint256 Total number of discussions
    function discussionCount() external view returns (uint256);

    /// @notice Get member contract address
    /// @return address Address of the member contract
    function member() external view returns (address);

    /*//////////////////////////////////////////////////////////////
                        STATE-CHANGING FUNCTIONS
    //////////////////////////////////////////////////////////////*/

    /// @notice Store a new discussion
    /// @param _content Content of the discussion
    function storeDiscussion(string calldata _content) external;
}
