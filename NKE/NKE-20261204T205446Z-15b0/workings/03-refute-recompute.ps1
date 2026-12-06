param(
    [ValidateRange(0,2)][int]$Through = 2,
    [decimal]$RateChange = 0,
    [switch]$NoNewBorrowing,
    [switch]$HoldRatios,
    [switch]$PassThru
)
$ErrorActionPreference = 'Stop'
# Source inputs are USD millions unless stated. Segment order NA, EMEA, China, APLA, Converse, GBD, Corporate.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$g = [decimal]0.03
$nominal = [decimal]1
$shares = ([decimal]281387752 + 1203921077) / 1000000 + ([decimal]1484.2 - [decimal]1483.6)
$august = @{
    Cash=6903; Investments=1465; Trade=5242; Inventory=7846; Prepaid=2217
    PPE=4887; ROU=2947; GoodwillAndIntangibles=499; OtherAssets=5788
    CurrentDebt=2000; LongDebt=5893; TradePayable=3420; Accrued=5338
    CurrentLease=473; LongLease=2706; TaxPayable=178; OtherLiabilities=2566; Equity=15220
}
$minimumCash = [decimal]2500
$octDividend = [decimal]613
$janDividend = [decimal]609
$novMaturity = [decimal]1000
$revenues26 = @(20511,12572,5847,6243,1174,49,2)
$filedProducts = @(@(13317,6075,1119),@(7643,4210,719),@(4188,1535,124),@(4377,1629,237),@(1013,48,21))
$filedChannels = @(@(11958,8553),@(8461,4111),@(3255,2592),@(3779,2464),@(605,477))
$converseOther26 = [decimal]92
$originalFootwear = @(0.668,0.619,0.716,0.659,0.93)
$originalApparel = @(0.285,0.337,0.263,0.305,0.05)
$originalWholesale = @(0.604,0.634,0.557,0.618,0.63)
$brandDemand26 = @(1730,1286,455,416,95)
$localOverhead26 = @(2259,1555,993,828,402)
$openingMargins = @(0.437,0.404,0.425,0.410,0.382)
$fy27 = @(19600,11650,4620,5740,990,50,36)
$fy28 = @{
    A=@(20300,11700,4500,5900,950,50,0)
    B=@(19750,11500,4050,5800,930,50,0)
    C=@(18200,10850,3920,5630,910,40,0)
    D=@(19650,11500,3750,5800,930,50,0)
}
$fiscal25Revenue = [decimal]46309
$fiscal26Revenue = [decimal]46398
$fiscal26NetIncome = [decimal]3108
$aug26Revenue = [decimal]11213
$aug25Revenue = [decimal]11720
$aug26NetIncome = [decimal]712
$aug25NetIncome = [decimal]727
$fiscal26H1Revenue = [decimal]24147
$fiscal27RemainingShare = [decimal]0.48
$fiscal28ElapsedShare = [decimal]0.52
$regionalNames = @('NA','EMEA','China','APLA','Converse','Global','Corporate')
$unitDeltaByProduct = @(0.002,0,-0.008)
$priceDeltaByProduct = @(0.002,0,-0.002)
$unitDeltaByChannel = @(0.007,-0.008)
$pacePayments = @(300,220,200,160,120,0,0,0,0,0)
$paceCompletion = @(0.10,0.18,0.35,0.68,0.88,1,1,1,1,1)
$marginRecovery = @(0,0.12,0.32,0.56,0.76,0.90,0.90,1,0.97,0.94)
$taxStep = @(0,0,0,0,0.25,0.60,1,1,1,1)
$interestCurve = @(0.031,0.034,0.034,0.037,0.040,0.040,0.041,0.041,0.042,0.042)
$cashTaxBenefits = @(35,35,31,25,20,15,10,5,0,0)
$cases = [ordered]@{
    A=@{
        Name='Broad Renewal'; P=[decimal]0.35; Size=@(53000,67000)
        West=@(0.015,0.037,0.049,0.049,0.033,0.037,0.029,0.029,0.019)
        China=@(0.010,0.095,0.120,0.115,0.075,0.072,0.062,0.050,0.030)
        APLA=@(0.035,0.046,0.046,0.043,0.038,0.040,0.038,0.030,0.022)
        Converse=@(-0.035,0.01,0.025,0.04,0.025,0.02,0.02,0.02,0.017)
        Price=@(0.007,0.014,0.018,0.018,0.018,0.017,0.017,0.017,0.017)
        GM=@(0.033,0.032,0.048,0.034,0.035); Pace=1150; R=0.145; Capex=0.019; DA=0.0165
        DD=39; ID=106; PD=56; Levy=0; Tax=0.235; Marketing=1; Overhead=0.97; Spread=0
    }
    B=@{
        Name='Western Repair'; P=[decimal]0.45; Size=@(47000,55000)
        West=@(0.006,0.025,0.039,0.040,0.027,0.024,0.026,0.021,0.017)
        China=@(-0.14,-0.085,-0.027,-0.025,0.005,0.005,0.009,0.009,0.010)
        APLA=@(0.033,0.040,0.047,0.047,0.036,0.037,0.033,0.030,0.021)
        Converse=@(-0.040,0.005,0.020,0.035,0.020,0.018,0.019,0.017,0.015)
        Price=@(0.003,0.010,0.014,0.016,0.017,0.016,0.016,0.016,0.016)
        GM=@(0.029,0.024,-0.008,0.028,0.020); Pace=925; R=0.13; Capex=0.0175; DA=0.016
        DD=40; ID=108; PD=55; Levy=0; Tax=0.24; Marketing=1; Overhead=0.97; Spread=0
    }
    C=@{
        Name='Shelf Displacement'; P=[decimal]0.15; Size=@(36000,40000)
        West=@(-0.076,-0.043,-0.027,-0.005,0.011,0.015,0.019,0.017,0.013)
        China=@(-0.24,-0.18,-0.10,-0.045,-0.015,0.00,0.012,0.014,0.015)
        APLA=@(-0.007,0.020,0.025,0.032,0.037,0.035,0.035,0.032,0.023)
        Converse=@(-0.060,-0.02,0.00,0.017,0.017,0.019,0.020,0.018,0.013)
        Price=@(-0.020,-0.014,-0.004,0.006,0.012,0.013,0.014,0.014,0.014)
        GM=@(-0.004,-0.006,-0.022,0.015,0); Pace=625; R=0; Capex=0.016; DA=0.016
        DD=43; ID=120; PD=51; Levy=0.006; Tax=0.25; Marketing=0.965; Overhead=0.94; Spread=0.004
    }
    D=@{
        Name='China Exclusion'; P=[decimal]0.04; Size=@(43000,50000)
        West=@(0.001,0.020,0.037,0.039,0.024,0.021,0.020,0.019,0.015)
        China=@(-0.75,-0.90,-0.60,-0.35,0,0,0,0,0)
        APLA=@(0.025,0.037,0.044,0.044,0.039,0.037,0.033,0.030,0.020)
        Converse=@(-0.040,0.005,0.020,0.032,0.020,0.018,0.018,0.016,0.015)
        Price=@(0.002,0.008,0.013,0.015,0.016,0.016,0.016,0.016,0.016)
        GM=@(0.026,0.022,-0.06,0.024,0.016); Pace=850; R=0.125; Capex=0.0178; DA=0.016
        DD=41; ID=109; PD=54; Levy=0.002; Tax=0.245; Marketing=0.99; Overhead=0.97; Spread=0.002
    }
}
$distressedAssets = @(600,2400,2400,2000,1800)
$distressedClaims = @(850,8200,5400,1500)
$distressedProbability = [decimal]0.01

function Sum-Decimal($numbers) {
    $total = [decimal]0
    foreach ($number in $numbers) { $total += [decimal]$number }
    return $total
}

if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne 100) { throw 'Decimal check failed' }

$rate = $treasury + $erp + $RateChange
$liquid = [decimal]$august.Cash + $august.Investments
$fundedDebt = [decimal]$august.CurrentDebt + $august.LongDebt
$invested = $fundedDebt + $august.Equity - ($liquid - $minimumCash)
$L = $fundedDebt / $invested
$newDebtShare = $L
if ($NoNewBorrowing) { $newDebtShare = [decimal]0 }
$surplus = $liquid - $minimumCash - $novMaturity - $octDividend - $janDividend
$openingDebt = $fundedDebt - $novMaturity
$startingWC = $minimumCash + $august.Trade + $august.Inventory + $august.Prepaid - $august.TradePayable - ($august.Accrued - $octDividend)
$leaseDifference = [decimal]$august.ROU - $august.CurrentLease - $august.LongLease
$longAssets = [decimal]$august.GoodwillAndIntangibles + $august.OtherAssets
$longLiabilities = [decimal]$august.OtherLiabilities + $august.TaxPayable

$details = New-Object 'System.Collections.Generic.List[object]'
$segments = New-Object 'System.Collections.Generic.List[object]'
$summaries = New-Object 'System.Collections.Generic.List[object]'
foreach ($id in $cases.Keys) {
    $d = $cases[$id]
    $p1 = @(
        for ($s=0; $s -lt 7; $s++) {
            [decimal]$fy27[$s] * $fiscal27RemainingShare + [decimal]$fy28[$id][$s] * $fiscal28ElapsedShare
        }
    )
    # Roll revenue per cell directly. The initial price level cancels with its opening unit index.
    $cells = @(
        for ($s=0; $s -lt 5; $s++) {
            $wholesaleShare = [decimal]$originalWholesale[$s]
            $productShares = @([decimal]$originalFootwear[$s], [decimal]$originalApparel[$s], (1 - [decimal]$originalFootwear[$s] - [decimal]$originalApparel[$s]))
            $otherShare = [decimal]0
            if ($Through -ge 1) {
                $productTotal = Sum-Decimal $filedProducts[$s]
                $productShares = @($filedProducts[$s] | ForEach-Object { [decimal]$_ / $productTotal })
                $wholesaleShare = [decimal]$filedChannels[$s][0] / (Sum-Decimal $filedChannels[$s])
                if ($s -eq 4) { $otherShare = $converseOther26 / [decimal]$revenues26[4] }
            }
            for ($p=0; $p -lt 3; $p++) {
                for ($c=0; $c -lt 2; $c++) {
                    $channelShare = @($wholesaleShare, (1-$wholesaleShare))[$c]
                    [pscustomobject]@{ S=$s; Product=$p; Channel=$c; BaseWholesale=$wholesaleShare; RunRate=$p1[$s]*(1-$otherShare)*$productShares[$p]*$channelShare }
                }
            }
            if ($otherShare -gt 0) {
                [pscustomobject]@{ S=$s; Product=-1; Channel=-1; BaseWholesale=$wholesaleShare; RunRate=$p1[$s]*$otherShare }
            }
        }
    )
    $previousWC = $startingWC
    $bookDebt = $openingDebt
    $ppe = [decimal]$august.PPE
    $ownerEquity = $startingWC + $ppe + $leaseDifference + $longAssets - $longLiabilities - $bookDebt
    $factor = $nominal
    $pvExplicit = [decimal]0
    $beforeFade = $null
    $lastSales = [decimal]0
    $lastOpIncome = [decimal]0

    for ($year=1; $year -le 10; $year++) {
        $i = $year-1
        if ($year -gt 1) {
            $j = $year-2
            $rates = @([decimal]$d.West[$j], ([decimal]$d.West[$j]-[decimal]0.004), [decimal]$d.China[$j], [decimal]$d.APLA[$j], [decimal]$d.Converse[$j])
            if ($year -le 5) {
                $rates[0] -= [decimal]0.004
                $rates[1] -= [decimal]0.004
            }
            foreach ($cell in $cells) {
                $units = $rates[$cell.S]
                $price = [decimal]$d.Price[$j]
                if ($cell.Product -ge 0) {
                    $units += [decimal]$unitDeltaByProduct[$cell.Product]
                    $channelPremium = [decimal]$unitDeltaByChannel[$cell.Channel]
                    if ($year -ge 6) { $channelPremium /= 2 }
                    $units += $channelPremium
                    $price += [decimal]$priceDeltaByProduct[$cell.Product]
                }
                if ($cell.S -eq 2 -and $id -in @('B','C')) { $price -= [decimal]0.006 }
                $cell.RunRate *= ($nominal+$units)*($nominal+$price)
            }
        }
        $globalSales = $p1[5] * (1 + [decimal]0.018*$i)
        $corporateSales = $p1[6] * (1 - [decimal]$i/9)
        $trend = Sum-Decimal ($cells.RunRate)
        $periodFactor = [decimal]1
        if ($year -eq 7) { $periodFactor = ($lastSales*[decimal]0.939 - $globalSales - $corporateSales)/$trend }
        if ($year -eq 8) { $periodFactor = [decimal]0.965 }
        $sales = $trend*$periodFactor + $globalSales + $corporateSales
        $scale = $sales/42686
        $inflator = 1 + [decimal]0.019 * $i
        $fade = [decimal]$marginRecovery[$i]
        $pace = [decimal]$d.Pace * [decimal]$paceCompletion[$i]
        $provision = [decimal]0
        if ($year -eq 7) { $provision = [decimal]0.0172 }
        if ($year -eq 8) { $provision = [decimal]0.004 }

        $tradingGross = [decimal]0
        $tradingDemand = [decimal]0
        $tradingOverhead = [decimal]0
        for ($s=0; $s -lt 5; $s++) {
            $regionCells = @($cells | Where-Object S -eq $s)
            $regionRunRate = Sum-Decimal ($regionCells.RunRate)
            $licensedRunRate = Sum-Decimal (($regionCells | Where-Object Channel -eq -1).RunRate)
            $wholesaleRunRate = Sum-Decimal (($regionCells | Where-Object Channel -eq 0).RunRate)
            $regionSales = $regionRunRate*$periodFactor
            $margin = [decimal]$openingMargins[$s] + ([decimal]$d.GM[$s]-[decimal]$d.Levy)*$fade - $provision
            $channelChange = $regionCells[0].BaseWholesale - $wholesaleRunRate/($regionRunRate-$licensedRunRate)
            $margin += $channelChange * [decimal]0.075
            $gross = $regionSales*$margin + $pace/2 * $regionSales/($sales-$globalSales-$corporateSales)
            $marketing = $regionSales*[decimal]$brandDemand26[$s]/[decimal]$revenues26[$s]*[decimal]$d.Marketing
            $fixed = [decimal]$localOverhead26[$s]*[decimal]0.48*$inflator*[decimal]$d.Overhead
            if ($s -eq 2 -and $id -eq 'C') { $fixed *= 1-[decimal]0.4*$fade }
            if ($s -eq 2 -and $id -eq 'D') {
                $retained = $regionSales/$p1[$s]+[decimal]0.10*(1-$fade)
                $fixed *= [math]::Max([decimal]0.015,[math]::Min([decimal]1,$retained))
            }
            $overhead = $fixed + $regionSales*[decimal]$localOverhead26[$s]/[decimal]$revenues26[$s]*[decimal]0.52
            $tradingGross += $gross
            $tradingDemand += $marketing
            $tradingOverhead += $overhead
            $segments.Add([pscustomobject]@{
                ID=$id; Period=$year; Segment=$regionalNames[$s]; Sales=$regionSales
                Wholesale=$wholesaleRunRate*$periodFactor; Direct=($regionRunRate-$wholesaleRunRate-$licensedRunRate)*$periodFactor
                Other=$licensedRunRate*$periodFactor; Gross=$gross; Demand=$marketing; Overhead=$overhead; Operating=$gross-$marketing-$overhead
            })
        }
        $globalGross = $globalSales-[decimal]600*$inflator*([decimal]0.75+[decimal]0.25*$scale)
        $globalDemand = [decimal]763*([decimal]0.62*$inflator+[decimal]0.38*$scale)
        $globalOverhead = [decimal]3070*([decimal]0.68*$inflator+[decimal]0.32*$scale)-$pace/2*[decimal]0.57
        $corporateDemand = [decimal]9*$scale
        $corporateOverhead = [decimal]1930*([decimal]0.77*$inflator+[decimal]0.23*$scale)-$pace/2*[decimal]0.43
        $segments.Add([pscustomobject]@{ ID=$id; Period=$year; Segment='Global'; Sales=$globalSales; Wholesale=0; Direct=0; Other=$globalSales; Gross=$globalGross; Demand=$globalDemand; Overhead=$globalOverhead; Operating=$globalGross-$globalDemand-$globalOverhead })
        $segments.Add([pscustomobject]@{ ID=$id; Period=$year; Segment='Corporate'; Sales=$corporateSales; Wholesale=0; Direct=0; Other=$corporateSales; Gross=$corporateSales; Demand=$corporateDemand; Overhead=$corporateOverhead; Operating=$corporateSales-$corporateDemand-$corporateOverhead })
        $grossProfit = $tradingGross + $globalGross + $corporateSales
        $demand = $tradingDemand + $globalDemand + $corporateDemand
        $overhead = $tradingOverhead + $globalOverhead + $corporateOverhead
        $opIncome = $grossProfit - $demand - $overhead
        $cogs = $sales - $grossProfit
        $capexRatio = [decimal]$d.Capex
        $daRatio = [decimal]$d.DA
        if ($year -lt 5) { $capexRatio += [decimal]0.0015 * (5-$year)/4 }
        if ($id -eq 'D' -and $year -in @(2,3,4)) { $capexRatio += [decimal]0.003 }
        $inventoryDays = $d.ID
        if ($year -le 3) { $inventoryDays += 3*(4-$year) }
        if ($year -eq 7) { $inventoryDays += 13 }
        if ($year -eq 8) { $inventoryDays += 5 }
        $workCash = $minimumCash*$scale
        $tradeReceivables = $sales*$d.DD/365
        $stock = $cogs*$inventoryDays/365
        $prepaids = $sales*[decimal]0.046
        $tradePayable = $cogs*$d.PD/365
        $otherAccruals = $sales*[decimal]0.105
        $currentAssets = $workCash+$tradeReceivables+$stock+$prepaids
        $currentOperationsLiabilities = $tradePayable+$otherAccruals
        $working = $currentAssets-$currentOperationsLiabilities
        if ($year -eq 8) {
            $beforeFade = @(($opIncome/$sales), $capexRatio, $daRatio, ($working/$sales))
        }
        if ($HoldRatios -and $year -gt 8) {
            $opIncome = $sales*$beforeFade[0]
            $capexRatio = $beforeFade[1]
            $daRatio = $beforeFade[2]
            $currentAssets += $sales*$beforeFade[3] - $working
            $working = $sales*$beforeFade[3]
        }
        $capex = $sales*$capexRatio
        $da = $sales*$daRatio
        $workingAdded = $working-$previousWC
        $investedThisYear = $capex-$da+$workingAdded
        $financed = $investedThisYear*$newDebtShare
        $interestRate = [decimal]$interestCurve[$i]+[decimal]$d.Spread
        $interest = $bookDebt*$interestRate
        $pretaxExCharges = $opIncome - $interest
        $tax = [decimal]0.213+([decimal]$d.Tax-[decimal]0.213)*[decimal]$taxStep[$i]
        $pacePaid = [decimal]$pacePayments[$i]
        $exitPaid = [decimal]0
        if ($id -eq 'D' -and $year -eq 2) { $exitPaid = [decimal]422.5 }
        if ($id -eq 'D' -and $year -eq 3) { $exitPaid = [decimal]227.5 }
        $taxBeforePace = [math]::Max([decimal]0,$pretaxExCharges*$tax-[decimal]$cashTaxBenefits[$i])
        $netIncome = $pretaxExCharges - $taxBeforePace - $pacePaid*(1-$tax) - $exitPaid
        $cashTax = $taxBeforePace - $pacePaid*$tax
        if ($Through -ge 2) {
            $cashTax = [math]::Max([decimal]0,($pretaxExCharges-$pacePaid)*$tax-[decimal]$cashTaxBenefits[$i])
            $netIncome = $pretaxExCharges-$pacePaid-$exitPaid-$cashTax
        }
        $ownerFlow = $netIncome + $da-$capex-$workingAdded+$financed
        $factor *= 1+$rate
        $pv = $ownerFlow/$factor
        $pvExplicit += $pv
        $bookDebt += $financed
        $ppe += $capex-$da
        $ownerEquity += $netIncome-$ownerFlow
        $rou = [decimal]$august.ROU*$scale
        $assets = $currentAssets+$ppe+$rou+$longAssets
        $operatingClaims = $currentOperationsLiabilities+($rou-$leaseDifference)+$longLiabilities
        $balance = $assets-$operatingClaims-$bookDebt-$ownerEquity
        if ([decimal]::Round($balance,6) -ne 0) { throw "Operating balance does not balance in $id period $year" }

        $growth = $null
        $incrementalMargin = $null
        if ($year -gt 1) {
            $growth = $sales/$lastSales-1
            if ($sales -ne $lastSales) { $incrementalMargin = ($opIncome-$lastOpIncome)/($sales-$lastSales) }
        }
        $entry = [pscustomobject]@{
            ID=$id; Period=$year; Revenue=$sales; Growth=$growth; Gross=$grossProfit; Demand=$demand; Overhead=$overhead
            EBIT=$opIncome; Margin=$opIncome/$sales; IncrementalMargin=$incrementalMargin
            Interest=$interest; Pace=$pacePaid; Exit=$exitPaid; NormalTax=$taxBeforePace; ActualTax=$cashTax; NI=$netIncome
            Capex=$capex; DA=$da; DeltaWC=$workingAdded; NetInvestment=$investedThisYear; NewDebt=$financed; CF=$ownerFlow; PV=$pv
            WC=$working; PPE=$ppe; Assets=$assets; OpLiabilities=$operatingClaims; Debt=$bookDebt; BookEquity=$ownerEquity; Balance=$balance
        }
        $details.Add($entry)
        $lastSales = $sales
        $lastOpIncome = $opIncome
        $previousWC = $working
        if ($year -eq 1) { $first = $entry }
        if ($year -eq 5) { $fifth = $entry }
    }
    $terminalR = [decimal]$d.R
    if ($terminalR -eq 0) { $terminalR=$rate }
    $year11Sales = $lastSales*(1+$g)
    $year11Operating = $lastOpIncome*(1+$g)
    $year11Nopat = $year11Operating*(1-$tax)
    $year11NI = $year11Nopat - $bookDebt*$interestRate*(1-$tax)
    $year11Invest = $year11Nopat*$g/$terminalR
    $year11Borrow = $year11Invest*$newDebtShare
    $year11CF = $year11NI-$year11Invest+$year11Borrow
    $pvTerminal = $year11CF/(($rate-$g)*$factor)
    $unfloored = ($surplus+$pvExplicit+$pvTerminal)/$shares
    $summaries.Add([pscustomobject]@{
        ID=$id; Name=$d.Name; Probability=$d.P; Unfloored=$unfloored; PerShare=[math]::Max([decimal]0,$unfloored)
        P1=$first.Revenue; P5=$fifth.Revenue; P10=$lastSales; P5Gap=$fifth.Revenue/[decimal]$d.Size[0]-1; P10Gap=$lastSales/[decimal]$d.Size[1]-1
        EBIT10=$lastOpIncome; PVAnnual=$pvExplicit; PVTerminal=$pvTerminal; R=$terminalR
        Sales11=$year11Sales; NOPAT11=$year11Nopat; NI11=$year11NI; Invest11=$year11Invest; Borrow11=$year11Borrow; CF11=$year11CF
    })
}

$distressFactor = [decimal]1
1..5 | ForEach-Object { $distressFactor *= 1+$rate }
$deficit = (Sum-Decimal $distressedAssets) - (Sum-Decimal $distressedClaims)
$beforeFloorE = $deficit/$distressFactor/$shares
$summaries.Add([pscustomobject]@{ ID='E'; Name='Debt Restructuring'; Probability=$distressedProbability; Unfloored=$beforeFloorE; PerShare=[math]::Max([decimal]0,$beforeFloorE) })
if ((Sum-Decimal $summaries.Probability)-ne 1) { throw 'Probability check failed' }

$weighted = Sum-Decimal (@($summaries | ForEach-Object { $_.Probability*$_.PerShare }))
$printedWeighted = Sum-Decimal (@($summaries | ForEach-Object { $_.Probability*[decimal]::Round($_.PerShare,2) }))
$result = [pscustomobject]@{
    Through=$Through; Rate=$rate; Shares=$shares; L=$L; Debt=$openingDebt; Surplus=$surplus; Working=$startingWC
    FY25=$fiscal25Revenue; FY26=$fiscal26Revenue; TTMRevenue=$fiscal26Revenue+$aug26Revenue-$aug25Revenue
    TTMNI=$fiscal26NetIncome+$aug26NetIncome-$aug25NetIncome; H2WeightActual=($fiscal26Revenue-$fiscal26H1Revenue)/$fiscal26Revenue
    Weighted=$weighted; WeightedPrinted=[decimal]::Round($printedWeighted,2)
    Summary=$summaries; Detail=$details; Segments=$segments
}
if ($PassThru) { return $result }

foreach ($table in @('Summary','Detail','Segments')) {
    $result.$table | Export-Csv (Join-Path $PSScriptRoot "03-refute-$table-$Through.csv") -NoTypeInformation
}
$result | Select-Object Through,Rate,Shares,L,Debt,Surplus,Working,TTMRevenue,TTMNI,H2WeightActual,Weighted,WeightedPrinted | Format-List
$result.Summary | Format-Table ID,P1,P5,P10,NOPAT11,Invest11,PVAnnual,PVTerminal,PerShare -AutoSize
