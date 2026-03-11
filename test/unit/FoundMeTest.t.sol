// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "src/FundMe.sol";
import {DeployFundme} from "script/DeployFundme.s.sol";

contract FundMeTest is Test {
    FundMe fundMe;
    address deployer;

    address testUser = makeAddr("test_user");

    uint256 constant GAS_PRICE = 1;

    function setUp() public {
        DeployFundme deployFundme = new DeployFundme();
        deployer = address(deployFundme);
        fundMe = deployFundme.run();
        deal(testUser, 100 ether);
    }

    function testMinimumUSD() public view {
        uint256 minimumUSD = fundMe.MINIMUM_USD();
        assertEq(minimumUSD, 5e18);
    }

    function testOwner() public view {
        address owner = fundMe.getOwner();
        assertEq(owner, address(msg.sender));
    }

    function testPriceFeedVersion() public view {
        uint256 version = fundMe.getVersion();
        assertEq(version, 4);
    }

    function testFundFailsWithoutEnoughETH() public {
        vm.expectRevert();
        fundMe.fund{value: 0.0024 ether}();
    }

    function testFundUpdateState() public {
        vm.prank(testUser);
        fundMe.fund{value: 1 ether}();
        uint256 amountFunded = fundMe.getAddressToAmountFunded(testUser);
        assertEq(amountFunded, 1 ether);
    }

    modifier funded() {
        vm.prank(testUser);
        fundMe.fund{value: .025 ether}();
        _;
    }

    function testAddFunderToArray() public funded {
        address funder = fundMe.getFunder(0);
        assertEq(testUser, funder);
    }

    function testWithdrawFail() public funded {
        vm.expectRevert();
        vm.prank(testUser);
        fundMe.withdraw();
    }

    function testWithdrawFromSingleFunder() public funded {
        address owner = fundMe.getOwner();
        uint256 startOwnerBalance = owner.balance;
        uint256 startFundMeBalance = address(fundMe).balance;

        uint256 gasStart = gasleft();
        vm.txGasPrice(GAS_PRICE);

        vm.prank(owner);
        fundMe.withdraw();

        uint256 gasEnd = gasleft();
        uint256 gasUsed = gasStart - gasEnd;
        uint256 gasCost = gasUsed * GAS_PRICE;
        console.log("gas used :", gasCost);

        assertEq(owner.balance, startOwnerBalance + startFundMeBalance);
        assertEq(address(fundMe).balance, 0);
    }

    function testWithdrawFromMultipleFunders() public {
        uint160 numberOfFunders = 10;
        uint160 startingFunderIndex = 1;

        for (uint160 i = startingFunderIndex; i < numberOfFunders; i++) {
            hoax(address(i), 1 ether);
            fundMe.fund{value: .025 ether}();
        }

        address owner = fundMe.getOwner();
        uint256 startOwnerBalance = owner.balance;
        uint256 startFundMeBalance = address(fundMe).balance;

        vm.prank(owner);
        fundMe.withdraw();

        assertEq(owner.balance, startOwnerBalance + startFundMeBalance);
        assertEq(address(fundMe).balance, 0);
    }

    function testCheaperWithdrawFromMultipleFunders() public {
        uint160 numberOfFunders = 10;
        uint160 startingFunderIndex = 1;

        for (uint160 i = startingFunderIndex; i < numberOfFunders; i++) {
            hoax(address(i), 1 ether);
            fundMe.fund{value: .025 ether}();
        }

        address owner = fundMe.getOwner();
        uint256 startOwnerBalance = owner.balance;
        uint256 startFundMeBalance = address(fundMe).balance;

        vm.prank(owner);
        fundMe.cheaperWithdraw();

        assertEq(owner.balance, startOwnerBalance + startFundMeBalance);
        assertEq(address(fundMe).balance, 0);
    }
}
