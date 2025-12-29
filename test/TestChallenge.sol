// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {LessonThirteenHelper} from "../src/challenge/13-LessonHelper.sol";

// This contract simulates LessonThirteen's storage context during delegatecall.
// IMPORTANT: slot 0 must be an address (like Ownable's _owner).
contract ChallengeSimulator {
    // slot 0
    address public ownerSlot0;

    LessonThirteenHelper public helper;

    constructor(address _ownerSlot0, LessonThirteenHelper _helper) {
        ownerSlot0 = _ownerSlot0;
        helper = _helper;
    }

    function doDelegate(int256 number) external returns (bool, bytes memory) {
        return address(helper).delegatecall(abi.encodeWithSignature("addTen(int256)", number));
    }
}

contract TestChallenge is Test {
    address private constant LESSON_OWNER = 0x643315C9Be056cDEA171F4e7b2222a4ddaB9F88D;
    uint256 private constant TARGET_NUMBER = 1337;

    LessonThirteenHelper public lessonThirteenHelper;
    ChallengeSimulator public challengeSimulator;

    function setUp() public {
        lessonThirteenHelper = new LessonThirteenHelper();
        challengeSimulator = new ChallengeSimulator(LESSON_OWNER, lessonThirteenHelper);
    }

    function test_computeSolution() public {
        assertEq(challengeSimulator.ownerSlot0(), LESSON_OWNER);

        // myValue during delegatecall = slot0 interpreted as int256
        int256 myValue = int256(uint256(uint160(LESSON_OWNER)));

        // The number that should make result == 1337
        int256 solution = int256(TARGET_NUMBER) - int256(10) - myValue;
        console.log("Solution", solution);

        (bool success, bytes memory data) = challengeSimulator.doDelegate(solution);
        assertTrue(success);

        int256 result = abi.decode(data, (int256));

        assertEq(uint256(int256(result)), TARGET_NUMBER);
    }

    function test_roundtrip() public {
        int256 n = -572038313094850821099624258919152072749626291038;
        bytes32 asBytes = bytes32(uint256(n));
        assertEq(asBytes, bytes32(0xffffffffffffffffffffffff9bccea3641fa93215e8e0b184dddd5b225460ca2));
    }
}
