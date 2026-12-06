$ErrorActionPreference = 'Stop'
# USD billions except share counts and per-share figures. Source is MarketScreener,
# Boeing Financials, projected annual and quarterly income statements, Dec. 4, 2026.
[decimal]$QuarterStub = 27d / 92d
[decimal]$ShareCount = .829349940
[decimal[]]$RevenueAnnual = @(96.731, 109.274, 121.812)
[decimal[]]$CommonAnnual = @(-1.141, 1.776, 5.196)
[decimal[]]$RevenueFourthQuarter = @(25.577, 29.321, (121.812d - 29.422d - 30.258d - 31.718d))
[decimal[]]$CommonFourthQuarter = @(-.5919, .7525, (5.196d - 1.244d - 1.319d - 1.562d))
$Names = [ordered]@{A='Reliable Ramp';B='Factory Constraint';C='Competitive Displacement';D='Capital Restructuring'}
$Probabilities = [ordered]@{A=.50d;B=.30d;C=.15d;D=.05d}

if ((100d * 1.10d * 1.10d) -ne 121d) { throw 'Decimal test failed' }
$audit = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-audit.json') | ConvertFrom-Json

foreach ($yr in 1, 2) {
    [decimal]$cRevenue = $RevenueAnnual[$yr] + $QuarterStub * ($RevenueFourthQuarter[$yr-1] - $RevenueFourthQuarter[$yr])
    [decimal]$cCommon = $CommonAnnual[$yr] + $QuarterStub * ($CommonFourthQuarter[$yr-1] - $CommonFourthQuarter[$yr])
    # The weighted model includes zero contribution from the estate outcome.
    [decimal]$modelRevenue = 0
    [decimal]$modelCommon = 0
    foreach ($id in 'A', 'B', 'C') {
        $case = $audit.Stages.Corrected.Cases | Where-Object Id -eq $id
        $period = $case.Rows | Where-Object P -eq $yr
        [decimal]$caseRevenue = $period.Sales
        [decimal]$caseCommon = $period.NetIncome
        $modelRevenue += $Probabilities[$id] * $caseRevenue
        $modelCommon += $Probabilities[$id] * $caseCommon
        if ($id -eq 'A') {
            [decimal]$aRevenue = $caseRevenue
            [decimal]$aCommon = $caseCommon
        }
    }
    [decimal]$gap = $cCommon - $aCommon
    [decimal]$scale = ($cRevenue - $aRevenue) * $aCommon / $aRevenue
    [pscustomobject][ordered]@{
        Period = $yr
        ConsensusRevenue = $cRevenue
        ConsensusCommon = $cCommon
        ConsensusEPS = $cCommon / $ShareCount
        WeightedRevenue = $modelRevenue
        WeightedCommon = $modelCommon
        WeightedEPS = $modelCommon / $ShareCount
        ReliableRevenue = $aRevenue
        ReliableCommon = $aCommon
        ReliableEPS = $aCommon / $ShareCount
        NetIncomeGap = $gap
        Scale = $scale
        BasisPlusMargin = $gap - $scale
    } | Format-List
}
