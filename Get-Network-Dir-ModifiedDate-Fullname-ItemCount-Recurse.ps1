$directory = '\\phgssc.file.core.windows.net\stonehillstrategiccapital\1. Acquisitions & Developments'
$outputFile = 'C:\Users\intelligis-sp\Documents\PS\Outputs\RDrive-Fldr1-Acquistions-counts.csv'

# Get the list of folders and their recursive item counts
$folders = Get-ChildItem -Directory $directory | Select-Object `
    LastWriteTimeUtc, 
    @{Name='ItemCount';Expression={(Get-ChildItem -Path $_.FullName -Recurse -File | Measure-Object).Count}}, 
    FullName

# Export the results to a CSV file
$folders | Export-Csv -Path $outputFile -NoTypeInformation
