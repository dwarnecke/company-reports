# Amazon research-stage baseline calculations
# All monetary inputs are USD millions. Percentages are derived.
# Primary inputs: Amazon 2023 and 2025 Forms 10-K and Q3 2026 Form 10-Q.

# Known-result arithmetic check required before the material calculations.
if (([decimal]1 + [decimal]2) -ne [decimal]3) { throw "Decimal arithmetic test failed." }

$annual = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]469822; OperatingIncome=[decimal]24879; NetIncome=[decimal]33364; DA=[decimal]34433; Capex=[decimal]61053; SBC=[decimal]12757; Inventory=[decimal]-9487; Receivables=[decimal]-9145; OtherAssets=[decimal]-9018; Payables=[decimal]3602; Accrued=[decimal]2123; Unearned=[decimal]2314; NetBorrowing=[decimal]6291; OtherReinvestment=[decimal]1985 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]513983; OperatingIncome=[decimal]12248; NetIncome=[decimal]-2722; DA=[decimal]41921; Capex=[decimal]63645; SBC=[decimal]19621; Inventory=[decimal]-2592; Receivables=[decimal]-8622; OtherAssets=[decimal]-13275; Payables=[decimal]2945; Accrued=[decimal]-1558; Unearned=[decimal]2216; NetBorrowing=[decimal]15718; OtherReinvestment=[decimal]8316 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]574785; OperatingIncome=[decimal]36852; NetIncome=[decimal]30425; DA=[decimal]48663; Capex=[decimal]52729; SBC=[decimal]24023; Inventory=[decimal]1449; Receivables=[decimal]-8348; OtherAssets=[decimal]-12265; Payables=[decimal]5473; Accrued=[decimal]-2428; Unearned=[decimal]4578; NetBorrowing=[decimal]-15879; OtherReinvestment=[decimal]5839 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]637959; OperatingIncome=[decimal]68593; NetIncome=[decimal]59248; DA=[decimal]52795; Capex=[decimal]82999; SBC=[decimal]22011; Inventory=[decimal]-1884; Receivables=[decimal]-3249; OtherAssets=[decimal]-14483; Payables=[decimal]2972; Accrued=[decimal]-2904; Unearned=[decimal]4007; NetBorrowing=[decimal]-11812; OtherReinvestment=[decimal]7082 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]716924; OperatingIncome=[decimal]79975; NetIncome=[decimal]77670; DA=[decimal]65756; Capex=[decimal]131819; SBC=[decimal]19467; Inventory=[decimal]-3002; Receivables=[decimal]-7333; OtherAssets=[decimal]-15632; Payables=[decimal]11231; Accrued=[decimal]-5019; Unearned=[decimal]-214; NetBorrowing=[decimal]9661; OtherReinvestment=[decimal]3841 }
)

# TTM = FY 2025 + nine months 2026 - nine months 2025.
$fy25 = [ordered]@{ Revenue=[decimal]716924; NetIncome=[decimal]77670; DA=[decimal]65756; Capex=[decimal]131819; SBC=[decimal]19467; OperatingIncome=[decimal]79975; Inventory=[decimal]-3002; Receivables=[decimal]-7333; OtherAssets=[decimal]-15632; Payables=[decimal]11231; Accrued=[decimal]-5019; Unearned=[decimal]-214; NetBorrowing=[decimal]9661 }
$ytd26 = [ordered]@{ Revenue=[decimal]584069; NetIncome=[decimal]113587; DA=[decimal]59882; Capex=[decimal]175670; SBC=[decimal]15476; OperatingIncome=[decimal]79389; Inventory=[decimal]-4712; Receivables=[decimal]-16081; OtherAssets=[decimal]-13165; Payables=[decimal]2207; Accrued=[decimal]-13911; Unearned=[decimal]3355; NetBorrowing=[decimal]111848 }
$ytd25 = [ordered]@{ Revenue=[decimal]503538; NetIncome=[decimal]56478; DA=[decimal]46285; Capex=[decimal]92297; SBC=[decimal]15070; OperatingIncome=[decimal]54998; Inventory=[decimal]-6103; Receivables=[decimal]-1855; OtherAssets=[decimal]-10412; Payables=[decimal]166; Accrued=[decimal]-11012; Unearned=[decimal]-23; NetBorrowing=[decimal]-2630 }

function Get-WCContribution($x) {
    return [decimal]($x.Inventory + $x.Receivables + $x.OtherAssets + $x.Payables + $x.Accrued + $x.Unearned)
}

function Get-Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal](100 * $numerator / $denominator)
}

"ANNUAL HISTORY (USD millions)"
$annual | ForEach-Object {
    $wcContribution = [decimal]($_.Inventory + $_.Receivables + $_.OtherAssets + $_.Payables + $_.Accrued + $_.Unearned)
    $wcInvestment = -$wcContribution
    $ownerCashBeforeOther = [decimal]($_.NetIncome + $_.DA - $_.Capex - $wcInvestment + $_.NetBorrowing)
    $ownerCashAfterOther = [decimal]($ownerCashBeforeOther - $_.OtherReinvestment)
    [pscustomobject]@{
        Year=$_.Year
        Revenue=$_.Revenue
        OperatingMarginPct=(Get-Pct $_.OperatingIncome $_.Revenue)
        CapexPct=(Get-Pct $_.Capex $_.Revenue)
        DAPct=(Get-Pct $_.DA $_.Revenue)
        WCInvestment=$wcInvestment
        WCInvestmentPct=(Get-Pct $wcInvestment $_.Revenue)
        SBCPct=(Get-Pct $_.SBC $_.Revenue)
        CapexToDA=([decimal]$_.Capex/[decimal]$_.DA)
        OwnerCashBeforeOther=$ownerCashBeforeOther
        OtherReinvestment=$_.OtherReinvestment
        OwnerCashAfterOther=$ownerCashAfterOther
    }
} | Format-Table -AutoSize Year,Revenue,@{Label='OpMargin%';Expression={"{0:N2}" -f $_.OperatingMarginPct}},@{Label='Capex%';Expression={"{0:N2}" -f $_.CapexPct}},@{Label='D&A%';Expression={"{0:N2}" -f $_.DAPct}},WCInvestment,@{Label='WCInv%';Expression={"{0:N2}" -f $_.WCInvestmentPct}},@{Label='SBC%';Expression={"{0:N2}" -f $_.SBCPct}},@{Label='Capex/D&A';Expression={"{0:N2}" -f $_.CapexToDA}},OwnerCashBeforeOther,OtherReinvestment,OwnerCashAfterOther

$ttm = [ordered]@{}
foreach ($key in $fy25.Keys) {
    $ttm[$key] = [decimal]($fy25[$key] + $ytd26[$key] - $ytd25[$key])
}
$fy25WC = -(Get-WCContribution $fy25)
$ytd26WC = -(Get-WCContribution $ytd26)
$ytd25WC = -(Get-WCContribution $ytd25)
$ttmWC = [decimal]($fy25WC + $ytd26WC - $ytd25WC)
$ttmOwnerCashBeforeOther = [decimal]($ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttmWC + $ttm.NetBorrowing)
$ttmOtherReinvestment = [decimal](3841 + 63753 - 2438)
$ttmOwnerCashAfterOther = [decimal]($ttmOwnerCashBeforeOther - $ttmOtherReinvestment)

""
"TTM RECONCILIATION (USD millions)"
@(
    [pscustomobject]@{ Line='Revenue'; FY2025=$fy25.Revenue; YTD2026=$ytd26.Revenue; YTD2025=$ytd25.Revenue; TTM=$ttm.Revenue },
    [pscustomobject]@{ Line='Net income'; FY2025=$fy25.NetIncome; YTD2026=$ytd26.NetIncome; YTD2025=$ytd25.NetIncome; TTM=$ttm.NetIncome },
    [pscustomobject]@{ Line='D&A'; FY2025=$fy25.DA; YTD2026=$ytd26.DA; YTD2025=$ytd25.DA; TTM=$ttm.DA },
    [pscustomobject]@{ Line='Gross cash capex'; FY2025=$fy25.Capex; YTD2026=$ytd26.Capex; YTD2025=$ytd25.Capex; TTM=$ttm.Capex },
    [pscustomobject]@{ Line='Working-capital investment'; FY2025=$fy25WC; YTD2026=$ytd26WC; YTD2025=$ytd25WC; TTM=$ttmWC },
    [pscustomobject]@{ Line='SBC expense'; FY2025=$fy25.SBC; YTD2026=$ytd26.SBC; YTD2025=$ytd25.SBC; TTM=$ttm.SBC },
    [pscustomobject]@{ Line='Operating income'; FY2025=$fy25.OperatingIncome; YTD2026=$ytd26.OperatingIncome; YTD2025=$ytd25.OperatingIncome; TTM=$ttm.OperatingIncome },
    [pscustomobject]@{ Line='Net borrowing'; FY2025=$fy25.NetBorrowing; YTD2026=$ytd26.NetBorrowing; YTD2025=$ytd25.NetBorrowing; TTM=$ttm.NetBorrowing }
) | Format-Table -AutoSize

"TTM operating margin = {0:N2}%" -f (Get-Pct $ttm.OperatingIncome $ttm.Revenue)
"TTM capex/revenue = {0:N2}%" -f (Get-Pct $ttm.Capex $ttm.Revenue)
"TTM D&A/revenue = {0:N2}%" -f (Get-Pct $ttm.DA $ttm.Revenue)
"TTM working-capital investment/revenue = {0:N2}%" -f (Get-Pct $ttmWC $ttm.Revenue)
"TTM SBC/revenue = {0:N2}%" -f (Get-Pct $ttm.SBC $ttm.Revenue)
"TTM capex/D&A = {0:N2}x" -f ([decimal]$ttm.Capex/[decimal]$ttm.DA)
"TTM owner cash before other identified reinvestment = {0:N0}" -f $ttmOwnerCashBeforeOther
"TTM acquisitions, non-marketable investments and other, net = {0:N0}" -f $ttmOtherReinvestment
"TTM mechanical owner cash after that line = {0:N0}" -f $ttmOwnerCashAfterOther

# Capital-allocation totals and operating-yield proxies.
$fiveYearCapex = [decimal](($annual | Measure-Object -Property Capex -Sum).Sum)
$fiveYearOtherReinvestment = [decimal](($annual | Measure-Object -Property OtherReinvestment -Sum).Sum)
$fiveYearSBC = [decimal](($annual | Measure-Object -Property SBC -Sum).Sum)
$fiveYearNetBorrowing = [decimal](($annual | Measure-Object -Property NetBorrowing -Sum).Sum)

""
"CAPITAL ALLOCATION, 2021-2025 (USD millions)"
"Gross cash capex = {0:N0}" -f $fiveYearCapex
"Acquisitions, non-marketable investments and other, net = {0:N0}" -f $fiveYearOtherReinvestment
"SBC expense (already in net income; not added back) = {0:N0}" -f $fiveYearSBC
"Net borrowing = {0:N0}" -f $fiveYearNetBorrowing
"Cash repurchases = 6,000; cash dividends shown in the cash-flow statements = 0"

$segmentYields = @(
    [pscustomobject]@{ Segment='North America'; TTMOperatingIncome=[decimal]37585; EndingSegmentAssets=[decimal]260584 },
    [pscustomobject]@{ Segment='International'; TTMOperatingIncome=[decimal]5761; EndingSegmentAssets=[decimal]91016 },
    [pscustomobject]@{ Segment='AWS'; TTMOperatingIncome=[decimal]61020; EndingSegmentAssets=[decimal]419594 }
)

""
"TTM OPERATING INCOME / SEPTEMBER 2026 SEGMENT ASSETS (NOT ROIC)"
$segmentYields | ForEach-Object {
    [pscustomobject]@{
        Segment=$_.Segment
        TTMOperatingIncome=$_.TTMOperatingIncome
        EndingSegmentAssets=$_.EndingSegmentAssets
        OperatingYieldPct=(Get-Pct $_.TTMOperatingIncome $_.EndingSegmentAssets)
    }
} | Format-Table -AutoSize Segment,TTMOperatingIncome,EndingSegmentAssets,@{Label='OperatingYield%';Expression={"{0:N2}" -f $_.OperatingYieldPct}}

"COMPETITOR MARGIN CROSS-CHECKS"
"Walmart consolidated FY2026 operating margin = {0:N2}%" -f (Get-Pct ([decimal]29825) ([decimal]713163))
"Walmart U.S. FY2026 operating margin = {0:N2}%" -f (Get-Pct ([decimal]25158) ([decimal]485599))
"Microsoft Intelligent Cloud FY2026 operating margin = {0:N2}%" -f (Get-Pct ([decimal]56972) ([decimal]137791))
"Alphabet Google Cloud 9M2026 operating margin = {0:N2}%" -f (Get-Pct ([decimal]26533) ([decimal]75505))
"eBay Q3 2026 take rate = {0:N2}%" -f (Get-Pct ([decimal]3206) ([decimal]23166))

# TTM investment-mark bridge from other income (expense), net.
$ttmMarketable = [decimal](1439 - 223 - 470)
$ttmWarrants = [decimal](553 + 780 - 653)
$ttmAFSReclass = [decimal](5600 + 4474 - 5592)
$ttmPrivateMarks = [decimal](7709 + 62853 - 7312)
$ttmFX = [decimal](19 + 573 - 69)
$ttmOtherMarks = [decimal](-91 - 98 + 44)
$ttmOtherIncomeMarks = [decimal]($ttmMarketable + $ttmWarrants + $ttmAFSReclass + $ttmPrivateMarks + $ttmFX + $ttmOtherMarks)

""
"TTM OTHER-INCOME MARK BRIDGE (USD millions)"
@(
    [pscustomobject]@{ Line='Marketable equity'; Amount=$ttmMarketable },
    [pscustomobject]@{ Line='Warrants'; Amount=$ttmWarrants },
    [pscustomobject]@{ Line='AFS debt reclassification'; Amount=$ttmAFSReclass },
    [pscustomobject]@{ Line='Private-company upward marks'; Amount=$ttmPrivateMarks },
    [pscustomobject]@{ Line='Foreign exchange'; Amount=$ttmFX },
    [pscustomobject]@{ Line='Other'; Amount=$ttmOtherMarks },
    [pscustomobject]@{ Line='Total'; Amount=$ttmOtherIncomeMarks }
) | Format-Table -AutoSize

# Balance-sheet bridge at September 30, 2026.
$unrestrictedCashAndMarketable = [decimal]114226
$minimumOperatingLiquidity = [decimal]50000
$foreignFundsConservativelyExcluded = [decimal]16500
$excessLiquid = $unrestrictedCashAndMarketable - $minimumOperatingLiquidity - $foreignFundsConservativelyExcluded
$ttmOperatingExpense = [decimal]($ttm.Revenue - $ttm.OperatingIncome)
$monthlyOperatingExpense = [decimal]($ttmOperatingExpense / 12)
$minimumLiquidityMonths = [decimal]($minimumOperatingLiquidity / $monthlyOperatingExpense)
$nonMarketableInvestments = [decimal](146200 + 143700 + 4300 + 395)
$faceDebt = [decimal]180887
$shortTermFacilities = [decimal]380
$financeLeasePV = [decimal]14495
$financingObligationsPV = [decimal](9300 + 426)
$financialDebt = $faceDebt + $shortTermFacilities + $financeLeasePV + $financingObligationsPV
$coverShares = [decimal]10813.138306
$dilutiveAwards = [decimal]132
$dilutedShares = $coverShares + $dilutiveAwards

""
"BALANCE-SHEET / SHARE BRIDGE (USD millions except shares)"
"Excess liquid assets = {0:N0} - {1:N0} - {2:N0} = {3:N0}" -f $unrestrictedCashAndMarketable,$minimumOperatingLiquidity,$foreignFundsConservativelyExcluded,$excessLiquid
"Minimum operating liquidity covers {0:N2} months of TTM operating expense ({1:N0} / ({2:N0} / 12))" -f $minimumLiquidityMonths,$minimumOperatingLiquidity,$ttmOperatingExpense
"Separately valued non-marketable investments (carrying value) = {0:N0}" -f $nonMarketableInvestments
"Financial debt incl. finance leases and financing obligations = {0:N0}" -f $financialDebt
"Diluted share count = {0:N3} + {1:N0} = {2:N3} million" -f $coverShares,$dilutiveAwards,$dilutedShares
