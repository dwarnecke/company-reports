$ErrorActionPreference = 'Stop'

# All filed inputs in USD thousands. Form 10-Q pp. 4, 6 and Dec 2026 S-1 pp. F-4, F-6.
$fy25 = [ordered]@{ Revenue=30931; OperatingIncome=-199295; NetIncome=-192561; DA=29775; Capex=65077; SBC=0; LicenseCash=10000; LicenseNoncash=59952; RD=165421; OCF=-160273; CostOfRevenue=4730 }
$fy24 = [ordered]@{ Revenue=22979; OperatingIncome=-152754; NetIncome=-144071; DA=32225; Capex=13982; SBC=363; LicenseCash=0; LicenseNoncash=0; RD=122242; OCF=-120910; CostOfRevenue=10807 }
$ytd26 = [ordered]@{ Revenue=22285; OperatingIncome=-764992; NetIncome=-850964; DA=27868; Capex=64705; SBC=484699; LicenseCash=0; LicenseNoncash=0; RD=519433; OCF=-229912; CostOfRevenue=14618 }
$ytd25 = [ordered]@{ Revenue=23908; OperatingIncome=-133841; NetIncome=-139442; DA=22442; Capex=61021; SBC=0; LicenseCash=0; LicenseNoncash=0; RD=117822; OCF=-96859; CostOfRevenue=3728 }

# Changes in receivables, related receivables, other current assets, payables,
# related payables, deferred revenue separately disclosed, accruals, other liabilities.
$wcCashChanges = @{
    FY25 = @( -258, -98, -6762, -5431, 1155, 0, 11746, 585 )
    FY24 = @( -3773, -469, -9306, -5140, -2, -86, 631, 0 )
    YTD26 = @( 1804, 224, -20836, 4864, -1126, 0, 12481, -253 )
    YTD25 = @( 1769, 424, -1064, 5718, 76, 0, 7052, 84 )
}
$otherOperatingChanges = @{FY25=@(5773,-1161); FY24=@(0,-399); YTD26=@(4330,-16100); YTD25=@(4330,926)}
$ipoSbcCatchup = [decimal]431700
$leaseSale = [decimal]16526
$cash = [decimal]1936114
$ytdTaxWithholding = [decimal]130780
$serviceRevenueYtd26 = [decimal]22.102
$serviceRevenueYtd25 = [decimal]7.712
$salesTypeNetInvestment = [decimal]21.6
$performanceObligation = [decimal]149.4
$recognitionFraction = [decimal]0.469
$azureMonthly = @([decimal]0.125,[decimal]0.175)

function Get-DecimalSum($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    $sum
}
if ((Get-DecimalSum @(0.10,0.20)) -ne [decimal]0.30) { throw 'Known decimal sum failed.' }

$periods = [ordered]@{ FY25=$fy25; FY24=$fy24; YTD26=$ytd26; YTD25=$ytd25 }
foreach ($period in $periods.Keys) {
    $periods[$period]['WCInvestment'] = -(Get-DecimalSum $wcCashChanges[$period])
    $periods[$period]['AllOperatingBalanceInvestment'] = $periods[$period]['WCInvestment'] - (Get-DecimalSum $otherOperatingChanges[$period])
}
$ltm = [ordered]@{}
foreach ($line in $fy25.Keys) {
    $ltm[$line] = [decimal]$fy25[$line] + [decimal]$ytd26[$line] - [decimal]$ytd25[$line]
}
$rows = foreach ($line in $ltm.Keys) {
    [pscustomobject]@{ Line=$line; LTM=$ltm[$line]; FY25=$fy25[$line]; FY24=$fy24[$line]; YTD26=$ytd26[$line]; YTD25=$ytd25[$line] }
}
$rows | Format-Table -AutoSize | Out-String -Width 140
'LTM operating income excluding only IPO SBC catchup (USD thousands): {0}' -f ($ltm.OperatingIncome + $ipoSbcCatchup)
'LTM reported revenue growth vs FY25 level: {0:P2}' -f ($ltm.Revenue / [decimal]$fy25.Revenue - 1)
'FY25 revenue growth: {0:P2}' -f ([decimal]$fy25.Revenue / $fy24.Revenue - 1)
'FY25 revenue growth excluding initial sales-type lease: {0:P2}' -f (([decimal]$fy25.Revenue - $leaseSale) / $fy24.Revenue - 1)
'FY25 direct reported spread: {0:P2}' -f (([decimal]$fy25.Revenue - $fy25.CostOfRevenue) / $fy25.Revenue)
'FY24 direct reported spread: {0:P2}' -f (([decimal]$fy24.Revenue - $fy24.CostOfRevenue) / $fy24.Revenue)
'LTM direct reported spread: {0:P2}' -f (($ltm.Revenue - $ltm.CostOfRevenue) / $ltm.Revenue)
'YTD annualized cash operating and investing burn (USD thousands): {0:N1}' -f ((-$ytd26.OCF + [decimal]$ytd26.Capex) * 12 / 9)
'Cash / YTD annualized operating and investing use (years): {0:N2}' -f ($cash / ((-$ytd26.OCF + [decimal]$ytd26.Capex) * 12 / 9))
'Cash / YTD annualized use including equity withholding (years): {0:N2}' -f ($cash / ((-$ytd26.OCF + [decimal]$ytd26.Capex + $ytdTaxWithholding) * 12 / 9))
'YTD cloud, research and support revenue growth: {0:P1}' -f ($serviceRevenueYtd26 / $serviceRevenueYtd25 - 1)
'Implied QPU carrying value on sales-type transaction (USDm): {0:N3}' -f ($salesTypeNetInvestment - $leaseSale / 1000)
'RPO expected recognized within 12 months (USDm): {0:N3}' -f ($performanceObligation * $recognitionFraction)
'Annualized Azure list rates (USDm): {0:N2} and {1:N2}' -f ($azureMonthly[0] * 12), ($azureMonthly[1] * 12)
