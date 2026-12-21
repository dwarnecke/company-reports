$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

$riskFree = [decimal]0.0498
$marketPremium = [decimal]0.0462
$companyBeta = [decimal]0.91  # Stock Analysis, Domino's Statistics, five-year beta; Dec. 18 quote.
$marketRateIncrement = [decimal]0.005
$fullYearRevenue = [decimal]4939.994
$segments = @(
    @{Name='U.S. Stores'; Description='Owned-store sales, franchise royalties and fees, and restricted advertising contributions.'; Revenue=1611.761; Prior=1541.944; Profit=575.349},
    @{Name='Supply Chain'; Description='Sells ingredients and supplies to franchisees, chiefly in the U.S. and Canada.'; Revenue=2989.529; Prior=2845.781; Profit=320.070},
    @{Name='International Franchise'; Description='Earns royalties and fees from territorial master franchise agreements.'; Revenue=338.704; Prior=318.691; Profit=288.545}
)
$unallocated = -229.990
$buybackDollarsQuarter = [decimal]73600000 # Existing Q3 Form 10-Q, Liquidity and Part II Item 2.
$boughtSharesQuarter = 216282
$reportFolder = Split-Path $PSScriptRoot -Parent
$latest = Get-Content (Join-Path $reportFolder '03-refute.md') -Raw -Encoding utf8
$investigation = Get-Content (Join-Path $reportFolder '01-research.md') -Raw -Encoding utf8

function Show-ShareValue([decimal]$amount) {
    $places=if($amount -lt 5){2}else{0}
    '\$'+[decimal]::Round($amount,$places,[MidpointRounding]::AwayFromZero).ToString("N$places")
}

$outcomeTable = [regex]::Match($latest,'(?ms)^### Outcome table\s+\| ID \| Name [^\r\n]*\r?\n\|---\|[^\r\n]*\r?\n(?<data>(?:\| [A-Z] \|[^\r\n]*\r?\n)+)')
$outcomePattern = '(?m)^\| (?<id>[A-Z]) \| (?<name>[^|]+?) \| (?<probability>\d+\.\d+) \| \$(?<value>\d+\.\d+) \|'
$outcomes = @([regex]::Matches($outcomeTable.Groups['data'].Value,$outcomePattern) | ForEach-Object {
    [pscustomobject]@{ID=$_.Groups['id'].Value; Name=$_.Groups['name'].Value; Probability=[decimal]$_.Groups['probability'].Value; Value=[decimal]$_.Groups['value'].Value}
})
if($outcomes.Count -ne 6){throw 'Expected six outcomes in final source table'}
[decimal]$weight=0
[decimal]$weighted=0
foreach($outcome in $outcomes){$weight+=$outcome.Probability; $weighted+=$outcome.Probability*$outcome.Value}
if($weight -ne 1){throw 'Scenario weights do not sum to one'}
$marketRate = [decimal]::Round(($riskFree+$companyBeta*$marketPremium)/$marketRateIncrement,0,[MidpointRounding]::AwayFromZero)*$marketRateIncrement

$valuation=@('| Outcome | Probability | Value |','|---|---:|---:|')
foreach($outcome in $outcomes){ $valuation+='| {0} | {1:0%} | {2} |' -f $outcome.Name,$outcome.Probability,(Show-ShareValue $outcome.Value) }
$valuation | Set-Content (Join-Path $PSScriptRoot '04-report-valuation.md') -Encoding utf8

$segmentTable=@('| Segment | Description | Revenue share | Revenue growth | Operating income | Operating margin |','|---|---|---:|---:|---:|---:|')
foreach($segment in $segments){
    $segmentTable+='| {0} | {1} | {2:0.0%} | {3:0.0%} | {4:N1} | {5:0.0%} |' -f $segment.Name,$segment.Description,($segment.Revenue/$fullYearRevenue),($segment.Revenue/$segment.Prior-1),$segment.Profit,($segment.Profit/$segment.Revenue)
}
$segmentTable+='| Unallocated costs and reconciliation | Corporate costs and adjustments to consolidated operating income. | | | {0:N1} | |' -f $unallocated
$segmentTable | Set-Content (Join-Path $PSScriptRoot '04-report-segments.md') -Encoding utf8

$financialTable=@('| Line | Trailing twelve months | Fiscal 2025 | Fiscal 2024 | Fiscal 2023 |','|---|---:|---:|---:|---:|')
$financialBlock=[regex]::Match($investigation,'(?ms)^### Financials.*?^\| Line \|[^\r\n]*\r?\n\|---[^\r\n]*\r?\n(?<data>(?:\| [^\r\n]*\r?\n)+)')
foreach($line in ($financialBlock.Groups['data'].Value -split '\r?\n')){
    if(!$line){continue}
    $cells=@($line.Trim('| ')-split '\s*\|\s*')
    if($cells.Count -ne 5){throw "Unexpected financial line $line"}
    for($i=1;$i -lt 5;$i++){
        $normalized=$cells[$i].Replace([char]0x2212,[char]0x2d)
        [decimal]$number=0
        if([decimal]::TryParse($normalized,[ref]$number)){ $cells[$i]=$number.ToString('N1') }
    }
    $financialTable+='| '+($cells -join ' | ')+' |'
}
if($financialTable.Count -ne 13){throw 'Expected eleven financial lines'}
$financialTable | Set-Content (Join-Path $PSScriptRoot '04-report-financials.md') -Encoding utf8

$sensTable=@('| Outcome | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$sensBlock=[regex]::Match($latest,'(?ms)^### Sensitivities\s+.*?\| ID \|[^\r\n]*\r?\n\|---[^\r\n]*\r?\n(?<data>(?:\| [A-Z] \|[^\r\n]*\r?\n)+)')
$sensPattern='(?m)^\| (?<id>[A-Z]) \| (?<minus>\d+\.\d+) \| (?<plus>\d+\.\d+) \| (?<borrow>\d+\.\d+) \| (?<peak>\d+\.\d+)(?: \(P(?<period>\d+)\))? \|'
foreach($sensitivity in [regex]::Matches($sensBlock.Groups['data'].Value,$sensPattern)){
    $name=($outcomes | Where-Object ID -eq $sensitivity.Groups['id'].Value).Name
    $peak=Show-ShareValue $sensitivity.Groups['peak'].Value
    if($sensitivity.Groups['period'].Success){$peak+=' (year '+$sensitivity.Groups['period'].Value+')'}
    $sensTable+='| {0} | {1} | {2} | {3} | {4} |' -f $name,(Show-ShareValue $sensitivity.Groups['minus'].Value),(Show-ShareValue $sensitivity.Groups['plus'].Value),(Show-ShareValue $sensitivity.Groups['borrow'].Value),$peak
}
if($sensTable.Count -ne 8){throw 'Expected six final sensitivity rows'}
$sensTable | Set-Content (Join-Path $PSScriptRoot '04-report-sensitivities.md') -Encoding utf8

'Calculated weighted value: {0:F5}. Report value: {1}.' -f $weighted,(Show-ShareValue $weighted)
'Company market rate: {0:0.0%}.' -f $marketRate
'Third-quarter average buyback price is above calculated current fair value: {0}.' -f (($buybackDollarsQuarter/$boughtSharesQuarter) -gt $weighted)
$valuation
$segmentTable
$financialTable
$sensTable
