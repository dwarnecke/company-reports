# PulteGroup (PHM) research-stage calculations
# All monetary inputs are USD millions unless otherwise noted.
# Sources: PulteGroup 2021-2025 Forms 10-K and Q3 2026 Form 10-Q.

$ErrorActionPreference = 'Stop'

# Sanity test required by the analytical policy.
$known = [decimal]2 + [decimal]2
if ($known -ne [decimal]4) { throw 'Decimal arithmetic sanity test failed.' }
Write-Output "Decimal test: 2 + 2 = $known"

$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]13736.995; NetIncome=[decimal]1946.320; HomeRevenue=[decimal]13186.925; HomeCost=[decimal]9652.074; DA=[decimal]69.953; Capex=[decimal]72.781; WorkingCapitalInvestment=[decimal]1168.432; SBC=[decimal]36.745; Closings=[decimal]28294; Buybacks=[decimal]897.303; Dividends=[decimal]147.834},
    [pscustomobject]@{Year=2022; Revenue=[decimal]16002.979; NetIncome=[decimal]2617.317; HomeRevenue=[decimal]15548.119; HomeCost=[decimal]10867.879; DA=[decimal]70.918; Capex=[decimal]112.661; WorkingCapitalInvestment=[decimal]2235.900; SBC=[decimal]42.989; Closings=[decimal]29222; Buybacks=[decimal]1074.673; Dividends=[decimal]144.115},
    [pscustomobject]@{Year=2023; Revenue=[decimal]16061.578; NetIncome=[decimal]2602.372; HomeRevenue=[decimal]15598.707; HomeCost=[decimal]11030.206; DA=[decimal]80.824; Capex=[decimal]92.201; WorkingCapitalInvestment=[decimal]680.597; SBC=[decimal]48.200; Closings=[decimal]28603; Buybacks=[decimal]1000.000; Dividends=[decimal]142.459},
    [pscustomobject]@{Year=2024; Revenue=[decimal]17946.950; NetIncome=[decimal]3083.262; HomeRevenue=[decimal]17318.521; HomeCost=[decimal]12311.766; DA=[decimal]89.162; Capex=[decimal]118.545; WorkingCapitalInvestment=[decimal]1676.885; SBC=[decimal]54.690; Closings=[decimal]31219; Buybacks=[decimal]1199.999; Dividends=[decimal]167.707},
    [pscustomobject]@{Year=2025; Revenue=[decimal]17311.953; NetIncome=[decimal]2218.730; HomeRevenue=[decimal]16743.522; HomeCost=[decimal]12341.421; DA=[decimal]112.507; Capex=[decimal]122.716; WorkingCapitalInvestment=[decimal]731.072; SBC=[decimal]54.823; Closings=[decimal]29572; Buybacks=[decimal]1199.996; Dividends=[decimal]176.684}
)

Write-Output "`nFive-year history and ratios:"
foreach ($x in $history) {
    $grossMargin = ($x.HomeRevenue - $x.HomeCost) / $x.HomeRevenue * [decimal]100
    $netMargin = $x.NetIncome / $x.Revenue * [decimal]100
    $daRatio = $x.DA / $x.Revenue * [decimal]100
    $capexRatio = $x.Capex / $x.Revenue * [decimal]100
    $wcRatio = $x.WorkingCapitalInvestment / $x.Revenue * [decimal]100
    $sbcRatio = $x.SBC / $x.Revenue * [decimal]100
    Write-Output ("{0}: revenue {1:N3}; net income {2:N3}; home gross margin {3:N2}%; net margin {4:N2}%; D&A/revenue {5:N2}%; capex/revenue {6:N2}%; WC investment/revenue {7:N2}%; SBC/revenue {8:N2}%" -f $x.Year,$x.Revenue,$x.NetIncome,$grossMargin,$netMargin,$daRatio,$capexRatio,$wcRatio,$sbcRatio)
}

# TTM = FY2025 + 9M2026 - 9M2025.
$fy = [pscustomobject]@{Revenue=[decimal]17311.953; NetIncome=[decimal]2218.730; DA=[decimal]112.507; Capex=[decimal]122.716; WC=[decimal]731.072; SBC=[decimal]54.823; HomeRevenue=[decimal]16743.522; HomeCost=[decimal]12341.421; Closings=[decimal]29572}
$cy = [pscustomobject]@{Revenue=[decimal]11365.375; NetIncome=[decimal]1294.726; DA=[decimal]76.626; Capex=[decimal]78.221; WC=[decimal]852.490; SBC=[decimal]44.718; HomeRevenue=[decimal]10973.638; HomeCost=[decimal]8258.644; Closings=[decimal]19975}
$py = [pscustomobject]@{Revenue=[decimal]12701.205; NetIncome=[decimal]1717.115; DA=[decimal]75.549; Capex=[decimal]91.401; WC=[decimal]856.483; SBC=[decimal]43.221; HomeRevenue=[decimal]12265.619; HomeCost=[decimal]8968.112; Closings=[decimal]21751}

$ttm = [pscustomobject]@{
    Revenue=$fy.Revenue+$cy.Revenue-$py.Revenue
    NetIncome=$fy.NetIncome+$cy.NetIncome-$py.NetIncome
    DA=$fy.DA+$cy.DA-$py.DA
    Capex=$fy.Capex+$cy.Capex-$py.Capex
    WC=$fy.WC+$cy.WC-$py.WC
    SBC=$fy.SBC+$cy.SBC-$py.SBC
    HomeRevenue=$fy.HomeRevenue+$cy.HomeRevenue-$py.HomeRevenue
    HomeCost=$fy.HomeCost+$cy.HomeCost-$py.HomeCost
    Closings=$fy.Closings+$cy.Closings-$py.Closings
}
$ttmGrossMargin = ($ttm.HomeRevenue-$ttm.HomeCost)/$ttm.HomeRevenue*[decimal]100
$ttmAspThousands = $ttm.HomeRevenue*1000/$ttm.Closings
$ttmGrossProfitPerHomeThousands = ($ttm.HomeRevenue-$ttm.HomeCost)*1000/$ttm.Closings
Write-Output "`nTTM bridge (FY2025 + 9M2026 - 9M2025):"
foreach ($line in @('Revenue','NetIncome','DA','Capex','WC','SBC')) {
    Write-Output ("{0}: {1:N3} + {2:N3} - {3:N3} = {4:N3}" -f $line,$fy.$line,$cy.$line,$py.$line,$ttm.$line)
}
Write-Output ("Home revenue: {0:N3} + {1:N3} - {2:N3} = {3:N3}" -f $fy.HomeRevenue,$cy.HomeRevenue,$py.HomeRevenue,$ttm.HomeRevenue)
Write-Output ("Home cost: {0:N3} + {1:N3} - {2:N3} = {3:N3}" -f $fy.HomeCost,$cy.HomeCost,$py.HomeCost,$ttm.HomeCost)
Write-Output ("Closings: {0:N0} + {1:N0} - {2:N0} = {3:N0}" -f $fy.Closings,$cy.Closings,$py.Closings,$ttm.Closings)
Write-Output ('TTM home gross margin {0:N2}%; ASP ${1:N1}k; gross profit/home ${2:N1}k' -f $ttmGrossMargin,$ttmAspThousands,$ttmGrossProfitPerHomeThousands)

# Owner cash flow uses the policy bridge. Net borrowing includes homebuilding and
# Financial Services debt. Other reinvestment is net investment in unconsolidated entities.
$fyNetBorrowing = ([decimal]-24.508)+[decimal]5.432
$cyNetBorrowing = [decimal]794.784-[decimal]612.691-[decimal]149.093
$pyNetBorrowing = ([decimal]-9.163)-[decimal]122.683
$ttmNetBorrowing = $fyNetBorrowing+$cyNetBorrowing-$pyNetBorrowing
$fyOtherReinvestment = [decimal]15.744-[decimal]63.743
$cyOtherReinvestment = [decimal]45.773-[decimal]21.564
$pyOtherReinvestment = [decimal]9.171-[decimal]45.669
$ttmOtherReinvestment = $fyOtherReinvestment+$cyOtherReinvestment-$pyOtherReinvestment
$ownerCashFlow = $ttm.NetIncome+$ttm.DA-$ttm.Capex-$ttm.WC-$ttmOtherReinvestment+$ttmNetBorrowing
Write-Output "`nTTM owner cash flow bridge:"
Write-Output ("Net borrowing: {0:N3} + {1:N3} - ({2:N3}) = {3:N3}" -f $fyNetBorrowing,$cyNetBorrowing,$pyNetBorrowing,$ttmNetBorrowing)
Write-Output ("Other reinvestment: {0:N3} + {1:N3} - ({2:N3}) = {3:N3}" -f $fyOtherReinvestment,$cyOtherReinvestment,$pyOtherReinvestment,$ttmOtherReinvestment)
Write-Output ("Owner cash flow = {0:N3} + {1:N3} - {2:N3} - {3:N3} - {4:N3} + {5:N3} = {6:N3}" -f $ttm.NetIncome,$ttm.DA,$ttm.Capex,$ttm.WC,$ttmOtherReinvestment,$ttmNetBorrowing,$ownerCashFlow)
Write-Output "SBC is not added back; it is already expensed in net income."

# Recheck cash-flow working-capital construction from the filing components.
$wc9m26 = -(([decimal]-1149.355)+[decimal]179.718+([decimal]-127.060)+[decimal]244.207)
$wc9m25 = -(([decimal]-635.860)+[decimal]143.516+([decimal]-203.007)+([decimal]-161.132))
Write-Output "`nWorking-capital recheck:"
Write-Output ("9M2026 = -(-1,149.355 + 179.718 - 127.060 + 244.207) = {0:N3}" -f $wc9m26)
Write-Output ("9M2025 = -(-635.860 + 143.516 - 203.007 - 161.132) = {0:N3}" -f $wc9m25)
if ($wc9m26 -ne $cy.WC -or $wc9m25 -ne $py.WC) { throw 'Working-capital bridge did not reconcile.' }

# TTM one-off bridge.
$ttmLandCharges = [decimal]126.914 + [decimal]65.030 - [decimal]69.811
$ttmInsuranceBenefit = [decimal]42.298 + [decimal]13.514 - [decimal]8.666
Write-Output "`nTTM identified one-offs:"
Write-Output ("Land-related charges: 126.914 + 65.030 - 69.811 = {0:N3}" -f $ttmLandCharges)
Write-Output ("Favorable prior-year insurance reserve adjustments: 42.298 + 13.514 - 8.666 = {0:N3}" -f $ttmInsuranceBenefit)
Write-Output "Goodwill impairment: 28.553; property/equipment impairment: 49.629; debt-retirement loss: 2.637; manufacturing-asset divestiture gain: 21.400"

# Point-in-time balance-sheet and shares.
$cash = [decimal]1369.902
$minimumOperatingCash = [decimal]1000.000
$excessCash = $cash-$minimumOperatingCash
$homebuildingDebt = [decimal]1808.896
$financialServicesDebt = [decimal]383.245
$coverShares = [decimal]184.086754
$q3Dilution = [decimal]1.205
$dilutedProxy = $coverShares+$q3Dilution
Write-Output "`nBalance sheet and shares:"
Write-Output ("Excess unrestricted cash = {0:N3} - {1:N3} = {2:N3}" -f $cash,$minimumOperatingCash,$excessCash)
Write-Output ("Debt = homebuilding {0:N3} + Financial Services {1:N3} = {2:N3}" -f $homebuildingDebt,$financialServicesDebt,($homebuildingDebt+$financialServicesDebt))
Write-Output ("Diluted-share proxy = cover shares {0:N6} + Q3 average dilution {1:N3} = {2:N6} million" -f $coverShares,$q3Dilution,$dilutedProxy)

# FY2025 unit economics.
$fy25Sga = [decimal]1573.928
$fy25GrossProfitPerHome = ($fy.HomeRevenue-$fy.HomeCost)*1000/$fy.Closings
$fy25DirectCostPerHome = $fy.HomeCost*1000/$fy.Closings
$fy25SgaPerHome = $fy25Sga*1000/$fy.Closings
$fy25MortgagePretax = [decimal]158.030
$fy25MortgageLoans = [decimal]18977
$fy25MortgagePretaxPerLoan = $fy25MortgagePretax*1000/$fy25MortgageLoans
Write-Output "`nFY2025 unit economics:"
Write-Output ('ASP ${0:N1}k; direct home-sale cost/home ${1:N1}k; gross profit/home ${2:N1}k; SG&A/home ${3:N1}k' -f ($fy.HomeRevenue*1000/$fy.Closings),$fy25DirectCostPerHome,$fy25GrossProfitPerHome,$fy25SgaPerHome)
Write-Output ('Financial Services pre-tax income/originated loan = ${0:N1}k' -f $fy25MortgagePretaxPerLoan)

# 2025 segment economics from the FY2025 10-K.
$segments = @(
    [pscustomobject]@{Name='Northeast';Revenue=[decimal]1242.515;Pretax=[decimal]293.867},
    [pscustomobject]@{Name='Southeast';Revenue=[decimal]2959.063;Pretax=[decimal]560.480},
    [pscustomobject]@{Name='Florida';Revenue=[decimal]4264.540;Pretax=[decimal]821.646},
    [pscustomobject]@{Name='Midwest';Revenue=[decimal]2727.733;Pretax=[decimal]539.061},
    [pscustomobject]@{Name='Texas';Revenue=[decimal]1675.539;Pretax=[decimal]162.179},
    [pscustomobject]@{Name='West';Revenue=[decimal]3876.804;Pretax=[decimal]378.997},
    [pscustomobject]@{Name='Financial Services';Revenue=[decimal]388.667;Pretax=[decimal]158.030}
)
Write-Output "`nFY2025 segment pre-tax margins:"
foreach ($s in $segments) {
    Write-Output ("{0}: revenue {1:N3}; pre-tax {2:N3}; margin {3:N2}%" -f $s.Name,$s.Revenue,$s.Pretax,($s.Pretax/$s.Revenue*100))
}

# Segment revenue and pre-tax margin. 2023 is the latest recast presentation in the 2025 10-K;
# 2022 and 2021 come from the 2023 10-K presentation then in force.
$segmentHistory = @(
    [pscustomobject]@{Year='2021';Name='Northeast';Revenue=[decimal]1112.778;Pretax=[decimal]215.193},[pscustomobject]@{Year='2021';Name='Southeast';Revenue=[decimal]2208.345;Pretax=[decimal]417.880},[pscustomobject]@{Year='2021';Name='Florida';Revenue=[decimal]3108.017;Pretax=[decimal]585.680},[pscustomobject]@{Year='2021';Name='Midwest';Revenue=[decimal]1959.752;Pretax=[decimal]287.956},[pscustomobject]@{Year='2021';Name='Texas';Revenue=[decimal]1768.895;Pretax=[decimal]322.979},[pscustomobject]@{Year='2021';Name='West';Revenue=[decimal]3189.676;Pretax=[decimal]592.845},[pscustomobject]@{Year='2021';Name='Financial Services';Revenue=[decimal]389.532;Pretax=[decimal]221.717},
    [pscustomobject]@{Year='2022';Name='Northeast';Revenue=[decimal]1063.568;Pretax=[decimal]244.233},[pscustomobject]@{Year='2022';Name='Southeast';Revenue=[decimal]2764.945;Pretax=[decimal]692.279},[pscustomobject]@{Year='2022';Name='Florida';Revenue=[decimal]3930.828;Pretax=[decimal]939.034},[pscustomobject]@{Year='2022';Name='Midwest';Revenue=[decimal]2292.871;Pretax=[decimal]363.028},[pscustomobject]@{Year='2022';Name='Texas';Revenue=[decimal]2193.295;Pretax=[decimal]465.461},[pscustomobject]@{Year='2022';Name='West';Revenue=[decimal]3445.756;Pretax=[decimal]687.403},[pscustomobject]@{Year='2022';Name='Financial Services';Revenue=[decimal]311.716;Pretax=[decimal]132.230},
    [pscustomobject]@{Year='2023';Name='Northeast';Revenue=[decimal]969.107;Pretax=[decimal]210.508},[pscustomobject]@{Year='2023';Name='Southeast';Revenue=[decimal]2669.065;Pretax=[decimal]603.843},[pscustomobject]@{Year='2023';Name='Florida';Revenue=[decimal]4650.355;Pretax=[decimal]1193.481},[pscustomobject]@{Year='2023';Name='Midwest';Revenue=[decimal]2084.807;Pretax=[decimal]353.966},[pscustomobject]@{Year='2023';Name='Texas';Revenue=[decimal]2040.164;Pretax=[decimal]371.902},[pscustomobject]@{Year='2023';Name='West';Revenue=[decimal]3182.947;Pretax=[decimal]379.993},[pscustomobject]@{Year='2023';Name='Financial Services';Revenue=[decimal]320.755;Pretax=[decimal]133.192},
    [pscustomobject]@{Year='2024';Name='Northeast';Revenue=[decimal]1068.199;Pretax=[decimal]229.996},[pscustomobject]@{Year='2024';Name='Southeast';Revenue=[decimal]2880.882;Pretax=[decimal]631.527},[pscustomobject]@{Year='2024';Name='Florida';Revenue=[decimal]4706.048;Pretax=[decimal]1121.311},[pscustomobject]@{Year='2024';Name='Midwest';Revenue=[decimal]2590.309;Pretax=[decimal]490.185},[pscustomobject]@{Year='2024';Name='Texas';Revenue=[decimal]2140.699;Pretax=[decimal]345.594},[pscustomobject]@{Year='2024';Name='West';Revenue=[decimal]3933.430;Pretax=[decimal]552.839},[pscustomobject]@{Year='2024';Name='Financial Services';Revenue=[decimal]432.994;Pretax=[decimal]209.955},
    [pscustomobject]@{Year='2025';Name='Northeast';Revenue=[decimal]1242.515;Pretax=[decimal]293.867},[pscustomobject]@{Year='2025';Name='Southeast';Revenue=[decimal]2959.063;Pretax=[decimal]560.480},[pscustomobject]@{Year='2025';Name='Florida';Revenue=[decimal]4264.540;Pretax=[decimal]821.646},[pscustomobject]@{Year='2025';Name='Midwest';Revenue=[decimal]2727.733;Pretax=[decimal]539.061},[pscustomobject]@{Year='2025';Name='Texas';Revenue=[decimal]1675.539;Pretax=[decimal]162.179},[pscustomobject]@{Year='2025';Name='West';Revenue=[decimal]3876.804;Pretax=[decimal]378.997},[pscustomobject]@{Year='2025';Name='Financial Services';Revenue=[decimal]388.667;Pretax=[decimal]158.030},
    [pscustomobject]@{Year='9M26';Name='Northeast';Revenue=[decimal]666.061;Pretax=[decimal]114.778},[pscustomobject]@{Year='9M26';Name='Southeast';Revenue=[decimal]2002.088;Pretax=[decimal]315.484},[pscustomobject]@{Year='9M26';Name='Florida';Revenue=[decimal]3070.529;Pretax=[decimal]547.768},[pscustomobject]@{Year='9M26';Name='Midwest';Revenue=[decimal]1827.794;Pretax=[decimal]339.521},[pscustomobject]@{Year='9M26';Name='Texas';Revenue=[decimal]1089.470;Pretax=[decimal]77.762},[pscustomobject]@{Year='9M26';Name='West';Revenue=[decimal]2316.177;Pretax=[decimal]140.995},[pscustomobject]@{Year='9M26';Name='Financial Services';Revenue=[decimal]275.712;Pretax=[decimal]95.516}
)
Write-Output "`nSegment history (revenue / pre-tax margin):"
foreach ($year in @('2021','2022','2023','2024','2025','9M26')) {
    $parts = foreach ($s in ($segmentHistory | Where-Object Year -eq $year)) {
        '{0} {1:N1}/{2:N1}%' -f $s.Name,$s.Revenue,($s.Pretax/$s.Revenue*100)
    }
    Write-Output ("${year}: " + ($parts -join '; '))
}

# Approximate national share uses Census 2025 new homes sold (678,000) as denominator.
$usNewHomesSold = [decimal]678000
$competitors = @(
    [pscustomobject]@{Name='D.R. Horton';Closings=[decimal]84863;ASP=[decimal]370.4;GrossMargin=[decimal]21.5},
    [pscustomobject]@{Name='Lennar';Closings=[decimal]82583;ASP=[decimal]391.0;GrossMargin=[decimal]17.7},
    [pscustomobject]@{Name='PulteGroup';Closings=[decimal]29572;ASP=[decimal]566.0;GrossMargin=($fy.HomeRevenue-$fy.HomeCost)/$fy.HomeRevenue*100},
    [pscustomobject]@{Name='NVR';Closings=[decimal]21915;ASP=[decimal]460.6;GrossMargin=[decimal]21.2},
    [pscustomobject]@{Name='Toll Brothers';Closings=[decimal]11292;ASP=[decimal]960.0;GrossMargin=[decimal]25.6}
)
Write-Output "`nApproximate 2025 national shares and economics (closings / 678,000 Census new homes sold):"
foreach ($c in $competitors) {
    $aspText = ('${0:N1}k' -f $c.ASP)
    Write-Output ("{0}: closings {1:N0}; approximate share {2:N2}%; ASP {3}; reported gross margin {4:N2}%" -f $c.Name,$c.Closings,($c.Closings/$usNewHomesSold*100),$aspText,$c.GrossMargin)
}

$totalBuybacks = ($history | Measure-Object -Property Buybacks -Sum).Sum
$totalDividends = ($history | Measure-Object -Property Dividends -Sum).Sum
$sharesEnd2021 = [decimal]249.326
$sharesOct2026 = [decimal]184.086754
Write-Output "`nCapital allocation checks:"
Write-Output ("2021-2025 buybacks {0:N3} + dividends {1:N3} = {2:N3}" -f $totalBuybacks,$totalDividends,($totalBuybacks+$totalDividends))
Write-Output ("Share count reduction from end-2021 {0:N3}m to 2026-10-15 {1:N6}m = {2:N2}%" -f $sharesEnd2021,$sharesOct2026,(($sharesEnd2021-$sharesOct2026)/$sharesEnd2021*100))
