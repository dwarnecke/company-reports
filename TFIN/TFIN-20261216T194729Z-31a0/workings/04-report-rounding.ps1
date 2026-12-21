$ErrorActionPreference='Stop'

# USD millions unless noted. Source values are from the analysis's completed tables.
$consolidatedRevenue=439.000d
$segments=@(
    @('Banking',233.833d,254.197d,106.599d),
    @('Factoring',119.434d,110.515d,48.561d),
    @('Payments',68.174d,55.718d,-2.783d),
    @('Intelligence',6.804d,.184d,-14.522d)
)
$finalOutcomes='03-refute-final-verified.json'
$sensitivities='03-refute-checks.json'
$totalDebt=113.491d
$investedCapital=1092.051d

if([decimal]2.5d*20d -ne 50d){throw 'Known decimal multiplication failed'}
function Display([decimal]$n,[int]$precision) {
    [decimal]::Round($n,$precision,[MidpointRounding]::AwayFromZero)
}
function PerShare([decimal]$n) {
    if([math]::Abs($n) -lt 5d){return (Display $n 2).ToString('0.00')}
    (Display $n 0).ToString('0')
}

'| Segment | Revenue share | Growth | Operating income | Margin |'
'|---|---:|---:|---:|---:|'
foreach($segment in $segments){
    $name,$revenue,$prior,$op=$segment
    "| $name | $(Display (100d*$revenue/$consolidatedRevenue) 1)% | $(Display (100d*($revenue/$prior-1d)) 1)% | $(Display $op 1) | $(Display (100d*$op/$revenue) 1)% |"
}
"Debt share: $(Display (100d*$totalDebt/$investedCapital) 1)%"

$outcomes=Get-Content -LiteralPath (Join-Path $PSScriptRoot $finalOutcomes) -Raw | ConvertFrom-Json
$weighted=0d
foreach($case in $outcomes){$weighted+=[decimal]$case.probability*[decimal]$case.fair_value}
"Weighted: $weighted -> $(PerShare $weighted)"
foreach($case in $outcomes){"$($case.name): $(PerShare $case.fair_value)"}

$audit=Get-Content -LiteralPath (Join-Path $PSScriptRoot $sensitivities) -Raw | ConvertFrom-Json
'| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
'|---|---:|---:|---:|---:|'
for($i=0;$i -lt $outcomes.Count;$i++){
    $case=$audit.Sensitivities[$i]
    "| $($outcomes[$i].name) | $(PerShare $case.Minus100) | $(PerShare $case.Plus100) | $(PerShare $case.BlockDebt) | $(PerShare $case.Freeze) |"
}
