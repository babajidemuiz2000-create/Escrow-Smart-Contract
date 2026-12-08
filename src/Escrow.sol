//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract Escrow{

    enum Status{
        Created,
        Funded,
        Released,
        Disputed,
        Refunded
    }

    Status public status; 

    address public immutable buyer;
    address public immutable seller;
    address public immutable arbitrator;
    bool public deliveryConfirmation;

    uint256 public depositedAmount;

    error NotBuyer();
    error YouCantDeposit();
    error NotFunded();
    error NotConfirmed();
    error NotDelivered();
    error StatusNotFunded();
    error NotTrue();
    error NotDisputed();

    modifier OnlyBuyer(){
        require(buyer == msg.sender, "You are not Buyer");
        _;
    }
    modifier onlySeller(){
        require(seller == msg.sender, "You are not Seller");
        _;
    }

    modifier OnlyBuyerAndOnlySeller(){
        require(seller == msg.sender || msg.sender == buyer);
        _;
    }

    modifier OnlyArbitrator(){
        require(arbitrator == msg.sender, "You are not aribrator");
        _;
    }

    constructor(address _seller, address _arbitrator) {
       buyer = msg.sender;
       seller = address(_seller);
       arbitrator = address(_arbitrator);
       require(_seller != address(0), "Invalid Address");
       require(_arbitrator != address(0), "Invalid Address");
        require(buyer != _seller, "Buyer cant be Seller");
       require(buyer != _arbitrator, "Buyer Cant be Arbitrator");
       require(_seller != _arbitrator, "Seller cant be Arbitrator");
    }

    function deposit () external payable{
        if(buyer != msg.sender) revert NotBuyer();
        require(msg.value > 0, "You need more ETH");
        if(status != Status.Created) revert YouCantDeposit();
        depositedAmount = msg.value;
        status = Status.Funded; 
    }

    function confrimDelivery() public OnlyBuyer {
        if(status != Status.Funded) revert NotFunded(); 
        if(deliveryConfirmation == true) revert NotDelivered();
        deliveryConfirmation = true;
        uint256 amount = depositedAmount;
        depositedAmount = 0;
        status = Status.Released;
        (bool success,)=payable(seller).call{value: amount}("");
        require(success, "Success Failed");
        
    } 

    function raiseDispute() public OnlyBuyerAndOnlySeller{
        if(status != Status.Funded) revert StatusNotFunded();
        status = Status.Disputed;
    }

    function resolveDispute(bool releaseToSeller) public OnlyArbitrator{
        if(status != Status.Disputed) revert NotDisputed();
        uint256 depositedEth = depositedAmount;
        depositedAmount = 0;
        
        if(releaseToSeller == true){
            status = Status.Released;
            (bool success,)=payable(seller).call{value: depositedEth}("");
            require(success, "Not Successful");
        }
        else{ 
            status = Status.Refunded;
            (bool sucess,)=payable(buyer).call{value: depositedEth}("");
            require(sucess,"Not Successful");
        }
    }

} 