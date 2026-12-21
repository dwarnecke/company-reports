$ErrorActionPreference='Stop'

$reportFolder=Split-Path -Parent $PSScriptRoot
$reportEvidence=Get-Content -LiteralPath (Join-Path $reportFolder '03-refute.md') -Encoding UTF8 -Raw
$originalModel=Get-Content -LiteralPath (Join-Path $reportFolder '02-model.md') -Encoding UTF8 -Raw
$research=Get-Content -LiteralPath (Join-Path $reportFolder '01-research.md') -Encoding UTF8 -Raw
$segmentInputs=@(
    @{Name='Agents and Infra'; Description='Azure usage and commitments, software subscriptions and licenses, and enterprise services.'; Revenue=268.127d; Prior=218.783d; OperatingIncome=136.365d},
    @{Name='Devices and Consumer'; Description='Advertising, premium subscriptions, gaming, hardware and Windows royalties.'; Revenue=63.712d; Prior=62.941d; OperatingIncome=18.872d}
)
$programSpend=16.7d
$programShares=.036d

function Format-PerShare([decimal]$number) {
    $digits=if([math]::Abs($number) -lt 5){2}else{0}
    $rounded=[math]::Round($number,$digits,[MidpointRounding]::AwayFromZero)
    '\$'+$rounded.ToString("N$digits",[cultureinfo]::InvariantCulture)
}

function Read-Section([string]$document,[string]$heading){
    $match=[regex]::Match($document,('(?ms)^#{1,5} '+[regex]::Escape($heading)+'\s*\r?\n(.*?)(?=^#{1,5} |\z)'))
    if(!$match.Success){throw "Missing source heading $heading"}
    $match.Groups[1].Value
}

$outcomeHeader='| ID | Name | Probability | Per-share value |'
$outcomeStart=$reportEvidence.LastIndexOf($outcomeHeader,[StringComparison]::Ordinal)
if($outcomeStart -lt 0){throw 'Final outcome-table header is missing'}
$outcomeLines=$reportEvidence.Substring($outcomeStart)
$pattern='(?m)^\| ([A-I]) \| ([^|]+?) \| (\d\.\d+) \| \$(\d+\.\d+) \|'
$outcomes=foreach($row in [regex]::Matches($outcomeLines,$pattern)){
    @{ ID=$row.Groups[1].Value; Name=$row.Groups[2].Value; Probability=[decimal]$row.Groups[3].Value; Value=[decimal]$row.Groups[4].Value }
}
if($outcomes.Count -ne 9){throw 'Expected nine outcomes in the final outcome table'}
$weight=0d
$weighted=0d
$output=[System.Collections.Generic.List[string]]::new()
$output.Add('| Outcome | Probability | Value |')
$output.Add('|---|---:|---:|')
foreach($state in $outcomes){
    $weight+=$state.Probability
    $weighted+=$state.Probability*$state.Value
    $output.Add(('| {0} | {1:P0} | {2} |' -f $state.Name,$state.Probability,(Format-PerShare $state.Value)))
}
if($weight -ne 1d){throw 'Probability sum differs from one'}
$output.Add('')
$output.Add(('Weighted fair value {0}' -f (Format-PerShare $weighted)))
$output.Add('')

$latestTests=Read-Section $reportEvidence 'Sensitivities'
$originalTests=Read-Section $originalModel 'Sensitivities'
$sensitivityPattern='(?m)^\| {0} \| \$(\d+\.\d+) \| \$(\d+\.\d+) \| \$(\d+\.\d+) \| \$(\d+\.\d+) \|'
$output.Add('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |')
$output.Add('|---|---:|---:|---:|---:|')
foreach($state in $outcomes){
    $source=if($state.ID -eq 'H'){$originalTests}else{$latestTests}
    $match=[regex]::Match($source,($sensitivityPattern -f $state.ID))
    if(!$match.Success){throw "Missing sensitivity for $($state.Name)"}
    $figures=foreach($g in 1..4){Format-PerShare ([decimal]$match.Groups[$g].Value)}
    $output.Add('| '+$state.Name+' | '+($figures -join ' | ')+' |')
}
$output.Add('')

$output.Add('| Segment | Description | Revenue share | Revenue growth | Operating income | Operating margin |')
$output.Add('|---|---|---:|---:|---:|---:|')
$totalRevenue=($segmentInputs | ForEach-Object {$_.Revenue} | Measure-Object -Sum).Sum
foreach($segment in $segmentInputs){
    $output.Add(('| {0} | {1} | {2:P1} | {3:P1} | {4:N2} | {5:P1} |' -f $segment.Name,$segment.Description,($segment.Revenue/$totalRevenue),($segment.Revenue/$segment.Prior-1d),$segment.OperatingIncome,($segment.OperatingIncome/$segment.Revenue)))
}
$output.Add('| Unallocated costs | Shared costs allocated to the segments | 0.0% | - | 0.00 | - |')
$output.Add('')

$output.Add('| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |')
$output.Add('|---|---:|---:|---:|---:|')
foreach($line in (Read-Section $research 'Financials') -split '\r?\n'){
    if($line -notmatch '^\| [^|]+ \| (-|\p{Sm})?\d'){continue}
    $cells=$line.Trim().Trim('|').Split('|') | ForEach-Object {$_.Trim()}
    if($cells.Count -ne 5){throw "Unexpected line $line"}
    $cells[0]=$cells[0] -replace ', D from rounded notes','' -replace ', D\. A negative value releases cash\.',''
    for($i=1;$i -lt $cells.Count;$i++){
        $value=[decimal]($cells[$i].Replace([char]0x2212,[char]0x2d))
        $cells[$i]=[math]::Round($value,2,[MidpointRounding]::AwayFromZero).ToString('N2',[cultureinfo]::InvariantCulture)
    }
    $output.Add('| '+($cells -join ' | ')+' |')
}
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$output
'Weighted fair value used before display formatting: {0}; implied buyback price above valuation-date fair value: {1}' -f $weighted,($programSpend/$programShares -gt $weighted)
