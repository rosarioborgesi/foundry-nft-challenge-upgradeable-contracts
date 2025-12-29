# Foundry NFT Challenge - Upgradeable Contracts

This repository contains the solution to the NFT challenge from **Section 6: Foundry Upgrades** of the [Cyfrin Advanced Foundry](https://www.cyfrin.io/) course.

## Overview

The challenge involves understanding storage layout and `delegatecall` behavior in upgradeable contracts. The solution requires finding a specific `int256` value that, when passed through a helper contract's `delegatecall`, results in the correct storage slot being modified.

## Challenge Contract

The challenge contract is deployed on Sepolia at:
- **Address**: [`0xaFa4150818b7843345A5E54E430Bd0cAE31B5c0C`](https://sepolia.etherscan.io/address/0xaFa4150818b7843345A5E54E430Bd0cAE31B5c0C#code)

The challenge code can be found in `src/challenge/`.

## Solution Contract

The solution contract is deployed on Sepolia at:
- **Address**: `0x74235171f3246356850e0b96B9a857EB365a6521`

The solution code can be found in `src/solution/`.

## Prerequisites

1. Install [Foundry](https://book.getfoundry.sh/getting-started/installation)
2. Create a `.env` file with your Sepolia RPC URL:
   ```bash
   SEPOLIA_RPC_URL=your_rpc_url_here
   ```
3. Source the environment variables:
   ```bash
   source .env
   ```

## Understanding the Challenge

### Storage Layout and Delegatecall

When the `LessonThirteenHelper` contract executes a `delegatecall`:

```solidity
address(i_helperContract).delegatecall(abi.encodeWithSignature("addTen(int256)", number));
```

Key points:
- The helper's code runs in the context of the caller contract (`LessonThirteen`)
- Storage reads/writes affect the caller's storage, not the helper's storage
- When the helper accesses `myValue`, it reads storage slot 0 of `LessonThirteen`, not the helper's `myValue = 100`

### Storage Slot 0

To read storage slot 0 of the challenge contract:

```bash
cast storage 0xaFa4150818b7843345A5E54E430Bd0cAE31B5c0C 0 --rpc-url $SEPOLIA_RPC_URL
```

This returns:
```
0x000000000000000000000000643315c9be056cdea171f4e7b2222a4ddab9f88d
```

This is the owner's address, confirming that storage slot 0 of `LessonThirteen` contains the owner.

## Solution

### Finding the Solution

The solution was found by writing tests in `test/TestChallenge.sol`. The number that solves the challenge is:

```
-572038313094850821099624258919152072749626291038
```

When this number is converted to `bytes32` (as it appears in storage), it becomes:
```
0xffffffffffffffffffffffff9bccea3641fa93215e8e0b184dddd5b225460ca2
```

The test `test_roundtrip` verifies this conversion is correct.

### Setting the Solution Number

To set the solution number in the deployed contract:

```bash
cast send \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "setNumber(int256)" -572038313094850821099624258919152072749626291038 \
  --rpc-url "$SEPOLIA_RPC_URL" \
  --account default
```

### Verifying the Number

To verify the number was set correctly:

```bash
cast call \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "getNumber()" \
  --rpc-url "$SEPOLIA_RPC_URL"
```

This returns:
```
0xffffffffffffffffffffffff9bccea3641fa93215e8e0b184dddd5b225460ca2
```

## Deployment

### Deploy a New Solution Contract

To deploy a new Solution contract on Sepolia using the default account:

```bash
forge script script/DeploySolution.s.sol:DeploySolution \
  --rpc-url $SEPOLIA_RPC_URL \
  --account default \
  --broadcast
```

## Interacting with Contracts

### Call Functions

**Get the number:**
```bash
cast call \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "getNumber()" \
  --rpc-url "$SEPOLIA_RPC_URL"
```

**Get the owner:**
```bash
cast call \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "owner()" \
  --rpc-url "$SEPOLIA_RPC_URL"
```

**Set a number:**
```bash
cast send \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "setNumber(int256)" 10 \
  --rpc-url "$SEPOLIA_RPC_URL" \
  --account default
```

### Solve the Challenge

To call `solveChallenge` on the challenge contract:

```bash
cast send \
  0xaFa4150818b7843345A5E54E430Bd0cAE31B5c0C \
  "solveChallenge(address,string)" \
  0x74235171f3246356850e0b96B9a857EB365a6521 rosarioborgesi \
  --rpc-url "$SEPOLIA_RPC_URL" \
  --account default
```

## Utility Commands

### Convert Hexadecimal to Decimal

```bash
cast --to-dec 0x000000000000000000000000000000000000000000000000000000000000000a
```

**Note:** For signed `int256` values, `cast --to-dec` returns the unsigned decimal. To get the signed value, subtract 2^256 if the unsigned value is >= 2^255.

## Solution Transaction

The challenge was successfully solved in transaction:
- **Tx Hash**: [`0x6b9267a5cec7b22c3d25943638e563ffe4445af5e1cfe92254022a89ac7cdda7`](https://sepolia.etherscan.io/tx/0x6b9267a5cec7b22c3d25943638e563ffe4445af5e1cfe92254022a89ac7cdda7)

**Result**: NFT #4060 was minted to address `0x01BF49D75f2b73A2FDEFa7664AEF22C86c5Be3df`

## Running Tests

To run the test suite:

```bash
forge test
```

To run with verbose output:

```bash
forge test -vvv
```
