$ErrorActionPreference = 'Stop'

# Outcome revenue and market inputs in USD billions.
$outcomes = @(
    @{ Id = 'A'; Probability = 0.40d; Period5 = 21d; Period10 = 36d; Market = 'Combined' }
    @{ Id = 'B'; Probability = 0.30d; Period5 = 17d; Period10 = 25d; Market = 'Combined' }
    @{ Id = 'C'; Probability = 0.20d; Period5 = 12d; Period10 = 19d; Market = 'Core' }
    @{ Id = 'D'; Probability = 0.09d; Period5 = 11.5d; Period10 = 13d; Market = 'Combined' }
    @{ Id = 'E'; Probability = 0.01d; Period5 = $null; Period10 = $null; Market = $null }
)

# Futurum Table 3, IDC SIEM Table 4, and Dell'Oro January 2026 network forecast.
$endpoint2029 = 33.647d
$siem2029 = 11.3239d
$cloudSecurity2029 = 55.791d
$identity2029 = 35.660d
$eligibleCloudFraction = 0.25d
$eligibleIdentityFraction = 0.25d
$network2030 = 41d
$marketExtensionRate = 0.07d
$marketYear = 2036

# Financial statements and stock performance tables in the respective filings.
$comparables = @(
    @{ Name = 'Palo Alto Networks FY21-FY26'; StartRevenue = 4.2561d; EndRevenue = 11.480d; StartIndex = 100d; EndIndex = 498.93d }
    @{ Name = 'Fortinet CY20-CY25'; StartRevenue = 2.5944d; EndRevenue = 6.7996d; StartIndex = 100d; EndIndex = 267d }
    @{ Name = 'FireEye CY15-CY20'; StartRevenue = 0.623d; EndRevenue = 0.9406d; StartIndex = 100d; EndIndex = 111.19d }
)

function Get-CompoundedAmount([decimal]$startingAmount, [decimal]$rate, [int]$years) {
    $amount = $startingAmount
    for ($year = 0; $year -lt $years; $year++) {
        $amount *= 1d + $rate
    }
    $amount
}

if ((Get-CompoundedAmount 100d 0.10d 2) -ne 121d) {
    throw 'Known compounding check failed.'
}

$totalProbability = 0d
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
}
if ($totalProbability -ne 1d) {
    throw "Scenario probabilities total $totalProbability."
}

$baseline = & (Join-Path $PSScriptRoot '01-research-baseline.ps1')
$target = & (Join-Path $PSScriptRoot '01-research-zscaler.ps1')
$crowdstrikeTtm = ($baseline[0..6] | ConvertFrom-Csv | Where-Object Period -eq 'TTM').Revenue
$zscalerTtm = ($target[0..4] | ConvertFrom-Csv | Where-Object Period -eq 'TTM').Revenue
$crowdstrikeRevenue = [decimal]$crowdstrikeTtm / 1000d
$combinedRevenue = $crowdstrikeRevenue + [decimal]$zscalerTtm / 1000d

$core2029 = $endpoint2029 + $siem2029 + $cloudSecurity2029 * $eligibleCloudFraction + $identity2029 * $eligibleIdentityFraction
$core2036 = Get-CompoundedAmount $core2029 $marketExtensionRate ($marketYear - 2029)
$network2036 = Get-CompoundedAmount $network2030 $marketExtensionRate ($marketYear - 2030)
$marketSize = @{ Core = $core2036; Combined = $core2036 + $network2036 }

[pscustomobject]@{
    CrowdStrikeTrailingRevenue = $crowdstrikeRevenue
    CombinedTrailingRevenue = $combinedRevenue
    CoreMarketAnchor2029 = $core2029
    CoreMarket2036 = [decimal]::Round($core2036, 2)
    NetworkMarket2036 = [decimal]::Round($network2036, 2)
    CombinedMarket2036 = [decimal]::Round($marketSize.Combined, 2)
    TotalProbability = $totalProbability
} | Format-List | Out-String

$outcomes | ForEach-Object {
    $row = $_
    $hasRevenue = $null -ne $row.Period5
    $initialRevenue = if ($row.Market -eq 'Combined') { $combinedRevenue } else { $crowdstrikeRevenue }
    [pscustomobject]@{
        Id = $row.Id
        Probability = $row.Probability
        Period5Revenue = $row.Period5
        Period10Revenue = $row.Period10
        Period5Multiple = $(if ($hasRevenue) { [decimal]::Round($row.Period5 / $initialRevenue, 2) })
        Period10Multiple = $(if ($hasRevenue) { [decimal]::Round($row.Period10 / $initialRevenue, 2) })
        Period10SharePct = $(if ($hasRevenue) { [decimal]::Round(100d * $row.Period10 / $marketSize[$row.Market], 2) })
    }
} | Format-Table -AutoSize | Out-String -Width 150

$comparables | ForEach-Object {
    [pscustomobject]@{
        Name = $_.Name
        RevenueMultiple = [decimal]::Round($_.EndRevenue / $_.StartRevenue, 2)
        ShareholderReturnPct = $(if ($null -ne $_.StartIndex) { 100d * ($_.EndIndex / $_.StartIndex - 1d) })
    }
} | Format-Table -AutoSize | Out-String -Width 150
