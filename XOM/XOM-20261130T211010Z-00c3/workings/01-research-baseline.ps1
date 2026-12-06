$ErrorActionPreference = 'Stop'

# All financial values are in USD millions. Source inputs are transcribed from
# the 2025, 2024, 2023 and 2020 Forms 10-K, the Q3 2026 Form 10-Q,
# and the annual 2021, 2023 and 2025 and quarterly 2026 earnings releases.
$fiscal = [ordered]@{
    FY2025 = @{Sales=323905; TotalIncome=332238; Pretax=41268; Interest=603; Affiliates=5064; OtherIncome=3269; NetIncome=28844; DDA=25993; PPE=28358; WC=@(-3042,-4300,-164,-222); SBC=812; Investments=4133; Collections=3406; NCIInflows=88; OCF=51970; DivestmentProceeds=3158; RD=1228; IdentifiedItems=-1265}
    FY2024 = @{Sales=339247; TotalIncome=349585; Pretax=48873; Interest=996; Affiliates=6194; OtherIncome=4144; NetIncome=33680; DDA=23442; PPE=24306; WC=@(-6030,-1812,389,5627); SBC=735; Investments=3299; Collections=1926; NCIInflows=32; OCF=55022; DivestmentProceeds=4987; RD=987; IdentifiedItems=216}
    FY2023 = @{Sales=334697; TotalIncome=344582; Pretax=52783; Interest=849; Affiliates=6385; OtherIncome=3500; NetIncome=36010; DDA=20641; PPE=21919; WC=@(4370,-3472,-426,-4727); SBC=565; Investments=2995; Collections=1562; NCIInflows=124; OCF=55369; DivestmentProceeds=4078; RD=879; IdentifiedItems=-2562}
    FY2022 = @{Sales=398675; TotalIncome=413680; Pretax=77753; Interest=798; Affiliates=11463; OtherIncome=3542; NetIncome=55740; DDA=24040; PPE=18407; WC=@(-11019,-6947,-688,18460); SBC=481; Investments=3090; Collections=1508; NCIInflows=18; OCF=76797; DivestmentProceeds=5247; RD=824; IdentifiedItems=-3361}
    FY2021 = @{Sales=276692; TotalIncome=285640; Pretax=31234; Interest=947; Affiliates=6657; OtherIncome=2291; NetIncome=23040; DDA=20607; PPE=12076; WC=@(-12098,-489,-71,16820); SBC=534; Investments=2817; Collections=1482; OCF=48129; DivestmentProceeds=3176; RD=843; IdentifiedItems=27}
    FY2020 = @{Sales=178574; TotalIncome=181502; Pretax=-28883; Interest=1158; Affiliates=1732; OtherIncome=1196; NetIncome=-22440; DDA=46009; PPE=17282; WC=@(5384,-315,420,-7142); SBC=696; Investments=4857; Collections=2681; OCF=14668; DivestmentProceeds=999; RD=1016; IdentifiedItems=-21028}
    YTD2026 = @{Sales=308193; TotalIncome=314319; Pretax=47627; Interest=705; Affiliates=3388; OtherIncome=2738; NetIncome=34121; DDA=22263; PPE=20175; WC=@(-1641); SBC=780; Investments=1579; Collections=1431; NCIInflows=0; OCF=57910; DivestmentProceeds=1457; IdentifiedItems=-2895; TimingEffects=-3941}
    YTD2025 = @{Sales=243866; TotalIncome=249930; Pretax=33237; Interest=440; Affiliates=4098; OtherIncome=1966; NetIncome=22343; DDA=18278; PPE=20908; WC=@(-5000); SBC=601; Investments=973; Collections=949; NCIInflows=68; OCF=39291; DivestmentProceeds=2138; IdentifiedItems=-510; TimingEffects=396}
}

# FY2025 Note 3 columns are U.S., non-U.S. for each segment.
$segments = [ordered]@{
    Upstream  = @{Sales25=@(25396,13993); Sales24=@(22929,14202); PreTax=@(6167,25524); Interest=@(128,40); Affiliates=@(19,4340); OtherIncome=@(437,560); Earnings25=21354; Earnings24=25390; YTD26=20752; YTD25=17837; Units25=4.736; Units24=4.333; PerDay=$true}
    Energy    = @{Sales25=@(99073,145378); Sales24=@(101325,159531); PreTax=@(4010,5942); Interest=@(5,37); Affiliates=@(139,198); OtherIncome=@(113,849); Earnings25=7423; Earnings24=4033; YTD26=11372; YTD25=4033; Units25=5.593; Units24=5.418; PerDay=$true}
    Chemical  = @{Sales25=@(7594,14615); Sales24=@(8558,14338); PreTax=@(978,-221); Interest=@(0,-2); Affiliates=@(135,544); OtherIncome=@(3,-10); Earnings25=800; Earnings24=2577; YTD26=1976; YTD25=1081; Units25=21.303; Units24=19.392; PerDay=$false}
    Specialty = @{Sales25=@(5502,12269); Sales24=@(5790,12463); PreTax=@(1529,2040); Interest=@(0,13); Affiliates=@(7,-52); OtherIncome=@(13,89); Earnings25=2857; Earnings24=3052; YTD26=2892; YTD25=2175; Units25=7.791; Units24=7.666; PerDay=$false}
    Corporate = @{Earnings25=-3590; Earnings24=-1372; YTD26=-2871; YTD25=-2783}
}
[decimal]$cashSep2026 = 12153
[decimal]$shortDebtSep2026 = 4523
[decimal]$longDebtSep2026 = 29727
[decimal]$sharesOutstandingSep2026 = 4079.222444
[decimal]$fy25UnvestedAwards = 40.654
[decimal]$thirdQuarter2026EpsShares = 4140
[decimal]$fourthQuarter2025TimingEffects = 336
[decimal]$fy25ProvedReservesBoeMillions = 19311
[decimal]$fy25Days = 365
[decimal]$fy24Days = 366

function Sum-Decimal($Values) {
    [decimal]$sum = 0
    foreach ($value in $Values) { $sum += [decimal]$value }
    $sum
}

function Get-Metrics($Period) {
    $cashCapex = $null
    if ($null -ne $Period.NCIInflows) {
        $cashCapex = [decimal]$Period.PPE + $Period.Investments - $Period.Collections - $Period.NCIInflows
    }
    [ordered]@{
        Sales = [decimal]$Period.Sales
        TotalIncome = [decimal]$Period.TotalIncome
        Pretax = [decimal]$Period.Pretax
        Interest = [decimal]$Period.Interest
        Affiliates = [decimal]$Period.Affiliates
        OtherIncome = [decimal]$Period.OtherIncome
        OperatingIncome = [decimal]$Period.Pretax + $Period.Interest - $Period.Affiliates - $Period.OtherIncome
        NetIncome = [decimal]$Period.NetIncome
        DDA = [decimal]$Period.DDA
        PPE = [decimal]$Period.PPE
        WCInvestment = -(Sum-Decimal $Period.WC)
        SBC = [decimal]$Period.SBC
        Investments = [decimal]$Period.Investments
        Collections = [decimal]$Period.Collections
        NCIInflows = $Period.NCIInflows
        CashCapexOldBasis = $cashCapex
        OCF = [decimal]$Period.OCF
        DivestmentProceeds = [decimal]$Period.DivestmentProceeds
        RD = $Period.RD
        IdentifiedItems = $Period.IdentifiedItems
        EarningsExcludingIdentified = if ($null -ne $Period.IdentifiedItems) { [decimal]$Period.NetIncome - $Period.IdentifiedItems }
    }
}

if ((Sum-Decimal @(0.1,0.2)) -ne [decimal]0.3) { throw 'Decimal addition check failed.' }
if ((Get-Metrics @{Pretax=15; Interest=2; Affiliates=3; OtherIncome=4}).OperatingIncome -ne [decimal]10) {
    throw 'Operating income identity check failed.'
}

$metrics = @{}
foreach ($name in $fiscal.Keys) { $metrics[$name] = Get-Metrics $fiscal[$name] }
if ($metrics.FY2025.CashCapexOldBasis -ne [decimal]28997) { throw 'Cash capex reconciliation failed.' }

$ttm = [ordered]@{}
$lines = foreach ($line in $metrics.FY2025.Keys) {
    $ttm[$line] = $null
    if ($null -ne $metrics.YTD2026[$line] -and $null -ne $metrics.YTD2025[$line]) {
        $ttm[$line] = $metrics.FY2025[$line] + $metrics.YTD2026[$line] - $metrics.YTD2025[$line]
    }
    [pscustomobject]@{
        Line=$line; TTM=$ttm[$line]; FY2025=$metrics.FY2025[$line]; FY2024=$metrics.FY2024[$line]; FY2023=$metrics.FY2023[$line]
        FY2022=$metrics.FY2022[$line]; FY2021=$metrics.FY2021[$line]; FY2020=$metrics.FY2020[$line]
        YTD26=$metrics.YTD2026[$line]; YTD25=$metrics.YTD2025[$line]
    }
}
$lines | Format-Table -AutoSize

[decimal]$allocatedSales25 = 0
[decimal]$allocatedSales24 = 0
[decimal]$allocatedOperatingIncome25 = 0
$segmentLines = foreach ($name in $segments.Keys) {
    $seg = $segments[$name]
    $ttmEarnings = [decimal]$seg.Earnings25 + $seg.YTD26 - $seg.YTD25
    if ($name -eq 'Corporate') {
        [pscustomobject]@{
            Segment=$name; Sales25=$metrics.FY2025.Sales - $allocatedSales25; Sales24=$metrics.FY2024.Sales - $allocatedSales24
            Op25=$metrics.FY2025.OperatingIncome - $allocatedOperatingIncome25; Earnings25=$seg.Earnings25; Earnings24=$seg.Earnings24; TtmEarnings=$ttmEarnings
        }
        continue
    }
    $sales25 = Sum-Decimal $seg.Sales25
    $sales24 = Sum-Decimal $seg.Sales24
    $op25 = (Sum-Decimal $seg.PreTax) + (Sum-Decimal $seg.Interest) - (Sum-Decimal $seg.Affiliates) - (Sum-Decimal $seg.OtherIncome)
    $allocatedSales25 += $sales25
    $allocatedSales24 += $sales24
    $allocatedOperatingIncome25 += $op25
    [decimal]$units25 = $seg.Units25
    [decimal]$units24 = $seg.Units24
    if ($seg.PerDay) { $units25 *= $fy25Days; $units24 *= $fy24Days }
    [pscustomobject]@{
        Segment=$name; Sales25=$sales25; Sales24=$sales24; Op25=$op25; Earnings25=$seg.Earnings25; Earnings24=$seg.Earnings24; TtmEarnings=$ttmEarnings
        EarningsPerUnit25=[decimal]::Round([decimal]$seg.Earnings25 / $units25, 2)
        EarningsPerUnit24=[decimal]::Round([decimal]$seg.Earnings24 / $units24, 2)
    }
}
$segmentLines | Format-Table -AutoSize

$ttmTimingEffects = [decimal]$fiscal.YTD2026.TimingEffects + $fourthQuarter2025TimingEffects
[pscustomobject]@{
    Debt = $shortDebtSep2026 + $longDebtSep2026
    NetDebt = $shortDebtSep2026 + $longDebtSep2026 - $cashSep2026
    SharesOutstandingMillions = $sharesOutstandingSep2026
    SharesIncludingPriorYearDisclosedAwardsMillions = $sharesOutstandingSep2026 + $fy25UnvestedAwards
    LastQuarterEpsSharesMillions = $thirdQuarter2026EpsShares
    FY25StaticReserveLifeYears = [decimal]::Round($fy25ProvedReservesBoeMillions / ([decimal]$segments.Upstream.Units25 * $fy25Days), 2)
    TtmTimingEffects = $ttmTimingEffects
    TtmExcludingIdentifiedAndTiming = $ttm.EarningsExcludingIdentified - $ttmTimingEffects
} | Format-List
