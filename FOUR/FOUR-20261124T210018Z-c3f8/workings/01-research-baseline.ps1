$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions unless stated otherwise.
# Audited fiscal-year inputs: Shift4 2025 Form 10-K.
# Interim inputs: Shift4 Form 10-Q for the nine months ended 2026-09-30.

[decimal]$fy2025Revenue = 4180
[decimal]$fy2024Revenue = 3331
[decimal]$fy2023Revenue = 2565
[decimal]$nineMonth2026Revenue = 3735
[decimal]$nineMonth2025Revenue = 2991

[decimal]$fy2025OperatingIncome = 351
[decimal]$fy2024OperatingIncome = 247
[decimal]$fy2023OperatingIncome = 115
[decimal]$nineMonth2026OperatingIncome = 275
[decimal]$nineMonth2025OperatingIncome = 223

[decimal]$fy2025NetIncome = 147
[decimal]$fy2024NetIncome = 295
[decimal]$fy2023NetIncome = 123
[decimal]$nineMonth2026NetIncome = 76
[decimal]$nineMonth2025NetIncome = 94
[decimal]$fy2025CFO = 634
[decimal]$fy2024CFO = 500
[decimal]$fy2023CFO = 346
[decimal]$nineMonth2026CFO = 418
[decimal]$nineMonth2025CFO = 410

[decimal]$fy2025DA = 432
[decimal]$fy2024DA = 297
[decimal]$fy2023DA = 215
[decimal]$nineMonth2026DA = 403
[decimal]$nineMonth2025DA = 298

[decimal]$fy2025LeaseEquipment = 125
[decimal]$fy2024LeaseEquipment = 101
[decimal]$fy2023LeaseEquipment = 78
[decimal]$nineMonth2026LeaseEquipment = 96
[decimal]$nineMonth2025LeaseEquipment = 89
[decimal]$fy2025PPE = 10
[decimal]$fy2024PPE = 7
[decimal]$fy2023PPE = 14
[decimal]$nineMonth2026PPE = 17
[decimal]$nineMonth2025PPE = 9

[decimal]$fy2025SBC = 82
# Note 19 reports $66m recognized in 2024; the cash-flow statement reports
# $65m. Use the specific compensation footnote and disclose the inconsistency.
[decimal]$fy2024SBC = 66
[decimal]$fy2023SBC = 57
[decimal]$nineMonth2026SBC = 66
[decimal]$nineMonth2025SBC = 57

[decimal]$fy2025CapitalizedSoftware = 99
[decimal]$fy2024CapitalizedSoftware = 65
[decimal]$fy2023CapitalizedSoftware = 44
[decimal]$nineMonth2026CapitalizedSoftware = 90
[decimal]$nineMonth2025CapitalizedSoftware = 68

[decimal]$fy2025CapitalizedCustomerAcquisition = 61
[decimal]$fy2024CapitalizedCustomerAcquisition = 39
[decimal]$fy2023CapitalizedCustomerAcquisition = 34
[decimal]$nineMonth2026CapitalizedCustomerAcquisition = 56
[decimal]$nineMonth2025CapitalizedCustomerAcquisition = 41

[decimal]$fy2025ResidualBuyouts = 27
[decimal]$fy2024ResidualBuyouts = 16
[decimal]$fy2023ResidualBuyouts = 9
[decimal]$nineMonth2026ResidualBuyouts = 4
[decimal]$nineMonth2025ResidualBuyouts = 20

[decimal]$fy2025CashAcquisitions = 2745
[decimal]$fy2024CashAcquisitions = 555
[decimal]$fy2023CashAcquisitions = 170
# The 2026 cash-flow statement reports a $42m acquisition cash inflow because
# Bambora brought $185m of settlement cash; represent that as negative outlay.
[decimal]$nineMonth2026CashAcquisitions = -42
[decimal]$nineMonth2025CashAcquisitions = 2568

# Core operating working-capital cash-flow contributions. Positive numbers are
# cash sources; investment is the negative of the aggregate contribution.
# Included: A/R, prepaid/other current assets, A/P, accrued expenses and deferred
# revenue. Merchant settlement assets/liabilities and capitalized customer
# acquisition costs are excluded; the latter is shown separately above.
[decimal]$fy2025WCContribution = 5 - 5 + 4 - 4 - 6
[decimal]$fy2024WCContribution = -75 - 2 + 25 + 42 - 15
[decimal]$fy2023WCContribution = -53 + 0 + 15 + 2 - 8
[decimal]$nineMonth2026WCContribution = -13 - 2 - 35 + 10
[decimal]$nineMonth2025WCContribution = -7 + 1 + 0 - 12

[decimal]$fy2025Volume = 209
[decimal]$fy2024Volume = 165
[decimal]$nineMonth2026Volume = 178
[decimal]$nineMonth2025Volume = 150
[decimal]$fy2025GRLNF = 1981
[decimal]$fy2024GRLNF = 1355
[decimal]$nineMonth2026GRLNF = 1821
[decimal]$nineMonth2025GRLNF = 1371
[decimal]$fy2025PaymentsRevenue = 3471
[decimal]$fy2025TFSRevenue = 255
[decimal]$fy2025SubscriptionRevenue = 454
[decimal]$nineMonth2026PaymentsRevenue = 3063
[decimal]$nineMonth2026TFSRevenue = 358
[decimal]$nineMonth2026SubscriptionRevenue = 314
[decimal]$nineMonth2025PaymentsRevenue = 2552
[decimal]$nineMonth2025TFSRevenue = 130
[decimal]$nineMonth2025SubscriptionRevenue = 309
[decimal]$fy2025GrossProfit = 1354
[decimal]$nineMonth2026GrossProfit = 1224
[decimal]$nineMonth2025GrossProfit = 925

# Issuer non-GAAP reconciliation inputs. These are included to expose, not
# endorse, management's normalization policy.
[decimal]$fy2025EBITDA = 758
[decimal]$nineMonth2026EBITDA = 682
[decimal]$nineMonth2025EBITDA = 506
[decimal]$fy2025AdjustedEBITDA = 970
[decimal]$nineMonth2026AdjustedEBITDA = 828
[decimal]$nineMonth2025AdjustedEBITDA = 666
[decimal]$fy2025AcquisitionRestructuring = 84
[decimal]$nineMonth2026AcquisitionRestructuring = 66
[decimal]$nineMonth2025AcquisitionRestructuring = 68

[decimal]$debtPrincipal = 5539
[decimal]$cash = 1242
[decimal]$settlementCash = 396

[decimal]$basicShares = 74.943944
[decimal]$unvestedAwards = 2.897424
[decimal]$preferredShares = 10.253296
[decimal]$preferredMinRate = 0.9780
[decimal]$preferredMaxRate = 1.2224
[decimal]$convertiblePrincipal = 633
[decimal]$convertibleRatePerThousand = 8.1524

# Required arithmetic sanity check using decimal multiplication.
[decimal]$check = 100
$check *= [decimal]1.10
$check *= [decimal]1.10
if ($check -ne [decimal]121) { throw "Decimal arithmetic check failed: $check" }

[decimal]$ttmRevenue = $fy2025Revenue + $nineMonth2026Revenue - $nineMonth2025Revenue
[decimal]$ttmOperatingIncome = $fy2025OperatingIncome + $nineMonth2026OperatingIncome - $nineMonth2025OperatingIncome
[decimal]$ttmNetIncome = $fy2025NetIncome + $nineMonth2026NetIncome - $nineMonth2025NetIncome
[decimal]$ttmCFO = $fy2025CFO + $nineMonth2026CFO - $nineMonth2025CFO
[decimal]$ttmDA = $fy2025DA + $nineMonth2026DA - $nineMonth2025DA
[decimal]$ttmCapex = ($fy2025LeaseEquipment + $fy2025PPE) + ($nineMonth2026LeaseEquipment + $nineMonth2026PPE) - ($nineMonth2025LeaseEquipment + $nineMonth2025PPE)
[decimal]$ttmSBC = $fy2025SBC + $nineMonth2026SBC - $nineMonth2025SBC
[decimal]$ttmSoftware = $fy2025CapitalizedSoftware + $nineMonth2026CapitalizedSoftware - $nineMonth2025CapitalizedSoftware
[decimal]$ttmCustomerAcquisition = $fy2025CapitalizedCustomerAcquisition + $nineMonth2026CapitalizedCustomerAcquisition - $nineMonth2025CapitalizedCustomerAcquisition
[decimal]$ttmResidualBuyouts = $fy2025ResidualBuyouts + $nineMonth2026ResidualBuyouts - $nineMonth2025ResidualBuyouts
[decimal]$ttmCashAcquisitions = $fy2025CashAcquisitions + $nineMonth2026CashAcquisitions - $nineMonth2025CashAcquisitions
[decimal]$ttmWCContribution = $fy2025WCContribution + $nineMonth2026WCContribution - $nineMonth2025WCContribution
[decimal]$ttmWCInvestment = -$ttmWCContribution
[decimal]$ttmVolume = $fy2025Volume + $nineMonth2026Volume - $nineMonth2025Volume
[decimal]$ttmGRLNF = $fy2025GRLNF + $nineMonth2026GRLNF - $nineMonth2025GRLNF
[decimal]$ttmPaymentsRevenue = $fy2025PaymentsRevenue + $nineMonth2026PaymentsRevenue - $nineMonth2025PaymentsRevenue
[decimal]$ttmTFSRevenue = $fy2025TFSRevenue + $nineMonth2026TFSRevenue - $nineMonth2025TFSRevenue
[decimal]$ttmSubscriptionRevenue = $fy2025SubscriptionRevenue + $nineMonth2026SubscriptionRevenue - $nineMonth2025SubscriptionRevenue
[decimal]$ttmGrossProfit = $fy2025GrossProfit + $nineMonth2026GrossProfit - $nineMonth2025GrossProfit
[decimal]$ttmEBITDA = $fy2025EBITDA + $nineMonth2026EBITDA - $nineMonth2025EBITDA
[decimal]$ttmAdjustedEBITDA = $fy2025AdjustedEBITDA + $nineMonth2026AdjustedEBITDA - $nineMonth2025AdjustedEBITDA
[decimal]$ttmAcquisitionRestructuring = $fy2025AcquisitionRestructuring + $nineMonth2026AcquisitionRestructuring - $nineMonth2025AcquisitionRestructuring
[decimal]$netDebt = $debtPrincipal - $cash
[decimal]$netDebtAfterSettlementCash = $debtPrincipal - $cash - $settlementCash
[decimal]$preferredLowShares = $preferredShares * $preferredMinRate
[decimal]$preferredHighShares = $preferredShares * $preferredMaxRate
[decimal]$knownDilutedLow = $basicShares + $unvestedAwards + $preferredLowShares
[decimal]$knownDilutedHigh = $basicShares + $unvestedAwards + $preferredHighShares
[decimal]$convertibleUnderlyingShares = $convertiblePrincipal * $convertibleRatePerThousand / 1000

Write-Output "Decimal check (100 x 1.10 x 1.10): $check"
Write-Output "TTM revenue: $ttmRevenue"
Write-Output "TTM operating income: $ttmOperatingIncome"
Write-Output "TTM operating margin: $([decimal]::Round(100 * $ttmOperatingIncome / $ttmRevenue, 2))%"
Write-Output "TTM consolidated net income: $ttmNetIncome"
Write-Output "TTM cash from operations: $ttmCFO"
Write-Output "TTM D&A: $ttmDA"
Write-Output "TTM capex (lease equipment + PP&E): $ttmCapex"
Write-Output "TTM core working-capital investment: $ttmWCInvestment"
Write-Output "TTM SBC: $ttmSBC"
Write-Output "TTM capitalized software: $ttmSoftware"
Write-Output "TTM capitalized customer acquisition costs: $ttmCustomerAcquisition"
Write-Output "TTM residual commission buyouts: $ttmResidualBuyouts"
Write-Output "TTM acquisition cash outlay, net of acquired cash: $ttmCashAcquisitions"
Write-Output "TTM volume: $ttmVolume billion"
Write-Output "TTM gross revenue less network fees: $ttmGRLNF"
Write-Output "TTM revenue streams - payments/TFS/subscription and other: $ttmPaymentsRevenue / $ttmTFSRevenue / $ttmSubscriptionRevenue"
Write-Output "TTM gross profit: $ttmGrossProfit"
Write-Output "TTM issuer-defined EBITDA / Adjusted EBITDA: $ttmEBITDA / $ttmAdjustedEBITDA"
Write-Output "TTM acquisition, restructuring and integration addback: $ttmAcquisitionRestructuring"
Write-Output "TTM gross revenue per `$100 of disclosed volume (imperfect blended ratio): $([decimal]::Round(100 * $ttmRevenue / ($ttmVolume * 1000), 3))"
Write-Output "TTM GRLNF per `$100 of disclosed volume (imperfect blended ratio): $([decimal]::Round(100 * $ttmGRLNF / ($ttmVolume * 1000), 3))"
Write-Output "TTM gross profit per `$100 of disclosed volume (imperfect blended ratio): $([decimal]::Round(100 * $ttmGrossProfit / ($ttmVolume * 1000), 3))"
Write-Output "Net debt excluding settlement cash: $netDebt"
Write-Output "Net debt including settlement cash: $netDebtAfterSettlementCash"
Write-Output "Preferred conversion shares low/high: $([decimal]::Round($preferredLowShares, 6)) / $([decimal]::Round($preferredHighShares, 6)) million"
Write-Output "Basic + gross unvested awards + preferred conversion low/high: $([decimal]::Round($knownDilutedLow, 6)) / $([decimal]::Round($knownDilutedHigh, 6)) million"
Write-Output "2027 notes' total underlying shares at initial conversion rate (incremental dilution is price-dependent): $([decimal]::Round($convertibleUnderlyingShares, 6)) million"
