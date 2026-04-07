// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract VotingProposals {
    enum Opinion {
        NoVote,
        Abstain,
        For,
        Against
    }

    string public proposal;
    address[] public voters;
    uint256 public voteCount;

    mapping(address => Opinion) public opinions;

    error NotEnoughEtherToPropose();
    error NotEnoughEtherToVote();
    error AlreadyVoted();

    function Propose(string memory _proposal) public payable {
        if (msg.value < 1 ether) {
            revert NotEnoughEtherToPropose();
        }

        proposal = _proposal;
    }

    function vote(Opinion _opinion) public payable {
        if (opinions[msg.sender] != Opinion.NoVote) {
            revert AlreadyVoted();
        }

        if (msg.value < 1 ether) {
            revert NotEnoughEtherToVote();
        }

        voters.push(msg.sender);
        opinions[msg.sender] = _opinion;
        voteCount++;
    }

    function tallyVotes()
        public
        view
        returns (uint256 forVotes, uint256 againstVotes, uint256 abstainVotes)
    {
        for (uint256 i = 0; i < voters.length; i++) {
            if (opinions[voters[i]] == Opinion.For) {
                forVotes++;
            } else if (opinions[voters[i]] == Opinion.Against) {
                againstVotes++;
            } else if (opinions[voters[i]] == Opinion.Abstain) {
                abstainVotes++;
            }
        }
    }

    function getResult() public view returns (uint256) {
        return voteCount;
    } // This function does same thing as "uint256 public voteCount;" declared above and may be omitted
}
