//SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {CMTATBaseERC721ERC2771} from "../modules/4_CMTATBaseERC721ERC2771.sol";
import {ERC2771Module} from "../modules/wrapper/options/ERC2771Module.sol";

/**
 * @title CMTAT ERC721 version for a proxy deployment (Transparent or Beacon proxy)
 */
contract CMTATUpgradeableERC721 is CMTATBaseERC721ERC2771 {
    /**
     * @notice Contract version for the deployment with a proxy.
     * @param forwarderIrrevocable Address of the forwarder, required for gasless support.
     */
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor(address forwarderIrrevocable) ERC2771Module(forwarderIrrevocable) {
        // Disable the possibility to initialize the implementation
        _disableInitializers();
    }
}
