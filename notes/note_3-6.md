# foundry

## foundry and forge-std

Foundry is written mostly in Rust. We install it into our OS. Cheat codes are implemented by foundry. Like vm.prank().
Forge-std is a solidity library. Std Cheats is implemented by std library, they are built on top of foundry cheat codes.

## evm

Our test code is also solidity code. It will be executed on local evm the same way as our solidity source code.
But the foundry evm extends vanilla Ethereum evm. 
For example, in cheat codes like vm.prank(). vm is actually an address of 0x7109709ECfa91a80626fF3989D68f67F5b1DD12D.
Extended evm has an ininterception for calls on this specified address. Instead of executing contract code, it runs a cheatcode handler in Rust.


## chisel

Chisel is a Solidity REPL. REPL stands for read, eval, print, loop. Python also has its own REPL which you can enter by hit python in you command line. Also there's a javascript REPL in browser console.


## commmand: forge snapshot --mt testCaseName

To create a .gas-snapshot file to benchmark the gas cost of the target test.