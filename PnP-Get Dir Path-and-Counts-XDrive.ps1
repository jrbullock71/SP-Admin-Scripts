$basePath = '\\?\UNC\phgssc.file.core.windows.net\stonehillstrategiccapital'

Get-ChildItem -Directory $basePath | ForEach-Object {
    $folderPath = $_.FullName
    $childCount = (Get-ChildItem -Path $folderPath -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object).Count
    [PSCustomObject]@{
        FolderPath = $folderPath
        ChildItemCount = $childCount
    }
} | Export-Csv -Path 'C:\Users\intelligis-sp\Documents\PS\Outputs\RDrive-Paths-and-counts-2.csv' -NoTypeInformation
