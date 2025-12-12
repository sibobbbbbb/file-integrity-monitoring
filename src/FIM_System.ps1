$TargetDirectory = "D:\Kuliah\Semester 7\Kriptografi\Makalah\test\avalanche" 
$HashAlgorithm   = "SHA256"
$CheckInterval   = 2

$BaselineDB = @{}

function Get-HashFile {
    param (
        [string]$FilePath
    )
    try {
        $result = Get-FileHash -Path $FilePath -Algorithm $HashAlgorithm -ErrorAction Stop
        return $result.Hash
    }
    catch {
        return $null
    }
}

function Show-Alert {
    param ( 
        [string]$NamaFile,
        [string]$HashLama,
        [string]$HashBaru
    )
    [console]::Beep(1000, 500) 
    
    Write-Host "`n[!!!] PERINGATAN KEAMANAN: MODIFIKASI TERDETEKSI!" -ForegroundColor Red -BackgroundColor Black
    Write-Host "       Waktu     : $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Red
    Write-Host "       File      : $NamaFile" -ForegroundColor Red
    Write-Host "       Hash Asli : $HashLama" -ForegroundColor Gray
    Write-Host "       Hash Baru : $HashBaru" -ForegroundColor White
    Write-Host "       Status    : INTEGRITAS TERLANGGAR (Potensi Ransomware)" -ForegroundColor Yellow
    Write-Host "---------------------------------------------------------------"
}

Clear-Host
Write-Host "=== SISTEM DETEKSI INTEGRITAS BERKAS (FIM) ===" -ForegroundColor Cyan
Write-Host "Target Monitoring : $TargetDirectory" -ForegroundColor Gray
Write-Host "Algoritma Hash    : $HashAlgorithm" -ForegroundColor Gray
Write-Host "`nMemulai proses Baselining..." -ForegroundColor Yellow

if (-not (Test-Path $TargetDirectory)) {
    Write-Host "Error: Direktori target tidak ditemukan. Buat dulu foldernya!" -ForegroundColor Red
    exit
}

$files = Get-ChildItem -Path $TargetDirectory -Recurse -File
foreach ($f in $files) {
    $hash = Get-HashFile -FilePath $f.FullName
    if ($hash) {
        $BaselineDB[$f.FullName] = $hash
        Write-Host " [+] Baseline OK: $($f.Name)" -ForegroundColor Green
    }
}

Write-Host "Baseline selesai. Total $($BaselineDB.Count) berkas terpantau." -ForegroundColor Cyan
Write-Host "Sistem masuk ke mode Monitoring dalam 3 detik..."
Start-Sleep -Seconds 3

Clear-Host
Write-Host "=== MONITORING AKTIF (Tekan Ctrl+C untuk stop) ===" -ForegroundColor Green

while ($true) {
    $currentFiles = Get-ChildItem -Path $TargetDirectory -Recurse -File
    
    foreach ($f in $currentFiles) {
        $currentHash = Get-HashFile -FilePath $f.FullName
        
        if (-not $currentHash) { continue }

        if ($BaselineDB.ContainsKey($f.FullName)) {
            $storedHash = $BaselineDB[$f.FullName]
            
            if ($currentHash -ne $storedHash) {
                Show-Alert -NamaFile $f.Name -HashLama $storedHash -HashBaru $currentHash
                
            }
        }
        else {
            
            Write-Host "[INFO] File Baru Terdeteksi: $($f.Name)" -ForegroundColor Cyan
            $BaselineDB[$f.FullName] = $currentHash
        }
    }

    Start-Sleep -Seconds $CheckInterval
}