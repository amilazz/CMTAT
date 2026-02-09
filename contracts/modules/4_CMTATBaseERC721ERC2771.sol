// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;
/* ==== OpenZeppelin === */
import {ContextUpgradeable} from "@openzeppelin/contracts-upgradeable/utils/ContextUpgradeable.sol";
/* ==== Module === */
import {CMTATBaseERC721} from "./1_CMTATBaseERC721.sol";
import {ERC2771Module, ERC2771ContextUpgradeable} from "./wrapper/options/ERC2771Module.sol";

/**
 * @title Extend CMTAT ERC721 base with ERC2771 support
 */
abstract contract CMTATBaseERC721ERC2771 is CMTATBaseERC721, ERC2771Module {
    /*//////////////////////////////////////////////////////////////
                            ERC2771 MODULE
    //////////////////////////////////////////////////////////////*/
    /**
     * @notice Returns the sender for ERC2771 meta-transactions.
     * @dev This override is only required when using ERC2771Module.
     */
    function _msgSender()
        internal
        view
        virtual
        override(ContextUpgradeable, ERC2771ContextUpgradeable)
        returns (address sender)
    {
        return ERC2771ContextUpgradeable._msgSender();
    }

    /**
     * @notice Returns the ERC2771 context suffix length.
     * @dev This override is only required when using ERC2771Module.
     */
    function _contextSuffixLength()
        internal
        view
        virtual
        override(ContextUpgradeable, ERC2771ContextUpgradeable)
        returns (uint256)
    {
        return ERC2771ContextUpgradeable._contextSuffixLength();
    }

    /**
     * @notice Returns the calldata excluding the ERC2771 context suffix.
     * @dev This override is only required when using ERC2771Module.
     */
    function _msgData()
        internal
        view
        virtual
        override(ContextUpgradeable, ERC2771ContextUpgradeable)
        returns (bytes calldata)
    {
        return ERC2771ContextUpgradeable._msgData();
    }
}
