// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LogicV1 {
    /// @notice this variable is in slot 0
    uint256 public x;

    function setX(uint256 _x) external {
        x = _x;
    }

    function getX() external view returns (uint256) {
        return x;
    }
}
