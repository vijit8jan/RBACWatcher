$es = "http://localhost:9200"
$elasticCred = "elastic:admin"

Write-Host "Creating index restricted-logs-2025..."
curl.exe -u $elasticCred -X PUT "$es/restricted-logs-2025"

Write-Host "Indexing a sample document..."
$doc = '{"message":"Restricted data event","level":"info"}'
curl.exe -u $elasticCred -X POST "$es/restricted-logs-2025/_doc" -H "Content-Type: application/json" -d $doc

Write-Host "Index and document created."
