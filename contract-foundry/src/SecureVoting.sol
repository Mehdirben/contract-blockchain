// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SecureVotingSystem {
    struct Candidate {
        uint id;
        string name;
        uint voteCount;
    }

    address public immutable chairman;
    mapping(address => bool) public hasVoted;
    mapping(address => uint) public voterChoice;
    Candidate[] public candidates;
    bool public votingActive;
    uint public totalVotes;

    event Voted(address indexed voter, uint candidateId);
    event CandidateAdded(uint candidateId, string name);
    event VotingStarted();
    event VotingEnded();

    modifier onlyChairman() {
        require(msg.sender == chairman, "Only chairman can do this");
        _;
    }

    modifier votingIsActive() {
        require(votingActive, "Voting is not active");
        _;
    }

    constructor() {
        chairman = msg.sender;
        votingActive = true;
    }

    function addCandidate(string memory _name) public onlyChairman votingIsActive {
        uint id = candidates.length;
        candidates.push(Candidate(id, _name, 0));
        emit CandidateAdded(id, _name);
    }

    function endVoting() public onlyChairman {
        votingActive = false;
        emit VotingEnded();
    }

    function startVoting() public onlyChairman {
        require(!votingActive, "Voting already active");
        votingActive = true;
        emit VotingStarted();
    }

    function vote(uint _candidateId) public votingIsActive {
        require(!hasVoted[msg.sender], "You have already voted");
        require(_candidateId < candidates.length, "Invalid candidate");

        hasVoted[msg.sender] = true;
        voterChoice[msg.sender] = _candidateId;
        candidates[_candidateId].voteCount++;
        totalVotes++;

        emit Voted(msg.sender, _candidateId);
    }

    function getCandidatesCount() public view returns (uint) {
        return candidates.length;
    }

    function getCandidate(uint _candidateId) public view returns (uint, string memory, uint) {
        require(_candidateId < candidates.length, "Invalid candidate");
        Candidate memory c = candidates[_candidateId];
        return (c.id, c.name, c.voteCount);
    }

    function getWinner() public view returns (string memory winnerName, uint winnerVotes) {
        require(!votingActive, "Voting still active");
        require(candidates.length > 0, "No candidates");
        uint maxVotes = 0;
        uint winnerId = 0;
        for (uint i = 0; i < candidates.length; i++) {
            if (candidates[i].voteCount > maxVotes) {
                maxVotes = candidates[i].voteCount;
                winnerId = i;
            }
        }
        return (candidates[winnerId].name, maxVotes);
    }
}
