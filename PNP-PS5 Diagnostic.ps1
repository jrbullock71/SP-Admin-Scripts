# Connect to SharePoint
Connect-PnPOnline -Url "https://phgllc.sharepoint.com/sites/SDrive" -UseWebLogin

# List all folders in the document library
$libraryRoot = "Shared Documents"
$items = Get-PnPFolderItem -FolderSiteRelativeUrl $libraryRoot

# Display names and types
$items | Select-Object Name, FileSystemObjectType
