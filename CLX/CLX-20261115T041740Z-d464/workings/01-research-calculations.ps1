$ErrorActionPreference = 'Stop'

# Reproduction script for CLX Stage 01 research. All monetary inputs are USD millions
# unless stated otherwise. Filing inputs appear at the top of each calculation.

function Percent([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

Write-Output 'KNOWN DECIMAL TEST'
$known = [decimal]1.5 + [decimal]2.5
Write-Output ("1.5 + 2.5 = {0} (expected 4.0)" -f $known)

Write-Output "`nTTM BRIDGE: FY2026 + Q1 FY2027 - Q1 FY2026"
$bridge = @(
    [pscustomobject]@{ Line='Revenue'; FY2026=[decimal]6720; Q1FY2027=[decimal]1905; Q1FY2026=[decimal]1429 },
    [pscustomobject]@{ Line='Net income attributable to Clorox'; FY2026=[decimal]587; Q1FY2027=[decimal]170; Q1FY2026=[decimal]80 },
    [pscustomobject]@{ Line='D&A'; FY2026=[decimal]247; Q1FY2027=[decimal]74; Q1FY2026=[decimal]56 },
    [pscustomobject]@{ Line='Capital expenditures'; FY2026=[decimal]207; Q1FY2027=[decimal]38; Q1FY2026=[decimal]36 },
    [pscustomobject]@{ Line='Core working-capital investment'; FY2026=[decimal]-120; Q1FY2027=[decimal]74; Q1FY2026=[decimal]18 },
    [pscustomobject]@{ Line='Stock-based compensation'; FY2026=[decimal]48; Q1FY2027=[decimal]9; Q1FY2026=[decimal]10 },
    [pscustomobject]@{ Line='Net borrowing'; FY2026=[decimal]2565; Q1FY2027=[decimal]89; Q1FY2026=[decimal]214 }
)
$bridgeResults = foreach ($row in $bridge) {
    $ttm = $row.FY2026 + $row.Q1FY2027 - $row.Q1FY2026
    [pscustomobject]@{
        Line=$row.Line
        FY2026=$row.FY2026
        Q1FY2027=$row.Q1FY2027
        Q1FY2026=$row.Q1FY2026
        TTM=$ttm
    }
}
$bridgeResults | Format-Table -AutoSize | Out-String | Write-Output

Write-Output 'WORKING-CAPITAL CASH-EFFECT CHECK'
$wcChecks = @(
    [pscustomobject]@{ Period='FY2022'; Receivables=[decimal]-84; Inventory=[decimal]-18; Prepaids=[decimal]16; Payables=[decimal]-47 },
    [pscustomobject]@{ Period='FY2023'; Receivables=[decimal]-13; Inventory=[decimal]58; Prepaids=[decimal]-1; Payables=[decimal]157 },
    [pscustomobject]@{ Period='FY2024'; Receivables=[decimal]-34; Inventory=[decimal]55; Prepaids=[decimal]25; Payables=[decimal]-140 },
    [pscustomobject]@{ Period='FY2025'; Receivables=[decimal]-145; Inventory=[decimal]63; Prepaids=[decimal]-9; Payables=[decimal]-124 },
    [pscustomobject]@{ Period='FY2026'; Receivables=[decimal]151; Inventory=[decimal]-71; Prepaids=[decimal]2; Payables=[decimal]38 },
    [pscustomobject]@{ Period='Q1 FY2027'; Receivables=[decimal]42; Inventory=[decimal]-4; Prepaids=[decimal]-44; Payables=[decimal]-68 },
    [pscustomobject]@{ Period='Q1 FY2026'; Receivables=[decimal]118; Inventory=[decimal]-55; Prepaids=[decimal]-41; Payables=[decimal]-40 }
)
$wcResults = foreach ($row in $wcChecks) {
    $cashEffect = $row.Receivables + $row.Inventory + $row.Prepaids + $row.Payables
    [pscustomobject]@{
        Period=$row.Period
        CashEffect=$cashEffect
        Investment=-$cashEffect
    }
}
$wcResults | Format-Table -AutoSize | Out-String | Write-Output
$ttmWc = [decimal]-120 + [decimal]74 - [decimal]18
Write-Output ("TTM core working-capital investment = -120 + 74 - 18 = {0}" -f $ttmWc)

Write-Output "`nFIVE-YEAR HISTORY AND RATIOS"
$history = @(
    [pscustomobject]@{ FY='2022'; Revenue=[decimal]7107; GrossProfit=[decimal]2545; NetIncome=[decimal]462; DA=[decimal]224; Capex=[decimal]251; WCInvestment=[decimal]133; SBC=[decimal]52 },
    [pscustomobject]@{ FY='2023'; Revenue=[decimal]7389; GrossProfit=[decimal]2908; NetIncome=[decimal]149; DA=[decimal]236; Capex=[decimal]228; WCInvestment=[decimal]-201; SBC=[decimal]73 },
    [pscustomobject]@{ FY='2024'; Revenue=[decimal]7093; GrossProfit=[decimal]3048; NetIncome=[decimal]280; DA=[decimal]235; Capex=[decimal]212; WCInvestment=[decimal]94; SBC=[decimal]74 },
    [pscustomobject]@{ FY='2025'; Revenue=[decimal]7104; GrossProfit=[decimal]3213; NetIncome=[decimal]810; DA=[decimal]219; Capex=[decimal]220; WCInvestment=[decimal]215; SBC=[decimal]81 },
    [pscustomobject]@{ FY='2026'; Revenue=[decimal]6720; GrossProfit=[decimal]2844; NetIncome=[decimal]587; DA=[decimal]247; Capex=[decimal]207; WCInvestment=[decimal]-120; SBC=[decimal]48 }
)
$historyRatios = foreach ($row in $history) {
    [pscustomobject]@{
        FY=$row.FY
        Revenue=$row.Revenue
        GrossMarginPct=[math]::Round((Percent $row.GrossProfit $row.Revenue), 2)
        NetMarginPct=[math]::Round((Percent $row.NetIncome $row.Revenue), 2)
        CapexPct=[math]::Round((Percent $row.Capex $row.Revenue), 2)
        DAPct=[math]::Round((Percent $row.DA $row.Revenue), 2)
        WCInvestmentPct=[math]::Round((Percent $row.WCInvestment $row.Revenue), 2)
        SBCPct=[math]::Round((Percent $row.SBC $row.Revenue), 2)
    }
}
$historyRatios | Format-Table -AutoSize | Out-String | Write-Output

$ttmRevenue = [decimal]7196
$ttmNetIncome = [decimal]677
$ttmDA = [decimal]265
$ttmCapex = [decimal]209
$ttmSBC = [decimal]47
Write-Output ("TTM net margin = {0:N2}%" -f (Percent $ttmNetIncome $ttmRevenue))
Write-Output ("TTM D&A / revenue = {0:N2}%" -f (Percent $ttmDA $ttmRevenue))
Write-Output ("TTM capex / revenue = {0:N2}%" -f (Percent $ttmCapex $ttmRevenue))
Write-Output ("TTM working-capital investment / revenue = {0:N2}%" -f (Percent $ttmWc $ttmRevenue))
Write-Output ("TTM SBC / revenue = {0:N2}%" -f (Percent $ttmSBC $ttmRevenue))

Write-Output "`nSEGMENT ADJUSTED EBIT MARGINS"
$segments = @(
    [pscustomobject]@{ Segment='Health and Wellness'; Revenue2026=[decimal]2697; Profit2026=[decimal]678; Revenue2025=[decimal]2697; Profit2025=[decimal]840 },
    [pscustomobject]@{ Segment='Household'; Revenue2026=[decimal]1787; Profit2026=[decimal]192; Revenue2025=[decimal]2001; Profit2025=[decimal]325 },
    [pscustomobject]@{ Segment='Lifestyle'; Revenue2026=[decimal]1123; Profit2026=[decimal]208; Revenue2025=[decimal]1303; Profit2025=[decimal]290 },
    [pscustomobject]@{ Segment='International'; Revenue2026=[decimal]1113; Profit2026=[decimal]113; Revenue2025=[decimal]1065; Profit2025=[decimal]110 },
    [pscustomobject]@{ Segment='Corporate and Other'; Revenue2026=[decimal]0; Profit2026=[decimal]-161; Revenue2025=[decimal]38; Profit2025=[decimal]-249 }
)
$segmentResults = foreach ($row in $segments) {
    $margin2026 = if ($row.Revenue2026 -ne 0) { [math]::Round((Percent $row.Profit2026 $row.Revenue2026), 2) } else { $null }
    $margin2025 = if ($row.Revenue2025 -ne 0) { [math]::Round((Percent $row.Profit2025 $row.Revenue2025), 2) } else { $null }
    [pscustomobject]@{
        Segment=$row.Segment
        Margin2026Pct=$margin2026
        Margin2025Pct=$margin2025
    }
}
$segmentResults | Format-Table -AutoSize | Out-String | Write-Output
$reportableRevenue2026 = [decimal]2697 + [decimal]1787 + [decimal]1123 + [decimal]1113
$reportableProfit2026 = [decimal]678 + [decimal]192 + [decimal]208 + [decimal]113
$reportableRevenue2025 = [decimal]2697 + [decimal]2001 + [decimal]1303 + [decimal]1065
$reportableProfit2025 = [decimal]840 + [decimal]325 + [decimal]290 + [decimal]110
Write-Output ("Reportable-segment margin FY2026 = {0:N2}%" -f (Percent $reportableProfit2026 $reportableRevenue2026))
Write-Output ("Reportable-segment margin FY2025 = {0:N2}%" -f (Percent $reportableProfit2025 $reportableRevenue2025))
Write-Output ("Total adjusted EBIT margin including Corporate/Other FY2026 = {0:N2}%" -f (Percent ([decimal]1030) ([decimal]6720)))
Write-Output ("Total adjusted EBIT margin including Corporate/Other FY2025 = {0:N2}%" -f (Percent ([decimal]1316) ([decimal]7104)))

Write-Output "`nOWNER CASH FLOW BRIDGE (REPORTED, NOT NORMALIZED)"
$otherReinvestment = [decimal]2104 + [decimal]476
$netBorrowing = [decimal]2440
$ownerCashFlow = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWc - $otherReinvestment + $netBorrowing
Write-Output ("Other identified reinvestment = GOJO acquisition 2,104 + Glad interest purchase 476 = {0}" -f $otherReinvestment)
Write-Output ("Owner cash flow = 677 + 265 - 209 - (-64) - 2,580 + 2,440 = {0}" -f $ownerCashFlow)

Write-Output "`nSHARES, CASH, DEBT, AND INTEREST"
$coverShares = [decimal]121.147396
$incrementalDilution = [decimal]0.408
$dilutedDateShares = $coverShares + $incrementalDilution
$cash = [decimal]184
$restrictedCash = [decimal]3
$minimumOperatingCash = [decimal]150
$excessCash = $cash - $minimumOperatingCash
$debt = [decimal]1175 + [decimal]1 + [decimal]3982
$debtNetOfExcessCash = $debt - $excessCash
$ttmInterest = [decimal]130 + [decimal]52 - [decimal]23
Write-Output ("Estimated diluted shares at valuation date = 121.147396 + 0.408 = {0:N6} million" -f $dilutedDateShares)
Write-Output ("Excess cash judgment = 184 cash - 150 operating minimum = {0}; restricted cash {1} excluded" -f $excessCash, $restrictedCash)
Write-Output ("Debt = 1,175 notes/loans + 1 current maturity + 3,982 long-term = {0}" -f $debt)
Write-Output ("Debt net of excess cash = {0}" -f $debtNetOfExcessCash)
Write-Output ("TTM interest expense = 130 + 52 - 23 = {0}" -f $ttmInterest)

Write-Output "`nCAPITAL ALLOCATION, FY2022-FY2026"
$capexTotal = [decimal]251 + [decimal]228 + [decimal]212 + [decimal]220 + [decimal]207
$dividendTotal = [decimal]571 + [decimal]583 + [decimal]595 + [decimal]602 + [decimal]602
$repurchaseTotal = [decimal]25 + [decimal]0 + [decimal]0 + [decimal]332 + [decimal]256
$acquisitionTotal = [decimal]2104 + [decimal]476
$divestitureProceeds = [decimal]17 + [decimal]128
$netBorrowingFiveYear = [decimal]-83 + [decimal]-188 + [decimal]-45 + [decimal]0 + [decimal]2565
$gojoGoodwillAndIntangibles = [decimal]717 + [decimal]487 + [decimal]569
$gojoPrice = [decimal]2147
Write-Output ("Capex total = {0}" -f $capexTotal)
Write-Output ("Common dividends total = {0}" -f $dividendTotal)
Write-Output ("Share repurchases total = {0}" -f $repurchaseTotal)
Write-Output ("GOJO plus Glad interest cash investment = {0}" -f $acquisitionTotal)
Write-Output ("Divestiture proceeds = {0}" -f $divestitureProceeds)
Write-Output ("Net borrowing total = {0}" -f $netBorrowingFiveYear)
Write-Output ("GOJO goodwill plus identifiable intangibles = {0}, or {1:N2}% of cash consideration" -f $gojoGoodwillAndIntangibles, (Percent $gojoGoodwillAndIntangibles $gojoPrice))

Write-Output "`nCOMPANY-REPORTED ECONOMIC-PROFIT CAPITAL RETURNS"
$economicProfitInputs = @(
    [pscustomobject]@{ FY='2024'; AdjustedAfterTaxProfit=[decimal]841; AverageCapital=[decimal]2978 },
    [pscustomobject]@{ FY='2025'; AdjustedAfterTaxProfit=[decimal]1027; AverageCapital=[decimal]3009 },
    [pscustomobject]@{ FY='2026'; AdjustedAfterTaxProfit=[decimal]775; AverageCapital=[decimal]4202 }
)
$economicProfitResults = foreach ($row in $economicProfitInputs) {
    [pscustomobject]@{
        FY=$row.FY
        ReturnOnAverageCapitalPct=[math]::Round((Percent $row.AdjustedAfterTaxProfit $row.AverageCapital), 2)
    }
}
$economicProfitResults | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nTTM ONE-OFF CHECKS"
$ttmGojoCosts = [decimal]58 + [decimal]26
$ttmDigitalCosts = [decimal]59 + [decimal]0 - [decimal]32
Write-Output ("GOJO acquisition/integration costs = 58 + 26 = {0} pretax" -f $ttmGojoCosts)
Write-Output ("Digital-transformation costs = 59 + 0 - 32 = {0} pretax" -f $ttmDigitalCosts)
