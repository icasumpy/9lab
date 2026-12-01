param(
    [Parameter(Mandatory = $true)]
    [string]$ApiKey,

    [string]$DeviceId = 'R5CRB26BKRA'
)

Set-Location $PSScriptRoot

$ApiKey = $ApiKey.Trim()
if ($ApiKey.Length -eq 0) {
    throw 'API key không được để trống.'
}

flutter pub get
if ($LASTEXITCODE -ne 0) {
    throw 'flutter pub get thất bại.'
}

flutter run "-d" $DeviceId "--dart-define=OPENWEATHER_API_KEY=$ApiKey"
