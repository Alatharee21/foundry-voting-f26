# How it works

This function here allows for anyone to submit a proposal as long as their wallet balance is above 1

```
function Propose(string memory _proposal) public payable {
        require(msg.value > 1, "Can't propose for free");

        proposal = _proposal;
    }
```

Now this below function is to allow voters to vote: Checks that the person has not voted before, has more than 3 in is wallet balance, then aftewards pushes the voter's wallet in an array, opinion is submitted adn gas deducted and the voteCount is increased by 1.

```
function vote(Opinion _opinion) public payable {
        require(opinions[msg.sender] == Opinion.NoVote, "Dude already voted");

        if (msg.value < 3) {
            revert("You must have up to 3 to vote");
        }

        voters.push(msg.sender);
        opinions[msg.sender] = _opinion;
        voteCount++;
    }
```

The following function count and tally the votes appropriately

```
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
```
This function does same thing as "uint256 public voteCount;" declared above and may be omitted
```
function getResult() public view returns (uint256) {
        return voteCount;
    }
```