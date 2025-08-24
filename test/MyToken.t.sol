// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "src/MyToken.sol";

contract TestMyToken is Test {
    MyToken c;

    function setUpTest() public {
        c = new MyToken(100);
    }

    function testSimple() public {
        assertEq(uint(2), uint(2), "Ok");
    }
}
