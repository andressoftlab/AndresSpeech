[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$InstallerPath
)

$ErrorActionPreference = 'Stop'
$expectedBytes = 1773801926L
$expectedHash = '96d6d564be4a08275e481200b971800b9f4c64fd994f4458c0a3ef07b27c545d'
$installer = Get-Item -LiteralPath $InstallerPath
if ($installer.PSIsContainer) {
    throw 'La ruta debe identificar el archivo EXE.'
}
if ($installer.Length -ne $expectedBytes) {
    throw "Tamano inesperado: $($installer.Length) bytes. No ejecutar; solicitar revision."
}
$actualHash = (Get-FileHash -LiteralPath $installer.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
if ($actualHash -ne $expectedHash) {
    throw 'SHA-256 diferente del esperado. No ejecutar; solicitar revision.'
}
$signature = Get-AuthenticodeSignature -LiteralPath $installer.FullName
[pscustomobject]@{
    File = $installer.Name
    Bytes = $installer.Length
    SHA256 = $actualHash
    IntegrityMatches = $true
    SignatureStatus = $signature.Status.ToString()
    Note = 'Integridad coincidente. No acredita ausencia de malware ni autorizacion de TI. No se ha instalado nada.'
}
