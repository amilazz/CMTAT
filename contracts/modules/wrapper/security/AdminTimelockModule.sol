// SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {ContextUpgradeable} from "@openzeppelin/contracts-upgradeable/utils/ContextUpgradeable.sol";

/**
 * @title AdminTimelockModule
 * @dev Native timelock for admin calls.
 * Timelock is disabled until `scheduleAdminAction` is called once.
 * Operation id = keccak256(abi.encodePacked(caller, full calldata)).
 */
abstract contract AdminTimelockModule is ContextUpgradeable {
    error CMTAT_AdminTimelockModule_ActionNotExecutable();

    /* ============ ERC-7201 ============ */
    // keccak256(abi.encode(uint256(keccak256("CMTAT.storage.AdminTimelockModule")) - 1)) & ~bytes32(uint256(0xff))
    bytes32 private constant AdminTimelockModuleStorageLocation = 0x96f47654c493252a0cc76f269e33d0316b2f5a9f0ed5e7f774d230bfb6e5b700;

    struct AdminTimelockModuleStorage {
        bool _enabled;
        mapping(bytes32 => uint64) _readyAt;
    }

    uint48 internal constant ADMIN_TIMELOCK_DELAY = 3600;

    /*//////////////////////////////////////////////////////////////
                            PUBLIC/EXTERNAL FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    function scheduleAdminAction(bytes calldata callData) external virtual {
        AdminTimelockModuleStorage storage $ = _getAdminTimelockModuleStorage();
        $._enabled = true;
        bytes32 operationId = keccak256(abi.encodePacked(_msgSender(), callData));
        $._readyAt[operationId] = uint64(block.timestamp + ADMIN_TIMELOCK_DELAY);
    }

    /*//////////////////////////////////////////////////////////////
                            INTERNAL/PRIVATE FUNCTIONS
    //////////////////////////////////////////////////////////////*/
    function _enforceAdminTimelock() internal virtual {
        AdminTimelockModuleStorage storage $ = _getAdminTimelockModuleStorage();
        if (!$._enabled) {
            return;
        }

        bytes32 operationId = keccak256(abi.encodePacked(_msgSender(), _msgData()));
        uint64 readyAt = $._readyAt[operationId];

        if (readyAt == 0 || block.timestamp < readyAt) {
            revert CMTAT_AdminTimelockModule_ActionNotExecutable();
        }

        delete $._readyAt[operationId];
    }

    function _getAdminTimelockModuleStorage()
        private
        pure
        returns (AdminTimelockModuleStorage storage $)
    {
        assembly {
            $.slot := AdminTimelockModuleStorageLocation
        }
    }
}
