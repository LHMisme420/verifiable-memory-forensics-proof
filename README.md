# Verifiable Memory Forensics Proof

This repository contains cryptographic proofs for a Windows memory forensic acquisition.

No raw memory or sensitive data is included.

Contents:

- hashes.txt                SHA256 of each forensic artifact
- manifest_root.txt         SHA256(hashes.txt)
- anchor_receipt.txt        Ethereum mainnet transaction receipt
- anchor_receipt_hash.txt   SHA256(anchor_receipt.txt)
- verify.ps1                Local verification script

## On-Chain Anchor

Ethereum Transaction:
0x67182fe5fc698d76437f2b7049d61494b15509cabe1888d52177ce554be7c1c6

The transaction calldata contains:

6ff0864ae0818a596550b0a52313c3c95038e23a270cf2a6e552646ff422f614

Which equals the contents of manifest_root.txt.

## Verification Steps

1. Clone repo
2. Run:

   powershell -ExecutionPolicy Bypass -File verify.ps1

3. Confirm:
   - Hash of hashes.txt equals manifest_root.txt
   - Hash of anchor_receipt.txt equals anchor_receipt_hash.txt
   - Transaction input equals manifest_root.txt

If all match, integrity is proven.

## Notes

This repository proves integrity and timestamp only.
Raw evidence remains offline.
