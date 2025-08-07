# setup.ps1

# Vérifier si Chocolatey est installé, sinon l'installer
if (!(Get-Command choco -ErrorAction SilentlyContinue)) {
    Write-Output "Installation de Chocolatey..."
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    iex ((New-Object System.Net.WebClient).DownloadString('https://chocolatey.org/install.ps1'))
} else {
    Write-Output "Chocolatey déjà installé."
}

# Installer 7zip
Write-Output "Installation de 7zip..."
choco install 7zip -y

# Nettoyer fichiers temporaires
Write-Output "Nettoyage des fichiers temporaires..."
Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue

# Vérifier les mises à jour Windows
Write-Output "Vérification des mises à jour Windows..."
Install-Module PSWindowsUpdate -Force -Scope CurrentUser -AllowClobber
Import-Module PSWindowsUpdate
Get-WindowsUpdate -AcceptAll -Install -AutoReboot

# Créer un point de restauration système
Write-Output "Création d'un point de restauration système..."
Checkpoint-Computer -Description "AvantSetupAutomator" -RestorePointType "MODIFY_SETTINGS"

Write-Output "Script terminé."
