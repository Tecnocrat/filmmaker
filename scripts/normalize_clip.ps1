param(
    [Parameter(Mandatory=$true)]
    [string]$VideoPath
)

$baseName = [System.IO.Path]::GetFileNameWithoutExtension($VideoPath)
$outPath = "assets\normalized\${baseName}_norm.mp4"

ffmpeg -y -i $VideoPath 
    -vf "scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:(ow-iw)/2:(oh-ih)/2,fps=24" 
    -c:v libx264 -pix_fmt yuv420p -crf 18 
    -c:a aac -ar 48000 -ac 2 -b:a 192k 
    $outPath

Write-Host "Clip normalizado guardado en: $outPath" -ForegroundColor Green
