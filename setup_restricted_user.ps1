$es = "http://localhost:9200"
$elasticCred = "elastic:admin"

Write-Host "Creating restricted role 'watcher_limited'..."
$roleJson = @'
{
  "indices": [
    {
      "names": [ "restricted-logs-*" ],
      "privileges": [ "read", "view_index_metadata" ]
    }
  ],
  "cluster": [ "monitor" ]
}
'@

curl.exe -X PUT "$es/_security/role/watcher_limited" -u $elasticCred -H "Content-Type: application/json" -d $roleJson

Write-Host "Creating user 'watcher_user' with password 'watcherpass'..."
$userJson = @'
{
  "password" : "watcherpass",
  "roles" : [ "watcher_limited" ],
  "full_name" : "Watcher Restricted User"
}
'@

curl.exe -X POST "$es/_security/user/watcher_user" -u $elasticCred -H "Content-Type: application/json" -d $userJson

Write-Host "Role and user creation requested. Check output for errors."
