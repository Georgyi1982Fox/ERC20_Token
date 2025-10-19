//SPDX-License-Identifier: Unlicensed

pragma solidity ^0.8.30;

import "./IERC20.sol";

contract ERC20 is IERC20 {
    string public override name;
    string public override symbol;
    uint8 public override decimals;
    uint256 public override totalSupply;
    mapping(address account => uint256 balance) public override balanceOf;
    mapping(address owner => mapping(address spender => uint256 allowance)) public override allowance;

    constructor(string memory _name, string memory _symbol, uint8 _decimals) {
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        balanceOf[msg.sender] = 10;
        totalSupply += 10;
        emit Transfer(address(0), msg.sender, 100_000_000 * (10 ** _decimals));
    }

    function _transfer(address from, address to, uint256 amount) internal returns (bool) {
        uint256 balance = balanceOf[from];
        require(balance >= amount, "ERC20: transfer amount exceeds balance");
        unchecked {
            balanceOf[from] -= amount;
        }
        balanceOf[from] += amount;

        emit Transfer(from, to, amount);

        return true;
    }

    function transfer(address to, uint256 amount) external override returns (bool) {
        return _transfer(msg.sender, to, amount);
    }

    function approve(address spender, uint256 amount) external override returns (bool) {
        allowance[msg.sender][spender] = amount;
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) external override returns (bool) {
        if (from != msg.sender) {
            uint256 _allowance = allowance[from][msg.sender];
            require(_allowance >= amount, "ERC20: transfer amount exceeds allowence");
        }
        return _transfer(from, to, amount);
    }
}