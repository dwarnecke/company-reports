$ErrorActionPreference = 'Stop'

# USD millions and CAT common shares. Filing references are in 01-research-capital.md.
$sharesSeptember = [decimal]457594174
$octoberSettlementShares = [decimal]400000
$quarterBasicAverageMillions = [decimal]459.1
$quarterDilutedAverageMillions = [decimal]460.9
$industrialOperatingIncome = @([decimal]10884, [decimal]11357, [decimal]8312)
$industrialInterest = @([decimal]516, [decimal]416, [decimal]385)
$consolidatedRevenue = [decimal]77773
$consolidatedOperatingIncome = [decimal]14254
$fy2025Restructuring = [decimal]445
$ytd2026Restructuring = [decimal]284
$ytd2025Restructuring = [decimal]125
$tariffRecovery = [decimal]520
$buybacks = @(
    @{Period = 'FY2023'; Cost = 4675; Shares = 19466020}
    @{Period = 'FY2024'; Cost = 7997; Shares = 23417282}
    @{Period = 'FY2025'; Cost = 5190; Shares = 14078415}
    @{Period = '9M2026'; Cost = 7070; Shares = 9146566}
)

function Get-Coverage([decimal]$operatingIncome, [decimal]$interest) {
    $operatingIncome / $interest
}

if ((Get-Coverage 20 4) -ne 5) { throw 'Known interest-coverage check failed.' }
Write-Output 'Known interest-coverage check passed (20 / 4 = 5).'

$adjustedShares = $sharesSeptember - $octoberSettlementShares + ($quarterDilutedAverageMillions - $quarterBasicAverageMillions) * 1000000
$ttmOperatingIncome = $industrialOperatingIncome[0] + $industrialOperatingIncome[1] - $industrialOperatingIncome[2]
$ttmIndustrialInterest = $industrialInterest[0] + $industrialInterest[1] - $industrialInterest[2]
$limitedNormalization = $consolidatedOperatingIncome - $tariffRecovery + $fy2025Restructuring + $ytd2026Restructuring - $ytd2025Restructuring

'Estimated diluted common shares: {0:N0}' -f $adjustedShares
'Industrial TTM operating profit: {0:N0}' -f $ttmOperatingIncome
'Industrial TTM interest: {0:N0}' -f $ttmIndustrialInterest
'Industrial TTM coverage: {0:N2} times' -f (Get-Coverage $ttmOperatingIncome $ttmIndustrialInterest)
'TTM operating profit / margin adjusting only identified tariff refund and restructuring: {0:N0} / {1:P2}' -f $limitedNormalization,($limitedNormalization / $consolidatedRevenue)
$buybacks | ForEach-Object {
    '{0} delivered share cost: ${1:N2}' -f $_.Period,([decimal]$_.Cost * 1000000 / $_.Shares)
}
