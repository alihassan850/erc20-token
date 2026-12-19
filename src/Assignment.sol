// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
contract PortfolioToken is ERC20 {
    constructor() ERC20("Adven Token","ADN") 
    { 
    _mint(msg.sender,1_000_000 ether); 
    }
}
