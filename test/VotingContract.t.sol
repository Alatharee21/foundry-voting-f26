// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {Test} from "forge-std/Test.sol";
import {VotingProposals} from "../src/VotingProposals.sol";

contract VotingProposalsTest is Test {
    VotingProposals public votingProposals;

    function setUp() public {
        votingProposals = new VotingProposals();
    }

    function test_Propose() public {
        votingProposals.Propose("Test proposal");
        assertEq(votingProposals.proposal(), "Test proposal");
    }

    function test_Vote() public {
        votingProposals.vote(VotingProposals.Opinion.For);
        assertEq(votingProposals.voteCount(), 1);
        assertEq(
            uint256(votingProposals.opinions(address(this))),
            uint256(VotingProposals.Opinion.For)
        );
    }

    function test_TallyVotes() public {
        votingProposals.vote(VotingProposals.Opinion.For);
        votingProposals.vote(VotingProposals.Opinion.Against);
        votingProposals.vote(VotingProposals.Opinion.Abstain);

        (
            uint256 forVotes,
            uint256 againstVotes,
            uint256 abstainVotes
        ) = votingProposals.tallyVotes();

        assertEq(forVotes, 1);
        assertEq(againstVotes, 1);
        assertEq(abstainVotes, 1);
    }

    function test_GetResult() public {
        votingProposals.vote(VotingProposals.Opinion.For);
        assertEq(uint256(votingProposals.getResult()), 1);
    }
}
