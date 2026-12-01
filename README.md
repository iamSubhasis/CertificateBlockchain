# Blockchain Certificate Verification

A blockchain-based academic certificate verification system developed as a college minor project.

## Overview

The system registers academic certificates on an Ethereum blockchain and verifies their authenticity by comparing SHA-256 hashes. Certificate metadata and document hashes are stored on-chain, while the original PDF remains off-chain.

## Blockchain Implementation

The `CertificateRegistry` smart contract manages certificate records and enforces two restrictions:

- Only the authorized issuer can register certificates.
- Each certificate ID must be unique.

Certificate records are publicly accessible for verification.

## Technology Stack

- Solidity 0.8.20
- Truffle
- Ganache
- MetaMask

## Smart Contract Interface

| Function | Description |
|---|---|
| `registerCertificate()` | Registers certificate metadata and its hash. |
| `getCertificate()` | Retrieves a registered certificate. |
| `certificateExists()` | Checks whether a certificate ID exists. |
| `owner()` | Returns the authorized issuer's address. |

## Development Status

The smart contract has been deployed and tested on a local Ethereum network. Registration, retrieval, duplicate prevention and issuer authorization have been validated.

