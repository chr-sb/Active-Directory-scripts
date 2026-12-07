# VM Client lags and freezes due to amount of users
# Script used to delete -Count n amount of random users within each department (excluding Managers)

$departments = Get-ADOrganizationalUnit -Filter * -SearchBase "OU=_USERS,DC=mydomain,DC=com" -SearchScope OneLevel
$user_count = 1000

foreach ($dept in $departments) {
    $users = @(Get-ADUser -Filter * -SearchBase $dept.DistinguishedName)
    $max = $users.Count - 1
    $indices_to_delete = 10..$max | Get-Random -Count 50 | Sort-Object -Descending
    
    foreach ($index in $indices_to_delete) {
        $user_to_remove = Get-ADUser -Identity $users[$index]
        Write-Output "Removing $($user_to_remove.SamAccountName) at index $index"
        Remove-ADUser -Identity $users[$index] -Confirm:$false
        $user_count -= 1
    }
}

Write-Output $user_count