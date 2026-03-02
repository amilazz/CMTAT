//SPDX-License-Identifier: MPL-2.0

pragma solidity ^0.8.20;

import {CMTATBaseERC721ERC2771} from "../../modules/4_CMTATBaseERC721ERC2771.sol";
import {ERC2771Module} from "../../modules/wrapper/options/ERC2771Module.sol";
import {ICMTATConstructor} from "../../interfaces/technical/ICMTATConstructor.sol";

/*
* @title ERC721 ERC2771 context harness for tests
*/
contract ERC721ERC2771ContextHarness is CMTATBaseERC721ERC2771 {
    address public lastSender;
    bytes public lastData;
    uint256 public lastContextSuffixLength;

    constructor(
        address forwarderIrrevocable,
        address admin,
        ICMTATConstructor.ERC721Attributes memory ERC721Attributes_,
        ICMTATConstructor.ExtraInformationAttributes memory extraInformationAttributes_,
        ICMTATConstructor.Engine memory engines_
    ) ERC2771Module(forwarderIrrevocable) {
        initialize(admin, ERC721Attributes_, extraInformationAttributes_, engines_);
    }

    function captureContext() external {
        lastSender = _msgSender();
        lastData = _msgData();
        lastContextSuffixLength = _contextSuffixLength();
    }
}
