# Build-A-Bear Workshop (BBW) research-stage calculations.
# Monetary inputs are USD millions unless stated otherwise. All inputs come from
# the filed financial statements identified in the accompanying research memo.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return 'n/m' }
    return ('{0:N2}%' -f (($numerator / $denominator) * (D '100')))
}

# Required small known-value check before using the arithmetic below.
$arithmeticCheck = (D '2') + (D '3')
if ($arithmeticCheck -ne (D '5')) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal arithmetic check: 2 + 3 = $arithmeticCheck (PASS)"

# TTM inputs: fiscal 2025 (year ended 2026-01-31), H1 fiscal 2026 (26 weeks
# ended 2026-08-01), and H1 fiscal 2025 (26 weeks ended 2025-08-02).
$ttmInputs = [ordered]@{
    Revenue = [ordered]@{ FY = D '529.832'; CurrentYTD = D '240.561'; PriorYTD = D '252.642' }
    GrossProfit = [ordered]@{ FY = D '295.629'; CurrentYTD = D '142.361'; PriorYTD = D '144.498' }
    PretaxIncome = [ordered]@{ FY = D '67.227'; CurrentYTD = D '35.511'; PriorYTD = D '34.949' }
    NetIncome = [ordered]@{ FY = D '52.203'; CurrentYTD = D '27.059'; PriorYTD = D '27.686' }
    DepreciationAmortization = [ordered]@{ FY = D '14.952'; CurrentYTD = D '8.114'; PriorYTD = D '7.368' }
    CapitalExpenditures = [ordered]@{ FY = D '25.545'; CurrentYTD = D '15.421'; PriorYTD = D '6.328' }
    StockCompensation = [ordered]@{ FY = D '2.930'; CurrentYTD = D '-0.189'; PriorYTD = D '1.172' }
}

Write-Output "`nTTM bridge (FY + current YTD - prior YTD):"
$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $x = $ttmInputs[$line]
    $value = $x.FY + $x.CurrentYTD - $x.PriorYTD
    $recheck = ($x.FY - $x.PriorYTD) + $x.CurrentYTD
    if ($value -ne $recheck) { throw "TTM recheck failed for $line" }
    $ttm[$line] = $value
    Write-Output ("{0,-27} {1,8:N3} + {2,8:N3} - {3,8:N3} = {4,8:N3}; recheck {5,8:N3}" -f $line,$x.FY,$x.CurrentYTD,$x.PriorYTD,$value,$recheck)
}

# Working-capital cash contribution. Positive is a source of cash; owner-cash-
# flow working-capital investment is the negative of this amount.
$wcInputs = [ordered]@{
    FY2025 = [ordered]@{ Inventory=D '-11.317'; Receivables=D '-5.433'; Prepaids=D '3.340'; PayablesAccrued=D '8.021'; Leases=D '-0.698'; GiftCards=D '-0.586'; DeferredRevenue=D '1.147' }
    CurrentYTD = [ordered]@{ Inventory=D '0.881'; Receivables=D '5.066'; Prepaids=D '-1.730'; PayablesAccrued=D '-9.813'; Leases=D '-0.399'; GiftCards=D '-1.482'; DeferredRevenue=D '-1.399' }
    PriorYTD = [ordered]@{ Inventory=D '-11.240'; Receivables=D '2.928'; Prepaids=D '2.950'; PayablesAccrued=D '3.657'; Leases=D '-0.481'; GiftCards=D '-1.513'; DeferredRevenue=D '-0.083' }
}
$wcContribution = [ordered]@{}
foreach ($period in $wcInputs.Keys) {
    [decimal]$sum = D '0'
    foreach ($component in $wcInputs[$period].Values) { $sum += $component }
    $wcContribution[$period] = $sum
}
$ttmWCContribution = $wcContribution.FY2025 + $wcContribution.CurrentYTD - $wcContribution.PriorYTD
$ttmWCInvestment = -$ttmWCContribution
$wcRecheck = ($wcContribution.FY2025 - $wcContribution.PriorYTD) + $wcContribution.CurrentYTD
if ($ttmWCContribution -ne $wcRecheck) { throw 'TTM working-capital recheck failed.' }
Write-Output "`nWorking-capital bridge:"
Write-Output ("Cash contribution: {0:N3} + {1:N3} - ({2:N3}) = {3:N3}; investment = {4:N3}; recheck = {5:N3}" -f $wcContribution.FY2025,$wcContribution.CurrentYTD,$wcContribution.PriorYTD,$ttmWCContribution,$ttmWCInvestment,$wcRecheck)

# Film-cost cash-flow changes are separately identified reinvestment. The filed
# line is a cash contribution, so reverse its sign for investment.
$filmFY = D '-0.272'
$filmCurrentYTD = D '-0.066'
$filmPriorYTD = D '0'
$ttmFilmContribution = $filmFY + $filmCurrentYTD - $filmPriorYTD
$ttmFilmInvestment = -$ttmFilmContribution
$netBorrowing = D '0'
$ownerCashFlow = $ttm.NetIncome + $ttm.DepreciationAmortization - $ttm.CapitalExpenditures - $ttmWCInvestment - $ttmFilmInvestment + $netBorrowing
Write-Output "`nOwner cash flow (reported, not normalized):"
Write-Output ("{0:N3} NI + {1:N3} D&A - {2:N3} capex - {3:N3} WC investment - {4:N3} film investment + {5:N3} net borrowing = {6:N3}" -f $ttm.NetIncome,$ttm.DepreciationAmortization,$ttm.CapitalExpenditures,$ttmWCInvestment,$ttmFilmInvestment,$netBorrowing,$ownerCashFlow)
Write-Output ("SBC is already expensed in net income and is not added back: TTM SBC = {0:N3}" -f $ttm.StockCompensation)

# Six-year history includes the pandemic stress year, followed by the five most
# recent filed fiscal years. WorkingCapitalInvestment is positive when cash was
# invested and negative when working capital released cash.
$history = @(
    [pscustomobject]@{ FiscalYear='2020'; Revenue=D '255.310'; GrossProfit=D '97.409'; PretaxIncome=D '-20.186'; NetIncome=D '-22.983'; DA=D '13.292'; Capex=D '5.046'; WCInvestment=D '-10.018'; SBC=D '1.525' },
    [pscustomobject]@{ FiscalYear='2021'; Revenue=D '411.522'; GrossProfit=D '217.955'; PretaxIncome=D '50.710'; NetIncome=D '47.265'; DA=D '12.276'; Capex=D '8.130'; WCInvestment=D '26.282'; SBC=D '2.631' },
    [pscustomobject]@{ FiscalYear='2022'; Revenue=D '467.937'; GrossProfit=D '245.872'; PretaxIncome=D '61.924'; NetIncome=D '47.985'; DA=D '12.482'; Capex=D '13.634'; WCInvestment=D '16.057'; SBC=D '2.559' },
    [pscustomobject]@{ FiscalYear='2023'; Revenue=D '486.114'; GrossProfit=D '264.392'; PretaxIncome=D '66.329'; NetIncome=D '52.805'; DA=D '13.657'; Capex=D '18.295'; WCInvestment=D '0.807'; SBC=D '2.089' },
    [pscustomobject]@{ FiscalYear='2024'; Revenue=D '496.404'; GrossProfit=D '272.518'; PretaxIncome=D '67.141'; NetIncome=D '51.785'; DA=D '14.772'; Capex=D '19.317'; WCInvestment=D '23.695'; SBC=D '2.175' },
    [pscustomobject]@{ FiscalYear='2025'; Revenue=D '529.832'; GrossProfit=D '295.629'; PretaxIncome=D '67.227'; NetIncome=D '52.203'; DA=D '14.952'; Capex=D '25.545'; WCInvestment=D '5.526'; SBC=D '2.930' }
)
Write-Output "`nHistorical ratios:"
Write-Output 'FY    Gross margin  Pretax margin Net margin Capex/rev D&A/rev WC invest/rev SBC/rev'
foreach ($h in $history) {
    Write-Output ("{0,-5} {1,12} {2,13} {3,10} {4,9} {5,7} {6,13} {7,7}" -f $h.FiscalYear,(Pct $h.GrossProfit $h.Revenue),(Pct $h.PretaxIncome $h.Revenue),(Pct $h.NetIncome $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.WCInvestment $h.Revenue),(Pct $h.SBC $h.Revenue))
}
Write-Output ("TTM   {0,12} {1,13} {2,10} {3,9} {4,7} {5,13} {6,7}" -f (Pct $ttm.GrossProfit $ttm.Revenue),(Pct $ttm.PretaxIncome $ttm.Revenue),(Pct $ttm.NetIncome $ttm.Revenue),(Pct $ttm.CapitalExpenditures $ttm.Revenue),(Pct $ttm.DepreciationAmortization $ttm.Revenue),(Pct $ttmWCInvestment $ttm.Revenue),(Pct $ttm.StockCompensation $ttm.Revenue))
$ttmAdjustedPretax = $ttm.PretaxIncome - (D '7.000')
$ttmAdjustedGrossProfit = $ttm.GrossProfit - (D '7.000')
Write-Output ('TTM excluding the disclosed $7.000 prior-year tariff benefit: gross margin {0}; pretax margin {1}' -f (Pct $ttmAdjustedGrossProfit $ttm.Revenue),(Pct $ttmAdjustedPretax $ttm.Revenue))

# Segment contribution proxies. These are not store-level ROIC.
$segments = @(
    [pscustomobject]@{ Period='FY2025'; Segment='Direct-to-consumer'; Revenue=D '485.956'; Contribution=D '125.995' },
    [pscustomobject]@{ Period='FY2025'; Segment='Commercial'; Revenue=D '38.750'; Contribution=D '20.589' },
    [pscustomobject]@{ Period='FY2025'; Segment='Franchise'; Revenue=D '5.126'; Contribution=D '1.351' },
    [pscustomobject]@{ Period='H1 FY2026'; Segment='Direct-to-consumer'; Revenue=D '220.010'; Contribution=D '59.843' },
    [pscustomobject]@{ Period='H1 FY2026'; Segment='Commercial'; Revenue=D '19.034'; Contribution=D '10.142' },
    [pscustomobject]@{ Period='H1 FY2026'; Segment='Franchise'; Revenue=D '1.517'; Contribution=D '0.133' }
)
Write-Output "`nSegment contribution margins:"
foreach ($s in $segments) {
    Write-Output ("{0,-10} {1,-19} revenue {2,8:N3}; contribution {3,8:N3}; margin {4}" -f $s.Period,$s.Segment,$s.Revenue,$s.Contribution,(Pct $s.Contribution $s.Revenue))
}
$h1DTCExPriorYearTariffRefund = (D '59.843') - (D '7.000')
Write-Output ('H1 FY2026 DTC contribution excluding disclosed $7.000 prior-year tariff refund: {0:N3}; margin {1}' -f $h1DTCExPriorYearTariffRefund,(Pct $h1DTCExPriorYearTariffRefund (D '220.010')))

# Capital allocation for fiscal 2021-2025.
$capex5 = (D '8.130') + (D '13.634') + (D '18.295') + (D '19.317') + (D '25.545')
$buybacks5 = (D '4.358') + (D '24.172') + (D '20.500') + (D '31.266') + (D '27.735')
$dividends5 = (D '19.933') + (D '0.292') + (D '22.062') + (D '11.024') + (D '11.533')
Write-Output "`nFiscal 2021-2025 capital allocation:"
Write-Output ("Capex {0:N3}; buybacks {1:N3}; dividends {2:N3}; acquisitions disclosed in cash-flow statements 0.000" -f $capex5,$buybacks5,$dividends5)

# Point-in-time diluted-share estimate.
$coverShares = D '12.319335'
$quarterIncrementalDilution = D '0.011154'
$antiDilutiveSensitivity = D '0.162065'
$bestDilutedShares = $coverShares + $quarterIncrementalDilution
$fullSensitivityShares = $bestDilutedShares + $antiDilutiveSensitivity
$jan2022Shares = D '16.146028'
$shareReduction = (($jan2022Shares - $coverShares) / $jan2022Shares) * (D '100')
Write-Output "`nShare count:"
Write-Output ("12.319335 cover shares + 0.011154 quarterly incremental dilution = {0:N6} million best-supported diluted shares" -f $bestDilutedShares)
Write-Output ("Including 0.162065 million currently anti-dilutive awards as a sensitivity = {0:N6} million" -f $fullSensitivityShares)
Write-Output ("Reduction from 16.146028 million at 2022-01-22 to 12.319335 million at 2026-09-08 = {0:N2}%" -f $shareReduction)
