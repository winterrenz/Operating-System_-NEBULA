Write-Host "Assembling boot.asm..." -ForegroundColor Yellow
$nasmBoot = nasm -f bin boot.asm -o boot.bin 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to assemble boot.asm:`n$nasmBoot"
    exit 1
}

if (-not (Test-Path "boot.bin")) {
    Write-Error "boot.bin was not created. Cannot continue."
    exit 1
}

Write-Host "Assembling kernel.asm..." -ForegroundColor Yellow
$nasmKernel = nasm -f bin kernel.asm -o kernel.bin 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to assemble kernel.asm:`n$nasmKernel"
    exit 1
}

if (-not (Test-Path "kernel.bin")) {
    Write-Error "kernel.bin was not created. Cannot continue."
    exit 1
}

# Kernel size
$ksize = (Get-Item kernel.bin).Length
Write-Host "Kernel size: $ksize bytes"

# Sectors
$kernel_sectors = [math]::Ceiling($ksize / 512)

# Create 1.44MB floppy image
$img = New-Object byte[] (2880*512)

# Copy bootloader (must be exactly 512 bytes)
[Array]::Copy([IO.File]::ReadAllBytes("boot.bin"), 0, $img, 0, 512)

# Copy kernel after bootloader
[Array]::Copy([IO.File]::ReadAllBytes("kernel.bin"), 0, $img, 512, $ksize)

# Write disk image
[IO.File]::WriteAllBytes("os.img", $img)

Write-Host "`nNEBULA OS built successfully!" -ForegroundColor Cyan
Write-Host "Kernel sectors: $kernel_sectors" -ForegroundColor Cyan
Write-Host "Run: .\run.bat`n" -ForegroundColor Green
