$YuanPerUsd = [decimal]'6.7050'
$HongKongDollarInUsd = [decimal]'0.85596' / $YuanPerUsd
$CurrentOrdinaryShares = [decimal]9090558139
$LastVerifiedSharesHeldForAwards = [decimal]84278228
$LastQuarterTreasuryStockMethodIncrement = [decimal]114000000
$OrdinarySharesPerAds = [decimal]1
$Buybacks = @(
    @{ Year = 'FY2023'; Hkd = [decimal]49400000000; Shares = [decimal]152205700 },
    @{ Year = 'FY2024'; Hkd = [decimal]112000000000; Shares = [decimal]307238500 },
    @{ Year = 'FY2025'; Hkd = [decimal]80000000000; Shares = [decimal]153415000 },
    @{ Year = '3Q2026'; Hkd = [decimal]'7032259517.04'; Shares = [decimal]15867600 }
)
$TotalEquity = @([decimal]873681, [decimal]1053896, [decimal]1241065)
$TotalNetCash = @([decimal]54740, [decimal]76798, [decimal]107145)
$OperatingProfit = @([decimal]208099, [decimal]241562)
$CommonTaxRate = [decimal]'0.20'
$DebtCashFlowByBucket = @(64840,30359,263194,112746)
$ReportedQ3CashCapex = [decimal]'65.1'
$ReportedQ4CashCapexPriorYear = [decimal]'22.4'
$ReportedH1CashCapex = [decimal]'96.3'

$DilutedAds = ($CurrentOrdinaryShares - $LastVerifiedSharesHeldForAwards + $LastQuarterTreasuryStockMethodIncrement) / $OrdinarySharesPerAds
"Estimated current diluted ADS equivalents: $('{0:N0}' -f $DilutedAds)"
foreach ($item in $Buybacks) {
    $spendUsd = $item.Hkd * $HongKongDollarInUsd
    '{0} USD bn spent {1:N2}, average USD per share {2:N2}' -f $item.Year, ($spendUsd / [decimal]1000000000), ($spendUsd / $item.Shares)
}
for ($index = 0; $index -lt $OperatingProfit.Count; $index++) {
    $openingCapital = $TotalEquity[$index] - $TotalNetCash[$index]
    $closingCapital = $TotalEquity[$index + 1] - $TotalNetCash[$index + 1]
    $return = $OperatingProfit[$index] * ([decimal]1 - $CommonTaxRate) / (($openingCapital + $closingCapital) / [decimal]2)
    'FY{0}: operating profit after a common tax rate divided by average equity less net cash {1:P1}' -f (2024 + $index), $return
}
'FY25 disclosed debt cash flows USD bn: ' + (($DebtCashFlowByBucket | ForEach-Object { '{0:N2}' -f ([decimal]$_ / $YuanPerUsd / [decimal]1000) }) -join ', ')
'TTM cash capex in USD bn: {0:N2}' -f (($ReportedQ3CashCapex + $ReportedQ4CashCapexPriorYear + $ReportedH1CashCapex) / $YuanPerUsd)
