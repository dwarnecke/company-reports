$ErrorActionPreference = 'Stop'

# USD millions. UnitedHealth 2022 Form 10-K, consolidated statements.
$periods = @(
    @{Year=2020; Revenue=257141; OperatingIncome=22405; NetIncome=15769; Common=15403; DA=2891; Capex=2051; SBC=679; Acquisitions=7139; Dispositions=221; WC=@(-688,-2195,152,5348,278)},
    @{Year=2021; Revenue=287597; OperatingIncome=23970; NetIncome=17732; Common=17285; DA=3103; Capex=2454; SBC=800; Acquisitions=4821; Dispositions=15; WC=@(-1000,-1031,2701,1162,-310)},
    @{Year=2022; Revenue=324162; OperatingIncome=28435; NetIncome=20639; Common=20120; DA=3400; Capex=2802; SBC=925; Acquisitions=21458; Dispositions=3414; WC=@(-2523,-1374,4053,1964,126)}
)
$cycleRecent = @(@(32358,371622), @(32287,400278), @(18964,447567))
$quarter = @{Premium=87078; Claims=76982; Domestic=19223; Commercial=29.755; MedicaidRevenue=23702; Medicaid=6.695; RxRevenue=39927; RxScripts=393}

if (([decimal]20 / [decimal]80 * 100) -ne [decimal]25) { throw 'Ratio test failed.' }
$older = foreach ($period in $periods) {
    [decimal]$workingCapitalCash = 0
    foreach ($change in $period.WC) { $workingCapitalCash += [decimal]$change }
    [pscustomobject]@{
        Year=$period.Year; Revenue=$period.Revenue; OperatingIncome=$period.OperatingIncome
        NetIncome=$period.NetIncome; Common=$period.Common; DA=$period.DA; Capex=$period.Capex
        SBC=$period.SBC; Acquisitions=$period.Acquisitions; Dispositions=$period.Dispositions
        WorkingCapitalInvestment=-$workingCapitalCash
        OperatingMargin=100*[decimal]$period.OperatingIncome/[decimal]$period.Revenue
    }
}
$older | Format-Table -AutoSize
'Average UNH operating margin, 2020-2022: {0:N2}%' -f (($older[0].OperatingMargin + $older[1].OperatingMargin + $older[2].OperatingMargin) / 3)
[decimal]$recentTotal = 0
foreach ($pair in $cycleRecent) {
    $margin = 100 * [decimal]$pair[0] / [decimal]$pair[1]
    $recentTotal += $margin
    'Recent annual operating margin: {0:N2}%' -f $margin
}
'Average UNH operating margin, 2023-2025: {0:N2}%' -f ($recentTotal / 3)
'Q3 group medical care ratio: {0:N2}%' -f (100*[decimal]$quarter.Claims/[decimal]$quarter.Premium)
'Q3 domestic commercial revenue per member-month: ${0:N0}' -f ([decimal]$quarter.Domestic/[decimal]$quarter.Commercial/3)
'Q3 Community & State revenue per Medicaid member-month: ${0:N0}' -f ([decimal]$quarter.MedicaidRevenue/[decimal]$quarter.Medicaid/3)
'Q3 Optum Rx gross revenue per adjusted script: ${0:N2}' -f ([decimal]$quarter.RxRevenue/[decimal]$quarter.RxScripts)
