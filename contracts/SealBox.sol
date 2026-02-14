// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@fhevm/solidity/lib/FHE.sol";
import "@fhevm/solidity/lib/Impl.sol";

contract SealBox {
    address public owner;

    struct AccessRule {
        ebool granted;
        euint64 expiry;
    }

    mapping(uint256 => AccessRule) private rules;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function grantAccess(uint256 fileId, uint64 expiryTs) external onlyOwner {
        rules[fileId] = AccessRule(
            FHE.asEbool(true),
            FHE.asEuint64(expiryTs)
        );
    }

    // ⚠️ NOT view — FHE ops are stateful
    function canAccess(uint256 fileId) external returns (ebool) {
        AccessRule storage r = rules[fileId];
        euint64 nowEnc = FHE.asEuint64(uint64(block.timestamp));
        return FHE.and(r.granted, FHE.lt(nowEnc, r.expiry));
    }
}
