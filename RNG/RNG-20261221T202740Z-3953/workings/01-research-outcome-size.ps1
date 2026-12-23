$ErrorActionPreference = 'Stop'

# USD billions. Metrigy 1H26 UCaaS and MetriCast cloud/on-premises contact center and PBX.
$startingRevenue = 2.621286
$fy23Revenue = 2.202429
$fy24Revenue = 2.400395
$fy25Revenue = 2.515142
$nineMonth25 = 1.871109
$nineMonth26 = 1.977253
$uc25 = 23.0
$uc30 = 28.0
$cx25 = 8.4
$cx30 = 13.3
$pbx25 = 1.8
$pbx30 = 1.2
$legacyCx25 = 1.7
$legacyCxChange = -0.089
# Post-2030 legacy extrapolation continues the decline. The market is at platform supplier revenue.
$legacyPbxChange = -0.074
$period5 = 5
$period10 = 10
$yearsAfter2030 = 6
# Scenario midpoints and annual market growth rates after the independent 2030 forecast (judgments).
$paths = @(
    [pscustomobject]@{ Id='C'; Name='Cloud Migration'; Probability=0.40; P5=3.40; P10=4.40; UcLater=0.030; CxLater=0.050 }
    [pscustomobject]@{ Id='A'; Name='Workflow Expansion'; Probability=0.25; P5=4.10; P10=6.00; UcLater=0.035; CxLater=0.080 }
    [pscustomobject]@{ Id='B'; Name='Suite Consolidation'; Probability=0.15; P5=2.50; P10=2.25; UcLater=0.015; CxLater=0.050 }
    [pscustomobject]@{ Id='P'; Name='Partner Displacement'; Probability=0.06; P5=2.80; P10=3.45; UcLater=0.030; CxLater=0.050 }
    [pscustomobject]@{ Id='S'; Name='Seat Substitution'; Probability=0.05; P5=3.15; P10=3.70; UcLater=0.030; CxLater=0.000 }
    [pscustomobject]@{ Id='T'; Name='Trust Impairment'; Probability=0.05; P5=2.85; P10=3.50; UcLater=0.030; CxLater=0.050 }
    [pscustomobject]@{ Id='D'; Name='Debt Restructuring'; Probability=0.04; P5=$null; P10=$null; UcLater=0.030; CxLater=0.050 }
)

function Get-Cagr([double]$Start, [double]$End, [double]$Years) { [math]::Pow($End / $Start, 1 / $Years) - 1 }

$marketToday = [math]::Pow($uc30 / $uc25, 0.2) * $uc25 + [math]::Pow($cx30 / $cx25, 0.2) * $cx25 +
    [math]::Pow($pbx30 / $pbx25, 0.2) * $pbx25 + $legacyCx25 * (1 + $legacyCxChange)
$legacyCx30 = $legacyCx25 * [math]::Pow(1 + $legacyCxChange, 5)
$legacyPbxLater = $pbx30 * [math]::Pow(1 + $legacyPbxChange, $yearsAfter2030)
$legacyCxLater = $legacyCx30 * [math]::Pow(1 + $legacyCxChange, $yearsAfter2030)
$probabilitySum = ($paths | Measure-Object Probability -Sum).Sum
if ([math]::Abs($probabilitySum - 1) -gt 0.000001) { throw 'Outcome probabilities must total 1.' }
foreach ($path in $paths) {
    $increment = if ($path.Probability -ge 0.10) { 0.05 } else { 0.01 }
    $steps = $path.Probability / $increment
    if ($path.Probability -lt 0.01 -or [math]::Abs($steps - [math]::Round($steps)) -gt 0.000001) {
        throw "Invalid probability for $($path.Id)."
    }
}

'Forecast start revenue {0:N3}B; 2026 market {1:N2}B; current broad revenue share {2:P2}' -f $startingRevenue,$marketToday,($startingRevenue/$marketToday)
'2025 tracked total {0:N2}B; 2030 tracked total {1:N2}B; 2036 legacy total {2:N2}B' -f ($uc25+$cx25+$pbx25+$legacyCx25),($uc30+$cx30+$pbx30+$legacyCx30),($legacyPbxLater+$legacyCxLater)
'Historical revenue growth FY24, FY25, and 9M26: {0:P2}, {1:P2}, {2:P2}' -f (Get-Cagr $fy23Revenue $fy24Revenue 1),(Get-Cagr $fy24Revenue $fy25Revenue 1),(Get-Cagr $nineMonth25 $nineMonth26 1)
'ID | Probability | P5 rev B | P10 rev B | P10 market B | P10 share | CAGR 0-5 | CAGR 5-10 | CAGR 0-10'
foreach ($path in $paths) {
    $marketLater = $uc30 * [math]::Pow(1 + $path.UcLater, $yearsAfter2030) +
        $cx30 * [math]::Pow(1 + $path.CxLater, $yearsAfter2030) + $legacyPbxLater + $legacyCxLater
    if ($null -eq $path.P5) {
        '{0} | {1:N2} | n/a | n/a | {2:N2} | n/a | n/a | n/a | n/a' -f $path.Id,$path.Probability,$marketLater
        continue
    }
    '{0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:P2} | {6:P2} | {7:P2} | {8:P2}' -f `
        $path.Id,$path.Probability,$path.P5,$path.P10,$marketLater,($path.P10/$marketLater), `
        (Get-Cagr $startingRevenue $path.P5 $period5),(Get-Cagr $path.P5 $path.P10 ($period10-$period5)), `
        (Get-Cagr $startingRevenue $path.P10 $period10)
}
'Probability total {0:N2}' -f $probabilitySum
