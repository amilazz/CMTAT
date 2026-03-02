// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {UUPSUpgradeable} from "@openzeppelin/contracts/proxy/utils/UUPSUpgradeable.sol";
import {CMTATBaseERC721ERC2771} from "../modules/4_CMTATBaseERC721ERC2771.sol";
import {ERC2771Module} from "../modules/wrapper/options/ERC2771Module.sol";

/**
 * @title CMTATUpgradeableERC721UUPS
 * @notice UUPS-upgradeable CMTAT ERC-721 implementation.
 * @dev This contract is designed for UUPS proxies. It behaves like the standard ERC-721
 * proxy implementation and additionally exposes the UUPS upgrade authorization hook guarded
 * by {PROXY_UPGRADE_ROLE}.
 */
contract CMTATUpgradeableERC721UUPS is CMTATBaseERC721ERC2771, UUPSUpgradeable {
    /// @notice Role required to authorize UUPS upgrades.
    bytes32 public constant PROXY_UPGRADE_ROLE = keccak256("PROXY_UPGRADE_ROLE");

    /**
     * @notice Deploys the UUPS implementation contract.
     * @dev Stores the trusted forwarder in immutable constructor state and disables
     * initialization on the implementation itself.
     * @param forwarderIrrevocable Address of the forwarder, required for gasless support.
     */
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor(address forwarderIrrevocable) ERC2771Module(forwarderIrrevocable) {
        // Disable the possibility to initialize the implementation
        _disableInitializers();
    }

    /*//////////////////////////////////////////////////////////////
                            INTERNAL/PRIVATE FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @notice Authorizes an implementation upgrade.
     * @dev Authorization hook for UUPS upgrades.
     * @param newImplementation Address of the new implementation contract.
     * @custom:access-control
     * - the caller must have the `PROXY_UPGRADE_ROLE`.
     */
    function _authorizeUpgrade(address newImplementation) internal virtual override(UUPSUpgradeable) onlyRole(PROXY_UPGRADE_ROLE) {}
}
