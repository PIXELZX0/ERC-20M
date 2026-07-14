# ERC-20M

ERC-20 확장 표준. 기본 ERC-20 기능에 **토큰 메타데이터**(이미지, 설명)를 추가.

## 기존 ERC-20과 차이

표준 ERC-20은 `name`, `symbol`, `decimals`만 노출. 토큰 이미지나 설명은 온체인에 없고, 거래소/지갑이 별도 목록(토큰리스트, 로고 레포 등)으로 관리함. ERC-20M은 이 메타데이터를 컨트랙트 자체에 포함시켜, 별도 목록 없이도 토큰 스스로 이미지/설명을 제공.

## 추가 필드

| 필드 | 타입 | 설명 |
|------|------|------|
| `image` | `string` | 토큰 이미지 URI (ipfs://, https:// 등) |
| `description` | `string` | 토큰 설명 |

## 예시 컨트랙트

[`contracts/ERC20M.sol`](contracts/ERC20M.sol) — OpenZeppelin `ERC20` 상속, 생성자에서 `image`/`description` 설정.

```solidity
constructor(
    string memory name_,
    string memory symbol_,
    string memory image_,
    string memory description_,
    uint256 initialSupply
)
```

## 의존성

```
npm install @openzeppelin/contracts
```

## 배포 예시 (Hardhat/Foundry 등 환경에서)

```solidity
new ExampleTokenM(
    "Example Token",
    "EXM",
    "ipfs://QmExampleImageHash",
    "Example ERC-20M token with on-chain metadata",
    1_000_000 ether
);
```
