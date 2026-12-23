# Quando o usuário é criado, mas o onedrive não
# Significa que o site pessoal não foi criado no processo
# Você vai precisar do powershell 5.1 e do script abaixo

Install-Module -Name Microsoft.Online.SharePoint.PowerShell -Scope CurrentUser

Connect-SPOService `
    -Url https://EMPRESA-admin.sharepoint.com `
    -UseSystemBrowser $true

$Usuario = "contar@empresa.com.br"

Request-SPOPersonalSite -UserEmails $Usuario

Get-SPOSite -IncludePersonalSite $true -Limit All `
    -Filter "Owner -like '$Usuario'" |
    Where-Object { $_.Url -like "*/personal/*" } |
    Select-Object Url, Owner, Status, LockState, StorageQuota |
    Format-List
