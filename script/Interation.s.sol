// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Script, console} from "forge-std/Script.sol";
import {FundMe} from "src/FundMe.sol";
import {DeployFundme} from "script/DeployFundme.s.sol";

contract FundFundMe is Script {
    function fundFundMe(address fundMeAddress) public {
        vm.startBroadcast();
        FundMe(payable(fundMeAddress)).fund{value: 0.025 ether}();
        vm.stopBroadcast();
        console.log("Funded FundMe with %s ether", "0.025");
    }
}

contract WithdrawFundMe is Script {
    function withdrawFundMe(address fundMeAddress) public {
        vm.startBroadcast();
        FundMe(payable(fundMeAddress)).withdraw();
        vm.stopBroadcast();
        console.log("Withdrawn from FundMe");
    }
}
