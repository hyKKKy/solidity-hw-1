// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;


contract TodoList {

    string[] private tasks;

    function addTask(string memory _task) public {
        tasks.push(_task);
    }

    function deleteTask(uint256 index) public {
        require(index < tasks.length, "Invalid index");

        tasks[index] = tasks[tasks.length - 1];
        tasks.pop();
    }

    function getTasks() public view returns (string[] memory) {
        return tasks;
    }
}