//SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {CMTATBaseERC721ERC2771} from "../modules/4_CMTATBaseERC721ERC2771.sol";
import {ERC2771Module} from "../modules/wrapper/options/ERC2771Module.sol";

/**
 * @title CMTATUpgradeableERC721
 * @notice Proxy-compatible CMTAT ERC-721 implementation for Transparent or Beacon proxies.
 * @dev This contract is meant to be used as an implementation behind a proxy. Its constructor
 * locks the implementation by disabling initializers, while the proxy calls {initialize}.
 */
contract CMTATUpgradeableERC721 is CMTATBaseERC721ERC2771 {
    /**
     * @notice Deploys the proxy implementation contract.
     * @dev Stores the trusted forwarder in immutable constructor state and disables
     * initialization on the implementation itself.
     * @param forwarderIrrevocable Address of the forwarder, required for gasless support.
     */
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor(address forwarderIrrevocable) ERC2771Module(forwarderIrrevocable) {
        // Disable the possibility to initialize the implementation
        _disableInitializers();
    }
}
