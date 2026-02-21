# az-steady

A lightweight wrapper and configuration guide for **AzCopy** designed to handle large file transfers on unstable or bandwidth-constrained networks.

| Parameter | Value | Description |
| :--- | :--- | :--- |
| **AZCOPY_CONCURRENCY_VALUE** | `4` | Reduces parallel threads to prevent router/firewall "flooding". |
| **--cap-mbps** | `40` | Limits speed to 40Mbps to ensure the connection doesn't drop. |
| **--block-size-mb** | `4` | Smaller chunks are easier to manage for unstable TLS handshakes. |
| **--check-length** | `false` | Skips extra overhead checks that often cause timeouts on slow starts. |

## Installation & Usage

### 🪟
1. `choco install azcopy` or download from [Microsoft](https://aka.ms/downloadazcopy-v10-windows).
2. Download `download.ps1`.
3. Run the script with your SAS URL and target path:
   ```powershell
   ./download.ps1 "YOUR_SAS_URL" "C:\path\to\destination\file.zip"

### 🍎/🐧
1. `brew install azcopy` or `curl -sSL -O https://packages.microsoft.com/config/<distribution>/<version>/packages-microsoft-prod.deb`
2. Download download.sh.
3. Give execution permissions: chmod +x download.sh.
4. Run:
   ```bash
   ./download.sh "YOUR_SAS_URL" "/path/to/destination/file.zip"
