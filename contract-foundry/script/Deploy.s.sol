// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Script.sol";
import "../src/SecureVoting.sol";

contract DeploySecureVoting is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        SecureVotingSystem voting = new SecureVotingSystem();

        console.log("SecureVotingSystem deployed at:", address(voting));
        console.log("Chairman:", voting.chairman());

        vm.stopBroadcast();
    }
}
