[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
[decimal]$dilutedShares = 0.912225454

# USD billions. MarketScreener projected annual and quarterly income statements,
# retrieved December 11, 2026. The actual September YTD inputs are from the Q3 10-Q.
$inputs = @(
    @{ Measure='Revenue'; Ytd26=[decimal]3.799; FY26=[decimal]5.316; FY27=[decimal]6.879; FY28=[decimal]7.990; Q427=[decimal]1.847; Q128=[decimal]1.817; Q228=[decimal]1.931; Q328=[decimal]1.985 },
    @{ Measure='Common net income'; Ytd26=[decimal]1.379; FY26=[decimal]1.924; FY27=[decimal]2.699; FY28=[decimal]3.279; Q427=[decimal]0.7166; Q128=[decimal]0.707; Q228=[decimal]0.7657; Q328=[decimal]0.8102 },
    @{ Measure='Operating income'; Ytd26=[decimal]1.670; FY26=[decimal]2.376; FY27=[decimal]3.484; FY28=[decimal]4.277; Q427=[decimal]0.9453; Q128=[decimal]0.9572; Q228=[decimal]1.018; Q328=[decimal]1.068 }
)

$stub = [decimal]20/92
if (([decimal]23/92) -ne [decimal]0.25) { throw 'Known quarter stub check failed.' }
$rebased = @{}
foreach ($row in $inputs) {
    [decimal]$q426 = $row.FY26-$row.Ytd26
    [decimal]$q428 = $row.FY28-$row.Q128-$row.Q228-$row.Q328
    $rebased[$row.Measure]=@{
        P1=$row.FY27+($q426-$row.Q427)*$stub
        P2=$row.FY28+($row.Q427-$q428)*$stub
        Q426=$q426
        Q428=$q428
    }
}

$cases = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$broad = $cases | Where-Object ID -eq 'O1'
$broadSchedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-O1-schedule.csv')
foreach ($period in 1,2) {
    $periodKey = "P$period"
    $revKey = "P${period}Rev"
    $niKey = "P${period}NI"
    [decimal]$weightedRevenue=0
    [decimal]$weightedIncome=0
    foreach ($case in $cases) {
        $weightedRevenue+=[decimal]$case.Probability*[decimal]$case.$revKey
        $weightedIncome+=[decimal]$case.Probability*[decimal]$case.$niKey
    }
    [decimal]$streetRevenue=$rebased['Revenue'][$periodKey]
    [decimal]$streetIncome=$rebased['Common net income'][$periodKey]
    [decimal]$streetOperating=$rebased['Operating income'][$periodKey]
    [decimal]$broadRevenue=$broad.$revKey
    [decimal]$broadIncome=$broad.$niKey
    [decimal]$broadOperating=$broadSchedule[$period-1].OpIncome
    [decimal]$gap=$streetIncome-$broadIncome
    [decimal]$scale=($streetRevenue-$broadRevenue)*$broadIncome/$broadRevenue
    [decimal]$residual=$gap-$scale
    [pscustomobject]@{
        Period=$periodKey; StreetRevenue=$streetRevenue; StreetNetIncome=$streetIncome
        StreetEPS=$streetIncome/$dilutedShares; WeightedRevenue=$weightedRevenue
        WeightedNetIncome=$weightedIncome; WeightedEPS=$weightedIncome/$dilutedShares
        BroadRevenue=$broadRevenue; BroadNetIncome=$broadIncome; BroadEPS=$broadIncome/$dilutedShares
        IncomeGap=$gap; Scale=$scale; BasisPlusMargin=$residual
        StreetOperating=$streetOperating; BroadOperating=$broadOperating
        StreetOperatingMargin=$streetOperating/$streetRevenue; BroadOperatingMargin=$broadOperating/$broadRevenue
    } | Format-List
}
