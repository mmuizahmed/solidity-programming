// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SimpleStorage {
    uint256 public number;

    struct Person {
        string name;
        uint256 number;
    }

    Person[] public people;
    mapping(string => uint256) public nameToNumber;

    event NumberUpdated(uint256 number);

    function setNumber(uint256 newNumber) public {
        number = newNumber;
        emit NumberUpdated(newNumber);
    }

    function addPerson(string memory name, uint256 personNumber) public {
        people.push(Person(name, personNumber));
        nameToNumber[name] = personNumber;
    }
}
