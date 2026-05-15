#Alterar thema do windows

$RegPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
$current = Get-ItemProperty -Path $RegPath -Name "AppsUseLightTheme"
$newValue = if ($current.AppsUseLightTheme -eq 1) { 0 } else { 1 }

# Define 0 (Escuro) ou 1 (Claro) tanto para apps quanto para o sistema
Set-ItemProperty -Path $RegPath -Name "AppsUseLightTheme" -Value $newValue
Set-ItemProperty -Path $RegPath -Name "SystemUsesLightTheme" -Value $newValue

# Reinicia o Explorer para aplicar a mudança
Stop-Process -Name "explorer" -Force
