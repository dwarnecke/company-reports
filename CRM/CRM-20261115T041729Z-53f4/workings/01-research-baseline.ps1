# Salesforce (CRM) research-stage baseline calculations.
# All monetary inputs are USD millions unless noted. Inputs come from the
# fiscal 2022-2026 Forms 10-K and the Form 10-Q for the six months ended
# July 31, 2026. Positive capex is a cash outflow. Working-capital investment
# is the negative of the aggregate operating working-capital cash-flow effect.
# Primary inputs:
# FY26 Form 10-K, pp. 57-61:
# https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm
# Q2 FY27 Form 10-Q, pp. 3-7, 18-25:
# https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm
# FY24 Form 10-K, pp. 61-65 (FY22-FY24 history):
# https://www.sec.gov/Archives/edgar/data/1108524/000110852424000005/crm-20240131.htm

$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

function Fmt([decimal]$Value, [int]$Places = 2) {
    return $Value.ToString("N$Places")
}

Write-Output "Decimal arithmetic check: 0.1 + 0.2 = $([decimal]0.1 + [decimal]0.2)"

# Latest fiscal year and six-month bridge.
$fy26 = [ordered]@{
    Revenue = [decimal]41525; NetIncome = [decimal]7457; DA = [decimal]3631
    Capex = [decimal]594; SBC = [decimal]3509; Restructuring = [decimal]586
    StrategicGain = [decimal]1017; DebtIssued = [decimal]6000; DebtRepaid = [decimal]0
    FinanceObligationRepaid = [decimal]584; BusinessCombinations = [decimal]9268
    CommissionCash = [decimal]2811; CommissionAmort = [decimal]2197
    AR = [decimal]-2160; PrepaidsOther = [decimal]819; APAccrued = [decimal]1014
    LeaseLiabilities = [decimal]-567; UnearnedRevenue = [decimal]2924
}
$ytd26 = [ordered]@{
    Revenue = [decimal]22478; NetIncome = [decimal]5633; DA = [decimal]1951
    Capex = [decimal]316; SBC = [decimal]1763; Restructuring = [decimal]174
    StrategicGain = [decimal]3171; DebtIssued = [decimal]24842; DebtRepaid = [decimal]0
    FinanceObligationRepaid = [decimal]306; BusinessCombinations = [decimal]1504
    CommissionCash = [decimal]1057; CommissionAmort = [decimal]1173
    AR = [decimal]8035; PrepaidsOther = [decimal]510; APAccrued = [decimal]-1006
    LeaseLiabilities = [decimal]-285; UnearnedRevenue = [decimal]-5576
}
$ytd25 = [ordered]@{
    Revenue = [decimal]20065; NetIncome = [decimal]3428; DA = [decimal]1660
    Capex = [decimal]314; SBC = [decimal]1607; Restructuring = [decimal]40
    StrategicGain = [decimal]-57; DebtIssued = [decimal]0; DebtRepaid = [decimal]0
    FinanceObligationRepaid = [decimal]278; BusinessCombinations = [decimal]54
    CommissionCash = [decimal]771; CommissionAmort = [decimal]1089
    AR = [decimal]6349; PrepaidsOther = [decimal]-513; APAccrued = [decimal]-1224
    LeaseLiabilities = [decimal]-278; UnearnedRevenue = [decimal]-4188
}

function WcCashEffect($P) {
    return [decimal]$P.AR + [decimal]$P.PrepaidsOther + [decimal]$P.APAccrued +
        [decimal]$P.LeaseLiabilities + [decimal]$P.UnearnedRevenue
}

$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncome','DA','Capex','SBC','Restructuring','StrategicGain','DebtIssued','DebtRepaid','FinanceObligationRepaid','BusinessCombinations','CommissionCash','CommissionAmort')) {
    $ttm[$line] = [decimal]$fy26[$line] + [decimal]$ytd26[$line] - [decimal]$ytd25[$line]
}
$fy26WcCash = WcCashEffect $fy26
$ytd26WcCash = WcCashEffect $ytd26
$ytd25WcCash = WcCashEffect $ytd25
$ttmWcCash = $fy26WcCash + $ytd26WcCash - $ytd25WcCash
$ttmWcInvestment = -$ttmWcCash
$ttmCommissionReinvestment = ($fy26.CommissionCash - $fy26.CommissionAmort) +
    ($ytd26.CommissionCash - $ytd26.CommissionAmort) -
    ($ytd25.CommissionCash - $ytd25.CommissionAmort)
$ttmAcquisitionReinvestment = $ttm.BusinessCombinations
$ttmOtherReinvestment = $ttmCommissionReinvestment + $ttmAcquisitionReinvestment
$ttmNetBorrowing = $ttm.DebtIssued - $ttm.DebtRepaid - $ttm.FinanceObligationRepaid
$ttmOwnerCashRaw = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttmWcInvestment -
    $ttmOtherReinvestment + $ttmNetBorrowing

Write-Output "`nTTM bridge"
Write-Output "Line | FY26 | 6m Jul-26 | 6m Jul-25 | TTM"
foreach ($line in @('Revenue','NetIncome','DA','Capex','SBC','Restructuring','StrategicGain')) {
    Write-Output "$line | $($fy26[$line]) | $($ytd26[$line]) | $($ytd25[$line]) | $($ttm[$line])"
}
Write-Output "WC cash effect | $fy26WcCash | $ytd26WcCash | $ytd25WcCash | $ttmWcCash"
Write-Output "WC investment (-cash effect) | $(-$fy26WcCash) | $(-$ytd26WcCash) | $(-$ytd25WcCash) | $ttmWcInvestment"
Write-Output "Capitalized commission net reinvestment | $($fy26.CommissionCash-$fy26.CommissionAmort) | $($ytd26.CommissionCash-$ytd26.CommissionAmort) | $($ytd25.CommissionCash-$ytd25.CommissionAmort) | $ttmCommissionReinvestment"
Write-Output "Business-combination cash reinvestment | $($fy26.BusinessCombinations) | $($ytd26.BusinessCombinations) | $($ytd25.BusinessCombinations) | $ttmAcquisitionReinvestment"
Write-Output "Total other identified reinvestment | n/a | n/a | n/a | $ttmOtherReinvestment"
Write-Output "Net borrowing after debt/financing-obligation repayments | $($fy26.DebtIssued-$fy26.DebtRepaid-$fy26.FinanceObligationRepaid) | $($ytd26.DebtIssued-$ytd26.DebtRepaid-$ytd26.FinanceObligationRepaid) | $($ytd25.DebtIssued-$ytd25.DebtRepaid-$ytd25.FinanceObligationRepaid) | $ttmNetBorrowing"
Write-Output "Raw policy owner-cash bridge (unnormalized) = $ttmOwnerCashRaw"

# Fiscal history. The WC component is entered as the aggregate cash-flow effect;
# the reported ratio below is investment, i.e. the sign is reversed.
$history = @(
    [pscustomobject]@{FY='2022'; Revenue=[decimal]26492; OpIncome=[decimal]548; NetIncome=[decimal]1444; DA=[decimal]3298; Capex=[decimal]717; SBC=[decimal]2779; WcCash=[decimal]625; Restructuring=[decimal]0; StrategicGain=[decimal]1211},
    [pscustomobject]@{FY='2023'; Revenue=[decimal]31352; OpIncome=[decimal]1030; NetIncome=[decimal]208; DA=[decimal]3786; Capex=[decimal]798; SBC=[decimal]3279; WcCash=[decimal]276; Restructuring=[decimal]828; StrategicGain=[decimal]-239},
    [pscustomobject]@{FY='2024'; Revenue=[decimal]34857; OpIncome=[decimal]5011; NetIncome=[decimal]4136; DA=[decimal]3959; Capex=[decimal]736; SBC=[decimal]2787; WcCash=[decimal]-978; Restructuring=[decimal]988; StrategicGain=[decimal]-277},
    [pscustomobject]@{FY='2025'; Revenue=[decimal]37895; OpIncome=[decimal]7205; NetIncome=[decimal]6197; DA=[decimal]3477; Capex=[decimal]658; SBC=[decimal]3183; WcCash=[decimal]140; Restructuring=[decimal]461; StrategicGain=[decimal]-121},
    [pscustomobject]@{FY='2026'; Revenue=[decimal]41525; OpIncome=[decimal]8331; NetIncome=[decimal]7457; DA=[decimal]3631; Capex=[decimal]594; SBC=[decimal]3509; WcCash=[decimal]2030; Restructuring=[decimal]586; StrategicGain=[decimal]1017}
)

Write-Output "`nFive-year history and ratios"
Write-Output "FY | Revenue | Op margin % | Net margin % | D&A/rev % | Capex/rev % | WC invest/rev % | SBC/rev %"
foreach ($h in $history) {
    $wcInvestment = -$h.WcCash
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7}" -f
        $h.FY, $h.Revenue, (Fmt (Pct $h.OpIncome $h.Revenue)),
        (Fmt (Pct $h.NetIncome $h.Revenue)), (Fmt (Pct $h.DA $h.Revenue)),
        (Fmt (Pct $h.Capex $h.Revenue)), (Fmt (Pct $wcInvestment $h.Revenue)),
        (Fmt (Pct $h.SBC $h.Revenue)))
}

# Unit economics and capital return diagnostics.
$subscriptionRevenue = [decimal]39388
$subscriptionCost = [decimal]6796
$servicesRevenue = [decimal]2137
$servicesCost = [decimal]2474
$salesMarketing = [decimal]14345
$rpoJul26 = [decimal]66300
$taxRateJudgment = [decimal]0.22
$fy25Debt = [decimal]8433; $fy25Equity = [decimal]61173; $fy25CashSecurities = [decimal]14032; $fy25Strategic = [decimal]4852
$fy26Debt = [decimal]14439; $fy26Equity = [decimal]59142; $fy26CashSecurities = [decimal]9565; $fy26Strategic = [decimal]7591
$fy25InvestedCapital = $fy25Debt + $fy25Equity - $fy25CashSecurities - $fy25Strategic
$fy26InvestedCapital = $fy26Debt + $fy26Equity - $fy26CashSecurities - $fy26Strategic
$averageInvestedCapital = ($fy25InvestedCapital + $fy26InvestedCapital) / [decimal]2
$nopat = [decimal]8331 * ([decimal]1 - $taxRateJudgment)
$roic = $nopat / $averageInvestedCapital

Write-Output "`nUnit economics and return diagnostics"
Write-Output "Subscription/support gross profit = $($subscriptionRevenue-$subscriptionCost); margin % = $(Fmt (Pct ($subscriptionRevenue-$subscriptionCost) $subscriptionRevenue))"
Write-Output "Professional services gross profit = $($servicesRevenue-$servicesCost); margin % = $(Fmt (Pct ($servicesRevenue-$servicesCost) $servicesRevenue))"
Write-Output "Consolidated gross margin % = $(Fmt (Pct (($subscriptionRevenue+$servicesRevenue)-($subscriptionCost+$servicesCost)) ($subscriptionRevenue+$servicesRevenue)))"
Write-Output "Sales & marketing / revenue % = $(Fmt (Pct $salesMarketing $fy26.Revenue))"
Write-Output "RPO / TTM revenue = $(Fmt ($rpoJul26/$ttm.Revenue))x"
Write-Output "FY26 NOPAT at 22% judgment tax = $(Fmt $nopat); average FY25/FY26 invested capital = $(Fmt $averageInvestedCapital); rough ROIC % = $(Fmt (Pct $nopat $averageInvestedCapital))"

# Latest balance sheet and asset classification.
$cash = [decimal]8310
$marketable = [decimal]3093
$strategicInvestments = [decimal]11324
$debtCarrying = [decimal]39288
$debtPrincipal = [decimal]39500
$minimumOperatingLiquidityJudgment = [decimal]6000
$excessCashAndMarketable = $cash + $marketable - $minimumOperatingLiquidityJudgment
Write-Output "`nBalance sheet"
Write-Output "Cash + marketable securities = $($cash+$marketable)"
Write-Output "Minimum operating liquidity judgment = $minimumOperatingLiquidityJudgment"
Write-Output "Excess cash/marketable securities = $excessCashAndMarketable"
Write-Output "Strategic investments (separate asset) = $strategicInvestments"
Write-Output "Debt carrying value = $debtCarrying; principal = $debtPrincipal"

# Share-count estimate. The September Investor Day disclosed an expected ASR
# average price of $182; exact October settlement had not been filed by the
# valuation date. Cover shares are as of August 20, 2026.
$coverShares = [decimal]823
$quarterDilution = [decimal]1
$asrDollars = [decimal]25000
$asrExpectedAveragePrice = [decimal]182
$initialAsrShares = [decimal]103
$totalAsrSharesEstimate = $asrDollars / $asrExpectedAveragePrice
$additionalAsrSharesEstimate = $totalAsrSharesEstimate - $initialAsrShares
$postSettlementBasicEstimate = $coverShares - $additionalAsrSharesEstimate
$postSettlementDilutedEstimate = $postSettlementBasicEstimate + $quarterDilution
$preFinalSettlementDilutedReference = $coverShares + $quarterDilution
Write-Output "`nShare count"
Write-Output "Estimated total ASR shares at expected average price = $(Fmt $totalAsrSharesEstimate)"
Write-Output "Estimated additional October ASR shares = $(Fmt $additionalAsrSharesEstimate)"
Write-Output "Estimated post-final-settlement basic shares = $(Fmt $postSettlementBasicEstimate)"
Write-Output "Best-supported diluted estimate = $(Fmt $postSettlementDilutedEstimate)"
Write-Output "Pre-final-settlement diluted reference = $(Fmt $preFinalSettlementDilutedReference)"

# Capital-allocation totals for the periods shown in filed cash-flow statements.
$buybacks = [decimal]0 + [decimal]4000 + [decimal]7620 + [decimal]7829 + [decimal]12596 + [decimal]27332
$dividends = [decimal]0 + [decimal]1537 + [decimal]1587 + [decimal]729
Write-Output "`nCapital allocation"
Write-Output "Repurchases FY22-FY26 plus six months FY27 = $buybacks"
Write-Output "Dividends FY24-FY26 plus six months FY27 = $dividends"
