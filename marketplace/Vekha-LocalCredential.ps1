param(
  [Parameter(Mandatory)][ValidateSet('Set','Get','Remove')][string]$Action,
  [Parameter(Mandatory)][ValidatePattern('^[a-z][a-z0-9_-]{0,31}$')][string]$Reference
)

$ErrorActionPreference = 'Stop'
$credentialDirectory = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'Synapsea\Vekha\local-credentials'
$credentialPath = Join-Path $credentialDirectory ($Reference + '.dpapi')

function Protect-CredentialDirectory {
  $identity = [Security.Principal.WindowsIdentity]::GetCurrent().User
  $directoryAcl = [Security.AccessControl.DirectorySecurity]::new()
  $directoryAcl.SetAccessRuleProtection($true, $false)
  $directoryAcl.SetOwner($identity)
  $rule = [Security.AccessControl.FileSystemAccessRule]::new($identity, 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow')
  [void]$directoryAcl.AddAccessRule($rule)
  Set-Acl -LiteralPath $credentialDirectory -AclObject $directoryAcl
}

function Get-SecretText([Security.SecureString]$SecureValue) {
  $pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecureValue)
  try { return [Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer) }
  finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer) }
}

try {
  if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) { throw 'Windows DPAPI is required.' }
  switch ($Action) {
    'Set' {
      [void](New-Item -ItemType Directory -Path $credentialDirectory -Force)
      Protect-CredentialDirectory
      $secureValue = Read-Host 'Paste the Vekha API key for this client reference' -AsSecureString
      if ($secureValue.Length -lt 47) { throw 'Invalid key.' }
      $plainValue = Get-SecretText $secureValue
      if ($plainValue -cnotmatch '^vkh_[A-Za-z0-9_-]{43}$') { throw 'Invalid key.' }
      $encryptedValue = ConvertFrom-SecureString -SecureString $secureValue
      [IO.File]::WriteAllText($credentialPath, $encryptedValue, [Text.UTF8Encoding]::new($false))
      Write-Output "Saved protected Vekha credential for reference '$Reference'."
    }
    'Get' {
      if (-not [Console]::IsOutputRedirected) { throw 'Credential retrieval is available only to the stdio adapter.' }
      if (!(Test-Path -LiteralPath $credentialPath -PathType Leaf)) { throw 'Credential missing.' }
      Protect-CredentialDirectory
      $encryptedValue = [IO.File]::ReadAllText($credentialPath, [Text.Encoding]::UTF8)
      $secureValue = ConvertTo-SecureString -String $encryptedValue
      $plainValue = Get-SecretText $secureValue
      if ($plainValue -cnotmatch '^vkh_[A-Za-z0-9_-]{43}$') { throw 'Invalid key.' }
      [Console]::Out.WriteLine($plainValue)
    }
    'Remove' {
      if (Test-Path -LiteralPath $credentialPath -PathType Leaf) {
        Protect-CredentialDirectory
        Remove-Item -LiteralPath $credentialPath -Force
      }
      Write-Output "Removed protected Vekha credential for reference '$Reference'."
    }
  }
} catch {
  [Console]::Error.WriteLine('Vekha credential operation failed. Check the action and reference.')
  exit 1
} finally {
  $plainValue = $null
  $secureValue = $null
  $encryptedValue = $null
}
