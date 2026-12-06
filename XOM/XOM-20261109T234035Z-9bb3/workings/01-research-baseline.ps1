# ExxonMobil Holdings Corporation (XOM) research-stage calculations
# Valuation date: 2026-11-09
# Units: USD millions except shares, per-share amounts, percentages, and operating units.
# Inputs are stated here so later stages can change and rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

function Get-Pct([decimal]$Numerator, [decimal]$Denominator) {
    return ($Numerator / $Denominator) * [decimal]100
}

# A small known calculation confirms decimal division in this shell.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal check: 10 / 4 = $known"

# TTM inputs: FY 2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.
# Working-capital investment is the negative of the cash-flow-statement working-capital effect.
$ttmRows = @(
    [pscustomobject]@{ Line='Sales and other operating revenue'; FY=[decimal]323905; CurrentYtd=[decimal]308193; PriorYtd=[decimal]243866 }
    [pscustomobject]@{ Line='Net income attributable to ExxonMobil'; FY=[decimal]28844; CurrentYtd=[decimal]34121; PriorYtd=[decimal]22343 }
    [pscustomobject]@{ Line='D&A including impairments'; FY=[decimal]25993; CurrentYtd=[decimal]22263; PriorYtd=[decimal]18278 }
    [pscustomobject]@{ Line='Cash additions to property, plant and equipment'; FY=[decimal]28358; CurrentYtd=[decimal]20175; PriorYtd=[decimal]20908 }
    [pscustomobject]@{ Line='Working-capital investment'; FY=[decimal]7728; CurrentYtd=[decimal]1641; PriorYtd=[decimal]5000 }
)

Write-Output "`nTTM baseline (USD millions)"
foreach ($row in $ttmRows) {
    $ttm = Get-Ttm $row.FY $row.CurrentYtd $row.PriorYtd
    Write-Output ("{0}: FY={1}; current YTD={2}; prior YTD={3}; TTM={4}" -f $row.Line,$row.FY,$row.CurrentYtd,$row.PriorYtd,$ttm)
}

# Debt cash flows: long-term additions - long-term repayments + short-term additions - short-term repayments
# + the net change in commercial paper and debt with maturities of three months or less.
$netBorrowFY = [decimal]2311 - [decimal]1108 + [decimal]2359 - [decimal]5404 + [decimal]1895
$netBorrowCurrentYtd = [decimal]1078 - [decimal]1893 + [decimal]0 - [decimal]6537 - [decimal]974
$netBorrowPriorYtd = [decimal]1145 - [decimal]13 + [decimal]758 - [decimal]4815 + [decimal]1212
$netBorrowTtm = Get-Ttm $netBorrowFY $netBorrowCurrentYtd $netBorrowPriorYtd

# Other identified reinvestment is the difference between company-reconciled Cash Capex and
# cash additions to PP&E. The reconciliation removes non-capex advances/collections and credits
# noncontrolling-interest project inflows, avoiding inclusion of financing advances as reinvestment.
$companyCashCapexFY = [decimal]28997
$companyCashCapexCurrentYtd = [decimal]19976
$companyCashCapexPriorYtd = [decimal]21134
$otherReinvestFY = $companyCashCapexFY - [decimal]28358
$otherReinvestCurrentYtd = $companyCashCapexCurrentYtd - [decimal]20175
$otherReinvestPriorYtd = $companyCashCapexPriorYtd - [decimal]20908
$otherReinvestTtm = Get-Ttm $otherReinvestFY $otherReinvestCurrentYtd $otherReinvestPriorYtd

$ttmNetIncome = Get-Ttm 28844 34121 22343
$ttmDa = Get-Ttm 25993 22263 18278
$ttmCapex = Get-Ttm 28358 20175 20908
$ttmWcInvestment = Get-Ttm 7728 1641 5000
$rawOwnerCash = $ttmNetIncome + $ttmDa - $ttmCapex - $ttmWcInvestment - $otherReinvestTtm + $netBorrowTtm
Write-Output "`nOwner-cash bridge inputs (USD millions)"
Write-Output "Net borrowing: FY=$netBorrowFY; current YTD=$netBorrowCurrentYtd; prior YTD=$netBorrowPriorYtd; TTM=$netBorrowTtm"
Write-Output "Other identified reinvestment: FY=$otherReinvestFY; current YTD=$otherReinvestCurrentYtd; prior YTD=$otherReinvestPriorYtd; TTM=$otherReinvestTtm"
Write-Output "Raw, unnormalized owner cash = $rawOwnerCash"

# Company-identified after-tax items.
$identifiedFy = [decimal]-1265
$identifiedCurrentYtd = [decimal]-2895
$identifiedPriorYtd = [decimal]-510
$identifiedTtm = Get-Ttm $identifiedFy $identifiedCurrentYtd $identifiedPriorYtd
$impairmentTtm = Get-Ttm -1855 -1079 -155
$saleGainTtm = Get-Ttm 720 675 0
$restructuringTtm = Get-Ttm -419 0 -355
$otherIdentifiedTtm = Get-Ttm 0 -2491 0
$identifiedResidual = $identifiedTtm - ($impairmentTtm + $saleGainTtm + $restructuringTtm + $otherIdentifiedTtm)
Write-Output "`nIdentified items, after tax (USD millions; losses negative)"
Write-Output "Total: FY=$identifiedFy; current YTD=$identifiedCurrentYtd; prior YTD=$identifiedPriorYtd; TTM=$identifiedTtm"
Write-Output "TTM components: impairments=$impairmentTtm; sale gains=$saleGainTtm; restructuring=$restructuringTtm; other=$otherIdentifiedTtm; residual tax/definition=$identifiedResidual"

# Six-year history. WC investment is positive for a cash use and negative for a release.
$history = @(
    [pscustomobject]@{ Year=2020; Revenue=[decimal]178574; NetIncome=[decimal]-22440; DA=[decimal]46009; Capex=[decimal]17282; WcInvestment=[decimal]1653; SBC=[decimal]696; Dividends=[decimal]14865; Buybacks=[decimal]405 }
    [pscustomobject]@{ Year=2021; Revenue=[decimal]276692; NetIncome=[decimal]23040; DA=[decimal]20607; Capex=[decimal]12076; WcInvestment=[decimal]-4162; SBC=[decimal]534; Dividends=[decimal]14924; Buybacks=[decimal]155 }
    [pscustomobject]@{ Year=2022; Revenue=[decimal]398675; NetIncome=[decimal]55740; DA=[decimal]24040; Capex=[decimal]18407; WcInvestment=[decimal]194; SBC=[decimal]481; Dividends=[decimal]14939; Buybacks=[decimal]15155 }
    [pscustomobject]@{ Year=2023; Revenue=[decimal]334697; NetIncome=[decimal]36010; DA=[decimal]20641; Capex=[decimal]21919; WcInvestment=[decimal]4255; SBC=[decimal]565; Dividends=[decimal]14941; Buybacks=[decimal]17748 }
    [pscustomobject]@{ Year=2024; Revenue=[decimal]339247; NetIncome=[decimal]33680; DA=[decimal]23442; Capex=[decimal]24306; WcInvestment=[decimal]1826; SBC=[decimal]735; Dividends=[decimal]16704; Buybacks=[decimal]19629 }
    [pscustomobject]@{ Year=2025; Revenue=[decimal]323905; NetIncome=[decimal]28844; DA=[decimal]25993; Capex=[decimal]28358; WcInvestment=[decimal]7728; SBC=[decimal]812; Dividends=[decimal]17231; Buybacks=[decimal]20273 }
)

Write-Output "`nSix-year ratios"
foreach ($row in $history) {
    Write-Output ("{0}: net margin={1:N2}%; D&A/revenue={2:N2}%; cash capex/revenue={3:N2}%; WC investment/revenue={4:N2}%; SBC/revenue={5:N2}%" -f `
        $row.Year,(Get-Pct $row.NetIncome $row.Revenue),(Get-Pct $row.DA $row.Revenue),(Get-Pct $row.Capex $row.Revenue),(Get-Pct $row.WcInvestment $row.Revenue),(Get-Pct $row.SBC $row.Revenue))
}
$sixYearDividends = ($history | Measure-Object -Property Dividends -Sum).Sum
$sixYearBuybacks = ($history | Measure-Object -Property Buybacks -Sum).Sum
Write-Output "Six-year cash allocation: dividends=$sixYearDividends; buybacks=$sixYearBuybacks"

$ttmRevenue = Get-Ttm 323905 308193 243866
Write-Output ("TTM ratios: net margin={0:N2}%; D&A/revenue={1:N2}%; cash PP&E/revenue={2:N2}%; WC investment/revenue={3:N2}%" -f `
    (Get-Pct $ttmNetIncome $ttmRevenue),(Get-Pct $ttmDa $ttmRevenue),(Get-Pct $ttmCapex $ttmRevenue),(Get-Pct $ttmWcInvestment $ttmRevenue))

# Segment attributable earnings history, restated to the current four operating segments.
$segmentEarnings = @(
    [pscustomobject]@{ Year=2020; Upstream=[decimal]-20030; Energy=[decimal]-2572; Chemical=[decimal]2257; Specialty=[decimal]1201; Corporate=[decimal]-3296 }
    [pscustomobject]@{ Year=2021; Upstream=[decimal]15775; Energy=[decimal]-347; Chemical=[decimal]6989; Specialty=[decimal]3259; Corporate=[decimal]-2636 }
    [pscustomobject]@{ Year=2022; Upstream=[decimal]36479; Energy=[decimal]14966; Chemical=[decimal]3543; Specialty=[decimal]2415; Corporate=[decimal]-1663 }
    [pscustomobject]@{ Year=2023; Upstream=[decimal]21308; Energy=[decimal]12142; Chemical=[decimal]1637; Specialty=[decimal]2714; Corporate=[decimal]-1791 }
    [pscustomobject]@{ Year=2024; Upstream=[decimal]25390; Energy=[decimal]4033; Chemical=[decimal]2577; Specialty=[decimal]3052; Corporate=[decimal]-1372 }
    [pscustomobject]@{ Year=2025; Upstream=[decimal]21354; Energy=[decimal]7423; Chemical=[decimal]800; Specialty=[decimal]2857; Corporate=[decimal]-3590 }
)
Write-Output "`nSegment attributable earnings (USD millions)"
foreach ($row in $segmentEarnings) {
    $sum = $row.Upstream + $row.Energy + $row.Chemical + $row.Specialty + $row.Corporate
    Write-Output ("{0}: Upstream={1}; Energy={2}; Chemical={3}; Specialty={4}; Corporate={5}; total={6}" -f $row.Year,$row.Upstream,$row.Energy,$row.Chemical,$row.Specialty,$row.Corporate,$sum)
}

# 2025 segment capital intensity. Segment revenue includes intersegment revenue and other income;
# additions to PP&E include noncash additions, so these ratios are descriptive and not owner-cash inputs.
$segment2025 = @(
    [pscustomobject]@{ Segment='Upstream'; Revenue=[decimal]107151; Earnings=[decimal]21354; DA=[decimal]21357; PpAndEAdditions=[decimal]25362 }
    [pscustomobject]@{ Segment='Energy Products'; Revenue=[decimal]291616; Earnings=[decimal]7423; DA=[decimal]1577; PpAndEAdditions=[decimal]1954 }
    [pscustomobject]@{ Segment='Chemical Products'; Revenue=[decimal]32982; Earnings=[decimal]800; DA=[decimal]1355; PpAndEAdditions=[decimal]1322 }
    [pscustomobject]@{ Segment='Specialty Products'; Revenue=[decimal]20460; Earnings=[decimal]2857; DA=[decimal]270; PpAndEAdditions=[decimal]595 }
)
Write-Output "`n2025 segment ratios (segment revenue includes intersegment revenue and other income)"
foreach ($row in $segment2025) {
    Write-Output ("{0}: after-tax earnings margin={1:N2}%; D&A/revenue={2:N2}%; PP&E additions/revenue={3:N2}%" -f `
        $row.Segment,(Get-Pct $row.Earnings $row.Revenue),(Get-Pct $row.DA $row.Revenue),(Get-Pct $row.PpAndEAdditions $row.Revenue))
}

# Unit economics: reported after-tax segment earnings divided by physical sales/production.
# These are not contribution margins. 2024 uses 366 days; 2025 uses 365.
$upstream2025PerBoe = ([decimal]21354 * 1000000) / ([decimal]4.736 * 365 * 1000000)
$upstream2024PerBoe = ([decimal]25390 * 1000000) / ([decimal]4.333 * 366 * 1000000)
$energy2025PerBarrel = ([decimal]7423 * 1000000) / ([decimal]5.593 * 365 * 1000000)
$energy2024PerBarrel = ([decimal]4033 * 1000000) / ([decimal]5.418 * 366 * 1000000)
$chemical2025PerTonne = ([decimal]800 * 1000000) / ([decimal]21.303 * 1000000)
$chemical2024PerTonne = ([decimal]2577 * 1000000) / ([decimal]19.392 * 1000000)
$specialty2025PerTonne = ([decimal]2857 * 1000000) / ([decimal]7.791 * 1000000)
$specialty2024PerTonne = ([decimal]3052 * 1000000) / ([decimal]7.666 * 1000000)

$upstreamAssetReturn2025 = Get-Pct 21354 (([decimal]287571 + [decimal]289523) / 2)
$energyAssetReturn2025 = Get-Pct 7423 (([decimal]79917 + [decimal]75542) / 2)
$chemicalAssetReturn2025 = Get-Pct 800 (([decimal]35356 + [decimal]35137) / 2)
$specialtyAssetReturn2025 = Get-Pct 2857 (([decimal]10981 + [decimal]10922) / 2)

Write-Output "`nSegment unit economics"
Write-Output ("Upstream earnings/boe: 2025={0:N2}; 2024={1:N2}" -f $upstream2025PerBoe,$upstream2024PerBoe)
Write-Output ("Energy Products earnings/barrel sold: 2025={0:N2}; 2024={1:N2}" -f $energy2025PerBarrel,$energy2024PerBarrel)
Write-Output ("Chemical Products earnings/tonne sold: 2025={0:N2}; 2024={1:N2}" -f $chemical2025PerTonne,$chemical2024PerTonne)
Write-Output ("Specialty Products earnings/tonne sold: 2025={0:N2}; 2024={1:N2}" -f $specialty2025PerTonne,$specialty2024PerTonne)
Write-Output ("2025 earnings/average reported segment assets: Upstream={0:N2}%; Energy={1:N2}%; Chemical={2:N2}%; Specialty={3:N2}%" -f $upstreamAssetReturn2025,$energyAssetReturn2025,$chemicalAssetReturn2025,$specialtyAssetReturn2025)

# Balance-sheet and share inputs at 2026-09-30.
$cash = [decimal]12153
$minimumOperatingCash = [decimal]5000
$excessCash = $cash - $minimumOperatingCash
$shortDebt = [decimal]4523
$longDebt = [decimal]29727
$totalDebt = $shortDebt + $longDebt
$sharesMillions = [decimal]4079.222444
$excessCashPerShare = $excessCash / $sharesMillions
$debtPerShare = $totalDebt / $sharesMillions
Write-Output "`nBalance sheet and shares"
Write-Output "Cash=$cash; minimum operating cash judgment=$minimumOperatingCash; excess cash=$excessCash"
Write-Output "Short-term debt=$shortDebt; long-term debt=$longDebt; total debt=$totalDebt"
Write-Output ("Shares outstanding (millions)={0}; excess cash/share={1:N4}; debt/share={2:N4}" -f $sharesMillions,$excessCashPerShare,$debtPerShare)

# Installed U.S. refinery footprint: Beaumont, Baytown, and Baton Rouge versus national capacity.
$xomTopRefineryCapacity = [decimal]612000 + [decimal]564500 + [decimal]523500
$usRefineryCapacity = [decimal]18160493
$xomTopRefineryShare = Get-Pct $xomTopRefineryCapacity $usRefineryCapacity
Write-Output "`nInstalled U.S. refining footprint"
Write-Output ("Three named ExxonMobil refineries={0} barrels/calendar day; U.S. total={1}; share={2:N2}%" -f $xomTopRefineryCapacity,$usRefineryCapacity,$xomTopRefineryShare)

Write-Output "`nAll calculations completed."
