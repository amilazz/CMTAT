// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {CMTATBaseERC721Common} from "./0_CMTATBaseERC721.sol";
import {ValidationModuleRuleEngine} from "./wrapper/extensions/ValidationModule/ValidationModuleRuleEngine.sol";
import {PauseModule} from "./wrapper/core/PauseModule.sol";
import {EnforcementModule} from "./wrapper/core/EnforcementModule.sol";
import {ICMTATConstructor} from "../interfaces/technical/ICMTATConstructor.sol";
import {Errors} from "../libraries/Errors.sol";

/**
 * @dev CMTAT ERC-721 base with rule-engine validation.
 */
abstract contract CMTATBaseERC721 is CMTATBaseERC721Common, ValidationModuleRuleEngine {
    /*//////////////////////////////////////////////////////////////
                         INITIALIZER FUNCTION
    //////////////////////////////////////////////////////////////*/
    /**
     * @dev Initializes Pausable state for ERC-721 deployments.
     */
    function __CMTAT_pausable_init_unchained() internal virtual override onlyInitializing {
        __Pausable_init_unchained();
    }

    /**
     * @dev Initializes rule engine state for ERC-721 deployments.
     * @param engines_ External engines (rule, snapshot, document).
     */
    function __CMTAT_internal_init_unchained(
        ICMTATConstructor.Engine memory engines_
    ) internal virtual override onlyInitializing {
        __ValidationRuleEngine_init_unchained(engines_.ruleEngine);
    }

    /*//////////////////////////////////////////////////////////////
                            PUBLIC/EXTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/

    /**
     * @notice Returns true if a transfer is allowed for the given addresses.
     * @dev The `value` parameter has no ERC-721 meaning; it is ignored and treated as 1.
     * @param from Token owner.
     * @param to Token recipient.
     * @param value Ignored; treated as 1 for ERC-721.
     * @return True if transfer is permitted by the rule engine.
     */
    function canTransfer(
        address from,
        address to,
        uint256 value
    ) public view virtual override(ValidationModuleRuleEngine) returns (bool) {
        value;
        return _canTransfer(from, to, 1);
    }

    /**
     * @notice Returns true if a transferFrom is allowed for the given addresses.
     * @dev The `value` parameter has no ERC-721 meaning; it is ignored and treated as 1.
     * @param spender Operator initiating the transfer.
     * @param from Token owner.
     * @param to Token recipient.
     * @param value Ignored; treated as 1 for ERC-721.
     * @return True if transferFrom is permitted by the rule engine.
     */
    function canTransferFrom(
        address spender,
        address from,
        address to,
        uint256 value
    ) public view virtual override(ValidationModuleRuleEngine) returns (bool) {
        value;
        return _canTransferFrom(spender, from, to, 1);
    }

    /*//////////////////////////////////////////////////////////////
                            INTERNAL/PRIVATE FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    /**
     * @dev Validates transfers using the rule engine.
     * @param spender Operator initiating the transfer.
     * @param from Token owner (zero address for mints).
     * @param to Token recipient (zero address for burns).
     * @param tokenId TokenId being transferred.
     */
    function _checkTransferred(address spender, address from, address to, uint256 tokenId) internal virtual override {
        // tokenId is provided as the amount parameter for compatibility with existing error signature.
        require(
            ValidationModuleRuleEngine._transferred(spender, from, to, 1),
            Errors.CMTAT_InvalidTransfer(from, to, tokenId)
        );
    }

    /* ==== Access Control ==== */
    /// @dev Enforces {PAUSER_ROLE} for pause/unpause operations.
    function _authorizePause() internal virtual override(PauseModule) onlyRole(PAUSER_ROLE) {}
    /// @dev Enforces {DEFAULT_ADMIN_ROLE} for deactivation.
    function _authorizeDeactivate() internal virtual override(PauseModule) onlyRole(DEFAULT_ADMIN_ROLE) {}
    /// @dev Enforces {ENFORCER_ROLE} for enforcement actions.
    function _authorizeFreeze() internal virtual override(EnforcementModule) onlyRole(ENFORCER_ROLE) {}
    /// @dev Enforces {DEFAULT_ADMIN_ROLE} for rule engine management.
    function _authorizeRuleEngineManagement() internal virtual override(ValidationModuleRuleEngine) onlyRole(DEFAULT_ADMIN_ROLE) {}
}
