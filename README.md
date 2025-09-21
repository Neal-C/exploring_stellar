# Exploring Stellar 

## Resources

- https://developers.stellar.org/ 
- https://stellar.org/

## Notes

- Stellar's native currency is called Lumens (XLM) 

- The lumen is the only token that doesn’t require an issuer or trustline. They are used to pay all transaction fees, fund rent, and to cover minimum balance requirements on the network.

- Stellar calls its devnet: Futurenet

- Stellar's EIP is called SEP, Stellar Ecosystem Proposal. It also has CAPs, Core Advancement Proposals.

- Stellar Core is the program used by the individual nodes (or computers) that make up the network. Stellar Core keeps a common distributed ledger and engages in consensus to validate and process transactions. Generally, nodes reach consensus, apply a transaction set, and update the ledger every 5-7 seconds.

- Testnet and Futurenet are reset periodically to the genesis ledger to declutter the network, remove spam, reduce the time needed to catch up on the latest ledger, and help maintain the system. Resets clear all ledger entries (accounts, trustlines, offers, smart contract data, etc.), transactions, and historical data from Stellar Core, Horizon, and the Stellar RPC

- Stellar requires a small fee for all transactions to prevent ledger spam and prioritize transactions during surge pricing. Transaction fees are paid in lumens.

- Stellar has a rent concept, like Solana. It is not to be confused with Stellar's Base Reserve concept.

- Stellar's Base Reserve : A unit of measurement used to calculate an account’s minimum balance. Validators can vote to change the base reserve, but that’s uncommon and should only happen every few years.

- Smart contract data does not require any base reserves in order to live on the ledger, so every smart contract entry must pay rent instead. The rent charged for an entry to exist on the ledger is based on how big the entry is and how long the it should be live on the ledger before being archived. There are different rent requirements for each storage type `Persistent`, `Temporary`, and `Instance`

- Stellar has built-in sponsoring concept : Sponsored reserves were introduced in CAP-0033 and allow an account (sponsoring account) to pay the base reserves for another account (sponsored account). While this relationship exists, base reserve requirements that would normally accumulate on the sponsored account now accumulate on the sponsoring account.

- To create a sponsored reserve, you have to use a sandwich transaction that includes three operations.
The first operation: Begin Sponsoring Future Reserves initiates the sponsorship and requires the sponsoring account's signature.
The second operation: specifies what is being sponsored.
The third operation: End Sponsoring Future Reserves, allows the sponsored account to accept the sponsorship and requires the sponsored account’s signature.

- The Stellar network reaches consensus using the Stellar Consensus Protocol (SCP), which is a construction of the Federated Byzantine Agreement (FBA). FBA differs from other well-known consensus mechanisms like Proof of Work (which relies on a node’s computational power) and Proof of Stake (which relies on a node’s staking power) by instead relying on the agreement of trusted nodes.

- There are no monetary rewards for being a validator on the Stellar network. 

- Blockchains typically refer to the ledger as the entire record of all transactions on the blockchain and blocks as individual units of data that contain a collection of transactions. In Stellar, "ledger" can refer to both.

- Stellar has a Trusline concept, think ATA in Solana. Trustlines are an explicit opt-in for an account to hold a particular asset. To hold a specific asset, an account must establish a trustline with the issuing account using the change_trust operation. Trustlines track the balance of an asset and can also limit the amount of an asset that an account can hold. 

- Soroban is smart contracts platform called integrated into the core protocol. These contracts are  compiled as WebAssembly (Wasm) for deployment.

- The Stellar network encodes transactions using a standardized protocol called External Data Representation (XDR)

- Stellar contracts can be upgraded

## Instructions

### With Docker

```bash
git clone https://github.com/Neal-C/exploring_stellar.git
```

```bash
cd exploring_stellar
```

```bash
docker build -t neal-c-stellar:latest .
```

```bash
docker run --name neal-c-stellar neal-c-stellar:latest
```


### With local installation

Setup : https://developers.stellar.org/docs/build/smart-contracts/getting-started/setup

Requirements: build-essential, libssl-dev, pkg-config, libudev-dev, openssl libdbus-1-dev, Rust >= 1.89, Stellar cli 23.1.3, 


```bash
git clone https://github.com/Neal-C/exploring_stellar.git
```

```bash
cd exploring_stellar
```

```bash
stellar contract build
```

```bash
cargo test
```