//SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {CMTATBaseCore} from "../../modules/0_CMTATBaseCore.sol";
import {ICMTATConstructor} from "../../interfaces/technical/ICMTATConstructor.sol";


/**
* @title CMTAT version for a proxy light deployment (Transparent or Beacon proxy)
*/
contract CMTATUpgradeableLight is CMTATBaseCore {
    function initialize(
        address admin,
        ICMTATConstructor.ERC20Attributes memory ERC20Attributes_
    ) public virtual override initializer {
        __CMTAT_init(admin, ERC20Attributes_);
    }

    /**
     * @notice Contract version for the deployment with a proxy
     */
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor()  {
        // Disable the possibility to initialize the implementation
        _disableInitializers();
    }
}
