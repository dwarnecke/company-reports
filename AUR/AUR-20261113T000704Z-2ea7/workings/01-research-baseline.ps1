$ErrorActionPreference = 'Stop'

# Aurora Innovation, Inc. research-stage calculations.
# All monetary inputs are USD millions unless stated otherwise.
# Source inputs are transcribed from the company's SEC filings and are
# documented with precise locators in the research report.

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return 'N/M' }
    return ('{0:N1}%' -f (($numerator / $denominator) * 100))
}

# Known arithmetic test required by the analytical policy.
$known = [decimal]3 + [decimal]6 - [decimal]2
if ($known -ne [decimal]7) { throw 'Known arithmetic test failed.' }
Write-Output "Known test: 3 + 6 - 2 = $known"

$fy2025 = [ordered]@{
    Revenue = [decimal]3
    NetIncome = [decimal]-816
    OperatingIncome = [decimal]-901
    DA = [decimal]30
    Capex = [decimal]31
    WorkingCapitalInvestment = [decimal]-58
    SBC = [decimal]188
    CostOfRevenue = [decimal]17
    DerivativeGain = [decimal]29
}
$ytd2026 = [ordered]@{
    Revenue = [decimal]6
    NetIncome = [decimal]-727
    OperatingIncome = [decimal]-767
    DA = [decimal]18
    Capex = [decimal]92
    WorkingCapitalInvestment = [decimal]0
    SBC = [decimal]160
    CostOfRevenue = [decimal]21
    DerivativeGain = [decimal]-4
}
$ytd2025 = [ordered]@{
    Revenue = [decimal]2
    NetIncome = [decimal]-610
    OperatingIncome = [decimal]-663
    DA = [decimal]17
    Capex = [decimal]23
    WorkingCapitalInvestment = [decimal]-40
    SBC = [decimal]140
    CostOfRevenue = [decimal]11
    DerivativeGain = [decimal]12
}

$ttm = [ordered]@{}
foreach ($line in $fy2025.Keys) {
    $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
}

Write-Output ''
Write-Output 'Trailing-twelve-month bridge: FY2025 + 9M2026 - 9M2025'
foreach ($line in $ttm.Keys) {
    Write-Output ("{0}: {1} + {2} - ({3}) = {4}" -f $line, $fy2025[$line], $ytd2026[$line], $ytd2025[$line], $ttm[$line])
}

$ttmGrossProfit = $ttm.Revenue - $ttm.CostOfRevenue
$ttmGrossMargin = Pct $ttmGrossProfit $ttm.Revenue
$ttmOperatingMargin = Pct $ttm.OperatingIncome $ttm.Revenue
$ttmOwnerCashFlow = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment
$normalizedTtmNetIncome = $ttm.NetIncome - $ttm.DerivativeGain
$normalizedTtmOwnerCashFlow = $normalizedTtmNetIncome + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment
Write-Output ''
Write-Output "TTM gross profit: $ttmGrossProfit; gross margin: $ttmGrossMargin"
Write-Output "TTM operating margin: $ttmOperatingMargin"
Write-Output "TTM owner cash flow before one-off normalization: $ttmOwnerCashFlow"
Write-Output "TTM net income excluding derivative gain: $normalizedTtmNetIncome"
Write-Output "TTM owner cash flow excluding derivative gain: $normalizedTtmOwnerCashFlow"

$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]82; OperatingIncome=[decimal]-731; Capex=[decimal]48; DA=[decimal]16; WorkingCapitalInvestment=[decimal]84; SBC=[decimal]220; NetIncome=[decimal]-755 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]68; OperatingIncome=[decimal]-1852; Capex=[decimal]15; DA=[decimal]22; WorkingCapitalInvestment=[decimal]-37; SBC=[decimal]156; NetIncome=[decimal]-1723 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]0; OperatingIncome=[decimal]-835; Capex=[decimal]15; DA=[decimal]21; WorkingCapitalInvestment=[decimal]-23; SBC=[decimal]160; NetIncome=[decimal]-796 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]0; OperatingIncome=[decimal]-786; Capex=[decimal]34; DA=[decimal]21; WorkingCapitalInvestment=[decimal]25; SBC=[decimal]144; NetIncome=[decimal]-748 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]3; OperatingIncome=[decimal]-901; Capex=[decimal]31; DA=[decimal]30; WorkingCapitalInvestment=[decimal]-58; SBC=[decimal]188; NetIncome=[decimal]-816 }
)

Write-Output ''
Write-Output 'Five-year history and ratios'
foreach ($row in $history) {
    Write-Output ("{0}: revenue {1}; op income {2} ({3}); capex {4} ({5}); D&A {6} ({7}); WC investment {8} ({9}); SBC {10} ({11}); net income {12}" -f `
        $row.Year, $row.Revenue, $row.OperatingIncome, (Pct $row.OperatingIncome $row.Revenue), `
        $row.Capex, (Pct $row.Capex $row.Revenue), $row.DA, (Pct $row.DA $row.Revenue), `
        $row.WorkingCapitalInvestment, (Pct $row.WorkingCapitalInvestment $row.Revenue), `
        $row.SBC, (Pct $row.SBC $row.Revenue), $row.NetIncome)
}

$rAndD = @([decimal]697, [decimal]677, [decimal]716, [decimal]676, [decimal]745)
$cumulativeRAndD = [decimal]0
foreach ($amount in $rAndD) { $cumulativeRAndD += $amount }
$shares2022 = [decimal]1166
$sharesSep2026 = [decimal]2015
$shareGrowth = (($sharesSep2026 / $shares2022) - [decimal]1) * [decimal]100
Write-Output ''
Write-Output "2021-2025 cumulative R&D expense: $cumulativeRAndD"
Write-Output ("Shares outstanding growth, Dec. 2022 to Sep. 2026: {0:N1}%" -f $shareGrowth)

$classA = [decimal]1730.329427
$classB = [decimal]290.118430
$rsus = [decimal]109
$options = [decimal]77
$earnout = [decimal]5
$warrantsAtSep30 = [decimal]21
$basicAtCover = $classA + $classB
$dilutedAtValuation = $basicAtCover + $rsus + $options + $earnout
$sep30PotentialIncludingExpiredWarrants = $dilutedAtValuation + $warrantsAtSep30
Write-Output ''
Write-Output "Cover-page basic shares: $classA + $classB = $basicAtCover million"
Write-Output "Potential shares at valuation date, excluding Nov. 3, 2026-expired warrants: $dilutedAtValuation million"
Write-Output "Sep. 30 potential count including then-outstanding warrants: $sep30PotentialIncludingExpiredWarrants million"

$cash = [decimal]141
$shortTermInvestments = [decimal]893
$restrictedCash = [decimal]17
$annualizedOperatingCashUse = [decimal]170 * [decimal]4
$annualizedCapex = [decimal]92 / [decimal]9 * [decimal]12
$minimumOperatingLiquidity = [decimal]800
$unrestrictedLiquidity = $cash + $shortTermInvestments
$excessAssets = $unrestrictedLiquidity - $minimumOperatingLiquidity
Write-Output ''
Write-Output ("Annualized Q3 operating cash use: {0:N1}" -f $annualizedOperatingCashUse)
Write-Output ("Annualized 9M capex: {0:N1}" -f $annualizedCapex)
Write-Output ("Combined run-rate liquidity need: {0:N1}" -f ($annualizedOperatingCashUse + $annualizedCapex))
Write-Output "Unrestricted cash and investments: $unrestrictedLiquidity"
Write-Output "Restricted cash excluded: $restrictedCash"
Write-Output "Judgmental minimum operating liquidity: $minimumOperatingLiquidity"
Write-Output "Excess assets: $excessAssets"

$daaSMiles = [decimal]250000
$daaSFee = [decimal]0.85
$taaSMiles = [decimal]200000
$taaSRevenuePerMile = [decimal]2
Write-Output ''
Write-Output "Illustrative DaaS annual revenue per truck floor: $daaSMiles * $daaSFee = $($daaSMiles * $daaSFee) dollars"
Write-Output "Illustrative TaaS annual revenue per truck: $taaSMiles * $taaSRevenuePerMile = $($taaSMiles * $taaSRevenuePerMile) dollars"
