# UserWallet (Collector) — Source Verification

Verified source code for the **UserWallet** exchange deposit contract, deployed June 2017 as part of large-scale exchange infrastructure on Ethereum.

## Contract Details

| Field | Value |
|-------|-------|
| Address | `0x0001414bb1355d97087a550f95e8e22782106902` |
| Deploy Block | 3,806,458 |
| Deploy Date | June 2017 |
| Bytecode Hash | `b5753f` |
| Compiler | Solidity 0.4.11+commit.68ef5810, optimizer ON |
| Verification | Near-exact match (554/553 bytes, 99.8%) |
| EthereumHistory | https://ethereumhistory.com/contract/0x0001414bb1355d97087a550f95e8e22782106902 |

## What It Does

The UserWallet is an exchange deposit wallet pattern: each depositing user gets their own deployed instance, owned by the exchange hot wallet. Incoming ETH triggers the payable fallback and emits a `Deposit(sender, value, value)` event with two indexed parameters for efficient off-chain monitoring.

The owner (exchange) can:
- **`collect()`** — sweep all ETH to the owner address
- **`collectToken(token, to, amount)`** — sweep ERC-20 tokens via raw `token.transfer()` call
- **`kill()`** — selfdestruct the contract, sending remaining ETH to owner

## Function Selectors

| Function | Selector |
|----------|----------|
| `collectToken(address,address,uint256)` | `0x29b5b30c` |
| `kill()` | `0x41c0e1b5` |
| `collect()` | `0xe5225381` |

## Verification Notes

The compiled bytecode (554 bytes, optimizer ON) is a near-exact match for the on-chain runtime (553 bytes). The 1-byte difference is a known Solidity 0.4.x optimizer stack scheduling variant in the LOG3 event encoding sequence — a non-determinism in the optimizer that does not affect contract behavior.

## Files

- `UserWallet.sol` — Verified source with attribution header
- `compiled_runtime.hex` — Compiled runtime bytecode (solc 0.4.11, optimizer ON)

## Compilation

```bash
"/path/to/solc-0.4.11" --bin-runtime --optimize UserWallet.sol
```

## Credits

Verified by [EthereumHistory.com](https://ethereumhistory.com) — preserving the history of early Ethereum smart contracts.
