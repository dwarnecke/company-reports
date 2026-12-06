$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# LEN compare-stage calculations. USD millions except per-share values.
# Consensus is MarketScreener's November 11, 2026 table, linearly re-based
# from November 30 fiscal years to the model's November 15 period ends.

[decimal]$known = (([decimal]100 + [decimal]50 - [decimal]25) / [decimal]5)
if ($known -ne [decimal]25) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "SELF TEST: (100 + 50 - 25) / 5 = $known (expected 25)"

[decimal]$shares = [decimal]237.900239
[decimal]$outsideShares = [decimal]247.0
[decimal]$rModel = [decimal]0.0956
[decimal]$rOutside = [decimal]0.1000
[decimal]$rHenry = [decimal]0.0986
[decimal]$g = [decimal]0.0300
[decimal]$gHenry = [decimal]0.0200
[decimal]$excessAssets = [decimal]959.984
[decimal]$L = [decimal]4297.251 / [decimal]24896.226
[decimal]$terminalInterestRate = [decimal]0.055
[decimal]$taxRate = [decimal]0.25
[decimal]$nciRevenueRatio = [decimal]0.0003

$probabilities = [ordered]@{
    O1 = [decimal]0.27
    O2 = [decimal]0.50
    O3 = [decimal]0.21
    O4 = [decimal]0.02
}

$consensusFiscal = [ordered]@{
    FY2026 = [pscustomobject]@{ Revenue = [decimal]31471; NetIncome = [decimal]1166 }
    FY2027 = [pscustomobject]@{ Revenue = [decimal]32054; NetIncome = [decimal]1154 }
    FY2028 = [pscustomobject]@{ Revenue = [decimal]34011; NetIncome = [decimal]1508 }
}

function Rebase([decimal]$earlier, [decimal]$later, [int]$earlierDays, [int]$earlierYearDays, [int]$laterDays, [int]$laterYearDays) {
    return ($earlier * [decimal]$earlierDays / [decimal]$earlierYearDays) +
           ($later * [decimal]$laterDays / [decimal]$laterYearDays)
}

$consensus = @(
    [pscustomobject]@{
        Period = 1; EndDate = '2027-11-15'
        Revenue = Rebase $consensusFiscal.FY2026.Revenue $consensusFiscal.FY2027.Revenue 15 365 350 365
        NetIncome = Rebase $consensusFiscal.FY2026.NetIncome $consensusFiscal.FY2027.NetIncome 15 365 350 365
    },
    [pscustomobject]@{
        Period = 2; EndDate = '2028-11-15'
        Revenue = Rebase $consensusFiscal.FY2027.Revenue $consensusFiscal.FY2028.Revenue 15 365 351 366
        NetIncome = Rebase $consensusFiscal.FY2027.NetIncome $consensusFiscal.FY2028.NetIncome 15 365 351 366
    }
)
foreach ($row in $consensus) { $row | Add-Member -NotePropertyName EPS -NotePropertyValue ($row.NetIncome / $shares) }

$schedules = [ordered]@{}
foreach ($id in 'O1','O2','O3','O4') {
    $schedules[$id] = Import-Csv -LiteralPath (Join-Path $PSScriptRoot ("03-model-{0}-schedule.csv" -f $id.ToLowerInvariant()))
}

$modelComparison = @()
foreach ($period in 1,2) {
    [decimal]$weightedRevenue = [decimal]0
    [decimal]$weightedNetIncome = [decimal]0
    foreach ($id in 'O1','O2','O3','O4') {
        $row = $schedules[$id] | Where-Object { [int]$_.T -eq $period }
        $weightedRevenue += $probabilities[$id] * [decimal]$row.Revenue
        $weightedNetIncome += $probabilities[$id] * [decimal]$row.NetIncomeCommon
    }
    $o2 = $schedules.O2 | Where-Object { [int]$_.T -eq $period }
    $modelComparison += [pscustomobject]@{
        Period = $period; Series = 'Probability-weighted model'
        Revenue = $weightedRevenue; NetIncome = $weightedNetIncome; EPS = $weightedNetIncome / $shares
    }
    $modelComparison += [pscustomobject]@{
        Period = $period; Series = 'O2 Incentive Equilibrium'
        Revenue = [decimal]$o2.Revenue; NetIncome = [decimal]$o2.NetIncomeCommon; EPS = [decimal]$o2.NetIncomeCommon / $shares
    }
}

$gapRows = @()
foreach ($period in 1,2) {
    $c = $consensus | Where-Object { $_.Period -eq $period }
    $o2 = $schedules.O2 | Where-Object { [int]$_.T -eq $period }
    [decimal]$o2Margin = [decimal]$o2.NetIncomeCommon / [decimal]$o2.Revenue
    [decimal]$gap = $c.NetIncome - [decimal]$o2.NetIncomeCommon
    [decimal]$scale = ($c.Revenue - [decimal]$o2.Revenue) * $o2Margin
    [decimal]$residual = $gap - $scale
    $gapRows += [pscustomobject]@{
        Period = $period; GapConsensusLessO2 = $gap; O2NetMargin = $o2Margin
        Scale = $scale; ResidualMarginPlusUnknownBasis = $residual
    }
}

function DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = [decimal]1
    for ($i = 1; $i -le $period; $i++) { $factor *= ([decimal]1 + $rate) }
    return [decimal]1 / $factor
}

function RevalueOperating([string]$id, [decimal]$rate, [decimal]$growth = $g, [int]$horizon = 10) {
    $rows = $schedules[$id]
    [decimal]$pvExplicit = [decimal]0
    foreach ($row in ($rows | Select-Object -First $horizon)) {
        $pvExplicit += [decimal]$row.OwnerCash * (DiscountFactor $rate ([int]$row.T))
    }
    $last = $rows[$horizon - 1]
    [decimal]$lastRevenue = [decimal]$last.Revenue
    [decimal]$terminalRevenue = $lastRevenue * ([decimal]1 + $growth)
    [decimal]$ebitMargin = [decimal]$last.EBIT / $lastRevenue
    [decimal]$daRatio = [decimal]$last.DandA / $lastRevenue
    [decimal]$capexRatio = [decimal]$last.Capex / $lastRevenue
    [decimal]$wcRatio = [decimal]$last.WCInvestment / $lastRevenue
    [decimal]$otherRatio = [decimal]$last.OtherReinvestment / $lastRevenue
    [decimal]$terminalEbit = $terminalRevenue * $ebitMargin
    [decimal]$terminalInterest = [decimal]$last.EndingDebt * $terminalInterestRate
    [decimal]$terminalPretax = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt [decimal]0) { $terminalPretax * $taxRate } else { [decimal]0 }
    [decimal]$terminalNci = if ($terminalPretax -gt [decimal]0) { $terminalRevenue * $nciRevenueRatio } else { [decimal]0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax - $terminalNci
    [decimal]$terminalDa = $terminalRevenue * $daRatio
    [decimal]$terminalCapex = $terminalRevenue * $capexRatio
    [decimal]$terminalWc = $terminalRevenue * $wcRatio
    [decimal]$terminalOther = $terminalRevenue * $otherRatio
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    [decimal]$terminalBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($rate - $growth)
    [decimal]$unflooredEquity = $pvExplicit + $terminalValue * (DiscountFactor $rate $horizon) + $excessAssets
    [decimal]$equity = if ($unflooredEquity -gt [decimal]0) { $unflooredEquity } else { [decimal]0 }
    return [pscustomobject]@{ Id=$id; Rate=$rate; Equity=$equity; PerShare=$equity/$shares; TerminalOwnerCash=$terminalOwnerCash }
}

function RevalueDefault([decimal]$rate) {
    [decimal]$pv = [decimal]0
    foreach ($row in $schedules.O4) { $pv += [decimal]$row.OwnerCash * (DiscountFactor $rate ([int]$row.T)) }
    [decimal]$unflooredEquity = $pv + $excessAssets
    [decimal]$equity = if ($unflooredEquity -gt [decimal]0) { $unflooredEquity } else { [decimal]0 }
    return [pscustomobject]@{ Id='O4'; Rate=$rate; Equity=$equity; PerShare=$equity/$shares }
}

$rateBridge = @()
[decimal]$weightedModelRate = [decimal]0
[decimal]$weightedOutsideRate = [decimal]0
foreach ($id in 'O1','O2','O3') {
    $modelRateValue = RevalueOperating $id $rModel $g 10
    $outsideRateValue = RevalueOperating $id $rOutside $g 10
    $weightedModelRate += $probabilities[$id] * $modelRateValue.PerShare
    $weightedOutsideRate += $probabilities[$id] * $outsideRateValue.PerShare
    $rateBridge += [pscustomobject]@{
        Id=$id; ModelRateValue=$modelRateValue.PerShare; OutsideRateValue=$outsideRateValue.PerShare
        Effect=$outsideRateValue.PerShare-$modelRateValue.PerShare
    }
}
$modelDefault = RevalueDefault $rModel
$outsideDefault = RevalueDefault $rOutside
$weightedModelRate += $probabilities.O4 * $modelDefault.PerShare
$weightedOutsideRate += $probabilities.O4 * $outsideDefault.PerShare
$rateBridge += [pscustomobject]@{ Id='O4'; ModelRateValue=$modelDefault.PerShare; OutsideRateValue=$outsideDefault.PerShare; Effect=$outsideDefault.PerShare-$modelDefault.PerShare }

$shareBridge = @()
[decimal]$weightedOutsideShares = [decimal]0
foreach ($id in 'O1','O2','O3') {
    $value = RevalueOperating $id $rModel $g 10
    [decimal]$outsidePerShare = $value.Equity / $outsideShares
    $weightedOutsideShares += $probabilities[$id] * $outsidePerShare
    $shareBridge += [pscustomobject]@{ Id=$id; ModelSharesValue=$value.PerShare; OutsideSharesValue=$outsidePerShare; Effect=$outsidePerShare-$value.PerShare }
}
$weightedOutsideShares += $probabilities.O4 * ($modelDefault.Equity / $outsideShares)
$shareBridge += [pscustomobject]@{ Id='O4'; ModelSharesValue=$modelDefault.PerShare; OutsideSharesValue=$modelDefault.Equity/$outsideShares; Effect=($modelDefault.Equity/$outsideShares)-$modelDefault.PerShare }

function WeightedOperatingDiagnostic([decimal]$rate, [decimal]$growth, [int]$horizon, [decimal]$shareCount) {
    [decimal]$weighted = [decimal]0
    $outcomes = @()
    foreach ($id in 'O1','O2','O3') {
        $value = RevalueOperating $id $rate $growth $horizon
        [decimal]$perShare = $value.Equity / $shareCount
        $weighted += $probabilities[$id] * $perShare
        $outcomes += [pscustomobject]@{ Id=$id; PerShare=$perShare }
    }
    $default = RevalueDefault $rate
    [decimal]$defaultPerShare = $default.Equity / $shareCount
    $weighted += $probabilities.O4 * $defaultPerShare
    $outcomes += [pscustomobject]@{ Id='O4'; PerShare=$defaultPerShare }
    return [pscustomobject]@{ Weighted=$weighted; Outcomes=$outcomes }
}

$modelDiagnostic = WeightedOperatingDiagnostic $rModel $g 10 $shares
$henryRateDiagnostic = WeightedOperatingDiagnostic $rHenry $g 10 $shares
$henryGrowthDiagnostic = WeightedOperatingDiagnostic $rModel $gHenry 10 $shares
$fiveYearDiagnostic = WeightedOperatingDiagnostic $rModel $g 5 $shares
[decimal]$henryShares = [decimal]260.3
$henrySharesDiagnostic = WeightedOperatingDiagnostic $rModel $g 10 $henryShares

$methodBridgeRows = @()
foreach ($spec in @(
    [pscustomobject]@{ Method='Henry Fund'; Convention='Discount rate 9.56% to 9.86%'; Diagnostic=$henryRateDiagnostic },
    [pscustomobject]@{ Method='Henry Fund'; Convention='Terminal growth 3.00% to 2.00%'; Diagnostic=$henryGrowthDiagnostic },
    [pscustomobject]@{ Method='Henry Fund'; Convention='Explicit horizon 10 years to 5 years'; Diagnostic=$fiveYearDiagnostic },
    [pscustomobject]@{ Method='Henry Fund'; Convention='Shares 237.900239m to 260.3m'; Diagnostic=$henrySharesDiagnostic }
)) {
    foreach ($baseOutcome in $modelDiagnostic.Outcomes) {
        $changedOutcome = $spec.Diagnostic.Outcomes | Where-Object { $_.Id -eq $baseOutcome.Id }
        $methodBridgeRows += [pscustomobject]@{
            Method=$spec.Method; Convention=$spec.Convention; Outcome=$baseOutcome.Id
            Base=$baseOutcome.PerShare; Changed=$changedOutcome.PerShare; Effect=$changedOutcome.PerShare-$baseOutcome.PerShare
        }
    }
    $methodBridgeRows += [pscustomobject]@{
        Method=$spec.Method; Convention=$spec.Convention; Outcome='Weighted'
        Base=$modelDiagnostic.Weighted; Changed=$spec.Diagnostic.Weighted; Effect=$spec.Diagnostic.Weighted-$modelDiagnostic.Weighted
    }
}

Write-Output ''
Write-Output 'CONSENSUS RE-BASE'
$consensus | Format-Table Period,EndDate,Revenue,NetIncome,EPS -AutoSize | Out-String -Width 180 | Write-Output
Write-Output 'MODEL COMPARISON'
$modelComparison | Format-Table Period,Series,Revenue,NetIncome,EPS -AutoSize | Out-String -Width 180 | Write-Output
Write-Output 'GAP DECOMPOSITION (basis is not separately observable; residual includes margin plus unknown basis)'
$gapRows | Format-Table Period,GapConsensusLessO2,O2NetMargin,Scale,ResidualMarginPlusUnknownBasis -AutoSize | Out-String -Width 180 | Write-Output
Write-Output '10.00% RATE DIAGNOSTIC'
$rateBridge | Format-Table Id,ModelRateValue,OutsideRateValue,Effect -AutoSize | Out-String -Width 180 | Write-Output
Write-Output ("Weighted: model rate={0:N6}; 10.00%={1:N6}; effect={2:N6}" -f $weightedModelRate,$weightedOutsideRate,($weightedOutsideRate-$weightedModelRate))
Write-Output '247.0M SHARE DIAGNOSTIC'
$shareBridge | Format-Table Id,ModelSharesValue,OutsideSharesValue,Effect -AutoSize | Out-String -Width 180 | Write-Output
Write-Output ("Weighted: model shares={0:N6}; 247.0m={1:N6}; effect={2:N6}" -f $weightedModelRate,$weightedOutsideShares,($weightedOutsideShares-$weightedModelRate))
Write-Output 'HENRY FUND CONVENTION DIAGNOSTICS (each changed alone)'
Write-Output ("WACC/r 9.56% to 9.86%: {0:N6} to {1:N6}; effect={2:N6}" -f $modelDiagnostic.Weighted,$henryRateDiagnostic.Weighted,($henryRateDiagnostic.Weighted-$modelDiagnostic.Weighted))
Write-Output ("Terminal growth 3.00% to 2.00%: {0:N6} to {1:N6}; effect={2:N6}" -f $modelDiagnostic.Weighted,$henryGrowthDiagnostic.Weighted,($henryGrowthDiagnostic.Weighted-$modelDiagnostic.Weighted))
Write-Output ("Explicit horizon 10 years to 5 years, terminal at year-5 ratios: {0:N6} to {1:N6}; effect={2:N6}" -f $modelDiagnostic.Weighted,$fiveYearDiagnostic.Weighted,($fiveYearDiagnostic.Weighted-$modelDiagnostic.Weighted))
Write-Output ("Shares 237.900239m to 260.3m: {0:N6} to {1:N6}; effect={2:N6}" -f $modelDiagnostic.Weighted,$henrySharesDiagnostic.Weighted,($henrySharesDiagnostic.Weighted-$modelDiagnostic.Weighted))
$methodBridgeRows | Format-Table Method,Convention,Outcome,Base,Changed,Effect -AutoSize | Out-String -Width 220 | Write-Output

$consensus | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '05-compare-consensus.csv')
$modelComparison | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '05-compare-model-periods.csv')
$gapRows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '05-compare-gaps.csv')
$rateBridge | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '05-compare-rate-bridge.csv')
$shareBridge | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '05-compare-share-bridge.csv')
$methodBridgeRows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '05-compare-method-bridge.csv')
