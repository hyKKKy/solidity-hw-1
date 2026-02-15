// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Store {

    struct Product {
        string name;
        uint256 price;
    }

    Product[] public products;

    function addProduct(string memory _name, uint256 _price) public {
        products.push(Product(_name, _price));
    }

    function buyProduct(uint256 index) public payable {
        require(index < products.length, "Invalid product");
        require(msg.value >= products[index].price, "Not enough ETH sent");
    }

    function getProducts() public view returns (Product[] memory) {
        return products;
    }
}
