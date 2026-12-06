# Source inputs in USD millions. Annual inputs use the 2025 Form 10-K.
# Interim inputs use the September 2026 Form 10-Q with its comparative period.
$periods = [ordered]@{
    'FY2025' = @{ Revenue=28893; OperatingIncome=3201; NetIncome=1997; DA=818; CashAssetInvestment=1343; CapexExDigital=1327; EquityCreditsForAwards=1; ManagementAdjustedFCF=1481; AcquisitionPayments=0; NetLoanCashInvestment=6659; CashLTRPAccrual=303; DoubtfulAccounts=3091; CFO=12116; ReceivablesUse=1508; InventoryUse=235; OtherAssetUse=491; PayablesSource=1487; OtherLiabilitySource=145; CustomerFundsSource=5341; CardPayablesSource=1592; OperatingROUAdditions=1202; FinanceLeaseAdditions=40; BelowOperatingInterestAndOtherLosses=160 }
    'FY2024' = @{ Revenue=20777; OperatingIncome=2631; NetIncome=1911; DA=617; CashAssetInvestment=860; CapexExDigital=860; EquityCreditsForAwards=0; ManagementAdjustedFCF=1215; AcquisitionPayments=6; NetLoanCashInvestment=4688; CashLTRPAccrual=261; DoubtfulAccounts=1858; CFO=7918; ReceivablesUse=2687; InventoryUse=113; OtherAssetUse=308; PayablesSource=1595; OtherLiabilitySource=75; CustomerFundsSource=3605; CardPayablesSource=1213; OperatingROUAdditions=516; FinanceLeaseAdditions=52; BelowOperatingInterestAndOtherLosses=165 }
    'FY2023' = @{ Revenue=15107; OperatingIncome=2207; NetIncome=987; DA=524; CashAssetInvestment=509; CapexExDigital=509; EquityCreditsForAwards=1; ManagementAdjustedFCF=1439; AcquisitionPayments=0; NetLoanCashInvestment=2047; CashLTRPAccrual=167; DoubtfulAccounts=1050; CFO=5140; ReceivablesUse=1413; InventoryUse=69; OtherAssetUse=55; PayablesSource=1225; OtherLiabilitySource=80; CustomerFundsSource=1502; CardPayablesSource=693; OperatingROUAdditions=314; FinanceLeaseAdditions=99; BelowOperatingInterestAndOtherLosses=174 }
    '9M2026' = @{ Revenue=29764; OperatingIncome=1970; NetIncome=1331; DA=844; CashAssetInvestment=1215; CapexExDigital=1215; EquityCreditsForAwards=1; ManagementAdjustedFCF=443; AcquisitionPayments=0; NetLoanCashInvestment=6212; CashLTRPAccrual=235; DoubtfulAccounts=3862; CFO=8687; ReceivablesUse=2173; InventoryUse=444; OtherAssetUse=434; PayablesSource=1612; OtherLiabilitySource=-33; CustomerFundsSource=3816; CardPayablesSource=1648; OperatingROUAdditions=960; FinanceLeaseAdditions=25; BelowOperatingInterestAndOtherLosses=185 }
    '9M2025' = @{ Revenue=20134; OperatingIncome=2312; NetIncome=1438; DA=580; CashAssetInvestment=916; CapexExDigital=900; EquityCreditsForAwards=1; ManagementAdjustedFCF=718; AcquisitionPayments=0; NetLoanCashInvestment=4586; CashLTRPAccrual=252; DoubtfulAccounts=2108; CFO=6907; ReceivablesUse=1103; InventoryUse=187; OtherAssetUse=234; PayablesSource=718; OtherLiabilitySource=256; CustomerFundsSource=2607; CardPayablesSource=766; OperatingROUAdditions=974; FinanceLeaseAdditions=9; BelowOperatingInterestAndOtherLosses=110 }
}
$capital = @{ BasicCoverShares=50696802; QuarterDilutedAverage=50697106; QuarterBasicAverage=50696994; Opening2025Equity=4351; Closing2025Equity=6748; Q32025Equity=6218; Q32026Equity=8200; FY2025CashInterest=611; FY2023BuybackCash=356; FY2023BuybackFXLoss=386; FY2023ProgramShares=278917; FY2023TaxCharge=351; FY2025TaxContingencyReversal=33; CurrentDebt=6909; LongTermDebt=6281; UnrestrictedCash=4162; ShortInvestments=3213; RestrictedShortInvestments=473; BrazilFY2025Revenue=15201; MexicoFY2025Revenue=6475; ArgentinaFY2025Revenue=5962 }

$known = [decimal]1
1..2 | ForEach-Object { $known *= [decimal]'1.10' }
if ($known -ne [decimal]'1.21') { throw 'Decimal multiplication check failed' }

$ttm = @{}
foreach ($line in $periods.FY2025.Keys) {
    $ttm[$line] = [decimal]$periods.FY2025[$line] + [decimal]$periods['9M2026'][$line] - [decimal]$periods['9M2025'][$line]
}
$periods['TTM'] = $ttm
$lines = 'Revenue','OperatingIncome','NetIncome','DA','CashAssetInvestment','CapexExDigital','EquityCreditsForAwards','ManagementAdjustedFCF','AcquisitionPayments','NetLoanCashInvestment','CashLTRPAccrual','DoubtfulAccounts','CFO','CustomerFundsSource','CardPayablesSource','OperatingROUAdditions','FinanceLeaseAdditions'
foreach ($period in $periods.Keys) {
    $row = $periods[$period]
    $wc = [decimal]$row.ReceivablesUse + [decimal]$row.InventoryUse + [decimal]$row.OtherAssetUse - [decimal]$row.PayablesSource - [decimal]$row.OtherLiabilitySource
    Write-Output "$period"
    foreach ($line in $lines) { Write-Output "  $line = $($row[$line])" }
    Write-Output "  Mixed operating working-capital investment before card payable and customer funds = $wc"
    Write-Output ("  Operating margin = {0:P2}" -f ([decimal]$row.OperatingIncome / [decimal]$row.Revenue))
    Write-Output ("  Coverage of below-operating interest expense and other financial losses = {0:N2}x" -f ([decimal]$row.OperatingIncome / [decimal]$row.BelowOperatingInterestAndOtherLosses))
}
$pointDilutedShares = [decimal]$capital.BasicCoverShares + [decimal]$capital.QuarterDilutedAverage - [decimal]$capital.QuarterBasicAverage
Write-Output "Point-in-time diluted common share estimate = $pointDilutedShares"
$annualEquity = ([decimal]$capital.Opening2025Equity + [decimal]$capital.Closing2025Equity) / [decimal]2
$ttmEquity = ([decimal]$capital.Q32025Equity + [decimal]$capital.Q32026Equity) / [decimal]2
Write-Output ("2025 return on average book equity = {0:P2}" -f ([decimal]$periods.FY2025.NetIncome / $annualEquity))
Write-Output ("TTM return on average book equity = {0:P2}" -f ([decimal]$ttm.NetIncome / $ttmEquity))

Write-Output ("FY2025 operating income / total cash interest = {0:N2}x" -f ([decimal]$periods.FY2025.OperatingIncome / [decimal]$capital.FY2025CashInterest))
Write-Output ("FY2023 cash-flow buyback amount per program share (approximate) = USD {0:N0}" -f ([decimal]$capital.FY2023BuybackCash * [decimal]1000000 / [decimal]$capital.FY2023ProgramShares))
Write-Output ("FY2023 buyback amount including reported FX loss per program share (approximate) = USD {0:N0}" -f (([decimal]$capital.FY2023BuybackCash + [decimal]$capital.FY2023BuybackFXLoss) * [decimal]1000000 / [decimal]$capital.FY2023ProgramShares))
Write-Output ("FY2023 operating income before specified tax charge = {0}" -f ([decimal]$periods.FY2023.OperatingIncome + [decimal]$capital.FY2023TaxCharge))
Write-Output ("FY2025 operating income before specified tax reversal = {0}" -f ([decimal]$periods.FY2025.OperatingIncome - [decimal]$capital.FY2025TaxContingencyReversal))
Write-Output ("Reported debt and other financing liabilities = {0}" -f ([decimal]$capital.CurrentDebt + [decimal]$capital.LongTermDebt))
Write-Output ("Unrestricted liquid assets per filing definition = {0}" -f ([decimal]$capital.UnrestrictedCash + [decimal]$capital.ShortInvestments - [decimal]$capital.RestrictedShortInvestments))
Write-Output ("FY2025 revenue concentration in Brazil, Mexico and Argentina = {0:P1}" -f (([decimal]$capital.BrazilFY2025Revenue + [decimal]$capital.MexicoFY2025Revenue + [decimal]$capital.ArgentinaFY2025Revenue) / [decimal]$periods.FY2025.Revenue))

