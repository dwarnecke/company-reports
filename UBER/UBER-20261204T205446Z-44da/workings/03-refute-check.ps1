$ErrorActionPreference = 'Stop'
$Annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$OutcomeData = Import-Csv (Join-Path $PSScriptRoot '03-refute-outcomes.csv')
$ChangeData = Import-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv')
$Names = [ordered]@{
    A='Hybrid Close'; B='Hybrid Blocked'; C='Aggregator Close'; D='Aggregator Blocked'
    E='Fleet Bypass'; F='Bypass Blocked'; G='Labor Reset Close'; H='Labor Reset Blocked'; I='Forced Restructuring'
}
$Shares = [decimal]2.053667070
# MarketScreener annual and quarterly projections, retrieved December 4.
$Fy27 = @{Revenue=[decimal]66.942; NetIncome=[decimal]8.719}
$Fy28 = @{Revenue=[decimal]76.696; NetIncome=[decimal]10.695}
$Q426 = @{Revenue=[decimal]15.657; NetIncome=[decimal]2.027}
$Q427 = @{Revenue=[decimal]18.230; NetIncome=[decimal]2.504}
$Fy28Q1ToQ3 = @{Revenue=([decimal]17.652 + [decimal]18.690 + [decimal]19.436)
    NetIncome=([decimal]2.423 + [decimal]2.600 + [decimal]2.775)}
$Q428 = @{Revenue=($Fy28.Revenue-$Fy28Q1ToQ3.Revenue); NetIncome=($Fy28.NetIncome-$Fy28Q1ToQ3.NetIncome)}
$Stub = [decimal]27 / 92
$Street = @(
    @{P=1; Revenue=($Fy27.Revenue + $Stub * ($Q426.Revenue-$Q427.Revenue))
        NetIncome=($Fy27.NetIncome + $Stub * ($Q426.NetIncome-$Q427.NetIncome))}
    @{P=2; Revenue=($Fy28.Revenue + $Stub * ($Q427.Revenue-$Q428.Revenue))
        NetIncome=($Fy28.NetIncome + $Stub * ($Q427.NetIncome-$Q428.NetIncome))}
)
if (([decimal]110 / (1 + [decimal]0.10)) -ne 100) { throw 'Decimal check failed.' }
function D2([decimal]$Number) { $Number.ToString('F2',[cultureinfo]::InvariantCulture) }
function D3([decimal]$Number) { $Number.ToString('F3',[cultureinfo]::InvariantCulture) }
function FmtP([decimal]$Number) { $Number.ToString('P2',[cultureinfo]::InvariantCulture) }

$Md = @(
    '## Revised annual income and cash flow'
    ''
    'USD billions. Each cell gives EBIT / common net income / owner cash.'
    ''
    '| Period | A | B | C | D | E | F | G | H |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
)
foreach ($p in 1..10) {
    $Line = "| $p |"
    foreach ($Row in ($Annual | Where-Object Period -eq $p)) {
        $Line += " $(D2 $Row.EBIT) / $(D2 $Row.NetIncome) / $(D2 $Row.OwnerCF) |"
    }
    $Md += $Line
}
$Md += @(
    ''
    '## Revised operating balances'
    ''
    'USD billions. Each cell gives net operating assets / debt / common book equity / minority book equity.'
    ''
    '| Period | A | B | C | D | E | F | G | H |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
)
foreach ($p in 1..10) {
    $Line = "| $p |"
    foreach ($Row in ($Annual | Where-Object Period -eq $p)) {
        $Line += " $(D2 $Row.OperatingAssets) / $(D2 $Row.Debt) / $(D2 $Row.Equity) / $(D2 $Row.Minority) |"
    }
    $Md += $Line
}
$Md += @(
    ''
    '## Revised valuation bridge'
    ''
    '| ID | Revenues P1 / P2 / P5 / P10 | P10 operating margin | P11 NOPAT / investment / common cash | Explicit PV / terminal PV / excess assets |'
    '|---|---:|---:|---:|---:|'
)
foreach ($Row in ($OutcomeData | Where-Object ID -ne 'I')) {
    $Years = @($Annual | Where-Object ID -eq $Row.ID)
    $Md += "| $($Row.ID) | $(D2 $Years[0].Revenue) / $(D2 $Years[1].Revenue) / $(D2 $Years[4].Revenue) / $(D2 $Years[9].Revenue) | $(FmtP ([decimal]$Years[9].EBIT/[decimal]$Years[9].Revenue)) | $(D3 $Row.TerminalNOPAT) / $(D3 $Row.TerminalInvestment) / $(D3 $Row.TerminalOwnerCash) | $(D3 $Row.ExplicitPV) / $(D3 $Row.TerminalPV) / $(D3 $Row.Excess) |"
}
$Md += @('','## Consensus','','| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
$Gaps = @('| Period | NI gap | Scale | Remaining basis plus margin |','|---|---:|---:|---:|')
foreach ($Comparison in $Street) {
    $p = $Comparison.P
    $ExpectedRevenue = [decimal]0
    $ExpectedIncome = [decimal]0
    $MostLikely = $Annual | Where-Object { $_.ID -eq 'A' -and [int]$_.Period -eq $p }
    foreach ($Case in ($Annual | Where-Object Period -eq $p)) {
        $Prob = [decimal](($OutcomeData | Where-Object ID -eq $Case.ID).Probability)
        $ExpectedRevenue += $Prob * [decimal]$Case.Revenue
        $ExpectedIncome += $Prob * [decimal]$Case.NetIncome
    }
    $ConsensusIncome = $Comparison.NetIncome
    $ConsensusRevenue = $Comparison.Revenue
    $Gap = $ConsensusIncome - [decimal]$MostLikely.NetIncome
    $Scale = ($ConsensusRevenue - [decimal]$MostLikely.Revenue) * [decimal]$MostLikely.NetIncome / [decimal]$MostLikely.Revenue
    $Gaps += "| $p | $(D3 $Gap) | $(D3 $Scale) | $(D3 ($Gap-$Scale)) |"
    $Md += "| $p | MarketScreener rebased | $(D3 $ConsensusRevenue) | $(D3 $ConsensusIncome) | $(D3 ($ConsensusIncome/$Shares)) |"
    $Md += "| $p | Probability-weighted model | $(D3 $ExpectedRevenue) | $(D3 $ExpectedIncome) | $(D3 ($ExpectedIncome/$Shares)) |"
    $Md += "| $p | A Hybrid Close | $(D3 $MostLikely.Revenue) | $(D3 $MostLikely.NetIncome) | $(D3 ([decimal]$MostLikely.NetIncome/$Shares)) |"
}
$Md += @('','## Gaps','') + $Gaps
$Md += @('','## Sensitivities','','| ID | Minus 100bp | Plus 100bp | No new borrowing | P7 ratios held |','|---|---:|---:|---:|---:|')
foreach ($Row in ($OutcomeData | Where-Object ID -ne 'I')) {
    $Md += "| $($Row.ID) | $(D2 $Row.Minus100) | $(D2 $Row.Plus100) | $(D2 $Row.NoBorrow) | $(D2 $Row.Frozen) |"
}
$Md += @('','## Final outcomes','','| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$Probability = [decimal]0
$FairValue = [decimal]0
$JsonLines = @()
foreach ($Row in $OutcomeData) {
    $Prob = [decimal]$Row.Probability
    $Formatted = D2 $Row.Value
    $Probability += $Prob
    $FairValue += $Prob * [decimal]$Formatted
    $Md += "| $($Row.ID) | $($Names[$Row.ID]) | $(D2 $Prob) | $Formatted |"
    $JsonLines += ('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $Names[$Row.ID],(D2 $Prob),$Formatted)
}
if ($Probability -ne 1 -or $Names.Count -ne $JsonLines.Count) { throw 'Final outcome completeness failed.' }
$Json = '[' + [Environment]::NewLine + ($JsonLines -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$JsonValues = ConvertFrom-Json -InputObject $Json
$JsonWeighted = [decimal]0
for ($i=0; $i -lt $JsonValues.Count; $i++) {
    $J = $JsonValues[$i]
    $Row = $OutcomeData[$i]
    if (@($J.PSObject.Properties).Count -ne 3) { throw 'JSON shape failed.' }
    if ($J.name -ne $Names[$Row.ID] -or [decimal]$J.probability -ne [decimal]$Row.Probability -or
        [decimal]$J.fair_value -ne [decimal](D2 $Row.Value)) { throw 'JSON values failed.' }
    $JsonWeighted += [decimal]$J.probability * [decimal]$J.fair_value
}
if ($JsonWeighted -ne $FairValue) { throw 'Fair value does not recompute.' }
$Md += @('',"Weighted fair value $(D2 $FairValue)",'','## Change log','',
    '| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---|---|')
for ($Stage=1; $Stage -le 6; $Stage++) {
    $Effect = [decimal]0
    foreach ($Row in ($ChangeData | Where-Object Stage -eq $Stage)) {
        $Before = $ChangeData | Where-Object { [int]$_.Stage -eq ($Stage-1) -and $_.ID -eq $Row.ID }
        $Change = [decimal]$Row.Fair - [decimal]$Before.Fair
        if ($Change -ne 0) {
            $Md += "| F$Stage | $($Row.ID) | $(D2 $Before.Probability) -> $(D2 $Row.Probability) | $(D2 $Before.Fair) -> $(D2 $Row.Fair) |"
        }
        $Effect += $Change * [decimal]$Row.Probability
    }
    'F' + $Stage + ' exact weighted change ' + $Effect
}
$Md | Set-Content (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
$Json | Set-Content (Join-Path $PSScriptRoot '03-refute-validated-outcomes.json') -Encoding UTF8
$Md
$Json

