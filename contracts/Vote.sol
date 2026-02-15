// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {

    struct Candidate {
        string name;
        uint256 votes;
    }

    Candidate[] public candidates;
    mapping(address => bool) public hasVoted;

    constructor(string[] memory _names) {
        for (uint i = 0; i < _names.length; i++) {
            candidates.push(Candidate(_names[i], 0));
        }
    }

    function vote(uint256 index) public {
        require(!hasVoted[msg.sender], "Already voted");
        require(index < candidates.length, "Invalid candidate");

        candidates[index].votes += 1;
        hasVoted[msg.sender] = true;
    }

    function getResults() public view returns (Candidate[] memory) {
        return candidates;
    }
}
