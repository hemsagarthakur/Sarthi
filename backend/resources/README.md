# Authentication security resources

`compromised-password-sha256.txt` contains only lowercase SHA-256 hashes used
for local exact-match password screening. The entries were derived on
27/11/2026 from the long-password entries in SecLists'
`100k-most-used-passwords-NCSC.txt`. Shorter common passwords are already
rejected by Sarthi's 15-character minimum.

Source: <https://github.com/danielmiessler/SecLists/blob/master/Passwords/Common-Credentials/100k-most-used-passwords-NCSC.txt>

The hash list is a local development baseline, not a substitute for a maintained
production compromised-password service or regularly refreshed full blocklist.
Plaintext passwords and request values must never be added to this directory or
logged while checking it.
