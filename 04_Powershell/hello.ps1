#My first powershell script
#Set the location
# Set-Location 04_Powershell #location can be changed as a working dir

Write-Output "Hello, Powershell!"
Get-Date

#class activity
$computer = $env:COMPUTERNAME
$checkedAt = Get-Date
Write-Output "Checking $computer at $checkedAt"


#class activity 2
Get-Process | Where-Object{$_.CPU -gt 10} | Select-Object ProcessName, Id, CPU

#export cmd
Get-Process | Select-Object -Property ProcessName, Id, CPU | Export-Csv -Path .\process.csv -NoTypeInformation