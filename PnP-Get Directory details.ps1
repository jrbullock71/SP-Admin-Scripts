# Set the path of the directory you want to scan
$directoryPath = "\\phgcxo.file.core.windows.net\cxo"  # Change this to your target directory

# Set the path for the output CSV file
$outputCsvPath = "C:\Users\intelligis-sp\Documents\PS\Outputs\XDrive-Directory-Details.csv"  # Change this to your desired output file path

# Get all top-level folders and display them in a table format
Get-ChildItem -Path $directoryPath -Directory | 
Select-Object FullName| 
Export-Csv -Path $outputCsvPath -NoTypeInformation

# Display a message indicating the CSV file has been created
Write-Host "CSV file has been created at $outputCsvPath"
