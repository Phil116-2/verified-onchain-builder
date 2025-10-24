// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title BuilderNFT
 * @dev Minimal ERC721-like NFT contract for onchain builder verification.
 * Anyone can mint one NFT per address as proof of onchain activity.
 */
contract BuilderNFT {
    string public name = "BuilderNFT";
    string public symbol = "BLDR";
    uint256 public totalSupply;

    mapping(uint256 => address) public ownerOf;
    mapping(address => bool) public hasMinted;

    event Mint(address indexed to, uint256 indexed tokenId);

    /**
     * @dev Mint one NFT per address.
     */
    function mint() external {
        require(!hasMinted[msg.sender], "Already minted");
        totalSupply++;
        uint256 tokenId = totalSupply;
        ownerOf[tokenId] = msg.sender;
        hasMinted[msg.sender] = true;
        emit Mint(msg.sender, tokenId);
    }

    /**
     * @dev Simple ownership check.
     */
    function balanceOf(address owner) external view returns (uint256) {
        uint256 count;
        for (uint256 i = 1; i <= totalSupply; i++) {
            if (ownerOf[i] == owner) {
                count++;
            }
        }
        return count;
    }
}
