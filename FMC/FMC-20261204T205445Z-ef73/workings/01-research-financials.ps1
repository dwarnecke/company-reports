$ErrorActionPreference = 'Stop'

# USD millions. Sources: FMC 2025 10-K and September 2026 10-Q, income and cash-flow statements.
$financials = @(
    @{ Line='Revenue'; FY25=3467.4d; FY24=4246.1d; FY23=4486.8d; Y26=1731.6d; Y25=2384.1d }
    @{ Line='Operating income'; FY25=-1628.3d; FY24=506.5d; FY23=555.6d; Y26=-1312.9d; Y25=-211.7d }
    @{ Line='Net income'; FY25=-2237.4d; FY24=341.6d; FY23=1321.0d; Y26=-2532.8d; Y25=-516.4d }
    @{ Line='Net income attributable to FMC'; FY25=-2238.9d; FY24=341.1d; FY23=1321.5d; Y26=-2534.8d; Y25=-518.1d }
    @{ Line='D&A'; FY25=173.6d; FY24=176.3d; FY23=184.3d; Y26=124.0d; Y25=130.5d }
    @{ Line='Capex'; FY25=96.3d; FY24=67.9d; FY23=133.9d; Y26=29.7d; Y25=70.3d }
    @{ Line='SBC'; FY25=24.0d; FY24=23.8d; FY23=25.9d; Y26=18.0d; Y25=17.9d }
    @{ Line='Net acquisitions'; FY25=2.5d; FY24=4.8d; FY23=16.5d; Y26=0.6d; Y25=2.1d }
    @{ Line='Other investing inflow'; FY25=11.2d; FY24=-3.7d; FY23=-9.8d; Y26=12.3d; Y25=-1.2d }
    @{ Line='R&D expense'; FY25=266.1d; FY24=278.0d; FY23=328.8d; Y26=183.6d; Y25=198.4d }
    @{ Line='Continuing CFO'; FY25=-6.2d; FY24=736.7d; FY23=-300.3d; Y26=-231.3d; Y25=-663.3d }
    @{ Line='Net interest expense'; FY25=239.6d; FY24=235.8d; FY23=237.2d; Y26=209.7d; Y25=175.2d }
    @{ Line='Continuing restructuring cash'; FY25=112.4d; FY24=130.0d; FY23=30.3d; Y26=115.1d; Y25=81.0d }
    @{ Line='Discontinued operating cash use'; FY25=74.0d; FY24=65.6d; FY23=86.1d; Y26=54.2d; Y25=53.7d }
)
# Cash-flow signs, in order: receivables, vendor guarantees, customer advances,
# accrued rebates, inventories, trade payables and other.
$workingCapital = [ordered]@{
    FY25 = @(228.4d,-39.8d,-1.8d,-58.9d,-156.3d,20.1d)
    FY24 = @(-348.8d,15.9d,-26.5d,30.7d,475.8d,171.7d)
    FY23 = @(192.4d,-72.4d,-199.1d,16.0d,-72.8d,-626.0d)
    Y26  = @(193.4d,5.8d,-452.6d,93.8d,-194.3d,-60.7d)
    Y25  = @(-311.6d,-42.8d,-453.8d,342.5d,-146.6d,-28.2d)
}
$2022Source = [ordered]@{
    Revenue = 5802.3d
    OperatingIncome = 1144.3d
    ConsolidatedNetIncome = 741.5d
    NetIncomeAttributable = 736.5d
    DandA = 169.4d
    Capex = 142.3d
    SBC = 24.2d
    NetAcquisitions = 198.2d
    OtherInvestingInflow = 23.6d
    ResearchAndDevelopment = 314.2d
    ContinuingCFO = 660.0d
    ContinuingRestructuring = 35.2d
    DiscontinuedCashUse = 77.6d
}
$2022WorkingCapitalMovements = @(-443.9d,-64.2d,52.1d,69.6d,-182.3d,165.3d)
$commercialRevenueReset = 639d
$commercialOperatingReset = 671.6d
$quarter4RevenueLow = 1040d
$quarter4RevenueHigh = 1140d
$2025GrossProfit = 1283.0d
$2024GrossProfit = 1648.9d
$licensingAdvance = 200d
# 2016 10-K consolidated scope, including then-owned nonagricultural operations.
$earlyFigures = @(
    @{ Year=2014; Revenue=3258.7d; EBIT=414.8d; NetIncome=322.1d; DandA=93.5d; Capex=182.2d; SBC=14.8d; NetAcquisitions=0d; RD=126.3d; OtherInvesting=-35.7d; WorkingCapital=@(-274.7d,22.3d,36.2d,-16.2d,11.3d,34.3d) }
    @{ Year=2015; Revenue=3276.5d; EBIT=-50.2d; NetIncome=498.5d; DandA=115.7d; Capex=108.5d; SBC=15.4d; NetAcquisitions=1205.1d; RD=143.7d; OtherInvesting=-40.2d; WorkingCapital=@(140.9d,11.4d,78.3d,-292.5d,60.6d,11.0d) }
    @{ Year=2016; Revenue=3282.4d; EBIT=421.5d; NetIncome=211.7d; DandA=137.1d; Capex=130.8d; SBC=20.2d; NetAcquisitions=0d; RD=141.5d; OtherInvesting=-10.0d; WorkingCapital=@(-6.1d,55.0d,72.5d,-24.1d,-10.0d,-5.3d) }
)

function Get-Trailing([decimal]$year, [decimal]$currentNine, [decimal]$priorNine) {
    return $year + $currentNine - $priorNine
}

if ((Get-Trailing 100d 42.2d 40.1d) -ne 102.1d) { throw 'TTM decimal check failed' }
$investment = @{ Line='Core working-capital investment' }
foreach ($period in $workingCapital.Keys) {
    [decimal]$cashEffect = 0
    foreach ($movement in $workingCapital[$period]) { $cashEffect += $movement }
    $investment[$period] = -$cashEffect
}
$financials += $investment

$financials | ForEach-Object {
    [pscustomobject]@{
        Line = $_.Line
        TTM = Get-Trailing $_.FY25 $_.Y26 $_.Y25
        FY25 = $_.FY25
        FY24 = $_.FY24
        FY23 = $_.FY23
        Y26 = $_.Y26
        Y25 = $_.Y25
    }
} | Format-Table -AutoSize

'2026 scale before the channel revenue charge, using the Oct. 29 Q4 range midpoint: {0:N1}m' -f (1731.6d + $commercialRevenueReset + ($quarter4RevenueLow + $quarter4RevenueHigh) / 2d)
'Continuing TTM CFO before Corteva advance: {0:N1}m' -f ((Get-Trailing (-6.2d) (-231.3d) (-663.3d)) - $licensingAdvance)
'9M 2026 adjusted EBITDA excluding the discrete operating reset: {0:N1}m' -f (-333.9d + $commercialOperatingReset)
'GAAP gross margin FY25/FY24: {0:N1}% / {1:N1}%' -f (100d * $2025GrossProfit / 3467.4d), (100d * $2024GrossProfit / 4246.1d)

[decimal]$workingCapital2022 = 0
foreach ($movement in $2022WorkingCapitalMovements) { $workingCapital2022 -= $movement }
$2022Source['CoreWorkingCapitalInvestment'] = $workingCapital2022
'FY2022 pre-destocking benchmark from the FY2022 Form 10-K'
$2022Source | Format-Table -AutoSize

'Earlier downturn, consolidated benchmarks from the FY2016 Form 10-K'
$earlyFigures | ForEach-Object {
    [decimal]$investment = 0
    foreach ($movement in $_.WorkingCapital) { $investment -= $movement }
    [pscustomobject]@{
        Year=$_.Year; Revenue=$_.Revenue; EBIT=$_.EBIT; NetIncome=$_.NetIncome
        DandA=$_.DandA; Capex=$_.Capex; SBC=$_.SBC; NetAcquisitions=$_.NetAcquisitions
        RD=$_.RD; OtherInvesting=$_.OtherInvesting; CoreWorkingCapitalInvestment=$investment
    }
} | Format-Table -AutoSize -Property Year,Revenue,EBIT,NetIncome,DandA,Capex,SBC,NetAcquisitions,RD,OtherInvesting,CoreWorkingCapitalInvestment -Wrap
