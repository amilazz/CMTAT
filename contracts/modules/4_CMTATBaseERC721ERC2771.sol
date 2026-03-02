// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;
/* ==== OpenZeppelin === */
import {ContextUpgradeable} from "@openzeppelin/contracts-upgradeable/utils/ContextUpgradeable.sol";
/* ==== Module === */
import {CMTATBaseERC721} from "./1_CMTATBaseERC721.sol";
import {ERC2771Module, ERC2771ContextUpgradeable} from "./wrapper/options/ERC2771Module.sol";

/**
 * @title CMTATBaseERC721ERC2771
 * @notice Adds ERC-2771 meta-transaction support to the ERC-721 deployment path.
 * @dev This layer resolves the context overrides required when combining the CMTAT ERC-721
 * stack with OpenZeppelin's trusted-forwarder context.
 */
abstract contract CMTATBaseERC721ERC2771 is CMTATBaseERC721, ERC2771Module {
    /*//////////////////////////////////////////////////////////////
                            ERC2771 MODULE
    //////////////////////////////////////////////////////////////*/
    /**
     * @notice Returns the effective sender for the current call.
     * @dev When the trusted forwarder is used, this resolves the original signer instead of
     * the forwarder address.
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
     * @notice Returns the calldata suffix length reserved for ERC-2771 context.
     * @dev This is used by OpenZeppelin's ERC-2771 machinery to strip appended sender data.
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
     * @notice Returns calldata without the ERC-2771 context suffix.
     * @dev When forwarded calls are used, the appended sender bytes are excluded from the
     * application-visible calldata.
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
