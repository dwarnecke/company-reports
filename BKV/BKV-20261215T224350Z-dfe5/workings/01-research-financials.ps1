$filingInputs = [ordered]@{
    ReportedRevenue = @(1530.589d, 1037.781d, 1303.241d, 1376.752d, 1090.701d)
    CommoditySales = @(857.597d, 557.570d, 706.151d, 747.325d, 608.290d)
    PowerSales = @(248.752d, 218.268d, 274.623d, 230.797d, 190.806d)
    OperatingIncome = @(303.710d, -64.238d, 241.148d, 274.919d, 200.395d)
    NetIncome = @(188.316d, -133.380d, 132.023d, 167.560d, 120.595d)
    ParentNetIncome = @(179.156d, -138.651d, 123.556d, 149.311d, 109.292d)
    OperatingDDA = @(195.737d, 255.500d, 255.122d, 160.559d, 144.605d)
    SBC = @(12.845d, 16.316d, 25.756d, 15.124d, 9.080d)
    OperatingCash = @(280.374d, 115.410d, 260.268d, 346.211d, 214.803d)
    CashCapexAndDeposits = @(305.119d, 105.361d, 201.513d, (274.855d + 243.345d), (209.599d + 15.000d))
    CashAcquisitions = @(272.096d, 0d, 480.261d, (200.430d + 140.909d), 220.283d)
    AccruedInterest = @((72.316d + 19.669d), (96.221d + 27.496d), (95.472d + 32.072d), (73.364d + 12.255d), (49.943d + 15.123d))
    DerivativeGains = @(379.869d, 207.460d, 290.724d, 281.232d, 257.378d)
    UnrealizedGain = @(117.974d, -82.617d, 74.947d, 47.633d, 46.067d)
}
$workingCapitalCashChanges = @(
    @(-46.829d, 3.812d, 28.256d, -2.632d),
    @(-12.956d, -14.812d, -27.883d, 0.438d),
    @(86.120d, -0.143d, -90.902d, -6.729d),
    @(-22.394d, 0.141d, 27.502d, 1.412d),
    @(-40.721d, 3.874d, 17.572d, 5.585d)
)
$openingShares = 107.991704d
$quarterDilution = 109.382d - 109.108d
$buybackCash = 35.000d
$buybackShares = 1.452282d
$dec2024Shares = 84.600301d
$dec2025Shares = 96.871868d
$unrestrictedCash = 619.6d
$principalDebt = 2037.751d
$septemberRblAvailability = 800d - 240d - 15.5d
$novemberRblAvailability = 800d - 280d - 15.5d
$legacyBarnettDealCash = 200.430d
$legacyBarnettDealPdp = 350d
$newBarnettNetRate = 65d
$repoAndAwardShares = $openingShares + 0.850d + 1.782d

function Get-TrailingTwelveMonths([decimal[]] $Values) {
    return $Values[0] + $Values[3] - $Values[4]
}

if ((Get-TrailingTwelveMonths @(100d, 0d, 0d, 80d, 75d)) -ne 105d) {
    throw 'The trailing period arithmetic failed its known-input check.'
}

$filingInputs['WorkingCapitalInvestment'] = @(foreach ($period in $workingCapitalCashChanges) {
    $investment = 0d
    foreach ($cashChange in $period) { $investment -= $cashChange }
    $investment
})

$filingInputs['CommodityPlusPowerSales'] = @(for ($i = 0; $i -lt 5; $i++) {
    $filingInputs.CommoditySales[$i] + $filingInputs.PowerSales[$i]
})

$result = foreach ($line in $filingInputs.GetEnumerator()) {
    [pscustomobject]@{
        Line = $line.Key
        TTM = Get-TrailingTwelveMonths $line.Value
        FY2025 = $line.Value[0]
        FY2024 = $line.Value[1]
        FY2023 = $line.Value[2]
    }
}
$result | Format-Table -AutoSize
$interest = Get-TrailingTwelveMonths $filingInputs.AccruedInterest
$ebit = Get-TrailingTwelveMonths $filingInputs.OperatingIncome
$unrealized = Get-TrailingTwelveMonths $filingInputs.UnrealizedGain
'Interest coverage: {0:F2}x GAAP EBIT, {1:F2}x excluding unrealized derivative gains' -f ($ebit / $interest), (($ebit - $unrealized) / $interest)
'Cash capex and deposit coverage: {0:F2}x CFO' -f ((Get-TrailingTwelveMonths $filingInputs.OperatingCash) / (Get-TrailingTwelveMonths $filingInputs.CashCapexAndDeposits))
'Treasury-method dilution proxy: {0:F6} million shares' -f ($openingShares + $quarterDilution)
'Buyback average: ${0:F2}' -f ($buybackCash / $buybackShares)
'Share-count growth versus 2024/2025: {0:F1}% / {1:F1}%; gross award sensitivity {2:F3}m' -f (($openingShares / $dec2024Shares - 1d) * 100d), (($openingShares / $dec2025Shares - 1d) * 100d), $repoAndAwardShares
'Net face debt ${0:F1}m; September liquidity ${1:F1}m; November RBL availability ${2:F1}m' -f ($principalDebt - $unrestrictedCash), ($unrestrictedCash + $septemberRblAvailability), $novemberRblAvailability
'Barnett September 2026 purchase benchmarks: ${0:F2}/Mcfe PDP, ${1:F2}m per MMcfe/d' -f ($legacyBarnettDealCash / $legacyBarnettDealPdp), ($legacyBarnettDealCash / $newBarnettNetRate)
