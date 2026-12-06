# CoreWeave research-stage baseline calculations
# All monetary inputs are USD millions unless stated otherwise.

# Test decimal arithmetic first, per analytical policy.
[decimal]$test = [decimal]1 + [decimal]2
if ($test -ne [decimal]3) { throw "Decimal arithmetic test failed" }

function Ratio([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return [math]::Round(($Numerator / $Denominator) * 100, 1)
}

# TTM bridge: FY 2025 + 9M 2026 - 9M 2025.
$ttm = [ordered]@{
    Revenue = @{ FY2025 = [decimal]5131; YTD2026 = [decimal]8314; YTD2025 = [decimal]3559 }
    NetLoss = @{ FY2025 = [decimal]-1167; YTD2026 = [decimal]-2075; YTD2025 = [decimal]-715 }
    # Basic numerator after preferred-stock dividends/accretion. The TTM result
    # happens to equal consolidated net loss because the $29m 2025 accretion is
    # wholly within the comparative nine-month period and therefore cancels.
    NetLossCommonBasic = @{ FY2025 = [decimal]-1196; YTD2026 = [decimal]-2075; YTD2025 = [decimal]-744 }
    DandA = @{ FY2025 = [decimal]2454; YTD2026 = [decimal]4429; YTD2025 = [decimal]1633 }
    Capex = @{ FY2025 = [decimal]10309; YTD2026 = [decimal]23558; YTD2025 = [decimal]6249 }
    SBC = @{ FY2025 = [decimal]630; YTD2026 = [decimal]478; YTD2025 = [decimal]473 }
}

# Working-capital cash effects from the cash-flow statements. Positive is a cash
# source; owner-cash-flow "investment" is the negative of the cash effect.
$wc = [ordered]@{
    FY2025 = [ordered]@{ AR = [decimal]-2749; PrepaidsOtherAssets = [decimal]-784; APAccrued = [decimal]253; DeferredRevenue = [decimal]4174; LeaseLiabilities = [decimal]-262; OtherLiabilities = [decimal]0 }
    YTD2026 = [ordered]@{ AR = [decimal]-1134; PrepaidsOtherAssets = [decimal]-1053; APAccrued = [decimal]613; DeferredRevenue = [decimal]3492; LeaseLiabilities = [decimal]-295; OtherLiabilities = [decimal]0 }
    YTD2025 = [ordered]@{ AR = [decimal]-1253; PrepaidsOtherAssets = [decimal]-516; APAccrued = [decimal]333; DeferredRevenue = [decimal]1402; LeaseLiabilities = [decimal]-181; OtherLiabilities = [decimal]0 }
}

$wcCash = @{}
foreach ($period in $wc.Keys) {
    [decimal]$sum = 0
    foreach ($value in $wc[$period].Values) { $sum += $value }
    $wcCash[$period] = $sum
}
$ttmWcCashSource = $wcCash.FY2025 + $wcCash.YTD2026 - $wcCash.YTD2025
$ttmWcInvestment = -$ttmWcCashSource

# Net borrowing is cash proceeds from new debt less repayments.
$netBorrow = [ordered]@{
    FY2025 = @{ Issuance = [decimal]11829; Repayments = [decimal]3399 }
    YTD2026 = @{ Issuance = [decimal]27048; Repayments = [decimal]7563 }
    YTD2025 = @{ Issuance = [decimal]7517; Repayments = [decimal]2979 }
}

Write-Output "DECIMAL TEST: 1 + 2 = $test"
Write-Output "TTM BRIDGE (USD millions)"
foreach ($line in $ttm.Keys) {
    $x = $ttm[$line]
    $result = $x.FY2025 + $x.YTD2026 - $x.YTD2025
    Write-Output ("{0}: {1} + {2} - ({3}) = {4}" -f $line,$x.FY2025,$x.YTD2026,$x.YTD2025,$result)
}
Write-Output "WORKING CAPITAL CASH EFFECT (USD millions; positive = source)"
Write-Output ("FY2025={0}; 9M2026={1}; 9M2025={2}" -f $wcCash.FY2025,$wcCash.YTD2026,$wcCash.YTD2025)
Write-Output ("TTM cash source={0}; TTM owner-cash-flow investment={1}" -f $ttmWcCashSource,$ttmWcInvestment)
foreach ($component in $wc.FY2025.Keys) {
    [decimal]$componentTtm = $wc.FY2025[$component] + $wc.YTD2026[$component] - $wc.YTD2025[$component]
    Write-Output ("TTM WC component {0}: cash effect={1}" -f $component,$componentTtm)
}

[decimal]$ttmNetBorrow = 0
foreach ($period in $netBorrow.Keys) {
    $n = $netBorrow[$period]
    $periodNet = $n.Issuance - $n.Repayments
    if ($period -eq 'YTD2025') { $ttmNetBorrow -= $periodNet } else { $ttmNetBorrow += $periodNet }
    Write-Output ("Net borrowing {0}: {1} - {2} = {3}" -f $period,$n.Issuance,$n.Repayments,$periodNet)
}
Write-Output "TTM net borrowing: $ttmNetBorrow"

[decimal]$ttmNetIncome = $ttm.NetLossCommonBasic.FY2025 + $ttm.NetLossCommonBasic.YTD2026 - $ttm.NetLossCommonBasic.YTD2025
[decimal]$ttmDA = $ttm.DandA.FY2025 + $ttm.DandA.YTD2026 - $ttm.DandA.YTD2025
[decimal]$ttmCapex = $ttm.Capex.FY2025 + $ttm.Capex.YTD2026 - $ttm.Capex.YTD2025
[decimal]$ownerCashBeforeBorrow = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWcInvestment

# Other identified operating reinvestment excludes marketable-security trades.
# FY2025 is the sum of business combinations, notes receivable, and other
# investing activities. The latest 10-Q disaggregates the comparative nine
# months into JV/VIE, strategic, notes receivable, business-combination, and
# other investing lines.
$otherReinvestment = [ordered]@{
    FY2025 = [decimal](108 + 90 + 14)
    YTD2026 = [decimal](960 + 173 + 0 + 0 + 44)
    YTD2025 = [decimal](33 + 2 + 73 + 56 + 15)
}
[decimal]$ttmOtherReinvestment = $otherReinvestment.FY2025 + $otherReinvestment.YTD2026 - $otherReinvestment.YTD2025
[decimal]$ownerCashBeforeBorrowAndOther = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWcInvestment
[decimal]$ownerCashBeforeBorrow = $ownerCashBeforeBorrowAndOther - $ttmOtherReinvestment
[decimal]$ownerCashAfterBorrow = $ownerCashBeforeBorrow + $ttmNetBorrow
Write-Output ("TTM other identified reinvestment: {0} + {1} - {2} = {3}" -f $otherReinvestment.FY2025,$otherReinvestment.YTD2026,$otherReinvestment.YTD2025,$ttmOtherReinvestment)
Write-Output ("Owner cash before net borrowing: {0} + {1} - {2} - ({3}) - {4} = {5}" -f $ttmNetIncome,$ttmDA,$ttmCapex,$ttmWcInvestment,$ttmOtherReinvestment,$ownerCashBeforeBorrow)
Write-Output ("Owner cash after net borrowing: {0} + {1} = {2}" -f $ownerCashBeforeBorrow,$ttmNetBorrow,$ownerCashAfterBorrow)

# Filed annual history. WC investment is negative of the summed cash-flow effects.
$history = @(
    [pscustomobject]@{ Year=2022; Revenue=[decimal]15.830; OperatingIncome=[decimal]-22.880; NetIncome=[decimal]-31.055; DandA=[decimal]11.695; Capex=[decimal]72.404; WcCash=[decimal]7.905; SBC=[decimal]1.490 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]228.943; OperatingIncome=[decimal]-14.451; NetIncome=[decimal]-593.748; DandA=[decimal]103.210; Capex=[decimal]2943.130; WcCash=[decimal]1700.697; SBC=[decimal]15.154 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]1915.426; OperatingIncome=[decimal]324.358; NetIncome=[decimal]-863.448; DandA=[decimal]863.413; Capex=[decimal]8702.078; WcCash=[decimal]1677.884; SBC=[decimal]31.487 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]5131; OperatingIncome=[decimal]-46; NetIncome=[decimal]-1167; DandA=[decimal]2454; Capex=[decimal]10309; WcCash=[decimal]632; SBC=[decimal]630 }
)

Write-Output "ANNUAL HISTORY AND RATIOS"
foreach ($h in $history) {
    $wcInvestment = -$h.WcCash
    Write-Output ("{0}: Revenue={1}; OpMargin={2}%; NetMargin={3}%; D&A/Rev={4}%; Capex/Rev={5}%; WCInvestment/Rev={6}%; SBC/Rev={7}%" -f `
        $h.Year,$h.Revenue,(Ratio $h.OperatingIncome $h.Revenue),(Ratio $h.NetIncome $h.Revenue),(Ratio $h.DandA $h.Revenue),(Ratio $h.Capex $h.Revenue),(Ratio $wcInvestment $h.Revenue),(Ratio $h.SBC $h.Revenue))
}

# Shares: October 30, 2026 cover-page count plus gross anti-dilutive awards at
# September 30. Convertibles excluded because the debt remains in net debt.
[decimal]$classA = 465.847732
[decimal]$classB = 90.277992
[decimal]$options = 23
[decimal]$rsuRsa = 31
[decimal]$warrants = 4
[decimal]$basicOutstanding = $classA + $classB
[decimal]$grossDilutedExConverts = $basicOutstanding + $options + $rsuRsa + $warrants
Write-Output ("Shares (millions): basic={0}; gross diluted ex-convertibles={1}" -f $basicOutstanding,$grossDilutedExConverts)

# Excess asset judgment. Restricted cash and operating VIE/JV investments are excluded.
[decimal]$cash = 4122
[decimal]$marketable = 62
[decimal]$minimumOperatingCash = 2000
[decimal]$strategicInvestments = 356
[decimal]$cashAndMarketableExcess = $cash + $marketable - $minimumOperatingCash
[decimal]$totalPotentialExcess = $cashAndMarketableExcess + $strategicInvestments
Write-Output ("Excess cash+marketable securities: {0}+{1}-{2}={3}" -f $cash,$marketable,$minimumOperatingCash,$cashAndMarketableExcess)
Write-Output ("Potential excess assets incl. Level 3 strategic investments at carrying value: {0}+{1}={2}" -f $cashAndMarketableExcess,$strategicInvestments,$totalPotentialExcess)

# Selected Q3 unit-economics indicators.
[decimal]$q3Revenue = 3661
[decimal]$q3OperatingIncome = 207
[decimal]$q3DA = 1900
[decimal]$q3ActiveMW = 1700
[decimal]$grossPPE = 64554
[decimal]$ytdCapex = 23558
[decimal]$activeMwIncrease = 850
Write-Output "UNIT ECONOMICS (derived, approximate)"
Write-Output ("Q3 GAAP operating margin={0}%" -f (Ratio $q3OperatingIncome $q3Revenue))
Write-Output ("Q3 annualized revenue/end-Q3 active MW=USD {0}m" -f ([math]::Round((($q3Revenue * 4) / $q3ActiveMW),2)))
Write-Output ("Gross PPE/end-Q3 active MW=USD {0}m" -f ([math]::Round(($grossPPE / $q3ActiveMW),2)))
Write-Output ("9M cash capex/increase in active MW=USD {0}m (distorted by construction in progress)" -f ([math]::Round(($ytdCapex / $activeMwIncrease),2)))

[decimal]$ttmRevenue = $ttm.Revenue.FY2025 + $ttm.Revenue.YTD2026 - $ttm.Revenue.YTD2025
[decimal]$ttmSBC = $ttm.SBC.FY2025 + $ttm.SBC.YTD2026 - $ttm.SBC.YTD2025
Write-Output ("TTM ratios: net margin={0}%; D&A/revenue={1}%; capex/revenue={2}%; WC investment/revenue={3}%; SBC/revenue={4}%" -f `
    (Ratio $ttmNetIncome $ttmRevenue),(Ratio $ttmDA $ttmRevenue),(Ratio $ttmCapex $ttmRevenue),(Ratio $ttmWcInvestment $ttmRevenue),(Ratio $ttmSBC $ttmRevenue))

# Contractual debt principal maturities at September 30, 2026.
$maturities = [ordered]@{
    Remainder2026 = [decimal]2433
    Year2027 = [decimal]10974
    Year2028 = [decimal]5479
    Year2029 = [decimal]4727
    Year2030 = [decimal]4247
    Thereafter = [decimal]19645
}
[decimal]$maturityTotal = 0
foreach ($amount in $maturities.Values) { $maturityTotal += $amount }
Write-Output ("Debt principal maturities total: {0}; disclosed principal balance: 47505; check difference={1}" -f $maturityTotal,($maturityTotal - [decimal]47505))
