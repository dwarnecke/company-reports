# ServiceNow research-stage customer and revenue calculations.
# Source units are USD millions except customers and percentages.

# Inputs.
$revenue2025 = [decimal]13278
$revenue2024 = [decimal]10984
$revenue2023 = [decimal]8971
$subscriptionRevenue2025 = [decimal]12883
$subscriptionRevenue2024 = [decimal]10646
$subscriptionRevenue2023 = [decimal]8680
$subscriptionRevenue9m2026 = [decimal]11536
$subscriptionRevenue9m2025 = [decimal]9417
$professionalRevenue2025 = [decimal]395
$professionalRevenue9m2026 = [decimal]327
$professionalRevenue9m2025 = [decimal]293
$professionalCost2025 = [decimal]414
$professionalCost9m2026 = [decimal]416
$yearEndCustomers2025 = [decimal]8700
$yearEndCustomers2025Proxy = [decimal]8800
$largeCustomersSeptember2026 = [decimal]680
$largeCustomersSeptember2025 = [decimal]553
$rpoSeptember2026 = [decimal]29700
$currentRpoPercent = [decimal]46
$revenue9m2026 = [decimal]11863
$largestChannelRevenuePercent9m2026 = [decimal]12

function Get-GrowthPercent([decimal]$current, [decimal]$prior) {
    return [decimal]::Round((($current / $prior) - [decimal]1) * [decimal]100, 2)
}
function Get-Percent([decimal]$numerator, [decimal]$denominator) {
    return [decimal]::Round(($numerator / $denominator) * [decimal]100, 2)
}

$knownCheck = [decimal]10 / [decimal]4
if ($knownCheck -ne [decimal]2.5) { throw "Decimal arithmetic check failed." }

$ttmSubscriptionRevenue = $subscriptionRevenue2025 + $subscriptionRevenue9m2026 - $subscriptionRevenue9m2025
$ttmProfessionalRevenue = $professionalRevenue2025 + $professionalRevenue9m2026 - $professionalRevenue9m2025
$ttmRevenue = $ttmSubscriptionRevenue + $ttmProfessionalRevenue
$averageRevenuePerYearEndCustomer2025 = $revenue2025 / $yearEndCustomers2025
$averageRevenuePerYearEndCustomer2025Proxy = $revenue2025 / $yearEndCustomers2025Proxy
$currentRpo = $rpoSeptember2026 * ($currentRpoPercent / [decimal]100)
$channelRevenue9m2026 = $revenue9m2026 * ($largestChannelRevenuePercent9m2026 / [decimal]100)
$professionalGrossProfit2025 = $professionalRevenue2025 - $professionalCost2025
$professionalGrossProfit9m2026 = $professionalRevenue9m2026 - $professionalCost9m2026

Write-Output "Known decimal check: 10 / 4 = $knownCheck"
Write-Output ("FY2025 revenue growth: {0:N2}%" -f (Get-GrowthPercent $revenue2025 $revenue2024))
Write-Output ("FY2024 revenue growth: {0:N2}%" -f (Get-GrowthPercent $revenue2024 $revenue2023))
Write-Output ("FY2025 subscription-revenue growth: {0:N2}%" -f (Get-GrowthPercent $subscriptionRevenue2025 $subscriptionRevenue2024))
Write-Output ("FY2024 subscription-revenue growth: {0:N2}%" -f (Get-GrowthPercent $subscriptionRevenue2024 $subscriptionRevenue2023))
Write-Output ("TTM subscription/professional/total revenue: {0:N0} / {1:N0} / {2:N0}" -f $ttmSubscriptionRevenue, $ttmProfessionalRevenue, $ttmRevenue)
Write-Output ("TTM subscription mix: {0:N2}%" -f (Get-Percent $ttmSubscriptionRevenue $ttmRevenue))
Write-Output ('Professional-services gross profit (loss), FY2025 / 9M2026: ${0:N0}m / ${1:N0}m' -f $professionalGrossProfit2025, $professionalGrossProfit9m2026)
Write-Output ('FY2025 revenue per year-end customer (crude, not cohort economics): ${0:N3}m' -f $averageRevenuePerYearEndCustomer2025)
Write-Output ('Using proxy count of 8,800 instead of 10-K count of 8,700: ${0:N3}m' -f $averageRevenuePerYearEndCustomer2025Proxy)
Write-Output ('Customers with >$5m ACV growth, Sep-2026 versus Sep-2025: {0:N2}%' -f (Get-GrowthPercent $largeCustomersSeptember2026 $largeCustomersSeptember2025))
Write-Output ('September 2026 current RPO at disclosed 46%: ${0:N0}m' -f $currentRpo)
Write-Output ("September 2026 RPO / TTM subscription revenue: {0:N2}x" -f ($rpoSeptember2026 / $ttmSubscriptionRevenue))
Write-Output ('9M2026 revenue represented by a 12% channel concentration: ${0:N0}m' -f $channelRevenue9m2026)
