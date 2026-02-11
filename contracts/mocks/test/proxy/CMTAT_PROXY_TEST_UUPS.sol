//SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {CMTATUpgradeableUUPS} from "../../../deployment/CMTATUpgradeableUUPS.sol";
import {ICMTATConstructor} from "../../../interfaces/technical/ICMTATConstructor.sol";
/**
 * @title a contrat used to test the proxy upgrade functionality
 */
contract CMTAT_PROXY_TEST_UUPS is CMTATUpgradeableUUPS {
    function initialize(
        address admin,
        ICMTATConstructor.ERC20Attributes memory ERC20Attributes_,
        ICMTATConstructor.ExtraInformationAttributes memory extraInformationAttributes_,
        ICMTATConstructor.Engine memory engines_
    ) public virtual override initializer {
        _initialize(
            admin,
            ERC20Attributes_,
            extraInformationAttributes_,
            engines_
        );
    }

    /**
     * @notice Contract version for the deployment with a proxy
     * @param forwarderIrrevocable address of the forwarder, required for the gasless support
     */
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor(
        address forwarderIrrevocable
    ) CMTATUpgradeableUUPS(forwarderIrrevocable) {
        // Nothing to do
    }
}
