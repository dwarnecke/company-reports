
$ErrorActionPreference = 'Stop'
# Inputs from Micron FY2026, FY2025, FY2023 and FY2020 10-Ks; WSTS and SIA.
$history = @(
    [pscustomobject]@{ Year=2026; Sales=133188; Ebit=99340; Net=84969; Da=9503; Capex=30712; Incentives=3316; Ar=-25206; Inv=-2017; Ap=8707; Sbc=1333; Ocf=89675 }
    [pscustomobject]@{ Year=2025; Sales=37378; Ebit=9770; Net=8539; Da=8352; Capex=15857; Incentives=2005; Ar=-1776; Inv=520; Ap=862; Sbc=972; Ocf=17525 }
    [pscustomobject]@{ Year=2024; Sales=25111; Ebit=1304; Net=778; Da=7780; Capex=8386; Incentives=315; Ar=-3581; Inv=-488; Ap=1915; Sbc=833; Ocf=8507 }
    [pscustomobject]@{ Year=2023; Sales=15540; Ebit=-5745; Net=-5833; Da=7756; Capex=7676; Incentives=710; Ar=2763; Inv=-3555; Ap=-2104; Sbc=596; Ocf=1559 }
    [pscustomobject]@{ Year=2022; Sales=30758; Ebit=9702; Net=8687; Da=7116; Capex=12067; Incentives=115; Ar=190; Inv=-2179; Ap=744; Sbc=514; Ocf=15181 }
    [pscustomobject]@{ Year=2021; Sales=27705; Ebit=6283; Net=5861; Da=6214; Capex=10030; Incentives=495; Ar=-1446; Inv=866; Ap=210; Sbc=378; Ocf=12468 }
    [pscustomobject]@{ Year=2020; Sales=21435; Ebit=3003; Net=2710; Da=5650; Capex=8223; Incentives=262; Ar=-723; Inv=-489; Ap=725; Sbc=328; Ocf=8306 }
    [pscustomobject]@{ Year=2019; Sales=23406; Ebit=7376; Net=6358; Da=5424; Capex=9780; Incentives=748; Ar=2431; Inv=-1528; Ap=-174; Sbc=243; Ocf=13189 }
    [pscustomobject]@{ Year=2018; Sales=30391; Ebit=14994; Net=14138; Da=4759; Capex=8879; Incentives=355; Ar=-1734; Inv=-472; Ap=668; Sbc=198; Ocf=17400 }
    [pscustomobject]@{ Year=2017; Sales=20322; Ebit=5868; Net=5090; Da=3861; Capex=4734; Incentives=0; Ar=-1651; Inv=50; Ap=564; Sbc=215; Ocf=8153 }
    [pscustomobject]@{ Year=2016; Sales=12399; Ebit=168; Net=-275; Da=2980; Capex=5817; Incentives=0; Ar=465; Inv=-549; Ap=272; Sbc=191; Ocf=3168 }
    [pscustomobject]@{ Year=2015; Sales=16192; Ebit=2998; Net=2899; Da=2667; Capex=4021; Incentives=0; Ar=393; Inv=116; Ap=-691; Sbc=168; Ocf=5208 }
    [pscustomobject]@{ Year=2014; Sales=16358; Ebit=3087; Net=3079; Da=2103; Capex=3107; Incentives=0; Ar=-518; Inv=194; Ap=671; Sbc=115; Ocf=5699 }
)
[decimal]$tax = 0.15
[decimal]$hurdle = 0.10
[decimal]$invested2024 = 45131 + 431 + 12966 - 7041 - 1065 - 1046
[decimal]$tradeWorkingCapital2026 = 31793 + 10372 - 3518
[decimal]$tradeWorkingCapital2025 = 7163 + 8355 - 1932
[decimal]$invested2025 = 54165 + 14577 - 9642 - 665 - 1629
[decimal]$invested2026 = 138378 + 5179 + 12747 - 38364 - 5070 - 30019
[decimal]$sharesBasicMillions = 1132.748958
[decimal]$quarterlyIncrementMillions = 17
[decimal]$memory2019 = 106.4
[decimal]$memory2026 = 1023.261
[decimal]$hdd2026 = 30
[decimal]$grossInterest2026 = 106 + 383
[decimal]$cogs2025 = 22505
[decimal]$peakDecline2019 = 0.326
[decimal]$memory2021 = 153.8
[decimal]$memory2022 = 129.8
[decimal]$memory2023 = 92.3
[decimal]$taiwanAssets = 27613
[decimal]$allLongLivedAssets = 64031
$scenarios = @(
    [pscustomobject]@{ Id='A'; P=0.45D; R5=120D; R10=200D; M5=750D; M10=1250D }
    [pscustomobject]@{ Id='B'; P=0.20D; R5=185D; R10=305D; M5=1100D; M10=1800D }
    [pscustomobject]@{ Id='C'; P=0.15D; R5=70D; R10=120D; M5=545D; M10=925D }
    [pscustomobject]@{ Id='D'; P=0.10D; R5=95D; R10=145D; M5=750D; M10=1250D }
    [pscustomobject]@{ Id='E'; P=0.05D; R5=80D; R10=130D; M5=570D; M10=950D }
    [pscustomobject]@{ Id='F'; P=0.04D; R5=70D; R10=170D; M5=750D; M10=1250D }
    [pscustomobject]@{ Id='G'; P=0.01D; R5=$null; R10=$null; M5=$null; M10=$null }
)

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    [decimal]$low = 0
    [decimal]$high = [decimal]2 + $End / $Start
    for ($iteration = 0; $iteration -lt 65; $iteration++) {
        [decimal]$factor = ($low + $high) / 2
        [decimal]$endValue = $Start
        for ($period = 0; $period -lt $Years; $period++) {
            $endValue *= $factor
        }
        if ($endValue -lt $End) { $low = $factor } else { $high = $factor }
    }
    return ($low + $high) / 2 - 1
}
if ([decimal]1.1 * [decimal]1.1 -ne [decimal]1.21 -or
    [math]::Round((Get-AnnualGrowth 100 121 2), 8) -ne [decimal]0.10) {
    throw 'Decimal multiplication and growth checks failed.'
}
'Check: 100 compounded twice at 10% = 121'
$history | ForEach-Object {
    [pscustomobject]@{
        FY = $_.Year
        WcCashUse = -([decimal]$_.Ar + $_.Inv + $_.Ap)
        EbitMarginPct = [math]::Round(([decimal]$_.Ebit / $_.Sales * 100), 2)
        CashFlowAfterGrossCapex = [decimal]$_.Ocf - $_.Capex
        GrossCapexLessGrantCash = [decimal]$_.Capex - $_.Incentives
    }
} | Format-Table -AutoSize

foreach ($cycle in @(@{First=2014; Trough=2016; End=2017}, @{First=2018; Trough=2020; End=2022}, @{First=2022; Trough=2023; End=2025})) {
    $periods = @($history | Where-Object { $_.Year -ge $cycle.First -and $_.Year -le $cycle.End })
    [decimal]$sales = 0
    [decimal]$ebit = 0
    foreach ($row in $periods) { $sales += $row.Sales; $ebit += $row.Ebit }
    "FY$($cycle.First)-FY$($cycle.End) weighted margin = $($ebit / $sales); inputs $ebit / $sales"
}
"2018 memory implied = $($memory2019 / (1 - $peakDecline2019)) billion"
"2021-23 memory change = $($memory2023 / $memory2021 - 1)"
"2022-23 memory change = $($memory2023 / $memory2022 - 1)"
"Latest diluted proxy = $($sharesBasicMillions + $quarterlyIncrementMillions) million"
"Report-based FY26 interest coverage = $([decimal]99340 / 106); gross-interest coverage = $([decimal]99340 / $grossInterest2026)"
"FY26 trade working-capital change = $($tradeWorkingCapital2026 - $tradeWorkingCapital2025)"
"FY25 return on average operating capital proxy = $([decimal]9770 * (1 - $tax) / (($invested2024 + $invested2025) / 2))"
"FY2024/FY2025/FY2026 operating capital = $invested2024 / $invested2025 / $invested2026"
"FY26 return on average operating capital proxy = $([decimal]99340 * (1 - $tax) / (($invested2025 + $invested2026) / 2))"
"FY25 cash factory cost lower proxy = $(([decimal]$cogs2025 - 8352) / 37378)"
"FY25 illustrative full incentive revenue / sold basket = $(([decimal]37378 - 9770 + $hurdle * $invested2025 / (1 - $tax)) / 37378)"
"FY26 Taiwan share of long-lived assets = $($taiwanAssets / $allLongLivedAssets)"
"Share proxy with HDD = $([decimal]133.188 / ($memory2026 + $hdd2026))"
"FY18-FY25 growth = $(Get-AnnualGrowth 30391 37378 7); FY18-FY26 growth = $(Get-AnnualGrowth 30391 133188 8)"
"FY21-FY26 growth = $(Get-AnnualGrowth 27705 133188 5); FY22-FY25 growth = $(Get-AnnualGrowth 30758 37378 3)"
"Repurchase prices FY26 = $([decimal]650 / [decimal]2.5); FY24 = $([decimal]300 / [decimal]3.2)"
[decimal]$probabilityTotal = 0
foreach ($case in $scenarios) {
    $probabilityTotal += $case.P
    if ($null -eq $case.R5) { continue }
    [pscustomobject]@{
        Id = $case.Id
        Period5Share = [math]::Round($case.R5 / $case.M5 * 100, 2)
        Period10Share = [math]::Round($case.R10 / $case.M10 * 100, 2)
        CAGR0to5 = [math]::Round((Get-AnnualGrowth 133.188D $case.R5 5) * 100, 2)
        CAGR0to10 = [math]::Round((Get-AnnualGrowth 133.188D $case.R10 10) * 100, 2)
        CAGR5to10 = [math]::Round((Get-AnnualGrowth $case.R5 $case.R10 5) * 100, 2)
    }
}
if ($probabilityTotal -ne 1) { throw "Probabilities add to $probabilityTotal" }
"Probability sum = $probabilityTotal"

