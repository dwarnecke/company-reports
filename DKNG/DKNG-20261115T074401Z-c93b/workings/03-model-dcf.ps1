# DraftKings model-stage DCF calculations
# Monetary amounts are USD millions unless stated otherwise.
# Period t ends on November 15 of 2027+t-1; all receipts occur at period end.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function MinD([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a } return $b }
function Pct([decimal]$value) { return ('{0:N2}%' -f ($value * (D '100'))) }
function M([decimal]$value) { return ('{0:N1}' -f $value) }
function PerShare([decimal]$value) { return ('$' + ('{0:N2}' -f $value)) }
function FloorZero([decimal]$value) { if ($value -lt 0) { return D '0' } return $value }

# Decimal arithmetic self-test required before the schedules.
$test = (D '1.25') + (D '2.75')
if ($test -ne (D '4.00')) { throw 'Decimal arithmetic self-test failed.' }

# Common valuation constants.
$treasury10y = D '0.0515'       # U.S. Treasury, 2026-11-13
$impliedErp = D '0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10y + $impliedErp
$shares = D '545.378090'
$excessAssets = D '350.921'
$taxRate = D '0.27'
$openingNol = D '4300.000'

# September 30, 2026 operating balance sheet.
$totalAssets = D '4611.396'
$excessCash = D '350.921'
$restrictedCash = D '11.402'
$equityMethodInvestments = D '46.572'
$operatingAssets = $totalAssets - $excessCash - $restrictedCash - $equityMethodInvestments
$totalLiabilities = D '4431.760'
$debtCarrying = (D '942.139') + (D '1251.341')
$nonDebtOperatingLiabilities = $totalLiabilities - $debtCarrying
$openingInvestedCapital = $operatingAssets - $nonDebtOperatingLiabilities
$L = $debtCarrying / $openingInvestedCapital

# Components used to prove the operating-balance-sheet roll-forward.
$minimumOperatingCash = D '750.000'
$openingCoreWc = (D '100.449') + (D '121.519') - (D '858.953')
$openingCustomerNet = (D '557.020') - (D '1029.824')
$openingProductiveCapital = $openingInvestedCapital - $minimumOperatingCash - $openingCoreWc - $openingCustomerNet
$customerNetRatio = $openingCustomerNet / (D '6407.567')
$customerReserveFundedShare = (D '557.020') / (D '1029.824')

# Guidance-period and latest-quarter comparisons.
$days2027 = D '319'
$daysYear = D '365'
$remainingQuarterFraction = D '0.5' # 46 of the 92 days in 2026 Q4
$nineMonthRevenue = D '4418.374'
$nineMonthAdjustedEbitda = D '-34.449'
$guideRevenueLow = ((D '6350') - $nineMonthRevenue) * $remainingQuarterFraction + (D '7350') * $days2027 / $daysYear
$guideRevenueMid = ((D '6450') - $nineMonthRevenue) * $remainingQuarterFraction + (D '7550') * $days2027 / $daysYear
$guideRevenueHigh = ((D '6550') - $nineMonthRevenue) * $remainingQuarterFraction + (D '7750') * $days2027 / $daysYear
$guideEbitdaLow = ((D '175') - $nineMonthAdjustedEbitda) * $remainingQuarterFraction + (D '800') * $days2027 / $daysYear
$guideEbitdaMid = ((D '225') - $nineMonthAdjustedEbitda) * $remainingQuarterFraction + (D '900') * $days2027 / $daysYear
$guideEbitdaHigh = ((D '275') - $nineMonthAdjustedEbitda) * $remainingQuarterFraction + (D '1000') * $days2027 / $daysYear
$guideMarginMid = $guideEbitdaMid / $guideRevenueMid
$q3RevenueRunRate = (D '1329.063') * (D '4')
$q3AdjustedEbitdaRunRate = (D '-316.899') * (D '4')
$q3AdjustedMargin = $q3AdjustedEbitdaRunRate / $q3RevenueRunRate
$q3DaRunRate = (D '77.380') * (D '4')
$q3PpeRunRateReported = ((D '55.431') - (D '11.671')) * (D '4')
$q3AircraftOneOffRunRate = (D '25.500') * (D '4')
$q3PpeRunRateNormalized = $q3PpeRunRateReported - $q3AircraftOneOffRunRate
$q3TaxRunRate = (D '7.274') * (D '4')
$predictionTargetLow = (D '650') * $days2027 / $daysYear
$predictionTargetMid = (D '700') * $days2027 / $daysYear
$predictionTargetHigh = (D '750') * $days2027 / $daysYear

function Decimals([string[]]$values) {
    $result = @()
    foreach ($v in $values) { $result += D $v }
    return ,$result
}

$commonInterest = Decimals @('0.0325','0.0450','0.0580','0.0575','0.0570','0.0565','0.0560','0.0560','0.0560','0.0560')
$collisionInterest = Decimals @('0.0400','0.0700','0.0850','0.0850','0.0800','0.0750','0.0700','0.0650','0.0600','0.0600')

$specs = @(
    [pscustomobject]@{
        ID='O1'; Name='Hybrid Coexistence'; Probability=D '0.33'; G=D '0.030';
        Revenue=Decimals @('7614.717','8500','9400','10150','10900','11650','12400','13150','13900','14500');
        Prediction=Decimals @('611.781','900','1150','1350','1500','1650','1800','1950','2100','2250');
        IGamingStart=D '2200'; IGamingGrowth=Decimals @('0.14','0.12','0.10','0.09','0.08','0.07','0.06','0.05','0.04');
        OtherStart=D '420'; OtherGrowth=Decimals @('0.04','0.04','0.04','0.035','0.035','0.03','0.03','0.025','0.025');
        Nrm=Decimals @('0.0720','0.0725','0.0730','0.0735','0.0740','0.0745','0.0750','0.0755','0.0760','0.0760');
        PredTake=Decimals @('0.055','0.057','0.058','0.059','0.060','0.061','0.062','0.063','0.064','0.065');
        PreSbcMargin=Decimals @('0.120','0.150','0.180','0.200','0.220','0.230','0.240','0.250','0.255','0.260');
        Sbc=Decimals @('0.048','0.045','0.042','0.038','0.035','0.032','0.030','0.028','0.026','0.025');
        DA=Decimals @('0.045','0.042','0.040','0.038','0.037','0.036','0.035','0.035','0.035','0.035');
        PPE=Decimals @('0.008','0.008','0.008','0.008','0.0075','0.0075','0.007','0.007','0.007','0.007');
        WC=Decimals @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005');
        Software=Decimals @('0.023','0.023','0.023','0.023','0.0225','0.0225','0.022','0.022','0.022','0.022');
        OtherReinv=Decimals @('0.004','0.004','0.004','0.0035','0.0035','0.003','0.003','0.003','0.003','0.003');
        Interest=$commonInterest
    },
    [pscustomobject]@{
        ID='O2'; Name='Core Retrenchment'; Probability=D '0.27'; G=D '0.025';
        Revenue=Decimals @('7614.717','7950','8300','8700','9150','9650','10150','10650','11150','11500');
        Prediction=Decimals @('611.781','300','50','30','20','15','10','5','0','0');
        IGamingStart=D '2200'; IGamingGrowth=Decimals @('0.12','0.10','0.09','0.08','0.07','0.06','0.05','0.04','0.03');
        OtherStart=D '420'; OtherGrowth=Decimals @('0.03','0.03','0.03','0.03','0.03','0.025','0.025','0.02','0.02');
        Nrm=Decimals @('0.0720','0.0725','0.0730','0.0735','0.0740','0.0745','0.0750','0.0750','0.0750','0.0750');
        PredTake=Decimals @('0.055','0.055','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050');
        PreSbcMargin=Decimals @('0.120','0.140','0.180','0.205','0.220','0.230','0.240','0.247','0.252','0.255');
        Sbc=Decimals @('0.048','0.045','0.042','0.038','0.035','0.032','0.030','0.028','0.026','0.025');
        DA=Decimals @('0.045','0.044','0.042','0.040','0.039','0.038','0.037','0.037','0.037','0.037');
        PPE=Decimals @('0.008','0.0075','0.007','0.007','0.0065','0.0065','0.006','0.006','0.006','0.006');
        WC=Decimals @('0.004','0.004','0.004','0.004','0.004','0.004','0.004','0.004','0.004','0.004');
        Software=Decimals @('0.023','0.022','0.021','0.021','0.0205','0.0205','0.020','0.020','0.020','0.020');
        OtherReinv=Decimals @('0.004','0.003','0.0025','0.0025','0.002','0.002','0.002','0.002','0.002','0.002');
        Interest=$commonInterest
    },
    [pscustomobject]@{
        ID='O3'; Name='Exchange Breakout'; Probability=D '0.22'; G=D '0.035';
        Revenue=Decimals @('7839.110','9000','10500','11750','12900','14000','15100','16200','17400','18000');
        Prediction=Decimals @('700','1300','2200','3000','3800','4600','5400','6200','6900','7500');
        IGamingStart=D '2250'; IGamingGrowth=Decimals @('0.16','0.15','0.13','0.11','0.10','0.09','0.08','0.07','0.06');
        OtherStart=D '430'; OtherGrowth=Decimals @('0.05','0.05','0.05','0.04','0.04','0.04','0.03','0.03','0.03');
        Nrm=Decimals @('0.0725','0.0730','0.0735','0.0740','0.0745','0.0750','0.0755','0.0760','0.0765','0.0770');
        PredTake=Decimals @('0.055','0.058','0.060','0.062','0.063','0.064','0.065','0.066','0.067','0.068');
        PreSbcMargin=Decimals @('0.135','0.170','0.210','0.240','0.265','0.280','0.295','0.305','0.312','0.315');
        Sbc=Decimals @('0.048','0.045','0.042','0.038','0.035','0.032','0.030','0.028','0.026','0.025');
        DA=Decimals @('0.045','0.042','0.038','0.036','0.034','0.033','0.032','0.032','0.032','0.032');
        PPE=Decimals @('0.009','0.009','0.009','0.009','0.0085','0.0085','0.008','0.008','0.008','0.008');
        WC=Decimals @('0.006','0.006','0.006','0.006','0.006','0.006','0.006','0.006','0.006','0.006');
        Software=Decimals @('0.025','0.025','0.025','0.025','0.0245','0.0245','0.024','0.024','0.024','0.024');
        OtherReinv=Decimals @('0.006','0.006','0.006','0.0055','0.0055','0.005','0.005','0.005','0.005','0.005');
        Interest=$commonInterest
    },
    [pscustomobject]@{
        ID='O4'; Name='Competitive Squeeze'; Probability=D '0.09'; G=D '0.020';
        Revenue=Decimals @('7389.499','7200','7300','7500','7750','8000','8250','8500','8750','9000');
        Prediction=Decimals @('450','500','450','400','350','300','250','200','150','100');
        IGamingStart=D '2150'; IGamingGrowth=Decimals @('0.08','0.07','0.06','0.05','0.04','0.03','0.03','0.02','0.02');
        OtherStart=D '410'; OtherGrowth=Decimals @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01');
        Nrm=Decimals @('0.0690','0.0685','0.0680','0.0675','0.0670','0.0665','0.0660','0.0655','0.0650','0.0650');
        PredTake=Decimals @('0.050','0.050','0.049','0.048','0.047','0.046','0.045','0.045','0.045','0.045');
        PreSbcMargin=Decimals @('0.080','0.090','0.105','0.120','0.135','0.145','0.152','0.158','0.162','0.165');
        Sbc=Decimals @('0.050','0.048','0.045','0.042','0.039','0.036','0.034','0.032','0.031','0.030');
        DA=Decimals @('0.048','0.045','0.043','0.042','0.041','0.040','0.040','0.040','0.040','0.040');
        PPE=Decimals @('0.008','0.008','0.0075','0.0075','0.007','0.007','0.007','0.007','0.007','0.007');
        WC=Decimals @('-0.002','0.000','0.001','0.002','0.002','0.002','0.002','0.002','0.002','0.002');
        Software=Decimals @('0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025');
        OtherReinv=Decimals @('0.003','0.003','0.0025','0.0025','0.002','0.002','0.002','0.002','0.002','0.002');
        Interest=$commonInterest
    },
    [pscustomobject]@{
        ID='O5'; Name='Regulatory Collision'; Probability=D '0.08'; G=D '0.010';
        Revenue=Decimals @('6700','6200','6000','6050','6150','6300','6450','6650','6850','7000');
        Prediction=Decimals @('250','100','0','0','0','0','0','0','0','0');
        IGamingStart=D '2050'; IGamingGrowth=Decimals @('-0.03','-0.02','0.00','0.01','0.01','0.02','0.02','0.02','0.02');
        OtherStart=D '400'; OtherGrowth=Decimals @('-0.02','-0.02','0.00','0.01','0.01','0.01','0.01','0.01','0.01');
        Nrm=Decimals @('0.0670','0.0650','0.0630','0.0620','0.0615','0.0610','0.0610','0.0615','0.0620','0.0620');
        PredTake=Decimals @('0.045','0.040','0.040','0.040','0.040','0.040','0.040','0.040','0.040','0.040');
        PreSbcMargin=Decimals @('0.030','0.000','0.020','0.040','0.055','0.070','0.082','0.092','0.100','0.105');
        Sbc=Decimals @('0.055','0.055','0.052','0.050','0.047','0.044','0.041','0.039','0.037','0.035');
        DA=Decimals @('0.050','0.050','0.048','0.047','0.046','0.045','0.045','0.045','0.045','0.045');
        PPE=Decimals @('0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008');
        WC=Decimals @('-0.010','-0.005','0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000');
        Software=Decimals @('0.027','0.027','0.026','0.026','0.025','0.025','0.025','0.025','0.025','0.025');
        OtherReinv=Decimals @('0.012','0.012','0.011','0.011','0.010','0.010','0.010','0.010','0.010','0.010');
        Interest=$collisionInterest
    }
)

function DiscountedValue($rows, [decimal]$terminalOwnerCash, [decimal]$g, [decimal]$rate, [decimal]$extraAssets) {
    $factor = D '1'
    $pv = D '0'
    foreach ($row in $rows) {
        $factor = $factor * ((D '1') + $rate)
        $pv += $row.OwnerCash / $factor
    }
    $terminalValue = $terminalOwnerCash / ($rate - $g)
    $pvTerminal = $terminalValue / $factor
    return [pscustomobject]@{PVFlows=$pv; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityUnfloored=$pv+$pvTerminal+$extraAssets}
}

function BuildOutcome($spec, [decimal]$financingShare) {
    $rows = @()
    $openingDebt = $debtCarrying
    $openingIc = $openingInvestedCapital
    $coreWc = $openingCoreWc
    $customerNet = $openingCustomerNet
    $productive = $openingProductiveCapital
    $nol = $openingNol
    $iGaming = $spec.IGamingStart
    $otherRevenue = $spec.OtherStart

    for ($i=0; $i -lt 10; $i++) {
        $t = $i + 1
        $revenue = $spec.Revenue[$i]
        if ($i -gt 0) {
            $iGaming = $iGaming * ((D '1') + $spec.IGamingGrowth[$i-1])
            $otherRevenue = $otherRevenue * ((D '1') + $spec.OtherGrowth[$i-1])
        }
        $prediction = $spec.Prediction[$i]
        $sportsbook = $revenue - $prediction - $iGaming - $otherRevenue
        $sportsVolume = ($sportsbook / $spec.Nrm[$i]) / (D '1000')
        $predictionVolume = if ($prediction -eq 0) { D '0' } else { ($prediction / $spec.PredTake[$i]) / (D '1000') }

        $preSbcEbitda = $revenue * $spec.PreSbcMargin[$i]
        $sbc = $revenue * $spec.Sbc[$i]
        $ebitda = $preSbcEbitda - $sbc
        $da = $revenue * $spec.DA[$i]
        $ebit = $ebitda - $da
        $interest = $openingDebt * $spec.Interest[$i]
        $pbt = $ebit - $interest
        $tax = D '0'
        $nolUsed = D '0'
        if ($pbt -gt 0) {
            $nolUsed = MinD $nol ($pbt * (D '0.80'))
            $tax = ($pbt - $nolUsed) * $taxRate
            $nol -= $nolUsed
        } else {
            $nol += -$pbt
        }
        $netIncome = $pbt - $tax

        $ppe = $revenue * $spec.PPE[$i]
        $wci = $revenue * $spec.WC[$i]
        $software = $revenue * $spec.Software[$i]
        $otherReinvestment = $revenue * $spec.OtherReinv[$i]
        $netInvestment = $ppe - $da + $wci + $software + $otherReinvestment
        $netBorrowing = $financingShare * $netInvestment
        $ownerCash = $netIncome + $da - $ppe - $wci - $software - $otherReinvestment + $netBorrowing
        $endingDebt = $openingDebt + $netBorrowing

        $newCustomerNet = $revenue * $customerNetRatio
        $customerNetChange = $newCustomerNet - $customerNet
        $coreWcInvestment = $wci - $customerNetChange
        $coreWc += $coreWcInvestment
        $customerNet = $newCustomerNet
        $productive += $ppe - $da + $software + $otherReinvestment
        $endingIc = $minimumOperatingCash + $coreWc + $customerNet + $productive
        $icCheck = $openingIc + $netInvestment
        if ([math]::Abs($endingIc - $icCheck) -gt (D '0.0001')) { throw "Operating balance sheet does not reconcile for $($spec.ID) P$t" }

        $rows += [pscustomobject]@{
            Period=$t; EndDate=('{0}-11-15' -f (2026+$t)); Revenue=$revenue; Sportsbook=$sportsbook; Prediction=$prediction;
            IGaming=$iGaming; OtherRevenue=$otherRevenue; SportsVolume=$sportsVolume; Nrm=$spec.Nrm[$i]; PredictionVolume=$predictionVolume;
            PredTake=$spec.PredTake[$i]; PreSbcEbitda=$preSbcEbitda; PreSbcMargin=$spec.PreSbcMargin[$i]; SBC=$sbc; Ebitda=$ebitda;
            DA=$da; EBIT=$ebit; Interest=$interest; PBT=$pbt; Tax=$tax; NetIncome=$netIncome; NOLUsed=$nolUsed; EndingNOL=$nol;
            PPE=$ppe; WCI=$wci; Software=$software; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment;
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OpeningDebt=$openingDebt; EndingDebt=$endingDebt;
            OperatingCash=$minimumOperatingCash; CoreWC=$coreWc; CustomerNet=$customerNet; ProductiveCapital=$productive;
            OpeningIC=$openingIc; EndingIC=$endingIc
        }
        $openingDebt = $endingDebt
        $openingIc = $endingIc
    }

    # Stable year 11. Net investment is exactly g * period-10 invested capital,
    # so the terminal asset base grows with revenue. Other reinvestment is the
    # balancing identified capital needed beyond PPE, software, and working capital.
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ((D '1') + $spec.G)
    $preSbcEbitdaT = $terminalRevenue * $spec.PreSbcMargin[9]
    $sbcT = $terminalRevenue * $spec.Sbc[9]
    $ebitdaT = $preSbcEbitdaT - $sbcT
    $daT = $terminalRevenue * $spec.DA[9]
    $ebitT = $ebitdaT - $daT
    $interestT = $last.EndingDebt * $spec.Interest[9]
    $pbtT = $ebitT - $interestT
    $taxT = if ($pbtT -gt 0) { $pbtT * $taxRate } else { D '0' }
    $netIncomeT = $pbtT - $taxT
    $ppeT = $terminalRevenue * $spec.PPE[9]
    $wciT = $terminalRevenue * $spec.WC[9]
    $softwareT = $terminalRevenue * $spec.Software[9]
    $requiredNetInvestmentT = $spec.G * $last.EndingIC
    $otherT = $requiredNetInvestmentT - ($ppeT - $daT + $wciT + $softwareT)
    $netBorrowingT = $financingShare * $requiredNetInvestmentT
    $ownerCashT = $netIncomeT + $daT - $ppeT - $wciT - $softwareT - $otherT + $netBorrowingT
    $nopatT = $ebitT * ((D '1') - $taxRate)
    $reinvestmentRateT = if ($nopatT -eq 0) { D '0' } else { $requiredNetInvestmentT / $nopatT }
    $impliedRonic = if ($reinvestmentRateT -eq 0) { D '0' } else { $spec.G / $reinvestmentRateT }
    $balanceSheetRonic = if ($last.EndingIC -eq 0) { D '0' } else { $nopatT / $last.EndingIC }

    # Period-6 ratio sensitivity: terminal growth is unchanged, but operating and
    # reinvestment ratios are held at period 6 instead of fading through period 10.
    $preSbcAlt = $terminalRevenue * $spec.PreSbcMargin[5]
    $sbcAlt = $terminalRevenue * $spec.Sbc[5]
    $daAlt = $terminalRevenue * $spec.DA[5]
    $ebitAlt = $preSbcAlt - $sbcAlt - $daAlt
    $pbtAlt = $ebitAlt - $interestT
    $taxAlt = if ($pbtAlt -gt 0) { $pbtAlt * $taxRate } else { D '0' }
    $niAlt = $pbtAlt - $taxAlt
    $ppeAlt = $terminalRevenue * $spec.PPE[5]
    $wcAlt = $terminalRevenue * $spec.WC[5]
    $softwareAlt = $terminalRevenue * $spec.Software[5]
    $otherAlt = $terminalRevenue * $spec.OtherReinv[5]
    $netInvAlt = $ppeAlt - $daAlt + $wcAlt + $softwareAlt + $otherAlt
    $borrowAlt = $financingShare * $netInvAlt
    $ownerCashAlt = $niAlt + $daAlt - $ppeAlt - $wcAlt - $softwareAlt - $otherAlt + $borrowAlt

    $value = DiscountedValue $rows $ownerCashT $spec.G $r $excessAssets
    $lowRateValue = DiscountedValue $rows $ownerCashT $spec.G ($r-(D '0.01')) $excessAssets
    $highRateValue = DiscountedValue $rows $ownerCashT $spec.G ($r+(D '0.01')) $excessAssets
    $preFadeValue = DiscountedValue $rows $ownerCashAlt $spec.G $r $excessAssets

    return [pscustomobject]@{
        Spec=$spec; Rows=$rows; Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; PreSbcMargin=$spec.PreSbcMargin[9]; SbcMargin=$spec.Sbc[9]; Ebitda=$ebitdaT; DA=$daT; EBIT=$ebitT;
            Interest=$interestT; Tax=$taxT; NetIncome=$netIncomeT; PPE=$ppeT; WCI=$wciT; Software=$softwareT; OtherReinvestment=$otherT;
            NetInvestment=$requiredNetInvestmentT; NetBorrowing=$netBorrowingT; OwnerCash=$ownerCashT; NOPAT=$nopatT;
            ReinvestmentRate=$reinvestmentRateT; ImpliedRONIC=$impliedRonic; BalanceSheetRONIC=$balanceSheetRonic
        }; Value=$value; LowRateValue=$lowRateValue; HighRateValue=$highRateValue; PreFadeValue=$preFadeValue
    }
}

$results = @()
foreach ($spec in $specs) {
    $withBorrowing = BuildOutcome $spec $L
    $withoutBorrowing = BuildOutcome $spec (D '0')
    $results += [pscustomobject]@{WithBorrowing=$withBorrowing; WithoutBorrowing=$withoutBorrowing}
}

# O6 is valued at the restructuring event rather than with a continuing-business terminal value.
function BuildRestructuring([decimal]$financingShare) {
    $openingDebt = $debtCarrying
    $revenue1 = D '6500'
    $preSbc1 = D '0'
    $sbc1 = $revenue1 * (D '0.060')
    $da1 = $revenue1 * (D '0.050')
    $ebit1 = $preSbc1 - $sbc1 - $da1
    $interest1 = $openingDebt * (D '0.0325')
    $ni1 = $ebit1 - $interest1
    $ppe1 = $revenue1 * (D '0.006')
    $wc1 = $revenue1 * (D '-0.010')
    $software1 = $revenue1 * (D '0.025')
    $other1 = $revenue1 * (D '0.020')
    $netInv1 = $ppe1 - $da1 + $wc1 + $software1 + $other1
    $borrow1 = $financingShare * $netInv1
    $ocf1 = $ni1 + $da1 - $ppe1 - $wc1 - $software1 - $other1 + $borrow1
    $debt2 = $openingDebt + $borrow1

    $stubFraction = D '0.3333333333333333333333333333'
    $revenue2 = (D '5500') * $stubFraction
    $preSbc2 = $revenue2 * (D '-0.040')
    $sbc2 = $revenue2 * (D '0.060')
    $da2 = $revenue2 * (D '0.050')
    $ebit2 = $preSbc2 - $sbc2 - $da2
    $interest2 = $debt2 * (D '0.060') * $stubFraction
    $ni2 = $ebit2 - $interest2
    $ppe2 = $revenue2 * (D '0.006')
    $wc2 = $revenue2 * (D '-0.010')
    $software2 = $revenue2 * (D '0.025')
    $other2 = $revenue2 * (D '0.020')
    $netInv2 = $ppe2 - $da2 + $wc2 + $software2 + $other2
    $borrow2 = $financingShare * $netInv2
    $ocf2 = $ni2 + $da2 - $ppe2 - $wc2 - $software2 - $other2 + $borrow2

    $df1 = (D '1') + $r
    # The second receipt is at the assumed March 15, 2028 event, 16 months after valuation.
    $dfEvent = [decimal]([math]::Pow([double]((D '1')+$r), (16.0/12.0)))
    $unfloored = $excessAssets + $ocf1/$df1 + $ocf2/$dfEvent # recovery for old common = zero
    $floored = if ($unfloored -lt 0) { D '0' } else { $unfloored }
    return [pscustomobject]@{
        Rows=@(
            [pscustomobject]@{Period='P1'; EndDate='2027-11-15'; Revenue=$revenue1; PreSbc=$preSbc1; SBC=$sbc1; DA=$da1; EBIT=$ebit1; Interest=$interest1; NI=$ni1; PPE=$ppe1; WC=$wc1; Software=$software1; Other=$other1; NetBorrow=$borrow1; OwnerCash=$ocf1; DebtEnd=$debt2},
            [pscustomobject]@{Period='P2 stub'; EndDate='2028-03-15'; Revenue=$revenue2; PreSbc=$preSbc2; SBC=$sbc2; DA=$da2; EBIT=$ebit2; Interest=$interest2; NI=$ni2; PPE=$ppe2; WC=$wc2; Software=$software2; Other=$other2; NetBorrow=$borrow2; OwnerCash=$ocf2; DebtEnd=$debt2+$borrow2}
        ); Unfloored=$unfloored; Floored=$floored
    }
}

$o6WithBorrowing = BuildRestructuring $L
$o6WithoutBorrowing = BuildRestructuring (D '0')

# Validation checks.
$probabilitySum = D '0'
foreach ($spec in $specs) { $probabilitySum += $spec.Probability }
$probabilitySum += D '0.01'
if ($probabilitySum -ne (D '1.00')) { throw "Probabilities sum to $probabilitySum" }
if ($r -ne (D '0.0956')) { throw "Hurdle rate mismatch: $r" }

Write-Output 'CONSTANTS'
Write-Output ('Treasury={0}; ERP={1}; r={2}; shares={3}; excess assets={4}; invested capital={5}; debt={6}; L={7}' -f (Pct $treasury10y),(Pct $impliedErp),(Pct $r),(M $shares),(M $excessAssets),(M $openingInvestedCapital),(M $debtCarrying),(Pct $L))
Write-Output ('Operating assets={0}; non-debt operating liabilities={1}; customer reserve funded share={2}' -f (M $operatingAssets),(M $nonDebtOperatingLiabilities),(Pct $customerReserveFundedShare))
Write-Output ''
Write-Output 'PERIOD 1 REFERENCE'
Write-Output ('Revenue guidance {0}-{1}, midpoint {2}; adjusted EBITDA guidance {3}-{4}, midpoint {5}; midpoint margin {6}' -f (M $guideRevenueLow),(M $guideRevenueHigh),(M $guideRevenueMid),(M $guideEbitdaLow),(M $guideEbitdaHigh),(M $guideEbitdaMid),(Pct $guideMarginMid))
Write-Output ('Q3 annualized: revenue {0}; adjusted EBITDA {1} ({2}); normalized PPE capex {3}; D&A {4}; tax {5}' -f (M $q3RevenueRunRate),(M $q3AdjustedEbitdaRunRate),(Pct $q3AdjustedMargin),(M $q3PpeRunRateNormalized),(M $q3DaRunRate),(M $q3TaxRunRate))
Write-Output ('Prediction revenue target for P1 overlap: {0}-{1}, midpoint {2}' -f (M $predictionTargetLow),(M $predictionTargetHigh),(M $predictionTargetMid))
Write-Output ''

foreach ($pair in $results) {
    $result = $pair.WithBorrowing
    $spec = $result.Spec
    Write-Output (('{0} {1}') -f $spec.ID,$spec.Name)
    Write-Output 'DRIVERS: P | End | Sportsbook rev | Core sports volume $bn | NRM | Prediction rev | Prediction volume $bn | Take | iGaming rev | Other rev | Total rev'
    foreach ($x in $result.Rows) {
        Write-Output (('{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10}') -f $x.Period,$x.EndDate,(M $x.Sportsbook),(M $x.SportsVolume),(Pct $x.Nrm),(M $x.Prediction),(M $x.PredictionVolume),(Pct $x.PredTake),(M $x.IGaming),(M $x.OtherRevenue),(M $x.Revenue))
    }
    Write-Output 'P&L/OWNER CASH: P | Revenue | Pre-SBC EBITDA | SBC | EBITDA after SBC | D&A | EBIT | Interest | Tax | Net income | PPE | WC inv | Software/licenses | Other reinv | Net borrowing | Owner cash'
    foreach ($x in $result.Rows) {
        Write-Output (('{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15}') -f $x.Period,(M $x.Revenue),(M $x.PreSbcEbitda),(M $x.SBC),(M $x.Ebitda),(M $x.DA),(M $x.EBIT),(M $x.Interest),(M $x.Tax),(M $x.NetIncome),(M $x.PPE),(M $x.WCI),(M $x.Software),(M $x.OtherReinvestment),(M $x.NetBorrowing),(M $x.OwnerCash))
    }
    Write-Output 'BALANCE/DCF: P | Opening IC | Net investment | Ending IC | Operating cash | Core WC | Customer net liability | Productive capital | Opening debt | Ending debt | Owner cash'
    foreach ($x in $result.Rows) {
        Write-Output (('{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10}') -f $x.Period,(M $x.OpeningIC),(M $x.NetInvestment),(M $x.EndingIC),(M $x.OperatingCash),(M $x.CoreWC),(M $x.CustomerNet),(M $x.ProductiveCapital),(M $x.OpeningDebt),(M $x.EndingDebt),(M $x.OwnerCash))
    }
    $t = $result.Terminal
    Write-Output ('TERMINAL: revenue={0}; pre-SBC margin={1}; EBITDA={2}; D&A={3}; PPE={4}; WC={5}; software={6}; other reinv={7}; net investment={8}; owner cash={9}; reinvestment rate={10}; RONIC={11}; BS RONIC={12}' -f (M $t.Revenue),(Pct $t.PreSbcMargin),(M $t.Ebitda),(M $t.DA),(M $t.PPE),(M $t.WCI),(M $t.Software),(M $t.OtherReinvestment),(M $t.NetInvestment),(M $t.OwnerCash),(Pct $t.ReinvestmentRate),(Pct $t.ImpliedRONIC),(Pct $t.BalanceSheetRONIC))
    $equityUnfloored = $result.Value.EquityUnfloored
    $equity = FloorZero $equityUnfloored
    $perShare = $equity / $shares
    $noBorrowPerShare = (FloorZero $pair.WithoutBorrowing.Value.EquityUnfloored) / $shares
    $lowRatePerShare = (FloorZero $result.LowRateValue.EquityUnfloored) / $shares
    $highRatePerShare = (FloorZero $result.HighRateValue.EquityUnfloored) / $shares
    $preFadePerShare = (FloorZero $result.PreFadeValue.EquityUnfloored) / $shares
    Write-Output ('VALUE: PV flows={0}; terminal value at P10={1}; PV terminal={2}; equity unfloored={3}; equity reported={4}; per share={5}; no-borrow per share={6}; r-100bp={7}; r+100bp={8}; P6-ratios sensitivity={9}' -f (M $result.Value.PVFlows),(M $result.Value.TerminalValue),(M $result.Value.PVTerminal),(M $equityUnfloored),(M $equity),(PerShare $perShare),(PerShare $noBorrowPerShare),(PerShare $lowRatePerShare),(PerShare $highRatePerShare),(PerShare $preFadePerShare))
    Write-Output ''
}

Write-Output 'O6 Capital Restructuring'
Write-Output 'P | End | Revenue | Pre-SBC EBITDA | SBC | D&A | EBIT | Interest | Net income | PPE | WC inv | Software | Other reinv | Net borrowing | Owner cash | Ending debt'
foreach ($x in $o6WithBorrowing.Rows) {
    Write-Output (('{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15}') -f $x.Period,$x.EndDate,(M $x.Revenue),(M $x.PreSbc),(M $x.SBC),(M $x.DA),(M $x.EBIT),(M $x.Interest),(M $x.NI),(M $x.PPE),(M $x.WC),(M $x.Software),(M $x.Other),(M $x.NetBorrow),(M $x.OwnerCash),(M $x.DebtEnd))
}
Write-Output ('VALUE: old-common recovery=0; unfloored equity={0}; reported equity={1}; per share={2}; no-borrow per share={3}' -f (M $o6WithBorrowing.Unfloored),(M $o6WithBorrowing.Floored),(PerShare ($o6WithBorrowing.Floored/$shares)),(PerShare ($o6WithoutBorrowing.Floored/$shares)))

$weighted = D '0'
foreach ($pair in $results) {
    $weighted += ((FloorZero $pair.WithBorrowing.Value.EquityUnfloored) / $shares) * $pair.WithBorrowing.Spec.Probability
}
$weighted += ($o6WithBorrowing.Floored / $shares) * (D '0.01')
Write-Output ''
Write-Output ('Probability-weighted scenario value per share={0}' -f (PerShare $weighted))
