import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

contract MyToken is ERC20 {
    constructor() ERC20("VINAY", "VIN") {}

    function mint(address to, uint256 amount) public {
        _mint(to, amount);
    }
}
