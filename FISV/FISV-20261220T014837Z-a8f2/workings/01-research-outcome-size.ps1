$ErrorActionPreference = 'Stop'

# USD billions except US payment volumes, which are USD trillions.
# Actual consolidated LTM revenue is from 01-research-baseline.ps1.
$ltmRevenue = 20.799
$market2025Pos = 9.0      # Worldpay GPR 2026, United States payment methods
$market2025Online = 2.5
$market2030Pos = 10.2
$market2030Online = 3.4
$companyAcquiredVolume2025 = 2.6  # Fiserv merchant acquiring article, citing Nilson
$marketExtensionGrowth = 0.035    # Judgment for 2030–2036 after the Worldpay forecast
$outcomes = @(
    [pscustomobject]@{ ID='A'; Probability=0.40; Revenue5=24.5; Revenue10=30.0; Share10=($companyAcquiredVolume2025/($market2025Pos+$market2025Online)) },
    [pscustomobject]@{ ID='B'; Probability=0.20; Revenue5=28.5; Revenue10=40.5; Share10=0.260 },
    [pscustomobject]@{ ID='C'; Probability=0.15; Revenue5=20.0; Revenue10=22.5; Share10=0.165 },
    [pscustomobject]@{ ID='D'; Probability=0.15; Revenue5=21.5; Revenue10=25.0; Share10=($companyAcquiredVolume2025/($market2025Pos+$market2025Online)) },
    [pscustomobject]@{ ID='E'; Probability=0.05; Revenue5=22.0; Revenue10=25.5; Share10=0.190 },
    [pscustomobject]@{ ID='F'; Probability=0.03; Revenue5=22.5; Revenue10=27.5; Share10=0.205 },
    [pscustomobject]@{ ID='X'; Probability=0.02; Revenue5=$null; Revenue10=$null; Share10=$null }
)

function Get-Cagr($startingValue, $endingValue, $years) {
    [math]::Pow($endingValue/$startingValue, 1.0/$years)-1
}

$baseMarket = $market2025Pos + $market2025Online
$forecastMarket = $market2030Pos + $market2030Online
$market2026 = $market2025Pos * [math]::Pow($market2030Pos/$market2025Pos, 0.2) +
    $market2025Online * [math]::Pow($market2030Online/$market2025Online, 0.2)
$market2036 = $forecastMarket * [math]::Pow(1 + $marketExtensionGrowth, 6)
$baseShare = $companyAcquiredVolume2025/$baseMarket
$companyAcquiredVolume2026 = $baseShare*$market2026
$probabilityTotal = 0D
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.Probability
    if ($probability -lt 0.01 -or ($probability -ge 0.10 -and ($probability % 0.05) -ne 0)) {
        throw "Invalid probability step for $($outcome.ID)."
    }
    $probabilityTotal += $probability
}
if ($probabilityTotal -ne 1D) { throw 'Outcome probabilities must add to exactly one.' }

[pscustomobject]@{
    Market2025=$baseMarket; Market2026=$market2026; Market2030=$forecastMarket; Market2036=$market2036
    Implied2026CompanyVolume=$companyAcquiredVolume2026; Share2026=$baseShare
    Market2025To2030Cagr=Get-Cagr $baseMarket $forecastMarket 5
    Market2026To2036Cagr=Get-Cagr $market2026 $market2036 10
    TotalProbability=$probabilityTotal
} | Format-List

$outcomes | Where-Object { $null -ne $_.Revenue5 } | ForEach-Object {
    $volume10 = $_.Share10 * $market2036
    [pscustomobject]@{
        ID=$_.ID; Probability=$_.Probability; Revenue5=$_.Revenue5; Revenue10=$_.Revenue10
        CagrTo5=('{0:P1}' -f (Get-Cagr $ltmRevenue $_.Revenue5 5))
        Cagr5To10=('{0:P1}' -f (Get-Cagr $_.Revenue5 $_.Revenue10 5))
        CagrTo10=('{0:P1}' -f (Get-Cagr $ltmRevenue $_.Revenue10 10))
        AcquiredShare10=('{0:P1}' -f $_.Share10); AcquiredVolume10=('{0:F2}' -f $volume10)
        AcquiredVolumeCagr=('{0:P1}' -f (Get-Cagr $companyAcquiredVolume2026 $volume10 10))
    }
} | Format-Table -AutoSize
