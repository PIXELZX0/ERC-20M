// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/// @notice Example ERC-20M token: ERC-20 + on-chain metadata (image URI + description).
contract ExampleTokenM is ERC20 {
    string public image;       // e.g. ipfs://... or https://...
    string public description;

    constructor(
        string memory name_,
        string memory symbol_,
        string memory image_,
        string memory description_,
        uint256 initialSupply
    ) ERC20(name_, symbol_) {
        image = image_;
        description = description_;
        _mint(msg.sender, initialSupply);
    }
}
