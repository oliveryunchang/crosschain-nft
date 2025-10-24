// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import { MyToken } from "./MyToken.sol";

contract WrappedMyToken is MyToken {
    constructor(string memory name, string memory symbol)
    MyToken(name, symbol) {}

    function mintWithSpecificTokenId(address to, uint256 _tokenId) public {
        _safeMint(to, _tokenId);
    }

}