# Duolingo research-stage baseline calculations
# Units: $ thousands except per-share and operating metrics.
# Inputs are transcribed from Duolingo SEC filings identified in the research report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [math]::Round([decimal]100 * $numerator / $denominator, 2)
}

# Required arithmetic smoke test.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw "Decimal arithmetic smoke test failed" }
Write-Output "Arithmetic check: 10 / 4 = $known"

# Annual history. Working-capital cash effect is the sum of the six operating
# current-asset/current-liability cash-flow lines: deferred revenue, accounts
# receivable, deferred cost, prepaid/other current assets, accounts payable,
# and accrued/other current liabilities. Working-capital investment is its negative.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]250772; GrossProfit=[decimal]181586; OperatingIncome=[decimal]-60007; NetIncome=[decimal]-60135; DA=[decimal]2726; CapSoftware=[decimal]2620; PPE=[decimal]3586; WCCashEffect=[decimal]25410; SBC=[decimal]40804 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]369495; GrossProfit=[decimal]270064; OperatingIncome=[decimal]-65195; NetIncome=[decimal]-59574; DA=[decimal]4870; CapSoftware=[decimal]4562; PPE=[decimal]5562; WCCashEffect=[decimal]35546; SBC=[decimal]73820 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]531109; GrossProfit=[decimal]389004; OperatingIncome=[decimal]-13259; NetIncome=[decimal]16067; DA=[decimal]7095; CapSoftware=[decimal]10493; PPE=[decimal]3191; WCCashEffect=[decimal]35162; SBC=[decimal]95221 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]748024; GrossProfit=[decimal]544379; OperatingIncome=[decimal]62595; NetIncome=[decimal]88574; DA=[decimal]10854; CapSoftware=[decimal]9024; PPE=[decimal]12116; WCCashEffect=[decimal]70758; SBC=[decimal]110477 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]1037589; GrossProfit=[decimal]749457; OperatingIncome=[decimal]135570; NetIncome=[decimal]414065; DA=[decimal]14391; CapSoftware=[decimal]9303; PPE=[decimal]18096; WCCashEffect=[decimal]52997; SBC=[decimal]137437 }
)

Write-Output ""
Write-Output "Annual history and ratios"
foreach ($row in $history) {
    $capex = $row.CapSoftware + $row.PPE
    $wcInvestment = -$row.WCCashEffect
    Write-Output (("{0}: revenue={1}; gross margin={2}%; operating margin={3}%; net margin={4}%; D&A={5} ({6}% rev); capex={7} ({8}% rev); WC investment={9} ({10}% rev); SBC={11} ({12}% rev)" -f `
        $row.Year, $row.Revenue, (Pct $row.GrossProfit $row.Revenue), (Pct $row.OperatingIncome $row.Revenue), (Pct $row.NetIncome $row.Revenue), `
        $row.DA, (Pct $row.DA $row.Revenue), $capex, (Pct $capex $row.Revenue), $wcInvestment, (Pct $wcInvestment $row.Revenue), $row.SBC, (Pct $row.SBC $row.Revenue)))
}

# TTM = FY 2025 + nine months 2026 - nine months 2025.
$fy = [ordered]@{
    Revenue=[decimal]1037589; NetIncome=[decimal]414065; DA=[decimal]14391
    CapSoftware=[decimal]9303; PPE=[decimal]18096; WCCashEffect=[decimal]52997
    GrossProfit=[decimal]749457; OperatingIncome=[decimal]135570; SBC=[decimal]137437
}
$cytd = [ordered]@{
    Revenue=[decimal]899428; NetIncome=[decimal]103783; DA=[decimal]12718
    CapSoftware=[decimal]8718; PPE=[decimal]18001; WCCashEffect=[decimal]62040
    GrossProfit=[decimal]654968; OperatingIncome=[decimal]102668; SBC=[decimal]120334
}
$pytd = [ordered]@{
    Revenue=[decimal]754721; NetIncome=[decimal]372111; DA=[decimal]10583
    CapSoftware=[decimal]6484; PPE=[decimal]7369; WCCashEffect=[decimal]39133
    GrossProfit=[decimal]543588; OperatingIncome=[decimal]92116; SBC=[decimal]101175
}

$ttm = [ordered]@{}
foreach ($key in $fy.Keys) { $ttm[$key] = $fy[$key] + $cytd[$key] - $pytd[$key] }
$fyCapex = $fy.CapSoftware + $fy.PPE
$cytdCapex = $cytd.CapSoftware + $cytd.PPE
$pytdCapex = $pytd.CapSoftware + $pytd.PPE
$ttmCapex = $ttm.CapSoftware + $ttm.PPE
$ttmWCInvestment = -$ttm.WCCashEffect

Write-Output ""
Write-Output "TTM bridge (FY 2025 + 9M 2026 - 9M 2025)"
Write-Output "Revenue: $($fy.Revenue) + $($cytd.Revenue) - $($pytd.Revenue) = $($ttm.Revenue)"
Write-Output "Net income: $($fy.NetIncome) + $($cytd.NetIncome) - $($pytd.NetIncome) = $($ttm.NetIncome)"
Write-Output "D&A: $($fy.DA) + $($cytd.DA) - $($pytd.DA) = $($ttm.DA)"
Write-Output "Capitalized software/intangibles: $($fy.CapSoftware) + $($cytd.CapSoftware) - $($pytd.CapSoftware) = $($ttm.CapSoftware)"
Write-Output "Property/equipment purchases: $($fy.PPE) + $($cytd.PPE) - $($pytd.PPE) = $($ttm.PPE)"
Write-Output "Total capex: $fyCapex + $cytdCapex - $pytdCapex = $ttmCapex"
Write-Output "WC cash effect: $($fy.WCCashEffect) + $($cytd.WCCashEffect) - $($pytd.WCCashEffect) = $($ttm.WCCashEffect); therefore WC investment = $ttmWCInvestment"
Write-Output "SBC: $($fy.SBC) + $($cytd.SBC) - $($pytd.SBC) = $($ttm.SBC) ($(Pct $ttm.SBC $ttm.Revenue)% of revenue)"
Write-Output "TTM gross margin=$(Pct $ttm.GrossProfit $ttm.Revenue)%; operating margin=$(Pct $ttm.OperatingIncome $ttm.Revenue)%; net margin=$(Pct $ttm.NetIncome $ttm.Revenue)%"

# Revenue mix uses the same TTM bridge.
$revenueMix = @(
    [pscustomobject]@{ Stream='Subscription'; FY=[decimal]873442; CYTD=[decimal]778928; PYTD=[decimal]631156 },
    [pscustomobject]@{ Stream='Advertising'; FY=[decimal]79725; CYTD=[decimal]62486; PYTD=[decimal]59504 },
    [pscustomobject]@{ Stream='Duolingo English Test'; FY=[decimal]42006; CYTD=[decimal]31280; PYTD=[decimal]31723 },
    [pscustomobject]@{ Stream='In-app purchases'; FY=[decimal]40479; CYTD=[decimal]23328; PYTD=[decimal]30928 },
    [pscustomobject]@{ Stream='Other'; FY=[decimal]1937; CYTD=[decimal]3406; PYTD=[decimal]1410 }
)
Write-Output ""
Write-Output "TTM revenue mix"
foreach ($stream in $revenueMix) {
    $streamTtm = $stream.FY + $stream.CYTD - $stream.PYTD
    Write-Output "$($stream.Stream): $($stream.FY) + $($stream.CYTD) - $($stream.PYTD) = $streamTtm ($(Pct $streamTtm $ttm.Revenue)% of TTM revenue)"
}

# Owner-cash-flow bridge requested by policy. Acquisitions in the TTM period:
# $33.1m FY25 + $5.006m 9M26 - $33.1m 9M25 = $5.006m.
$otherReinvestment = [decimal]33100 + [decimal]5006 - [decimal]33100
$netBorrowing = [decimal]0
$ownerCashFlow = $ttm.NetIncome + $ttm.DA - $ttmCapex - $ttmWCInvestment - $otherReinvestment + $netBorrowing
Write-Output ""
Write-Output "Owner cash flow (SBC is already expensed and is not added back)"
Write-Output "$($ttm.NetIncome) NI + $($ttm.DA) D&A - $ttmCapex capex - ($ttmWCInvestment) WC investment - $otherReinvestment acquisitions + $netBorrowing net borrowing = $ownerCashFlow"

# Non-recurring operating items inside the TTM window. The legal settlement,
# software impairment and founder-award modification all occurred in 9M26.
$ttmAcquisitionCosts = [decimal]4847 + [decimal]257 - [decimal]4794
$ttmEarnoutCosts = [decimal]818 + [decimal]1059 - [decimal]465
$ttmSoftwareImpairment = [decimal]0 + [decimal]2134 - [decimal]0
$ttmLegalSettlement = [decimal]5000
$ttmFounderAwardBenefit = [decimal]4100
Write-Output ""
Write-Output "TTM identified one-offs"
Write-Output "Acquisition transaction/integration costs: 4847 + 257 - 4794 = $ttmAcquisitionCosts"
Write-Output "Acquisition earn-out costs: 818 + 1059 - 465 = $ttmEarnoutCosts"
Write-Output "Capitalized-software impairment: 0 + 2134 - 0 = $ttmSoftwareImpairment"
Write-Output "Proposed legal settlement accrual: $ttmLegalSettlement"
Write-Output "Founder-award modification: net SBC benefit = $ttmFounderAwardBenefit (a benefit, so normalization would deduct it rather than add it back)"

# Latest balance sheet and dilution.
$cash = [decimal]1239607
$shortInvestments = [decimal]134294
$longInvestments = [decimal]110120
$restrictedCash = [decimal]2735
$illiquidSafe = [decimal]1400
$cashAndInvestmentFairValue = [decimal]1482597
$minimumOperatingCash = [decimal]150000
$cashAndInvestmentsExRestricted = $cash + $shortInvestments + $longInvestments
$liquidAssetsExRestricted = $cashAndInvestmentFairValue - $illiquidSafe
$excessAssets = $liquidAssetsExRestricted - $minimumOperatingCash
$coverClassA = [decimal]40.779003
$coverClassB = [decimal]6.399257
$founderAwards = [decimal]0.6
$optionDilution = [decimal]0.4
$rsuDilution = [decimal]2.6
$dilutedShares = $coverClassA + $coverClassB + $founderAwards + $optionDilution + $rsuDilution
Write-Output ""
Write-Output "Balance sheet and shares"
Write-Output "Cash + short investments + long investments = $cash + $shortInvestments + $longInvestments = $cashAndInvestmentsExRestricted"
Write-Output "Restricted cash excluded = $restrictedCash"
Write-Output "Fair value of cash and investments = $cashAndInvestmentFairValue"
Write-Output "Illiquid SAFE investment excluded from fair-value liquid pool = $illiquidSafe; liquid pool = $liquidAssetsExRestricted"
Write-Output "Judgmental minimum operating cash = $minimumOperatingCash; excess liquid assets = $excessAssets; excess per diluted share = $([math]::Round($excessAssets / 1000 / $dilutedShares, 2))"
Write-Output "Derived diluted shares = $coverClassA Class A + $coverClassB Class B (2026-11-03 cover) + $founderAwards founder awards + $optionDilution option dilution + $rsuDilution RSUs (2026-09-30 company table) = $dilutedShares million"

# If excess liquid assets are valued separately, their interest income must not
# also remain in owner cash flow. Allocate TTM interest income pro rata between
# the separately valued excess pool and the required operating-cash pool. The
# 24% tax rate is a judgment anchored to 9M26 actual and current FY guidance.
$ttmInterestIncome = [decimal]45231 + [decimal]36068 - [decimal]33635
$normalizedTaxRate = [decimal]0.24
$excessAssetShare = $excessAssets / $cashAndInvestmentFairValue
$interestOnExcessAssets = $ttmInterestIncome * $excessAssetShare
$afterTaxInterestOnExcessAssets = $interestOnExcessAssets * ([decimal]1 - $normalizedTaxRate)
$ownerCashFlowExcessAdjusted = $ownerCashFlow - $afterTaxInterestOnExcessAssets
Write-Output "TTM interest income: 45231 + 36068 - 33635 = $ttmInterestIncome"
Write-Output "Excess-assets share of fair-value cash/investment pool = $([math]::Round([decimal]100 * $excessAssetShare, 2))%"
Write-Output "After-tax interest attributed to separately valued excess assets at 24% tax = $([math]::Round($afterTaxInterestOnExcessAssets, 3))"
Write-Output "Owner cash flow after excess-interest adjustment, before one-off normalization = $([math]::Round($ownerCashFlowExcessAdjusted, 3))"

# Unit metrics. Paid subscriber figures are period-end; the average below is a
# simple endpoint average, explicitly an approximation rather than a reported KPI.
$paidStart2025 = [decimal]9.5
$paidEnd2025 = [decimal]12.2
$avgPaid2025 = ($paidStart2025 + $paidEnd2025) / [decimal]2
$subscriptionRevenue2025 = [decimal]873442
$subscriptionBookings2025 = [decimal]996268
$mauQ42025 = [decimal]133.1
$dauQ32026 = [decimal]64.9
$mauQ32026 = [decimal]153.1
$dauQ32025 = [decimal]50.5
$mauQ32025 = [decimal]135.3
Write-Output ""
Write-Output "Selected unit metrics"
Write-Output "2025 simple average paid subscribers = ($paidStart2025 + $paidEnd2025) / 2 = $avgPaid2025 million"
Write-Output "2025 subscription revenue / simple average payer = $([math]::Round($subscriptionRevenue2025 / 1000 / $avgPaid2025, 2)) dollars"
Write-Output "2025 subscription bookings / simple average payer = $([math]::Round($subscriptionBookings2025 / 1000 / $avgPaid2025, 2)) dollars"
Write-Output "Q4 2025 paid penetration = $([math]::Round([decimal]100 * $paidEnd2025 / $mauQ42025, 2))%"
Write-Output "Q3 2026 DAU/MAU = $([math]::Round([decimal]100 * $dauQ32026 / $mauQ32026, 2))%; Q3 2025 = $([math]::Round([decimal]100 * $dauQ32025 / $mauQ32025, 2))%"
