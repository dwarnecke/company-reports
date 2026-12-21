$ErrorActionPreference = 'Stop'
# Filed data, USD millions. Order: FY25, FY24, FY23, FY22, FY21, FY20, FY19, FY18, 9M26, 9M25.
# SEC Schneider 2025, 2022 and 2020 Forms 10-K, consolidated statements and SBC notes,
# and September 2026 Form 10-Q, pp. 2-4, note 10.
$revenue = [decimal[]]@('5674.3','5290.5','5498.9','6604.4','5608.7','4552.8','4747.0','4977.0','4552.5','4274.7')
$ebit = [decimal[]]@('168.9','165.2','296.4','600.4','533.7','286.7','207.8','375.8','166.9','132.4')
$netIncome = [decimal[]]@('103.6','117.0','238.5','457.8','405.4','211.7','147.0','268.9','119.6','81.5')
$depreciation = [decimal[]]@('450.0','413.7','382.5','350.0','296.2','290.5','292.9','291.3','328.1','338.8')
$equipment = [decimal[]]@('352.0','414.0','660.1','535.1','399.4','274.8','335.3','385.1','290.3','311.5')
$otherProperty = [decimal[]]@('32.8','65.1','42.3','52.9','49.5','49.7','61.7','36.9','42.0','25.1')
$propertyProceeds = [decimal[]]@('95.6','98.8','128.6','126.3','177.8','87.4','90.1','90.5','123.6','78.9')
$cashReceivables = [decimal[]]@('17.9','70.1','42.4','51.6','-162.0','-65.4','119.9','-62.8','-155.0','-1.8')
$cashOtherAssets = [decimal[]]@('6.5','-6.5','-21.2','-43.4','-46.0','-15.3','-3.3','-9.0','-29.4','-14.1')
$cashClaims = [decimal[]]@('8.8','38.0','9.4','8.5','6.8','3.8','-12.6','8.8','-19.3','1.3')
$cashPayables = [decimal[]]@('-20.7','-32.7','-32.6','-42.2','70.2','56.5','-35.3','3.0','40.9','-22.8')
$cashOtherLiabilities = [decimal[]]@('4.4','11.5','-37.6','0.7','-17.4','50.9','-46.2','-9.1','77.5','13.5')
$sbc = [decimal[]]@('17.0','12.4','15.6','15.8','13.3','7.3','-2.3','10.9','13.2','13.0')
$cashAcquisitionsNet = [decimal[]]@('0','393.2','240.2','31.7','271.3','0','0','0','0','0')
$leaseEquipment = [decimal[]]@('69.8','60.2','105.2','105.6','91.7','94.5','68.7','90.5','22.3','62.4')
$offLeaseProceeds = [decimal[]]@('18.4','32.7','34.6','25.8','17.0','22.7','20.7','21.9','15.8','14.2')
$operatingCash = [decimal[]]@('637.4','686.1','680.0','856.4','566.1','618.2','636.3','566.5','403.2','451.4')
$interest = [decimal[]]@('33.8','16.6','14.2','9.6','12.5','13.6','16.6','17.1','12.0','25.9')
$cashInterest = [decimal[]]@('32.0','14.3','10.2','0','0','12.8','14.5','15.5','15.9','26.1')
$buybacks = [decimal[]]@('14.6','29.5','66.9','0','0','0','0','0','5.2','8.3')
$classA = [decimal]83029500
$classB = [decimal]92344393
$quarterIncrementalDilution = [decimal]900000
$cash = [decimal]'326.2'
$marketable = [decimal]'33.8'
$grossDebtWithFinanceLeases = [decimal]'393.6'
$revolver = [decimal]'350.0'
$receivablesFacility = [decimal]'400.0'
$revolverLetters = [decimal]'0.4'
$receivablesLetters = [decimal]'112.7'
$settlementInterestReversal = [decimal]'7.2'
$equity2025 = [decimal]'3024.7'
$equitySep2026 = [decimal]'3097.4'
$debt2025 = [decimal]'402.5'
$liquid2025 = [decimal]'243.3'
$classB2024 = [decimal]92221383
$classB2025 = [decimal]91985627
$classB2022 = [decimal]94993144
$buybackShares2023 = [decimal]2505267
$buybackShares2024 = [decimal]1289769
$buybackShares2025 = [decimal]621818
$buybackShares9M26 = [decimal]212208
$equity2024 = [decimal]'2986.9'
$debt2024 = [decimal]'526.8'
$liquid2024 = [decimal]'165.5'
$truckloadRevenue2025 = [decimal]'2470.4'
$truckloadEbit2025 = [decimal]'108.0'
$truckloadRevenuePerWeek2025 = [decimal]3960
$intermodalOrders2025 = [decimal]442740
$intermodalContainers2025 = [decimal]26376
$intermodalEbit2025 = [decimal]'64.7'
$intermodalRevenuePerOrder2025 = [decimal]2430
$cowanConsideration = [decimal]'398.6'
$cowanRealEstate = [decimal]'31.1'
$fy24CowanProFormaSales = [decimal]'5870.0'
$firstFleetConsideration = [decimal]245
$firstFleetStatedRevenueFloor = [decimal]615
$oneMillion = [decimal]1000000

if (([decimal]'1.25' * [decimal]'1.25') - [decimal]'0.5625' -ne [decimal]1) {
    throw 'Known decimal calculation failed.'
}
function Get-TrailingTwelveMonths([decimal[]]$Values) {
    $Values[0] + $Values[8] - $Values[9]
}
function Write-Line([string]$Label, [decimal[]]$Values) {
    $trailing = Get-TrailingTwelveMonths $Values
    "$Label | $trailing | " + ($Values[0..7] -join ' | ')
}
$gross = for ($i = 0; $i -lt $revenue.Count; $i++) { $equipment[$i] + $otherProperty[$i] }
$net = for ($i = 0; $i -lt $revenue.Count; $i++) { $gross[$i] - $propertyProceeds[$i] }
$working = for ($i = 0; $i -lt $revenue.Count; $i++) {
    -($cashReceivables[$i] + $cashOtherAssets[$i] + $cashClaims[$i] + $cashPayables[$i] + $cashOtherLiabilities[$i])
}
$netLease = for ($i = 0; $i -lt $revenue.Count; $i++) { $leaseEquipment[$i] - $offLeaseProceeds[$i] }
"Line | LTM Sep 2026 | FY25 | FY24 | FY23 | FY22 | FY21 | FY20 | FY19 | FY18"
Write-Line 'Revenue' $revenue
Write-Line 'Operating income' $ebit
Write-Line 'Net income' $netIncome
Write-Line 'D&A' $depreciation
Write-Line 'Gross PP&E purchases' $gross
Write-Line 'PP&E sale proceeds' $propertyProceeds
Write-Line 'Net PP&E purchases' $net
Write-Line 'Working capital investment' $working
Write-Line 'SBC' $sbc
Write-Line 'Net acquisition cash out' $cashAcquisitionsNet
Write-Line 'Lease equipment purchases' $leaseEquipment
Write-Line 'Net lease equipment investment' $netLease
Write-Line 'Operating cash flow' $operatingCash
Write-Line 'Gross interest expense' $interest
Write-Line 'Cash buybacks' $buybacks
$trailingEbit = Get-TrailingTwelveMonths $ebit
$trailingInterest = Get-TrailingTwelveMonths $interest
$trailingCashInterest = Get-TrailingTwelveMonths $cashInterest
$avgCapital = (($equity2025 + $debt2025 - $liquid2025) + ($equitySep2026 + $grossDebtWithFinanceLeases - $cash - $marketable)) / [decimal]2
"Class B equivalents (point-in-time proxy, millions) {0:N3}" -f (($classA + $classB + $quarterIncrementalDilution) / $oneMillion)
"Class A voting share, excluding Class B held by family {0:P2}" -f (($classA * [decimal]10) / ($classA * [decimal]10 + $classB))
"Undrawn committed capacity {0:N1}" -f ($revolver + $receivablesFacility - $revolverLetters - $receivablesLetters)
"Cash plus marketable securities plus undrawn committed capacity {0:N1}" -f ($cash + $marketable + $revolver + $receivablesFacility - $revolverLetters - $receivablesLetters)
"Net debt incl. finance leases {0:N1}" -f ($grossDebtWithFinanceLeases - $cash - $marketable)
"EBIT/gross interest reported, reversing only litigation benefit, and cash interest {0:N2}x / {1:N2}x / {2:N2}x" -f ($trailingEbit / $trailingInterest), ($trailingEbit / ($trailingInterest + $settlementInterestReversal)), ($trailingEbit / $trailingCashInterest)
"LTM net invested capital and return at 25% normalized tax (simple book screen) {0:N1}, {1:P2}" -f $avgCapital, ($trailingEbit * [decimal]'0.75' / $avgCapital)
"FY25 book return on average capital at same normalized tax {0:P2}" -f ($ebit[0] * [decimal]'0.75' / ((($equity2024 + $debt2024 - $liquid2024) + ($equity2025 + $debt2025 - $liquid2025)) / [decimal]2))
"FY23 and FY24 per-share buyback execution {0:N2} / {1:N2}" -f ($buybacks[2] * $oneMillion / $buybackShares2023), ($buybacks[1] * $oneMillion / $buybackShares2024)
"FY25 and 9M26 per-share buyback execution {0:N2} / {1:N2}" -f ($buybacks[0] * $oneMillion / $buybackShares2025), ($buybacks[8] * $oneMillion / $buybackShares9M26)
"FY24-end/FY25-end/current basic million shares {0:N3} / {1:N3} / {2:N3}" -f (($classA+$classB2024)/$oneMillion), (($classA+$classB2025)/$oneMillion), (($classA+$classB)/$oneMillion)
"Reduction in basic shares from Dec 2022 {0:P2}" -f ([decimal]1 - ($classA + $classB) / ($classA + $classB2022))
$truckloadProfitPerWeek = $truckloadRevenuePerWeek2025 * $truckloadEbit2025 / $truckloadRevenue2025
$intermodalProfitPerOrder = $intermodalEbit2025 * $oneMillion / $intermodalOrders2025
"FY25 Truckload profit and operating cost per truck-week {0:N0} / {1:N0}" -f $truckloadProfitPerWeek, ($truckloadRevenuePerWeek2025-$truckloadProfitPerWeek)
"FY25 Intermodal profit and operating cost per order and orders per period-end box {0:N0} / {1:N0} / {2:N1}" -f $intermodalProfitPerOrder, ($intermodalRevenuePerOrder2025-$intermodalProfitPerOrder), ($intermodalOrders2025/$intermodalContainers2025)
"Cowan consideration plus real estate {0:N1}; FY24 pro forma revenue increment {1:N1}; spend / increment {2:N2}x" -f ($cowanConsideration+$cowanRealEstate), ($fy24CowanProFormaSales-$revenue[1]), (($cowanConsideration+$cowanRealEstate)/($fy24CowanProFormaSales-$revenue[1]))
"FirstFleet consideration / stated revenue floor, excluding separate real estate, {0:N2}x" -f ($firstFleetConsideration/$firstFleetStatedRevenueFloor)
$margins = for ($i = 0; $i -lt 8; $i++) { $ebit[$i] / $revenue[$i] }
"Operating margins FY25..FY18 {0}" -f (($margins | ForEach-Object { '{0:P2}' -f $_ }) -join ' / ')
"Simple annual cycle averages FY22-25 and FY18-20 {0:P2} / {1:P2}" -f (($margins[0] + $margins[1] + $margins[2] + $margins[3]) / [decimal]4), (($margins[5] + $margins[6] + $margins[7]) / [decimal]3)

