## foundry-nft-challenge-upgradeable-contracts
This repository solves the NFT challenge of the section 6 Foundry Upgrades of the course Cyfrin Advanced Foundry

src/challenge contains the challenge code tha you can find at: 
https://sepolia.etherscan.io/address/0xaFa4150818b7843345A5E54E430Bd0cAE31B5c0C#code

src/solution  contains the smart contract that I use to solve the challenge

To deploy a new Solution contract on Sepolia using the default account run:

```
forge script script/DeploySolution.s.sol:DeploySolution \
  --rpc-url $SEPOLIA_RPC_URL \
  --account default \
  --broadcast
```

I have deployed the contract `0x74235171f3246356850e0b96B9a857EB365a6521` on Sepolia

To set a new number in the Solution contract run:

```
cast send \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "setNumber(int256)" 10 \
  --rpc-url "$SEPOLIA_RPC_URL" \
  --account default
```

To call a function on the Solution contract. For instance `getNumber()`:

```
cast call \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "getNumber()" \
  --rpc-url "$SEPOLIA_RPC_URL"
```

To call the function `owner` run:

```
cast call \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "owner()" \
  --rpc-url "$SEPOLIA_RPC_URL"
```

To convert a number from hexadecimal to dec run:

```
cast --to-dec 0x000000000000000000000000000000000000000000000000000000000000000a
```






When the contract LessonThirteenHelper runs delegateCall

```
address(i_helperContract).delegatecall(abi.encodeWithSignature("addTen(int256)", number));
```
- it runs the helper’s code 
- but it reads/writes the storage of the caller contract (here: LessonThirteen), not the helper’s storage.

So when the helper executes myValue, it reads storage slot 0 of LessonThirteen, not the helper’s myValue = 100.

To read storage zero of LessonThirteen we run:

```
cast storage 0xaFa4150818b7843345A5E54E430Bd0cAE31B5c0C 0 --rpc-url $SEPOLIA_RPC_URL
```
And it returns:
```
0x000000000000000000000000643315c9be056cdea171f4e7b2222a4ddab9f88d
```
which is the owner's address. So storage slot 0 of LessonThirteen is the owner's address

To solve the challenge I have wrote the test `TestChallenge.sol` and it turns out that the number that solve the challenge is:

`-572038313094850821099624258919152072749626291038`

So le't's set the number in the contract:

cast send \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "setNumber(int256)" -572038313094850821099624258919152072749626291038 \
  --rpc-url "$SEPOLIA_RPC_URL" \
  --account default


Let's check that the number was set correctly:

```
cast call \
  0x74235171f3246356850e0b96B9a857EB365a6521 \
  "getNumber()" \
  --rpc-url "$SEPOLIA_RPC_URL"
```
It returns:
`0xffffffffffffffffffffffff9bccea3641fa93215e8e0b184dddd5b225460ca2`

I wrote the test `test_roundtrip` to verify that the previous result was correct.


Now to call the `solveChallenge` on the contract deployed on Sepolia at `0xaFa4150818b7843345A5E54E430Bd0cAE31B5c0C`

we run:

```
cast send \
  0xaFa4150818b7843345A5E54E430Bd0cAE31B5c0C \
  "solveChallenge(address,string)"  \
  0x74235171f3246356850e0b96B9a857EB365a6521 rosarioborgesi \
  --rpc-url "$SEPOLIA_RPC_URL" \
  --account default
```



Solve the challenge in the transaction 0x6b9267a5cec7b22c3d25943638e563ffe4445af5e1cfe92254022a89ac7cdda7:

https://sepolia.etherscan.io/tx/0x6b9267a5cec7b22c3d25943638e563ffe4445af5e1cfe92254022a89ac7cdda7

Minted NFT 4060 to my address: 0x01BF49D75f2b73A2FDEFa7664AEF22C86c5Be3df