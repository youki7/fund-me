# integration test

## solidity script

To do integration test, you may want encapsulate some logic like fund money or withdraw or both. 
And in your integration test you just call these logic. 
Patric made a solidity script file, xxx.s.sol, to do that. And in xxx.t.sol test file, import these logic in xxx.s.sol

1. But these's question. Why not do this encapsulation in your test file?
2. Notice that transations in script file will be simulation by default unless you add vm.startBroadcast and vm.stopBroadCast.


# Environment Variable

## .env

We can write our varibles like MY_NAME=terry or like EXPORT MY_NAME=terry.
The difference is without EXPORT, the variable will be only in the main process. If you type 
``` bash

python script.py

```
Inside python, there is no such variable. On contrary, EXPORT will export them to child processes.


## Makefile

In your Makefile, you can use 

``` text

include .env
export   

```
Without export, your environment virables in .env only be treated as inner variables in make system.
use ```echo $(MY_NAME)``` in Makefile to get the variable.
With export, these varibles will export to shell environment.