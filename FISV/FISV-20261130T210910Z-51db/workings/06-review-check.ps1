$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Dollar amounts in USD millions and common shares in millions unless per share.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$refutePath = Join-Path $PSScriptRoot '..\04-refute.md'
$comparePath = Join-Path $PSScriptRoot '..\05-compare.md'
[decimal]$leaseInFiling = 126 + 637 # FY2025 10-K Note 11
[decimal]$swapInFiling = 99 # September 2026 10-Q Notes 7, 8 and 10
[decimal]$tolerance = [decimal]'.000000001'
$expected = [ordered]@{
    A = @('93.643618929','93.643621747','111.81','80.46','79.75','87.65')
    B = @('111.944555094','111.944557913','136.49','94.63','93.87','104.05')
    C = @('65.192641768','65.192644586','76.10','57.00','58.16','59.64')
    D = @('51.676371443','51.937851711','59.61','45.96','45.45','46.17')
    E = @('0','0','0','0','0','0')
}
$expectedLog = [ordered]@{ R1=@('D'); R2=@('A','B','C','D'); R3=@('E'); C5=@('B','C') }

function CheckNear([decimal]$actual,[decimal]$target,[string]$test) {
    if ([math]::Abs($actual - $target) -gt $tolerance) { throw "$test expected $target, got $actual." }
}
function ReplaceOne([string]$raw,[string]$before,[string]$after) {
    $offset = $raw.IndexOf($before,[StringComparison]::Ordinal)
    if ($offset -lt 0 -or $raw.IndexOf($before,$offset+$before.Length,[StringComparison]::Ordinal) -ge 0) {
        throw "Expected one model input: $before"
    }
    return $raw.Replace($before,$after)
}
function PublishedRow([string]$document,[string]$label,[string]$id) {
    $pattern = '(?m)^\| ' + $label + '(?: [^|]+)? \| ' + $id + ' \| ([^|]+) \| ([^|]+) \|'
    $hits = [regex]::Matches($document,$pattern)
    if ($hits.Count -ne 1) { throw "Expected one disclosure of $label for $id." }
    return $hits[0]
}

[decimal]$testFactor = 1
foreach ($year in 1..2) { $testFactor *= [decimal]'1.10' }
CheckNear (121 / $testFactor) 100 'Known discount calculation'
$raw = Get-Content -Raw -Encoding UTF8 -LiteralPath $modelPath
$end = $raw.IndexOf('# Historical ROIC:',[StringComparison]::Ordinal)
if ($end -lt 0) { throw 'Calculation boundary missing.' }
$engine = $raw.Substring(0,$end)
$r1engine = ReplaceOne $engine ("[decimal]$leaseInFiling # FY2025 Note 11 benchmark") '[decimal]0 # FY2025 Note 11 benchmark'
$r2engine = ReplaceOne $r1engine '(($q4Profit.EBIT - $q4Interest) / 3)' '($q4Profit.EBIT / 3 - $interest / 12)'
$r3engine = ReplaceOne $r2engine '+ $sep.InterestPayable + $distress.AdminAndPriority' '+ $sep.InterestPayable + $distress.AdminAndPriority + $sep.DebtHedgeLiability'

$runner = @'
$outcomes = [ordered]@{}
foreach ($id in $probability.Keys) {
    if ($id -eq 'E') {
        $main = Get-Distress $r
        $low = Get-Distress ($r - [decimal]'.01')
        $high = Get-Distress ($r + [decimal]'.01')
        [decimal]$factor = 1
        foreach ($year in 1..$distress.SaleYear) { $factor *= 1 + $r }
        CheckNear $main.Raw (($main.Assets - $main.Claims) / $factor / $shares) 'E unfloored recovery'
        $outcomes[$id] = @{ Name='Financing Restructuring'; Prob=$probability[$id]; Base=$main; Sens=@($low.FairValue,$high.FairValue,$main.FairValue,$main.FairValue) }
        continue
    }
    $case = $cases[$id]
    $main = Invoke-Case $case $r $false $false
    $low = Invoke-Case $case ($r - [decimal]'.01') $false $false
    $high = Invoke-Case $case ($r + [decimal]'.01') $false $false
    $noDebt = Invoke-Case $case $r $true $false
    $held = Invoke-Case $case $r $false $true
    [decimal]$factor = 1
    [decimal]$pv = 0
    for ($i = 0; $i -lt 10; $i++) {
        $row = $main.Rows[$i]
        $date = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
        if ($row.End -cne $date) { throw "Cash period has wrong date for $id on $date." }
        $factor *= 1 + $r
        $owner = $row.NI + $row.TotalDA - $row.Capex - $row.ChangeWC - $row.OtherInvestment + $row.NetBorrow
        CheckNear $row.FCFE $owner "$id owner flow $date"
        CheckNear $row.PV ($owner / $factor) "$id annual PV $date"
        CheckNear $row.Check 0 "$id balance $date"
        $pv += $owner / $factor
    }
    CheckNear $main.Inv11 ($main.G * $main.NOPAT11 / $main.R) "$id terminal investment"
    CheckNear $main.FCFE11 ($main.NI11 - $main.Inv11 + $main.DebtChange11) "$id terminal owner flow"
    [decimal]$terminal = $main.FCFE11 / ($r - $main.G)
    CheckNear $main.PVExplicit $pv "$id explicit PV"
    CheckNear $main.PVTV ($terminal / $factor) "$id terminal PV"
    CheckNear $main.Raw (($pv + $terminal / $factor + $excess) / $shares) "$id equity per share"
    $outcomes[$id] = @{ Name=$case.Name; Prob=$probability[$id]; Base=$main; Sens=@($low.FairValue,$high.FairValue,$noDebt.FairValue,$held.FairValue) }
}
return @{ Cases=$outcomes; Rate=$r; Shares=$shares; Excess=$excess; SepDebt=$sepDebt; SepCapital=$sepIC; NovDebt=$novDebt; Swap=$sep.DebtHedgeLiability }
'@

function RunCaseSet([string]$source) {
    return & ([scriptblock]::Create($source + [Environment]::NewLine + $runner))
}
function Weighted($set) {
    [decimal]$total = 0
    foreach ($id in $set.Cases.Keys) { $total += $set.Cases[$id].Prob * $set.Cases[$id].Base.FairValue }
    return $total
}

$initial = RunCaseSet $engine
$afterR1 = RunCaseSet $r1engine
$afterR2 = RunCaseSet $r2engine
$finalCases = RunCaseSet $r3engine
CheckNear $finalCases.Rate ([decimal]'.0493' + [decimal]'.0441') 'Discount inputs'
CheckNear $finalCases.Shares ([decimal]'532.047720' + [decimal]'1.8') 'Share denominator'
CheckNear $finalCases.SepDebt 26521 'September financing debt'
CheckNear $finalCases.SepCapital 47680 'September operating capital'
CheckNear $finalCases.Swap $swapInFiling 'Separate swap'
CheckNear ($finalCases.Cases.E.Base.Claims - $afterR2.Cases.E.Base.Claims) $swapInFiling 'R3 distinct claim'
CheckNear $finalCases.Cases.E.Base.Raw ([decimal]'-13.016128546') 'R3 unfloored value'

$refuteMd = Get-Content -Raw -Encoding UTF8 -LiteralPath $refutePath
$compareMd = Get-Content -Raw -Encoding UTF8 -LiteralPath $comparePath
$steps = @{ R1=@($initial,$afterR1); R2=@($afterR1,$afterR2); R3=@($afterR2,$finalCases); C5=@($finalCases,$finalCases) }
foreach ($finding in $expectedLog.Keys) {
    $doc = $refuteMd
    if ($finding -eq 'C5') { $doc = $compareMd }
    foreach ($id in $expectedLog[$finding]) {
        $row = PublishedRow $doc $finding $id
        $a = $steps[$finding][0].Cases[$id]
        $b = $steps[$finding][1].Cases[$id]
        $odds = [regex]::Matches($row.Groups[1].Value,'\d+\.\d{2}')
        $values = [regex]::Matches($row.Groups[2].Value,'\$(\d+\.\d{2})')
        if ($odds.Count -ne 2 -or $values.Count -lt 2) { throw "Invalid change log for $finding $id." }
        CheckNear ([decimal]$odds[0].Value) $a.Prob "$finding $id before probability"
        CheckNear ([decimal]$odds[1].Value) $b.Prob "$finding $id after probability"
        CheckNear ([decimal]$values[0].Groups[1].Value) ([decimal]::Round($a.Base.FairValue,2)) "$finding $id prior equity"
        CheckNear ([decimal]$values[1].Groups[1].Value) ([decimal]::Round($b.Base.FairValue,2)) "$finding $id post equity"
        if ($finding -eq 'R3') {
            CheckNear ([decimal]$values[2].Groups[1].Value) (-[decimal]::Round($a.Base.Raw,2)) 'R3 prior unfloored magnitude'
            CheckNear ([decimal]$values[3].Groups[1].Value) (-[decimal]::Round($b.Base.Raw,2)) 'R3 post unfloored magnitude'
        }
    }
}
$placeholderCount = [regex]::Matches($refuteMd,'\(/abs/path/unused\)').Count
if ($placeholderCount -ne 2 -or -not (Test-Path -LiteralPath (Join-Path $PSScriptRoot '04-refute-audit.ps1'))) { throw 'Refute links did not match evidence.' }

$matches = @([regex]::Matches($compareMd,'(?m)^\| ([A-E]) \| ([^|]+) \| (\d+\.\d{2}) \| \$(\d+\.\d{2}) \|\s*$'))
if ($matches.Count -ne 5) { throw 'Expected five rows in the incoming outcome table.' }
$seen = @{}
[decimal]$weightSum = 0
[decimal]$printedSum = 0
$invariant = [Globalization.CultureInfo]::InvariantCulture
$records = @(foreach ($match in $matches) {
    $id = $match.Groups[1].Value
    if ($seen.ContainsKey($id)) { throw "Duplicate outcome $id." }
    $seen[$id] = $true
    $name = $match.Groups[2].Value.Trim()
    [decimal]$weight = [decimal]::Parse($match.Groups[3].Value,$invariant)
    [decimal]$amount = [decimal]::Parse($match.Groups[4].Value,$invariant)
    $result = $finalCases.Cases[$id]
    if ($name -cne $result.Name -or $weight -ne $result.Prob) { throw "Incorrect name or probability $id." }
    [decimal]$step = [decimal]'.05'
    if ($weight -lt [decimal]'.10') { $step = [decimal]'.01' }
    if ($weight -lt 0 -or $weight -gt 1 -or $weight % $step -ne 0) { throw "Invalid probability $id." }
    CheckNear $initial.Cases[$id].Base.FairValue ([decimal]$expected[$id][0]) "$id original"
    CheckNear $result.Base.FairValue ([decimal]$expected[$id][1]) "$id corrected"
    CheckNear ([decimal]::Round($result.Base.FairValue,2)) $amount "$id printed"
    foreach ($i in 0..3) {
        CheckNear ([decimal]::Round($result.Sens[$i],2)) ([decimal]$expected[$id][$i+2]) "$id sensitivity $i"
    }
    $weightSum += $weight
    $printedSum += $weight * $amount
    [pscustomobject]@{ Name=$name; Weight=$weight; Amount=$amount }
})
CheckNear $weightSum 1 'Probability sum'
$rawValue = Weighted $finalCases
$effect1 = (Weighted $afterR1) - (Weighted $initial)
$effect2 = (Weighted $afterR2) - (Weighted $afterR1)
$effect3 = $rawValue - (Weighted $afterR2)
CheckNear $effect1 ([decimal]'.039221617') 'R1 impact'
CheckNear $effect2 ([decimal]'.000002678') 'R2 impact'
CheckNear $effect3 0 'R3 floor impact'
$priorReported = [decimal]([regex]::Match($compareMd,'(?m)\*\*Probability-weighted equity value\*\*[^\r\n]+?\*\*\$(\d+\.\d{2})\*\*').Groups[1].Value)
$finalValue = [decimal]::Round($printedSum,2)
CheckNear $priorReported ([decimal]::Round($rawValue,2)) 'Earlier full-precision display'

foreach ($id in $finalCases.Cases.Keys) {
    $v = $finalCases.Cases[$id].Base
    if ($id -eq 'E') {
        "E original raw, corrected raw, corrected floored, sale and claims: $($initial.Cases.E.Base.Raw) | $($v.Raw) | $($v.FairValue) | $($v.Sale) | $($v.Claims)"
        continue
    }
    "$id original value, corrected value, explicit and terminal PV: $($initial.Cases[$id].Base.FairValue) | $($v.FairValue) | $($v.PVExplicit) | $($v.PVTV)"
}
"D periods 3/4 borrowing before: $($initial.Cases.D.Base.Rows[2].NetBorrow) | $($initial.Cases.D.Base.Rows[3].NetBorrow)"
"D periods 3/4 borrowing after: $($finalCases.Cases.D.Base.Rows[2].NetBorrow) | $($finalCases.Cases.D.Base.Rows[3].NetBorrow)"
"R2 December tax decrease, USD million: $($afterR1.Cases.A.Base.Rows[0].Tax - $finalCases.Cases.A.Base.Rows[0].Tax)"
"Starting variables rate, shares, excess assets and November debt: $($finalCases.Rate) | $($finalCases.Shares) | $($finalCases.Excess) | $($finalCases.NovDebt)"
"Weighted effects R1/R2/R3: $effect1 | $effect2 | $effect3"
"Weight sum, full-precision value, value from printed inputs, rounded value and change: $weightSum | $rawValue | $printedSum | $finalValue | $($finalValue - $priorReported)"
"Placeholder links in Refute: $placeholderCount"

$jsonLines = @(foreach ($record in $records) {
    $key = ConvertTo-Json -InputObject $record.Name -Compress
    $p = $record.Weight.ToString('0.00',$invariant)
    $v = $record.Amount.ToString('0.00',$invariant)
    '  {"name": ' + $key + ', "probability": ' + $p + ', "fair_value": ' + $v + '}'
})
$json = '[' + [Environment]::NewLine + ($jsonLines -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$readback = ConvertFrom-Json -InputObject $json
if ($readback.Count -ne $records.Count) { throw 'JSON row count differs.' }
[decimal]$jsonValue = 0
for ($i = 0; $i -lt $records.Count; $i++) {
    $data = $readback[$i]
    $record = $records[$i]
    $properties = @($data.PSObject.Properties.Name) -join ','
    if ($properties -cne 'name,probability,fair_value' -or $data.name -cne $record.Name -or
        $data.probability -is [string] -or [decimal]$data.probability -ne $record.Weight -or
        $data.fair_value -is [string] -or [decimal]$data.fair_value -ne $record.Amount) { throw "JSON row $i differs." }
    $jsonValue += [decimal]$data.probability * [decimal]$data.fair_value
}
CheckNear $jsonValue $printedSum 'JSON-weighted per-share fair value'
Write-Output $json

