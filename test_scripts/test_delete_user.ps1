$USERS_path = Join-Path $PSScriptRoot "names_test.txt"
$USERS = Get-Content $USERS_path

foreach ($full_name in $USERS) {
    
    $first = ($full_name -split '\s')[0].ToLower()[0]
    $last = ($full_name -split '\s')[1].ToLower()
    $id_name = "$first$last"

    Get-ADUser -Filter "SamAccountName -eq '$id_name'" -SearchBase "ou=_TESTUSERS, $(([ADSI]`"").distinguishedName)" | Remove-ADUser

}