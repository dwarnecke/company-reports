$ErrorActionPreference = 'Stop'

# FY25 20-F and Q3 2026 earnings release. USD amounts are millions unless stated.
$fiscalRevenue = [decimal[]]@(3509, 2811, 2276)
$fiscalGmv = [decimal[]]@(127862, 105015, 92465)
$fy25AovDollars = [decimal]103
$fiscalTmd = [decimal[]]@(1238, 1217, 1085)
$nineMonthRevenue = [decimal[]]@(3063, 2427)
$nineMonthProcessing = [decimal[]]@(754, 559)
$nineMonthCreditProvision = [decimal[]]@(579, 545)
$nineMonthFunding = [decimal[]]@(524, 457)
$q3Revenue = [decimal]1009
$q3Gmv = [decimal]36053
$q3Tmd = [decimal]371
$q3Processing = [decimal]255
$q3CreditProvision = [decimal]201
$q3Funding = [decimal]182
$q3ActiveUsersMillions = [decimal]122
$q3OrdinaryVotingShares = [decimal]380350154
$q3ClassBVotingShares = [decimal]160587710
$fy25Deposits = [decimal]13003
$fy25GermanyDeposits = [decimal]10209
$fy25DepositsSourcePlatforms = [decimal]5324

for ($i = 0; $i -lt $fiscalGmv.Count; $i++) {
    "FY25/FY24/FY23 index $i | Revenue yield: $($fiscalRevenue[$i] / $fiscalGmv[$i]) | TMD yield: $($fiscalTmd[$i] / $fiscalGmv[$i])"
}
$fy25TransactionsMillions = $fiscalGmv[0] / $fy25AovDollars
"FY25 implied revenue per order: $($fiscalRevenue[0] / $fy25TransactionsMillions); contribution per order: $($fiscalTmd[0] / $fy25TransactionsMillions)"
"Q3 per 100 dollars of GMV: revenue $($q3Revenue * 100 / $q3Gmv), contribution $($q3Tmd * 100 / $q3Gmv), processing $($q3Processing * 100 / $q3Gmv), provision $($q3CreditProvision * 100 / $q3Gmv), funding $($q3Funding * 100 / $q3Gmv)"
$ytdTmd26 = $nineMonthRevenue[0] - $nineMonthProcessing[0] - $nineMonthCreditProvision[0] - $nineMonthFunding[0]
$ytdTmd25 = $nineMonthRevenue[1] - $nineMonthProcessing[1] - $nineMonthCreditProvision[1] - $nineMonthFunding[1]
$ttmRevenue = $fiscalRevenue[0] + $nineMonthRevenue[0] - $nineMonthRevenue[1]
"TTM TMD USD millions: $($fiscalTmd[0] + $ytdTmd26 - $ytdTmd25); TTM revenue per active user: $($ttmRevenue / $q3ActiveUsersMillions)"
"Germany share of FY25 deposits: $($fy25GermanyDeposits / $fy25Deposits); third-party platform share: $($fy25DepositsSourcePlatforms / $fy25Deposits)"
"Class B voting power as a class at September 30: $(($q3ClassBVotingShares * 10) / ($q3OrdinaryVotingShares + $q3ClassBVotingShares * 10))"
