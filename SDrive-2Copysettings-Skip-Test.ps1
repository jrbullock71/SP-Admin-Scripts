# Import ShareGate module
Import-Module Sharegate

# Define the CSV file path CXO-Batch1Testing 
$csvFile = "C:\Users\intelligis-sp\Documents\PS\Inputs\S-drive-2folder-T-W.csv"

# Import the CSV file
$table = Import-Csv $csvFile -Delimiter ","

# Define copy settings to only copy missed/new items
$copysettings = New-CopySettings -OnContentItemExists Skip

# Declare variables for destination site and list
Set-Variable -Name dstList

# Connect to the destination site
$dstSite = Connect-Site -Url "https://phgllc.sharepoint.com/sites/SDrive" -Browser -DisableSSO


# Get the destination list
$dstList = Get-List -Name "2. Active Investments" -Site $dstSite

# Create template WITHOUT permissions (correct approach)
$template = New-PropertyTemplate -AuthorsAndTimestamps


# Loop through each row in the CSV
foreach ($row in $table) {
    # Clear previous values of variables

    Clear-Variable -Name dstList -ErrorAction SilentlyContinue
    
    # Get the destination site and list
    $dstList = Get-List -Name "2. Active Investments" -Site $dstSite
    
    # Import documents from the source file path to the destination list
    $result = Import-Document -DestinationList $dstList -SourceFilePath $row.FilePath -Template $template -CopySettings $copysettings #-WaitForImportCompletion
    
    Write-Host "Successes: $($result.Successes)"
    Write-Host "Errors: $($result.Errors)"
    Write-Host "Warnings: $($result.Warnings)"
}

# Exit the script
exit