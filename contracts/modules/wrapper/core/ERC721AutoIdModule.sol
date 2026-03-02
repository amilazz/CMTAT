// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

/* ==== OpenZeppelin === */
import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";

/**
 * @title ERC721AutoIdModule
 * @notice Provides sequential tokenId generation for ERC-721 deployments.
 * @dev This module tracks the next auto-generated tokenId in ERC-7201 storage so the
 * auto-mint sequence remains stable across upgrades.
 */
abstract contract ERC721AutoIdModule is Initializable {
    /* ============ Events ============ */
    /// @notice Emitted when the next tokenId value is updated.
    /// @param nextTokenId The next tokenId that will be assigned by auto-minting.
    event NextTokenId(uint256 nextTokenId);

    /* ============ ERC-7201 ============ */
    // keccak256(abi.encode(uint256(keccak256("CMTAT.storage.ERC721AutoIdModule")) - 1)) & ~bytes32(uint256(0xff))
    /// @dev Storage slot for the ERC-7201 module state.
    bytes32 private constant ERC721AutoIdModuleStorageLocation = 0x3a9d0d6f3d2e40d835bbfe2d173c3b5c5b6f0f1db14c5d5c197b73f938b0e800;

    /// @dev ERC-7201 storage layout for auto-id state.
    struct ERC721AutoIdModuleStorage {
        /// @dev The next tokenId that will be assigned by auto-minting.
        uint256 _nextTokenId;
    }

    /*//////////////////////////////////////////////////////////////
                         INITIALIZER FUNCTION
    //////////////////////////////////////////////////////////////*/
    /**
     * @notice Initializes the auto-id state.
     * @dev The configured value becomes the first tokenId returned by {mintAuto}.
     * @param startTokenId The first tokenId to use for auto-minting.
     */
    function __ERC721AutoIdModule_init_unchained(uint256 startTokenId)
        internal
        onlyInitializing
    {
        ERC721AutoIdModuleStorage storage $ = _getERC721AutoIdModuleStorage();
        $._nextTokenId = startTokenId;
        emit NextTokenId(startTokenId);
    }

    /*//////////////////////////////////////////////////////////////
                            PUBLIC/EXTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @notice Returns the next auto-generated tokenId.
     * @dev This function is read-only and does not consume the value.
     * @return tokenId_ The next tokenId that will be minted via auto-id functions.
     */
    function nextTokenId() public view returns (uint256 tokenId_) {
        ERC721AutoIdModuleStorage storage $ = _getERC721AutoIdModuleStorage();
        return $._nextTokenId;
    }

    /*//////////////////////////////////////////////////////////////
                            INTERNAL/PRIVATE FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @dev Consumes and increments the next tokenId, emitting {NextTokenId}.
     * @return tokenId_ The tokenId to mint.
     */
    function _consumeNextTokenId() internal returns (uint256 tokenId_) {
        ERC721AutoIdModuleStorage storage $ = _getERC721AutoIdModuleStorage();
        tokenId_ = $._nextTokenId;
        $._nextTokenId = tokenId_ + 1;
        emit NextTokenId($._nextTokenId);
    }

    /**
     * @dev Ensures the next tokenId is strictly greater than the minted tokenId.
     * Manual minting can skip ahead in the sequence; this hook prevents a later auto-mint
     * from reusing an already-issued tokenId.
     * @param mintedTokenId The tokenId just minted manually.
     */
    function _syncNextTokenId(uint256 mintedTokenId) internal {
        ERC721AutoIdModuleStorage storage $ = _getERC721AutoIdModuleStorage();
        if (mintedTokenId >= $._nextTokenId) {
            $._nextTokenId = mintedTokenId + 1;
            emit NextTokenId($._nextTokenId);
        }
    }

    /* ============ ERC-7201 ============ */
    /**
     * @dev Returns the ERC-7201 storage pointer for this module.
     */
    function _getERC721AutoIdModuleStorage() private pure returns (ERC721AutoIdModuleStorage storage $) {
        assembly {
            $.slot := ERC721AutoIdModuleStorageLocation
        }
    }
}
