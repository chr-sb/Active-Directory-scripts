$USERS_path = Join-Path $PSScriptRoot "names_test.txt"
$USERS = Get-Content $USERS_path
$secpass =  ConvertTo-SecureString "Passw0rd" -AsPlainText -Force

foreach ($full_name in $USERS) {
    
    $first = ($full_name -split '\s')[0]
    $last = ($full_name -split '\s')[1]
    $id_name = "$($first[0])$last".ToLower()
    Write-Output "Adding $id_name to _USERSTEST"

    New-ADUser -Name $id_name `
               -SamAccountName $id_name `
               -DisplayName $id_name `
               -GivenName $first `
               -SurName $last `
               -UserPrincipalName "$id_name@mydomain.com" `
               -AccountPassword $secpass `
               -Path "ou=_TESTUSERS, $(([ADSI]`"").distinguishedName)" `
               -Enabled:$true

}