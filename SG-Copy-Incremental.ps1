# Import ShareGate module
Import-Module Sharegate

# Define the CSV file path CXO-Batch1Testing 
$csvFile = "C:\Users\intelligis-sp\Documents\PS\Inputs\S-Dir-Folders-Batch11.csv"

# Import the CSV file
$table = Import-Csv $csvFile -Delimiter ","

# Define copy settings to only copy missed/new items
$copysettings = New-CopySettings -OnContentItemExists IncrementalUpdate

# Declare variables for destination site and list
Set-Variable -Name dstSite, dstList

# Connect to the destination site
$dstSite = Connect-Site -Url "https://phgllc.sharepoint.com/sites/SDrive" -Browser -DisableSSO

# Get the destination list
$dstList = Get-List -Name "Documents" -Site $dstSite

# Create template WITHOUT permissions (correct approach)
$template = New-PropertyTemplate -AuthorsAndTimestamps -IncludeHiddenItems -NoCustomPermissions


# Loop through each row in the CSV
foreach ($row in $table) {
    # Clear previous values of variables
    Clear-Variable -Name dstList -ErrorAction SilentlyContinue
    
    # Get the destination list
    $dstList = Get-List -Name "Documents" -Site $dstSite
    
    # Import documents from the source file path to the destination list
    $result = Import-Document -DestinationList $dstList -SourceFilePath $row.FilePath -Template $template -CopySettings $copysettings -TaskName $row.FilePath
    
    Write-Host "Task completed: $($row.FilePath)"
    Write-Host "Successes: $($result.Successes)"
    Write-Host "Errors: $($result.Errors)"
    Write-Host "Warnings: $($result.Warnings)"
}

# Exit the script
exit