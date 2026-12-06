$ErrorActionPreference = 'Stop'

# USD millions. Gildan FY2022/2024/2025 40-F financial statements and FY2025 MD&A.
$gildan = [ordered]@{
    FY2022 = @{ Debt=930d; Equity=1882.162d; Cash=150.417d }
    FY2023 = @{ Debt=985d; Equity=1957.457d; Cash=89.642d; EBIT=643.853d; Adjusted=552.9d; EBT=564.183d; Tax=30.603d }
    FY2024 = @{ Debt=1535.870d; Equity=1456.651d; Cash=98.799d; EBIT=618.239d; Adjusted=695.6d; EBT=514.085d; Tax=113.220d }
    FY2025 = @{ Debt=4313.680d; Equity=3562.221d; Cash=284.458d; EBIT=619.938d; Adjusted=778.7d; EBT=471.192d; Tax=77.257d }
}
$normalizedTax = 0.185d

# Columbia FY2025 10-K, consolidated balance sheets and operating statement.
$columbia2024 = @{ Debt=0d; Equity=1780.039d; Cash=531.869d; Investments=283.608d }
$columbia2025 = @{ Debt=0d; Equity=1710.143d; Cash=442.028d; Investments=348.766d }
$peerEBIT = 207.039d
$peerEBT = 229.624d
$peerTax = 52.400d

function Get-InvestedCapital($row) {
    [decimal]$row.Debt + [decimal]$row.Equity - [decimal]$row.Cash - [decimal]$row.Investments
}

if ((Get-InvestedCapital @{ Debt=20d; Equity=100d; Cash=10d; Investments=5d }) -ne 105d) {
    throw 'Invested capital check failed.'
}

$priorCapital = Get-InvestedCapital $gildan.FY2022
"FY2022 opening historical capital: $priorCapital"
'Gildan period | closing capital | average capital | filed effective tax | reported ROIC | adjusted EBIT and common 18.5% tax ROIC'
foreach ($period in @('FY2023','FY2024','FY2025')) {
    $row = $gildan[$period]
    $capital = Get-InvestedCapital $row
    $average = ($priorCapital+$capital)/2d
    $effective = $row.Tax/$row.EBT
    $reported = $row.EBIT*(1d-$effective)/$average
    $normalized = $row.Adjusted*(1d-$normalizedTax)/$average
    '{0} | {1:F3} | {2:F3} | {3:P4} | {4:P4} | {5:P4}' -f $period,$capital,$average,$effective,$reported,$normalized
    $priorCapital = $capital
}
$priorPeer = Get-InvestedCapital $columbia2024
$currentPeer = Get-InvestedCapital $columbia2025
$peerAverage=($priorPeer+$currentPeer)/2d
$peerEffective=$peerTax/$peerEBT
$peerNopat=$peerEBIT*(1d-$peerEffective)
'Columbia FY2025 | opening capital {0:F3} | closing capital {1:F3} | average capital {2:F3} | tax {3:P4} | NOPAT {4:F3} | ROIC {5:P4}' -f $priorPeer,$currentPeer,$peerAverage,$peerEffective,$peerNopat,($peerNopat/$peerAverage)
