$ErrorActionPreference = 'Stop'

# USD millions. Import the stated forecast drivers only, with no old formulas or output.
$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$driverBlock = [regex]::Match($source, '(?ms)^\$treasury\s*=.*?(?=^function Sum-Decimal)')
if (!$driverBlock.Success) { throw 'Forecast input block not found.' }
. ([scriptblock]::Create($driverBlock.Value))

# These are the independently checked refute adjustments in source order.
$leaseCalendar = [decimal[]]@(21,67,53,38,24,4,4,4)
$ablCommitment = [decimal]2000
$lettersOfCredit = [decimal]129
$ablFeeRate = [decimal]0.002
$ablMaturity = [datetime]'2030-04-29'
$ablIssueAsset = [decimal]13
$tailUpperBound = 500
$arithmeticTolerance = [decimal]0.000001
$grossVerdictStress = [decimal]81
$comparisonValue = [decimal]4.9770902929564518767947913157

function Total($Items) {
    $sum = [decimal]0
    foreach ($item in $Items) { $sum += $item }
    $sum
}

function Factor([decimal]$Discount,[int]$Length) {
    $value = [decimal]1
    for ($j=0; $j -lt $Length; $j++) { $value *= 1 + $Discount }
    $value
}

if ([decimal]121 / (Factor ([decimal]0.10) 2) -ne [decimal]100) { throw 'Known check failed.' }
$discountRate = $treasury + $erp
$shareUnits = $issued + $preFunded + ($seriesBUnits * $seriesBMax) + $awards
$faceSeptember = $faceDebt+$financeLeases
$operatingCurrentAccrual = $filedAccruals-$accruedInterest
$septemberTradeCapital = $filedAR+$filedInventory+$filedRebates+$filedPrepaid-$filedAP-$operatingCurrentAccrual
$acquiredTopStub = $actual9mFull-$reported9mSales-$missingKodiakQ1
$topYtd = $actualOwnedTopBuild+$acquiredTopStub
$matchedSales = [decimal[]]@(
    ($actual9mFull-$actual9mSoftware-$actualOwnedKodiak-$missingKodiakQ1-$topYtd+$q4Forecast[0]),
    ($actualOwnedKodiak+$missingKodiakQ1+$q4Forecast[1]),
    ($topYtd*$topInstallationShare+$q4Forecast[2]),
    ($topYtd-$topYtd*$topInstallationShare+$q4Forecast[3]),
    ($actual9mSoftware+$q4Forecast[4]))
$matchedTotal = $actual9mFull + (Total $q4Forecast)
$sepCapital = $filedAssets-$filedCash+$cashMin-$filedLiabilities+$filedDebtCarrying+$financeLeases+$accruedInterest
$stubRevenue = (Total $q4Forecast)*(1-$decShare)
$stubCashInterest = $octSecuredCoupon+$octNovOtherCashInterest
$financeAccrual = $accruedInterest+$faceSeptember*$debtCoupon/6-$stubCashInterest

function New-Opening([int]$Revision) {
    $amortized = $q4LegacyAmort*(1-$decShare)
    if ($Revision -ge 1) { $amortized = $q4LegacyAmort*2/3 }
    $leasePrincipal = [decimal]0
    if ($Revision -ge 2) { $leasePrincipal = $leaseCalendar[0]*2/3 - $financeLeases*$originalCoupons[5]/6 }
    $other = $filedOtherAssets
    $capital = $sepCapital
    if ($Revision -ge 5) { $other -= $ablIssueAsset; $capital -= $ablIssueAsset }
    $cash = $filedCash+$octNovWorkCapitalRelease-$octNovCashTaxes-$stubCashInterest-$octNovAPaid-$octNovBPaid - $leasePrincipal
    $cash += $stubRevenue*($stubGross-$stubSGA-$stubSBC-$stubIntegration-$stubCapex)
    [pscustomobject]@{ Cash=$cash; Debt=$faceSeptember-$leasePrincipal; Lease=$financeLeases-$leasePrincipal; Trade=$septemberTradeCapital-$octNovWorkCapitalRelease;
        PPE=$filedPPE+$stubRevenue*($stubCapex-$stubDep); Intangibles=$filedIntangibles-$amortized;
        Deferred=$filedDTL-$amortized*$dtlRunoffRate; DecAmort=$q4LegacyAmort-$amortized; L=$faceSeptember/$capital;
        Capital=$capital; Other=$other }
}

function Common-Value([decimal]$Pool,[decimal]$Discount) {
    if ($Pool -le 0) { return $Pool/$shareUnits }
    $lower = [decimal]0
    $upper = $Pool/$shareUnits
    $cUnits = $cPreference/$cPrice
    for ($step=0; $step -lt 110; $step++) {
        $test = ($lower+$upper)/2
        $total = $test*$shareUnits
        $total += [math]::Max([decimal]0, $test*$aShares-$aDividend/$Discount)
        $total += [math]::Max([decimal]0, $test*$cUnits-$cDividend/$Discount)
        for ($j=0; $j -lt $warrantShares.Count; $j++) {
            $total += [math]::Max([decimal]0, $test-$warrantStrike[$j])*$warrantShares[$j]
        }
        if ($total -gt $Pool) { $upper = $test } else { $lower = $test }
    }
    ($lower+$upper)/2
}

function Get-Recovery([int]$Revision,[decimal]$Discount) {
    $begin = New-Opening $Revision
    $scale = ($begin.Trade-$restricted)/($septemberTradeCapital-$restricted)
    $tradeProceeds = $scale*($filedAR*$distressAR+$filedInventory*$distressStock+$filedRebates*$distressRebate+($filedPrepaid-$restricted)*$distressPrepaid)
    $gross = $begin.Cash+$restricted+$tradeProceeds+$begin.PPE*$distressPPE+$begin.Intangibles*$distressIntangible+$begin.Other*$distressOther
    $senior = ($filedAP+$operatingCurrentAccrual)*$scale+$filedOtherLiab+$distressFees+$financeAccrual+$begin.Debt+$aPreference+$cPreference
    $raw = ($gross-$senior)/((Factor $Discount $distressYear)*$shareUnits)
    [pscustomobject]@{ ID='W4'; Raw=$raw; Value=[math]::Max([decimal]0,$raw); GrossRecovery=$gross; PriorClaims=$senior; Year=$distressYear }
}

function Project([string]$Id,[int]$Revision,[decimal]$Discount,[switch]$NoNewDebt,[switch]$Freeze) {
    $settings = $cases[$Id]
    $begin = New-Opening $Revision
    $balance = $originalDebtInput.Clone()
    $balance[5] = $begin.Lease
    $newDebt = [decimal]0
    $openingDebt = $begin.Debt
    $forecastSegment = $matchedSales.Clone()
    $prevTrade = $begin.Trade
    $prevScale = [decimal]1
    $legacy = $begin.Intangibles-1
    $tuckInBasis = [decimal]0
    $tuckInUnamortized = [decimal]0
    $pastDeal = [decimal]0
    $property = $begin.PPE
    $goodwill = $filedGoodwill
    $dtl = $begin.Deferred
    $carry = $openingInterestCF
    $availableNol = $openingNOL
    $priorBClaim = $bPreference
    $bookEquity = $cashMin+$prevTrade+$property+$begin.Intangibles+$goodwill+$filedROU-$filedOpLease+$begin.Other-
        $filedOtherLiab-$dtl-$begin.Debt-$financeAccrual-$aPreference-$cPreference-$priorBClaim
    $flows = [System.Collections.Generic.List[object]]::new()
    $pv = [decimal]0
    $factor = [decimal]1

    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $factor *= 1+$Discount
        $from = $valuationDate.AddYears($i)
        $through = $valuationDate.AddYears($year)
        $costIndex = $i
        if ($Freeze) { $costIndex = [math]::Min($i,$prefadeYear-1) }
        $deal = $settings.MNA[$i]
        $dec = [decimal]0
        $gross = [decimal]0
        for ($s=0; $s -lt $forecastSegment.Count; $s++) {
            $rateOfChange = $settings.Growth[$s][$i]/100
            $firstDec = [decimal]0
            if ($i -eq 0) { $firstDec = $q4Forecast[$s]*$decShare }
            $salesFromGrowth = ($forecastSegment[$s]-$firstDec)*(1+$rateOfChange)
            if ($s -eq 3) { $salesFromGrowth += ($deal+$pastDeal)*$acquisitionRevPerCost/2 }
            $forecastSegment[$s] = $firstDec+$salesFromGrowth
            $gross += $firstDec*$stubGross+$salesFromGrowth*($settings.GrossBase[$s]+$settings.GrossShift[$costIndex])/100
            $dec += $firstDec
        }
        $sales = Total $forecastSegment
        $janNov = $sales-$dec
        $sga = $dec*$stubSGA+$janNov*$settings.SGA[$costIndex]/100
        $sbc = $dec*$stubSBC+$janNov*$settings.SBC[$costIndex]/100
        $integration = $dec*$stubIntegration+$janNov*$settings.Integration[$costIndex]/100
        $physicalDep = $dec*$stubDep+$janNov*$settings.Dep[$costIndex]/100
        $capex = $dec*$stubCapex+$janNov*$settings.Capex[$costIndex]/100
        $costTotal = $sga+$sbc+$integration
        $grossBeforeFreezeAdjustment = $gross
        if ($Freeze -and $year -gt $prefadeYear) {
            $anchor = $flows[$prefadeYear-1]
            $gross = $costTotal+$physicalDep+$sales*$anchor.EBITA/$anchor.Sales
        }
        $ebitda = $gross-$costTotal
        $ebita = $ebitda-$physicalDep
        $newAsset = $deal*$acquisitionIntangible
        $newAmort = [math]::Min($tuckInUnamortized+$newAsset,($tuckInBasis+$newAsset/2)/$acquiredLife)
        $tuckInBasis += $newAsset
        $tuckInUnamortized += $newAsset-$newAmort
        $decLegacy = $begin.DecAmort
        if ($i -gt 0) { $decLegacy = $projectedLegacyAmort[$i-1]/12 }
        $targetLegacy = $decLegacy+$projectedLegacyAmort[$i]*11/12
        $syntheticCapex = [decimal]0
        if ($Freeze -and $year -gt $prefadeYear -and $Revision -ge 7) {
            $targetLegacy = $sales*$anchor.DA/$anchor.Sales-$physicalDep-$newAmort
            $syntheticCapex = [math]::Max([decimal]0,$targetLegacy-$legacy)
            if ($syntheticCapex -gt $capex) { throw 'Frozen amortization exceeds available asset funding.' }
        }
        $oldAmort = [math]::Min($targetLegacy,$legacy+$syntheticCapex)
        $legacy += $syntheticCapex-$oldAmort
        $da = $physicalDep+$oldAmort+$newAmort
        $ebit = $ebitda-$da

        $interest = $newDebt*$settings.Refi
        for ($j=0; $j -lt $balance.Count; $j++) { $interest += $originalCoupons[$j]*$balance[$j] }
        $fee = [decimal]0
        if ($Revision -ge 5 -and $from -lt $ablMaturity) {
            $expiry = $through
            if ($ablMaturity -lt $through) { $expiry=$ablMaturity }
            $fee = ($ablCommitment-$lettersOfCredit)*$ablFeeRate*[decimal]($expiry-$from).Days/[decimal]($through-$from).Days
        }
        $taxableSbc = $sbc*$taxableSBCGap
        $carryAndInterest = $carry+$interest
        $carry = [math]::Max([decimal]0,$carryAndInterest-[math]::Max([decimal]0,($ebitda+$taxableSbc)*$interestLimit))
        $preNol = $ebita+$taxableSbc-($carryAndInterest-$carry)-$fee
        $claimNol = [math]::Min($availableNol,[math]::Min($nolCap,[math]::Max([decimal]0,$preNol)*$nolFraction))
        $availableNol += [math]::Max([decimal]0,-$preNol)-$claimNol
        $tax = [math]::Max([decimal]0,$preNol*$taxRate-$claimNol*$federalRate)
        $bCash = [decimal]0
        if ($from -lt $bConversion) {
            $bEnds = $through
            if ($bConversion -lt $through) { $bEnds=$bConversion }
            $bCash = $bDividend*[decimal]($bEnds-$from).Days/[decimal]($through-$from).Days
        }
        $commonIncome = $ebit-$interest-$fee-$tax-$aDividend-$cDividend-$bCash
        $trade = $sales*$settings.WC[$costIndex]/100
        $tradeUse = $trade-$prevTrade-$deal*$acquisitionWC
        $currentScale = $sales/$matchedTotal
        $otherUse = $deal+($currentScale-$prevScale)*($cashMin+$filedROU-$filedOpLease)
        $netUse = $capex-$da+$tradeUse+$otherUse
        $debtFlow = $begin.L*$netUse
        if ($NoNewDebt) { $debtFlow = [math]::Min([decimal]0,$debtFlow) }
        if ($Id -eq 'W1' -and $year -le $w1SweepYears) {
            $sweep = [math]::Max([decimal]0, ($commonIncome-$netUse+$debtFlow)*$w1SweepFraction)
            $debtFlow -= [math]::Min($sweep,$balance[2]+$balance[3])
        }

        # Reconcile scheduled principal, refinancing and the discretionary sweep as three cash movements.
        $termPrincipal = [math]::Min($annualTermAmortization,$balance[3])
        $balance[3] -= $termPrincipal
        $leasePrincipal = [decimal]0
        if ($Revision -ge 2 -and $year -lt $leaseCalendar.Count) {
            $priorMonth = $leaseCalendar[$i]/12
            if ($year -eq 1) { $priorMonth = $leaseCalendar[0]/3 }
            $leasePrincipal = [math]::Min($balance[5],[math]::Max([decimal]0,$priorMonth+$leaseCalendar[$year]*11/12-$balance[5]*$originalCoupons[5]))
            $balance[5] -= $leasePrincipal
        }
        $afterSchedule = $debtFlow+$termPrincipal+$leasePrincipal
        if ($Revision -lt 2) { $newDebt += $termPrincipal; $afterSchedule = $debtFlow }
        $paydown = [math]::Max([decimal]0,-$afterSchedule)
        $newDebt += [math]::Max([decimal]0,$afterSchedule)
        foreach ($tranche in @(3,2)) {
            $settled = [math]::Min($balance[$tranche],$paydown)
            $balance[$tranche] -= $settled
            $paydown -= $settled
        }
        $settled = [math]::Min($newDebt,$paydown)
        $newDebt -= $settled
        $debtFlow += $paydown-$settled
        for ($j=0; $j -lt $balance.Count; $j++) {
            if ($year -eq $originalMaturityPeriods[$j]) { $newDebt += $balance[$j]; $balance[$j] = 0 }
        }
        $closeDebt = (Total $balance)+$newDebt
        if ([math]::Abs($closeDebt-$openingDebt-$debtFlow) -gt $arithmeticTolerance) { throw "Debt does not roll for $Id P$year." }
        $openingDebt = $closeDebt
        $owner = $commonIncome-$netUse+$debtFlow
        $pv += $owner/$factor

        $bookCredit = [math]::Min($dtl,($oldAmort-$syntheticCapex)*$dtlRunoffRate)
        $dtl -= $bookCredit
        $closingBClaim = $priorBClaim
        if ($through -ge $bConversion) { $closingBClaim = [decimal]0 }
        $bookEquity += $commonIncome+$bookCredit-$owner+$priorBClaim-$closingBClaim
        $priorBClaim = $closingBClaim
        $property += $capex-$syntheticCapex-$physicalDep+$deal*$acquisitionPPE
        $goodwill += $deal*$acquisitionGoodwill
        $tradeScale = ($trade-$restricted)/($septemberTradeCapital-$restricted)
        $assets = ($cashMin+$filedROU)*$currentScale+($filedAR+$filedInventory+$filedRebates+$filedPrepaid-$restricted)*$tradeScale+$restricted+
            $property+$goodwill+$begin.Other+$legacy+$tuckInUnamortized+1
        $claims = $filedOpLease*$currentScale+($filedAP+$operatingCurrentAccrual)*$tradeScale+$filedOtherLiab+$dtl+$financeAccrual+
            $closeDebt+$aPreference+$cPreference+$closingBClaim+$bookEquity
        if ([math]::Abs($assets-$claims) -gt $arithmeticTolerance) { throw "Balance does not roll for $Id P$year." }
        if ($Freeze -and $year -gt $prefadeYear -and $Revision -ge 7) {
            foreach ($line in @(@($ebit,$anchor.EBIT),@($da,$anchor.DA),@($capex,$anchor.Capex),@($trade,$anchor.Trade))) {
                if ([math]::Abs($line[0]/$sales-$line[1]/$anchor.Sales) -gt $arithmeticTolerance) { throw "Ratio not frozen for $Id P$year." }
            }
        }
        $flows.Add([pscustomobject]@{ Period=$year; Date=$through; Sales=$sales; EBIT=$ebit; EBITA=$ebita; EBITDA=$ebitda; DA=$da;
                Gross=$gross; OriginalGross=$grossBeforeFreezeAdjustment; OpCosts=$costTotal; SBC=$sbc; Trade=$trade; Capex=$capex;
                Owner=$owner; Debt=$closeDebt; NetIncome=$commonIncome; TaxCarry=$carry; NOL=$availableNol; BalanceGap=$assets-$claims })
        $prevTrade = $trade
        $prevScale = $currentScale
        $pastDeal = $deal
    }

    $end = $flows[9]
    $g = $settings.G
    $return = $settings.R
    if ($return -eq 0) { $return = $Discount }
    $ebita11 = $end.EBITA*(1+$g)
    $pretax11 = $ebita11+$end.SBC*$taxableSBCGap*(1+$g)
    $interestRoom11 = $interestLimit*($end.EBITDA+$end.SBC*$taxableSBCGap)*(1+$g)
    $nopat11 = $ebita11-$pretax11*$taxRate
    $investment11 = $nopat11*$g/$return
    $borrowing11 = $begin.L*$investment11
    if ($NoNewDebt) { $borrowing11 = 0 }
    $interest11 = $end.Debt*$settings.Refi
    $tax11 = [math]::Max([decimal]0,($pretax11-[math]::Min($interestRoom11,$interest11))*$taxRate)
    $dividend = $aDividend+$cDividend
    $owner11 = $ebita11-$investment11+$borrowing11-$interest11-$tax11-$dividend
    $tv = $owner11/($Discount-$g)
    $growingTaxesLessInterest = [decimal]0
    $couponAdjustment = [decimal]0
    if ($Revision -ge 3) {
        $couponAdjustment = $dividend/($Discount-$g)-$dividend/$Discount
        $tv += $couponAdjustment
    }
    if ($Revision -ge 4) {
        $taxCarry = [decimal]0
        $taxNol = [decimal]0
        if ($Revision -ge 6) { $taxCarry=$end.TaxCarry; $taxNol=$end.NOL }
        $scale = [decimal]1
        $tailDF = [decimal]1
        $actualInterestAndTax = [decimal]0
        for ($j=1; $j -le $tailUpperBound; $j++) {
            $tailDF *= 1+$Discount
            $closingBorrowings = $end.Debt + ($borrowing11/$g)*($scale-1)
            $iCash = $closingBorrowings*$settings.Refi
            $iAllowed = [math]::Min($iCash+$taxCarry,$interestRoom11*$scale)
            if ($Revision -ge 6) { $taxCarry += $iCash-$iAllowed }
            $taxable = $pretax11*$scale-$iAllowed
            $nolTake = [math]::Min($taxNol,[math]::Min($nolCap,[math]::Max([decimal]0,$taxable)*$nolFraction))
            $taxNol -= $nolTake
            $tCash = [math]::Max([decimal]0,$taxable*$taxRate-$nolTake*$federalRate)
            $actualInterestAndTax += ($iCash+$tCash)/$tailDF
            $scale *= 1+$g
        }
        $growingTaxesLessInterest = ($interest11+$tax11)/($Discount-$g)-$actualInterestAndTax
        $tv += $growingTaxesLessInterest
    }
    $equityPool = $pv+$tv/$factor+$begin.Cash-$cashMin
    $rawValue = Common-Value $equityPool $Discount
    [pscustomobject]@{ ID=$Id; Rows=$flows; Raw=$rawValue; Value=[math]::Max([decimal]0,$rawValue); Excess=$begin.Cash-$cashMin; Pool=$equityPool;
        PVExplicit=$pv; PVTerminal=$tv/$factor; PreferredPV=$couponAdjustment/$factor; InterestAndTaxPV=$growingTaxesLessInterest/$factor;
        P11NOPAT=$nopat11; P11NetInvestment=$investment11; P11Owner=$owner11; DiscountDivisor=$factor }
}

$replications = @{}
$stages = foreach ($revision in 0..7) {
    $values = [ordered]@{ Revision=$revision }
    $weighted = [decimal]0
    foreach ($id in $caseOrder) {
        if ($id -eq 'W4') { $result=Get-Recovery $revision $discountRate }
        else { $result=Project $id $revision $discountRate }
        $replications["$revision/$id"]=$result
        $values[$id]=$result.Value
        $weighted += $result.Value*$weights[$id]
    }
    $values.Weighted=$weighted
    [pscustomobject]$values
}
if ([math]::Abs($stages[7].Weighted-$comparisonValue) -gt $arithmeticTolerance) { throw 'Compare portfolio value mismatch.' }
$stages | Format-Table -AutoSize
for ($k=1; $k -lt $stages.Count; $k++) {
    Write-Output ('R{0} weighted effect {1}' -f ($k+1),($stages[$k].Weighted-$stages[$k-1].Weighted).ToString('+0.000000;-0.000000;0.000000'))
}
New-Opening 7 | Format-List

$sensitivityRows = [System.Collections.Generic.List[object]]::new()
$freezeFix = [System.Collections.Generic.List[object]]::new()
$verdictWeighted = [decimal]0
foreach ($id in $caseOrder[0..2]) {
    $base = $replications["7/$id"]
    $lo = Project $id 7 ($discountRate-[decimal]0.01)
    $hi = Project $id 7 ($discountRate+[decimal]0.01)
    $noDebt = Project $id 7 $discountRate -NoNewDebt
    $freeze = Project $id 7 $discountRate -Freeze
    $oldFreeze = Project $id 6 $discountRate -Freeze
    $verdictWeighted += $weights[$id]*[math]::Max([decimal]0,(Common-Value ($base.Pool-$grossVerdictStress) $discountRate))
    $sensitivityRows.Add([pscustomobject]@{ ID=$id; Minus100=$lo.Value.ToString('0.00'); Plus100=$hi.Value.ToString('0.00');
        NoDebt=$noDebt.Value.ToString('0.00'); Frozen=$freeze.Value.ToString('0.00'); PriorFreeze=$oldFreeze.Value.ToString('0.00') })
    foreach ($row in $freeze.Rows | Where-Object Period -gt $prefadeYear) {
        $freezeFix.Add([pscustomobject]@{ ID=$id; Period=$row.Period; BeforeGross=$row.OriginalGross.ToString('0.00');
            AfterGross=$row.Gross.ToString('0.00'); OperatingCosts=$row.OpCosts.ToString('0.00'); EBITDA=$row.EBITDA.ToString('0.00');
            OldResidual=($row.OriginalGross-$row.OpCosts-$row.EBITDA).ToString('0.00') })
    }
    $base | Select-Object * -ExcludeProperty Rows | Format-List
    $base.Rows[0] | Format-List Period,Date,Sales,Debt,Owner,BalanceGap
    $base.Rows[9] | Format-List Period,Date,Sales,Debt,Owner,TaxCarry,BalanceGap
}
$replications['7/W4'] | Format-List
$sensitivityRows | Format-Table -AutoSize
$freezeFix | Format-Table -AutoSize
[pscustomobject]@{ C12Diagnostic=$verdictWeighted; C12DiagnosticEffect=$verdictWeighted-$stages[7].Weighted;
    C12AppliedEffect=[decimal]0; R7W3TaxCarryPV=$replications['6/W3'].InterestAndTaxPV-$replications['5/W3'].InterestAndTaxPV } | Format-List

# Verify the source repair across the actual refute report generator.
$reviewFolder = $PSScriptRoot
$refuteCode = Get-Content -LiteralPath (Join-Path $reviewFolder '04-refute-recompute.ps1') -Raw
$refuteDefinitions = [regex]::Match($refuteCode,'(?ms)^\$ErrorActionPreference\s*=.*?(?=^\$caseSnapshots\s*=)')
if (!$refuteDefinitions.Success) { throw 'Refute definitions unavailable.' }
$refuteModuleText = $refuteDefinitions.Value.Replace('$PSScriptRoot','$reviewFolder')
$upstreamFreeze = & {
    . ([scriptblock]::Create($refuteModuleText))
    foreach ($key in $caseOrder[0..2]) { Reconstruct $key $rate 7 Freeze }
}
foreach ($s in $upstreamFreeze) {
    $expected = $sensitivityRows | Where-Object ID -eq $s.ID
    if ($s.Value.ToString('0.00') -ne $expected.Frozen) { throw "Updated freeze value mismatch for $($s.ID)." }
    foreach ($row in $s.Rows | Where-Object Period -gt $prefadeYear) {
        $independent = $freezeFix | Where-Object { $_.ID -eq $s.ID -and $_.Period -eq $row.Period }
        if ([math]::Abs($row.Gross-$row.SGA-$row.SBC-$row.Integration-$row.EBITDA) -gt $arithmeticTolerance -or
            $row.Gross.ToString('0.00') -ne $independent.AfterGross) {
            throw "Frozen gross schedule still disagrees for $($s.ID) P$($row.Period)."
        }
    }
}

function Read-ReportSection([string]$Report,[string]$Title) {
    $section = [regex]::Match($Report, '(?ms)^## '+[regex]::Escape($Title)+'\s*\r?\n(?<body>.*?)(?=^## |\z)')
    if (!$section.Success) { throw "Missing $Title section." }
    $section.Groups['body'].Value
}

$invariant = [System.Globalization.CultureInfo]::InvariantCulture
$outcomePattern = '(?m)^\| (W[1-4]) \| ([^|]+?) \| (0\.\d\d) \| \$([\d.]+) \|'
$previousBefore = Get-Content -LiteralPath (Join-Path $reviewFolder '..\04-refute.md') -Raw -Encoding UTF8
$previousAfter = Get-Content -LiteralPath (Join-Path $reviewFolder '..\05-compare.md') -Raw -Encoding UTF8
$rebuildRows = [System.Collections.Generic.List[object]]::new()
foreach ($key in $caseOrder) {
    $name = 'Creditor Restructuring'
    if ($key -ne 'W4') { $name = $cases[$key].Name }
    $rebuildRows.Add([pscustomobject]@{ ID=$key; Name=$name; Probability=$weights[$key];
        Value=[decimal]::Round($replications["7/$key"].Value,2,[MidpointRounding]::AwayFromZero) })
}
$reportedWeight = [decimal]0
$printedValue = [decimal]0
foreach ($row in $rebuildRows) {
    if ($row.Probability -le 0 -or $row.Probability % [decimal]0.05 -ne 0) { throw "Invalid probability for $($row.ID)." }
    $reportedWeight += $row.Probability
    $printedValue += $row.Probability*$row.Value
}
if ([math]::Abs($reportedWeight-1) -gt [decimal]0.000000001) { throw 'Printed weights fail tolerance.' }
$printedRound = [decimal]::Round($printedValue,2,[MidpointRounding]::AwayFromZero)
if ($printedRound -ne [decimal]::Round($stages[7].Weighted,2,[MidpointRounding]::AwayFromZero)) { throw 'Printed values do not sum to the rounded full model.' }

foreach ($prior in @($previousBefore,$previousAfter)) {
    $priorOutcomes = Read-ReportSection $prior 'Outcome table'
    $matches = [regex]::Matches($priorOutcomes,$outcomePattern)
    if ($matches.Count -ne $rebuildRows.Count) { throw 'Missing or duplicate prior outcomes.' }
    for ($i=0; $i -lt $rebuildRows.Count; $i++) {
        $row = $rebuildRows[$i]
        $parts = $matches[$i].Groups
        if ($parts[1].Value -cne $row.ID -or $parts[2].Value -cne $row.Name -or
            [decimal]::Parse($parts[3].Value,$invariant) -ne $row.Probability -or [decimal]::Parse($parts[4].Value,$invariant) -ne $row.Value) {
            throw "Published outcome mismatch for $($row.ID)."
        }
    }
    if (!$priorOutcomes.Contains('$'+$printedRound.ToString('0.00',$invariant))) { throw 'Published weighted total mismatch.' }
}

$arrow = [char]0x2192
$logPattern = '(?m)^\| ([RC]\d+) \| (W[1-4]) \| (0\.\d\d) '+$arrow+' (0\.\d\d) \| \$([\d.]+) '+$arrow+' \$([\d.]+) \|'
$beforeLog = [regex]::Matches((Read-ReportSection $previousBefore 'Change log'),$logPattern)
$afterLog = [regex]::Matches((Read-ReportSection $previousAfter 'Change log'),$logPattern)
$checkedPriorChanges = @{}
foreach ($entry in $beforeLog) {
    $parts = $entry.Groups
    $step = [int]$parts[1].Value.Substring(1)-1
    $key = $parts[2].Value
    $beforeValue = [decimal]::Round($replications["$($step-1)/$key"].Value,2,[MidpointRounding]::AwayFromZero)
    $afterValue = [decimal]::Round($replications["$step/$key"].Value,2,[MidpointRounding]::AwayFromZero)
    if ([decimal]::Parse($parts[3].Value,$invariant) -ne $weights[$key] -or [decimal]::Parse($parts[4].Value,$invariant) -ne $weights[$key] -or
        [decimal]::Parse($parts[5].Value,$invariant) -ne $beforeValue -or [decimal]::Parse($parts[6].Value,$invariant) -ne $afterValue) {
        throw "Invalid refute change log for $($parts[1].Value) $key."
    }
    $unique = "$step/$key"
    if ($checkedPriorChanges.ContainsKey($unique)) { throw "Duplicate change log row for $unique." }
    $checkedPriorChanges[$unique]=$true
}
for ($step=1; $step -lt $stages.Count; $step++) {
    foreach ($key in $caseOrder) {
        $changed = [math]::Abs($replications["$step/$key"].Value-$replications["$($step-1)/$key"].Value) -gt $arithmeticTolerance
        if ($changed -ne $checkedPriorChanges.ContainsKey("$step/$key")) { throw "Refute change log coverage mismatch for $step/$key." }
    }
}
$compareIds = @{}
foreach ($entry in $afterLog) {
    $parts = $entry.Groups
    $key = $parts[2].Value
    $current = $rebuildRows | Where-Object ID -eq $key
    if ($parts[1].Value -ne 'C12' -or $compareIds.ContainsKey($key) -or
        [decimal]::Parse($parts[3].Value,$invariant) -ne $current.Probability -or [decimal]::Parse($parts[4].Value,$invariant) -ne $current.Probability -or
        [decimal]::Parse($parts[5].Value,$invariant) -ne $current.Value -or [decimal]::Parse($parts[6].Value,$invariant) -ne $current.Value) {
        throw "Invalid compare change log for $key."
    }
    $compareIds[$key]=$true
}
if ($compareIds.Count -ne $rebuildRows.Count) { throw 'C12 condition coverage mismatch.' }

$jsonRows = foreach ($row in $rebuildRows) {
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $row.Name,$row.Probability.ToString('0.00',$invariant),$row.Value.ToString('0.00',$invariant)
}
$jsonText = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $jsonText
if ($parsed.Count -ne $rebuildRows.Count) { throw 'JSON array length mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $item=$parsed[$i]
    $row=$rebuildRows[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $item.name -cne $row.Name -or
        [decimal]$item.probability -ne $row.Probability -or [decimal]$item.fair_value -ne $row.Value) { throw "JSON mismatch for $($row.ID)." }
}
[pscustomobject]@{ ProbabilityTotal=$reportedWeight; WeightedFromPrinted=$printedValue; RoundedWeighted=$printedRound;
    RefuteLogRows=$checkedPriorChanges.Count; CompareConditionLogRows=$compareIds.Count; JsonRows=$parsed.Count } | Format-List
$jsonText
