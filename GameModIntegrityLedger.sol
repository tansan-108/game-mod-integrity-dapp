// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GameModIntegrityLedger {
    struct VerifiedMod {
        uint256 modId;
        string modName;
        string fileHash;
        string fileName;
        uint256 fileSize;
        address modder;
        address platform;
        uint256 feeAmount;
        uint256 timestamp;
    }

    address payable public platformWallet;
    uint256 public verificationFee;
    uint256 public modCount;

    mapping(uint256 => VerifiedMod) public verifiedMods;
    mapping(string => bool) private registeredHashes;

    event ModVerified(
        uint256 indexed modId,
        string modName,
        string fileHash,
        address indexed modder,
        address indexed platform,
        uint256 feeAmount,
        uint256 timestamp
    );

    constructor(uint256 _verificationFee) {
        platformWallet = payable(msg.sender);
        verificationFee = _verificationFee;
    }

    function registerVerifiedMod(
        string calldata _modName,
        string calldata _fileHash,
        string calldata _fileName,
        uint256 _fileSize
    ) external payable returns (uint256) {
        require(bytes(_modName).length > 0, "mod name required");
        require(bytes(_fileHash).length > 0, "file hash required");
        require(!registeredHashes[_fileHash], "hash already registered");
        require(msg.value >= verificationFee, "insufficient verification fee");

        modCount += 1;

        verifiedMods[modCount] = VerifiedMod({
            modId: modCount,
            modName: _modName,
            fileHash: _fileHash,
            fileName: _fileName,
            fileSize: _fileSize,
            modder: msg.sender,
            platform: platformWallet,
            feeAmount: msg.value,
            timestamp: block.timestamp
        });

        registeredHashes[_fileHash] = true;

        (bool sent, ) = platformWallet.call{value: msg.value}("");
        require(sent, "fee transfer failed");

        emit ModVerified(
            modCount,
            _modName,
            _fileHash,
            msg.sender,
            platformWallet,
            msg.value,
            block.timestamp
        );

        return modCount;
    }

    function isHashRegistered(string calldata _fileHash) external view returns (bool) {
        return registeredHashes[_fileHash];
    }

    function getVerifiedMod(uint256 _modId) external view returns (VerifiedMod memory) {
        require(_modId > 0 && _modId <= modCount, "mod not found");
        return verifiedMods[_modId];
    }
}
