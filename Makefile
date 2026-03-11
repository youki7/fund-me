-include .env

build:; forge build

deploy-sepolia:
	forge script script/DeployFundme.s.sol:DeployFundme --broadcast --rpc-url $(SEPOLIA_RPC_URL) --private-key $(PRIVATE_KEY) --verify --etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv

deploy: 
	forge script script/DeployFundme.s.sol:DeployFundme --broadcast -vvvv