# Berkshire Hathaway Research-stage baseline calculations
# Units are USD millions unless otherwise stated.
# Source inputs:
# 2025 Form 10-K, Consolidated Statements of Earnings and Cash Flows, pp. K-68 to K-70;
# 2023 Form 10-K, Consolidated Statements of Earnings and Cash Flows, pp. K-72 to K-74;
# 2026 Q3 Form 10-Q, Consolidated Statements of Earnings and Cash Flows, pp. 4 and 7;
# 2026 Q3 Form 10-Q, cover and Consolidated Balance Sheets, pp. cover and 2-3;
# 2025 Form 10-K, Note 26, pp. K-106 to K-109.

$ErrorActionPreference = 'Stop'

function Percent([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

# Required arithmetic sanity check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }
"Known decimal test: 2 + 3 = $known"

# Five fiscal years. Working-capital source is the sum of the cash-flow-statement
# changes in operating assets and liabilities. Investment is its sign inverse.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]276185; NetIncome=[decimal]89937; OperatingEarnings=[decimal]27600; DA=[decimal]10718; Capex=[decimal]13276; WCSource=[decimal](4194+1802+2306-5864-1862+154+2658+15330); InvestmentGain=[decimal]77576; SBC=[decimal]0},
    [pscustomobject]@{Year=2022; Revenue=[decimal]302020; NetIncome=[decimal]-22759; OperatingEarnings=[decimal]30800; DA=[decimal]10899; Capex=[decimal]15464; WCSource=[decimal](4057+769+1861-5621-4779-378+1995-12872); InvestmentGain=[decimal]-67623; SBC=[decimal]0},
    [pscustomobject]@{Year=2023; Revenue=[decimal]364482; NetIncome=[decimal]96223; OperatingEarnings=[decimal]37400; DA=[decimal]12486; Capex=[decimal]19409; WCSource=[decimal](2628+375+1854-1949+1426-1328+2570+14865); InvestmentGain=[decimal]74855; SBC=[decimal]0},
    [pscustomobject]@{Year=2024; Revenue=[decimal]371433; NetIncome=[decimal]88995; OperatingEarnings=[decimal]47400; DA=[decimal]12855; Capex=[decimal]18976; WCSource=[decimal](2173+698+376+626-206-2288-8163); InvestmentGain=[decimal]52799; SBC=[decimal]0},
    [pscustomobject]@{Year=2025; Revenue=[decimal]371444; NetIncome=[decimal]66968; OperatingEarnings=[decimal]44400; DA=[decimal]13476; Capex=[decimal]20927; WCSource=[decimal](3088+693+432-2426-861+429+1000); InvestmentGain=[decimal]39078; SBC=[decimal]0}
)

"`nFive-year history and ratios"
$history | ForEach-Object {
    $wcInvestment = -$_.WCSource
    [pscustomobject]@{
        Year = $_.Year
        Revenue = $_.Revenue
        NetIncome = $_.NetIncome
        NetMarginPct = [math]::Round((Percent $_.NetIncome $_.Revenue), 4)
        OperatingEarnings = $_.OperatingEarnings
        OperatingEarningsMarginPct = [math]::Round((Percent $_.OperatingEarnings $_.Revenue), 4)
        DA = $_.DA
        DAPctRevenue = [math]::Round((Percent $_.DA $_.Revenue), 4)
        Capex = $_.Capex
        CapexPctRevenue = [math]::Round((Percent $_.Capex $_.Revenue), 4)
        WCInvestment = $wcInvestment
        WCInvestmentPctRevenue = [math]::Round((Percent $wcInvestment $_.Revenue), 4)
        BerkshireIssuedSBC = $_.SBC
        SBCPctRevenue = [math]::Round((Percent $_.SBC $_.Revenue), 4)
        PretaxInvestmentGainLoss = $_.InvestmentGain
    }
} | Format-Table -AutoSize

# TTM = FY2025 + nine months 2026 - nine months 2025.
$fy = [ordered]@{
    Revenue=[decimal]371444; NetIncome=[decimal]66968; DA=[decimal]13476; Capex=[decimal]20927
    WCSource=[decimal](3088+693+432-2426-861+429+1000)
}
$ytdCurrent = [ordered]@{
    Revenue=[decimal]301130; NetIncome=[decimal]57885; DA=[decimal]10693; Capex=[decimal]16137
    WCSource=[decimal](582+911+2513-6988-4448+3826+4370)
}
$ytdPrior = [ordered]@{
    Revenue=[decimal]277212; NetIncome=[decimal]47769; DA=[decimal]9927; Capex=[decimal]14725
    WCSource=[decimal](2589+499+2583-5930-1689+1229+1183)
}

"`nTTM bridge (working capital shown as investment: negative means a cash source)"
$ttmRows = foreach ($line in @('Revenue','NetIncome','DA','Capex')) {
    [pscustomobject]@{
        Line=$line; FY2025=$fy[$line]; YTD2026=$ytdCurrent[$line]; YTD2025=$ytdPrior[$line]
        TTM=($fy[$line]+$ytdCurrent[$line]-$ytdPrior[$line])
    }
}
$ttmRows += [pscustomobject]@{
    Line='WorkingCapitalInvestment'; FY2025=-$fy.WCSource; YTD2026=-$ytdCurrent.WCSource; YTD2025=-$ytdPrior.WCSource
    TTM=(-$fy.WCSource-$ytdCurrent.WCSource+$ytdPrior.WCSource)
}
$ttmRows | Format-Table -AutoSize

# Supplemental owner-cash-flow bridge inputs: reported net borrowing.
$fyNetBorrowing = [decimal](3071-3050+6101-3974+878)
$currentNetBorrowing = [decimal](1716-3833+4823-1828-974)
$priorNetBorrowing = [decimal](1734-2672+4015-3253+628)
$ttmNetBorrowing = $fyNetBorrowing + $currentNetBorrowing - $priorNetBorrowing
"FY2025 net borrowing: $fyNetBorrowing"
"9M2026 net borrowing: $currentNetBorrowing"
"9M2025 net borrowing: $priorNetBorrowing"
"TTM net borrowing: $ttmNetBorrowing"
$fyBusinessAcquisitions=[decimal]1074
$currentBusinessAcquisitions=[decimal]16205
$priorBusinessAcquisitions=[decimal]918
$ttmBusinessAcquisitions=$fyBusinessAcquisitions+$currentBusinessAcquisitions-$priorBusinessAcquisitions
"TTM business acquisitions, net of cash acquired: $ttmBusinessAcquisitions"
$ttmMechanicalOwnerCash=[decimal]77084+[decimal]14242-[decimal]22339-([decimal]-2657)-$ttmBusinessAcquisitions+$ttmNetBorrowing
"TTM mechanical owner-cash subtotal before earnings normalization: $ttmMechanicalOwnerCash"

# Point-in-time Class B equivalent shares (each Class A share = 1,500 Class B shares).
$classA = [decimal]480476
$classB = [decimal]1403805594
$bEquivalentShares = $classA * [decimal]1500 + $classB
$aEquivalentShares = $bEquivalentShares / [decimal]1500
"`nShares at 2026-10-28"
"Class A: $classA"
"Class B: $classB"
"Class B equivalents: $bEquivalentShares"
"Class A equivalents: $aEquivalentShares"

# Point-in-time liquid financial assets. Unsettled T-bill purchases are removed.
$insuranceOtherCash = [decimal]36034
$treasuryBills = [decimal]336735
$unsettledTBillPayable = [decimal]20489
$minimumOperatingCash = [decimal]30000
$netCashAndTBillLiquidity = $insuranceOtherCash + $treasuryBills - $unsettledTBillPayable
$excessCashAndTBillLiquidity = $netCashAndTBillLiquidity - $minimumOperatingCash
$fixedMaturity = [decimal]17082
$equities = [decimal]335515
$equityMethod = [decimal]20650
$grossExcessFinancialAssets = $excessCashAndTBillLiquidity + $fixedMaturity + $equities + $equityMethod
$debt = [decimal]45767 + [decimal]85016
"`nBalance-sheet calculations at 2026-09-30"
"Net Insurance and Other cash plus T-bills: $netCashAndTBillLiquidity"
"Judgmental minimum operating cash: $minimumOperatingCash"
"Excess cash plus T-bills: $excessCashAndTBillLiquidity"
"Fixed-maturity investments: $fixedMaturity"
"Equity securities: $equities"
"Equity-method investments: $equityMethod"
"Gross excess financial assets before tax/statutory constraints: $grossExcessFinancialAssets"
"Total notes payable and other borrowings: $debt"

# 2025 year-end contractual principal maturities; the September 2026 debt balance is above.
$maturity2026=[decimal]9782
$maturity2027=[decimal]6631
$maturity2028=[decimal]5193
$maturity2029=[decimal]6336
$maturity2030=[decimal]5793
$debtAt2025=[decimal]129081
$thereafter=$debtAt2025-$maturity2026-$maturity2027-$maturity2028-$maturity2029-$maturity2030
"2025 year-end debt maturities: 2026=$maturity2026; 2027=$maturity2027; 2028=$maturity2028; 2029=$maturity2029; 2030=$maturity2030; thereafter=$thereafter; total=$debtAt2025"

# Latest annual reportable segment data and reconciliation.
$segments = @(
    [pscustomobject]@{Segment='Insurance - underwriting'; Rev2025=[decimal]88902; Rev2024=[decimal]88257; EBT2025=[decimal]9460; EBT2024=[decimal]11405},
    [pscustomobject]@{Segment='Insurance - investment income'; Rev2025=[decimal]15310; Rev2024=[decimal]16812; EBT2025=[decimal]15261; EBT2024=[decimal]16748},
    [pscustomobject]@{Segment='Insurance total'; Rev2025=[decimal]104212; Rev2024=[decimal]105069; EBT2025=[decimal]24721; EBT2024=[decimal]28153},
    [pscustomobject]@{Segment='BNSF'; Rev2025=[decimal]23533; Rev2024=[decimal]23572; EBT2025=[decimal]7175; EBT2024=[decimal]6648},
    [pscustomobject]@{Segment='BHE'; Rev2025=[decimal]26297; Rev2024=[decimal]26348; EBT2025=[decimal]2342; EBT2024=[decimal]2292},
    [pscustomobject]@{Segment='Manufacturing'; Rev2025=[decimal]78487; Rev2024=[decimal]77231; EBT2025=[decimal]12571; EBT2024=[decimal]11895},
    [pscustomobject]@{Segment='Service and retailing'; Rev2025=[decimal]42647; Rev2024=[decimal]39874; EBT2025=[decimal]4039; EBT2024=[decimal]3700},
    [pscustomobject]@{Segment='McLane'; Rev2025=[decimal]50998; Rev2024=[decimal]51907; EBT2025=[decimal]676; EBT2024=[decimal]634},
    [pscustomobject]@{Segment='Pilot'; Rev2025=[decimal]42198; Rev2024=[decimal]46891; EBT2025=[decimal]190; EBT2024=[decimal]614},
    [pscustomobject]@{Segment='Operating businesses total'; Rev2025=[decimal]368372; Rev2024=[decimal]370892; EBT2025=[decimal]51714; EBT2024=[decimal]53936},
    [pscustomobject]@{Segment='Investment gains'; Rev2025=[decimal]0; Rev2024=[decimal]0; EBT2025=[decimal]39078; EBT2024=[decimal]52799},
    [pscustomobject]@{Segment='Equity method earnings/loss'; Rev2025=[decimal]0; Rev2024=[decimal]0; EBT2025=[decimal]-9590; EBT2024=[decimal]1841},
    [pscustomobject]@{Segment='Corporate, eliminations and other'; Rev2025=[decimal]3072; Rev2024=[decimal]541; EBT2025=[decimal]1257; EBT2024=[decimal]1800},
    [pscustomobject]@{Segment='Consolidated'; Rev2025=[decimal]371444; Rev2024=[decimal]371433; EBT2025=[decimal]82459; EBT2024=[decimal]110376}
)
"`nSegment table"
$segments | Format-Table -AutoSize

"`nSelected unit economics and segment margins"
$selectedMargins = $segments | Where-Object { $_.Segment -in @('Insurance - underwriting','BNSF','BHE','Manufacturing','Service and retailing','McLane','Pilot') } | ForEach-Object {
    [pscustomobject]@{
        Segment=$_.Segment
        PretaxMargin2025Pct=[math]::Round((Percent $_.EBT2025 $_.Rev2025),4)
        PretaxMargin2024Pct=[math]::Round((Percent $_.EBT2024 $_.Rev2024),4)
    }
}
$selectedMargins | Format-Table -AutoSize
$pilotGallons=[decimal]10900 # millions of gallons
"Pilot 2025 revenue per gallon (directional; includes non-fuel revenue): $([math]::Round(([decimal]42198/$pilotGallons),4)) dollars"
"Pilot 2025 pretax earnings per gallon (directional; includes non-fuel earnings): $([math]::Round(([decimal]190/$pilotGallons),4)) dollars"
$bnsfRailRevenue=[decimal]23350
$bnsfRailExpense=[decimal]15295
"BNSF 2025 railroad operating ratio: $([math]::Round((Percent $bnsfRailExpense $bnsfRailRevenue),4)) percent"
$averageFloat2025=([decimal]171000+[decimal]176000)/[decimal]2
$insuranceUnderwritingEarnings2025=[decimal]9460
"Insurance 2025 underwriting earnings / average float: $([math]::Round((Percent $insuranceUnderwritingEarnings2025 $averageFloat2025),4)) percent (float cost is the negative)"
$bheEarnings2025=[decimal]3979
$bhePretax2025=[decimal]2342
"BHE 2025 after-tax earnings attributable to Berkshire / segment revenue: $([math]::Round((Percent $bheEarnings2025 ([decimal]26297)),4)) percent"
"BHE 2025 pretax segment margin: $([math]::Round((Percent $bhePretax2025 ([decimal]26297)),4)) percent"
$claytonLoans=[decimal]29500
$claytonPretax=[decimal]1900
"Clayton 2025 total pretax earnings / year-end manufactured-home loans (mixed homebuilding and finance proxy): $([math]::Round((Percent $claytonPretax $claytonLoans),4)) percent"
$ttmInvestmentGain=[decimal]39078+[decimal]26418-[decimal]21868
$ttmFxGain=[decimal]-840+[decimal]286-([decimal]-1700)
"TTM pretax investment gains: $ttmInvestmentGain"
"TTM pretax FX gain on Berkshire/BHFC foreign-currency debt: $ttmFxGain"

# Internal cross-checks.
if (($fy.Revenue+$ytdCurrent.Revenue-$ytdPrior.Revenue) -ne [decimal]395362) { throw 'TTM revenue cross-check failed.' }
if ($bEquivalentShares -ne [decimal]2124519594) { throw 'Share conversion cross-check failed.' }
if ($netCashAndTBillLiquidity -ne [decimal]352280) { throw 'Liquidity cross-check failed.' }
"`nAll cross-checks passed."
