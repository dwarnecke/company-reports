param([switch]$Annual)
$ErrorActionPreference = 'Stop'

# Import only the stated inputs, independently of all model functions and outputs.
$modelText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$inputs = [regex]::Match($modelText, '(?ms)^\$treasury\s*=.*?(?=^function Sum-Decimal)')
if (!$inputs.Success) { throw 'Unable to locate the stated input block.' }
. ([scriptblock]::Create($inputs.Value))

$auditExpectedAmort = [decimal]288
$auditQuarterMonths = [decimal]3
$auditFinanceLeasePayments = [decimal[]]@(21,67,53,38,24,4,4,4)
$auditLeaseRate = [decimal]0.0638
$auditABLUnused = [decimal]1871
$auditABLFee = [decimal]0.002
$auditABLExpiry = [datetime]'2030-04-29'
$auditABLIssuanceAsset = [decimal]13
$auditTerminalYears = 500
$auditTolerance = [decimal]0.000001

function Add-Values($Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}

function Compound([decimal]$Rate, [int]$Years) {
    $multiplier = [decimal]1
    for ($n = 0; $n -lt $Years; $n++) { $multiplier *= 1 + $Rate }
    $multiplier
}

if ([decimal]121 / (Compound ([decimal]0.10) 2) -ne 100) { throw 'Known calculation failed.' }
$rate = $treasury + $erp
if ((Add-Values $weights.Values) -ne 1) { throw 'Weights do not sum to one.' }
$shares = $issued + $preFunded + $seriesBUnits * $seriesBMax + $awards
$tradeAccruals = $filedAccruals - $accruedInterest
$filedDebt = $faceDebt + $financeLeases
$filedTradeNet = $filedAR + $filedInventory + $filedRebates + $filedPrepaid - $filedAP - $tradeAccruals
$capitalBase = $filedAssets - ($filedCash - $cashMin) - ($filedLiabilities - $filedDebtCarrying - $financeLeases - $accruedInterest)
$debtFraction = $filedDebt / $capitalBase
$kodiakYTD = $actualOwnedKodiak + $missingKodiakQ1
$topTotalYTD = $actualOwnedTopBuild + $actual9mFull - $reported9mSales - $missingKodiakQ1
$fiscalSegment = [decimal[]]@(
    ($actual9mFull - $actual9mSoftware - $kodiakYTD - $topTotalYTD + $q4Forecast[0]),
    ($kodiakYTD + $q4Forecast[1]),
    ($topTotalYTD * $topInstallationShare + $q4Forecast[2]),
    ($topTotalYTD * (1 - $topInstallationShare) + $q4Forecast[3]),
    ($actual9mSoftware + $q4Forecast[4]))
$fiscalRevenue = Add-Values $fiscalSegment
$actualOctoberNovemberSales = (Add-Values $q4Forecast) * (1 - $decShare)
$startTrade = $filedTradeNet - $octNovWorkCapitalRelease
$startProperty = $filedPPE + $actualOctoberNovemberSales * ($stubCapex - $stubDep)
$stubFinancingPayments = $octSecuredCoupon + $octNovOtherCashInterest
$startFinancingAccrual = $accruedInterest + $filedDebt * $debtCoupon / 6 - $stubFinancingPayments
$initialCashBeforeLeasePrincipal = $filedCash + $octNovWorkCapitalRelease - $octNovCashTaxes - $stubFinancingPayments -
    $octNovAPaid - $octNovBPaid + $actualOctoberNovemberSales * ($stubGross - $stubSGA - $stubSBC - $stubIntegration - $stubCapex)

function Get-Opening([int]$Revision) {
    $decemberAmort = $auditExpectedAmort * $decShare
    if ($Revision -ge 1) { $decemberAmort = $auditExpectedAmort / $auditQuarterMonths }
    $amortBeforeValuation = $auditExpectedAmort - $decemberAmort
    $leasePrincipal = [decimal]0
    if ($Revision -ge 2) {
        # Interest is already covered by the original October-November interest estimate.
        $leasePrincipal = $auditFinanceLeasePayments[0] * 2 / 3 - $financeLeases * $auditLeaseRate / 6
    }
    [pscustomobject]@{
        DecemberAmort=$decemberAmort; Intangible=$filedIntangibles - $amortBeforeValuation
        DeferredTax=$filedDTL - $amortBeforeValuation * $dtlRunoffRate
        Lease=$financeLeases - $leasePrincipal; Debt=$filedDebt - $leasePrincipal
        Cash=$initialCashBeforeLeasePrincipal - $leasePrincipal
    }
}

function Allocate-Common([decimal]$Pool, [decimal]$Discount) {
    if ($Pool -le 0) { return $Pool / $shares }
    # Solve a piecewise linear payoff using the active claim strikes.
    $couponAValue = $aDividend / $Discount
    $couponCValue = $cDividend / $Discount
    $conversionC = $cPreference / $cPrice
    $contracts = @(
        @{ Strike=$couponAValue / $aShares; Units=$aShares },
        @{ Strike=$couponCValue / $conversionC; Units=$conversionC })
    for ($j=0; $j -lt $warrantShares.Count; $j++) {
        $contracts += @{ Strike=$warrantStrike[$j]; Units=$warrantShares[$j] }
    }
    $units = $shares
    $adjustedPool = $Pool
    foreach ($contract in ($contracts | Sort-Object { $_.Strike })) {
        if ($adjustedPool / $units -le $contract.Strike) { break }
        $adjustedPool += $contract.Strike * $contract.Units
        $units += $contract.Units
    }
    $adjustedPool / $units
}

function Reconstruct([string]$Id, [decimal]$Discount, [int]$Revision, [string]$Sensitivity='Base', [switch]$NoMoat) {
    $data = $cases[$Id]
    $opening = Get-Opening $Revision
    $g = $data.G
    $newReturn = $data.R
    if ($newReturn -eq 0 -or $NoMoat) { $newReturn = $Discount }
    $keepRatios = $Sensitivity -eq 'Freeze'
    $noBorrow = $Sensitivity -eq 'NoBorrow'
    $segmentSales = $fiscalSegment.Clone()
    $tranches = $originalDebtInput.Clone()
    $tranches[5] = $opening.Lease
    $refi = [decimal]0
    $priorDeal = [decimal]0
    $cumulativeAcquiredIntangible = [decimal]0
    $newIntangible = [decimal]0
    $oldIntangible = $opening.Intangible - 1
    $nols = $openingNOL
    $interestCF = $openingInterestCF
    $dtl = $opening.DeferredTax
    $ppAndE = $startProperty
    $goodwill = $filedGoodwill
    $cash = $cashMin
    $totalDebt = $opening.Debt
    $work = $startTrade
    $netOpLease = $filedROU - $filedOpLease
    $operatingOtherAssets = $filedOtherAssets
    $lenderFraction = $debtFraction
    if ($Revision -ge 5) {
        $operatingOtherAssets -= $auditABLIssuanceAsset
        $lenderFraction = $filedDebt / ($capitalBase - $auditABLIssuanceAsset)
    }
    $bClaim = $bPreference
    $commonBook = $cash + $work + $ppAndE + $goodwill + $opening.Intangible + $netOpLease + $operatingOtherAssets -
        $filedOtherLiab - $dtl - $totalDebt - $startFinancingAccrual - $aPreference - $bClaim - $cPreference
    $pvYears = [decimal]0
    $priorSales = $fiscalRevenue
    $factor = [decimal]1
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($period=1; $period -le 10; $period++) {
        $i = $period - 1
        $k = $i
        if ($keepRatios) { $k = [math]::Min($i, $prefadeYear - 1) }
        $startDate = $valuationDate.AddYears($i)
        $endDate = $valuationDate.AddYears($period)
        $factor *= 1 + $Discount
        $deal = $data.MNA[$i]
        $dec = [decimal]0
        $grossProfit = [decimal]0
        for ($s=0; $s -lt $segmentSales.Count; $s++) {
            $growthFactor = 1 + $data.Growth[$s][$i] / 100
            $segmentSales[$s] *= $growthFactor
            if ($s -eq 3) { $segmentSales[$s] += ($deal + $priorDeal) * $acquisitionRevPerCost / 2 }
            $samePeriodDec = [decimal]0
            if ($period -eq 1) {
                $samePeriodDec = $q4Forecast[$s] * $decShare
                $segmentSales[$s] -= $samePeriodDec * ($growthFactor - 1)
                $dec += $samePeriodDec
            }
            $grossProfit += ($segmentSales[$s] - $samePeriodDec) * ($data.GrossBase[$s] + $data.GrossShift[$k]) / 100 +
                $samePeriodDec * $stubGross
        }
        $sales = Add-Values $segmentSales
        $janNov = $sales - $dec
        $sga = $janNov * $data.SGA[$k] / 100 + $dec * $stubSGA
        $sbc = $janNov * $data.SBC[$k] / 100 + $dec * $stubSBC
        $integration = $janNov * $data.Integration[$k] / 100 + $dec * $stubIntegration
        $depreciation = $janNov * $data.Dep[$k] / 100 + $dec * $stubDep
        $capex = $janNov * $data.Capex[$k] / 100 + $dec * $stubCapex
        $cashEarnings = $grossProfit - $sga - $sbc - $integration
        if ($keepRatios -and $period -gt $prefadeYear) {
            $cashEarnings = $sales * $rows[$prefadeYear-1].EBITAMargin + $depreciation
            $grossProfit = $cashEarnings + $sga + $sbc + $integration
        }
        $capitalizedDeal = $deal * $acquisitionIntangible
        $dealAmort = [math]::Min($newIntangible + $capitalizedDeal, ($cumulativeAcquiredIntangible + $capitalizedDeal / 2) / $acquiredLife)
        $newIntangible += $capitalizedDeal - $dealAmort
        $cumulativeAcquiredIntangible += $capitalizedDeal
        $targetLegacyAmort = $projectedLegacyAmort[$i] * [decimal]11 / 12
        if ($period -eq 1) { $targetLegacyAmort += $opening.DecemberAmort }
        else { $targetLegacyAmort += $projectedLegacyAmort[$i-1] / 12 }
        $reclassifiedCapex = [decimal]0
        if ($keepRatios -and $period -gt $prefadeYear -and $Revision -ge 7) {
            $targetLegacyAmort = $rows[$prefadeYear-1].DA / $rows[$prefadeYear-1].Sales * $sales - $depreciation - $dealAmort
            $reclassifiedCapex = [math]::Max([decimal]0, $targetLegacyAmort - $oldIntangible)
            if ($reclassifiedCapex -gt $capex) { throw "Insufficient capex to freeze D&A in $Id P$period." }
        }
        $legacyAmort = [math]::Min($oldIntangible + $reclassifiedCapex, $targetLegacyAmort)
        $oldIntangible += $reclassifiedCapex - $legacyAmort
        $da = $depreciation + $dealAmort + $legacyAmort
        $ebita = $cashEarnings - $depreciation
        $ebit = $cashEarnings - $da
        $interest = $refi * $data.Refi
        for ($j=0; $j -lt $tranches.Count; $j++) { $interest += $tranches[$j] * $originalCoupons[$j] }
        $commitmentFee = [decimal]0
        if ($Revision -ge 5 -and $startDate -lt $auditABLExpiry) {
            $feeThrough = $endDate
            if ($auditABLExpiry -lt $endDate) { $feeThrough = $auditABLExpiry }
            $commitmentFee = $auditABLUnused * $auditABLFee * [decimal]($feeThrough - $startDate).Days / [decimal]($endDate - $startDate).Days
        }
        $availableDeduction = [math]::Max([decimal]0, ($cashEarnings + $sbc * $taxableSBCGap) * $interestLimit)
        $deduction = [math]::Min($availableDeduction, $interest + $interestCF)
        $interestCF += $interest - $deduction
        $taxBase = $ebita + $sbc * $taxableSBCGap - $deduction - $commitmentFee
        $nolUse = [math]::Min($nols, [math]::Min($nolCap, [math]::Max([decimal]0,$taxBase) * $nolFraction))
        $nols -= $nolUse + [math]::Min([decimal]0, $taxBase)
        $paidTax = [math]::Max([decimal]0, $taxBase * $taxRate - $federalRate * $nolUse)
        $dtlUsed = [math]::Min($dtl, ($legacyAmort - $reclassifiedCapex) * $dtlRunoffRate)
        $dtl -= $dtlUsed
        $preferredB = [decimal]0
        if ($startDate -lt $bConversion) {
            $paidThrough = $endDate
            if ($bConversion -lt $endDate) { $paidThrough = $bConversion }
            $preferredB = $bDividend * [decimal]($paidThrough - $startDate).Days / [decimal]($endDate - $startDate).Days
        }
        $paidPreferred = $aDividend + $cDividend + $preferredB
        $commonNet = $ebit - $interest - $commitmentFee - $paidTax - $paidPreferred
        $scale = $sales / $fiscalRevenue
        $newCash = $cashMin * $scale
        $newLeaseNet = ($filedROU - $filedOpLease) * $scale
        $newWork = $sales * $data.WC[$k] / 100
        $wcInvestment = $newWork - $work - $deal * $acquisitionWC
        $otherInvestment = $deal + ($newCash - $cash) + ($newLeaseNet - $netOpLease)
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $borrow = $lenderFraction * $netInvestment
        if ($noBorrow) { $borrow = [math]::Min([decimal]0, $borrow) }
        $beforeDebt = $cashEarnings - $interest - $commitmentFee - $paidTax - $paidPreferred - $capex - $wcInvestment - $otherInvestment
        if ($Id -eq 'W1' -and $period -le $w1SweepYears) {
            $borrow -= [math]::Min($tranches[2] + $tranches[3], [math]::Max([decimal]0, ($beforeDebt + $borrow) * $w1SweepFraction))
        }

        $mandatoryTerm = [math]::Min($annualTermAmortization, $tranches[3])
        $tranches[3] -= $mandatoryTerm
        $mandatoryLease = [decimal]0
        if ($Revision -ge 2 -and $period -lt $auditFinanceLeasePayments.Count) {
            $previousPayment = $auditFinanceLeasePayments[$period-1] / 12
            if ($period -eq 1) { $previousPayment = $auditFinanceLeasePayments[0] / 3 }
            $leasePayment = $previousPayment + $auditFinanceLeasePayments[$period] * [decimal]11 / 12
            $mandatoryLease = [math]::Min($tranches[5], [math]::Max([decimal]0,$leasePayment - $tranches[5] * $auditLeaseRate))
            $tranches[5] -= $mandatoryLease
        }
        $netAfterMandatory = $borrow
        if ($Revision -ge 2) { $netAfterMandatory += $mandatoryTerm + $mandatoryLease }
        else { $refi += $mandatoryTerm }
        $refi += [math]::Max([decimal]0, $netAfterMandatory)
        $remainingPaydown = [math]::Max([decimal]0, -$netAfterMandatory)
        foreach ($j in @(3,2)) {
            $paid = [math]::Min($tranches[$j], $remainingPaydown)
            $tranches[$j] -= $paid
            $remainingPaydown -= $paid
        }
        $paid = [math]::Min($refi, $remainingPaydown)
        $refi -= $paid
        $borrow += $remainingPaydown - $paid
        for ($j=0; $j -lt $tranches.Count; $j++) {
            if ($period -eq $originalMaturityPeriods[$j]) {
                $refi += $tranches[$j]
                $tranches[$j] = [decimal]0
            }
        }
        $totalDebt += $borrow
        if ([math]::Abs($totalDebt - $refi - (Add-Values $tranches)) -gt $auditTolerance) { throw "Debt residual in $Id P$period." }
        $ownerFlow = $beforeDebt + $borrow
        if ([math]::Abs($ownerFlow - ($commonNet - $netInvestment + $borrow)) -gt $auditTolerance) {
            throw "Owner flow residual in $Id P$period."
        }
        $pvYears += $ownerFlow / $factor
        $ppAndE += $capex - $reclassifiedCapex - $depreciation + $deal * $acquisitionPPE
        $goodwill += $deal * $acquisitionGoodwill
        $bTransfer = [decimal]0
        if ($bClaim -gt 0 -and $endDate -ge $bConversion) { $bTransfer = $bClaim; $bClaim = 0 }
        $commonBook += $commonNet + $dtlUsed + $bTransfer - $ownerFlow
        $grossTradeFactor = ($newWork - $restricted) / ($filedTradeNet - $restricted)
        $grossAssets = $newCash + ($filedAR + $filedInventory + $filedRebates + $filedPrepaid - $restricted) * $grossTradeFactor +
            $restricted + $ppAndE + $oldIntangible + $newIntangible + 1 + $goodwill + $filedROU * $scale + $operatingOtherAssets
        $grossClaims = ($filedAP + $tradeAccruals) * $grossTradeFactor + $filedOpLease * $scale + $filedOtherLiab +
            $startFinancingAccrual + $totalDebt + $dtl + $aPreference + $bClaim + $cPreference + $commonBook
        if ([math]::Abs($grossAssets - $grossClaims) -gt $auditTolerance) { throw "Balance residual in $Id P$period." }
        if ($keepRatios -and $period -gt $prefadeYear -and $Revision -ge 7) {
            $preFade = $rows[$prefadeYear-1]
            if ([math]::Abs($ebit / $sales - $preFade.EBIT / $preFade.Sales) -gt $auditTolerance) { throw 'EBIT ratio was not held.' }
            if ([math]::Abs($da / $sales - $preFade.DA / $preFade.Sales) -gt $auditTolerance) { throw 'D&A ratio was not held.' }
            if ([math]::Abs($newWork / $sales - $preFade.WC / $preFade.Sales) -gt $auditTolerance) { throw 'WC ratio was not held.' }
            if ([math]::Abs($capex / $sales - $preFade.Capex / $preFade.Sales) -gt $auditTolerance) { throw 'Capex ratio was not held.' }
        }
        $rows.Add([pscustomobject]@{
            Period=$period; Date=$endDate; Sales=$sales; Growth=$sales/$priorSales-1; Dec=$dec
            Gross=$grossProfit; SGA=$sga; SBC=$sbc; Integration=$integration; EBITDA=$cashEarnings
            EBIT=$ebit; EBITA=$ebita; EBITAMargin=$ebita/$sales; Dep=$depreciation; DA=$da; Capex=$capex
            Interest=$interest; CommitmentFee=$commitmentFee; Tax=$paidTax; NI=$commonNet; TaxCarry=$interestCF; NOL=$nols
            WC=$newWork; WCFlow=$wcInvestment; Other=$otherInvestment; NetInvestment=$netInvestment
            Borrow=$borrow; Debt=$totalDebt; Owner=$ownerFlow; PV=$ownerFlow/$factor
            Assets=$grossAssets; Claims=$grossClaims; Residual=$grossAssets-$grossClaims; Cash=$newCash
        })
        $priorDeal = $deal
        $priorSales = $sales
        $work = $newWork
        $cash = $newCash
        $netOpLease = $newLeaseNet
    }

    $last = $rows[9]
    $terminalEarnings = $last.EBITA * (1 + $g)
    $terminalSBC = $last.SBC * (1 + $g)
    $terminalATI = ($last.EBITDA * (1 + $g) + $terminalSBC * $taxableSBCGap) * $interestLimit
    $unleveredTaxBase = $terminalEarnings + $terminalSBC * $taxableSBCGap
    $nopat = $terminalEarnings - $unleveredTaxBase * $taxRate
    $terminalInvestment = $g / $newReturn * $nopat
    $terminalOtherInvestment = $terminalInvestment - ($last.Capex - $last.Dep) * (1 + $g) - $last.WC * $g
    $newDebt = $terminalInvestment * $lenderFraction
    if ($noBorrow) { $newDebt = [decimal]0 }
    $terminalInterest = $totalDebt * $data.Refi
    $terminalTax = [math]::Max([decimal]0, ($unleveredTaxBase - [math]::Min($terminalATI,$terminalInterest)) * $taxRate)
    $preferred = $aDividend + $cDividend
    $terminalCF = $terminalEarnings - $terminalInterest - $terminalTax - $preferred - $terminalInvestment + $newDebt
    $gordon = $terminalCF / ($Discount - $g)
    $fixedClaimAdjustment = [decimal]0
    if ($Revision -ge 3) { $fixedClaimAdjustment = $preferred * (1 / ($Discount - $g) - 1 / $Discount) }
    $interestAdjustment = [decimal]0
    if ($Revision -ge 4) {
        $terminalFactor = [decimal]1
        $scale = [decimal]1
        $rolledDebt = $totalDebt
        $terminalInterestCarry = [decimal]0
        $terminalNOL = [decimal]0
        if ($Revision -ge 6) {
            $terminalInterestCarry = $last.TaxCarry
            $terminalNOL = $last.NOL
        }
        for ($n=1; $n -le $auditTerminalYears; $n++) {
            $terminalFactor *= 1 + $Discount
            $rolledInterest = $rolledDebt * $data.Refi
            $rolledDeductible = [math]::Min($terminalATI * $scale, $rolledInterest + $terminalInterestCarry)
            if ($Revision -ge 6) { $terminalInterestCarry += $rolledInterest - $rolledDeductible }
            $rolledTaxBase = $unleveredTaxBase * $scale - $rolledDeductible
            $rolledNOLUse = [math]::Min($terminalNOL, [math]::Min($nolCap, [math]::Max([decimal]0,$rolledTaxBase) * $nolFraction))
            $terminalNOL -= $rolledNOLUse
            $rolledTax = [math]::Max([decimal]0, $rolledTaxBase * $taxRate - $rolledNOLUse * $federalRate)
            $interestAdjustment += (($terminalInterest + $terminalTax) * $scale - $rolledInterest - $rolledTax) / $terminalFactor
            $rolledDebt += $newDebt * $scale
            $scale *= 1 + $g
        }
        if ($terminalInterest -le $terminalATI -and $newDebt / $g * $data.Refi -le $terminalATI -and
            ($Revision -lt 6 -or ($last.TaxCarry -eq 0 -and $last.NOL -eq 0))) {
            $closedForm = $data.Refi * ($totalDebt - $newDebt / $g) * (1 - $taxRate) * (1 / ($Discount - $g) - 1 / $Discount)
            if ([math]::Abs($interestAdjustment - $closedForm) -gt $auditTolerance) { throw "Closed-form terminal interest residual in $Id." }
        }
    }
    $terminalPV = ($gordon + $fixedClaimAdjustment + $interestAdjustment) / $factor
    $raw = Allocate-Common ($pvYears + $terminalPV + $opening.Cash - $cashMin) $Discount
    [pscustomobject]@{
        Id=$Id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); R=$newReturn; G=$g; Rows=$rows; PVYears=$pvYears
        P11NOPAT=$nopat; P11NetInvest=$terminalInvestment; P11Other=$terminalOtherInvestment; P11Borrow=$newDebt; P11Owner=$terminalCF
        P11Interest=$terminalInterest; P11Tax=$terminalTax; P11ATI=$terminalATI; TerminalDebt=$totalDebt; TerminalPV=$terminalPV
        Gordon=$gordon; FixedPrefPV=$fixedClaimAdjustment/$factor; TerminalInterestPV=$interestAdjustment/$factor
        P10DF=$factor; Pool=$pvYears+$terminalPV+$opening.Cash-$cashMin
    }
}

function Recovery([decimal]$Discount, [int]$Revision) {
    $opening = Get-Opening $Revision
    $tradeFactor = ($startTrade - $restricted) / ($filedTradeNet - $restricted)
    $operatingOtherAssets = $filedOtherAssets
    if ($Revision -ge 5) { $operatingOtherAssets -= $auditABLIssuanceAsset }
    $gross = $opening.Cash + $restricted + $startProperty * $distressPPE + $opening.Intangible * $distressIntangible +
        $operatingOtherAssets * $distressOther + ($filedAR * $distressAR + $filedInventory * $distressStock +
        $filedRebates * $distressRebate + ($filedPrepaid - $restricted) * $distressPrepaid) * $tradeFactor
    $estate = $gross - $distressFees - ($filedAP + $tradeAccruals) * $tradeFactor - $filedOtherLiab -
        $startFinancingAccrual - $opening.Debt - $aPreference - $cPreference
    $raw = $estate / (Compound $Discount $distressYear) / $shares
    [pscustomobject]@{ Gross=$gross; Estate=$estate; Raw=$raw; Value=[math]::Max([decimal]0,$raw) }
}

$caseSnapshots = @{}
$allRevisions = foreach ($revision in 0..7) {
    $weighted = [decimal]0
    $record = [ordered]@{ Revision=$revision; Weighted=[decimal]0 }
    foreach ($id in $caseOrder) {
        if ($id -eq 'W4') { $result = Recovery $rate $revision }
        else { $result = Reconstruct $id $rate $revision }
        $record[$id] = $result.Value
        $weighted += $weights[$id] * $result.Value
        $caseSnapshots["$revision/$id"] = $result
    }
    $record.Weighted = $weighted
    [pscustomobject]$record
}

$allRevisions | Format-Table -AutoSize
Get-Opening 7 | Format-List
$baseRecovery = $caseSnapshots['0/W4']
$correctedRecovery = $caseSnapshots['7/W4']
[pscustomobject]@{
    KnownCalculation=([decimal]121/(Compound ([decimal]0.10) 2)); Rate=$rate; Treasury=$treasury; ERP=$erp
    Shares=$shares; OriginalFiledCapital=$capitalBase; OriginalL=$debtFraction; FiscalRevenue=$fiscalRevenue
    CorrectedFiledCapital=$capitalBase-$auditABLIssuanceAsset; CorrectedL=$filedDebt/($capitalBase-$auditABLIssuanceAsset)
    TradeWorkingCapital=$startTrade; OpeningAccruedFinancing=$startFinancingAccrual
    RecoveryOriginal=$baseRecovery.Raw; RecoveryCorrected=$correctedRecovery.Raw
    RecoveryGross=$correctedRecovery.Gross; RecoveryEstate=$correctedRecovery.Estate
} | Format-List

$outcomes = foreach ($id in $caseOrder[0..2]) {
    $before = $caseSnapshots["0/$id"]
    $after = $caseSnapshots["7/$id"]
    $lower = Reconstruct $id ($rate-[decimal]0.01) 7
    $upper = Reconstruct $id ($rate+[decimal]0.01) 7
    $withoutNew = Reconstruct $id $rate 7 NoBorrow
    $freeze = Reconstruct $id $rate 7 Freeze
    $noBarrier = Reconstruct $id $rate 7 Base -NoMoat
    $freezeLegacy = Reconstruct $id $rate 6 Freeze
    $first = $after.Rows[0]
    $sixth = $after.Rows[5]
    $tenth = $after.Rows[9]
    $residual = [decimal]0
    foreach ($row in $after.Rows) { $residual = [math]::Max($residual, [math]::Abs($row.Residual)) }
    if ([math]::Abs($tenth.Growth - $after.G) -gt [decimal]0.02) { throw "Growth failed to fade in $id." }
    [pscustomobject]@{
        Id=$id; Prior=$before.Value; PriorRaw=$before.Raw; Updated=$after.Value; UpdatedRaw=$after.Raw; NoBarrier=$noBarrier.Value
        Minus100=$lower.Value; Plus100=$upper.Value; NoBorrow=$withoutNew.Value; Freeze=$freeze.Value; FreezeLegacy=$freezeLegacy.Value
        P1Sales=$first.Sales; P1December=$first.Dec; P1Interest=$first.Interest; P1Fee=$first.CommitmentFee; P1NI=$first.NI; P1WCFlow=$first.WCFlow
        P1Gross=$first.Gross/$first.Sales; P1SGA=$first.SGA/$first.Sales; P1SBC=$first.SBC/$first.Sales
        P1Margin=$first.EBITAMargin; P6Margin=$sixth.EBITAMargin; P10Gross=$tenth.Gross/$tenth.Sales
        P10Margin=$tenth.EBITAMargin; P10Growth=$tenth.Growth; P10Sales=$tenth.Sales; P10Residual=$residual
        P6GAAP=$sixth.EBIT/$sixth.Sales; P6DA=$sixth.DA/$sixth.Sales; P6Capex=$sixth.Capex/$sixth.Sales; P6WC=$sixth.WC/$sixth.Sales
        IncrementalEBITA=($tenth.EBITA-$first.EBITA)/($tenth.Sales-$first.Sales)
        P11NOPAT=$after.P11NOPAT; P11NetInvest=$after.P11NetInvest; P11Other=$after.P11Other; P11Borrow=$after.P11Borrow
        P11Interest=$after.P11Interest; P11ATI=$after.P11ATI; TerminalDebt=$after.TerminalDebt; TerminalCF=$after.P11Owner
        P10TaxCarry=$tenth.TaxCarry; P10NOL=$tenth.NOL; TerminalTaxCarryPV=($after.TerminalInterestPV-$caseSnapshots["5/$id"].TerminalInterestPV)
        Gordon=$after.Gordon; PVYears=$after.PVYears; TVPV=$after.TerminalPV; FixedPrefPV=$after.FixedPrefPV
        TerminalInterestPV=$after.TerminalInterestPV; P10DF=$after.P10DF; Pool=$after.Pool
        FCFE=($after.Rows.Owner.ForEach({ $_.ToString('0.00') }) -join ', ')
    }
}
$outcomes | Format-List
if ($Annual) {
    foreach ($id in $caseOrder[0..2]) {
        Write-Output "Annual owner cash flow and balances for $id"
        $caseSnapshots["7/$id"].Rows | Select-Object Period, @{n='Sales';e={$_.Sales.ToString('0.00')}},
            @{n='NetIncome';e={$_.NI.ToString('0.00')}}, @{n='D&A';e={$_.DA.ToString('0.00')}},
            @{n='Capex';e={$_.Capex.ToString('0.00')}}, @{n='WCFlow';e={$_.WCFlow.ToString('0.00')}},
            @{n='Other';e={$_.Other.ToString('0.00')}}, @{n='DebtFlow';e={$_.Borrow.ToString('0.00')}},
            @{n='Owner';e={$_.Owner.ToString('0.00')}}, @{n='Assets';e={$_.Assets.ToString('0.00')}},
            @{n='Claims';e={$_.Claims.ToString('0.00')}} | Format-Table -AutoSize | Out-String -Width 180
    }
}
