$targetPath = Get-Location

Get-ChildItem -Path $targetPath -File | Where-Object { $_.BaseName.Length -gt 60 } | Select-Object -ExpandProperty Name
