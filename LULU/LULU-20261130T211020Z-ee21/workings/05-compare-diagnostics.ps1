$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement, November 30, 2026. USD millions.
# Years use Lululemon's fiscal-year convention. Other = pretax income less EBIT.
$annualEstimates = @(
    @{ Sales = [decimal]10465; Net = [decimal]1095; EBIT = [decimal]1504; EBT = [decimal]1547 }
    @{ Sales = [decimal]10339; Net = [decimal]941.7; EBIT = [decimal]1281; EBT = [decimal]1349 }
    @{ Sales = [decimal]10647; Net = [decimal]1020; EBIT = [decimal]1344; EBT = [decimal]1428 }
)
$quarterEstimates = @(
    @{ Sales = [decimal]3256; Net = [decimal]451.5; EBIT = [decimal]633.8; EBT = [decimal]645.2 }
    @{ Sales = [decimal]3231; Net = [decimal]418.8; EBIT = [decimal]572.9; EBT = [decimal]596.8 }
)
$fy27FirstThreeSales = [decimal[]]@(2331, 2338, 2297)
$fy27FirstThreeNet = [decimal[]]@(140, 201.8, 93.83)

# Morningstar June 12, 2025 report, page 16. These inputs are historical diagnostics only.
$archivedWacc = [decimal]0.095
$archivedShares = [decimal]118
$archivedFirstPerpetuityYear = 15
$archivedEquity = [decimal]34966
$currentOutsideValue = [decimal]255
$archivedOutsideValue = [decimal]305

# Altamira Equity, November 29, 2026 report and public valuation methodology.
$altamiraRate = [decimal]0.09
$altamiraGrowth = [decimal]0.025
$altamiraOutsideValue = [decimal]312.99
$filedOperatingLeaseLiabilities = [decimal]2141.1

function Rebase-FiscalYear([decimal]$annual, [decimal]$oldQ4, [decimal]$newQ4, [decimal]$holidayFraction) {
    return $annual + $holidayFraction * ($oldQ4 - $newQ4)
}

if ((Rebase-FiscalYear 100 40 20 0.5) -ne [decimal]110) { throw 'The fiscal-period rebase check failed.' }

$refutePath = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$null = . $refutePath
$goingConcern = @('A', 'B', 'C')
$goingConcernOdds = Total @($odds.A, $odds.B, $odds.C)
$remainingHoliday = 1 - $earlyQuarter
Write-Output ('Reporting bases, TTM operating cash flow less capex / August lease-inclusive net debt / historical Morningstar equity divided by published shares: ' +
    (Display @(($ttm.CFO - $ttm.Capex), ($filedOperatingLeaseLiabilities - $cash), ($archivedEquity / $archivedShares))))

$annualOtherFY27 = $annualEstimates[1].EBT - $annualEstimates[1].EBIT
$annualOtherFY28 = $annualEstimates[2].EBT - $annualEstimates[2].EBIT
$estimatedFinalQuarter = @{
    Sales = $quarterEstimates[1].Sales * $annualEstimates[2].Sales / $annualEstimates[1].Sales
    Net = $quarterEstimates[1].Net * $annualEstimates[2].Net / $annualEstimates[1].Net
    EBIT = $quarterEstimates[1].EBIT * $annualEstimates[2].EBIT / $annualEstimates[1].EBIT
    EBT = 0
}
$estimatedFinalQuarter.EBT = $estimatedFinalQuarter.EBIT +
    ($quarterEstimates[1].EBT - $quarterEstimates[1].EBIT) * $annualOtherFY28 / $annualOtherFY27
$quarterEstimates += $estimatedFinalQuarter
Write-Output ('FY28 Q4 proxy, sales / net / EBIT / pretax: ' +
    (Display @($estimatedFinalQuarter.Sales, $estimatedFinalQuarter.Net, $estimatedFinalQuarter.EBIT, $estimatedFinalQuarter.EBT)))

foreach ($period in 1..2) {
    $rebased = @{}
    foreach ($metric in @('Sales', 'Net', 'EBIT', 'EBT')) {
        $rebased[$metric] = Rebase-FiscalYear $annualEstimates[$period][$metric] `
            $quarterEstimates[$period - 1][$metric] $quarterEstimates[$period][$metric] $remainingHoliday
    }
    $alternativeC = $correctedValues.C.Rows[$period - 1]
    $weightedSales = [decimal]0
    $weightedNet = [decimal]0
    foreach ($id in $goingConcern) {
        $projection = $correctedValues[$id].Rows[$period - 1]
        $weightedSales += $odds[$id] * $projection.Sales
        $weightedNet += $odds[$id] * $projection.Net
        Write-Output ("P$period outcome $id sales / net / EPS / EBIT: " +
            (Display @($projection.Sales, $projection.Net, ($projection.Net / $shares), $projection.EBIT)))
    }
    $netGap = $rebased.Net - $alternativeC.Net
    $pretaxOther = $rebased.EBT - $rebased.EBIT
    $consensusRetention = $rebased.Net / $rebased.EBT
    $modelOther = $alternativeC.Net - $alternativeC.NOPAT
    $basis = $pretaxOther * $consensusRetention - $modelOther
    $scale = ($rebased.Sales - $alternativeC.Sales) * $alternativeC.Net / $alternativeC.Sales
    $margin = $netGap - $basis - $scale
    Match-Value ($basis + $scale + $margin) $netGap "P$period net income bridge"
    Write-Output ("P$period consensus sales / net / EPS / EBIT / EBT: " +
        (Display @($rebased.Sales, $rebased.Net, ($rebased.Net / $shares), $rebased.EBIT, $rebased.EBT)))
    Write-Output ("P$period weighted conditional sales / net / EPS: " +
        (Display @(($weightedSales / $goingConcernOdds), ($weightedNet / $goingConcernOdds),
        ($weightedNet / $goingConcernOdds / $shares))))
    Write-Output ("P$period weighted going-concern contribution sales / net / EPS: " +
        (Display @($weightedSales, $weightedNet, ($weightedNet / $shares))))
    Write-Output ("P$period net gap / basis proxy / scale / margin residual: " +
        (Display @($netGap, $basis, $scale, $margin) '0.000000'))
    Write-Output ("P$period pretax other / after-tax retention / C net margin / consensus operating earnings after tax: " +
        (Display @($pretaxOther, $consensusRetention, ($alternativeC.Net / $alternativeC.Sales), ($rebased.Net - $basis)) '0.000000'))
}

$fy27QuarterlySales = (Total $fy27FirstThreeSales) + $quarterEstimates[1].Sales
$fy27QuarterlyNet = (Total $fy27FirstThreeNet) + $quarterEstimates[1].Net
$p1QuarterSales = Rebase-FiscalYear $fy27QuarterlySales $quarterEstimates[0].Sales $quarterEstimates[1].Sales $remainingHoliday
$p1QuarterNet = Rebase-FiscalYear $fy27QuarterlyNet $quarterEstimates[0].Net $quarterEstimates[1].Net $remainingHoliday
Write-Output ('FY27 quarter totals / diagnostic P1 sales, net and EPS: ' +
    (Display @($fy27QuarterlySales, $fy27QuarterlyNet, $p1QuarterSales, $p1QuarterNet, ($p1QuarterNet / $shares))))

function Value-MethodBridge([decimal]$discountRate, [decimal]$shareCount, [bool]$competitivePerpetuity,
        [int]$firstPerpetuityYear = 11, [switch]$ShowOutcomes,
        [Nullable[decimal]]$terminalGrowthOverride, [switch]$GrowLastOwnerCashFlow) {
    $aggregate = $odds.D * $floorD
    foreach ($id in $goingConcern) {
        $caseValue = $correctedValues[$id]
        $runningNopat = $caseValue.Rows[9].NOPAT
        $longRunGrowth = $caseValue.NextNOPAT / $runningNopat - 1
        if ($null -ne $terminalGrowthOverride) { $longRunGrowth = $terminalGrowthOverride }
        $discountFactor = [decimal]1
        $operatingPV = [decimal]0
        foreach ($row in $caseValue.Rows) {
            $discountFactor *= 1 + $discountRate
            $firmCashFlow = $row.NOPAT - $row.Investment
            Match-Value $firmCashFlow $row.Owner "$id firm and owner cash-flow check"
            $operatingPV += $firmCashFlow / $discountFactor
        }

        $matureReturn = $caseValue.R
        if ($competitivePerpetuity) { $matureReturn = $discountRate }
        for ($period = 11; $period -lt $firstPerpetuityYear; $period++) {
            $excessReturnShare = [decimal]($firstPerpetuityYear - $period) / ($firstPerpetuityYear - 10)
            $fadeReturn = $matureReturn + ($caseValue.R - $matureReturn) * $excessReturnShare
            $runningNopat *= 1 + $longRunGrowth
            $discountFactor *= 1 + $discountRate
            $operatingPV += $runningNopat * (1 - $longRunGrowth / $fadeReturn) / $discountFactor
        }
        $terminalCashFlow = $runningNopat * (1 + $longRunGrowth) * (1 - $longRunGrowth / $matureReturn)
        if ($GrowLastOwnerCashFlow) { $terminalCashFlow = $caseValue.Rows[9].Owner * (1 + $longRunGrowth) }
        $terminalPV = $terminalCashFlow / ($discountRate - $longRunGrowth) / $discountFactor
        $shareValue = [Math]::Max([decimal]0, ($operatingPV + $terminalPV + $surplus) / $shareCount)
        $aggregate += $odds[$id] * $shareValue
        if ($ShowOutcomes) {
            Write-Host ("$id diagnostic per-share value / terminal cash flow: " + (Display @($shareValue, $terminalCashFlow)))
        }
    }
    return $aggregate
}

$firmBasis = Value-MethodBridge $r $shares $false
Match-Value $firmBasis $correctedWeighted 'Starting bridge value'
$endExcessReturn = Value-MethodBridge $r $shares $true -ShowOutcomes
$pastRate = Value-MethodBridge $archivedWacc $shares $false
$pastShares = Value-MethodBridge $archivedWacc $archivedShares $false
$pastEndExcessReturn = Value-MethodBridge $archivedWacc $archivedShares $true
$pastFade = Value-MethodBridge $archivedWacc $archivedShares $true $archivedFirstPerpetuityYear
$altamiraRateStep = Value-MethodBridge $altamiraRate $shares $false
$altamiraGrowthStep = Value-MethodBridge $altamiraRate $shares $false -TerminalGrowthOverride $altamiraGrowth
$altamiraTerminalStep = Value-MethodBridge $altamiraRate $shares $false -TerminalGrowthOverride $altamiraGrowth -GrowLastOwnerCashFlow

Write-Output ('Current Morningstar diagnostic base / firm / mature / disclosed less diagnostic: ' +
    (Display @($correctedWeighted, $firmBasis, $endExcessReturn, ($currentOutsideValue - $endExcessReturn)) '0.000000'))
Write-Output ('Historical Morningstar diagnostic WACC / shares / mature / fade / disclosed less diagnostic: ' +
    (Display @($pastRate, $pastShares, $pastEndExcessReturn, $pastFade, ($archivedOutsideValue - $pastFade)) '0.000000'))
Write-Output ('Per-share changes, current mature / old WACC / old shares / old mature / old fade: ' +
    (Display @(($endExcessReturn - $firmBasis), ($pastRate - $firmBasis), ($pastShares - $pastRate),
    ($pastEndExcessReturn - $pastShares), ($pastFade - $pastEndExcessReturn)) '0.000000'))
Write-Output ('Altamira diagnostic rate / growth / terminal formula / disclosed less diagnostic: ' +
    (Display @($altamiraRateStep, $altamiraGrowthStep, $altamiraTerminalStep,
    ($altamiraOutsideValue - $altamiraTerminalStep)) '0.000000'))
Write-Output ('Altamira per-share changes, rate / growth / terminal formula: ' +
    (Display @(($altamiraRateStep - $firmBasis), ($altamiraGrowthStep - $altamiraRateStep),
    ($altamiraTerminalStep - $altamiraGrowthStep)) '0.000000'))
