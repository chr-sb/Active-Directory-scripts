# Given 1000 users in one Organization Unit,
# separates and places users into random batches of 125 until all users are in an OU

$users = Get-ADUser -Filter * -SearchBase "OU=_USERS,DC=mydomain,DC=com"
$batchSize = 125
$departmentOUs = @(
    "OU=IT,OU=_USERS,DC=mydomain,DC=com",
    "OU=HR,OU=_USERS,DC=mydomain,DC=com",
    "OU=Finance,OU=_USERS,DC=mydomain,DC=com",
    "OU=Engineering,OU=_USERS,DC=mydomain,DC=com",
    "OU=Sales,OU=_USERS,DC=mydomain,DC=com"
    "OU=Products,OU=_USERS,DC=mydomain,DC=com",
    "OU=Marketing,OU=_USERS,DC=mydomain,DC=com",
    "OU=Legal,OU=_USERS,DC=mydomain,DC=com"
)

foreach ($department in $departmentOUs) {
    $department_name = $department.Split(',')[0] -replace '^OU=', ''
    New-ADOrganizationalUnit -Name $department_name -Path "OU=_USERS,DC=mydomain,DC=com" -ProtectedFromAccidentalDeletion $false
}

for ($i = 0; $i -lt $departmentOUs.Count; $i++) {
    $targetOu = $departmentOUs[$i]
    $startIndex = $i * $batchSize

    $userBatch = $users[$startIndex..($startIndex + $batchSize - 1)]

    if ($userBatch) {
        foreach ($user in $userBatch) {
            Move-ADObject -Identity $user.DistinguishedName -TargetPath $targetOu
            Write-Host "Moved $($user.SamAccountName) to $targetOu" -ForegroundColor Green
        }
    }
}