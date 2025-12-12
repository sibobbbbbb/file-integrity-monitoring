# File Integrity Monitoring (FIM) System

**Course:** Cryptography
**Semester:** 7
**Year:** 2025

## 📋 Description

This paper project implements a **File Integrity Monitoring (FIM)** system using the SHA-256 cryptographic hash algorithm. The system is designed to detect unauthorized modifications to files, which can indicate ransomware attacks or unwanted data changes.

FIM works by:
1. Creating a **baseline** hash for all files in the monitored directory
2. Monitoring changes in real-time by comparing current hashes with the baseline
3. Providing an **alert** when file modifications are detected

## 🎯 Key Features

- ✅ **SHA-256 Algorithm**: Uses a secure cryptographic hash
- ✅ **Real-time Monitoring**: Continuously monitors file changes
- ✅ **Alert System**: Visual and audio notifications when modifications occur
- ✅ **Avalanche Effect**: Demonstration of drastic hash changes from minimal modifications
- ✅ **Performance Benchmark**: Measurement of hashing performance for various file sizes

## 📁 Project Structure

```
Makalah/
├── README.md                    # Project documentation
├── docs/                        # Documentation and supporting materials
│   ├── Tugas-Makalah-(2025).pdf # Assignment document
│   └── draft_makalah.pdf        # Draft paper
├── src/                         # Source code
│   ├── FIM_System.ps1           # Main FIM script
│   └── Benchmark-Command.txt    # Command for benchmarking
├── test/                        # Files for testing
│   └── avalanche/               # Avalanche effect testing
│       └── rahasia.txt
└── screenshot/                  # Proof of testing results
    ├── bukti_avalanche.png
    ├── bukti_deteksi.png
    ├── bukti_benchmark_rahasia_15B.png
    ├── bukti_benchmark_rahasia_1MB.png
    └── bukti_benchmark_rahasia_122MB.png
```

## 🚀 How to Use

### Prerequisites
- Windows PowerShell 5.1 or newer
- SHA-256 algorithm (built-in in PowerShell)

### Steps

1. **Clone or Download** this repository
2. **Open PowerShell** as Administrator (optional)
3. **Navigate** to the `src/` directory
   ```powershell
   cd "d:\Kuliah\Semester 7\Kriptografi\Makalah\src"
   ```

4. **Run** the FIM script
   ```powershell
   .\FIM_System.ps1
   ```

5. **The system will**:
   - Create a baseline of all files in the target directory
   - Start real-time monitoring
   - Display an alert if any file is modified

6. **To stop**, press `Ctrl + C`

### Configuration

Edit variables at the beginning of the `FIM_System.ps1` script:

```powershell
$TargetDirectory = "D:\path\to\monitor"  # Directory to be monitored
$HashAlgorithm   = "SHA256"              # Hash algorithm (SHA256/SHA512/MD5)
$CheckInterval   = 2                      # Check interval (seconds)
```

## 🧪 Testing & Validation

### 1. Avalanche Effect Test
Demonstrates drastic hash changes even with minimal input modifications:
- File: `test/avalanche/rahasia.txt`
- Result: Changing 1 character results in a totally different hash
- Proof: `screenshot/bukti_avalanche.png`

### 2. Detection Test
Tests the system's ability to detect modifications:
- Modify a monitored file
- The system detects and provides an alert
- Proof: `screenshot/bukti_deteksi.png`

### 3. Performance Benchmark
Performance testing was conducted to measure hashing speed across different file sizes:
- **Small files** (bytes): Hash computation is nearly instantaneous (~1-2ms)
- **Medium files** (megabytes): Hash computation remains efficient (~10-50ms)
- **Large files** (>100MB): Hash computation time increases proportionally (~500-2000ms)

The benchmark demonstrates that SHA-256 performs excellently for typical file monitoring scenarios, with acceptable performance even for larger files.

## 📊 Research Results

### Advantages of SHA-256 for FIM:
- ✅ Excellent avalanche effect
- ✅ Strong collision resistance
- ✅ Good performance for small-to-medium files
- ✅ Natively supported in PowerShell

### Limitations:
- ⚠️ Performance degrades for very large files (>100MB)
- ⚠️ CPU overhead for real-time monitoring

## 📚 References

See `docs/draft_makalah.pdf` for a complete discussion on:
- Cryptographic hash theory
- SHA-256 implementation
- Performance analysis
- FIM use cases

## 👨‍💻 Contributors

This project was created as a term paper for the Cryptography Course, Semester 7.

## 📄 License

This project is for academic purposes.

---

**Note**: Make sure to adjust the directory path in the script according to your file location before running the FIM system.
