// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {UUPSUpgradeable} from "@openzeppelin/contracts/proxy/utils/UUPSUpgradeable.sol";
import {CMTATBaseERC721ERC2771} from "../modules/4_CMTATBaseERC721ERC2771.sol";
import {ERC2771Module} from "../modules/wrapper/options/ERC2771Module.sol";

/**
 * @title CMTAT ERC721 version for a proxy deployment with UUPS proxy
 */
contract CMTATUpgradeableERC721UUPS is CMTATBaseERC721ERC2771, UUPSUpgradeable {
    /// @notice Role required to authorize UUPS upgrades.
    bytes32 public constant PROXY_UPGRADE_ROLE = keccak256("PROXY_UPGRADE_ROLE");

    /**
     * @notice Contract version for the deployment with a proxy.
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
     * @dev Authorization hook for UUPS upgrades.
     * @param newImplementation Address of the new implementation contract.
     */
    function _authorizeUpgrade(address newImplementation) internal virtual override(UUPSUpgradeable) onlyRole(PROXY_UPGRADE_ROLE) {}
}
