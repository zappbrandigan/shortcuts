$targetPath = Get-Location

Get-ChildItem -Path $targetPath -Directory | ForEach-Object {
 $count = (Get-ChildItem $_.FullName -File | Measure-Object).count
 [PSCustomObject]@{
  ThatThang = $_.Name
  HasThisMany = $count
 }
}