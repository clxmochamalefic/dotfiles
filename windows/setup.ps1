#!/usr/bin/env pwsh

# TODO: DRYRUNに対応させたい

# 変数定義 (警告文書に出すために一度ここに全部定義しておく)
#   現在時刻 (yyyyMMddHHmmss)
$now = Get-Date -Format "yyyyMMddHHmmss"
#   pwshのプロファイルのディレクトリパス
$profilePath = "$Home\Documents\PowerShell"
#   スタートアップのディレクトリパス
$startupPath = "$HOME\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup"
#   reposのパス
$repositoryPath = "${HOME}\repos"

#   `.cache` のディレクトリパス
$dotcachePath = Join-Path $HOME ".cache"
if ([System.IO.Directory]::Exists($dotcachePath) -eq $false)
{
  # ない場合は作る
  New-Item $dotcachePath -ItemType Directory
}

#   dotfilesのディレクトリパス
$dotfilesPath = "${repositoryPath}\dotfiles"
if ([System.IO.Directory]::Exists($dotfilesPath) -eq $false)
{
  # 上述のパスに存在しない場合は普段使っているほかのやつを使う
  $dotfilesPath = "${repositoryPath}\cocoalix\dotfiles"
}

$windowsPreferencePath = "${dotfilesPath}\windows"

#  pwshの設定のディレクトリパス
$pwshPreferencePath = "${windowsPreferencePath}\pwsh\preference"
#   pwshのプロファイルのファイルパス
$pwshDefaultProfileFilePath = $Profile
#   wslの設定のファイルパス
$wslconfigPath = "$Home\.wslconfig"
#   wslの設定のバックアップファイルパス
$wslconfigOldPath = "$Home\.wslconfig.${now}.old"
#   wsl g の設定のファイルパス
$wslgconfigPath = "$Home\.wslgconfig"
#   wsl g の設定のバックアップファイルパス
$wslgconfigOldPath = "$Home\.wslgconfig.${now}.old"

#   oh-my-poshのファイルパス
$omprcFileName  = ".omprc.ps1"
$omprcPath      = Join-Path $env:USERPROFILE $omprcFileName


#   powershellの環境変数などを配置するファイル
#           (git非管理/Microsoft.PowerShell_profile.ps1を汚したくないので作成)
$pwshrcPath = "${HOME}/.pwshrc.ps1"

$currentEnvStartup  = [Environment]::GetEnvironmentVariable('Startup', 'USER')
$currentEnvDotfiles = [Environment]::GetEnvironmentVariable('DOTFILES', 'USER')
$currentEnvPwshconf = [Environment]::GetEnvironmentVariable('PWSHCONF', 'USER')
$currentOmprcPath   = [Environment]::GetEnvironmentVariable('OMPRC', 'USER')

Write-Output ""
Write-Output "### initialize windows environment preference ###"
Write-Output ""

Write-Output "----------"
Write-Output ""
Write-Output "                            CAUTION / 警告"
Write-Output "                         --------------------"
Write-Output "                  THIS SCRIPT HAS ANY BROKABLE ACTION"
Write-Output "                  このスクリプトは破壊的変更を含みます"
Write-Output ""
Write-Output "  1. your current ALL profile is move to backup, but current is overwrite"
Write-Output "     現在の全てのプロファイルはバックアップされますが"
Write-Output "     その後現在のファイルはすべて上書きされます"
Write-Output "     1. pwsh default profile      : ~/Documents/Microsoft.PowerShell_profile.ps1"
Write-Output "     2. pwsh rc(run-command) file : ~/.pwshrc.ps1"
Write-Output "     3. wslconfigs                : ~/.wslconfig, ~/.wslgconfig"
Write-Output ""
Write-Output "  2. your current below ENV-VARs are overwrite, there is not backup"
Write-Output "     下記のいくつかの環境変数の内容が上書きされます"
Write-Output "     それらはバックアップされません"
Write-Output "     1. Startup"
Write-Output "        before: ${currentEnvStartup}"
Write-Output "         after: ${startupPath}"
Write-Output "     2. DOTFILES"
Write-Output "        before: ${currentEnvDotfiles}"
Write-Output "         after: ${dotfilesPath}"
Write-Output "     3. PWSHCONF"
Write-Output "        before: ${currentEnvPwshconf}"
Write-Output "         after: ${pwshPreferencePath}"
Write-Output "     3. PWSHCONF"
Write-Output "        before: ${currentEnvPwshconf}"
Write-Output "         after: ${pwshPreferencePath}"
Write-Output "     4. OMPRC"
Write-Output "        before: ${$currentOmprcPath}"
Write-Output "         after: ${omprcPath}"
Write-Output ""
Write-Output "----------"

$key = Read-Host "COULD YOU CONTINUE? [y/N]"
if ($key -ne "y")
{
  Write-Output "  ABORTED"
  exit
}

Write-Output ""
Write-Output "I will start the following actions."

Write-Output ""
Write-Output 'COPY profiles'

# copy pwsh preference
Write-Output ""
Write-Output '  MAKE LINK pwsh profile'
if ([System.IO.Directory]::Exists($profilePath) -eq $false)
{
  Write-Output '    MAKE profile path'
  New-Item -Path $profilePath -ItemType Directory
}

# pwsh のデフォルトプロファイル がすでに存在する場合はバックアップを作成する
if (Test-Path $pwshDefaultProfileFilePath)
{
  $oldPath = "${pwshDefaultProfileFilePath}.${now}.old"
  Write-Output "    CREATE backup"
  Write-Output "      RENAME $pwshDefaultProfileFilePath => $oldPath"
  Rename-Item $pwshDefaultProfileFilePath $oldPath
}
# ~/.pwshrc.ps1 がすでに存在する場合はバックアップを作成する
if (Test-Path $pwshrcPath)
{
  $oldPath = "${pwshrcPath}.${now}.old"
  Write-Output "    CREATE backup"
  Write-Output "      RENAME $pwshrcPath => $oldPath"
  Rename-Item $pwshrcPath $oldPath
}

if (Test-Path $pwshPreferencePath)
{
  Write-Output "    WRITE preference to: ${pwshPreferencePath}"

  # このリポジトリに存在するcommon_profile.ps1を参照する記述に置き換える
  Set-Content -Path $pwshDefaultProfileFilePath -Value ". ${pwshPreferencePath}\common_profile.ps1"
  Add-Content -Path $pwshDefaultProfileFilePath -Value ""
  Add-Content -Path $pwshDefaultProfileFilePath -Value "# read personal environment"
  Add-Content -Path $pwshDefaultProfileFilePath -Value ". $pwshrcPath"

  # 環境変数を書き込むためのプロファイルを作成する
  Set-Content -Path $pwshrcPath -Value "#!/usr/bin/env pwsh"
  Add-Content -Path $pwshrcPath -Value "# THIS IS .PWSHRC"
  Add-Content -Path $pwshrcPath -Value ""
  Add-Content -Path $pwshrcPath -Value '# e.g. $rcenvs = @("~/.local/bin", "~/bin", ...)'
  Add-Content -Path $pwshrcPath -Value '$rcenvs = @('
  Add-Content -Path $pwshrcPath -Value ')'
  Add-Content -Path $pwshrcPath -Value ''
  Add-Content -Path $pwshrcPath -Value '# make PATH string for pwsh profile'
  Add-Content -Path $pwshrcPath -Value '$rcenvstr = $rcenvs -join ";"'
  Add-Content -Path $pwshrcPath -Value '$env:PATH = "$rcenvstr;$env:PATH"'

  if (gcm mise -ErrorAction SilentlyContinue)
  {
    # `mise-en-place` がインストールされている場合は `mise activate` を追記する
    Add-Content -Path $pwshrcPath -Value ''
    Add-Content -Path $pwshrcPath -Value '# mise activate / use mise installed runtime into lsp'
    Add-Content -Path $pwshrcPath -Value '(&mise activate pwsh) | Out-String | Invoke-Expression'
  }
}
else
{
  Write-Output "    preference path not found: ${pwshPreferencePath}"
}

# ~/.wslconfig
Write-Output ""
Write-Output '  COPY .wslconfig'

Write-Output "    RENAME .wslconfig => .wslconfig.${now}.old"
if (Test-Path $wslconfigPath)
{
  Write-Output '    RENAME current old config to .old'
  Copy-Item $wslconfigPath $wslconfigOldPath
}
Get-Content "${windowsPreferencePath}\.wslconfig" > $wslconfigPath

Write-Output "    RENAME .wslgconfig => .wslgconfig.${now}.old"
if (Test-Path $wslgconfigPath)
{
  Write-Output '    RENAME current old config to .old'
  Copy-Item $wslgconfigPath $wslgconfigOldPath
}
Get-Content "${windowsPreferencePath}\.wslgconfig" > $wslgconfigPath

# add environment variable
Write-Output ""
Write-Output 'ADD environment variable'
# start-up
[Environment]::SetEnvironmentVariable('Startup', $startupPath, 'USER')
[Environment]::SetEnvironmentVariable('DOTFILES', $dotfilesPath, 'USER')
[Environment]::SetEnvironmentVariable('PWSHCONF', $pwshPreferencePath, 'USER')


# oh-my-posh preferences
#   make backup
if ([System.IO.Directory]::Exists($omprcPath) -eq $true)
{
    $omprcOldPath = "${dotcachePath}.${omprcFileName}.${now}.old"
    Copy-Item $omprcPath $omprcOldPath
}

#   make environment
[Environment]::SetEnvironmentVariable('OMPRC', $omprcPath, 'USER')
oh-my-posh init pwsh --config "$env:PWSHCONF\mytheme.omp.yaml" --print > $omprcPath

#   make reference to `.pwshrc.ps1`
Add-Content -Path $pwshrcPath -Value ""
Add-Content -Path $pwshrcPath -Value "# load: ~/.omprc.ps1"
Add-Content -Path $pwshrcPath -Value '. $env:omprc'

# install posh-git (show git branch on prompt)
Write-Output ""
Write-Output 'INSTALL module'

Write-Output '  posh-git'
Install-Module posh-git

Write-Output '  PsIni'
Install-Module PsIni

# reload profile
Write-Output ""
Write-Output 'RELOAD profile'
. $PROFILE


Write-Output ""
Write-Output '### SCRIPT FINISHED ###'
