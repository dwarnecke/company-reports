$ErrorActionPreference = 'Stop'

# Moderna research-stage calculations. All dollar inputs are USD millions unless noted.
# Sourced inputs: FY 2025 Form 10-K; Q3 2026 Form 10-Q; Forms 10-K for 2021-2024.

function Assert-Equal([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ($Actual -ne $Expected) { throw "$Label failed: actual=$Actual expected=$Expected" }
}

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return [decimal]100 * $Numerator / $Denominator
}

function Fmt([decimal]$Value, [int]$Places = 1) {
    return $Value.ToString("N$Places")
}

# Required arithmetic check before material calculations.
$test = [decimal]2 + [decimal]3
Assert-Equal $test ([decimal]5) 'decimal addition test'
Write-Output "Arithmetic test: 2 + 3 = $test (PASS)"

# TTM bridge: FY 2025 + nine months ended September 30, 2026 - comparable 2025 period.
# Working-capital investment is the negative of the aggregate cash-flow-statement
# changes in operating assets and liabilities. Positive = cash invested; negative = cash released.
$ttmInputs = @(
    [pscustomobject]@{ Line='Revenue'; FY2025=[decimal]1944; YTD2026=[decimal]1847; YTD2025=[decimal]1266 },
    [pscustomobject]@{ Line='Net income'; FY2025=[decimal]-2822; YTD2026=[decimal]-1963; YTD2025=[decimal]-1996 },
    [pscustomobject]@{ Line='D&A'; FY2025=[decimal]215; YTD2026=[decimal]190; YTD2025=[decimal]148 },
    [pscustomobject]@{ Line='Capex'; FY2025=[decimal]192; YTD2026=[decimal]146; YTD2025=[decimal]153 },
    [pscustomobject]@{ Line='Working-capital investment'; FY2025=[decimal]-233; YTD2026=[decimal]1279; YTD2025=[decimal]1326 }
)

Write-Output "`nTTM bridge (USD millions)"
foreach ($row in $ttmInputs) {
    $ttm = $row.FY2025 + $row.YTD2026 - $row.YTD2025
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $row.Line,(Fmt $row.FY2025 0),(Fmt $row.YTD2026 0),(Fmt $row.YTD2025 0),(Fmt $ttm 0))
}

# Recheck the stated TTM outputs independently.
Assert-Equal ([decimal]1944 + [decimal]1847 - [decimal]1266) ([decimal]2525) 'TTM revenue'
Assert-Equal ([decimal]-2822 + [decimal]-1963 - [decimal]-1996) ([decimal]-2789) 'TTM net income'
Assert-Equal ([decimal]215 + [decimal]190 - [decimal]148) ([decimal]257) 'TTM D&A'
Assert-Equal ([decimal]192 + [decimal]146 - [decimal]153) ([decimal]185) 'TTM capex'
Assert-Equal ([decimal]-233 + [decimal]1279 - [decimal]1326) ([decimal]-280) 'TTM working capital'
Write-Output 'TTM independent recheck: PASS'

# Five-year history. Working capital uses the cash-flow-statement changes in operating
# assets and liabilities; the 2023 figure uses the originally filed presentation so the
# $828m deferred-tax adjustment is not misclassified as operating working capital.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]18471; NetIncome=[decimal]12202; OperatingIncome=[decimal]13296; DA=[decimal]232; Capex=[decimal]284; WCInvestment=[decimal]-1308; SBC=[decimal]142; RnD=[decimal]1991 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]19263; NetIncome=[decimal]8362; OperatingIncome=[decimal]9420; DA=[decimal]348; Capex=[decimal]400; WCInvestment=[decimal]3455; SBC=[decimal]226; RnD=[decimal]3295 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]6848; NetIncome=[decimal]-4714; OperatingIncome=[decimal]-4239; DA=[decimal]621; Capex=[decimal]707; WCInvestment=[decimal]139; SBC=[decimal]305; RnD=[decimal]4845 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]3236; NetIncome=[decimal]-3561; OperatingIncome=[decimal]-3945; DA=[decimal]189; Capex=[decimal]1051; WCInvestment=[decimal]78; SBC=[decimal]429; RnD=[decimal]4543 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]1944; NetIncome=[decimal]-2822; OperatingIncome=[decimal]-3074; DA=[decimal]215; Capex=[decimal]192; WCInvestment=[decimal]-233; SBC=[decimal]483; RnD=[decimal]3132 }
)

Write-Output "`nFive-year ratios"
Write-Output 'Year | Net margin | Operating margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue'
foreach ($row in $history) {
    Write-Output ("{0} | {1}% | {2}% | {3}% | {4}% | {5}% | {6}%" -f $row.Year,
        (Fmt (Pct $row.NetIncome $row.Revenue) 1),
        (Fmt (Pct $row.OperatingIncome $row.Revenue) 1),
        (Fmt (Pct $row.Capex $row.Revenue) 1),
        (Fmt (Pct $row.DA $row.Revenue) 1),
        (Fmt (Pct $row.WCInvestment $row.Revenue) 1),
        (Fmt (Pct $row.SBC $row.Revenue) 1))
}

$fiveYearRnD = [decimal]0
$fiveYearCapex = [decimal]0
foreach ($row in $history) {
    $fiveYearRnD += $row.RnD
    $fiveYearCapex += $row.Capex
}
Write-Output ("`n" + ('2021-2025 cumulative R&D: ${0}m' -f (Fmt $fiveYearRnD 0)))
Write-Output ('2021-2025 cumulative capex: ${0}m' -f (Fmt $fiveYearCapex 0))

# FY 2025 and 9M 2026 commercial economics.
$grossSales2025 = [decimal]3304
$deductions2025 = [decimal]1486
$netProductSales2025 = [decimal]1818
$costSales2025 = [decimal]868
$oneOffCost2025 = [decimal]291 + [decimal]93 + [decimal]24
$adjustedCost2025 = $costSales2025 - $oneOffCost2025

$grossSales9M2026 = [decimal]3069
$deductions9M2026 = [decimal]1350
$netProductSales9M2026 = [decimal]1719
$costSales9M2026 = [decimal]1366
$oneOffCost9M2026 = [decimal]876 + [decimal]133 + [decimal]54
$adjustedCost9M2026 = $costSales9M2026 - $oneOffCost9M2026

Write-Output "`nCommercial ratios"
Write-Output ("2025 gross-to-net deductions: {0}%" -f (Fmt (Pct $deductions2025 $grossSales2025) 1))
Write-Output ("2025 reported product gross margin proxy: {0}%" -f (Fmt ([decimal]100 - (Pct $costSales2025 $netProductSales2025)) 1))
Write-Output ("2025 illustrative margin after identified unusual manufacturing charges: {0}%" -f (Fmt ([decimal]100 - (Pct $adjustedCost2025 $netProductSales2025)) 1))
Write-Output ("9M 2026 gross-to-net deductions: {0}%" -f (Fmt (Pct $deductions9M2026 $grossSales9M2026) 1))
Write-Output ("9M 2026 illustrative margin after Arbutus settlement, inventory write-downs and unused capacity: {0}%" -f (Fmt ([decimal]100 - (Pct $adjustedCost9M2026 $netProductSales9M2026)) 1))

# Guidance conversion from the latest 2026 filing exhibit.
$revenue2025 = [decimal]1944
$guidanceLow = $revenue2025 * ([decimal]1 + [decimal]0.15)
$guidanceHigh = $revenue2025 * ([decimal]1 + [decimal]0.25)
Write-Output "`n2026 guidance conversion"
Write-Output ('Revenue: ${0}m to ${1}m (15%-25% growth on $1,944m)' -f (Fmt $guidanceLow 1),(Fmt $guidanceHigh 1))
Write-Output 'Cost of sales: approximately $1,700m, including approximately $900m settlement charge'
Write-Output 'R&D: approximately $2,700m; SG&A: approximately $1,000m; ending cash/investments: $8,100m-$8,300m'
Write-Output 'Last specific capex outlook (Q1 2026): $200m-$300m'

# Capital allocation, balance sheet, and share-count calculations.
$repurchases = [decimal]857 + [decimal]3329 + [decimal]1153
$repurchasedShares = [decimal]5 + [decimal]21 + [decimal]8
$avgRepurchasePrice = $repurchases / $repurchasedShares
$cash = [decimal]1195
$currentInvestments = [decimal]3976
$nonCurrentInvestments = [decimal]2805
$unrestrictedFinancialAssets = $cash + $currentInvestments + $nonCurrentInvestments
$minimumOperatingCash = [decimal]2000
$excessFinancialAssets = $unrestrictedFinancialAssets - $minimumOperatingCash
$coverShares = [decimal]404.620975
$incrementalAwards = [decimal]24
$convertibleShares = [decimal]14
$planningDilutedShares = $coverShares + $incrementalAwards + $convertibleShares

Write-Output "`nCapital allocation and balance sheet"
Write-Output ('2021-2023 repurchases: ${0}m / {1}m shares = ${2} average per share' -f (Fmt $repurchases 0),(Fmt $repurchasedShares 0),(Fmt $avgRepurchasePrice 2))
Write-Output ('Unrestricted cash and investments: ${0}m' -f (Fmt $unrestrictedFinancialAssets 0))
Write-Output ('Less judgmental minimum operating balance: ${0}m' -f (Fmt $minimumOperatingCash 0))
Write-Output ('Judgmental excess financial assets: ${0}m' -f (Fmt $excessFinancialAssets 0))
Write-Output ("Planning diluted shares: {0}m = {1}m cover shares + {2}m incremental awards + {3}m full-period initial-conversion shares" -f (Fmt $planningDilutedShares 3),(Fmt $coverShares 3),(Fmt $incrementalAwards 0),(Fmt $convertibleShares 0))
Write-Output 'Important: if the convertible is modeled as converted, do not also subtract its $3,000m principal; capped calls must also be treated consistently.'

# A reported owner-cash bridge is printed only as a mechanical diagnostic, not as normalized cash flow.
$ttmNetIncome = [decimal]-2789
$ttmDA = [decimal]257
$ttmCapex = [decimal]185
$ttmWCInvestment = [decimal]-280
$ttmNetBorrowing = [decimal]3600
$mechanicalOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment + $ttmNetBorrowing
Write-Output "`nMechanical TTM owner-cash diagnostic (not normalized)"
Write-Output ('${0}m = net income ({1}) + D&A {2} - capex {3} - WC investment ({4}) + net borrowing {5}' -f (Fmt $mechanicalOwnerCash 0),(Fmt $ttmNetIncome 0),(Fmt $ttmDA 0),(Fmt $ttmCapex 0),(Fmt $ttmWCInvestment 0),(Fmt $ttmNetBorrowing 0))
Write-Output 'The result is dominated by $3.6bn of new borrowing and includes litigation/manufacturing one-offs; it is not a forecast base.'
