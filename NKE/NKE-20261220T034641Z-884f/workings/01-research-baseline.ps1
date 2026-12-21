$ErrorActionPreference = 'Stop'

# USD millions, consolidated. FY2026 10-K income and cash flow statements.
$annual = @(
    [pscustomobject]@{ Period='FY2026'; Revenue=46398; GrossProfit=19911; SellingAdmin=16114; NetIncome=3108; DA=747; Capex=684; WorkingCash=@(-1207,-31,519,-959); SBC=715; CFO=2868; OtherInvesting=-65; InterestPaid=323; Buybacks=146; Dividends=2407; DilutedShares=1481.0 }
    [pscustomobject]@{ Period='FY2025'; Revenue=46309; GrossProfit=19790; SellingAdmin=16088; NetIncome=3219; DA=775; Capex=430; WorkingCash=@(-257,120,-224,-426); SBC=709; CFO=3698; OtherInvesting=8; InterestPaid=389; Buybacks=2985; Dividends=2300; DilutedShares=1487.6 }
    [pscustomobject]@{ Period='FY2024'; Revenue=51362; GrossProfit=22887; SellingAdmin=16576; NetIncome=5700; DA=796; Capex=812; WorkingCash=@(-329,908,-260,397); SBC=804; CFO=7429; OtherInvesting=-15; InterestPaid=381; Buybacks=4250; Dividends=2169; DilutedShares=1529.7 }
)
# FY2027 Q2 8-K, first half ended November 30.
$half = @{
    Current = @{ Revenue=22236; OperatingIncome=1708; NetIncome=1255 }
    Prior = @{ Revenue=24147; OperatingIncome=1933; NetIncome=1519 }
}
# FY2027 Q1 10-Q, first quarter ended August 31.
$quarter = @{
    Current = @{ DA=193; Capex=199; WorkingCash=@(695,-312,-10,-1219); SBC=158; CFO=135; OtherInvesting=0 }
    Prior = @{ DA=190; Capex=207; WorkingCash=@(-215,-610,-165,93); SBC=185; CFO=222; OtherInvesting=0 }
}
# FY2026 10-K, Note 15. Revenue 2026/25, FY2026 gross profit and SG&A.
$segments = @(
    @{ Name='North America'; Revenue26=20511; Revenue25=19572; GrossProfit=9351; SellingAdmin=3989 }
    @{ Name='EMEA'; Revenue26=12572; Revenue25=12257; GrossProfit=5259; SellingAdmin=2841 }
    @{ Name='Greater China'; Revenue26=5847; Revenue25=6586; GrossProfit=2670; SellingAdmin=1448 }
    @{ Name='APLA'; Revenue26=6243; Revenue25=6251; GrossProfit=2624; SellingAdmin=1244 }
    @{ Name='Global Brand Divisions'; Revenue26=49; Revenue25=48; GrossProfit=-604; SellingAdmin=4003 }
    @{ Name='Converse'; Revenue26=1174; Revenue25=1692; GrossProfit=514; SellingAdmin=497 }
    @{ Name='Corporate'; Revenue26=2; Revenue25=-97; GrossProfit=97; SellingAdmin=2092 }
)
# Earlier SEC financial statements. Separately reported operating charges are positive.
$history = @(
    @{ Period='FY1997'; Revenue=9186.5; GrossProfit=3683.5; SellingAdmin=2303.7; SeparateCharges=0; NetIncome=795.8; Capex=465.9; CFO=323.1 }
    @{ Period='FY1998'; Revenue=9553.1; GrossProfit=3487.6; SellingAdmin=2623.8; SeparateCharges=129.9; NetIncome=399.6; Capex=505.9; CFO=517.5 }
    @{ Period='FY1999'; Revenue=8776.9; GrossProfit=3283.4; SellingAdmin=2426.6; SeparateCharges=45.1; NetIncome=451.4; Capex=384.1; CFO=961.0 }
    @{ Period='FY2000'; Revenue=8995.1; GrossProfit=3591.3; SellingAdmin=2606.4; SeparateCharges=-2.5; NetIncome=579.1; Capex=419.9; CFO=699.6 }
    @{ Period='FY2001'; Revenue=9488.8; GrossProfit=3703.9; SellingAdmin=2689.7; SeparateCharges=-0.1; NetIncome=589.7; Capex=317.6; CFO=656.5 }
    @{ Period='FY2002'; Revenue=9893.0; GrossProfit=3888.3; SellingAdmin=2820.4; SeparateCharges=0; NetIncome=663.3; Capex=282.8; CFO=1081.5 }
    @{ Period='FY2008'; Revenue=18627.0; GrossProfit=8387.4; SellingAdmin=5953.7; SeparateCharges=0; NetIncome=1883.4; Capex=449.2; CFO=1936.3 }
    @{ Period='FY2009'; Revenue=19176.1; GrossProfit=8604.4; SellingAdmin=6149.6; SeparateCharges=596.3; NetIncome=1486.7; Capex=455.7; CFO=1736.1 }
    @{ Period='FY2010'; Revenue=19014.0; GrossProfit=8800.4; SellingAdmin=6326.4; SeparateCharges=0; NetIncome=1906.7; Capex=335.1; CFO=3164.2 }
    @{ Period='FY2011'; Revenue=20862; GrossProfit=9508; SellingAdmin=6693; SeparateCharges=0; NetIncome=2133; Capex=432; CFO=1812 }
    @{ Period='FY2019'; Revenue=39117; GrossProfit=17474; SellingAdmin=12702; SeparateCharges=0; NetIncome=4029; Capex=1119; CFO=5903 }
    @{ Period='FY2020'; Revenue=37403; GrossProfit=16241; SellingAdmin=13126; SeparateCharges=0; NetIncome=2539; Capex=1086; CFO=2485 }
    @{ Period='FY2021'; Revenue=44538; GrossProfit=19962; SellingAdmin=13025; SeparateCharges=0; NetIncome=5727; Capex=695; CFO=6657 }
    @{ Period='FY2022'; Revenue=46710; GrossProfit=21479; SellingAdmin=14804; SeparateCharges=0; NetIncome=6046; Capex=758; CFO=5188 }
    @{ Period='FY2023'; Revenue=51217; GrossProfit=22292; SellingAdmin=16377; SeparateCharges=0; NetIncome=5070; Capex=969; CFO=5841 }
)
$cash = 5623
$shortTermInvestments = 1465
$balanceDebt = @(1000,5863)
$leaseLiabilities = @(443,2583)
$undrawnFacilities = @(1000,2000)
$faceDebt = @(1000,1500,1000,500,1000,500,1500)
$quarterAverageBasic = 1486.8
$quarterAverageDiluted = 1487.1
$reportedPointBasic = @(281387752,1203921077)
$dividendQuarter = 0.41
$fy26TariffRecovery = 986
$fy26Severance = 385
$fy24Restructuring = 443
$pandemicIndustryRetail = @(319,280)

function Get-Sum($values) { ($values | Measure-Object -Sum).Sum }
function Get-Margin($operatingIncome, $revenue) { 100 * $operatingIncome / $revenue }

$annualResults = foreach ($year in $annual) {
    $oi = $year.GrossProfit - $year.SellingAdmin
    [pscustomobject]@{
        Period=$year.Period; Revenue=$year.Revenue; OperatingIncome=$oi
        Margin=Get-Margin $oi $year.Revenue; NetIncome=$year.NetIncome
        DA=$year.DA; Capex=$year.Capex; WorkingInvestment=-(Get-Sum $year.WorkingCash)
        SBC=$year.SBC; CFO=$year.CFO; OtherInvesting=$year.OtherInvesting
        CashInterestCoverage=$oi / $year.InterestPaid; CashAfterCapex=$year.CFO - $year.Capex
        Payout=$year.Buybacks + $year.Dividends; DilutedShares=$year.DilutedShares
    }
}
$fy26 = $annualResults[0]
$ttmRevenue = $fy26.Revenue + $half.Current.Revenue - $half.Prior.Revenue
$ttmOI = $fy26.OperatingIncome + $half.Current.OperatingIncome - $half.Prior.OperatingIncome
$ttmCfo = $fy26.CFO + $quarter.Current.CFO - $quarter.Prior.CFO
$ttmCapex = $fy26.Capex + $quarter.Current.Capex - $quarter.Prior.Capex
$annualResults | Format-Table Period,Revenue,OperatingIncome,Margin,NetIncome,DA,Capex,WorkingInvestment,SBC,CFO,OtherInvesting -AutoSize
$annualResults | Format-Table Period,CashInterestCoverage,CashAfterCapex,Payout,DilutedShares -AutoSize
[pscustomobject]@{
    NovemberTtmRevenue=$ttmRevenue; NovemberTtmOperatingIncome=$ttmOI
    NovemberTtmOperatingMargin=Get-Margin $ttmOI $ttmRevenue
    NovemberTtmNetIncome=$fy26.NetIncome + $half.Current.NetIncome - $half.Prior.NetIncome
    AugustTtmDA=$fy26.DA + $quarter.Current.DA - $quarter.Prior.DA
    AugustTtmCapex=$ttmCapex
    AugustTtmWorkingInvestment=$fy26.WorkingInvestment - (Get-Sum $quarter.Current.WorkingCash) + (Get-Sum $quarter.Prior.WorkingCash)
    AugustTtmSBC=$fy26.SBC + $quarter.Current.SBC - $quarter.Prior.SBC
    AugustTtmCFO=$ttmCfo; AugustTtmCashAfterCapex=$ttmCfo - $ttmCapex
    AugustTtmOtherInvesting=$fy26.OtherInvesting + $quarter.Current.OtherInvesting - $quarter.Prior.OtherInvesting
    Fy26OIExRefundAndSeverance=$fy26.OperatingIncome - $fy26TariffRecovery + $fy26Severance
    Fy26MarginExRefundAndSeverance=Get-Margin ($fy26.OperatingIncome - $fy26TariffRecovery + $fy26Severance) $fy26.Revenue
    Fy24MarginExRestructuring=Get-Margin ($annualResults[2].OperatingIncome + $fy24Restructuring) $annualResults[2].Revenue
    TtmCoverageAtFy26CashInterest=$ttmOI / $annual[0].InterestPaid
    CashAndInvestments=$cash + $shortTermInvestments; Debt=(Get-Sum $balanceDebt)
    NetCashExLeases=$cash + $shortTermInvestments - (Get-Sum $balanceDebt)
    LeaseLiabilities=(Get-Sum $leaseLiabilities); FaceDebt=(Get-Sum $faceDebt)
    LiquidityAtLastReportedUndrawn=$cash + $shortTermInvestments + (Get-Sum $undrawnFacilities)
    AnnouncedDividendRunRate=4 * $dividendQuarter * $quarterAverageBasic
    LatestObservedBasicShares=(Get-Sum $reportedPointBasic)
    IncrementalQuarterAverageDilution=$quarterAverageDiluted - $quarterAverageBasic
    DilutedShareProxy=$quarterAverageDiluted
    FY24ToTtmRevenueChange=100 * ($ttmRevenue / $annual[2].Revenue - 1)
    PandemicIndustrySalesChange=100 * ($pandemicIndustryRetail[1] / $pandemicIndustryRetail[0] - 1)
} | Format-List

$segmentResults = foreach ($segment in $segments) {
    [pscustomobject]@{ Segment=$segment.Name; FY26=$segment.Revenue26; FY25=$segment.Revenue25; OperatingIncome=$segment.GrossProfit - $segment.SellingAdmin }
}
$segmentResults | Format-Table -AutoSize
if ((Get-Sum $segmentResults.OperatingIncome) -ne $fy26.OperatingIncome -or (Get-Sum $segmentResults.FY26) -ne $fy26.Revenue) {
    throw 'Segment figures do not reconcile.'
}
$historicResults = foreach ($year in $history) {
    $oi = $year.GrossProfit - $year.SellingAdmin - $year.SeparateCharges
    [pscustomobject]@{ Period=$year.Period; Revenue=$year.Revenue; OI=$oi; Margin=Get-Margin $oi $year.Revenue; NetIncome=$year.NetIncome; CFO=$year.CFO; Capex=$year.Capex }
}
$historicResults | Format-Table -AutoSize
$groups = [ordered]@{
    'Late-1990s observation' = @($historicResults | Where-Object { $_.Period -in @('FY1997','FY1998','FY1999','FY2000','FY2001','FY2002') })
    'Financial crisis' = @($historicResults | Where-Object { $_.Period -in @('FY2008','FY2009','FY2010','FY2011') })
    'Pandemic' = @($historicResults | Where-Object { $_.Period -in @('FY2019','FY2020','FY2021') })
    'Post-COVID inventory' = @($historicResults | Where-Object { $_.Period -in @('FY2022','FY2023') }) + @($annualResults[2])
    'Current annual observations' = $annualResults
}
foreach ($name in $groups.Keys) {
    [pscustomobject]@{ Window=$name; AverageMargin=($groups[$name].Margin | Measure-Object -Average).Average }
}
