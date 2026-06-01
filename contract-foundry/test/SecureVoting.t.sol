// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Test.sol";
import "../src/SecureVoting.sol";

contract SecureVotingTest is Test {
    SecureVotingSystem public voting;
    address public chairman;
    address public voter1;
    address public voter2;
    address public voter3;

    event Voted(address indexed voter, uint candidateId);
    event CandidateAdded(uint candidateId, string name);
    event VotingStarted();
    event VotingEnded();

    function setUp() public {
        chairman = address(this);
        voter1 = address(0x1);
        voter2 = address(0x2);
        voter3 = address(0x3);
        voting = new SecureVotingSystem();
    }

    function test_InitialState() public view {
        assertEq(voting.chairman(), chairman);
        assertTrue(voting.votingActive());
        assertEq(voting.totalVotes(), 0);
        assertEq(voting.getCandidatesCount(), 0);
    }

    function test_AddCandidate() public {
        vm.expectEmit(true, false, false, true);
        emit CandidateAdded(0, "Alice");
        voting.addCandidate("Alice");

        (uint id, string memory name, uint voteCount) = voting.getCandidate(0);
        assertEq(id, 0);
        assertEq(name, "Alice");
        assertEq(voteCount, 0);
        assertEq(voting.getCandidatesCount(), 1);
    }

    function test_AddMultipleCandidates() public {
        voting.addCandidate("Alice");
        voting.addCandidate("Bob");

        assertEq(voting.getCandidatesCount(), 2);

        (uint id1, string memory name1, uint vc1) = voting.getCandidate(0);
        assertEq(id1, 0);
        assertEq(name1, "Alice");
        assertEq(vc1, 0);

        (uint id2, string memory name2, uint vc2) = voting.getCandidate(1);
        assertEq(id2, 1);
        assertEq(name2, "Bob");
        assertEq(vc2, 0);
    }

    function test_UnauthorizedAddCandidate() public {
        vm.prank(voter1);
        vm.expectRevert("Only chairman can do this");
        voting.addCandidate("Eve");
    }

    function test_AddCandidateAfterVotingEnded() public {
        voting.addCandidate("Alice");
        voting.endVoting();

        vm.expectRevert("Voting is not active");
        voting.addCandidate("Bob");
    }

    function test_Vote() public {
        voting.addCandidate("Alice");
        voting.addCandidate("Bob");

        vm.prank(voter1);
        vm.expectEmit(true, false, false, true);
        emit Voted(voter1, 0);
        voting.vote(0);

        assertTrue(voting.hasVoted(voter1));
        assertEq(voting.voterChoice(voter1), 0);
        assertEq(voting.totalVotes(), 1);

        (,, uint vc) = voting.getCandidate(0);
        assertEq(vc, 1);
    }

    function test_MultipleVotes() public {
        voting.addCandidate("Alice");
        voting.addCandidate("Bob");

        vm.prank(voter1);
        voting.vote(0);

        vm.prank(voter2);
        voting.vote(1);

        vm.prank(voter3);
        voting.vote(0);

        assertEq(voting.totalVotes(), 3);

        (,, uint vc0) = voting.getCandidate(0);
        (,, uint vc1) = voting.getCandidate(1);
        assertEq(vc0, 2);
        assertEq(vc1, 1);
    }

    function test_DoubleVote() public {
        voting.addCandidate("Alice");

        vm.prank(voter1);
        voting.vote(0);

        vm.prank(voter1);
        vm.expectRevert("You have already voted");
        voting.vote(0);
    }

    function test_VoteAfterEnd() public {
        voting.addCandidate("Alice");
        voting.endVoting();

        vm.prank(voter1);
        vm.expectRevert("Voting is not active");
        voting.vote(0);
    }

    function test_VoteInvalidCandidate() public {
        voting.addCandidate("Alice");

        vm.prank(voter1);
        vm.expectRevert("Invalid candidate");
        voting.vote(99);
    }

    function test_EndVoting() public {
        vm.expectEmit(false, false, false, true);
        emit VotingEnded();
        voting.endVoting();
        assertFalse(voting.votingActive());
    }

    function test_StartVoting() public {
        voting.endVoting();
        assertFalse(voting.votingActive());

        vm.expectEmit(false, false, false, true);
        emit VotingStarted();
        voting.startVoting();
        assertTrue(voting.votingActive());
    }

    function test_StartVotingWhenAlreadyActive() public {
        vm.expectRevert("Voting already active");
        voting.startVoting();
    }

    function test_GetWinner() public {
        voting.addCandidate("Alice");
        voting.addCandidate("Bob");

        vm.prank(voter1);
        voting.vote(0);

        vm.prank(voter2);
        voting.vote(1);

        vm.prank(voter3);
        voting.vote(0);

        voting.endVoting();

        (string memory winnerName, uint winnerVotes) = voting.getWinner();
        assertEq(winnerName, "Alice");
        assertEq(winnerVotes, 2);
    }

    function test_GetWinnerWhileActive() public {
        voting.addCandidate("Alice");
        vm.expectRevert("Voting still active");
        voting.getWinner();
    }

    function test_GetWinnerNoCandidates() public {
        voting.endVoting();
        vm.expectRevert("No candidates");
        voting.getWinner();
    }

    function test_EndVotingOnlyChairman() public {
        vm.prank(voter1);
        vm.expectRevert("Only chairman can do this");
        voting.endVoting();
    }

    function test_StartVotingOnlyChairman() public {
        voting.endVoting();
        vm.prank(voter1);
        vm.expectRevert("Only chairman can do this");
        voting.startVoting();
    }

    function test_GetCandidateInvalid() public {
        vm.expectRevert("Invalid candidate");
        voting.getCandidate(0);
    }

    function testFuzz_VoteOnce(address voter, uint candidateId) public {
        vm.assume(voter != chairman);
        vm.assume(voter != address(0));

        voting.addCandidate("Alice");
        voting.addCandidate("Bob");
        voting.addCandidate("Charlie");

        candidateId = bound(candidateId, 0, 2);

        vm.prank(voter);
        voting.vote(candidateId);
        assertTrue(voting.hasVoted(voter));

        vm.prank(voter);
        vm.expectRevert("You have already voted");
        voting.vote(candidateId);
    }
}
