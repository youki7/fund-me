# some cheat word

## vm.makeAddr(string) void

Make a wallet account. The string parameter is the identifier of the account.

## vm.prank(address) void

Specify a adress that would be sender of the next transaction.
You can also use vm.startPrank(address) and vm.stopPrank() to do the same thing for all the transactions in a scope.

## vm.deal(address, uint256) void

Set balance of the address

## hoax(address, uint256) void

This is a std cheat. It's defined by forge-std library. A combination of vm cheat codes, prank and deal. 
But unlike vm.makeAddr takes a address identifier as parameter, hoax takes address

# uint160 and adress

A number can be transfer to address. Like 
``` solidity

    addresss ad = address(1);

```

But actually address can only be convert from uint160. There's a implicit convertion to uint160.
And also adress can only be transfered to uint160. If you want other type of uint, you must transfer again.

``` solidity 
    
    uint8 num = uint8(uint160(ad))

```