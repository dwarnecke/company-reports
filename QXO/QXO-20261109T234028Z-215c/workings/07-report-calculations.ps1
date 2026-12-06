$ErrorActionPreference = 'Stop'

# Presentation calculations from the final reviewed schedules.
$probabilities = [ordered]@{
    'Capital Reset' = [decimal]0.08
    'Integration Erosion' = [decimal]0.18
    'Acquisition Expansion' = [decimal]0.24
    'Platform Breakthrough' = [decimal]0.18
    'Durable Distribution' = [decimal]0.32
}

$values = [ordered]@{
    'Capital Reset' = [decimal]0.00
    'Integration Erosion' = [decimal]0.00
    'Acquisition Expansion' = [decimal]10.69
    'Platform Breakthrough' = [decimal]15.17
    'Durable Distribution' = [decimal]9.14
}

$keyYears = [ordered]@{
    'Capital Reset' = @(
        @{ Period = 'P1'; Revenue = [decimal]18266.5; OwnerCash = [decimal]-441.7 },
        @{ Period = 'P5'; Revenue = $null; OwnerCash = $null },
        @{ Period = 'P10'; Revenue = $null; OwnerCash = $null },
        @{ Period = 'Terminal'; Revenue = $null; OwnerCash = $null }
    )
    'Integration Erosion' = @(
        @{ Period = 'P1'; Revenue = [decimal]18990.4; OwnerCash = [decimal]-152.8 },
        @{ Period = 'P5'; Revenue = [decimal]17857.9; OwnerCash = [decimal]9.4 },
        @{ Period = 'P10'; Revenue = [decimal]19780.2; OwnerCash = [decimal]97.8 },
        @{ Period = 'Terminal'; Revenue = [decimal]20076.9; OwnerCash = [decimal]-104.5 }
    )
    'Acquisition Expansion' = @(
        @{ Period = 'P1'; Revenue = [decimal]19443.9; OwnerCash = [decimal]134.2 },
        @{ Period = 'P5'; Revenue = [decimal]29216.6; OwnerCash = [decimal]440.9 },
        @{ Period = 'P10'; Revenue = [decimal]40831.1; OwnerCash = [decimal]2677.1 },
        @{ Period = 'Terminal'; Revenue = [decimal]41851.9; OwnerCash = [decimal]2123.5 }
    )
    'Platform Breakthrough' = @(
        @{ Period = 'P1'; Revenue = [decimal]20037.6; OwnerCash = [decimal]230.7 },
        @{ Period = 'P5'; Revenue = [decimal]25889.3; OwnerCash = [decimal]1904.4 },
        @{ Period = 'P10'; Revenue = [decimal]32085.8; OwnerCash = [decimal]2845.0 },
        @{ Period = 'Terminal'; Revenue = [decimal]32887.9; OwnerCash = [decimal]2365.3 }
    )
    'Durable Distribution' = @(
        @{ Period = 'P1'; Revenue = [decimal]19477.2; OwnerCash = [decimal]145.6 },
        @{ Period = 'P5'; Revenue = [decimal]23401.8; OwnerCash = [decimal]866.6 },
        @{ Period = 'P10'; Revenue = [decimal]29854.5; OwnerCash = [decimal]1779.4 },
        @{ Period = 'Terminal'; Revenue = [decimal]30451.6; OwnerCash = [decimal]1648.7 }
    )
}

$terminal = [ordered]@{
    'Integration Erosion' = @{ NetInvestment = [decimal]332.0918425089973; Nopat = [decimal]496.9030333712389 }
    'Acquisition Expansion' = @{ NetInvestment = [decimal]890.159418201344; Nopat = [decimal]3233.059006907282 }
    'Platform Breakthrough' = @{ NetInvestment = [decimal]930.405527584835; Nopat = [decimal]3379.232876188119 }
    'Durable Distribution' = @{ NetInvestment = [decimal]538.26862237929; Nopat = [decimal]2443.739545601978 }
}

# Known arithmetic check required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

$probabilityTotal = [decimal]0
$weighted = [decimal]0
foreach ($name in $probabilities.Keys) {
    $probabilityTotal += $probabilities[$name]
    $weighted += $probabilities[$name] * $values[$name]
}

Write-Output "Known decimal check: 2 + 3 = $known"
Write-Output ("Probability total: {0:N12}" -f $probabilityTotal)
Write-Output ("Weighted value from displayed final table: {0:N12}" -f $weighted)

Write-Output 'Owner-cash margins:'
foreach ($name in $keyYears.Keys) {
    foreach ($item in $keyYears[$name]) {
        if ($null -eq $item.Revenue) {
            Write-Output ("{0} | {1} | N/A" -f $name, $item.Period)
        } else {
            $margin = $item.OwnerCash / $item.Revenue
            Write-Output ("{0} | {1} | {2:P6}" -f $name, $item.Period, $margin)
        }
    }
}

Write-Output 'Terminal reinvestment rates:'
foreach ($name in $terminal.Keys) {
    $rate = $terminal[$name].NetInvestment / $terminal[$name].Nopat
    Write-Output ("{0} | {1:P8}" -f $name, $rate)
}
