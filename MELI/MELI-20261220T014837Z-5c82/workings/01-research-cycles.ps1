$ErrorActionPreference = 'Stop'

# USD millions. For 2016-20 use 2020 10-K Item 6. For 2021 use 2022 10-K.
# Use the 2024-25 10-K recast basis for 2022-25 and the Q3 2026 TTM bridge.
$history = @(
    [pscustomobject]@{ Period = '2016'; Revenue = 844.4; OperatingIncome = 181.1; NetIncome = 136.4 }
    [pscustomobject]@{ Period = '2017'; Revenue = 1216.5; OperatingIncome = 56.3; NetIncome = 13.8 }
    [pscustomobject]@{ Period = '2018'; Revenue = 1439.7; OperatingIncome = -69.5; NetIncome = -36.6 }
    [pscustomobject]@{ Period = '2019'; Revenue = 2296.3; OperatingIncome = -153.2; NetIncome = -172.0 }
    [pscustomobject]@{ Period = '2020'; Revenue = 3973.5; OperatingIncome = 127.7; NetIncome = -0.7 }
    [pscustomobject]@{ Period = '2021'; Revenue = 7069; OperatingIncome = 441; NetIncome = 83 }
    [pscustomobject]@{ Period = '2022'; Revenue = 10780; OperatingIncome = 1069; NetIncome = 482 }
    [pscustomobject]@{ Period = '2023'; Revenue = 15107; OperatingIncome = 2207; NetIncome = 987 }
    [pscustomobject]@{ Period = '2024'; Revenue = 20777; OperatingIncome = 2631; NetIncome = 1911 }
    [pscustomobject]@{ Period = '2025'; Revenue = 28893; OperatingIncome = 3201; NetIncome = 1997 }
    [pscustomobject]@{ Period = 'TTM Q3 2026'; Revenue = 38523; OperatingIncome = 2859; NetIncome = 1890 }
)
$brazilRetailVolume = @(-0.043, -0.062) # IBGE annual change in 2015 and 2016.
$preStressBrazilContribution = 0.200
$latestBrazilContribution = 0.080

$withMargins = foreach ($entry in $history) {
    [pscustomobject]@{
        Period = $entry.Period
        Revenue = $entry.Revenue
        OperatingIncome = $entry.OperatingIncome
        NetIncome = $entry.NetIncome
        OperatingMargin = $entry.OperatingIncome / $entry.Revenue
    }
}
$withMargins | Format-Table Period, Revenue, OperatingIncome, NetIncome,
    @{Label = 'Operating margin'; Expression = { '{0:P1}' -f $_.OperatingMargin }}
$early = $withMargins | Select-Object -First 4
$recent = $withMargins | Select-Object -Last 4
'2016-19 peak-to-trough and simple average annual margin: {0:P1} / {1:P1}; {2:P1}' -f $early[0].OperatingMargin,
    $early[-1].OperatingMargin, ($early | Measure-Object OperatingMargin -Average).Average
'2023-TTM peak-to-current and simple average of listed observations: {0:P1} / {1:P1}; {2:P1}' -f $recent[0].OperatingMargin,
    $recent[-1].OperatingMargin, ($recent | Measure-Object OperatingMargin -Average).Average
'Brazil real retail volume 2014-16: {0:P1}' -f ((1 + $brazilRetailVolume[0]) * (1 + $brazilRetailVolume[1]) - 1)
'Brazil direct contribution margin change, FY24 to Q3 2026: {0:N1} pp' -f (($latestBrazilContribution - $preStressBrazilContribution) * 100)
