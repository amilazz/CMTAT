//SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {CMTATBaseERC721ERC2771} from "../modules/4_CMTATBaseERC721ERC2771.sol";
import {ERC2771Module} from "../modules/wrapper/options/ERC2771Module.sol";
import {ICMTATConstructor} from "../interfaces/technical/ICMTATConstructor.sol";

/**
 * @title CMTATStandaloneERC721
 * @notice Standalone, non-upgradeable CMTAT ERC-721 deployment entrypoint.
 * @dev Use this contract when the token should be deployed without a proxy. The constructor
 * executes the full initializer chain immediately so the instance is initialized atomically
 * at deployment time.
 */
contract CMTATStandaloneERC721 is CMTATBaseERC721ERC2771 {
    /**
     * @notice Deploys and initializes a standalone CMTAT ERC-721 token.
     * @dev The constructor forwards the trusted forwarder configuration to {ERC2771Module}
     * and then calls {initialize} to prevent an uninitialized deployment.
     * @param forwarderIrrevocable Address of the forwarder, required for gasless support.
     * @param admin Address of the admin of contract (access control).
     * @param ERC721Attributes_ ERC-721 name, symbol and auto-mint start tokenId.
     * @param extraInformationAttributes_ TokenId, terms, information metadata.
     * @param engines_ External engines (rule, snapshot, document).
     */
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor(
        address forwarderIrrevocable,
        address admin,
        ICMTATConstructor.ERC721Attributes memory ERC721Attributes_,
        ICMTATConstructor.ExtraInformationAttributes memory extraInformationAttributes_,
        ICMTATConstructor.Engine memory engines_
    ) ERC2771Module(forwarderIrrevocable) {
        // Initialize the contract to avoid front-running
        initialize(admin, ERC721Attributes_, extraInformationAttributes_, engines_);
    }
}
