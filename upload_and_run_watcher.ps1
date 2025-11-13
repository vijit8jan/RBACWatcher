$es = "http://localhost:9200"
$watcherUser = "watcher_user:watcherpass"
$watchFile = "restricted_keystore_watcher.json"
$watchId = "restricted_keystore_test"

Write-Host "Uploading watcher as restricted user..."
# Read file content
$body = Get-Content -Raw -Path $watchFile
# Use curl.exe and pass the JSON body
curl.exe -u $watcherUser -X PUT "$es/_watcher/watch/$watchId" -H "Content-Type: application/json" -d $body

Write-Host "Executing watcher (manual run)..."
curl.exe -u $watcherUser -X POST "$es/_watcher/watch/$watchId/_execute"

Write-Host "Done. Check Elasticsearch logs and Datadog (if real key was used)."
