$OUT = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "=== FILE HASH CHECK ==="
Get-ChildItem $OUT -Filter *.txt |
Where-Object { $_.Name -notin @("hashes.txt","anchor_receipt.txt","anchor_receipt_hash.txt") } |
Get-FileHash -Algorithm SHA256 |
Format-Table -AutoSize

Write-Host "`n=== MANIFEST ROOT ==="
Get-FileHash "$OUT\hashes.txt" -Algorithm SHA256

Write-Host "`n=== RECEIPT HASH ==="
Get-FileHash "$OUT\anchor_receipt.txt" -Algorithm SHA256
