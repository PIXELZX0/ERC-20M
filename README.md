# ERC-20M

An ERC-20 extension standard. Adds **token metadata** (image, description) on top of standard ERC-20 functionality.

## Difference from standard ERC-20

Standard ERC-20 only exposes `name`, `symbol`, `decimals`. Token image and description live off-chain, managed separately by exchanges/wallets (token lists, logo repos, etc). ERC-20M embeds this metadata directly in the contract, so the token can serve its own image/description without any external list.

## Added fields

| Field | Type | Description |
|-------|------|------|
| `image` | `string` | Token image URI (ipfs://, https://, etc) |
| `description` | `string` | Token description |

## Example contract

[`contracts/ERC20M.sol`](contracts/ERC20M.sol) — extends OpenZeppelin's `ERC20`, sets `image`/`description` in the constructor.

```solidity
constructor(
    string memory name_,
    string memory symbol_,
    string memory image_,
    string memory description_,
    uint256 initialSupply
)
```

## Dependencies

```
npm install @openzeppelin/contracts
```

## Deployment example (Hardhat/Foundry, etc)

```solidity
new ExampleTokenM(
    "Example Token",
    "EXM",
    "ipfs://QmExampleImageHash",
    "Example ERC-20M token with on-chain metadata",
    1_000_000 ether
);
```
