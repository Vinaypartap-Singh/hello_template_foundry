import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

contract MyToken is ERC20 {
    constructor(uint256 _initialValue) ERC20("VINAY", "VIN") {}
}
