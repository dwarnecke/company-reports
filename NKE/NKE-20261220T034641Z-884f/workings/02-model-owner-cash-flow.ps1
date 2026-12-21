param([switch]$WriteSchedules)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$equityPremium = [decimal]0.0462
$terminalGrowth = 0.0325
$shares = 1487.1
$basicSharesForDividend = 1486.8
$dividendAlreadyEx = 0.41
$preferredPrincipal = 0.3
$preferredDividend = 0.03
$cashAndInvestments = 7088.0
$minimumCash = 2000.0
$ringFencedCash = 0.0 # No separately quantified restricted or trapped balance was disclosed.
$cashToRevenue = 0.045
$openingDebt = 6863.0
$openingCommonEquity = 15557.0
$opening = @{
    AR=5902.0; Inventory=7473.0; Prepaid=2451.0; AP=3184.0; Accrual=5516.0
    TaxPayable=205.0; PPE=4744.0; ROU=2803.0; Lease=3026.0
    OtherAssets=6417.0; OtherLiabilities=2527.0
}

# Segment order: North America, EMEA, Greater China, APLA, Converse, Global Brand, Corporate.
# Sources: FY2026 Form 10-K Note 15, FY2026 Q3 8-K, and FY2027 Q2 8-K segment exhibits.
$segmentNames = @('NA','EMEA','China','APLA','Converse','Brand','Corp')
$fy26 = @(20511,12572,5847,6243,1174,49,2)
$fy26H1 = @(10653,6723,2935,3157,666,18,-5)
$fy27H1 = @(10337,6151,2194,3077,481,12,-16)
$fy26Q3 = @(5026,2874,1615,1490,264,7,3)
$fy27H2Growth = @(-.060,-.090,-.230,-.010,-.250,-.250,0)
$fy27CorporateH2 = -4.0
$fy27GuideMargin = 0.06
$fy27H1OperatingIncome = 1708.0
$fy27H2GrossMargin = .397
$fy27H2DemandRatio = .105
$daysIntoDecember = 19.0
$daysQuarter27 = 90.0
$daysQuarter28 = 91.0

# Initial net USD price per equivalent unit, wholesale and direct. Volume is an index proxy.
$wholesalePrice = @(58,56,55,49,34)
$directPrice = @(95,91,85,76,60)
$directSalesH127 = @(4150,1974,1084,1155,168)
$baseDirectShare = @(.397,.317,.495,.369,.350)
$launchGrossBeforePace = @(.416,.404,.440,.411,.405)
$launchLocalDemand = @(.084,.100,.081,.068,.082)
$launchOverhead = @(2030,1430,800,780,320,2890,1760)
$launchCentralDemand = @(720,15)
$launchBrandCogs = 620.0
$launchCorporateCogs = -40.0
$fixedCostInflation = .024
$localVariableOverhead = .60
$brandVariableOverhead = .46
$corpVariableOverhead = .32
$openingInventoryWeights = @(3320,2253,793,964,171,166,-166)
$initialDAWeights = @(145,153,44,54,8,231,112)
$tradeDays = @(76,80,75,83,72)
$inventoryDays = @(104,120,107,112,122)
$payableDays = @(53,59,57,61,50)
$otherCapitalWeights = @(.16,.12,.06,.10,.02,.33,.21)
$depreciationRate = .151
$cycleRevenueFactor = .87
$cyclePriceFactor = .97
$cycleGrossCharge = @(0,0,0,0,0,0,.032,.010,0,0)
$cycleInventoryExtraDays = @(0,0,0,0,0,0,20,8,0,0)
$paceFraction = @(0,.08,.22,.57,.86,1,1,1,1,1)
$paceCash = @(260,160,200,210,120,0,0,0,0,0)
$legalCash = @(0,300,0,0,0,0,0,0,0,0) # Unprovided residual claim scenario, no assumed tax shield.
$fixedContractReserve = 0.0

# Ordered case inputs. Revenue milestones are USD millions. Rates are decimals.
# EarlyTiming sets the fraction of P1-to-P5 unit change reached in P2, P3 and P4.
$cases = [ordered]@{
    A = @{
        Name='Performance Rebuild'; Probability=[decimal]0.45
        H128=@(.005,-.025,-.095,.015,-.080,-.015,.0); Asp1to5=.013; Asp5to10=.018; Dtc10=@(.42,.34,.46,.39,.37)
        P5=@(20800,12400,4900,6900,950,50,0); P10=@(25700,15400,6300,9380,1150,70,0)
        EarlyTiming=@(.03,.25,.59); P6Fraction=.23; P10Growth=@(.036,.037,.04,.044,.032,.04,0)
        FY28StubMargins=@(.414,.105,.237)
        Gross10=@(.441,.429,.448,.429,.435); Demand10=@(.086,.102,.085,.071,.084)
        Overhead10=@(1.04,1.045,1.00,1.05,.98,1.09,1.035); Pace=2000; GrowthSpend=660
        WC=@(.97,.95,1.00); Capex=@(.016,.017,.019,.022,.023,.024,.019,.023,.027,.028); OtherRate=.0020
        Tax=@(.245,.235,.225,.220,.225,.247,.252,.252,.252,.252); TaxUse=@(0,0,10,15,15,0,0,0,0,0)
        DebtRate=@(.039,.043,.045,.047,.049,.05,.051,.052,.053,.054)
    }
    B = @{
        Name='Training Category Breakout'; Probability=[decimal]0.20
        H128=@(.018,-.009,-.080,.025,-.075,.00,.0); Asp1to5=.019; Asp5to10=.024; Dtc10=@(.46,.39,.49,.43,.40)
        P5=@(22900,13700,5200,7110,1020,70,0); P10=@(32700,20200,7700,12000,1320,80,0)
        EarlyTiming=@(.07,.31,.62); P6Fraction=.36; P10Growth=@(.043,.045,.046,.049,.035,.04,0)
        FY28StubMargins=@(.418,.106,.237)
        Gross10=@(.460,.449,.455,.446,.444); Demand10=@(.093,.107,.089,.076,.089)
        Overhead10=@(1.09,1.10,1.03,1.09,1.00,1.17,1.08); Pace=2250; GrowthSpend=1225
        WC=@(.94,1.02,1.00); Capex=@(.018,.020,.023,.027,.030,.032,.025,.031,.034,.034); OtherRate=.0032
        Tax=@(.244,.235,.225,.218,.224,.245,.248,.248,.248,.248); TaxUse=@(0,0,10,15,15,0,0,0,0,0)
        DebtRate=@(.039,.042,.044,.046,.048,.049,.050,.051,.052,.053)
    }
    C = @{
        Name='Lifestyle Premium Erosion'; Probability=[decimal]0.25
        H128=@(-.052,-.070,-.110,-.033,-.160,-.070,0); Asp1to5=-.007; Asp5to10=.011; Dtc10=@(.34,.30,.42,.32,.27)
        P5=@(17800,10900,3800,5900,560,40,0); P10=@(19500,12000,4000,6850,600,50,0)
        EarlyTiming=@(.43,.72,.90); P6Fraction=.20; P10Growth=@(.025,.026,.021,.030,.02,.03,0)
        FY28StubMargins=@(.399,.104,.245)
        Gross10=@(.397,.397,.411,.400,.393); Demand10=@(.077,.092,.075,.063,.066)
        Overhead10=@(.90,.92,.91,.92,.83,.92,.91); Pace=1450; GrowthSpend=315
        WC=@(.99,.96,.96); Capex=@(.014,.013,.014,.016,.018,.020,.016,.020,.023,.025); OtherRate=.0015
        Tax=@(.259,.259,.248,.246,.248,.266,.275,.27,.265,.265); TaxUse=@(0,0,5,5,5,0,0,0,0,0)
        DebtRate=@(.039,.046,.052,.057,.060,.061,.064,.064,.063,.062)
    }
    D = @{
        Name='China Access Break'; Probability=[decimal]0.09
        H128=@(.000,-.025,-.300,.018,-.095,-.030,0); Asp1to5=.010; Asp5to10=.016; Dtc10=@(.42,.35,.58,.39,.34)
        P5=@(20200,12100,2000,6820,830,50,0); P10=@(22900,14300,1600,9260,880,60,0)
        EarlyTiming=@(.25,.54,.78); P6Fraction=.22; P10Growth=@(.032,.036,.0,.041,.025,.04,0)
        FY28StubMargins=@(.404,.105,.244)
        Gross10=@(.430,.424,.392,.429,.420); Demand10=@(.085,.101,.067,.070,.077)
        Overhead10=@(1.03,1.04,.67,1.04,.91,1.04,1.00); Pace=1650; GrowthSpend=510
        WC=@(.98,.97,.99); Capex=@(.015,.014,.017,.020,.021,.022,.018,.022,.026,.027); OtherRate=.0019
        Tax=@(.268,.271,.258,.251,.248,.270,.272,.270,.266,.266); TaxUse=@(0,0,5,5,5,0,0,0,0,0)
        DebtRate=@(.039,.045,.049,.053,.055,.056,.058,.058,.057,.057)
    }
}
$default = @{
    Name='Creditor Restructuring'; Probability=[decimal]0.01; Period=4
    Cash=800.0; Receivables=4500.0; ARRecovery=.73; Inventory=6800.0; InventoryRecovery=.42
    PPE=3800.0; PPERecovery=.45; RecoverableOther=350.0
    LicensedNetSales=19000.0; NetRoyalty=.035; RoyaltyTax=.25; RoyaltyYears=9
    FaceDebt=7000.0; DebtDraw=1700.0; TradeEmployeeTaxClaims=6300.0; LeaseDamageClaims=1450.0
    FeesAndWindDown=900.0
}

function Get-Sum($numbers) { [double](($numbers | Measure-Object -Sum).Sum) }
function Mix($start, $end, $fraction) { $start + ($end - $start) * $fraction }
function Grow-Between($start, $end, $fraction) { $start * [math]::Pow($end / $start, $fraction) }
function Assert-Close($actual, $expected, $description) {
    if ([math]::Abs($actual - $expected) -gt .001) { throw "$description ($actual, expected $expected)" }
}

$discount = [double]($treasury + $equityPremium)
$distributionClaim = $basicSharesForDividend * $dividendAlreadyEx
$excess = $cashAndInvestments - $distributionClaim - $minimumCash - $ringFencedCash
$startingAssets = $minimumCash + $ringFencedCash + $opening.AR + $opening.Inventory + $opening.Prepaid + $opening.PPE + $opening.ROU + $opening.OtherAssets
$startingOpLiabilities = $opening.AP + $opening.Accrual - $distributionClaim + $opening.TaxPayable + $opening.Lease + $opening.OtherLiabilities
$openingOtherLiabilities = $startingOpLiabilities - ($opening.AP + $opening.Accrual - $distributionClaim + $opening.Lease)
$openingCommonEx = $openingCommonEquity - $excess - $preferredPrincipal
$invested = $startingAssets - $startingOpLiabilities
$fundingShare = $openingDebt / $invested
Assert-Close $invested ($openingDebt + $openingCommonEx + $preferredPrincipal) 'Opening capital reconciliation'
$dividendsAndAccrual = $opening.Accrual - $distributionClaim
$openingWC = $minimumCash + $opening.AR + $opening.Inventory + $opening.Prepaid - $opening.AP - $dividendsAndAccrual
$fy27H2 = for ($i=0; $i -lt $segmentNames.Count; $i++) {
    if ($i -eq 6) { $fy27CorporateH2 } else { ($fy26[$i] - $fy26H1[$i]) * (1 + $fy27H2Growth[$i]) }
}
$fy27Total = (Get-Sum $fy27H1) + (Get-Sum $fy27H2)
$fy27H2Ebit = $fy27GuideMargin * $fy27Total - $fy27H1OperatingIncome
$fy27H2OverheadRatio = $fy27H2GrossMargin - $fy27H2DemandRatio - $fy27H2Ebit/(Get-Sum $fy27H2)
$priorCashTaxRates = @((1270/3900),(1226/3885),(1299/6700))
$adjustedFY26CashTax = (1270-268-260)/3900

function New-RevenuePath($case) {
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt $segmentNames.Count; $i++) {
        $h128 = $fy27H1[$i] * (1 + $case.H128[$i])
        $q327 = $fy26Q3[$i] * (1 + $fy27H2Growth[$i])
        $q328 = $q327 * (1 + $case.H128[$i])
        $dec27 = $q327 * $daysIntoDecember / $daysQuarter27
        $dec28 = $q328 * $daysIntoDecember / $daysQuarter28
        $p1 = $fy27H2[$i] - $dec27 + $h128 + $dec28
        $p9 = $case.P10[$i] / (1 + $case.P10Growth[$i])
        if ($i -lt 5) {
            $localShare = Mix ($directSalesH127[$i]/$fy27H1[$i]) $baseDirectShare[$i] .6
            $u1 = $p1*(1-$localShare)/$wholesalePrice[$i] + $p1*$localShare/$directPrice[$i]
            $directUnit1 = $p1*$localShare/$directPrice[$i]/$u1
            $directUnit10 = ($case.Dtc10[$i]/$directPrice[$i]) / (($case.Dtc10[$i]/$directPrice[$i]) + (1-$case.Dtc10[$i])/$wholesalePrice[$i])
            $p5Index = [math]::Pow(1+$case.Asp1to5,4)
            $p10Index = $p5Index * [math]::Pow(1+$case.Asp5to10,5)
            $d5 = Mix $directUnit1 $directUnit10 (4/9)
            $u5 = $case.P5[$i] / (($wholesalePrice[$i]*(1-$d5)+$directPrice[$i]*$d5)*$p5Index)
        }
        $p6 = 0.0
        $p6Index = 0.0
        for ($p=1; $p -le 10; $p++) {
            $directSales = 0.0
            $wholesaleSales = 0.0
            $volumeIndex = 0.0
            $priceIndex = 0.0
            if ($i -lt 5) {
                $t = ($p-1)/9
                $directMix = Mix $directUnit1 $directUnit10 $t
                $index = [math]::Pow(1+$case.Asp1to5,[math]::Min($p-1,4)) * [math]::Pow(1+$case.Asp5to10,[math]::Max(0,$p-5))
                $blend = $wholesalePrice[$i]*(1-$directMix)+$directPrice[$i]*$directMix
                if ($p -eq 1) { $units = $u1 }
                elseif ($p -lt 5) { $units = Grow-Between $u1 $u5 $case.EarlyTiming[$p-2] }
                elseif ($p -eq 5) { $units = $u5 }
                else {
                    $target = switch ($p) {
                        6 { Grow-Between $case.P5[$i] $case.P10[$i] $case.P6Fraction }
                        7 { $p6 * $cycleRevenueFactor }
                        8 { Grow-Between ($p6*$cycleRevenueFactor) $p9 .48 }
                        9 { $p9 }
                        10 { $case.P10[$i] }
                    }
                    if ($p -eq 7) { $index = $p6Index * $cyclePriceFactor }
                    if ($p -eq 8) { $index *= .99 }
                    $units = $target / ($blend * $index)
                }
                $directSales = $units * $directMix * $directPrice[$i] * $index
                $wholesaleSales = $units * (1-$directMix) * $wholesalePrice[$i] * $index
                $revenue = $directSales + $wholesaleSales
                $volumeIndex = 100 * $units / $u1
                $priceIndex = 100 * ($revenue/$units) / ($p1/$u1)
                if ($p -eq 6) { $p6 = $revenue; $p6Index = $index }
            } elseif ($p -le 5) { $revenue = Mix $p1 $case.P5[$i] (($p-1)/4) }
            else { $revenue = Mix $case.P5[$i] $case.P10[$i] (($p-5)/5) }
            $rows.Add([pscustomobject]@{
                Period=$p; Segment=$segmentNames[$i]; Index=$i; Revenue=$revenue
                Wholesale=$wholesaleSales; Direct=$directSales; VolumeIndex=$volumeIndex; ASPIndex=$priceIndex
                P1Fiscal27H2=$fy27H2[$i]; P1RemoveDecember=$dec27; P1Fiscal28H1=$h128; P1AddDecember=$dec28
            })
        }
    }
    $rows
}

function New-OperatingPath($case) {
    $sales = @(New-RevenuePath $case)
    $first = @($sales | Where-Object Period -eq 1)
    $rev1 = Get-Sum $first.Revenue
    $ppetable = for ($i=0; $i -lt 7; $i++) { $opening.PPE * $initialDAWeights[$i] / (Get-Sum $initialDAWeights) }
    $inventoryWeightTotal = Get-Sum $openingInventoryWeights[0..4]
    $rows = [System.Collections.Generic.List[object]]::new()
    $sumrows = [System.Collections.Generic.List[object]]::new()
    for ($p=1; $p -le 10; $p++) {
        $current = @($sales | Where-Object Period -eq $p)
        $rev = Get-Sum $current.Revenue
        $t = [math]::Min(1.0,($p-1)/6)
        $revScale = $rev/$rev1
        $inflation = [math]::Pow(1+$fixedCostInflation,$p-1)
        $pace = $case.Pace*$paceFraction[$p-1]
        $totalCogs = 0.0; $totalDemand = 0.0; $totalOverhead = 0.0; $totalDA = 0.0
        $receivables = 0.0; $inventory = 0.0; $payables = 0.0
        $firstRow = $rows.Count
        for ($i=0; $i -lt 7; $i++) {
            $line = $current[$i]
            $localOther = $rev * $case.OtherRate * $otherCapitalWeights[$i] * $t
            $localCapex = $rev * $case.Capex[$p-1] * (
                .45 * $initialDAWeights[$i]/(Get-Sum $initialDAWeights) + .55*$otherCapitalWeights[$i]
            )
            $localDA = $ppetable[$i] * $depreciationRate
            $ppetable[$i] += $localCapex - $localDA
            $localAR=0.0; $localInventory=0.0; $localAP=0.0
            if ($i -lt 5) {
                $baseGross = Mix $launchGrossBeforePace[$i] $case.Gross10[$i] $t
                $pricePressure = $cycleGrossCharge[$p-1]
                $cogs = $line.Revenue*(1-$baseGross+$pricePressure) - .50*$pace*$line.Revenue/$rev
                $demand = $line.Revenue*(Mix $launchLocalDemand[$i] $case.Demand10[$i] $t)
                $localScale = $line.Revenue/$first[$i].Revenue
                $overhead = $launchOverhead[$i]*($localVariableOverhead*$localScale+(1-$localVariableOverhead)*$inflation)*(Mix 1 $case.Overhead10[$i] $t) - .18*$pace*$line.Revenue/$rev
                $localAR = $line.Wholesale * $tradeDays[$i] * (Mix 1 $case.WC[0] $t)/365
                $localInventory = $cogs * ($inventoryDays[$i]*(Mix 1 $case.WC[1] $t) + $cycleInventoryExtraDays[$p-1])/365
                $localAP = $cogs * $payableDays[$i]*(Mix 1 $case.WC[2] $t)/365
            } elseif ($i -eq 5) {
                $cogs = $launchBrandCogs * (.64*$inflation+.36*$revScale)
                $demand = $launchCentralDemand[0]*(.42*$inflation+.58*$revScale) + .40*$case.GrowthSpend*$t*$revScale
                $overhead = $launchOverhead[$i]*($brandVariableOverhead*$revScale+(1-$brandVariableOverhead)*$inflation)*(Mix 1 $case.Overhead10[$i] $t) - .25*$pace + .60*$case.GrowthSpend*$t*$revScale
                $localInventory = $inventory*(($openingInventoryWeights[5]+$openingInventoryWeights[6])/$inventoryWeightTotal)
            } else {
                $cogs = $launchCorporateCogs*$revScale
                $demand = $launchCentralDemand[1]*$inflation
                $overhead = $launchOverhead[$i]*($corpVariableOverhead*$revScale+(1-$corpVariableOverhead)*$inflation)*(Mix 1 $case.Overhead10[$i] $t) - .07*$pace
            }
            $totalCogs += $cogs; $totalDemand += $demand; $totalOverhead += $overhead; $totalDA += $localDA
            $receivables += $localAR; $inventory += $localInventory; $payables += $localAP
            $rows.Add([pscustomobject]@{
                Period=$p; Segment=$line.Segment; Revenue=$line.Revenue; Wholesale=$line.Wholesale; Direct=$line.Direct
                VolumeIndex=$line.VolumeIndex; ASPIndex=$line.ASPIndex; COGS=$cogs; Demand=$demand; Overhead=$overhead
                EBIT=$line.Revenue-$cogs-$demand-$overhead; AR=$localAR; Inventory=$localInventory; AP=$localAP
                Capex=$localCapex; DA=$localDA; Other=$localOther; PPE=$ppetable[$i]
            })
        }
        if ($p -eq 1) {
            $retainedH2 = (Get-Sum $first.P1Fiscal27H2) - (Get-Sum $first.P1RemoveDecember)
            $fy28Stub = (Get-Sum $first.P1Fiscal28H1) + (Get-Sum $first.P1AddDecember)
            Assert-Close ($retainedH2+$fy28Stub) $rev 'Period-one fiscal-date bridge'
            $cogsTarget = $retainedH2*(1-$fy27H2GrossMargin) + $fy28Stub*(1-$case.FY28StubMargins[0])
            $demandTarget = $retainedH2*$fy27H2DemandRatio + $fy28Stub*$case.FY28StubMargins[1]
            $overheadTarget = $retainedH2*$fy27H2OverheadRatio + $fy28Stub*$case.FY28StubMargins[2]
            $cogsRatio = $cogsTarget/$totalCogs
            $demandRatio = $demandTarget/$totalDemand
            $overheadRatio = $overheadTarget/$totalOverhead
            for ($j=$firstRow; $j -lt $rows.Count; $j++) {
                $segment = $rows[$j]
                $segment.COGS *= $cogsRatio; $segment.Demand *= $demandRatio; $segment.Overhead *= $overheadRatio
                $segment.Inventory *= $cogsRatio; $segment.AP *= $cogsRatio
                $segment.EBIT = $segment.Revenue-$segment.COGS-$segment.Demand-$segment.Overhead
            }
            $totalCogs=$cogsTarget; $totalDemand=$demandTarget; $totalOverhead=$overheadTarget
            $inventory *= $cogsRatio; $payables *= $cogsRatio
        }
        $cash = [math]::Max($minimumCash,$cashToRevenue*$rev)
        $prepaid = .052*$rev
        $accrual = .105*$rev
        $ebit = $rev-$totalCogs-$totalDemand-$totalOverhead
        $sumrows.Add([pscustomobject]@{
            Period=$p; Revenue=$rev; Cogs=$totalCogs; Demand=$totalDemand; Overhead=$totalOverhead; EBIT=$ebit; Margin=$ebit/$rev
            AR=$receivables; Inventory=$inventory; AP=$payables; Cash=$cash; Prepaid=$prepaid; Accrual=$accrual
            Capex=$rev*$case.Capex[$p-1]; DA=$totalDA; Other=$rev*$case.OtherRate*$t
            ROULeaseScale=.55+.45*$revScale; PaceGrossRunRate=$pace; PPE=Get-Sum $ppetable
        })
    }
    @{ Segment=$rows; Consolidated=$sumrows; P1Bridge=$first }
}

function Get-OwnerValue($case, $operating, $rate, $netFundingShare, [bool]$holdPeak) {
    $debt = $openingDebt
    $commonEquity = $openingCommonEx
    $otherAssets = $opening.OtherAssets
    $ppe = $opening.PPE
    $priorWC = $openingWC
    $priorRevenue = 0.0
    $peak = $operating | Sort-Object @{Expression='Margin';Descending=$true}, Period | Select-Object -First 1
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt 10; $i++) {
        $line = $operating[$i]
        $rev = $line.Revenue
        $p = $line.Period
        $driver = $line
        if ($holdPeak -and $p -ge $peak.Period) { $driver = $peak }
        $ratio = $rev/$driver.Revenue
        $cogs = $driver.Cogs*$ratio; $demand = $driver.Demand*$ratio; $overhead = $driver.Overhead*$ratio
        $ebit = $rev-$cogs-$demand-$overhead
        $capex = $driver.Capex*$ratio; $da = $driver.DA*$ratio
        $ar = $driver.AR*$ratio; $inv = $driver.Inventory*$ratio; $prepaid = $driver.Prepaid*$ratio
        $ap = $driver.AP*$ratio; $accrued = $driver.Accrual*$ratio; $cash = $driver.Cash*$ratio
        $wc = $ar+$inv+$prepaid+$cash-$ap-$accrued
        $dWC = $wc-$priorWC
        $other = $line.Other
        $netInvestment = $capex-$da+$dWC+$other
        $netBorrowing = $netFundingShare * $netInvestment
        $interest = $debt*$case.DebtRate[$i]
        $transition = $paceCash[$i]
        if ($case.Name -eq 'Lifestyle Premium Erosion' -and $p -le 3) { $transition += @(30,145,100)[$i] }
        if ($case.Name -eq 'China Access Break' -and $p -le 3) { $transition += @(60,260,145)[$i] }
        $pretax = $ebit-$transition-$interest
        $tax = [math]::Max(0.0,$pretax*$case.Tax[$i]-$case.TaxUse[$i])
        $legal = $legalCash[$i]+$fixedContractReserve
        $incomeBeforeLegalCash = $pretax-$tax-$preferredDividend
        $ni = $incomeBeforeLegalCash-$legal
        $ownerFlow = $ni-$netInvestment+$netBorrowing
        $ppe += $capex-$da
        $otherAssets += $other
        $rou = $opening.ROU*$line.ROULeaseScale
        $lease = $opening.Lease+$rou-$opening.ROU
        $assets = $cash+$ringFencedCash+$ar+$inv+$prepaid+$ppe+$rou+$otherAssets
        $opLiabilities = $ap+$accrued+$lease+$openingOtherLiabilities
        $endDebt = $debt+$netBorrowing
        $commonEquity += $ni-$ownerFlow
        $balance = $assets-$opLiabilities-$endDebt-$commonEquity-$preferredPrincipal
        Assert-Close $balance 0 "Balance sheet check $($case.Name), P$p"
        if (-not $holdPeak) { Assert-Close $ppe $line.PPE 'Consolidated PP&E must match segments' }
        $growth = if ($p -eq 1) { 0.0 } else { $rev/$priorRevenue-1 }
        $rows.Add([pscustomobject]@{
            Period=$p; Year=$valuationDate.AddYears($p).Year; Revenue=$rev; Growth=$growth
            COGS=$cogs; Demand=$demand; Overhead=$overhead; EBIT=$ebit; Margin=$ebit/$rev; Transition=$transition
            TotalOperatingIncome=$ebit-$transition; Interest=$interest; Pretax=$pretax; Tax=$tax; TaxUsed=$case.TaxUse[$i]
            IncomeBeforeLegalCash=$incomeBeforeLegalCash; NI=$ni; Legal=$legal; Capex=$capex; DA=$da; dWC=$dWC; Other=$other; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerFlow=$ownerFlow; OwnerPV=$ownerFlow/[math]::Pow(1+$rate,$p)
            Cash=$cash; AR=$ar; Inventory=$inv; Prepaid=$prepaid; AP=$ap; Accrued=$accrued; WC=$wc; PPE=$ppe
            ROU=$rou; Lease=$lease; OtherAssets=$otherAssets; OtherLiabilities=$openingOtherLiabilities
            OperatingAssets=$assets; OperatingLiabilities=$opLiabilities; Debt=$endDebt; Equity=$commonEquity; Balance=$balance
        })
        $debt = $endDebt; $priorWC = $wc; $priorRevenue = $rev
    }
    $last = $rows[9]
    $nextRevenue = $last.Revenue * (1 + $terminalGrowth)
    $nextEbit = $nextRevenue * $last.Margin
    $nextNopat = $nextEbit * (1-$case.Tax[9])
    $nextInvest = $terminalGrowth/$rate*$nextNopat
    $nextInterest = $debt*$case.DebtRate[9]
    $nextNI = ($nextEbit-$nextInterest)*(1-$case.Tax[9])-$preferredDividend
    $nextDebt = $netFundingShare*$nextInvest
    $nextOCF = $nextNI-$nextInvest+$nextDebt
    $tv = $nextOCF/($rate-$terminalGrowth)
    $tvPV = $tv/[math]::Pow(1+$rate,10)
    $explicitPV = Get-Sum $rows.OwnerPV
    @{
        Rows=$rows; Peak=$peak.Period; Revenue=$nextRevenue; EBIT=$nextEbit; Interest=$nextInterest; NOPAT=$nextNopat
        NI=$nextNI; Investment=$nextInvest; Borrowing=$nextDebt; OCF=$nextOCF; Terminal=$tv; TerminalPV=$tvPV
        ExplicitPV=$explicitPV; CommonValue=$tvPV+$explicitPV+$excess; PerShare=($tvPV+$explicitPV+$excess)/$shares
    }
}

function Get-DefaultValue($rate, [bool]$allowDraw) {
    $d = $default
    $annualRoyalty = $d.LicensedNetSales*$d.NetRoyalty*(1-$d.RoyaltyTax)
    $brand = 0.0
    for ($i=1; $i -le $d.RoyaltyYears; $i++) { $brand += $annualRoyalty/[math]::Pow(1+$rate,$i) }
    $draw = if ($allowDraw) { $d.DebtDraw } else { 0.0 }
    $assets = $d.Cash+$d.Receivables*$d.ARRecovery+$d.Inventory*$d.InventoryRecovery+$d.PPE*$d.PPERecovery+$d.RecoverableOther+$brand
    $claims = $d.FaceDebt+$draw+$d.TradeEmployeeTaxClaims+$d.LeaseDamageClaims+$d.FeesAndWindDown+$preferredPrincipal
    $residual = $assets-$claims
    $pv = $residual/[math]::Pow(1+$rate,$d.Period)
    @{ Assets=$assets; Claims=$claims; Royalty=$annualRoyalty; Brand=$brand; Residual=$residual; UnflooredPerShare=$pv/$shares; PerShare=[math]::Max(0.0,$pv/$shares) }
}

function F($value, $decimals=0) { $value.ToString("N$decimals",[cultureinfo]::InvariantCulture) }

$all = [ordered]@{}
$summary = [System.Collections.Generic.List[object]]::new()
$document = [System.Collections.Generic.List[string]]::new()
$document.Add('# Nike model schedules')
$document.Add('')
$document.Add('USD millions except per share and percent, as of December 19, 2026. Base r ' + (F (100*$discount) 2) + '%, g ' + (F (100*$terminalGrowth) 2) + '%, L ' + (F (100*$fundingShare) 4) + '%, excess ' + (F $excess 3) + ', shares ' + (F $shares 1) + '.')
$document.Add('')
foreach ($entry in $cases.GetEnumerator()) {
    $id = $entry.Key; $case = $entry.Value
    $ops = New-OperatingPath $case
    $base = Get-OwnerValue $case $ops.Consolidated $discount $fundingShare $false
    $down = Get-OwnerValue $case $ops.Consolidated ($discount-.01) $fundingShare $false
    $up = Get-OwnerValue $case $ops.Consolidated ($discount+.01) $fundingShare $false
    $no = Get-OwnerValue $case $ops.Consolidated $discount 0 $false
    $peak = Get-OwnerValue $case $ops.Consolidated $discount $fundingShare $true
    foreach ($index in @(4,9)) { Assert-Close $base.Rows[$index].Revenue (Get-Sum $(if ($index -eq 4) { $case.P5 } else { $case.P10 })) "Revenue milestone $id" }
    if ([math]::Abs($base.Rows[9].Growth-$terminalGrowth) -gt .02) { throw "Terminal growth convergence $id" }
    $all[$id] = @{ Case=$case; Ops=$ops; Base=$base; Down=$down; Up=$up; NoNew=$no; Peak=$peak }
    $summary.Add([pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Value=$base.PerShare
        LowerR=$down.PerShare; HigherR=$up.PerShare; NoNewBorrowing=$no.PerShare; PeakValue=$peak.PerShare
        P1=$base.Rows[0].Revenue; P5=$base.Rows[4].Revenue; P10=$base.Rows[9].Revenue; P10Margin=$base.Rows[9].Margin; Peak=$base.Peak
    })
    $document.Add("## $id. $($case.Name)")
    $document.Add('')
    $document.Add('| P | Revenue | COGS | Demand | Overhead | EBIT | Transition | Interest | Tax | NI | Capex | D&A | Change in WC | Other | Net borrowing | Legal | Owner cash | PV |')
    $document.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($x in $base.Rows) {
        $vals = @($x.Period,$x.Revenue,$x.COGS,$x.Demand,$x.Overhead,$x.EBIT,$x.Transition,$x.Interest,$x.Tax,$x.NI,$x.Capex,$x.DA,$x.dWC,$x.Other,$x.NetBorrowing,$x.Legal,$x.OwnerFlow,$x.OwnerPV)
        $document.Add('| ' + (($vals | ForEach-Object { F $_ }) -join ' | ') + ' |')
    }
    $document.Add('')
    $document.Add('| P | Operating cash | AR | Inventory | Prepaid | AP | Accrued | Net WC | PP&E | Operating assets | Operating liabilities | Debt | Common equity | Check |')
    $document.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($x in $base.Rows) {
        $vals = @($x.Period,$x.Cash,$x.AR,$x.Inventory,$x.Prepaid,$x.AP,$x.Accrued,$x.WC,$x.PPE,$x.OperatingAssets,$x.OperatingLiabilities,$x.Debt,$x.Equity,$x.Balance)
        $document.Add('| ' + (($vals | ForEach-Object { F $_ }) -join ' | ') + ' |')
    }
    $document.Add('')
    $document.Add('Terminal revenue ' + (F $base.Revenue) + ', EBIT ' + (F $base.EBIT) + ', NOPAT ' + (F $base.NOPAT) + ', interest ' + (F $base.Interest) + ', NI ' + (F $base.NI) + ', net investment ' + (F $base.Investment) + ', net borrowing ' + (F $base.Borrowing) + ', owner cash flow ' + (F $base.OCF) + ', terminal value before discounting ' + (F $base.Terminal) + ', terminal PV ' + (F $base.TerminalPV) + ', explicit PV ' + (F $base.ExplicitPV) + ', common equity PV ' + (F $base.CommonValue) + ', and per share $' + (F $base.PerShare 2) + '.')
    $document.Add('')
    if ($WriteSchedules) {
        $ops.Segment | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-segments.csv") -NoTypeInformation -Encoding UTF8
        $ops.P1Bridge | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-period1.csv") -NoTypeInformation -Encoding UTF8
        $base.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-cash-and-balance.csv") -NoTypeInformation -Encoding UTF8
    }
}
$resolution = Get-DefaultValue $discount $true
$defaultDown = Get-DefaultValue ($discount-.01) $true
$defaultUp = Get-DefaultValue ($discount+.01) $true
$defaultNo = Get-DefaultValue $discount $false
$summary.Add([pscustomobject]@{
    ID='E'; Name=$default.Name; Probability=$default.Probability; Value=$resolution.PerShare
    LowerR=$defaultDown.PerShare; HigherR=$defaultUp.PerShare; NoNewBorrowing=$defaultNo.PerShare; PeakValue=$resolution.PerShare
})
$probTotal = [decimal]0
$weighted = 0.0
foreach ($row in $summary) { $probTotal += $row.Probability; $weighted += $row.Probability*$row.Value }
if ($probTotal -ne 1) { throw "Probabilities must sum to 1 (got $probTotal from $($summary.Probability -join ', '))." }
$document.Add('## E. Creditor Restructuring')
$document.Add('')
$document.Add('Net after-tax annual brand rent ' + (F $resolution.Royalty 1) + ', brand PV at default ' + (F $resolution.Brand 1) + ', realizable assets ' + (F $resolution.Assets 1) + ', claims and costs ' + (F $resolution.Claims 1) + ', residual at default ' + (F $resolution.Residual 1) + ', unfloored PV per share $' + (F $resolution.UnflooredPerShare 2) + ', and floored equity PV per share $' + (F $resolution.PerShare 2) + '.')
$document.Add('')
$document.Add('| ID | Probability | Value/share | Discount -100 bp | Discount +100 bp | No incremental borrowing | Held peak ratios |')
$document.Add('|---|---:|---:|---:|---:|---:|---:|')
foreach ($s in $summary) {
    $document.Add('| '+$s.ID+' | '+(F $s.Probability 2)+' | '+(F $s.Value 2)+' | '+(F $s.LowerR 2)+' | '+(F $s.HigherR 2)+' | '+(F $s.NoNewBorrowing 2)+' | '+(F $s.PeakValue 2)+' |')
}
$document.Add('')
$document.Add('Probability-weighted value per share $'+(F $weighted 2)+'.')
if ($WriteSchedules) { Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Value $document -Encoding UTF8 }

[pscustomobject]@{
    Date=$valuationDate.ToString('yyyy-MM-dd'); Treasury=$treasury; ERP=$equityPremium; Discount=[decimal]($treasury+$equityPremium)
    G=$terminalGrowth; Shares=$shares; ExDividendClaim=$distributionClaim; OpeningInvestedCapital=$invested
    Excess=$excess; L=$fundingShare; FY27Revenue=$fy27Total; FY27H2Revenue=Get-Sum $fy27H2
    FY27H2UnderlyingEBIT=$fy27H2Ebit; FY27H2UnderlyingMargin=$fy27H2Ebit/(Get-Sum $fy27H2)
    PriorCashTaxRates=$priorCashTaxRates -join ', '; AdjustedFY26CashTax=$adjustedFY26CashTax
    WeightedPerShare=$weighted
} | Format-List
$summary | Format-Table ID,Name,Probability,Value,LowerR,HigherR,NoNewBorrowing,PeakValue,P1,P5,P10,P10Margin,Peak -AutoSize
foreach ($entry in $all.GetEnumerator()) {
    $b=$entry.Value.Base
    [pscustomobject]@{ID=$entry.Key; ExplicitPV=$b.ExplicitPV; TerminalPV=$b.TerminalPV; TerminalFlow=$b.OCF; TerminalNOPAT=$b.NOPAT; NetTerminalInvestment=$b.Investment; Value=$b.CommonValue}
}
$resolution
