$ErrorActionPreference = 'Stop'

# USD millions. Alphabet 2020, 2022 and 2025 Forms 10-K, quarterly exhibits cited in the cycle table,
# and Google 2009 and 2010 Forms 10-K. Quarterly comparison is same-quarter year over year.
$annual = @(
    [pscustomobject]@{ Year=2008; Revenue=21796; OperatingIncome=6632; Capex=2359 },
    [pscustomobject]@{ Year=2009; Revenue=23651; OperatingIncome=8312; Capex=810 },
    [pscustomobject]@{ Year=2010; Revenue=29321; OperatingIncome=10381; Capex=4018 },
    [pscustomobject]@{ Year=2018; Revenue=136819; OperatingIncome=27524; Capex=25139 },
    [pscustomobject]@{ Year=2019; Revenue=161857; OperatingIncome=34231; Capex=23548 },
    [pscustomobject]@{ Year=2020; Revenue=182527; OperatingIncome=41224; Capex=22281 },
    [pscustomobject]@{ Year=2021; Revenue=257637; OperatingIncome=78714; Capex=24640 },
    [pscustomobject]@{ Year=2022; Revenue=282836; OperatingIncome=74842; Capex=31485 },
    [pscustomobject]@{ Year=2023; Revenue=307394; OperatingIncome=84293; Capex=32251 },
    [pscustomobject]@{ Year=2024; Revenue=350018; OperatingIncome=112390; Capex=52535 },
    [pscustomobject]@{ Year=2025; Revenue=402836; OperatingIncome=129039; Capex=91447 }
)
$quarters = @(
    [pscustomobject]@{ Period='2019 Q2'; Revenue=38944; EBIT=9179; Ads=32494 },
    [pscustomobject]@{ Period='2020 Q2'; Revenue=38297; EBIT=6383; Ads=29867 },
    [pscustomobject]@{ Period='2021 Q4'; Revenue=75325; EBIT=21885; Ads=61239 },
    [pscustomobject]@{ Period='2022 Q4'; Revenue=76048; EBIT=18160; Ads=59042 },
    [pscustomobject]@{ Period='2023 Q4'; Revenue=86310; EBIT=23697; Ads=65517 }
)
$annual | Select-Object *, @{Name='OperatingMarginPct';Expression={[math]::Round(100*$_.OperatingIncome/$_.Revenue,2)}} | Format-Table
$quarters | Select-Object *, @{Name='OperatingMarginPct';Expression={[math]::Round(100*$_.EBIT/$_.Revenue,2)}} | Format-Table

$cycleWindows = @(
    [pscustomobject]@{ Window='2008-2010'; From=2008; To=2010 },
    [pscustomobject]@{ Window='2019-2021'; From=2019; To=2021 },
    [pscustomobject]@{ Window='2021-2024'; From=2021; To=2024 }
)
$cycleWindows | ForEach-Object {
    $window = $_
    $periods = $annual | Where-Object { $_.Year -ge $window.From -and $_.Year -le $window.To }
    $mean = ($periods | ForEach-Object { 100*$_.OperatingIncome/$_.Revenue } | Measure-Object -Average).Average
    [pscustomobject]@{ Window=$window.Window; MeanAnnualOperatingMarginPct=[math]::Round($mean,2) }
} | Format-Table

$comparisons = foreach ($pair in @(@(0,1), @(2,3))) {
    $peak = $quarters[$pair[0]]
    $trough = $quarters[$pair[1]]
    [pscustomobject]@{
        Comparison="$($peak.Period) to $($trough.Period)"
        RevenueChangePct=[math]::Round(100*($trough.Revenue/$peak.Revenue-1),2)
        AdsChangePct=[math]::Round(100*($trough.Ads/$peak.Ads-1),2)
        OperatingMarginChangePP=[math]::Round(100*($trough.EBIT/$trough.Revenue-$peak.EBIT/$peak.Revenue),2)
    }
}
$comparisons | Format-Table
