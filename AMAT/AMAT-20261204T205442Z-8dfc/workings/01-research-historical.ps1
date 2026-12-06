# AMAT historical calculations. Dollar inputs are USD millions except equipment and scenario dollars, which are billions.
# FY2020, FY2022 and FY2025 Forms 10-K and FY2026 Form 8-K Exhibit 99.1.
$annual = @(
    @{ Year=2007; Revenue=9734.856; EBIT=2371.506; CFO=2209.296; Capex=264.784; SBC=161.196; WC=@(33.401,140.933,-164.289,3.359,-107.220,94.747,-23.968,22.347) }
    @{ Year=2008; Revenue=8129.240; EBIT=1355.431; CFO=1710.468; Capex=287.906; SBC=178.943; WC=@(421.834,-638.256,94.247,-0.394,-260.041,622.645,8.126,-20.832) }
    @{ Year=2009; Revenue=5013.607; EBIT=-393.616; CFO=332.665; Capex=248.427; SBC=147.160; WC=@(586.993,359.560,94.740,-6.530,-660.006,-361.455,-288.283,83.709) }
    @{ Year=2010; Revenue=9549; EBIT=1384; CFO=1723; Capex=169; SBC=126; WC=@(-767,145,179,-7,469,-23,262,-34) }
    @{ Year=2011; Revenue=10517; EBIT=2398; CFO=2426; Capex=209; SBC=146; WC=@(292,-163,-23,-38,-221,267,-89,-20) }
    @{ Year=2018; Revenue=16705; EBIT=4491; CFO=3787; Capex=622; SBC=258; WC=@(16,-1014,-199,170,75,886,25) }
    @{ Year=2019; Revenue=14608; EBIT=3350; CFO=3247; Capex=441; SBC=263; WC=@(-207,248,-86,-247,135,44,-2) }
    @{ Year=2020; Revenue=17202; EBIT=4365; CFO=3804; Capex=422; SBC=307; WC=@(-427,-421,-161,327,-16,-10,70) }
    @{ Year=2021; Revenue=23063; EBIT=6889; CFO=5442; Capex=668; SBC=346; WC=@(-1989,-405,-602,465,755,396,36) }
    @{ Year=2022; Revenue=25785; EBIT=7788; CFO=5399; Capex=787; SBC=413; WC=@(-1109,-1590,-16,390,1039,-541,35) }
    @{ Year=2023; Revenue=26517; EBIT=7654; CFO=8700; Capex=1106; SBC=490; WC=@(903,207,-48,-138,-167,-20,38) }
    @{ Year=2024; Revenue=27176; EBIT=7867; CFO=8677; Capex=1190; SBC=577; WC=@(-69,304,287,281,-126,389,51) }
    @{ Year=2025; Revenue=28368; EBIT=8289; CFO=7958; Capex=2260; SBC=668; WC=@(49,-494,-119,307,-283,250,90) }
    @{ Year=2026; Revenue=34446; EBIT=11087; CFO=8868; Capex=2672; SBC=719; WC=@(-1936) }
)
# Liquidity and scale return inputs
[decimal]$cash26=7239
[decimal]$shortInvest26=2100
[decimal]$longInvest26=4756
[decimal]$debt26=6532
[decimal]$equity26=26106
[decimal]$cash25=7241
[decimal]$shortInvest25=1332
[decimal]$longInvest25=4327
[decimal]$debt25=6555
[decimal]$equity25=20415
[decimal]$interest26=274
[decimal]$normalTax=0.15
[decimal]$normalEBIT25=[decimal]8289+181+41
[decimal]$normalEBIT26=[decimal]11087+253+8
[decimal]$q3Shares=793.597443
[decimal]$q4Basic=793
[decimal]$q4Diluted=798
[decimal]$equipmentPeak18=64.5
[decimal]$equipmentTrough19=59.8
[decimal]$equipmentPeak22=107.6
[decimal]$equipmentTrough23=106.3
[decimal]$fabEquipment08=25.960
[decimal]$fabEquipment09=14.446
[decimal]$fabEquipmentDecline08=0.32
[decimal]$planBaseRevenue20=17202
[decimal]$planCheckRevenue24=27176
[decimal]$planBaseAdjustedEPS20=4.17
[decimal]$planCheckAdjustedEPS24=8.65

[decimal]$check = 100 / ([decimal]1.1 * [decimal]1.1)
if ([math]::Round($check,4) -ne [decimal]82.6446) { throw 'Decimal check failed' }
"Decimal check: {0:N4}" -f $check
$historical = foreach ($year in $annual) {
    [decimal]$cashChange = 0
    foreach ($line in $year.WC) { $cashChange += [decimal]$line }
    [pscustomobject]@{
        FiscalYear = $year.Year
        OperatingMarginPct = [math]::Round(100 * [decimal]$year.EBIT / [decimal]$year.Revenue, 2)
        BroadWorkingCapitalInvestment = -$cashChange
        CFOlessCapex = [decimal]$year.CFO - [decimal]$year.Capex
        CFOlessCapexAndSBC = [decimal]$year.CFO - [decimal]$year.Capex - [decimal]$year.SBC
    }
}
$historical | Format-Table
foreach ($period in @(@{From=2007;To=2011},@{From=2018;To=2021},@{From=2022;To=2024})) {
    [decimal]$sum=0
    [decimal]$count=0
    foreach ($year in $annual) {
        if ($year.Year -ge $period.From -and $year.Year -le $period.To) {
            $sum += 100 * [decimal]$year.EBIT / [decimal]$year.Revenue
            $count++
        }
    }
    "Average operating margin {0}-{1}: {2:N2}%" -f $period.From,$period.To,($sum/$count)
}
"Industry 2018-19 decline: {0:P2}" -f ($equipmentTrough19/$equipmentPeak18-1)
"Industry 2022-23 decline: {0:P2}" -f ($equipmentTrough23/$equipmentPeak22-1)
$fabPeak07 = $fabEquipment08/(1-$fabEquipmentDecline08)
"Fab equipment 2007-09: ~{0:N2} to {1:N2}; decline {2:P1}" -f $fabPeak07,$fabEquipment09,($fabEquipment09/$fabPeak07-1)
"FY2020 to FY2024 performance: revenue growth {0:P1}; adjusted EPS growth {1:P1}" -f ($planCheckRevenue24/$planBaseRevenue20-1),($planCheckAdjustedEPS24/$planBaseAdjustedEPS20-1)
"Current liquidity: {0:N0}; total cash and investments less debt: {1:N0}" -f ($cash26+$shortInvest26),($cash26+$shortInvest26+$longInvest26-$debt26)
"FY26 GAAP EBIT/interest: {0:N2}x" -f ([decimal]$annual[-1].EBIT/$interest26)
$capital25=$equity25+$debt25-$cash25-$shortInvest25
$capital26=$equity26+$debt26-$cash26-$shortInvest26
$avgCapital=($capital25+$capital26)/2
$avgCapitalExLong=$avgCapital-($longInvest25+$longInvest26)/2
$nopat26=$normalEBIT26*(1-$normalTax)
"FY26 normalized NOPAT: {0:N0}; average capital: {1:N0}; ROIC: {2:P1}; excluding all long-term investments: {3:P1}" -f $nopat26,$avgCapital,($nopat26/$avgCapital),($nopat26/$avgCapitalExLong)
"One-year incremental return proxy: {0:P1}" -f (($normalEBIT26-$normalEBIT25)*(1-$normalTax)/($capital26-$capital25))
"Q4 reported dilution increment: {0:N0}m; Q4 reported diluted proxy: {1:N0}m" -f ($q4Diluted-$q4Basic),$q4Diluted
