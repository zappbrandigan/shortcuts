Get-Item | ForEach-Object {
    if ($_.Name.Length -ge 16) {
        $newName = $_.Name.Substring($_.Name.Length - 16)
        Rename-Item -LiteraLPath $_.FullName -NewName $newName
    }
}