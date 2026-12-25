Write-Host "=== VERIFICACION DE IMPRESION ==="
Get-Service -Name Spooler

Write-Host "`n=== ARCHIVOS EN COLA (PRINTERS) ==="
(Get-ChildItem "C:\Windows\System32\spool\PRINTERS").Count

Write-Host "`n=== ESPACIO LIBRE EN DISCO C: ==="
Get-PSDrive C
