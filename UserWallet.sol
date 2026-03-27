/**
 * UserWallet (Collector) - Exchange Deposit Wallet
 *
 * Contract address:  0x0001414bb1355d97087a550f95e8e22782106902
 * Deploy block:      3,806,458
 * Deploy date:       2017-06 (June 2017)
 * Bytecode hash:     b5753f
 *
 * Source verified by EthereumHistory.com
 * https://www.ethereumhistory.com/contract/0x0001414bb1355d97087a550f95e8e22782106902
 *
 * Compilation: Solidity 0.4.11+commit.68ef5810, optimizer ON
 * Verification status: near_exact_match
 *   - Reconstructed: 554 bytes
 *   - On-chain:      553 bytes
 *   - Match:         99.8% (1-byte optimizer stack scheduling difference in LOG3 event encoding)
 *
 * Notes:
 *   Exchange deposit wallet contract used to receive ETH and ERC-20 tokens on behalf
 *   of an exchange. The owner (exchange hot wallet) can collect ETH via collect(),
 *   sweep ERC-20 tokens via collectToken(), or destroy the contract with kill().
 *   The payable fallback emits a Deposit event with both sender and value indexed,
 *   enabling efficient off-chain monitoring of incoming deposits.
 *
 *   The 1-byte difference is an optimizer stack scheduling variant in the LOG3
 *   event encoding sequence — a known Solidity 0.4.x optimizer non-determinism.
 */

pragma solidity ^0.4.11;

contract UserWallet {
    address owner;

    event Deposit(address indexed sender, uint256 indexed value, uint256 data);

    function UserWallet(address _owner) { owner = _owner; }

    function () payable { if (msg.value > 0) Deposit(msg.sender, msg.value, msg.value); }

    function collectToken(address _tokenContract, address _to, uint256 _amount) {
        if (msg.sender == owner) { if (!_tokenContract.call(bytes4(0xa9059cbb), _to, _amount)) throw; }
    }

    function kill() { if (msg.sender == owner) { selfdestruct(owner); } }

    function collect() { if (msg.sender == owner) { owner.transfer(this.balance); } }
}
