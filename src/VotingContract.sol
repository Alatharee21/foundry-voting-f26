// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract VotingProposals {
    //Status of the vote
    enum Opinion {
        NoVote,
        Abstain,
        For,
        Against
    }

    //State variables(Storage)
    string public proposal;
    address[] public voters;
    uint256 public voteCount;

    //mapping to track each voter's opinion
    mapping(address => Opinion) public opinions;

    //custom errors for better error handling and gas efficiency
    error NotEnoughEtherToPropose();
    error NotEnoughEtherToVote();
    error AlreadyVoted();

    //modifiers to check if the sender has sent enough ether to propose or vote, and to ensure that a voter has not already voted
    modifier hasEnoughEtherToPropose() {
        if (msg.value < 1 ether) {
            revert NotEnoughEtherToPropose();
        }
        _;
    }
    modifier hasEnoughEtherToVote() {
        if (msg.value < 1 ether) {
            revert NotEnoughEtherToVote();
        }
        _;
    }

    modifier hasNotVoted() {
        if (opinions[msg.sender] != Opinion.NoVote) {
            revert AlreadyVoted();
        }
        _;
    }

    //The Propose function allows users to submit a proposal by sending at least 1 ether. The proposal is stored in the contract's state variable.
    function Propose(
        string memory _proposal
    ) public payable hasEnoughEtherToPropose {
        proposal = _proposal;
    }

    //The Vote function allows users to cast their vote on the proposal by sending at least 1 ether. The function checks if the voter has already voted and updates the vote count and the voter's opinion accordingly.
    function vote(
        Opinion _opinion
    ) public payable hasEnoughEtherToVote hasNotVoted {
        voters.push(msg.sender);
        opinions[msg.sender] = _opinion;
        voteCount++;
    }

    //The TallyVotes function counts the votes for each opinion (For, Against, Abstain) and returns the totals.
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

    //The GetResult function returns the total number of votes cast. This can be used to determine the outcome of the proposal based on the vote counts.
    function getResult() public view returns (uint256) {
        return voteCount;
    } // This function does same thing as "uint256 public voteCount;" declared above and may be omitted
}
