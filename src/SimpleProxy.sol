// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleProxy {
    /// @notice this variable is in slot 0
    address public implementation;

    /// @notice this variable is at slot 1
    address public owner;

    constructor(address _implementation) {
        implementation = _implementation;
        owner = msg.sender;
    }

    fallback() external payable {
        address impl = implementation;

        assembly {
            //copy calldata to memory
            calldatacopy(0, 0, calldatasize())

            //delegatecall(gas(), impl, calldata_ptr, calldatasize(), 0 ,0)
            let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)

            //copy returned data
            let retSz := returndatasize()
            returndatacopy(0, 0, retSz)

            //if result == 0 -> revert(return_data)
            switch result
            case 0 { revert(0, retSz) }
            default { return(0, retSz) }
        }
    }

    receive() external payable {}
}
