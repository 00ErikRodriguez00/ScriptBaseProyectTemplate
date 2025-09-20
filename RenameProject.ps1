Param(
    [string]$NewName = "MiNuevaSolucion"
)

$root = (Resolve-Path "..").Path
Write-Host "Renombrando la solución a: $NewName"

# 1️⃣ Renombrar carpetas que contengan Metrologia
Get-ChildItem -Path $root -Recurse -Directory | Where-Object { $_.Name -like "*Metrologia*" } | Sort-Object -Property FullName -Descending | ForEach-Object {
    $newFolderName = $_.Name -replace "Metrologia", $NewName
    $newFolderPath = Join-Path $_.Parent.FullName $newFolderName
    Write-Host "Renombrando carpeta $($_.FullName) → $newFolderPath"
    Rename-Item -Path $_.FullName -NewName $newFolderName
}

# 2️⃣ Renombrar todos los archivos que contengan Metrologia (cualquier extensión)
Get-ChildItem -Path $root -Recurse -File | Where-Object { $_.Name -like "*Metrologia*" } | ForEach-Object {
    $newFileName = $_.Name -replace "Metrologia", $NewName
    $newPath = Join-Path $_.DirectoryName $newFileName
    Write-Host "Renombrando archivo $($_.FullName) → $newPath"
    Rename-Item -Path $_.FullName -NewName $newFileName
}

# 3️⃣ Actualizar contenido de archivos importantes (.csproj, .sln, .cs, .config)
Get-ChildItem -Path $root -Recurse -Include *.csproj, *.cs, *.sln, *.config | ForEach-Object {
    (Get-Content $_.FullName) -replace "Metrologia", $NewName | Set-Content $_.FullName
}

Write-Host "Renombrado completado. La solución ya está lista."

