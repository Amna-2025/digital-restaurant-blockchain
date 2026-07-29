// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract DigitalRestaurant {

    address public owner;

    enum OrderStatus { Placed, Completed, Cancelled }

    struct Order {
        string customerName;
        string itemName;
        uint256 price;       // price in wei
        uint256 timestamp;
        OrderStatus status;
    }

    mapping(bytes32 => Order) private orders;
    mapping(address => uint256) public loyaltyPoints;

    event OrderPlaced(bytes32 indexed orderId, string customerName, string itemName, uint256 price);
    event OrderCompleted(bytes32 indexed orderId);
    event OrderCancelled(bytes32 indexed orderId);
    event LoyaltyPointsAwarded(address indexed customer, uint256 points);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the restaurant owner can perform this action");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // Restaurant staff places an order on behalf of a customer
    function placeOrder(
        string memory _customerName,
        string memory _itemName,
        uint256 _price
    ) public onlyOwner returns (bytes32) {
        bytes32 orderId = keccak256(
            abi.encodePacked(_customerName, _itemName, _price, block.timestamp)
        );

        orders[orderId] = Order({
            customerName: _customerName,
            itemName: _itemName,
            price: _price,
            timestamp: block.timestamp,
            status: OrderStatus.Placed
        });

        emit OrderPlaced(orderId, _customerName, _itemName, _price);

        // Award 1 loyalty point for every 0.001 ETH spent
        uint256 points = _price / 1e15;
        if (points > 0) {
            loyaltyPoints[msg.sender] += points;
            emit LoyaltyPointsAwarded(msg.sender, points);
        }

        return orderId;
    }

    // Anyone can verify an order's details (transparent billing)
    function viewOrder(bytes32 _orderId)
        public
        view
        returns (
            string memory customerName,
            string memory itemName,
            uint256 price,
            uint256 timestamp,
            OrderStatus status
        )
    {
        Order memory o = orders[_orderId];
        return (o.customerName, o.itemName, o.price, o.timestamp, o.status);
    }

    function completeOrder(bytes32 _orderId) public onlyOwner {
        require(orders[_orderId].timestamp != 0, "Order does not exist");
        orders[_orderId].status = OrderStatus.Completed;
        emit OrderCompleted(_orderId);
    }

    function cancelOrder(bytes32 _orderId) public onlyOwner {
        require(orders[_orderId].timestamp != 0, "Order does not exist");
        orders[_orderId].status = OrderStatus.Cancelled;
        emit OrderCancelled(_orderId);
    }
}
