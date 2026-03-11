// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Test, console} from "forge-std/Test.sol";
import {FundFundMe, WithdrawFundMe} from "script/Interation.s.sol";
import {DeployFundme} from "script/DeployFundme.s.sol";
import {FundMe} from "src/FundMe.sol";

contract IntegrationTest is Test {
    FundMe fundMe;
    // address testUser;

    function setUp() public {
        DeployFundme deployFundme = new DeployFundme();
        fundMe = deployFundme.run();
        // testUser = makeAddr("TestUser");
        // vm.deal(testUser, 1 ether);
    }

    function testUserCanFundInteraction() public {
        FundFundMe fundFundMe = new FundFundMe();
        fundFundMe.fundFundMe(address(fundMe));

        assertEq(address(fundMe).balance, 0.025 ether);

        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.withdrawFundMe(address(fundMe));
        assertEq(address(fundMe).balance, 0);
    }
}
