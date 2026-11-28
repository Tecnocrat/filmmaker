$listFile = "renders\concat_list.txt"
$clips = Get-ChildItem -Path "assets\normalized\*.mp4" | Sort-Object Name

if ($clips.Count -eq 0) {
    Write-Host "No hay clips en assets\normalized\" -ForegroundColor Yellow
    exit
}

$clips | ForEach-Object { "file '../assets/normalized/$($_.Name)'" } | Set-Content -Path $listFile -Encoding ASCII

ffmpeg -y -f concat -safe 0 -i $listFile -c copy "renders\preview_roughcut.mp4"
Remove-Item $listFile

Write-Host "Borrador generado en renders\preview_roughcut.mp4" -ForegroundColor Green
