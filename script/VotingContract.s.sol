// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {VotingProposals} from "../src/VotingProposals.sol";

contract VotingProposalsScript is Script {
    VotingProposals public votingProposals;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        votingProposals = new VotingProposals();

        vm.stopBroadcast();
    }
}
