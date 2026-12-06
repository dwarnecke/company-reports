$ErrorActionPreference = 'Stop'

$outcomeRows = @(
    @{id='A'; name='Cloud Continuity'; probability=.55d; fair_value=208.58d},
    @{id='B'; name='Workflow Platform'; probability=.20d; fair_value=212.18d},
    @{id='C'; name='Core Unbundling'; probability=.15d; fair_value=89.26d},
    @{id='D'; name='Maintenance Bypass'; probability=.09d; fair_value=139.66d},
    @{id='E'; name='Financial Restructuring'; probability=.01d; fair_value=0.00d}
)
$finalJson = @'
[
  {"name":"Cloud Continuity","probability":0.55,"fair_value":208.58},
  {"name":"Workflow Platform","probability":0.20,"fair_value":212.18},
  {"name":"Core Unbundling","probability":0.15,"fair_value":89.26},
  {"name":"Maintenance Bypass","probability":0.09,"fair_value":139.66},
  {"name":"Financial Restructuring","probability":0.01,"fair_value":0.00}
]
'@
$expectedCent = 183.11d
$decoded = ConvertFrom-Json -InputObject $finalJson
$parsed = @($decoded)
if ($parsed.Count -ne $outcomeRows.Count) { throw 'Table row count differs from JSON' }
$probability = 0d
$weighted = 0d
for ($i=0; $i -lt $outcomeRows.Count; $i++) {
    $row = $outcomeRows[$i]
    $item = $parsed[$i]
    $keys = @($item.PSObject.Properties.Name | Sort-Object) -join ','
    if ($keys -cne 'fair_value,name,probability' -or
        $item.name -cne $row.name -or
        [decimal]$item.probability -ne $row.probability -or
        [decimal]$item.fair_value -ne $row.fair_value -or
        [string]::IsNullOrEmpty($row.id)) { throw "JSON disagrees with table row $i" }
    $step = if ($row.probability -lt .10d) { .01d } else { .05d }
    if ($row.probability % $step -ne 0d -or $row.fair_value % .01d -ne 0d) {
        throw "Invalid probability or value precision at row $i"
    }
    $probability += $row.probability
    $weighted += $row.probability*$row.fair_value
}
if ([math]::Abs($probability-1d) -gt .000000001d -or
    [math]::Round($weighted,2,[MidpointRounding]::AwayFromZero) -ne $expectedCent) {
    throw 'Probability or printed weighted value check failed'
}
'IDs unique and complete: {0}' -f (@($outcomeRows.id | Sort-Object -Unique).Count -eq $outcomeRows.Count)
'Probability sum {0:F9}; weighted from printed cents {1:F7}; reported {2:F2}; bare array parses and matches all rows' -f $probability,$weighted,$expectedCent
$finalJson

