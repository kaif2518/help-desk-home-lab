# Backs up the osTicket files and database from XAMPP
$dest = "$HOME\Documents\osticket-backup\$(Get-Date -Format 'yyyy-MM-dd_HHmm')"
New-Item -ItemType Directory -Path $dest -Force | Out-Null

Copy-Item "C:\xampp\htdocs\osticket" "$dest\files" -Recurse
& "C:\xampp\mysql\bin\mysqldump.exe" -u root --result-file="$dest\osticket.sql" osticket

if ($LASTEXITCODE -eq 0) { Write-Host "Backup saved to $dest" }
else { Write-Host "Database backup failed. Check that MySQL is running." }