param([switch]$ExportSchedules)
$ErrorActionPreference = 'Stop'

# USD millions except per-share, percentages, daily production and specified units.
$valuationDate = [datetime]'2026-12-16'
$treasury10 = [decimal]0.0484
$equityPremium = [decimal]0.0462
$baseRate = $treasury10 + $equityPremium
$shares = [decimal]123.827774
$excessAssets = [decimal]0
$periodDays = [decimal]365
$stubDays = [decimal]15
$fourthQuarterDays = [decimal]92
$stubDceFullQuarter = [decimal]360
$stubMidstreamFullQuarter = [decimal]125
$jvMinority = [decimal]0.49
$jvMidstreamFraction = [decimal]0.84
$preFade = 8
$notesPrincipal = [decimal]2400

# Reported Q3 balance sheet, Q4 transaction bridge and net operating adjustments.
$bookDebt = [decimal]4967.908
$bookEquity = [decimal]6415.262
$leverageShare = $bookDebt / ($bookDebt + $bookEquity - $excessAssets)
$operatingCash = [decimal]70.113
$parentDebtAtStart = [decimal]4650
$jvDebtAtStart = [decimal]1652
$minorityAtStart = [decimal]364.854
$acquisitionPpe = [decimal]1455
$palomaDeposit = [decimal]63.750
$netTangibleAtStart = [decimal]12880.951 + $acquisitionPpe
$intangAtStart = [decimal]263.883 - [decimal]2.75
$aroAtStart = [decimal]263.091
$wcAssetsAtStart = [decimal]584.976 + [decimal]211.697 + [decimal]90.657 + [decimal]53.308 + [decimal]236.786
$wcLiabilitiesAtStart = [decimal]878.503 + [decimal]378.406 + [decimal]79.564 + [decimal]97.561
$capexPayable = [decimal]180.994 + [decimal]27.804
$interestPayable = [decimal]80.386
$derivativePayable = [decimal]69.242
$wcLiabilitiesAtStart -= $capexPayable + $interestPayable + $derivativePayable + [decimal]4.470
$wcAtStart = $wcAssetsAtStart - $wcLiabilitiesAtStart
$otherOperating = [decimal]239.263 + [decimal]54.864 - [decimal]200.985 - [decimal]1205.997 - $capexPayable - $palomaDeposit
$operatingInvestedStart = $operatingCash + $netTangibleAtStart + $intangAtStart + $wcAtStart + $otherOperating - $aroAtStart
$equityAtStart = $operatingInvestedStart - $parentDebtAtStart - $jvDebtAtStart
$midWcAtStart = [decimal]12
$operatingLossPoolAtStart = [decimal]75
$creditsAtStart = [decimal]10
$faceNetCash = [decimal]11.756
$parentCovenant = [decimal]3.5
$jvCovenant = [decimal]5.0
$jvInterestCoverage = [decimal]2.5
$jvDistributionLeverage = [decimal]4.5
$jvDistributionDebtLimit = [decimal]850 + [decimal]1400 - [decimal]22.9 - [decimal]140
$parentCommitments = [decimal]2750
$parentLetters = [decimal]53.1

# Base judgment and one-variable evidence ranges. Final evidence changes, if any, are explicit below.
$initial = [ordered]@{
    OilShift=[decimal]0; GasShift=[decimal]0; WellOil=[decimal]0; WellGas=[decimal]0
    LegacyRetention=[decimal]0.76; FootCost=[decimal]805; LeaseUnit=[decimal]5.55
    ProcessingFee=[decimal]0.78; ProcessCost=[decimal]0.32; MarketingMargin=[decimal]0.24
    TaxRate=[decimal]0.25; DceTaxFraction=[decimal]0.82; ReceivableDays=[decimal]44
    BorrowRateShift=[decimal]0; Growth=[decimal]0.02; LeaseAcresCost=[decimal]1
    DeplUnit=[decimal]15.45; ThirdPartyGasShift=[decimal]0; CashGnaBase=[decimal]142
    TransportUnit=[decimal]0.96; MidCapShift=[decimal]0; OpeningNol=$operatingLossPoolAtStart
}
$finalOverride = @{ LeaseUnit=[decimal]5.62 }
$ranges = [ordered]@{
    OilShift=@(-9,10); GasShift=@(-0.65,0.75); WellOil=@(-0.06,0.065); WellGas=@(-0.20,0.25)
    LegacyRetention=@(0.72,0.83); FootCost=@(750,875); LeaseUnit=@(5.10,6.45)
    ProcessingFee=@(0.65,0.94); ProcessCost=@(0.26,0.42); MarketingMargin=@(0.14,0.36)
    TaxRate=@(0.23,0.28); DceTaxFraction=@(0.65,0.90); ReceivableDays=@(36,51)
    BorrowRateShift=@(-0.0075,0.0125); Growth=@(0.01,0.025); LeaseAcresCost=@(0.65,1.65)
    DeplUnit=@(14.75,16.05); ThirdPartyGasShift=@(-95,120); CashGnaBase=@(122,170)
    TransportUnit=@(0.78,1.26); MidCapShift=@(-40,55); OpeningNol=@(0,97.3)
}

# Well count is an operated-equivalent net completion proxy. Product paths calibrate per-well cohorts.
# Oil in thousand b/d, gas in MMcf/day, capex and property cash in USDm.
$oilA = @(0,145,120,139,155,156,155,153,150,150)
$gasA = @(0,650,576,646,700,724,742,752,757,760)
$oilPriceABC = @(0,72,37,52,63,64,64.5,65,65.1,66)
$gasPrice = @(0,3.03,1.52,2.25,2.80,2.85,2.92,2.98,3.02,3.05)
$scenarios = [ordered]@{
 A=@{ Name='Core Replacement'; Prob=[decimal]0.50; Oil=$oilA; Gas=$gasA; OPrice=$oilPriceABC
      Wells=@(115,118,67,102,123,121,119,116,107,104); MidCap=@(245,300,150,225,210,185,195,195,213,220)
      Acq=@(90,110,45,100,135,135,150,145,139,145); ThirdGas=@(440,520,477,525,550,575,600,612,620,630)
      Marketing=@(226,228,207,225,234,238,239,240,243,244); UpCost=@(1,1.01,1.06,1.05,1.04,1.05,1.07,1.08,1.09,1.09)
      Depl=@(1,1.01,1.02,1.00,1.00,1.00,1.00,1.00,1.00,1.00) }
 B=@{ Name='Repeatable Expansion'; Prob=[decimal]0.20; Oil=@(0,150,127,155,185,199,211,216,221,225)
      Gas=@(0,677,608,708,850,940,1010,1050,1085,1120); OPrice=$oilPriceABC
      Wells=@(115,125,74,118,147,157,157,155,155,154); MidCap=@(245,325,175,300,300,303,292,298,302,310)
      Acq=@(90,155,55,145,180,197,215,211,212,220); ThirdGas=@(440,540,496,590,655,715,760,798,821,835)
      Marketing=@(226,245,218,254,281,305,319,339,350,360); UpCost=@(1,1.01,1.06,1.04,1.01,1.02,1.03,1.04,1.04,1.05)
      Depl=@(1,1.01,1.03,1.03,1.02,1.03,1.04,1.04,1.04,1.05) }
 C=@{ Name='Inventory Exhaustion'; Prob=[decimal]0.15; Oil=@(0,140,111,117,121,110,99,88,82.5,82)
      Gas=@(0,630,550,592,620,599,576,550,542,540); OPrice=$oilPriceABC
      Wells=@(115,111,55,81,90,79,70,62,59,62); MidCap=@(245,240,110,143,140,130,130,125,125,128)
      Acq=@(90,88,30,67,82,72,66,60,65,68); ThirdGas=@(440,500,450,462,484,473,459,450,448,451)
      Marketing=@(226,217,194,209,212,207,203,200,201,202); UpCost=@(1,1.02,1.09,1.10,1.13,1.18,1.23,1.25,1.27,1.28)
      Depl=@(1,1.02,1.03,1.00,0.97,0.95,0.92,0.89,0.86,0.84) }
 D=@{ Name='Oil Displacement'; Prob=[decimal]0.10; Oil=@(0,141,113,124,130,121,114,109,101.5,100)
      Gas=@(0,648,574,660,730,748,758,766,772,780); OPrice=@(0,69,34,45,53,51,49,46,46.4,47)
      Wells=@(115,113,57,89,96,87,80,74,72,70); MidCap=@(245,255,120,185,179,170,159,150,149,149)
      Acq=@(90,100,32,70,95,85,82,78,76,78); ThirdGas=@(440,505,463,500,535,552,566,574,581,589)
      Marketing=@(226,226,199,224,230,234,239,240,244,247); UpCost=@(1,1.01,1.08,1.08,1.10,1.13,1.15,1.16,1.17,1.17)
      Depl=@(1,1.01,1.02,0.96,0.90,0.84,0.80,0.77,0.75,0.74) }
 E=@{ Name='Credit Restructuring'; Prob=[decimal]0.05 }
}
$oilStart = ([decimal]137*$stubDays + [decimal]137*($periodDays-$stubDays))/$periodDays
$gasStart = ([decimal]618*$stubDays + [decimal]606*($periodDays-$stubDays))/$periodDays
$oilRealizedStart = ([decimal]76*$stubDays + [decimal]71*($periodDays-$stubDays))/$periodDays
$gasRealizedStart = ([decimal]2.20*$stubDays + [decimal]2.78*($periodDays-$stubDays))/$periodDays
# Costed collar and basis settlements from existing contracts only.
$hedges = @(-7,-2,3,0,0,0,0,0,0,0)
$cohortRetention = @(1,0.70,0.48,0.39,0.34,0.31,0.28,0.26,0.24,0.23)
$legacyOilFirst = [decimal]90
$legacyGasFirst = [decimal]390

# Creditor recovery assumptions sized on a period-three stressed sale, not a going-concern DCF.
$distress = @{ When=3; PdpMboe=[decimal]300; PdpDollars=[decimal]10; OtherBoe=[decimal]115
               OtherDollars=[decimal]3; OtherAssets=[decimal]80; SeniorCosts=[decimal]425
               JvEbitda=[decimal]230; JvMultiple=[decimal]5.5 }

if ([decimal]0.1 + [decimal]0.2 -ne [decimal]0.3) { throw 'Decimal input check failed.' }
if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne [decimal]100) { throw 'Discount check failed.' }

function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) { $a } else { $b } }

function Build-Cohorts($path, $settings) {
    $oilBase = New-Object decimal[] 10
    $gasBase = New-Object decimal[] 10
    $oilActive = New-Object decimal[] 10
    $gasActive = New-Object decimal[] 10
    $legacyOilCalibration = $legacyOilFirst
    $legacyGasCalibration = $legacyGasFirst
    $legacyOil = $legacyOilFirst
    $legacyGas = $legacyGasFirst
    for ($i=0; $i -lt 10; $i++) {
        $oldOil = $legacyOil
        $oldGas = $legacyGas
        $baseOldOil = $legacyOilCalibration
        $baseOldGas = $legacyGasCalibration
        for ($q=0; $q -lt $i; $q++) {
            $weight = [decimal]$cohortRetention[$i-$q]
            $baseOldOil += $oilBase[$q]*$weight
            $baseOldGas += $gasBase[$q]*$weight
            $oldOil += $oilActive[$q]*$weight
            $oldGas += $gasActive[$q]*$weight
        }
        $targetOil = if ($i -eq 0) { $oilStart } else { [decimal]$path.Oil[$i] }
        $targetGas = if ($i -eq 0) { $gasStart } else { [decimal]$path.Gas[$i] }
        $oilBase[$i] = $targetOil-$baseOldOil
        $gasBase[$i] = $targetGas-$baseOldGas
        $netWells = [decimal]$path.Wells[$i]
        $oilActive[$i] = $oilBase[$i]
        $gasActive[$i] = $gasBase[$i]
        if ($i -ge 1) {
            $oilActive[$i] += $settings.WellOil*$netWells
            $gasActive[$i] += $settings.WellGas*$netWells
        }
        if ($oilActive[$i] -le 0 -or $gasActive[$i] -le 0) { throw "Nonpositive addition for cohort $i." }
        [pscustomobject]@{ Oil=$oldOil+$oilActive[$i]; Gas=$oldGas+$gasActive[$i]
          OldOil=$oldOil; OldGas=$oldGas; NewOil=$oilActive[$i]; NewGas=$gasActive[$i]; Wells=$netWells }
        $legacyOilCalibration *= $initial.LegacyRetention
        $legacyGasCalibration *= $initial.LegacyRetention
        $legacyOil *= $settings.LegacyRetention
        $legacyGas *= $settings.LegacyRetention
    }
}

function Run-Path($id, $settings, [decimal]$rate, [bool]$noBorrow, [bool]$holdRatios) {
    if ($id -eq 'E') {
        $jvSale = MaxD 0 ($distress.JvEbitda*$distress.JvMultiple - $jvDebtAtStart)
        $residual = $distress.PdpMboe*$distress.PdpDollars + $distress.OtherBoe*$distress.OtherDollars +
                    $distress.OtherAssets + ([decimal]1-$jvMinority)*$jvSale - $distress.SeniorCosts - $parentDebtAtStart
        $factor = [decimal]1
        for ($i=0; $i -lt $distress.When; $i++) { $factor *= 1+$rate }
        return [pscustomobject]@{ Id=$id; Equity=$residual/$factor; PerShare=(MaxD 0 ($residual/$factor/$shares));
            Unfloored=$residual/$factor/$shares; Residual=$residual; ExplicitPv=$residual/$factor; TerminalPv=[decimal]0 }
    }

    $path = $scenarios[$id]
    $volumes = @(Build-Cohorts $path $settings)
    $rows = New-Object System.Collections.Generic.List[object]
    $tangible = $netTangibleAtStart
    $acquiredIntang = $intangAtStart
    $aro = $aroAtStart
    $wc = $wcAtStart
    $midWc = $midWcAtStart
    $parentDebt = $parentDebtAtStart
    $jvDebt = $jvDebtAtStart
    $minorEquity = $minorityAtStart
    $commonEquity = $equityAtStart-$minorEquity
    $nol = $settings.OpeningNol
    $credit = $creditsAtStart
    $factor = [decimal]1
    $explicitPv = [decimal]0
    $netOtherOperating = $otherOperating
    $deferredTaxLiability = [decimal]1205.997
    $fade = $null

    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $v = $volumes[$i]
        $inflator = [decimal]1 + [decimal]0.019*$i
        $priceOil = if ($i -eq 0) { $oilRealizedStart } else { [decimal]$path.OPrice[$i]+$settings.OilShift }
        $priceGas = if ($i -eq 0) { $gasRealizedStart } else { [decimal]$gasPrice[$i]+$settings.GasShift }
        $boe = ($v.Oil+$v.Gas/6)*$periodDays/1000
        $oilSales = $v.Oil*$priceOil*$periodDays/1000
        $gasSales = $v.Gas*$priceGas*$periodDays/1000
        $fieldSales = $oilSales+$gasSales

        $thirdGas = [decimal]$path.ThirdGas[$i]
        if ($year -gt 1) { $thirdGas += $settings.ThirdPartyGasShift }
        $thirdWater = [decimal]110 + $thirdGas*[decimal]0.15
        $thirdOil = [decimal]14 + $thirdGas*[decimal]0.012
        $internalGas = $v.Gas*[decimal]0.69
        $internalWater = $v.Oil*[decimal]1.66
        $internalOil = $v.Oil*[decimal]0.24
        $feeWater = [decimal]1.01
        $feeOil = [decimal]0.74
        $fee = ($thirdGas*$settings.ProcessingFee+$thirdWater*$feeWater+$thirdOil*$feeOil)*$inflator*$periodDays/1000
        $internalFee = ($internalGas*$settings.ProcessingFee+$internalWater*$feeWater+$internalOil*$feeOil)*$inflator*$periodDays/1000*[decimal]1.48
        $marketSales = [decimal]$path.Marketing[$i]*$priceGas*$periodDays/1000
        $marketCost = $marketSales*(1-$settings.MarketingMargin)
        $revenue = $fieldSales+$fee+$marketSales

        $leaseOp = $boe*$settings.LeaseUnit*$inflator*[decimal]$path.UpCost[$i]
        $transport = $boe*$settings.TransportUnit*$inflator + [decimal]13.5*$inflator
        $prodTax = $fieldSales*[decimal]0.066 + $boe*[decimal]0.77*$inflator
        $midCost = (($internalGas+$thirdGas)*$settings.ProcessCost + ($internalWater+$thirdWater)*[decimal]0.49 + ($internalOil+$thirdOil)*[decimal]0.21)*$periodDays/1000*$inflator + [decimal]47*$inflator
        $sbc = [decimal]28*$inflator
        $ga = ($settings.CashGnaBase + $boe*[decimal]0.095)*$inflator
        $upDepl = $boe*($settings.DeplUnit + [decimal]0.10*$i)*[decimal]$path.Depl[$i]
        $midDda = [decimal]77*$inflator + [decimal]0.026*($internalGas+$thirdGas)
        $amort = MinD $acquiredIntang ([decimal]13.305)
        $acc = $aro*[decimal]0.045
        $plug = [decimal]6 + [decimal]1.2*$i
        $newAro = [decimal]0.075*$v.Wells
        $lat = [decimal]11500 + [decimal]65*$i
        $dce = $v.Wells*$lat*$settings.FootCost*$inflator*[decimal]1.43/1000000
        $midCap = [decimal]$path.MidCap[$i]
        if ($year -gt 1) { $midCap += $settings.MidCapShift }
        if ($year -eq 1) {
            $dce = $dce*($periodDays-$stubDays)/$periodDays + $stubDceFullQuarter*$stubDays/$fourthQuarterDays
            $midCap = $midCap*($periodDays-$stubDays)/$periodDays + $stubMidstreamFullQuarter*$stubDays/$fourthQuarterDays
        }
        $acre = [decimal]$path.Acq[$i]*$settings.LeaseAcresCost
        $otherCap = [decimal]5*$inflator
        $allDda = $upDepl+$midDda+$amort
        $capex = $dce+$midCap+$otherCap
        $upEbit = $fieldSales-$leaseOp-$transport-$prodTax-$internalFee-$upDepl-$acc
        $midEbit = $fee+$internalFee+$marketSales-$marketCost-$midCost-$midDda-$amort
        $ebit = $upEbit+$midEbit-$ga-$sbc
        $midWcNext = ($fee+$marketSales)*$settings.ReceivableDays/$periodDays - ($midCost+$marketCost)*[decimal]61/$periodDays
        $upWcNext = $fieldSales*$settings.ReceivableDays/$periodDays + $leaseOp*[decimal]0.10 + $dce*[decimal]0.051 +
                    $fieldSales*[decimal]0.025 - ($leaseOp+$transport+$prodTax+$ga)*[decimal]72/$periodDays -
                    $fieldSales*[decimal]0.089 - $dce*[decimal]0.037
        $wcNext = $midWcNext+$upWcNext
        $cashCostNormalization = [decimal]0
        if ($year -eq $preFade) {
            $fade = @{ Margin=$ebit/$revenue; Dce=$dce/$revenue; Mid=$midCap/$revenue; Other=$otherCap/$revenue
                       TotalDda=$allDda/$revenue; MidDda=$midDda/$revenue; Wc=$wcNext/$revenue; MidWc=$midWcNext/$revenue }
        }
        if ($holdRatios -and $year -gt $preFade) {
            $dce = $revenue*$fade.Dce
            $midCap = $revenue*$fade.Mid
            $otherCap = $revenue*$fade.Other
            $midDda = $revenue*$fade.MidDda
            $capex = $dce+$midCap+$otherCap
            $allDda = $revenue*$fade.TotalDda
            $upDepl = $allDda-$midDda-$amort
            $midEbit = $fee+$internalFee+$marketSales-$marketCost-$midCost-$midDda-$amort
            $upEbit = $fieldSales-$leaseOp-$transport-$prodTax-$internalFee-$upDepl-$acc
            $ebit = $revenue*$fade.Margin
            $cashCostNormalization = $upEbit+$midEbit-$ga-$sbc-$ebit
            $wcNext = $revenue*$fade.Wc
            $midWcNext = $revenue*$fade.MidWc
        }

        $jvEbit = $jvMidstreamFraction*($midEbit+$amort)-$amort
        $jvDda = $jvMidstreamFraction*$midDda+$amort
        $floatRate = [decimal]0.068 + $settings.BorrowRateShift
        $noteRate = [decimal]0.06265625 + $settings.BorrowRateShift
        $refiRate = [decimal]0.071 + $settings.BorrowRateShift
        $jvRate = [decimal]0.071 + $settings.BorrowRateShift
        if ($year -eq 3) { $floatRate += [decimal]0.013; $jvRate += [decimal]0.008 }
        $refiPart = if ($year -le 5) { [decimal]0 } elseif ($year -eq 6) { [decimal]0.375 } elseif ($year -eq 7) { [decimal]0.6875 } else { [decimal]1 }
        $fixedDebt = MinD $notesPrincipal $parentDebt
        $parentInt = $fixedDebt*($noteRate*(1-$refiPart)+$refiRate*$refiPart) + ($parentDebt-$fixedDebt)*$floatRate
        $jvInt = $jvDebt*$jvRate
        $nci = ($jvEbit-$jvInt)*$jvMinority
        $preTaxCommon = $ebit+[decimal]$hedges[$i]-$parentInt-$jvInt-$nci
        $bookTax = (MaxD 0 $preTaxCommon)*$settings.TaxRate

        # Current effective cash tax: timing deduction on modeled tax-eligible capex and old tax basis.
        $depreciationTiming = $dce*$settings.DceTaxFraction + [decimal]0.68*$midCap -
                              [decimal]0.76*($upDepl+$jvMidstreamFraction*$midDda)
        $taxable = $preTaxCommon - $depreciationTiming
        $taxablePositive = MaxD 0 $taxable
        $nolApplied = MinD $nol ($taxablePositive*[decimal]0.8)
        $nol = $nol-$nolApplied+(MaxD 0 (-$taxable))
        $preCredit = MaxD 0 ($taxablePositive*$settings.TaxRate - $nolApplied*[decimal]0.21)
        $creditApplied = MinD $credit $preCredit
        $credit -= $creditApplied
        $cashTax = $preCredit-$creditApplied
        $bookCommon = $preTaxCommon-$bookTax
        $niCommon = $preTaxCommon-$cashTax

        $wcInvestment = $wcNext-$wc
        $jvWcInvestment = $jvMidstreamFraction*($midWcNext-$midWc)
        $other = $acre+$plug-$acc
        $netInvestment = $capex-$allDda+$wcInvestment+$other
        $jvCapex = $jvMidstreamFraction*$midCap
        $jvNet = $jvCapex-$jvDda+$jvWcInvestment
        $parentNet = $netInvestment-$jvNet
        $parentBorrow = $leverageShare*$parentNet
        $jvBorrow = $leverageShare*$jvNet
        if ($noBorrow) {
            $parentBorrow = MinD 0 $parentBorrow
            $jvBorrow = MinD 0 $jvBorrow
        }
        # Credit definition proxy adds back DD&A, noncash SBC, ARO accretion and includes hedge cash.
        $parentEbitda = $ebit-$jvEbit+$allDda-$jvDda+$sbc+$acc+[decimal]$hedges[$i]
        $jvEbitda = $jvEbit+$jvDda
        $parentTarget = MaxD 0 (MinD ($parentEbitda*$parentCovenant+$faceNetCash) ($notesPrincipal+$parentCommitments-$parentLetters))
        $jvTarget = MaxD 0 (MinD ($jvEbitda*$jvCovenant) ($jvEbitda/($jvRate*$jvInterestCoverage)))
        $parentBorrow = MaxD (-$parentDebt) (MinD $parentBorrow ($parentTarget-$parentDebt))
        $jvBorrow = MaxD (-$jvDebt) (MinD $jvBorrow ($jvTarget-$jvDebt))
        # Apply positive JV cash to revolver paydown to the extent needed to reopen distributions.
        # The September distribution thresholds are used as the post-refinance proxy.
        $distributionLimit = MaxD 0 (MinD ($jvEbitda*$jvDistributionLeverage) $jvDistributionDebtLimit)
        $blockedDebt = MaxD 0 ($jvDebt+$jvBorrow-$distributionLimit)
        $availableJvCash = MaxD 0 ($jvEbit-$jvInt-$jvNet+$jvBorrow)
        $jvBorrow -= MinD $blockedDebt $availableJvCash
        $borrow = $parentBorrow+$jvBorrow
        $commonBorrow = $parentBorrow+(1-$jvMinority)*$jvBorrow
        $minorFlow = $nci-$jvMinority*($jvNet-$jvBorrow)
        $ownerFlow = $niCommon-($netInvestment-$jvMinority*$jvNet)+$commonBorrow

        $tangible += $capex+$acre+$newAro-($allDda-$amort)
        $acquiredIntang -= $amort
        $aro += $acc+$newAro-$plug
        $deferredTaxMovement = $bookTax-$cashTax
        $deferredTaxLiability += $deferredTaxMovement
        $netOtherOperating -= $deferredTaxMovement
        $parentDebt += $parentBorrow
        $jvDebt += $jvBorrow
        $commonEquity += $bookCommon-$ownerFlow
        $minorEquity += $nci-$minorFlow
        $investedCapital = $operatingCash+$tangible+$acquiredIntang+$wcNext+$netOtherOperating-$aro
        $balanceResidual = $investedCapital-$parentDebt-$jvDebt-$commonEquity-$minorEquity
        if ([math]::Abs([decimal]$balanceResidual) -gt [decimal]0.000001) { throw "$id period $year balance residual $balanceResidual." }
        $factor *= 1+$rate
        $pv = $ownerFlow/$factor
        $explicitPv += $pv
        $rows.Add([pscustomobject]@{
            Id=$id; P=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Oil=$v.Oil; Gas=$v.Gas; OldOil=$v.OldOil; OldGas=$v.OldGas; NewOil=$v.NewOil; NewGas=$v.NewGas
            Wells=$v.Wells; NetFoot=$lat; OilPrice=$priceOil; GasPrice=$priceGas
            OilSales=$oilSales; GasSales=$gasSales; FeeSales=$fee; MidGross=$fee+$marketSales+$internalFee
            InternalFee=$internalFee; ThirdGas=$thirdGas; ThirdWater=$thirdWater; ThirdOil=$thirdOil
            Marketing=$marketSales; MarketingCost=$marketCost; Revenue=$revenue; LeaseOp=$leaseOp; Transport=$transport
            ProdTax=$prodTax; MidCost=$midCost; Sbc=$sbc; CashGna=$ga; Accretion=$acc; Depletion=$upDepl; MidDda=$midDda
            Amort=$amort; Dda=$allDda; UpEbit=$upEbit; MidEbit=$midEbit; Ebit=$ebit; Margin=$ebit/$revenue
            ParentInt=$parentInt; JvInt=$jvInt; Nci=$nci; Hedge=$hedges[$i]; BookTax=$bookTax; CashTax=$cashTax
            BookCommon=$bookCommon; NiCommon=$niCommon; CashCostNormalization=$cashCostNormalization
            Dce=$dce; MidCap=$midCap; Capex=$capex; WcInv=$wcInvestment; Acre=$acre; Plug=$plug; Other=$other
            NetInv=$netInvestment; CommonDda=$allDda-$jvMinority*$jvDda; CommonCapex=$capex-$jvMinority*$jvCapex
            CommonWc=$wcInvestment-$jvMinority*$jvWcInvestment; CommonNetInv=$netInvestment-$jvMinority*$jvNet
            Borrow=$borrow; CommonBorrow=$commonBorrow; ParentBorrow=$parentBorrow; JvBorrow=$jvBorrow
            Flow=$ownerFlow; Pv=$pv; Cash=$operatingCash; Tangible=$tangible; Intang=$acquiredIntang
            Wc=$wcNext; MidWc=$midWcNext; OtherOperating=$netOtherOperating; DeferredTax=$deferredTaxLiability; Aro=$aro; Invested=$investedCapital
            ParentDebt=$parentDebt; JvDebt=$jvDebt; CommonEquity=$commonEquity; NciEquity=$minorEquity; BalanceResidual=$balanceResidual
            ParentEbitda=$parentEbitda; JvEbitda=$jvEbitda; JvEbit=$jvEbit; Nol=$nol; Credit=$credit
        })
        $wc = $wcNext
        $midWc = $midWcNext
    }

    $g = $settings.Growth
    $last = $rows[9]
    $rOnNewCapital = $rate
    $terminalCommonEbit = ($last.Ebit-$jvMinority*$last.JvEbit)*(1+$g)
    $terminalNopat = $terminalCommonEbit*(1-$settings.TaxRate)
    $terminalFixed = MinD $parentDebt $notesPrincipal
    $terminalInterest = $terminalFixed*([decimal]0.071+$settings.BorrowRateShift) +
                       ($parentDebt-$terminalFixed)*([decimal]0.068+$settings.BorrowRateShift) +
                       (1-$jvMinority)*$jvDebt*([decimal]0.071+$settings.BorrowRateShift)
    $terminalNi = ($terminalCommonEbit-$terminalInterest)*(1-$settings.TaxRate)
    $terminalInvestment = $g/$rOnNewCapital*$terminalNopat
    $terminalBorrow = if ($noBorrow) { [decimal]0 } else { $leverageShare*$terminalInvestment }
    $terminalOwner = $terminalNi-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalOwner/($rate-$g)
    $terminalPv = $terminalValue/$factor
    $equity = $explicitPv+$terminalPv+$excessAssets
    [pscustomobject]@{ Id=$id; Equity=$equity; PerShare=(MaxD 0 ($equity/$shares)); Unfloored=$equity/$shares
        ExplicitPv=$explicitPv; TerminalPv=$terminalPv; TerminalValue=$terminalValue; R=$rOnNewCapital
        TerminalNopat=$terminalNopat; TerminalNi=$terminalNi; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; Reinvestment=$g/$rOnNewCapital; TerminalInterest=$terminalInterest
        Rows=$rows; P10Growth=($last.Revenue/$rows[8].Revenue-1); P10=$last.Revenue; P5=$rows[4].Revenue
    }
}

function Get-Inputs([bool]$useFinal) {
    $s = @{}
    foreach ($k in $initial.Keys) { $s[$k]=$initial[$k] }
    if ($useFinal) { foreach ($k in $finalOverride.Keys) { $s[$k]=$finalOverride[$k] } }
    $s
}

function Weighted($settings, [decimal]$rate) {
    $sum = [decimal]0
    foreach ($id in $scenarios.Keys) {
        $result = Run-Path $id $settings $rate $false $false
        $sum += $scenarios[$id].Prob*$result.PerShare
    }
    $sum
}

$base = Get-Inputs $true
$initialWeighted = Weighted (Get-Inputs $false) $baseRate
$finalWeighted = [decimal]0
'Constants: rate {0:P4}, Treasury {1:P4}, ERP {2:P4}, shares {3:F6}m, L {4:P5}, start operating capital {5:F3}m, common equity {6:F3}m, NWC {7:F3}m, excess {8:F3}m' -f $baseRate,$treasury10,$equityPremium,$shares,$leverageShare,$operatingInvestedStart,($equityAtStart-$minorityAtStart),$wcAtStart,$excessAssets
foreach ($id in $scenarios.Keys) {
    $result = Run-Path $id $base $baseRate $false $false
    $low = Run-Path $id $base ($baseRate-[decimal]0.01) $false $false
    $high = Run-Path $id $base ($baseRate+[decimal]0.01) $false $false
    $unleveredInvestment = Run-Path $id $base $baseRate $true $false
    $ratios = Run-Path $id $base $baseRate $false $true
    $finalWeighted += $scenarios[$id].Prob*$result.PerShare
    '{0}: price {1:F4}, unfloored {2:F4}, PV explicit {3:F2}, PV terminal {4:F2}, equity {5:F2}, low r {6:F4}, high r {7:F4}, no incremental loans {8:F4}, pre-fade {9:F4}' -f $id,$result.PerShare,$result.Unfloored,$result.ExplicitPv,$result.TerminalPv,$result.Equity,$low.PerShare,$high.PerShare,$unleveredInvestment.PerShare,$ratios.PerShare
    if ($id -eq 'E') { 'Distress residual at settlement: {0:F2}m' -f $result.Residual; continue }
    '  P5 {0:F1}, P10 {1:F1}, revenue growth P10 {2:P2}, EBIT margin P10 {3:P2}; terminal NOPAT {4:F1}, net income {5:F1}, net reinvestment {6:F1}, borrowing {7:F1}, owner flow {8:F1}, R {9:P4}, reinvestment {10:P4}, terminal interest {11:F1}, terminal value {12:F1}' -f $result.P5,$result.P10,$result.P10Growth,$result.Rows[9].Margin,$result.TerminalNopat,$result.TerminalNi,$result.TerminalInvestment,$result.TerminalBorrow,$result.TerminalOwner,$result.R,$result.Reinvestment,$result.TerminalInterest,$result.TerminalValue
    if ($ExportSchedules) {
        $result.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv") -NoTypeInformation
    }
}
'Probability-weighted initial {0:F4}; final {1:F4}' -f $initialWeighted,$finalWeighted
$sensitivity = foreach ($k in $ranges.Keys) {
    $lowS = Get-Inputs $false
    $highS = Get-Inputs $false
    $lowS[$k] = [decimal]$ranges[$k][0]
    $highS[$k] = [decimal]$ranges[$k][1]
    $l = Weighted $lowS $baseRate
    $h = Weighted $highS $baseRate
    [pscustomobject]@{ Assumption=$k; Low=$lowS[$k]; High=$highS[$k]; WeightedLow=$l; WeightedHigh=$h; Span=[math]::Abs([decimal]($h-$l)) }
}
$sensitivity | Sort-Object Span -Descending | Format-Table -AutoSize
if ($ExportSchedules) { $sensitivity | Sort-Object Span -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-sensitivity.csv') -NoTypeInformation }
