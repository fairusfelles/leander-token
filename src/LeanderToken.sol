// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Leander (LNDR) — testnet token for the Leander lending protocol on LitVM LiteForge.
/// @notice Fixed supply ERC-20. Entire supply minted to the deployer at construction.
///         No owner, no mint, no pause, no blacklist, no fees.
contract LeanderToken {
    string public constant name = "Leander";
    string public constant symbol = "LNDR";
    uint8 public constant decimals = 18;
    uint256 public constant totalSupply = 100_000_000 * 1e18;

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor() {
        balanceOf[msg.sender] = totalSupply;
        emit Transfer(address(0), msg.sender, totalSupply);
    }

    function transfer(address to, uint256 value) external returns (bool) {
        _transfer(msg.sender, to, value);
        return true;
    }

    function approve(address spender, uint256 value) external returns (bool) {
        allowance[msg.sender][spender] = value;
        emit Approval(msg.sender, spender, value);
        return true;
    }

    function transferFrom(address from, address to, uint256 value) external returns (bool) {
        uint256 allowed = allowance[from][msg.sender];
        require(allowed >= value, "LNDR: allowance");
        if (allowed != type(uint256).max) {
            allowance[from][msg.sender] = allowed - value;
        }
        _transfer(from, to, value);
        return true;
    }

    function _transfer(address from, address to, uint256 value) internal {
        require(to != address(0), "LNDR: zero address");
        uint256 bal = balanceOf[from];
        require(bal >= value, "LNDR: balance");
        balanceOf[from] = bal - value;
        balanceOf[to] += value;
        emit Transfer(from, to, value);
    }
}
