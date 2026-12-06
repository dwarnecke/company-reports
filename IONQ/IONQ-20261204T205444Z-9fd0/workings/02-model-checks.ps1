$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Inputs in USD millions. SEC Cadence 2025 10-K consolidated statements.
$cadenceEbit = [decimal]1492.042
$cadenceFY25 = 5474.181,2480.150,3001.317
$cadenceFY24 = 4673.578,2476.183,2644.030
$cadenceTax = [decimal]0.25
$fy26Q2CashUse = [decimal]254.8
$fy26Q3CashUse = [decimal]570.318
$quarterDaysBeforeStart = [decimal]65
$fy25PretaxLoss = [decimal]556.693
$fy25TaxBenefit = [decimal]44.572
$fy25DeferredTaxBenefit = [decimal]44.868
$nineMonthPretaxLoss = [decimal]655.027
$nineMonthTaxBenefit = [decimal]154.151
$nineMonthDeferredTaxBenefit = [decimal]154.797
$comparableP5 = @{A=2500;B=1500;C=900;E=500}
$comparableP10 = @{A=8500;B=3000;C=1200;E=650}

if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) { throw 'Decimal check failed.' }
$capital25 = [decimal]$cadenceFY25[0] + [decimal]$cadenceFY25[1] - [decimal]$cadenceFY25[2]
$capital24 = [decimal]$cadenceFY24[0] + [decimal]$cadenceFY24[1] - [decimal]$cadenceFY24[2]
$avgCapital = ($capital25 + $capital24) / 2
'Cadence FY25/24 capital and FY25 illustrative ROIC: {0:F3} / {1:F3}; {2:P2}' -f $capital25,$capital24,($cadenceEbit * (1 - $cadenceTax) / $avgCapital)
'Q3 operating cash use and its 65/92 run rate: {0:F3}; {1:F3}' -f ($fy26Q3CashUse-$fy26Q2CashUse),(($fy26Q3CashUse-$fy26Q2CashUse)*$quarterDaysBeforeStart/$q4Days)
'FY25 and 9M26 effective tax rates and current tax expense: {0:P2}; {1:P2}; {2:F3}; {3:F3}' -f ($fy25TaxBenefit/$fy25PretaxLoss),($nineMonthTaxBenefit/$nineMonthPretaxLoss),($fy25DeferredTaxBenefit-$fy25TaxBenefit),($nineMonthDeferredTaxBenefit-$nineMonthTaxBenefit)

foreach ($id in 'A','B','C','E') {
    $rows = Import-Csv (Join-Path $PSScriptRoot "02-model-outcome-$id.csv")
    $p5 = [decimal]$rows[4].Sales
    $p10 = [decimal]$rows[9].Sales
    $lastGrowth = [decimal]$rows[-1].Growth
    $delta5 = $p5 / [decimal]$comparableP5[$id] - 1
    $delta10 = $p10 / [decimal]$comparableP10[$id] - 1
    if ([Math]::Abs($delta5) -gt [decimal]0.25 -or [Math]::Abs($delta10) -gt [decimal]0.25) { throw "Research endpoint variance in $id." }
    if ([Math]::Abs($lastGrowth - $growth) -gt [decimal]0.02) { throw "Exit growth outside the fade band in $id." }
    foreach ($row in $rows) {
        $assets = [decimal]$row.MinimumCash + [decimal]$row.Wc + [decimal]$row.PlatformPpe + [decimal]$row.FoundryPpe + [decimal]$row.Software + [decimal]$row.AcquiredIntangible + [decimal]$row.Goodwill + [decimal]$row.OtherNetOperating - $openingPension
        if ([Math]::Abs($assets - [decimal]$row.Debt - [decimal]$row.Equity) -gt [decimal]0.000001) { throw "Exported balance sheet fails for $id." }
        if ([Math]::Abs([decimal]$row.Net - [decimal]$row.NetInvestment + [decimal]$row.Borrow - [decimal]$row.CF) -gt [decimal]0.000001) { throw "Exported cash flow fails for $id." }
    }
    '{0} P5 / P10 and variances: {1:F2} / {2:F2}; {3:P2} / {4:P2}. Exit growth: {5:P2}' -f $id,$p5,$p10,$delta5,$delta10,$lastGrowth
    '| P | Compute S/U/F | Adj./security | Foundry W/D/T | Revenue | COGS/R&D/SG&A/SBC | D&A | EBIT% | Interest/tax/NCI | NI common | Capex/WC/other | Borrow | Owner CF | PV |'
    '|---|---|---|---|---:|---|---:|---:|---|---:|---|---:|---:|---:|'
    foreach ($x in $rows) {
        '| {0} | {1:F0}/{2:F0}/{3:F0} | {4:F0}/{5:F0} | {6:F0}/{7:F0}/{8:F0} | {9:F0} | {10:F0}/{11:F0}/{12:F0}/{13:F0} | {14:F0} | {15:P1} | {16:F0}/{17:F0}/{18:F0} | {19:F0} | {20:F0}/{21:F0}/{22:F0} | {23:F0} | {24:F0} | {25:F0} |' -f $x.Period,([decimal]$x.System),([decimal]$x.Usage),([decimal]$x.Programs),([decimal]$x.Adjacent),([decimal]$x.Security),([decimal]$x.Wafer),([decimal]$x.Dev),([decimal]$x.Tools),([decimal]$x.Sales),([decimal]$x.Cogs),([decimal]$x.RD),([decimal]$x.SGA),([decimal]$x.SBC),([decimal]$x.DA),([decimal]$x.Margin),([decimal]$x.Interest),([decimal]$x.Tax),([decimal]$x.NCI),([decimal]$x.Net),([decimal]$x.Capex),([decimal]$x.WcChange),([decimal]$x.Other),([decimal]$x.Borrow),([decimal]$x.CF),([decimal]$x.Pv)
    }
    '| P | WC | PP&E | Intangible | Goodwill | Other net operating | Debt | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $rows) {
        '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5:F0} | {6:F0} | {7:F0} |' -f $x.Period,([decimal]$x.Wc),([decimal]$x.PlatformPpe+[decimal]$x.FoundryPpe),([decimal]$x.Software+[decimal]$x.AcquiredIntangible),([decimal]$x.Goodwill),([decimal]$x.OtherNetOperating),([decimal]$x.Debt),([decimal]$x.Equity)
    }
}
