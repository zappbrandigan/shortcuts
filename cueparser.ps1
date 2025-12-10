$currentDirectory = $pwd
$scriptName = ( Get-Item $PSCommandPath ).Basename
$scriptDirectory = Join-Path $home "scripts" $scriptName

if (Test-Path $scriptDirectory) {
    Set-Location -Path $scriptDirectory
} else {
    Write-Host "Not found."
    exit 1
}
poetry run engine $args

Set-Location -Path $currentDirectory
