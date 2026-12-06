$ErrorActionPreference = 'Stop'

# Applied Materials (AMAT) research-stage calculations.
# Currency inputs are USD millions unless noted. Fiscal years end on the last
# Sunday of October. FY2026 figures are from the 2026-11-12 Form 8-K exhibit;
# FY2021-FY2025 figures are from the filed annual reports and earnings exhibits.

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return [decimal]100 * $Numerator / $Denominator
}

function F2([decimal]$Value) { return $Value.ToString('0.00') }

# Known-value arithmetic check required before substantive calculations.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw "Decimal arithmetic check failed" }
Write-Output "Decimal check: 10 / 4 = $known"

$history = @(
    [pscustomobject]@{ FY=2021; Revenue=[decimal]23063; GrossProfit=[decimal]10914; OperatingIncome=[decimal]6889; NetIncome=[decimal]5888; DA=[decimal]394; Capex=[decimal]668; WorkingCapitalInvestment=[decimal]1344; SBC=[decimal]346 },
    [pscustomobject]@{ FY=2022; Revenue=[decimal]25785; GrossProfit=[decimal]11993; OperatingIncome=[decimal]7788; NetIncome=[decimal]6525; DA=[decimal]444; Capex=[decimal]787; WorkingCapitalInvestment=[decimal]1792; SBC=[decimal]413 },
    [pscustomobject]@{ FY=2023; Revenue=[decimal]26517; GrossProfit=[decimal]12384; OperatingIncome=[decimal]7654; NetIncome=[decimal]6856; DA=[decimal]515; Capex=[decimal]1106; WorkingCapitalInvestment=[decimal]-775; SBC=[decimal]490 },
    [pscustomobject]@{ FY=2024; Revenue=[decimal]27176; GrossProfit=[decimal]12897; OperatingIncome=[decimal]7867; NetIncome=[decimal]7177; DA=[decimal]392; Capex=[decimal]1190; WorkingCapitalInvestment=[decimal]-1117; SBC=[decimal]577 },
    [pscustomobject]@{ FY=2025; Revenue=[decimal]28368; GrossProfit=[decimal]13808; OperatingIncome=[decimal]8289; NetIncome=[decimal]6998; DA=[decimal]435; Capex=[decimal]2260; WorkingCapitalInvestment=[decimal]200; SBC=[decimal]660 },
    [pscustomobject]@{ FY=2026; Revenue=[decimal]34446; GrossProfit=[decimal]17219; OperatingIncome=[decimal]11087; NetIncome=[decimal]10088; DA=[decimal]571; Capex=[decimal]2672; WorkingCapitalInvestment=[decimal]1936; SBC=[decimal]719 }
)

Write-Output "`nHistory and ratios (percent of revenue unless labeled margin):"
foreach ($x in $history) {
    $gm = Pct $x.GrossProfit $x.Revenue
    $om = Pct $x.OperatingIncome $x.Revenue
    $nm = Pct $x.NetIncome $x.Revenue
    $capexRatio = Pct $x.Capex $x.Revenue
    $daRatio = Pct $x.DA $x.Revenue
    $wcRatio = Pct $x.WorkingCapitalInvestment $x.Revenue
    $sbcRatio = Pct $x.SBC $x.Revenue
    Write-Output ("FY{0}: revenue={1}; gross margin={2}%; operating margin={3}%; net margin={4}%; capex/revenue={5}%; D&A/revenue={6}%; WC investment/revenue={7}%; SBC/revenue={8}%" -f $x.FY,$x.Revenue,(F2 $gm),(F2 $om),(F2 $nm),(F2 $capexRatio),(F2 $daRatio),(F2 $wcRatio),(F2 $sbcRatio))
}

# TTM bridge. At the valuation date FY2026 had ended and the company had filed
# full-year results in an 8-K, but not yet its FY2026 Form 10-K. Accordingly,
# current YTD and prior YTD are both 12 months; the bridge algebraically equals
# the FY2026 8-K amount while retaining the required FY + current YTD - prior YTD form.
$ttm = @(
    [pscustomobject]@{ Line='Revenue'; FY2025=[decimal]28368; CurrentYTD=[decimal]34446; PriorYTD=[decimal]28368 },
    [pscustomobject]@{ Line='Net income'; FY2025=[decimal]6998; CurrentYTD=[decimal]10088; PriorYTD=[decimal]6998 },
    [pscustomobject]@{ Line='D&A'; FY2025=[decimal]435; CurrentYTD=[decimal]571; PriorYTD=[decimal]435 },
    [pscustomobject]@{ Line='Capital expenditures'; FY2025=[decimal]2260; CurrentYTD=[decimal]2672; PriorYTD=[decimal]2260 },
    [pscustomobject]@{ Line='Working-capital investment'; FY2025=[decimal]200; CurrentYTD=[decimal]1936; PriorYTD=[decimal]200 }
)

Write-Output "`nTTM bridge:"
foreach ($x in $ttm) {
    $result = $x.FY2025 + $x.CurrentYTD - $x.PriorYTD
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $x.Line,$x.FY2025,$x.CurrentYTD,$x.PriorYTD,$result)
}

# Owner cash flow follows the user's bridge. SBC is already an expense in net income
# and is not added back. Other reinvestment is cash acquisitions less asset-sale proceeds.
$ownerNI = [decimal]10088
$ownerDA = [decimal]571
$ownerCapex = [decimal]2672
$ownerWC = [decimal]1936
$cashAcquisitions = [decimal]258
$assetSaleProceeds = [decimal]6
$otherReinvestment = $cashAcquisitions - $assetSaleProceeds
$termDebtBorrowing = [decimal]0
$termDebtRepayment = [decimal]0
$commercialPaperBorrowing = [decimal]500
$commercialPaperRepayment = [decimal]500
$netBorrowing = $termDebtBorrowing - $termDebtRepayment + $commercialPaperBorrowing - $commercialPaperRepayment
$ownerCashFlow = $ownerNI + $ownerDA - $ownerCapex - $ownerWC - $otherReinvestment + $netBorrowing
Write-Output "`nReported, unnormalized TTM owner cash flow:"
Write-Output ("{0} + {1} - {2} - {3} - ({4} - {5}) + {6} = {7}" -f $ownerNI,$ownerDA,$ownerCapex,$ownerWC,$cashAcquisitions,$assetSaleProceeds,$netBorrowing,$ownerCashFlow)

$segments = @(
    [pscustomobject]@{ Name='Semiconductor Systems'; Revenue2025=[decimal]21441; Revenue2026=[decimal]26142; OpIncome2025=[decimal]6909; OpIncome2026=[decimal]9277 },
    [pscustomobject]@{ Name='Applied Global Services'; Revenue2025=[decimal]5742; Revenue2026=[decimal]6901; OpIncome2025=[decimal]1547; OpIncome2026=[decimal]2039 },
    [pscustomobject]@{ Name='Other'; Revenue2025=[decimal]1185; Revenue2026=[decimal]1403; OpIncome2025=[decimal]-167; OpIncome2026=[decimal]-229 }
)
Write-Output "`nSegment operating and incremental economics:"
foreach ($x in $segments) {
    $m25 = Pct $x.OpIncome2025 $x.Revenue2025
    $m26 = Pct $x.OpIncome2026 $x.Revenue2026
    $incrementalRevenue = $x.Revenue2026 - $x.Revenue2025
    $incrementalOpIncome = $x.OpIncome2026 - $x.OpIncome2025
    $incrementalMargin = Pct $incrementalOpIncome $incrementalRevenue
    Write-Output ("{0}: FY25 margin={1}%; FY26 margin={2}%; delta revenue={3}; delta operating income={4}; incremental operating margin={5}%" -f $x.Name,(F2 $m25),(F2 $m26),$incrementalRevenue,$incrementalOpIncome,(F2 $incrementalMargin))
}
$companyIncrementalMargin = Pct ([decimal]11087-[decimal]8289) ([decimal]34446-[decimal]28368)
Write-Output ("Company incremental operating margin FY25-FY26: {0}%" -f (F2 $companyIncrementalMargin))

# Capital allocation, FY2021-FY2026.
$buybacks = [decimal[]](3750,6103,2189,3823,4895,3177)
$dividends = [decimal[]](838,873,975,1192,1384,1571)
$capexSeries = [decimal[]](668,787,1106,1190,2260,2672)
$acquisitions = [decimal[]](12,441,25,0,29,258)
function Sum-Decimal([decimal[]]$Values) {
    [decimal]$s = 0
    foreach ($v in $Values) { $s += $v }
    return $s
}
Write-Output "`nCapital allocation FY2021-FY2026:"
Write-Output ("Buybacks={0}; dividends={1}; capex={2}; cash acquisitions={3}" -f (Sum-Decimal $buybacks),(Sum-Decimal $dividends),(Sum-Decimal $capexSeries),(Sum-Decimal $acquisitions))

# Balance-sheet excess assets at FY2026 year-end.
$cash = [decimal]7239
$shortInvestments = [decimal]2100
$longInvestments = [decimal]4756
$cashAndInvestments = $cash + $shortInvestments + $longInvestments
$minimumOperatingBalance = [decimal]3000
$excessAssets = $cashAndInvestments - $minimumOperatingBalance
$shortDebtCarrying = [decimal]1299
$longDebtCarrying = [decimal]5233
$totalDebtCarrying = $shortDebtCarrying + $longDebtCarrying
$netExcessAfterDebt = $excessAssets - $totalDebtCarrying
Write-Output "`nBalance sheet:"
Write-Output ("Cash and investments={0}; judgmental minimum operating balance={1}; excess assets={2}; debt carrying value={3}; pre-Besi net excess after debt={4}" -f $cashAndInvestments,$minimumOperatingBalance,$excessAssets,$totalDebtCarrying,$netExcessAfterDebt)

# Principal schedule from the latest Form 10-Q debt note. Carrying value differs
# from principal because of discounts and issuance costs.
$debtPrincipal = [ordered]@{
    'Commercial paper'=[decimal]100
    '2027 notes'=[decimal]1200
    '2029 notes'=[decimal]700
    '2030 notes'=[decimal]750
    '2031 notes'=[decimal]550
    '2035 notes'=[decimal]500
    '2036 notes'=[decimal]450
    '2041 notes'=[decimal]600
    '2047 notes'=[decimal]1000
    '2050 notes'=[decimal]750
}
[decimal]$totalDebtPrincipal=0
foreach ($amount in $debtPrincipal.Values) { $totalDebtPrincipal += $amount }
Write-Output ("Debt principal schedule total={0}; carrying-value difference={1}" -f $totalDebtPrincipal,($totalDebtPrincipal-$totalDebtCarrying))

# A transparent reported ROIC cross-check. Invested capital excludes cash and investments.
# It is not normalized for tax one-offs, acquisition accounting, or construction in progress.
$equity2024=[decimal]19001; $debt2024=[decimal]6259; $cashInv2024=[decimal]12258
$equity2025=[decimal]20415; $debt2025=[decimal]6555; $cashInv2025=[decimal]12900
$equity2026=[decimal]26106; $debt2026=[decimal]6532; $cashInv2026=[decimal]14095
$ic2024=$equity2024+$debt2024-$cashInv2024
$ic2025=$equity2025+$debt2025-$cashInv2025
$ic2026=$equity2026+$debt2026-$cashInv2026
$taxRate2025=[decimal]2273/[decimal]9271
$taxRate2026=[decimal]1449/[decimal]11537
$nopat2025=[decimal]8289*([decimal]1-$taxRate2025)
$nopat2026=[decimal]11087*([decimal]1-$taxRate2026)
$roic2025=Pct $nopat2025 (($ic2024+$ic2025)/[decimal]2)
$roic2026=Pct $nopat2026 (($ic2025+$ic2026)/[decimal]2)
Write-Output "`nReported ROIC cross-check (not normalized):"
Write-Output ("FY2025 invested capital begin={0}, end={1}, NOPAT={2}, ROIC={3}%" -f $ic2024,$ic2025,(F2 $nopat2025),(F2 $roic2025))
Write-Output ("FY2026 invested capital begin={0}, end={1}, NOPAT={2}, ROIC={3}%" -f $ic2025,$ic2026,(F2 $nopat2026),(F2 $roic2026))

# Diluted-share support. Use the latest quarter's weighted-average diluted count;
# the latest cover-page outstanding count and basic average are shown for context.
$coverShares=[decimal]793.597443
$q4BasicAverage=[decimal]793
$q4DilutedAverage=[decimal]798
$impliedQuarterlyDilution=$q4DilutedAverage-$q4BasicAverage
Write-Output ("`nShares (millions): cover-page outstanding at 2026-07-26={0}; Q4 basic average={1}; Q4 diluted average={2}; implied Q4 dilution={3}" -f $coverShares,$q4BasicAverage,$q4DilutedAverage,$impliedQuarterlyDilution)

# Long-run reported change and primary-source peer operating comparisons.
$revenueGrowth2021To2026 = Pct ([decimal]34446-[decimal]23063) ([decimal]23063)
$shares2021=[decimal]892
$shareReduction = Pct ($shares2021-$coverShares) $shares2021
Write-Output ("FY2021-FY2026 reported revenue growth={0}%; FY2021-to-latest-cover share reduction={1}%" -f (F2 $revenueGrowth2021To2026),(F2 $shareReduction))

$lamRevenue=[decimal]23233
$lamGrossProfit=[decimal]11725
$lamOperatingExpenses=[decimal]3526
$lamOperatingIncome=$lamGrossProfit-$lamOperatingExpenses
$klaRevenue=[decimal]13579
$klaCostOfRevenue=[decimal]5255
$klaResearch=[decimal]1532
$klaSGA=[decimal]1132
$klaOperatingIncome=$klaRevenue-$klaCostOfRevenue-$klaResearch-$klaSGA
Write-Output "`nPeer economics from latest annual filings:"
Write-Output ("Lam: operating income={0}; operating margin={1}%" -f $lamOperatingIncome,(F2 (Pct $lamOperatingIncome $lamRevenue)))
Write-Output ("KLA: operating income={0}; operating margin={1}%" -f $klaOperatingIncome,(F2 (Pct $klaOperatingIncome $klaRevenue)))
