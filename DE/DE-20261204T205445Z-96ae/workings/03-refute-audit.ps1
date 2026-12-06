[CmdletBinding()]
param([ValidateSet('Legacy','Portfolio','Corrected')][string]$Run='Corrected',[switch]$Export)

$ErrorActionPreference = 'Stop'

# Filed FY26 November 1 balances, external net sales, and the model's separate driver inputs.
# USD billions. No model functions or forecast schedules are used to generate these cash flows.
$rf = [decimal]0.0508
$premium = [decimal]0.0462
$longGrowth = [decimal]0.026
$shareCount = [decimal]0.2706
$weight = [ordered]@{ A=[decimal]0.65; B=[decimal]0.25; C=[decimal]0.08; D=[decimal]0.02 }
$netSales = @(15.682,11.739,13.871)
$earlySales = @(3.163,2.168,2.670)
$bookGroupEquity = [decimal]28.255
$industrialGross = [decimal]9.316
$assetMatchedIndustrial = [decimal]0.001
$captiveDebt0 = [decimal]51.901
$captiveEquity0 = [decimal]7.077
$receivableAndLease0 = [decimal]43.573+[decimal]5.668+[decimal]7.517
$netLeases0 = [decimal]7.517
$cashAndEquivalents = [decimal]5.180
$liquidSecurities = [decimal]0.153
$reserve = [decimal]3.000
$workingCap0 = [decimal]7.566+[decimal]1.641-[decimal]4.250
$productive0 = [decimal]8.130+[decimal]0.470+[decimal]0.890
$bookDividend = [decimal]1.62*[decimal]0.269625412
$stubOwner = [decimal]-0.210
$stubWC = [decimal]0.550
$daysWeight = [decimal]33/91
$incomingDaysWeight = $daysWeight
if ($Run -ne 'Legacy') {
    # FY26 exhibit 99.1, supplemental balance sheet, Financial Services column.
    $receivableAndLease0 = [decimal]43.451+[decimal]5.667+[decimal]7.441
    $netLeases0 = [decimal]7.441
}
if ($Run -eq 'Corrected') {
    $valuationDate = [datetime]::new(2026,12,4)
    $startFiscal27 = [datetime]::new(2026,11,2)
    $startFiscal28 = [datetime]::new(2027,11,1)
    $daysWeight = [decimal](($valuationDate.AddDays(1)-$startFiscal27).Days)/91
    $incomingDaysWeight = [decimal](($valuationDate.AddYears(1).AddDays(1)-$startFiscal28).Days)/91
}

$partMix = @(0.18,0.13,0.17)
$shareByRegion = @(@(0.55,0.18,0.18,0.09),@(0.51,0.25,0.06,0.18),@(0.63,0.21,0.08,0.08))
$regionRetail = @(@(1.10,0.98,1.025,1),@(0.99,1,1.025,1.015),@(1.035,1.035,1.02,1.02))
$stockAdjustment = @(0.025,-0.015,0.002)
$price27 = @(1.025,1.016,1.027)
$parts27 = @(1.04,1.033,1.055)
$wholesaleUnits = @{
    A=@(@(1.13,1.05,1.08),@(1.22,1.08,1.11),@(1.26,1.10,1.13),@(1.29,1.10,1.16),@(1.55,1.22,1.27),$null,$null,@(1.34,1.17,1.24),@(1.35,1.18,1.25))
    B=@(@(1.14,1.055,1.09),@(1.25,1.095,1.12),@(1.30,1.12,1.15),@(1.34,1.15,1.185),@(1.67,1.27,1.32),$null,$null,@(1.44,1.205,1.275),@(1.46,1.22,1.29))
    C=@(@(1.12,1.04,1.07),@(1.16,1.055,1.10),@(1.15,1.065,1.12),@(1.13,1.07,1.145),@(1.37,1.17,1.25),$null,$null,@(1.105,1.10,1.21),@(1.11,1.11,1.22))
}
$pricePath = @(1.024,1.048,1.070,1.090,1.113,1.136,1.143,1.157,1.204,1.222)
$partPath = @(1.040,1.095,1.150,1.205,1.255,1.322,1.315,1.284,1.361,1.407)
$lostPricePPA = @(0,0.010,0.022,0.036,0.050,0.065,0.084,0.105,0.109,0.111)
$lostPriceSAT = @(0,0.004,0.009,0.016,0.023,0.028,0.037,0.048,0.054,0.055)
$cycleDiscount = @(0,0,0,0,0,0,0.020,0.037,0.011,0)
$cycleDirectCost = @(0,0,0,0,0,-0.006,0.010,0.021,0.007,0)
$peakShareP7 = @(0.79,0.86,0.88)
$peakShareP8 = @(0.58,0.73,0.76)
$technologySales = @(0,0.30,0.70,1.30,2,2.85,3.38,3.75,4.80,4.98)
$technologyCosts = @(0,0.031,0.062,0.095,0.150,0.190,0.240,0.265,0.320,0.335)
$technologyMix = @(0.78,0.08,0.14)
$factory = @(1.30,0.67,0.98)
$factoryIndex = @(1,1.029,1.060,1.094,1.129,1.166,1.178,1.162,1.198,1.225)
$productionShare = @(0.658,0.684,0.716)
$warrantyShare = @(0.027,0.027,0.025)
$engineeringAndSellingShare = @(0.101,0.098,0.081)
$productivity = @(0.019,0.011,0.017)
$phaseIn = @(0,0.15,0.30,0.47,0.63,0.77,0.82,0.84,0.93,1)
$otherSales = @(0.96,0.98,1,1.025,1.05,1.08,1.04,1.02,1.10,1.13)
$corpIndex = @(1,1.03,1.06,1.09,1.12,1.15,1.16,1.16,1.20,1.23)
$capexRatio = @(0.0345,0.0340,0.0335,0.0334,0.0333,0.0340,0.0342,0.0306,0.0330,0.0333)
$financeLossCycle = @(0,0,0,0,0,0,0.0015,0.0043,0.0012,0)
$financeDebtCycle = @(0,0,0,0,0,0,0.001,0.004,0.0015,0)
$taxBenefit = @(0.025,0.025,0.015,0.005,0,0,0,0,0,0)
$marginalReturn = @{A=[decimal]0.12; B=[decimal]0.135}
$recoveryAssets = @(7.211,1.324,7.149,43.573,5.668,7.517,7.566,8.162,2.927,3.310,5.282,3.438,2.441)
$recoveryRates = @(1,0.95,0.58,0.79,0.92,0.52,0.52,0.52,0.50,0.25,0,0,0)
$stressCosts = [decimal]2

function Add-Amounts($numbers) {
    [decimal]$sum = 0
    foreach ($number in $numbers) { $sum += [decimal]$number }
    return $sum
}

function Assert-Near([decimal]$first,[decimal]$second,[string]$label) {
    if ([math]::Abs([decimal]($first-$second)) -gt [decimal]0.000000001) { throw "$label does not reconcile: $first versus $second." }
}

function Get-DiscountDenominator([decimal]$rate,[int]$periods) {
    [decimal]$factor=1
    for ($period=1; $period -le $periods; $period++) { $factor *= 1+$rate }
    return $factor
}

Assert-Near ([decimal]121/(Get-DiscountDenominator ([decimal]0.10) 2)) 100 'Decimal known-value test'
Assert-Near (Add-Amounts $weight.Values) 1 'Probabilities'

$rate = $rf+$premium
$financingDebt0 = $industrialGross-$assetMatchedIndustrial
$surplusAtReport = $cashAndEquivalents+$liquidSecurities-$reserve
$capital0 = $bookGroupEquity+$financingDebt0+$bookDividend-$surplusAtReport
$L = $financingDebt0/$capital0
$valuationDebt = $financingDebt0+$stubWC*$L
$excess = $surplusAtReport-$bookDividend+$stubOwner
$residualOperating = $capital0-$reserve-$workingCap0-$productive0-$captiveEquity0
$openingEquity = $capital0+$stubWC-$valuationDebt
$nonLeaseOperatingPerAsset = ($captiveEquity0-$receivableAndLease0+$captiveDebt0)/$receivableAndLease0
$leaseFraction = $netLeases0/$receivableAndLease0

function Invoke-Audit([string]$scenario,[decimal]$discountRate,[switch]$Freeze,[switch]$NoNewBorrowing) {
    if ($scenario -eq 'D') {
        [decimal]$proceeds = 0
        for ($i=0; $i -lt $recoveryAssets.Count; $i++) { $proceeds += [decimal]$recoveryAssets[$i]*[decimal]$recoveryRates[$i] }
        $claims = (Add-Amounts $recoveryAssets)-$bookGroupEquity
        $raw = ($proceeds-$claims-$stressCosts)/(Get-DiscountDenominator $discountRate 8)/$shareCount
        return [pscustomobject]@{Id=$scenario; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Claims=$claims; GrossProceeds=$proceeds}
    }

    $newDebtFraction = $L
    if ($NoNewBorrowing) { $newDebtFraction=0 }
    $oldDebt = $valuationDebt
    $oldEquity = $openingEquity
    $oldWC = $workingCap0+$stubWC
    $oldProductive = $productive0
    $oldPortfolio = $receivableAndLease0
    $oldCaptiveCapital = $captiveEquity0
    $peakCore = @(0,0,0)
    $priorRevenue = [decimal]47.704
    $years = @()
    [decimal]$cashPV=0

    for ($index=0; $index -lt 10; $index++) {
        [decimal]$coreSales=0; [decimal]$wholeEquipment=0; [decimal]$equipmentProfit=0
        [decimal]$factoryCost=0; [decimal]$variableCost=0; [decimal]$warrantyCost=0; [decimal]$incrementalTech=0
        $segmentSales = @()
        for ($segment=0; $segment -lt 3; $segment++) {
            [decimal]$attrition=0
            if ($scenario -eq 'C') {
                if ($segment -eq 0) { $attrition=[decimal]$lostPricePPA[$index] }
                if ($segment -eq 1) { $attrition=[decimal]$lostPriceSAT[$index] }
            }
            $partBase = [decimal]$netSales[$segment]*[decimal]$partMix[$segment]
            $hardwareBase = [decimal]$netSales[$segment]-$partBase
            $parts = $partBase*[decimal]$partPath[$index]*(1-$attrition)
            $netAsp = [decimal]$pricePath[$index]*(1-$attrition-[decimal]$cycleDiscount[$index])
            [decimal]$technology=0
            if ($scenario -eq 'B') { $technology=[decimal]$technologySales[$index]*[decimal]$technologyMix[$segment] }

            if ($index -eq 0) {
                [decimal]$ship27=[decimal]$stockAdjustment[$segment]
                for ($region=0; $region -lt 4; $region++) {
                    $ship27 += [decimal]$shareByRegion[$segment][$region]*[decimal]$regionRetail[$segment][$region]
                }
                $earlyWeight = [decimal]$earlySales[$segment]/[decimal]$netSales[$segment]
                $excludedStub = $daysWeight*$earlyWeight
                $includedStub = $incomingDaysWeight*$earlyWeight
                $hardware27 = $hardwareBase*$ship27*[decimal]$price27[$segment]
                $hardware28 = $hardwareBase*[decimal]$wholesaleUnits[$scenario][0][$segment]*[decimal]$pricePath[1]
                $hardware = $hardware27*(1-$excludedStub)+$hardware28*$includedStub
                $parts = $partBase*([decimal]$parts27[$segment]*(1-$excludedStub)+[decimal]$partPath[1]*$includedStub)
                if ($scenario -eq 'B') { $technology += $includedStub*[decimal]$technologySales[1]*[decimal]$technologyMix[$segment] }
            } elseif ($index -eq 6) {
                $hardware = $peakCore[$segment]*[decimal]$peakShareP7[$segment]-$parts
            } elseif ($index -eq 7) {
                $hardware = $peakCore[$segment]*[decimal]$peakShareP8[$segment]-$parts
            } else {
                $hardware = $hardwareBase*[decimal]$wholesaleUnits[$scenario][$index-1][$segment]*$netAsp
            }
            $core = $hardware+$parts
            if ($index -eq 5) { $peakCore[$segment]=$core }
            $sales = $core+$technology
            $variable = $core*([decimal]$productionShare[$segment]-[decimal]$productivity[$segment]*[decimal]$phaseIn[$index]+[decimal]$cycleDirectCost[$index]+$attrition/5)+$hardware*[decimal]0.37*$attrition
            $fixed = [decimal]$factory[$segment]*[decimal]$factoryIndex[$index]
            $warranty = $core*[decimal]$warrantyShare[$segment]
            $sellingAndEngineering = $core*([decimal]$engineeringAndSellingShare[$segment]+$attrition/10)
            $techExpense = $technology*[decimal]0.48
            if ($scenario -eq 'B') { $techExpense += [decimal]$technologyCosts[$index]*[decimal]$technologyMix[$segment] }
            $equipmentProfit += $sales-$variable-$fixed-$warranty-$sellingAndEngineering-$techExpense
            $wholeEquipment += $sales
            $coreSales += $core
            $segmentSales += $sales
            $incrementalTech += $technology
            $factoryCost += $fixed
            $variableCost += $variable
            $warrantyCost += $warranty
        }

        $penetration = [decimal]0.617
        if ($scenario -eq 'B') { $penetration += [decimal]0.014*[decimal]$phaseIn[$index] }
        if ($scenario -eq 'C') { $penetration -= [decimal]0.048*[decimal]$phaseIn[$index] }
        $newPortfolio = $oldPortfolio*[decimal]0.54+$coreSales*$penetration
        $averagePortfolio = ($newPortfolio+$oldPortfolio)/2
        $priorCaptiveDebt = $oldPortfolio*(1+$nonLeaseOperatingPerAsset)-$oldCaptiveCapital
        $fsInterest = $priorCaptiveDebt*([decimal]0.0495+[decimal]$financeDebtCycle[$index])
        $fsRevenue = $averagePortfolio*[decimal]0.0955
        $leaseDA = $averagePortfolio*[decimal]0.0164
        $fsProfit = $fsRevenue-$fsInterest-$leaseDA-$averagePortfolio*([decimal]0.0045+[decimal]$financeLossCycle[$index]+[decimal]0.0090)
        $newCaptiveCapital = $oldCaptiveCapital+($newPortfolio-$oldPortfolio)*[decimal]0.125
        $newCaptiveDebt = $newPortfolio*(1+$nonLeaseOperatingPerAsset)-$newCaptiveCapital
        $leaseDelta = ($newPortfolio-$oldPortfolio)*$leaseFraction
        $leaseCashInvestment = $leaseDA+$leaseDelta

        $otherRevenue = [decimal]$otherSales[$index]
        if ($index -eq 0) { $otherRevenue = $otherRevenue*(1-[decimal]0.235*$daysWeight)+[decimal]$otherSales[1]*[decimal]0.235*$incomingDaysWeight }
        $revenue = $wholeEquipment+$fsRevenue+$otherRevenue
        $corp = [decimal]0.245*[decimal]$corpIndex[$index]
        $ebit = $equipmentProfit+$fsProfit-$corp
        $workingCap = $coreSales*[decimal]0.04+($variableCost+$factoryCost+$warrantyCost)*[decimal]0.105
        $industrialCapex = $wholeEquipment*[decimal]$capexRatio[$index]
        $otherIndustrial = $wholeEquipment*[decimal]0.0055+$incrementalTech*[decimal]0.037
        $industrialDA = $oldProductive*[decimal]0.13+($industrialCapex+$otherIndustrial)*[decimal]0.031
        if ($index -eq 5) {
            $p6 = @(($ebit/$revenue),(($industrialCapex+$leaseCashInvestment)/$revenue),(($industrialDA+$leaseDA)/$revenue),($workingCap/$revenue))
        }
        if ($Freeze -and $index -gt 5) {
            $ebit=$p6[0]*$revenue
            $industrialCapex=$p6[1]*$revenue-$leaseCashInvestment
            $industrialDA=$p6[2]*$revenue-$leaseDA
            $workingCap=$p6[3]*$revenue
        }

        $pretax = $ebit-$oldDebt*[decimal]0.048+$reserve*[decimal]0.038
        $tax = [decimal]0.25
        if ($index -eq 0) { $tax=[decimal]0.245 }
        $ni = $pretax*(1-$tax)+[decimal]$taxBenefit[$index]-[decimal]0.008*[decimal]$corpIndex[$index]
        $nextProductive = $oldProductive+$industrialCapex+$otherIndustrial-$industrialDA
        $nextNOA = $reserve+$residualOperating+$workingCap+$nextProductive+$newCaptiveCapital
        $netWorkingCap = $workingCap-$oldWC
        $da = $industrialDA+$leaseDA
        $capex = $industrialCapex+$leaseCashInvestment
        $otherInvestment = $otherIndustrial+$newCaptiveCapital-$oldCaptiveCapital-$leaseDelta
        $investment = $capex-$da+$netWorkingCap+$otherInvestment
        Assert-Near $investment ($nextProductive-$oldProductive+$workingCap-$oldWC+$newCaptiveCapital-$oldCaptiveCapital) 'Investment and asset roll'
        $newDebt = $investment*$newDebtFraction
        $owner = $ni+$da-$capex-$netWorkingCap-$otherInvestment+$newDebt
        $debtClose = $oldDebt+$newDebt
        $equityClose = $oldEquity+$ni-$owner
        Assert-Near ($debtClose+$equityClose) $nextNOA "$scenario P$($index+1) balance sheet"
        $cashPV += $owner/(Get-DiscountDenominator $discountRate ($index+1))

        $years += [pscustomobject]@{
            Year=$index+1; Ppa=$segmentSales[0]; Sat=$segmentSales[1]; Cf=$segmentSales[2]; Finance=$fsRevenue; Revenue=$revenue; Growth=$revenue/$priorRevenue-1
            Ebit=$ebit; Margin=$ebit/$revenue; FinanceProfit=$fsProfit; IndustrialCapex=$industrialCapex; TotalDA=$da; TotalCapex=$capex; Income=$ni; CashTaxes=$pretax*$tax-[decimal]$taxBenefit[$index]
            WorkingCapitalInvestment=$netWorkingCap; OtherInvestment=$otherInvestment; NetInvestment=$investment; NetBorrowing=$newDebt; OwnerCash=$owner
            NetOperatingAssets=$nextNOA; Debt=$debtClose; Equity=$equityClose; CaptiveFunding=$newCaptiveDebt; Portfolio=$newPortfolio; CaptiveInterest=$fsInterest
        }
        $oldPortfolio=$newPortfolio; $oldCaptiveCapital=$newCaptiveCapital; $oldWC=$workingCap; $oldProductive=$nextProductive
        $oldDebt=$debtClose; $oldEquity=$equityClose; $priorRevenue=$revenue
    }

    $last = $years[-1]
    $R = $discountRate
    if ($marginalReturn.ContainsKey($scenario)) { $R=[math]::Max($discountRate,$marginalReturn[$scenario]) }
    $terminalEBIT = $last.Ebit*(1+$longGrowth)
    $terminalNOPAT = $terminalEBIT*[decimal]0.75
    $terminalInvestment = $longGrowth*$terminalNOPAT/$R
    $terminalNI = ($terminalEBIT-$oldDebt*[decimal]0.048+$reserve*[decimal]0.038*(1+$longGrowth))*[decimal]0.75-[decimal]0.008*[decimal]1.23*(1+$longGrowth)
    $terminalDebt = $terminalInvestment*$newDebtFraction
    $terminalCash = $terminalNI-$terminalInvestment+$terminalDebt
    $terminalPV = $terminalCash/(($discountRate-$longGrowth)*(Get-DiscountDenominator $discountRate 10))
    $raw = ($cashPV+$terminalPV+$excess)/$shareCount
    return [pscustomobject]@{Id=$scenario; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Years=$years; ExplicitPV=$cashPV; TerminalPV=$terminalPV; P11NI=$terminalNI; P11NOPAT=$terminalNOPAT; P11Investment=$terminalInvestment; P11Cash=$terminalCash}
}

'{0}: rate {1:P2}; Capital0 {2:F9}; L {3:P9}; valuation debt {4:F9}; excess {5:F9}; openings equity {6:F9}; captive portfolio {7:F3}; captive fleet {8:F3}' -f $Run,$rate,$capital0,$L,$valuationDebt,$excess,$openingEquity,$receivableAndLease0,$netLeases0
$outcomes = foreach ($case in $weight.Keys) { Invoke-Audit $case $rate }
$weighted = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += $weight[$outcome.Id]*$outcome.Value
    'Case {0}: {1:F8}; raw {2:F8}; P11 investment {3:F8}; explicit PV {4:F8}; terminal PV {5:F8}' -f $outcome.Id,$outcome.Value,$outcome.Raw,$outcome.P11Investment,$outcome.ExplicitPV,$outcome.TerminalPV
    if ($outcome.Years) {
        $basefile=Join-Path $PSScriptRoot "02-model-schedule-$($outcome.Id).csv"
        if ($Run -eq 'Legacy' -and (Test-Path -LiteralPath $basefile)) {
            $published=Import-Csv -LiteralPath $basefile
            foreach ($y in $outcome.Years) {
                $row=$published[$y.Year-1]
                foreach ($field in $y.PSObject.Properties.Name) { Assert-Near ([decimal]$row.$field) ([decimal]$y.$field) "$($outcome.Id) P$($y.Year) $field" }
            }
        }
        if ($Export -and $Run -eq 'Corrected') { $outcome.Years | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-audit-$($outcome.Id).csv") }
        'P1 revenue/income {0:F5}/{1:F5}; P2 revenue/income {2:F5}/{3:F5}; P5/P10 sales {4:F5}/{5:F5}' -f $outcome.Years[0].Revenue,$outcome.Years[0].Income,$outcome.Years[1].Revenue,$outcome.Years[1].Income,$outcome.Years[4].Revenue,$outcome.Years[9].Revenue
    }
    'Sensitivities {0}: {1:F5}, {2:F5}, {3:F5}, {4:F5}' -f $outcome.Id,(Invoke-Audit $outcome.Id ($rate-[decimal]0.01)).Value,(Invoke-Audit $outcome.Id ($rate+[decimal]0.01)).Value,(Invoke-Audit $outcome.Id $rate -NoNewBorrowing).Value,(Invoke-Audit $outcome.Id $rate -Freeze).Value
}
'Weighted {0:F9}' -f $weighted
foreach ($p in @(0,1)) {
    [decimal]$weightedRevenue=0; [decimal]$weightedIncome=0
    foreach ($outcome in $outcomes) {
        if ($outcome.Years) {
            $weightedRevenue += $outcome.Years[$p].Revenue*$weight[$outcome.Id]
            $weightedIncome += $outcome.Years[$p].Income*$weight[$outcome.Id]
        }
    }
    'P{0} weighted quantified paths: revenue {1:F5}, income {2:F5}, EPS {3:F5}; weighted going concern normalized: revenue {4:F5}, income {5:F5}, EPS {6:F5}' -f ($p+1),$weightedRevenue,$weightedIncome,($weightedIncome/$shareCount),($weightedRevenue/(1-$weight.D)),($weightedIncome/(1-$weight.D)),($weightedIncome/((1-$weight.D)*$shareCount))
}


