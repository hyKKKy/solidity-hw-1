// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Community {

    struct Project {
        string description;
        uint256 requiredAmount;
        uint256 votes;
        bool funded;
    }

    Project[] public projects;
    mapping(uint256 => mapping(address => bool)) public hasVoted;

    function proposeProject(string memory _desc, uint256 _amount) public {
        projects.push(Project(_desc, _amount, 0, false));
    }

    function vote(uint256 index) public {
        require(index < projects.length, "Invalid project");
        require(!hasVoted[index][msg.sender], "Already voted");

        projects[index].votes += 1;
        hasVoted[index][msg.sender] = true;
    }

    function fundProject(uint256 index) public payable {
        require(index < projects.length, "Invalid project");
        require(!projects[index].funded, "Already funded");
        require(msg.value >= projects[index].requiredAmount, "Not enough funds");

        projects[index].funded = true;
    }

    function getProjects() public view returns (Project[] memory) {
        return projects;
    }
}
