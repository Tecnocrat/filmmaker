param(
    [Parameter(Mandatory=$true)]
    [string]$VideoPath
)

$baseName = [System.IO.Path]::GetFileNameWithoutExtension($VideoPath)
$outDir = "assets\keyframes"

ffmpeg -y -i $VideoPath -vframes 1 "$outDir\${baseName}_first.png"
ffmpeg -y -sseof -0.1 -i $VideoPath -update 1 -q:v 1 "$outDir\${baseName}_last.png"

Write-Host "Fotogramas extraídos en $outDir para $baseName" -ForegroundColor Green
