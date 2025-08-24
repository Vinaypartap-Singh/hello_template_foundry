// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "src/MyToken.sol";

contract TestMyToken is Test {
    MyToken c;

    function setUp() public {
        c = new MyToken();
    }

    function testMint() public {
        c.mint(msg.sender, 100);
        assertEq(c.balanceOf(msg.sender), uint256(100), "ok");
    }

    function testTransfer() public {
        c.mint(address(this), 100);
        assertEq(c.balanceOf(address(this)), 100);
        // send to other address

        c.transfer(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 50);
        assertEq(c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 50);
        assertEq(c.balanceOf(address(this)), 50);

        vm.prank(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f);

        c.transfer(address(this), 50);
        assertEq(c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 0);
        assertEq(c.balanceOf(address(this)), 100);
    }

    function testApproval() public {
        c.mint(address(this), 100);

        c.approve(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 50);
        vm.prank(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f);

        c.transferFrom(
            address(this),
            0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,
            40
        );

        assertEq(c.balanceOf(address(this)), 60);
        assertEq(
            c.allowance(
                address(this),
                0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f
            ),
            10
        );
    }
}
