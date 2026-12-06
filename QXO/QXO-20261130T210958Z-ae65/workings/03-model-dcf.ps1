param([switch]$Compact)
$ErrorActionPreference = 'Stop'

# USD millions and millions of shares. All rates and ratios are decimals.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$valuationDate = [datetime]'2026-11-30'
$caseOrder = @('W1','W2','W3','W4')
$weights = @{ W1=[decimal]0.30; W2=[decimal]0.45; W3=[decimal]0.20; W4=[decimal]0.05 }
$cashMin = [decimal]350
$taxRate = [decimal]0.26
$federalRate = [decimal]0.21
$taxableSBCGap = [decimal]0.15
$interestLimit = [decimal]0.30
$nolCap = [decimal]50
$nolFraction = [decimal]0.80
$openingNOL = [decimal]102.5
$openingInterestCF = [decimal]0
$dtlRunoffRate = [decimal]0.24
$faceDebt = [decimal]9100
$financeLeases = [decimal]192
$debtCoupon = ([decimal]579.65 + $financeLeases * [decimal]0.0638) / ($faceDebt + $financeLeases)
$accruedInterest = [decimal]124
$filedDebtCarrying = [decimal]8978
$filedAssets = [decimal]34470
$filedLiabilities = [decimal]15847
$filedCash = [decimal]528
$filedPrepaid = [decimal]210
$restricted = [decimal]26
$filedAR = [decimal]2817
$filedInventory = [decimal]2542
$filedRebates = [decimal]629
$filedAP = [decimal]1743
$filedAccruals = [decimal]1252
$filedPPE = [decimal]1240
$filedGoodwill = [decimal]14536
$filedIntangibles = [decimal]10767
$filedROU = [decimal]1119
$filedOpLease = [decimal]1107
$filedOtherAssets = [decimal]82
$filedOtherLiab = [decimal]153
$filedDTL = [decimal]2422

# Instruments from research. Optional Series A and C and cashless warrants are
# allocated as separate claims. Series B uses the maximum ordinary settlement.
$issued = [decimal]1039.958653
$preFunded = [decimal]42
$seriesBUnits = [decimal]11.5
$seriesBMax = [decimal]3.0303
$awards = [decimal]33.4
$aShares = [decimal]219.010074
$aPreference = [decimal]1000
$aDividend = [decimal]90
$bPreference = [decimal]575
$bDividend = [decimal]31.625
$bConversion = [datetime]'2028-05-15'
$cPreference = [decimal]3000
$cDividend = [decimal]142.5
$cPrice = [decimal]23.25
$warrantShares = [decimal[]]@(109.505037,54.7525185,54.7525185)
$warrantStrike = [decimal[]]@(4.566,6.849,13.698)

# Matched-scope fiscal 2026 forecast. Segment order is Beacon, Kodiak,
# TopBuild installation, TopBuild external specialty distribution, software.
$actual9mFull = [decimal]13433
$actual9mSoftware = [decimal]45
$actualOwnedKodiak = [decimal]1184
$actualOwnedTopBuild = [decimal]1644
$missingKodiakQ1 = [decimal]531.4
$reported9mSales = [decimal]9871
$topInstallationShare = [decimal]3182.853 / [decimal]5409.086
$q4Forecast = [decimal[]]@(2300,565,905,655,15)
$decShare = [decimal]0.28
$stubGross = [decimal]0.276
$stubSGA = [decimal]0.181
$stubSBC = [decimal]0.013
$stubIntegration = [decimal]0.004
$stubDep = [decimal]0.0165
$stubCapex = [decimal]0.015
$q4LegacyAmort = [decimal]288
$projectedLegacyAmort = [decimal[]]@(1152,1100,1074,1074,1050,1000,950,850,650,450,300)
$octNovWorkCapitalRelease = [decimal]175
$octNovCashTaxes = [decimal]36
$octNovOtherCashInterest = [decimal]40
$octSecuredCoupon = [decimal]2250 * [decimal]0.0675 / [decimal]2
$octNovAPaid = [decimal]23
$octNovBPaid = $bDividend / [decimal]4

# Period inputs as percentages. Growth rows are separate drivers by product
# group. Price assumptions are interpolated to mature price realization.
$cases = @{
    W1 = @{
        Name='Integrated Platform'; G=[decimal]0.0275; R=[decimal]0.13
        Growth=@(
            ,([decimal[]]@(4,5,5.5,5,4.5,4,3.6,3.2,3,2.9))
            ,([decimal[]]@(3,4,4.8,4.8,4.3,3.8,3.5,3.1,2.9,2.8))
            ,([decimal[]]@(4.5,5.5,6,5.7,5,4.5,4,3.5,3.2,3))
            ,([decimal[]]@(6,6.5,6.5,6,5.4,4.8,4.3,3.7,3.4,3.1))
            ,([decimal[]]@(2.5,2.5,2.5,2.5,2.5,2.4,2.4,2.3,2.3,2.2)))
        PriceFirst=[decimal[]]@(2.2,1.5,1.8,2,2); PriceLast=[decimal]2
        GrossBase=[decimal[]]@(25.7,28.8,32.8,26.5,40.5)
        GrossShift=[decimal[]]@(0,0.35,0.7,1.05,1.35,1.55,1.60,1.55,1.45,1.35)
        SGA=[decimal[]]@(17.2,16.95,16.65,16.4,16.20,16.05,16,16,16.05,16.10)
        SBC=[decimal[]]@(1.10,1.05,1,.95,.90,.85,.85,.85,.85,.85)
        Integration=[decimal[]]@(.55,.42,.35,.26,.20,.15,.10,.08,.06,.05)
        Dep=[decimal[]]@(1.65,1.65,1.63,1.60,1.57,1.54,1.50,1.48,1.46,1.45)
        Capex=[decimal[]]@(1.75,1.85,1.85,1.80,1.75,1.70,1.65,1.60,1.57,1.55)
        WC=[decimal[]]@(16.5,16.1,15.8,15.6,15.4,15.25,15.2,15.2,15.2,15.2)
        MNA=[decimal[]]@(0,0,100,150,200,200,175,100,0,0)
        Refi=[decimal]0.0625
    }
    W2 = @{
        Name='Local Operators'; G=[decimal]0.025; R=[decimal]0.11
        Growth=@(
            ,([decimal[]]@(2,2.5,3,3.1,3,2.9,2.8,2.7,2.6,2.55))
            ,([decimal[]]@(.5,1.5,2.6,3.25,3.4,3.2,3,2.8,2.65,2.55))
            ,([decimal[]]@(1.2,2,3,3.5,3.4,3.2,2.95,2.8,2.7,2.6))
            ,([decimal[]]@(3.4,3.5,3.7,3.7,3.5,3.3,3.1,2.9,2.8,2.7))
            ,([decimal[]]@(1.5,1.6,1.7,1.8,1.9,2,2,2,2,2)))
        PriceFirst=[decimal[]]@(1.8,.5,1.4,1.9,1.4); PriceLast=[decimal]1.9
        GrossBase=[decimal[]]@(25.2,28.2,32.2,26.0,40.5)
        GrossShift=[decimal[]]@(0,.12,.26,.36,.45,.50,.50,.48,.43,.40)
        SGA=[decimal[]]@(17.55,17.40,17.25,17.10,17.02,16.95,16.92,16.93,16.96,17)
        SBC=[decimal[]]@(1.10,1.05,1,.95,.90,.85,.85,.85,.85,.85)
        Integration=[decimal[]]@(.47,.35,.25,.16,.12,.09,.07,.05,.05,.05)
        Dep=[decimal[]]@(1.65,1.63,1.61,1.59,1.57,1.55,1.53,1.52,1.52,1.52)
        Capex=[decimal[]]@(1.55,1.58,1.60,1.62,1.62,1.61,1.60,1.60,1.60,1.60)
        WC=[decimal[]]@(17.4,17.3,17.2,17.15,17.1,17.05,17,17,17,17)
        MNA=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Refi=[decimal]0.0675
    }
    W3 = @{
        Name='Local Share Loss'; G=[decimal]0.02; R=[decimal]0
        Growth=@(
            ,([decimal[]]@(-3.5,-2,-.5,1,1.5,1.8,1.9,2,2,2))
            ,([decimal[]]@(-4,-3,-1,.5,1.4,1.75,1.9,2,2,2))
            ,([decimal[]]@(-2.5,-2,0,.6,1.3,1.7,1.8,1.9,2,2))
            ,([decimal[]]@(1,.5,1,1.3,1.6,1.8,2,2,2,2))
            ,([decimal[]]@(0,.5,1,1.3,1.5,1.6,1.7,1.8,1.8,1.8)))
        PriceFirst=[decimal[]]@(.5,-.5,.8,1.2,1); PriceLast=[decimal]1.8
        GrossBase=[decimal[]]@(24.1,27.5,30.7,24.8,40.0)
        GrossShift=[decimal[]]@(0,-.18,-.25,-.20,-.08,0,.04,.06,.06,.05)
        SGA=[decimal[]]@(18.1,18.25,18.15,17.95,17.8,17.7,17.65,17.65,17.65,17.65)
        SBC=[decimal[]]@(1.10,1.05,.95,.90,.85,.80,.80,.80,.80,.80)
        Integration=[decimal[]]@(.55,.58,.45,.32,.21,.13,.09,.07,.06,.05)
        Dep=[decimal[]]@(1.68,1.66,1.63,1.60,1.58,1.56,1.55,1.55,1.55,1.55)
        Capex=[decimal[]]@(1.40,1.30,1.30,1.35,1.40,1.45,1.50,1.55,1.58,1.60)
        WC=[decimal[]]@(19,19.1,18.8,18.5,18.25,18.1,18.0,17.95,17.9,17.9)
        MNA=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Refi=[decimal]0.0875
    }
}
$prefadeYear = 6
$acquisitionRevPerCost = [decimal]1.25
$acquisitionWC = [decimal]0.10
$acquisitionPPE = [decimal]0.10
$acquisitionIntangible = [decimal]0.30
$acquisitionGoodwill = [decimal]0.50
$acquiredLife = [decimal]10
$originalDebtInput = [decimal[]]@(1500,2250,850,3000,1500,192)
$originalCoupons = [decimal[]]@(.065,.0675,.059,.059,.06875,.0638)
$originalMaturityPeriods = @(5,6,6,7,8,7)
$annualTermAmortization = [decimal]30
$w1SweepFraction = [decimal]0.35
$w1SweepYears = 6
$distressYear = 4
$distressAR = [decimal]0.75
$distressStock = [decimal]0.65
$distressRebate = [decimal]0.50
$distressPrepaid = [decimal]0.15
$distressPPE = [decimal]0.50
$distressIntangible = [decimal]0.18
$distressOther = [decimal]0.20
$distressFees = [decimal]250
$beaconICInputs23 = [decimal[]]@(1823.5,80,2192.3,10,26.2,100.3,-84)
$beaconICInputs24 = [decimal[]]@(1992.5,148.1,2481.2,12.8,38.9,134.9,-74.3)
$beaconHistoricalEBIT = [decimal]665.4
$full2025ProFormaEBIT = [decimal]-212.2
$full2025ProFormaAmort = [decimal]1217.6

function Sum-Decimal([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    $total
}

$check = [decimal]1
for ($i=0; $i -lt 2; $i++) { $check *= [decimal]1.10 }
if ([decimal]121 / $check -ne [decimal]100) { throw 'Known discount check failed.' }
$r = $treasury + $erp
if ((Sum-Decimal @($weights.Values)) -ne [decimal]1) { throw 'Invalid weights.' }
$debtAtStart = $faceDebt + $financeLeases
$shares = $issued + $preFunded + $seriesBUnits * $seriesBMax + $awards
$cShares = $cPreference / $cPrice
$grossShares = $shares + $aShares + $cShares + (Sum-Decimal $warrantShares)
$filedExcess = $filedCash - $cashMin
$operatingLiabilities = $filedLiabilities - $filedDebtCarrying - $financeLeases - $accruedInterest
$filedIC = $filedAssets - $filedExcess - $operatingLiabilities
$L = $debtAtStart / $filedIC
$filedWC = $filedAR + $filedInventory + $filedRebates + $filedPrepaid - $filedAP - ($filedAccruals - $accruedInterest)
$top9m = $actualOwnedTopBuild + ($actual9mFull - $reported9mSales - $missingKodiakQ1)
$kodiak9m = $actualOwnedKodiak + $missingKodiakQ1
$beacon9m = $actual9mFull - $actual9mSoftware - $kodiak9m - $top9m
$nineMonths = @($beacon9m, $kodiak9m, ($top9m*$topInstallationShare), ($top9m*(1-$topInstallationShare)), $actual9mSoftware)
$fiscalBase = [decimal[]]@(for ($s=0; $s -lt 5; $s++) { $nineMonths[$s] + $q4Forecast[$s] })
$fiscalBaseRevenue = Sum-Decimal $fiscalBase
$q4Sales = Sum-Decimal $q4Forecast
$octNovSales = $q4Sales * (1-$decShare)
$octNovEBITDA = $octNovSales * ($stubGross-$stubSGA-$stubSBC-$stubIntegration)
$octNovCapex = $octNovSales * $stubCapex
$octNovDep = $octNovSales * $stubDep
$octNovAmort = $q4LegacyAmort * (1-$decShare)
$octNovInterest = $octSecuredCoupon + $octNovOtherCashInterest
$cashAtStart = $filedCash + $octNovEBITDA + $octNovWorkCapitalRelease - $octNovCashTaxes -
    $octNovCapex - $octNovInterest - $octNovAPaid - $octNovBPaid
$excess = $cashAtStart - $cashMin
$openingWC = $filedWC - $octNovWorkCapitalRelease
$openingPPE = $filedPPE + $octNovCapex - $octNovDep
$openingIntangibles = $filedIntangibles - $octNovAmort
$openingDTL = $filedDTL - $octNovAmort * $dtlRunoffRate
$finPayable = $accruedInterest + $debtAtStart*$debtCoupon/[decimal]6 - $octNovInterest
# Detailed working capital components are proportionally scaled by the modeled
# gross asset and trade liability relationship, with restricted cash held fixed.
$opAccruals = $filedAccruals - $accruedInterest
$wcAdjustable = $filedWC - $restricted
$fixedOperatingNet = $filedROU + $filedOtherAssets - $filedOpLease - $filedOtherLiab
$openingCommon = $cashMin + $openingWC + $openingPPE + $openingIntangibles + $filedGoodwill +
    $fixedOperatingNet - $openingDTL - $debtAtStart - $finPayable - $aPreference - $bPreference - $cPreference

function Get-ClaimAllocation([decimal]$OwnerValue, [decimal]$PrefAPV, [decimal]$PrefCPV) {
    # Cash flows already service A and C. Allocate only their incremental
    # as-converted value and the intrinsic value of legacy ordinary warrants.
    # The root uses model value and contractual strikes, never a market quote.
    if ($OwnerValue -le 0) {
        return [pscustomobject]@{ PerShare=$OwnerValue/$shares; Optional=0; AExtra=0; CExtra=0; Warrants=0 }
    }
    $low = [decimal]0
    $high = $OwnerValue / $shares
    for ($iter=0; $iter -lt 100 -and ($high-$low) -gt [decimal]0.000000000001; $iter++) {
        $test = ($low+$high)/[decimal]2
        $aExtra = [math]::Max([decimal]0, $test*$aShares-$PrefAPV)
        $cExtra = [math]::Max([decimal]0, $test*$cShares-$PrefCPV)
        $w = [decimal]0
        for ($j=0; $j -lt 3; $j++) { $w += $warrantShares[$j]*[math]::Max([decimal]0,$test-$warrantStrike[$j]) }
        if ($test*$shares+$aExtra+$cExtra+$w -gt $OwnerValue) { $high=$test } else { $low=$test }
    }
    $perShare = ($low+$high)/[decimal]2
    $aExtra = [math]::Max([decimal]0,$perShare*$aShares-$PrefAPV)
    $cExtra = [math]::Max([decimal]0,$perShare*$cShares-$PrefCPV)
    $w = [decimal]0
    for ($j=0; $j -lt 3; $j++) { $w += $warrantShares[$j]*[math]::Max([decimal]0,$perShare-$warrantStrike[$j]) }
    [pscustomobject]@{ PerShare=$perShare; Optional=$aExtra+$cExtra+$w; AExtra=$aExtra; CExtra=$cExtra; Warrants=$w }
}

function Invoke-Case([string]$ID, [decimal]$Discount, [bool]$NoNewDebt, [bool]$FreezeRatios) {
    $c = $cases[$ID]
    $terminalR = $c.R
    if ($terminalR -eq 0) { $terminalR = $Discount }
    $growth = $c.G
    $factor = [decimal]1
    $pv = [decimal]0
    $prefDiscount = [decimal]0
    $debt = $debtAtStart
    $originalDebt = $originalDebtInput.Clone()
    $refinancedDebt = [decimal]0
    $marketDebtRate = $c.Refi
    $working = $openingWC
    $minimumCash = $cashMin
    $operatingLeaseNet = $filedROU-$filedOpLease
    $ppe = $openingPPE
    $oldAmortizable = $openingIntangibles - [decimal]1
    $newAmortizable = [decimal]0
    $goodwill = $filedGoodwill
    $dtl = $openingDTL
    $equity = $openingCommon
    $bClaim = $bPreference
    $nol = $openingNOL
    $interestCF = $openingInterestCF
    $segment = $fiscalBase.Clone()
    $lastRevenue = $fiscalBaseRevenue
    $acquisitionPrevious = [decimal]0
    $newIntangiblesGross = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $close = $valuationDate.AddYears($year)
        $priorDate = $valuationDate.AddYears($i)
        $fadeIndex = $i
        if ($FreezeRatios) { $fadeIndex = [math]::Min($i, $prefadeYear-1) }
        $factor *= (1+$Discount)
        $decRevenue = [decimal]0
        $year27Revenue = [decimal]0
        $gross = [decimal]0
        $priceRates = [decimal[]]::new(5)
        $volumeRates = [decimal[]]::new(5)
        $cashReinvest = $c.MNA[$i]
        $incremental = ($cashReinvest+$acquisitionPrevious)*$acquisitionRevPerCost/[decimal]2
        $acquisitionPrevious = $cashReinvest
        for ($j=0; $j -lt 5; $j++) {
            $segmentGrowth = $c.Growth[$j][$i]/[decimal]100
            $priceRates[$j] = ($c.PriceFirst[$j] + ($c.PriceLast-$c.PriceFirst[$j])*[decimal]$i/[decimal]9)/[decimal]100
            $volumeRates[$j] = (1+$segmentGrowth)/(1+$priceRates[$j])-1
            $segment[$j] *= (1+$priceRates[$j])*(1+$volumeRates[$j])
            if ($j -eq 3) { $segment[$j] += $incremental }
            $margin = ($c.GrossBase[$j]+$c.GrossShift[$fadeIndex])/[decimal]100
            if ($i -eq 0) {
                $dec = $q4Forecast[$j]*$decShare
                $remainder = $segment[$j] - $dec*(1+$segmentGrowth)
                $decRevenue += $dec
                $year27Revenue += $remainder
                $segment[$j] = $dec+$remainder
                $gross += $remainder*$margin+$dec*$stubGross
            } else {
                $gross += $segment[$j]*$margin
            }
        }
        $revenue = Sum-Decimal $segment
        $mainRevenue = $revenue-$decRevenue
        $sga = $mainRevenue*$c.SGA[$fadeIndex]/100 + $decRevenue*$stubSGA
        $sbc = $mainRevenue*$c.SBC[$fadeIndex]/100 + $decRevenue*$stubSBC
        $integration = $mainRevenue*$c.Integration[$fadeIndex]/100 + $decRevenue*$stubIntegration
        $dep = $mainRevenue*$c.Dep[$fadeIndex]/100 + $decRevenue*$stubDep
        $capex = $mainRevenue*$c.Capex[$fadeIndex]/100 + $decRevenue*$stubCapex
        if ($i -eq 0) { $scheduledLegacy = $q4LegacyAmort*$decShare + $projectedLegacyAmort[0]*[decimal]11/[decimal]12 }
        else { $scheduledLegacy = ($projectedLegacyAmort[$i-1]+[decimal]11*$projectedLegacyAmort[$i])/[decimal]12 }
        $legacyAmort = [math]::Min($oldAmortizable,$scheduledLegacy)
        $oldAmortizable -= $legacyAmort
        $newAmort = [math]::Min($newAmortizable + $cashReinvest*$acquisitionIntangible,
            ($newIntangiblesGross+$cashReinvest*$acquisitionIntangible/[decimal]2)/$acquiredLife)
        $newAmortizable += $cashReinvest*$acquisitionIntangible - $newAmort
        $newIntangiblesGross += $cashReinvest*$acquisitionIntangible
        $amort = $legacyAmort+$newAmort
        $da = $dep+$amort
        $ebitda = $gross-$sga-$sbc-$integration
        $ebita = $ebitda-$dep
        if ($FreezeRatios -and $year -gt $prefadeYear) {
            $frozenEBITA = $revenue*$rows[$prefadeYear-1].EBITAMargin
            $mixAdjustment = $frozenEBITA-$ebita
            $gross += $mixAdjustment
            $ebitda += $mixAdjustment
            $ebita = $frozenEBITA
        }
        $ebit = $ebita-$amort
        $interest = $refinancedDebt*$marketDebtRate
        for ($j=0; $j -lt $originalDebt.Count; $j++) { $interest += $originalDebt[$j]*$originalCoupons[$j] }
        $deductible = [math]::Min($interest+$interestCF,[math]::Max([decimal]0,($ebitda+$sbc*$taxableSBCGap)*$interestLimit))
        $interestCF += $interest-$deductible
        $taxable = $ebita+$sbc*$taxableSBCGap-$deductible
        $nolUsed = [math]::Min($nol,[math]::Min($nolCap,[math]::Max([decimal]0,$taxable)*$nolFraction))
        $nol -= $nolUsed+[math]::Min([decimal]0,$taxable)
        $cashTax = [math]::Max([decimal]0,[math]::Max([decimal]0,$taxable)*$taxRate-$nolUsed*$federalRate)
        $deferredTax = -[math]::Min($dtl,$legacyAmort*$dtlRunoffRate)
        $dtl += $deferredTax
        $preferredB = [decimal]0
        if ($priorDate -lt $bConversion) {
            $lastDividendDate = $close
            if ($bConversion -lt $close) { $lastDividendDate=$bConversion }
            $preferredB=$bDividend*[decimal]($lastDividendDate-$priorDate).Days/[decimal]($close-$priorDate).Days
        }
        $prefs = $aDividend+$cDividend+$preferredB
        $netCommon = $ebit-$interest-$cashTax-$prefs
        $bookCommon = $netCommon-$deferredTax
        $nextWC = $revenue*$c.WC[$fadeIndex]/100
        $wcInvestment = $nextWC-$working-$cashReinvest*$acquisitionWC
        $working = $nextWC
        $scale = $revenue/$fiscalBaseRevenue
        $nextCash = $cashMin*$scale
        $rou = $filedROU*$scale
        $operatingLease = $filedOpLease*$scale
        $nextLeaseNet = $rou-$operatingLease
        $otherReinvestment = $cashReinvest+$nextCash-$minimumCash+$nextLeaseNet-$operatingLeaseNet
        $minimumCash = $nextCash
        $operatingLeaseNet = $nextLeaseNet
        $netInvest = $capex-$da+$wcInvestment+$otherReinvestment
        $borrowing = $L*$netInvest
        if ($NoNewDebt) { $borrowing = [math]::Min([decimal]0,$borrowing) }
        $sweep = [decimal]0
        if ($ID -eq 'W1' -and $year -le $w1SweepYears) {
            $sweep = [math]::Min($originalDebt[2]+$originalDebt[3],
                [math]::Max([decimal]0,($netCommon-$netInvest+$borrowing)*$w1SweepFraction))
            $borrowing -= $sweep
        }
        # Scheduled repayment plus any additional cash paydown. Any scheduled
        # amount beyond net paydown replaces principal within the net debt rule.
        $scheduled = [math]::Min($annualTermAmortization,$originalDebt[3])
        $originalDebt[3] -= $scheduled
        $refinancedDebt += $scheduled
        $repayment = [math]::Max([decimal]0,-$borrowing)
        foreach ($tranche in @(3,2)) {
            $prepayment = [math]::Min($repayment,$originalDebt[$tranche])
            $originalDebt[$tranche] -= $prepayment
            $repayment -= $prepayment
        }
        $refinancedDebt += [math]::Max([decimal]0,$borrowing)
        # Original term loans and refinanced debt are the prepayable pool.
        # Cash distributions retain any scheduled net paydown above that pool.
        $refiPaydown = [math]::Min($repayment,$refinancedDebt)
        $refinancedDebt -= $refiPaydown
        if ($repayment -gt $refiPaydown) { $borrowing += $repayment-$refiPaydown }
        for ($j=0; $j -lt $originalDebt.Count; $j++) {
            if ($year -eq $originalMaturityPeriods[$j]) {
                $refinancedDebt += $originalDebt[$j]
                $originalDebt[$j] = [decimal]0
            }
        }
        $borrowing = [math]::Max(-$debt,$borrowing)
        $debt += $borrowing
        if ([math]::Abs($debt-$refinancedDebt-(Sum-Decimal $originalDebt)) -gt [decimal]0.00001) {
            throw "Debt roll failed for $ID year $year."
        }
        $owner = $netCommon-$netInvest+$borrowing
        $pv += $owner/$factor
        $prefDiscount += [decimal]1/$factor
        $ppe += $capex-$dep+$cashReinvest*$acquisitionPPE
        $goodwill += $cashReinvest*$acquisitionGoodwill
        $intangible = $oldAmortizable+$newAmortizable+[decimal]1
        $bReclass = [decimal]0
        if ($bClaim -gt 0 -and $close -ge $bConversion) { $bReclass=$bClaim; $bClaim=0 }
        $equity += $bookCommon-$owner+$bReclass
        $wcScale = ($working-$restricted)/$wcAdjustable
        $ar = $filedAR*$wcScale
        $inventory = $filedInventory*$wcScale
        $rebate = $filedRebates*$wcScale
        $prepaid = ($filedPrepaid-$restricted)*$wcScale+$restricted
        $ap = $filedAP*$wcScale
        $accrual = $opAccruals*$wcScale
        $assets = $minimumCash+$ar+$inventory+$rebate+$prepaid+$ppe+$intangible+$goodwill+$rou+$filedOtherAssets
        $claims = $ap+$accrual+$dtl+$operatingLease+$filedOtherLiab+$debt+$finPayable+$aPreference+$bClaim+$cPreference+$equity
        if ([math]::Abs($assets-$claims) -gt [decimal]0.00001) { throw "Balance failed for $ID year ${year}: $($assets-$claims)" }
        $row = [pscustomobject]@{
            ID=$ID; Period=$year; End=$close.ToString('yyyy-MM-dd'); Beacon=$segment[0]; Kodiak=$segment[1]
            Installation=$segment[2]; Specialty=$segment[3]; Software=$segment[4]; Revenue=$revenue
            Growth=$revenue/$lastRevenue-1; Gross=$gross; SGA=$sga; SBC=$sbc; Integration=$integration
            EBITDA=$ebitda; EBITA=$ebita; EBIT=$ebit; Dep=$dep; Amort=$amort; DA=$da; Interest=$interest
            CashTax=$cashTax; Taxable=$taxable; NOL=$nol; NOLUsed=$nolUsed; InterestCarry=$interestCF
            BookTax=$cashTax+$deferredTax; Preferred=$prefs; BookNetCommon=$bookCommon; NetCommon=$netCommon
            Capex=$capex; WCInvestment=$wcInvestment; Other=$otherReinvestment; MNA=$cashReinvest
            NetInvestment=$netInvest; Borrow=$borrowing
            Owner=$owner; PVCF=$owner/$factor; Factor=$factor; Cash=$minimumCash; AR=$ar; Inventory=$inventory
            Rebates=$rebate; Prepaid=$prepaid; AP=$ap; Accrual=$accrual; WC=$working; PPE=$ppe
            Intangibles=$intangible; Goodwill=$goodwill; ROU=$rou; OtherAssets=$filedOtherAssets
            OperatingLeases=$operatingLease; OtherLiabilities=$filedOtherLiab; DTL=$dtl; FinPayable=$finPayable
            Debt=$debt; Sweep=$sweep; RefinancedDebt=$refinancedDebt
            A=$aPreference; B=$bClaim; C=$cPreference; CommonEquity=$equity; Assets=$assets
            Claims=$claims; BalanceError=$assets-$claims; PriceRates=$priceRates; VolumeRates=$volumeRates
            DecRevenue=$decRevenue; NextFYRevenue=$year27Revenue; EBITAMargin=$ebita/$revenue
        }
        $rows.Add($row)
        $lastRevenue=$revenue
    }

    $final = $rows[9]
    $terminalRevenue = $final.Revenue*(1+$growth)
    $terminalEBITA = $terminalRevenue*$final.EBITAMargin
    $terminalSBC = $final.SBC*(1+$growth)
    $terminalNOPAT = $terminalEBITA-($terminalEBITA+$terminalSBC*$taxableSBCGap)*$taxRate
    $terminalNetInvestment = $growth/$terminalR*$terminalNOPAT
    $terminalCapex = $final.Capex*(1+$growth)
    $terminalDep = $final.Dep*(1+$growth)
    $terminalWC = $final.WC*$growth
    $terminalOther = $terminalNetInvestment-($terminalCapex-$terminalDep+$terminalWC)
    $terminalBorrow = $L*$terminalNetInvestment
    if ($NoNewDebt) { $terminalBorrow=[decimal]0 }
    $terminalInterest = $debt*$marketDebtRate
    $terminalATI = ($final.EBITDA*(1+$growth)+$terminalSBC*$taxableSBCGap)*$interestLimit
    $terminalDeductible = [math]::Min($terminalInterest,$terminalATI)
    $terminalTax = [math]::Max([decimal]0,($terminalEBITA+$terminalSBC*$taxableSBCGap-$terminalDeductible)*$taxRate)
    $terminalNetIncome = $terminalEBITA-$terminalInterest-$terminalTax-$aDividend-$cDividend
    $terminalOwner = $terminalNetIncome-$terminalNetInvestment+$terminalBorrow
    $terminalValue = $terminalOwner/($Discount-$growth)
    $tvPV = $terminalValue/$factor
    # Fixed preferred dividends stay level after the explicit period. The
    # prescribed Gordon calculation grows all components of year-11 FCFE.
    $fixedDividendTrueUp = ($aDividend+$cDividend)*(1/($Discount-$growth)-1/$Discount)/$factor
    $prefAPV = $aDividend*($prefDiscount+1/$Discount/$factor)
    $prefCPV = $cDividend*($prefDiscount+1/$Discount/$factor)
    $ownerValue = $pv+$tvPV+$excess
    $claims = Get-ClaimAllocation $ownerValue $prefAPV $prefCPV
    $flatClaims = Get-ClaimAllocation ($ownerValue+$fixedDividendTrueUp) $prefAPV $prefCPV
    $raw = ($ownerValue-$claims.Optional)/$shares
    [pscustomobject]@{
        ID=$ID; Discount=$Discount; Rows=$rows; G=$growth; R=$terminalR; TerminalRevenue=$terminalRevenue
        TerminalEBITA=$terminalEBITA; TerminalNOPAT=$terminalNOPAT; ShareReinvest=$growth/$terminalR
        TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNI=$terminalNetIncome
        TerminalNetInv=$terminalNetInvestment; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner
        TerminalCapex=$terminalCapex; TerminalDep=$terminalDep; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TV=$terminalValue; PVTV=$tvPV; PVYears=$pv; PVA=$prefAPV; PVC=$prefCPV
        Excess=$excess; Optional=$claims.Optional; OptionA=$claims.AExtra; OptionC=$claims.CExtra
        Warrants=$claims.Warrants; CorporatePool=$ownerValue; PrefFlatTrueUp=$fixedDividendTrueUp
        Raw=$raw; Floored=[math]::Max([decimal]0,$raw); FlatPreferredValue=[math]::Max([decimal]0,$flatClaims.PerShare)
    }
}

$distressWCScale = ($openingWC-$restricted)/$wcAdjustable
$grossRecovery = $cashAtStart+$restricted+($filedAR*$distressAR+$filedInventory*$distressStock+
    $filedRebates*$distressRebate+($filedPrepaid-$restricted)*$distressPrepaid)*$distressWCScale+$openingPPE*$distressPPE+
    $openingIntangibles*$distressIntangible+$filedOtherAssets*$distressOther
$beforeCommon = $grossRecovery-$distressFees-($filedAP+$opAccruals)*$distressWCScale-$filedOtherLiab-
    $finPayable-$debtAtStart-$aPreference-$cPreference
$recoveryDF = [decimal]1
for ($i=0; $i -lt $distressYear; $i++) { $recoveryDF *= 1+$r }
$recoveryRaw = $beforeCommon/$shares/$recoveryDF
$recoveryValue = [math]::Max([decimal]0,$recoveryRaw)
$beaconROIC = $beaconHistoricalEBIT*(1-$taxRate)/
    (((Sum-Decimal $beaconICInputs23)+(Sum-Decimal $beaconICInputs24))/2)
$results = @{}
$valueRows = foreach ($id in $caseOrder[0..2]) {
    $base=Invoke-Case $id $r $false $false
    if ([math]::Abs($base.Rows[9].Growth-$base.G) -gt [decimal]0.02) {
        throw "Year-ten growth is outside the long-run tolerance for $id."
    }
    $lo=Invoke-Case $id ($r-[decimal]0.01) $false $false
    $hi=Invoke-Case $id ($r+[decimal]0.01) $false $false
    $zero=Invoke-Case $id $r $true $false
    $freeze=Invoke-Case $id $r $false $true
    $results[$id]=$base
    [pscustomobject]@{
        ID=$id; Name=$cases[$id].Name; Probability=$weights[$id]; Raw=$base.Raw; Value=$base.Floored
        Minus100=$lo.Floored; Plus100=$hi.Floored; NoNewBorrowing=$zero.Floored; Frozen=$freeze.Floored
    }
}
$valueRows += [pscustomobject]@{
    ID='W4'; Name='Creditor Restructuring'; Probability=$weights.W4; Raw=$recoveryRaw; Value=$recoveryValue
    Minus100=$recoveryValue; Plus100=$recoveryValue; NoNewBorrowing=$recoveryValue; Frozen=$recoveryValue
}
$weighted = [decimal]0
foreach ($v in $valueRows) { $weighted += $v.Probability*$v.Value }

[pscustomobject]@{
    Rate=$r; Treasury=$treasury; ERP=$erp; Shares=$shares; AllGrossShares=$grossShares
    SeptInvestedCapital=$filedIC; L=$L; OpeningDebt=$debtAtStart; CashAtValuation=$cashAtStart
    MinCash=$cashMin; Excess=$excess; OpenWC=$openingWC; OpenPPE=$openingPPE
    OpenIntangibles=$openingIntangibles; OpenDTL=$openingDTL; OpenFinanceAccrual=$finPayable
    OpenCommonEquity=$openingCommon; Q4Sales=$q4Sales; OctNovSales=$octNovSales
    OctNovEBITDA=$octNovEBITDA; OctNovCapex=$octNovCapex; OctNovInterest=$octNovInterest
    FiscalBase=($fiscalBase -join '/'); BeaconHistoricalROIC=$beaconROIC
    QXOProFormaROICProxy=($full2025ProFormaEBIT+$full2025ProFormaAmort)*(1-$taxRate)/$filedIC
    W4GrossRecovery=$grossRecovery; W4UnflooredAtRecovery=$beforeCommon; Weighted=$weighted
} | Format-List

foreach ($id in $caseOrder[0..2]) {
    $case=$results[$id]
    $case | Select-Object * -ExcludeProperty Rows | Format-List
    $case.Rows | Format-Table Period,Beacon,Kodiak,Installation,Specialty,Software,Revenue,Gross,SGA,SBC,Integration,EBITAMargin,EBIT,BookNetCommon -AutoSize
    $case.Rows | Format-Table Period,Interest,BookTax,CashTax,Preferred,NetCommon,Dep,Amort,Capex,WCInvestment,Other,NetInvestment,Borrow,Owner,PVCF -AutoSize
    $case.Rows | Format-Table Period,WC,PPE,Intangibles,Goodwill,DTL,Debt,B,CommonEquity,Assets,Claims,BalanceError -AutoSize
    if (-not $Compact) {
        $case.Rows | Format-Table Period,AR,Inventory,Rebates,Prepaid,AP,Accrual,NOL,NOLUsed,InterestCarry,FinPayable,PriceRates,VolumeRates -AutoSize
    }
}
$valueRows | Format-Table ID,Name,Probability,Raw,Value,Minus100,Plus100,NoNewBorrowing,Frozen -AutoSize

