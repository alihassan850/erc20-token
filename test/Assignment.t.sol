// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testTransferAndAllowance() public {
        PortfolioToken t=new PortfolioToken(); address alice=makeAddr("alice"); address bob=makeAddr("bob");
        t.transfer(alice,100 ether); assertEq(t.balanceOf(alice),100 ether);
        vm.prank(alice); t.approve(bob,20 ether);
        vm.prank(bob); t.transferFrom(alice,bob,15 ether);
        assertEq(t.balanceOf(bob),15 ether); assertEq(t.allowance(alice,bob),5 ether);
        vm.prank(bob); vm.expectRevert(); t.transferFrom(alice,bob,6 ether);
    }
}
