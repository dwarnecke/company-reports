$ErrorActionPreference = 'Stop'

# lululemon research-stage arithmetic. All monetary inputs are USD millions.
# Fiscal-year and interim inputs are transcribed from the company's 10-K and 10-Q.

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

function WorkingCapitalInvestment(
    [decimal]$AccountsReceivable,
    [decimal]$Inventory,
    [decimal]$Prepaids,
    [decimal]$AccountsPayable,
    [decimal]$AccruedLiabilities,
    [decimal]$AccruedCompensation,
    [decimal]$GiftCards,
    [decimal]$OtherLiabilities
) {
    # Cash-flow statement signs: positive is a source of cash. Investment is the inverse.
    return -($AccountsReceivable + $Inventory + $Prepaids + $AccountsPayable +
        $AccruedLiabilities + $AccruedCompensation + $GiftCards + $OtherLiabilities)
}

# Known-value test required by the analytical policy.
[decimal]$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }
Write-Output "Known decimal test: 1 + 2 = $known"

$fy = @{
    Revenue = [decimal]11102.600
    NetIncome = [decimal]1579.183
    DA = [decimal]496.228
    Capex = [decimal]680.802
    SBC = [decimal]62.203
}
$current = @{
    Revenue = [decimal]4887.234
    NetIncome = [decimal]524.271
    DA = [decimal]277.667
    Capex = [decimal]277.056
    SBC = [decimal]50.275
}
$prior = @{
    Revenue = [decimal]4895.879
    NetIncome = [decimal]685.477
    DA = [decimal]234.244
    Capex = [decimal]330.161
    SBC = [decimal]21.247
}

$ttmGrossProfit = Ttm ([decimal]6284.132) ([decimal]2800.696) ([decimal]2860.328)
$ttmOperatingIncome = Ttm ([decimal]2210.615) ([decimal]730.599) ([decimal]962.439)

# Working-capital inputs exclude tax timing, lease-accounting changes, and other
# non-current assets. FY2022 and FY2021 did not separately present receivables;
# zero therefore means the cash-flow statement had no separate receivable line.
$wcFy2025 = WorkingCapitalInvestment -AccountsReceivable (-65.755) -Inventory (-188.710) -Prepaids 47.779 -AccountsPayable 45.856 -AccruedLiabilities 98.421 -AccruedCompensation (-24.737) -GiftCards 41.253 -OtherLiabilities 20.632
$wcFy2024 = WorkingCapitalInvestment -AccountsReceivable 1.626 -Inventory (-156.085) -Prepaids (-71.789) -AccountsPayable (-57.044) -AccruedLiabilities 193.139 -AccruedCompensation (-112.110) -GiftCards 42.410 -OtherLiabilities 2.488
$wcFy2023 = WorkingCapitalInvestment -AccountsReceivable 6.580 -Inventory 66.584 -Prepaids 40.587 -AccountsPayable 177.367 -AccruedLiabilities (-71.734) -AccruedCompensation 70.327 -GiftCards 84.315 -OtherLiabilities 12.230
$wcFy2022 = WorkingCapitalInvestment -AccountsReceivable 0 -Inventory (-573.438) -Prepaids (-113.820) -AccountsPayable (-107.280) -AccruedLiabilities 65.364 -AccruedCompensation 47.254 -GiftCards 68.266 -OtherLiabilities (-2.925)
$wcFy2021 = WorkingCapitalInvestment -AccountsReceivable 0 -Inventory (-323.609) -Prepaids (-82.404) -AccountsPayable 117.655 -AccruedLiabilities 103.878 -AccruedCompensation 75.273 -GiftCards 71.441 -OtherLiabilities 30.073
$wcCurrent = WorkingCapitalInvestment -AccountsReceivable 20.370 -Inventory (-14.350) -Prepaids 16.308 -AccountsPayable 21.715 -AccruedLiabilities (-72.446) -AccruedCompensation (-63.487) -GiftCards (-37.628) -OtherLiabilities (-0.299)
$wcPrior = WorkingCapitalInvestment -AccountsReceivable (-15.929) -Inventory (-237.903) -Prepaids 69.037 -AccountsPayable 91.154 -AccruedLiabilities (-131.640) -AccruedCompensation (-61.249) -GiftCards (-59.616) -OtherLiabilities (-30.885)

$ttm = @{}
foreach ($key in $fy.Keys) { $ttm[$key] = Ttm $fy[$key] $current[$key] $prior[$key] }
$ttm.WCInvestment = Ttm $wcFy2025 $wcCurrent $wcPrior

Write-Output ''
Write-Output 'TTM reconciliation (USD millions)'
foreach ($key in @('Revenue','NetIncome','DA','Capex','SBC')) {
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $key,$fy[$key],$current[$key],$prior[$key],$ttm[$key])
}
Write-Output ("WCInvestment: {0} + {1} - {2} = {3}" -f $wcFy2025,$wcCurrent,$wcPrior,$ttm.WCInvestment)
Write-Output ("GrossProfit: 6284.132 + 2800.696 - 2860.328 = {0}" -f $ttmGrossProfit)
Write-Output ("OperatingIncome: 2210.615 + 730.599 - 962.439 = {0}" -f $ttmOperatingIncome)
Write-Output ("TTM margins: gross={0:N2}%; operating={1:N2}%; net={2:N2}%" -f (Pct $ttmGrossProfit $ttm.Revenue),(Pct $ttmOperatingIncome $ttm.Revenue),(Pct $ttm.NetIncome $ttm.Revenue))

$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]6256.617; GrossProfit=[decimal]3608.565; OperatingIncome=[decimal]1333.355; NetIncome=[decimal]975.322; DA=[decimal]224.206; Capex=[decimal]394.502; WC=$wcFy2021; SBC=[decimal]69.137; Stores=[decimal]574},
    [pscustomobject]@{Year=2022; Revenue=[decimal]8110.518; GrossProfit=[decimal]4492.340; OperatingIncome=[decimal]1328.408; NetIncome=[decimal]854.800; DA=[decimal]291.791; Capex=[decimal]638.657; WC=$wcFy2022; SBC=[decimal]78.075; Stores=[decimal]655},
    [pscustomobject]@{Year=2023; Revenue=[decimal]9619.278; GrossProfit=[decimal]5609.405; OperatingIncome=[decimal]2132.676; NetIncome=[decimal]1550.190; DA=[decimal]379.384; Capex=[decimal]651.865; WC=$wcFy2023; SBC=[decimal]93.560; Stores=[decimal]711},
    [pscustomobject]@{Year=2024; Revenue=[decimal]10588.126; GrossProfit=[decimal]6270.811; OperatingIncome=[decimal]2505.697; NetIncome=[decimal]1814.616; DA=[decimal]446.524; Capex=[decimal]689.232; WC=$wcFy2024; SBC=[decimal]90.011; Stores=[decimal]767},
    [pscustomobject]@{Year=2025; Revenue=[decimal]11102.600; GrossProfit=[decimal]6284.132; OperatingIncome=[decimal]2210.615; NetIncome=[decimal]1579.183; DA=[decimal]496.228; Capex=[decimal]680.802; WC=$wcFy2025; SBC=[decimal]62.203; Stores=[decimal]811}
)

Write-Output ''
Write-Output 'Five-year ratios (percent of revenue; WC is investment, so negative means release)'
foreach ($row in $history) {
    Write-Output ("{0}: gross={1:N2}%; op={2:N2}%; net={3:N2}%; D&A={4:N2}%; capex={5:N2}%; WC={6:N2}%; SBC={7:N2}%" -f $row.Year,(Pct $row.GrossProfit $row.Revenue),(Pct $row.OperatingIncome $row.Revenue),(Pct $row.NetIncome $row.Revenue),(Pct $row.DA $row.Revenue),(Pct $row.Capex $row.Revenue),(Pct $row.WC $row.Revenue),(Pct $row.SBC $row.Revenue))
}

# Owner-cash-flow bridge: no funded-debt borrowing or repayment, and no separately
# identified other reinvestment in this mechanical baseline. SBC is not added back.
$mechanicalOwnerCashFlow = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment
$refundAfterTax = [decimal]0.86 * [decimal]112.919 # filing's EPS effect x diluted Q2 shares
$refundAdjustedOcf = $mechanicalOwnerCashFlow - $refundAfterTax
Write-Output ''
Write-Output ("Mechanical TTM owner cash flow before normalization: {0}" -f $mechanicalOwnerCashFlow)
Write-Output ("Tariff-refund after-tax estimate: 0.86 x 112.919 = {0}" -f $refundAfterTax)
Write-Output ("Mechanical OCF excluding tariff refund: {0}" -f $refundAdjustedOcf)

# Share count at the valuation date: cover-page common and exchangeable shares at
# 2026-08-28 plus the Q2 diluted-over-basic weighted-average increment.
$dilutedShares = [decimal]105.594064 + [decimal]5.115961 + ([decimal]112.919 - [decimal]112.898)
Write-Output ''
Write-Output ("Diluted share estimate: 105.594064 + 5.115961 + (112.919 - 112.898) = {0} million" -f $dilutedShares)

# Unit-economics and capital-return screens.
$avgStores2025 = ([decimal]767 + [decimal]811) / [decimal]2
$storeChannelRevenuePerAvgStore = [decimal]5049.744 / $avgStores2025
$inventoryTurns2025 = [decimal]4818.468 / (([decimal]1442.081 + [decimal]1700.753) / [decimal]2)
$taxRate2025 = [decimal]659.784 / [decimal]2238.967
$nopat2025 = [decimal]2210.615 * ([decimal]1 - $taxRate2025)
$avgEquity = ([decimal]4961.840 + [decimal]4324.047) / [decimal]2
$avgLeases = (([decimal]298.724 + [decimal]1499.717) + ([decimal]275.154 + [decimal]1300.637)) / [decimal]2
$avgCash = ([decimal]1807.202 + [decimal]1984.336) / [decimal]2
$minimumCash = [decimal]500
$screenInvestedCapital = $avgEquity + $avgLeases - ($avgCash - $minimumCash)
$screenReturn = Pct $nopat2025 $screenInvestedCapital
$excessCashAug2026 = [decimal]1389.737 - $minimumCash
$excessCashAfterTaxBound = $excessCashAug2026 - [decimal]89.1
Write-Output ''
Write-Output ("2025 average stores: {0}; store-channel revenue / average store: {1:N3}" -f $avgStores2025,$storeChannelRevenuePerAvgStore)
Write-Output ("2025 sales per square foot change: (1426 / 1574 - 1) = {0:N2}%" -f (Pct (([decimal]1426)-([decimal]1574)) ([decimal]1574)))
Write-Output ("2025 inventory turns: {0:N3}x" -f $inventoryTurns2025)
Write-Output ("2025 NOPAT screen: {0:N3}; invested-capital screen: {1:N3}; return: {2:N2}%" -f $nopat2025,$screenInvestedCapital,$screenReturn)
Write-Output ("Excess cash at 2026-08-02 using 500 minimum: {0}" -f $excessCashAug2026)
Write-Output ("Conservative excess-cash lower bound after FY2025 unrecognized foreign-investment tax estimate: {0}" -f $excessCashAfterTaxBound)

# Selected segment and channel calculations.
Write-Output ''
Write-Output '2025 segment income margins'
Write-Output ("Americas: {0:N2}%" -f (Pct ([decimal]2560.658) ([decimal]7847.044)))
Write-Output ("China Mainland: {0:N2}%" -f (Pct ([decimal]701.123) ([decimal]1754.799)))
Write-Output ("Rest of World: {0:N2}%" -f (Pct ([decimal]345.901) ([decimal]1500.757)))
Write-Output 'Five-year segment income margins (Americas / China Mainland / Rest of World)'
$segmentHistory = @(
    [pscustomobject]@{Year=2021; AR=[decimal]5299.906; AI=[decimal]1867.016; CR=[decimal]434.261; CI=[decimal]167.318; RR=[decimal]522.450; RI=[decimal]67.674},
    [pscustomobject]@{Year=2022; AR=[decimal]6817.454; AI=[decimal]2503.740; CR=[decimal]576.503; CI=[decimal]196.865; RR=[decimal]716.561; RI=[decimal]103.204},
    [pscustomobject]@{Year=2023; AR=[decimal]7631.647; AI=[decimal]2937.184; CR=[decimal]963.760; CI=[decimal]337.316; RR=[decimal]1023.871; RI=[decimal]201.832},
    [pscustomobject]@{Year=2024; AR=[decimal]7928.156; AI=[decimal]3015.557; CR=[decimal]1361.337; CI=[decimal]509.859; RR=[decimal]1298.633; RI=[decimal]314.946},
    [pscustomobject]@{Year=2025; AR=[decimal]7847.044; AI=[decimal]2560.658; CR=[decimal]1754.799; CI=[decimal]701.123; RR=[decimal]1500.757; RI=[decimal]345.901}
)
foreach ($segmentRow in $segmentHistory) {
    Write-Output ("{0}: {1:N2}% / {2:N2}% / {3:N2}%" -f $segmentRow.Year,(Pct $segmentRow.AI $segmentRow.AR),(Pct $segmentRow.CI $segmentRow.CR),(Pct $segmentRow.RI $segmentRow.RR))
}
Write-Output 'H1 2026 segment income growth versus H1 2025'
Write-Output ("Americas: {0:N2}%" -f (Pct (([decimal]1002.893)-([decimal]1208.725)) ([decimal]1208.725)))
Write-Output ("China Mainland: {0:N2}%" -f (Pct (([decimal]354.339)-([decimal]306.125)) ([decimal]306.125)))
Write-Output ("Rest of World: {0:N2}%" -f (Pct (([decimal]144.396)-([decimal]154.099)) ([decimal]154.099)))
Write-Output ("Corporate expense change: {0:N2}%" -f (Pct (([decimal]771.029)-([decimal]706.510)) ([decimal]706.510)))
Write-Output 'TTM segment revenue and income'
$ttmAmericasRevenue = Ttm ([decimal]7847.044) ([decimal]3237.982) ([decimal]3432.775)
$ttmChinaRevenue = Ttm ([decimal]1754.799) ([decimal]885.490) ([decimal]760.999)
$ttmRowRevenue = Ttm ([decimal]1500.757) ([decimal]763.762) ([decimal]702.105)
$ttmAmericasIncome = Ttm ([decimal]2560.658) ([decimal]1002.893) ([decimal]1208.725)
$ttmChinaIncome = Ttm ([decimal]701.123) ([decimal]354.339) ([decimal]306.125)
$ttmRowIncome = Ttm ([decimal]345.901) ([decimal]144.396) ([decimal]154.099)
$ttmCorporateExpense = Ttm ([decimal]1397.067) ([decimal]771.029) ([decimal]706.510)
Write-Output ("Americas revenue={0}; segment income={1}; margin={2:N2}%" -f $ttmAmericasRevenue,$ttmAmericasIncome,(Pct $ttmAmericasIncome $ttmAmericasRevenue))
Write-Output ("China Mainland revenue={0}; segment income={1}; margin={2:N2}%" -f $ttmChinaRevenue,$ttmChinaIncome,(Pct $ttmChinaIncome $ttmChinaRevenue))
Write-Output ("Rest of World revenue={0}; segment income={1}; margin={2:N2}%" -f $ttmRowRevenue,$ttmRowIncome,(Pct $ttmRowIncome $ttmRowRevenue))
Write-Output ("Corporate expense={0}; consolidated operating income={1}" -f $ttmCorporateExpense,($ttmAmericasIncome+$ttmChinaIncome+$ttmRowIncome-$ttmCorporateExpense))
Write-Output '2025 channel mix'
Write-Output ("Stores: {0:N2}%; e-commerce: {1:N2}%; other: {2:N2}%" -f (Pct ([decimal]5049.744) ([decimal]11102.600)),(Pct ([decimal]4918.697) ([decimal]11102.600)),(Pct ([decimal]1134.159) ([decimal]11102.600)))

# Five-year buybacks.
$buybacks = [decimal]812.602 + [decimal]444.001 + [decimal]558.652 + [decimal]1636.879 + [decimal]1178.349
Write-Output ''
Write-Output ("FY2021-FY2025 repurchases: 812.602 + 444.001 + 558.652 + 1636.879 + 1178.349 = {0}" -f $buybacks)
