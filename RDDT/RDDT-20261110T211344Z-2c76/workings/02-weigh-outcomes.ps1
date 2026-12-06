$ErrorActionPreference = 'Stop'

# Reddit weigh-stage calculation sheet.
# USD amounts are millions. The revenue start is TTM September 2026.

[decimal]$baselineRevenue = 3088.880
[decimal]$baselineOwnerCash = 821.724
[decimal]$baselinePretaxIncome = 1006.430
[decimal]$baselineTaxExpense = 14.734

# A range, not a forecast: shows the distortion from replacing the 1.46% TTM
# effective tax rate with 21% and 25% normalized tax rates while holding all
# other TTM owner-cash-flow bridge items constant.
[decimal]$taxLow = 0.21
[decimal]$taxHigh = 0.25

$outcomes = @(
    [pscustomobject]@{
        Id = 'O1'; Name = 'Data Tollgate'; Probability = [decimal]0.08
        Rates = @([decimal]0.28, [decimal]0.24, [decimal]0.24, [decimal]0.18, [decimal]0.18,
                  [decimal]0.10, [decimal]0.10, [decimal]0.10, [decimal]0.10, [decimal]0.10)
        Margins = @{ 1 = [decimal]0.21; 5 = [decimal]0.31; 10 = [decimal]0.34 }
    },
    [pscustomobject]@{
        Id = 'O2'; Name = 'Direct Habit'; Probability = [decimal]0.28
        Rates = @([decimal]0.25, [decimal]0.20, [decimal]0.20, [decimal]0.14, [decimal]0.14,
                  [decimal]0.08, [decimal]0.08, [decimal]0.08, [decimal]0.08, [decimal]0.08)
        Margins = @{ 1 = [decimal]0.20; 5 = [decimal]0.27; 10 = [decimal]0.30 }
    },
    [pscustomobject]@{
        Id = 'O3'; Name = 'Profitable Core'; Probability = [decimal]0.42
        Rates = @([decimal]0.18, [decimal]0.12, [decimal]0.12, [decimal]0.08, [decimal]0.08,
                  [decimal]0.04, [decimal]0.04, [decimal]0.04, [decimal]0.04, [decimal]0.04)
        Margins = @{ 1 = [decimal]0.20; 5 = [decimal]0.23; 10 = [decimal]0.24 }
    },
    [pscustomobject]@{
        Id = 'O4'; Name = 'Distribution Trap'; Probability = [decimal]0.15
        Rates = @([decimal]0.05, [decimal]0.03, [decimal]0.03, [decimal]0.02, [decimal]0.02,
                  [decimal]0.00, [decimal]0.00, [decimal]0.00, [decimal]0.00, [decimal]0.00)
        Margins = @{ 1 = [decimal]0.16; 5 = [decimal]0.15; 10 = [decimal]0.13 }
    },
    [pscustomobject]@{
        Id = 'O5'; Name = 'Community Erosion'; Probability = [decimal]0.06
        Rates = @([decimal]-0.10, [decimal]-0.08, [decimal]-0.08, [decimal]-0.05, [decimal]-0.05,
                  [decimal]-0.02, [decimal]-0.02, [decimal]-0.02, [decimal]-0.02, [decimal]-0.02)
        Margins = @{ 1 = [decimal]0.10; 5 = [decimal]-0.05; 10 = [decimal]0.03 }
    },
    [pscustomobject]@{
        Id = 'O6'; Name = 'Corporate Failure'; Probability = [decimal]0.01
        Rates = $null
        Margins = $null
    }
)

function Get-RevenuePath {
    param([decimal]$Start, [decimal[]]$Rates)
    [decimal]$revenue = $Start
    $path = @()
    for ($i = 0; $i -lt $Rates.Count; $i++) {
        $revenue = $revenue * ([decimal]1 + $Rates[$i])
        $path += $revenue
    }
    return $path
}

Write-Output ('Known decimal test: 1 + 2 = {0} ({1})' -f (([decimal]1 + [decimal]2)), $(if (([decimal]1 + [decimal]2) -eq 3) { 'PASS' } else { 'FAIL' }))
Write-Output ''
Write-Output 'Period endpoints (twelve months from 2026-11-10)'
1..10 | ForEach-Object {
    $date = (Get-Date '2026-11-10').AddYears($_).ToString('yyyy-MM-dd')
    Write-Output ('P{0}: {1}' -f $_, $date)
}

[decimal]$rawMargin = $baselineOwnerCash / $baselineRevenue
[decimal]$normalizedTaxAt21 = $baselinePretaxIncome * $taxLow
[decimal]$normalizedTaxAt25 = $baselinePretaxIncome * $taxHigh
[decimal]$normalizedOwnerCash21 = $baselineOwnerCash - ($normalizedTaxAt21 - $baselineTaxExpense)
[decimal]$normalizedOwnerCash25 = $baselineOwnerCash - ($normalizedTaxAt25 - $baselineTaxExpense)

Write-Output ''
Write-Output 'Owner-cash calibration'
Write-Output ('Raw TTM owner cash: {0:N3}; margin {1:P2}' -f $baselineOwnerCash, $rawMargin)
Write-Output ('At 21% normalized tax only: {0:N3}; margin {1:P2}' -f $normalizedOwnerCash21, ($normalizedOwnerCash21 / $baselineRevenue))
Write-Output ('At 25% normalized tax only: {0:N3}; margin {1:P2}' -f $normalizedOwnerCash25, ($normalizedOwnerCash25 / $baselineRevenue))

Write-Output ''
Write-Output 'Outcome economics (USD millions)'
Write-Output 'ID | Probability | P1 revenue | P5 revenue | P10 revenue | P1 owner cash | P5 owner cash | P10 owner cash'
foreach ($o in $outcomes) {
    if ($null -eq $o.Rates) {
        Write-Output ('{0} | {1:P2} | formal-event path; going-concern schedule not applicable' -f $o.Id, $o.Probability)
        continue
    }
    $path = Get-RevenuePath -Start $baselineRevenue -Rates $o.Rates
    [decimal]$p1Cash = $path[0] * $o.Margins[1]
    [decimal]$p5Cash = $path[4] * $o.Margins[5]
    [decimal]$p10Cash = $path[9] * $o.Margins[10]
    Write-Output ('{0} | {1:P2} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3}' -f
        $o.Id, $o.Probability, $path[0], $path[4], $path[9], $p1Cash, $p5Cash, $p10Cash)
}

[decimal]$probabilityTotal = [decimal]0
foreach ($o in $outcomes) { $probabilityTotal += $o.Probability }

Write-Output ''
Write-Output ('Probability sum: {0:F12} ({1})' -f $probabilityTotal, $(if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -le 1e-9) { 'PASS' } else { 'FAIL' }))

Write-Output ''
Write-Output 'Probability-weighted qualitative checks'
Write-Output ('Data-control mechanisms (O1): {0:P2}' -f $outcomes[0].Probability)
Write-Output ('Direct/core viable mechanisms (O2+O3): {0:P2}' -f ($outcomes[1].Probability + $outcomes[2].Probability))
Write-Output ('Distribution, erosion, or failure (O4+O5+O6): {0:P2}' -f ($outcomes[3].Probability + $outcomes[4].Probability + $outcomes[5].Probability))
