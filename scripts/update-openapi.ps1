# Refreshes the OpenAPI snapshots in openapi/ from the live API.
# The snapshots are kept verbatim; all documentation changes live in openapi/overlays/.
# Run from the repository root, then check the diff and run `mint validate`.

$ErrorActionPreference = 'Stop'

$specs = @{
    'auth-api'    = 'https://api.xente.co/swagger/docs/1.0/auth-api'
    'core-api'    = 'https://api.xente.co/swagger/docs/1.0/core-api'
    'catalog-api' = 'https://api.xente.co/swagger/docs/3.1/catalog'
}

foreach ($name in $specs.Keys) {
    $out = Join-Path $PSScriptRoot "..\openapi\$name.json"
    Write-Host "Downloading $name"
    $spec = Invoke-RestMethod -Uri $specs[$name]
    $spec | ConvertTo-Json -Depth 100 | Set-Content -Path $out -Encoding utf8
}

Write-Host 'Done. Review the changes with: git diff openapi/'
