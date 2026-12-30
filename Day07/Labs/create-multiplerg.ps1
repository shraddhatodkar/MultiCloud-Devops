# Day-07: Create Multiple Azure Resource Groups

# CSV File Path
$CsvPath = Join-Path $PSScriptRoot "ResourceGrp.csv"
# Check CSV File
if (-not (Test-Path $CsvPath)) {
    Write-Host "CSV file not found!" -ForegroundColor Red
    exit 1
}

# Check Azure Login
Write-Host "Checking Azure Login..."

az account show --output none

if ($LASTEXITCODE -ne 0) {
    Write-Host "Please login to Azure first."
    az login
    if ($LASTEXITCODE -ne 0) {
        exit 1
    }
}

# Import CSV Data
$ResourceGroups = Import-Csv -Path $CsvPath

# Create Multiple Resource Groups
foreach ($RG in $ResourceGroups) {

    Write-Host "Creating Resource Group: $($RG.ResourceGroupName)"

    az group create `
        --name "$($RG.ResourceGroupName)" `
        --location "$($RG.Location)" `
        --tags "Owner=$($RG.Owner)" "Environment=$($RG.Environment)" `
        --output table

    if ($LASTEXITCODE -eq 0) {
        Write-Host "Successfully created: $($RG.ResourceGroupName)" -ForegroundColor Green
    }
    else {
        Write-Host "Failed to create: $($RG.ResourceGroupName)" -ForegroundColor Red
    }
}

Write-Host "Resource Group creation process completed."
