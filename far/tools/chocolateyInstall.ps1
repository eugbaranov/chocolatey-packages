$ErrorActionPreference = 'Stop';

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'msi'
    url            = 'https://www.farmanager.com/files/Far30b6767.x86.20261218.msi'
    url64bit       = 'https://www.farmanager.com/files/Far30b6767.x64.20261218.msi'
    softwareName   = 'Far Manager*'
    checksum       = 'a23db814c8c2bae84cca562bbc241477f7969ead9d060873c7c0f0d5921dfbed'
    checksumType   = 'sha256'
    checksum64     = '8a061e31f218d138284bf539dd5075b258e979ed8696a119433c0cf1205220ae'
    checksumType64 = 'sha256'
    silentArgs     = '/qn /norestart'
    validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
