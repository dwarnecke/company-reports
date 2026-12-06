param([switch]$WriteSchedules, [switch]$RangeTests)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $Periods; $i++) { $factor *= 1 + $Rate }
    $factor
}
if ((Get-DiscountFactor 0.10 2) -ne [decimal]1.21) { throw 'Discount-factor test failed.' }
if ([decimal]121 / (Get-DiscountFactor 0.10 2) -ne [decimal]100) { throw 'PV test failed.' }

$r = $Treasury + $EquityPremium
$preDateShare = [decimal]65 / 92
$postDateShare = 1 - $preDateShare
$q4Revenue = [decimal]$Fiscal26Quarter4.Employer + $Fiscal26Quarter4.Medicare + $Fiscal26Quarter4.Medicaid +
    $Fiscal26Quarter4.OtherUhc + $Fiscal26Quarter4.Health + $Fiscal26Quarter4.Insight + $Fiscal26Quarter4.Rx -
    $Fiscal26Quarter4.InterOptum - $Fiscal26Quarter4.Affiliate
$q4Common = [decimal]$Fiscal26Quarter4.Operating - $Fiscal26Quarter4.Interest - $Fiscal26Quarter4.Tax - $Fiscal26Quarter4.Minority
$q4Investment = [decimal]$Fiscal26Quarter4.Capex - $Fiscal26Quarter4.DA +
    $Fiscal26Quarter4.NwcUse + $Fiscal26Quarter4.OperatingCapitalUse
$openingDebt = $SeptemberDebt + $preDateShare * $DebtShare * $q4Investment
$openingCommon = $BalanceCommon + $preDateShare * (1 - $DebtShare) * $q4Investment
$openingNwcDate = $OpeningNwc + $preDateShare * [decimal]$Fiscal26Quarter4.NwcUse
$openingPpeDate = $OpeningPpe + $preDateShare * ([decimal]$Fiscal26Quarter4.Capex - [decimal]0.65)
$openingIntangiblesDate = $OpeningIntangibles - $preDateShare * [decimal]0.42
$openingCapital = $openingDebt + $openingCommon + $MinorityCapital - $ExcessAssets
$openingOtherCapital = $openingCapital - $openingPpeDate - $openingIntangiblesDate - $openingNwcDate

# Product-level anchors allocate reported aggregate revenue where the filing has no line split.
# Unit volumes are millions except the indexed payments volume and Rx, which are billions.
$anchors = @{
    RiskLives=7.50; RiskYield=8.80; AsoLives=22.2; AsoYield=0.41
    MaLives=7.55; MaYield=19.65; SeniorOther=21.0; MedicaidLives=6.65; MedicaidYield=14.25
    OtherUhc=3.90; InsurerFloat=2.20; HealthYield=14.15; Visits=70; VisitYield=0.51
    PaymentUnits=20; PaymentYield=0.53; InsightSeats=390; SeatYield=0.012
    InsightProjects=4.90; BankAssets=15.75; BankNetYield=0.079
    Scripts=1.57; DrugYield=96; PharmacyFees=2.80
    InsurerPremium=332.0
}
$insuranceRateTrend = [decimal[]]@(0.053,0.053,0.051,0.049,0.047,0.047,0.041,0.040,0.038,0.037)
$generalInflation = [decimal[]]@(0.045,0.046,0.045,0.043,0.041,0.040,0.038,0.036,0.035,0.034)
$commerceLivesTrend = [decimal[]]@(-0.025,-0.008,0.004,0.006,0.008,0.006,0.006,0.005,0.004,0.003)
$asoLivesTrend = [decimal[]]@(0.026,0.023,0.022,0.020,0.019,0.017,0.016,0.015,0.014,0.013)
$pbmScriptsTrend = [decimal[]]@(0.000,0.017,0.020,0.019,0.017,0.014,0.013,0.012,0.011,0.010)
$commercialClaims = [decimal[]]@(0.873,0.868,0.861,0.857,0.854,0.899,0.881,0.862,0.858,0.858)
$stateClaims = [decimal[]]@(0.943,0.941,0.933,0.930,0.928,0.967,0.951,0.936,0.933,0.933)
$claimsLag = [decimal[]]@(0,0,0,0,0,0.012,0.006,0,0,0)
$capexRatio = [decimal[]]@(0.0078,0.0081,0.0082,0.0083,0.0082,0.0083,0.0082,0.0080,0.0078,0.0077)
$daRatio = [decimal[]]@(0.0090,0.0089,0.0087,0.0085,0.0082,0.0080,0.0079,0.0078,0.0077,0.0077)
$nwcRatio = [decimal[]]@(-0.051,-0.050,-0.050,-0.049,-0.049,-0.047,-0.047,-0.048,-0.048,-0.048)
$p4ShareOfAnnual = [decimal]0.255

function Get-Setting([hashtable]$Overrides, [string]$Key, [decimal]$DefaultValue) {
    if ($Overrides.ContainsKey($Key)) { return [decimal]$Overrides[$Key] }
    return $DefaultValue
}

function Invoke-Path([string]$Id, [hashtable]$Overrides) {
    $path = $Paths[$Id]
    $discountRate = Get-Setting $Overrides 'Discount' $r
    $growth = Get-Setting $Overrides 'Growth' $LongTermGrowth
    $fundingRate = (Get-Setting $Overrides 'Interest' $BaseFundingCost) + [decimal]$path.FundingSpread
    $taxRate = Get-Setting $Overrides 'Taxes' $TaxRate
    $maShift = Get-Setting $Overrides 'MedicareClaims' $MedicareClaimShift
    $healthShift = Get-Setting $Overrides 'HealthClaims' $HealthRiskClaimShift
    $rxShift = Get-Setting $Overrides 'RxCost' $RxDrugCostShift
    $capitalScale = Get-Setting $Overrides 'Capital' $ReserveCapitalScale
    $transitionScale = Get-Setting $Overrides 'Transition' $TransitionCostScale
    $enrollmentScale = Get-Setting $Overrides 'Enrollment' 1
    $excess = Get-Setting $Overrides 'Excess' $ExcessAssets
    $returnOnNewCapital = [decimal]$path.R * (Get-Setting $Overrides 'TerminalReturn' 1)
    $shareBorrowed = Get-Setting $Overrides 'Borrowing' $DebtShare
    $freeze = $Overrides.ContainsKey('FreezeRatios')
    if ($discountRate -le $growth) { throw 'Discount rate must exceed terminal growth.' }

    $units = @{}
    foreach ($key in $anchors.Keys) { $units[$key] = [decimal]$anchors[$key] }
    $debt = $openingDebt
    $common = $openingCommon
    $ppe = $openingPpeDate
    $intangibles = $openingIntangiblesDate
    $nwc = $openingNwcDate
    $otherCapital = $openingOtherCapital
    $priorPremium = [decimal]$anchors.InsurerPremium
    $priorNewRevenue = [decimal]0
    $priorRevenue = [decimal]$Fiscal26NineMonth.Revenue + $q4Revenue
    $pvExplicit = [decimal]0
    $divisor = [decimal]1
    $preFade = $null
    [decimal]$cycleMarginSum = 0
    $rows = for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $calendarSlice = [decimal]1
        if ($period -eq 1) { $calendarSlice -= $postDateShare * $p4ShareOfAnnual }
        $variation = [decimal]$path.Premium[$i] - [decimal]$Paths.A.Premium[$i]
        $units.RiskLives *= 1 + $commerceLivesTrend[$i] + $variation / 5
        $units.RiskYield *= 1 + $insuranceRateTrend[$i]
        $units.AsoLives *= 1 + $asoLivesTrend[$i] + $variation / 5
        $units.AsoYield *= 1 + $generalInflation[$i] - [decimal]0.012
        $units.MaYield *= 1 + [decimal]$path.Premium[$i]
        $ma = [decimal]$path.MA[$i] * (1 + ($enrollmentScale - 1) * $period / 10)
        $units.SeniorOther *= 1 + $generalInflation[$i]
        $units.MedicaidYield *= 1 + $insuranceRateTrend[$i] + $variation / 4
        $units.OtherUhc *= 1 + $generalInflation[$i]
        $units.InsurerFloat *= 1 + $generalInflation[$i]

        $risk = $units.RiskLives * $units.RiskYield
        $aso = $units.AsoLives * $units.AsoYield
        $senior = $ma * $units.MaYield + $units.SeniorOther
        $state = [decimal]$path.Medicaid[$i] * $units.MedicaidYield
        $premium = $risk + $senior + $state
        $uhc = $premium + $aso + $units.OtherUhc + $units.InsurerFloat
        $uhcClaims = $risk * ($commercialClaims[$i] + $claimsLag[$i]) +
            $senior * ([decimal]$path.MAClaims[$i] + $maShift + $claimsLag[$i]) +
            $state * ($stateClaims[$i] + $claimsLag[$i])
        $uhcAdmin = $risk * [decimal]0.079 + $senior * [decimal]0.073 + $state * [decimal]0.045 +
            $aso * [decimal]0.82 + $units.OtherUhc * [decimal]0.92 + $uhc * [decimal]0.0016
        $uhcOp = $uhc - $uhcClaims - $uhcAdmin

        $units.HealthYield *= 1 + $generalInflation[$i] + $variation / 3
        $units.Visits *= 1 + $asoLivesTrend[$i] / 2 + $variation / 2
        $units.VisitYield *= 1 + $generalInflation[$i]
        $healthCore = [decimal]$path.HealthLives[$i] * $units.HealthYield
        $healthVisits = $units.Visits * $units.VisitYield
        $newYield = if ($period -le 5) { [decimal]14 } else { [decimal]14 + [decimal]0.8 * ($period - 5) }
        $newRevenue = [decimal]$path.NewExternal[$i] * $newYield
        $health = $healthCore + $healthVisits + $newRevenue
        $riskCare = ($healthCore + $newRevenue) * ([decimal]$path.HealthClaims[$i] + $healthShift) +
            $newRevenue * [decimal]0.014
        $visitExpense = $healthVisits * ([decimal]0.889 + $claimsLag[$i])
        $healthAdmin = $health * [decimal]0.041 + ($newRevenue - $priorNewRevenue) * [decimal]0.035
        $healthOp = $health - $riskCare - $visitExpense - $healthAdmin

        $units.PaymentUnits *= 1 + $asoLivesTrend[$i] + $variation / 3
        $units.PaymentYield *= 1 + $generalInflation[$i] - [decimal]0.008
        $units.InsightSeats *= 1 + $asoLivesTrend[$i] + $variation / 3
        $units.SeatYield *= 1 + $generalInflation[$i]
        $units.InsightProjects *= 1 + $generalInflation[$i] + $variation / 3
        $units.BankAssets *= 1 + $generalInflation[$i] + [decimal]0.008
        $payAndSoftware = $units.PaymentUnits * $units.PaymentYield + $units.InsightSeats * $units.SeatYield
        $bankNet = $units.BankAssets * $units.BankNetYield
        $insight = $payAndSoftware + $units.InsightProjects + $bankNet
        $insightExpense = $payAndSoftware * ([decimal]0.744 + $claimsLag[$i] / 3) +
            $units.InsightProjects * [decimal]0.89 + $bankNet * [decimal]0.64
        $insightOp = $insight - $insightExpense

        $units.Scripts *= 1 + $pbmScriptsTrend[$i] + $variation / 3
        $units.DrugYield *= 1 + $generalInflation[$i] + [decimal]0.003
        $units.PharmacyFees *= 1 + $generalInflation[$i] + $pbmScriptsTrend[$i]
        $drugRevenue = $units.Scripts * $units.DrugYield
        $rxPre = $drugRevenue + $units.PharmacyFees
        $rxGrossShift = $rxPre * [decimal]0.388 * (1 - [decimal]$path.FeeRetention[$i])
        $lostDispensingContribution = $rxGrossShift * [decimal]0.077
        $rx = $rxPre - $rxGrossShift
        $rxDrugCosts = $drugRevenue * ([decimal]$path.RxAcquisition + $rxShift + $claimsLag[$i]/4) -
            $rxGrossShift + $lostDispensingContribution
        $rxAdmin = $drugRevenue * [decimal]0.036 + $units.PharmacyFees * [decimal]0.69
        $rxOp = $rx - $rxDrugCosts - $rxAdmin

        # Corporate affiliate sales contain both the inter-Optum bill and its elimination.
        $inter = ($health - $newRevenue + $insight + $rxPre) * [decimal]0.022
        $affiliate = ($health - $newRevenue) * [decimal]0.620 + $insight * [decimal]0.635 + $rxPre * [decimal]0.612 - $inter
        $eliminations = $inter + $affiliate
        $rawRevenue = $uhc + $health + $insight + $rx - $eliminations
        $transition = [decimal]$path.Separation[$i] * $transitionScale
        $operating = $uhcOp + $healthOp + $insightOp + $rxOp - $transition - $ExcludedPortfolioIncome
        # Stress the claims book as deeply as the 2023-25 reported operating-margin decline.
        # P4-P9 include expansion, stress and recovery; carry that cycle-average cost into P10.
        if ($period -eq 6) {
            $historicDrop = [decimal]32.358 / [decimal]371.622 - [decimal]18.964 / [decimal]447.567
            $remainingClaimsShock = [math]::Max([decimal]0, $operating - $rawRevenue*($preFade.Margin-$historicDrop))
            $uhcClaims += $remainingClaimsShock
            $uhcOp -= $remainingClaimsShock
            $operating -= $remainingClaimsShock
        }
        if ($period -ge 4 -and $period -le 9) { $cycleMarginSum += $operating / $rawRevenue }
        if ($period -eq 10) {
            $recurringClaimsCost = [math]::Max([decimal]0, $operating - $rawRevenue*($cycleMarginSum/6))
            $uhcClaims += $recurringClaimsCost
            $uhcOp -= $recurringClaimsCost
            $operating -= $recurringClaimsCost
        }
        $revenue = $rawRevenue
        if ($period -eq 1) {
            $risk *= $calendarSlice
            $aso *= $calendarSlice
            $senior = $senior * $calendarSlice + $postDateShare * [decimal]$Fiscal26Quarter4.Medicare
            $state = $state * $calendarSlice + $postDateShare * [decimal]$Fiscal26Quarter4.Medicaid
            $uhc = $uhc * $calendarSlice + $postDateShare * ([decimal]$Fiscal26Quarter4.Employer +
                $Fiscal26Quarter4.Medicare + $Fiscal26Quarter4.Medicaid + $Fiscal26Quarter4.OtherUhc)
            $health = $health * $calendarSlice + $postDateShare * [decimal]$Fiscal26Quarter4.Health
            $insight = $insight * $calendarSlice + $postDateShare * [decimal]$Fiscal26Quarter4.Insight
            $rx = $rx * $calendarSlice + $postDateShare * [decimal]$Fiscal26Quarter4.Rx
            $eliminations = $eliminations * $calendarSlice + $postDateShare *
                ([decimal]$Fiscal26Quarter4.InterOptum + $Fiscal26Quarter4.Affiliate)

            $revenue = $rawRevenue * $calendarSlice + $postDateShare * $q4Revenue
            $operating = $operating * $calendarSlice + $postDateShare * [decimal]$Fiscal26Quarter4.Operating
        }
        if ([math]::Abs([decimal]($revenue - ($uhc + $health + $insight + $rx - $eliminations))) -gt [decimal]0.000001) {
            throw "Segment: $Id P$period rev=$revenue substitute=$($uhc+$health+$insight+$rx-$eliminations) raw=$rawRevenue q4=$q4Revenue slice=$calendarSlice post=$postDateShare uhc=$uhc H=$health I=$insight Rx=$rx elim=$eliminations"
        }

        $currentCapexRatio = $capexRatio[$i] + $newRevenue / $revenue * [decimal]0.003
        $currentDaRatio = $daRatio[$i]
        $currentNwcRatio = $nwcRatio[$i]
        if ($freeze -and $period -gt 5) {
            $operating = $revenue * $preFade.Margin
            $currentCapexRatio = $preFade.CapexRatio
            $currentDaRatio = $preFade.DaRatio
            $currentNwcRatio = $preFade.NwcRatio
        }
        $capex = $revenue * $currentCapexRatio
        $da = $revenue * $currentDaRatio
        $interest = $debt * $fundingRate
        if ($period -eq 1) {
            $capex = $rawRevenue * $currentCapexRatio * $calendarSlice + $postDateShare * [decimal]$Fiscal26Quarter4.Capex
            $da = $rawRevenue * $currentDaRatio * $calendarSlice + $postDateShare * [decimal]$Fiscal26Quarter4.DA
            $interest = $debt * $fundingRate * (1 - $postDateShare * [decimal]0.25) +
                $debt * [decimal]0.0517 * $postDateShare * [decimal]0.25
        }
        $pretax = $operating - $interest
        $tax = $pretax * $taxRate - [decimal]$NolBenefit[$i]
        $minority = $revenue * [decimal]0.00165
        $netCommon = $pretax - $tax - $minority
        $sbcInCosts = $revenue * [decimal]0.00225
        $nopat = $operating * (1 - $taxRate)
        $newNwc = $revenue * $currentNwcRatio
        $workingCapitalUse = $newNwc - $nwc
        $statutoryInvestment = ($premium - $priorPremium) * [decimal]0.105 * $capitalScale
        $reserveAndPlatform = $statutoryInvestment + $revenue * [decimal]0.0018 +
            ($newRevenue - $priorNewRevenue) * [decimal]0.12 + [decimal]$path.OtherCap * (1 + $period / [decimal]20)
        if ($period -eq 1) {
            $reserveAndPlatform = $reserveAndPlatform * $calendarSlice +
                $postDateShare * [decimal]$Fiscal26Quarter4.OperatingCapitalUse
            $reserveAndPlatform += $DeferredAcquisitionPayment
        }
        $underlyingInvestment = $capex - $da + $workingCapitalUse + $reserveAndPlatform
        # By P10 half of the explicit period's incremental capital rate reflects a mature mix.
        $maturityWeight = if ($period -ge 9) { [decimal]0.25 * ($period - 8) } else { [decimal]0 }
        $matureInvestment = $nopat * $growth / $returnOnNewCapital
        $netInvestment = $underlyingInvestment * (1 - $maturityWeight) + $matureInvestment * $maturityWeight
        $otherReinvestment = $netInvestment - ($capex - $da + $workingCapitalUse)

        $borrow = $shareBorrowed * $netInvestment
        $ownerCash = $netCommon - $netInvestment + $borrow
        $divisor *= 1 + $discountRate
        $discountedCash = $ownerCash / $divisor
        $pvExplicit += $discountedCash

        $tangibleDa = $da * [decimal]0.68
        $intangibleDa = $da - $tangibleDa
        $replacementIntangibles = [decimal]0
        # Keep the mature acquired-intangible base from fully running off under continuing replacement.
        if ($intangibles - $intangibleDa -lt [decimal]10) {
            $replacementIntangibles = [decimal]10 - ($intangibles - $intangibleDa)
        }
        $ppe += $capex - $tangibleDa
        $intangibles += $replacementIntangibles - $intangibleDa
        $otherCapital += $otherReinvestment - $replacementIntangibles
        $nwc = $newNwc
        $debt += $borrow
        $common += $netCommon - $ownerCash
        $assets = $ppe + $intangibles + $otherCapital + $nwc
        $financing = $debt + $common + $MinorityCapital - $ExcessAssets
        if ([math]::Abs([decimal]($assets - $financing)) -gt [decimal]0.000001) { throw "Balance failed for $Id P$period." }
        if ($period -eq 5) {
            $preFade = @{Margin=$operating/$revenue; CapexRatio=$currentCapexRatio; DaRatio=$currentDaRatio; NwcRatio=$currentNwcRatio}
        }
        [pscustomobject]@{
            ID=$Id; P=$period; End=$ValuationDate.AddYears($period).ToString('yyyy-MM-dd')
            UHC=$uhc; Medicare=$senior; Medicaid=$state; Health=$health; Insight=$insight; Rx=$rx
            Eliminations=$eliminations; Revenue=$revenue; Growth=$revenue/$priorRevenue-1
            UhcOperating=$uhcOp*$calendarSlice; HealthOperating=$healthOp*$calendarSlice
            InsightOperating=$insightOp*$calendarSlice; RxOperating=$rxOp*$calendarSlice
            StubOperating=$(if($period -eq 1){$postDateShare*[decimal]$Fiscal26Quarter4.Operating}else{0})
            Transition=$transition; Operating=$operating; Margin=$operating/$revenue
            Interest=$interest; Tax=$tax; Minority=$minority; NetCommon=$netCommon; Nopat=$nopat
            DA=$da; Capex=$capex; WC=$workingCapitalUse; Other=$otherReinvestment; NInv=$netInvestment
            Borrow=$borrow; OwnerCash=$ownerCash; PV=$discountedCash; SBC=$sbcInCosts
            PPE=$ppe; Intang=$intangibles; NWC=$nwc; OtherCapital=$otherCapital; Invested=$assets
            Debt=$debt; Common=$common; MinCapital=$MinorityCapital; CapitalDifference=$assets-$financing
            MA=$ma; MAYield=$units.MaYield; MedicaidLives=[decimal]$path.Medicaid[$i]
            HealthRisk=[decimal]$path.HealthLives[$i]; RiskLives=$units.RiskLives; ASOLives=$units.AsoLives
            HealthNew=[decimal]$path.NewExternal[$i]; Scripts=$units.Scripts
        }
        $priorRevenue = $revenue
        $priorPremium = $premium
        $priorNewRevenue = $newRevenue
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1 + $growth)
    $terminalOperating = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalOperating * (1 - $taxRate)
    $terminalInterest = $last.Debt * $fundingRate
    $terminalMinority = $terminalRevenue * [decimal]0.00165
    $terminalCommon = ($terminalOperating - $terminalInterest) * (1 - $taxRate) - $terminalMinority
    $terminalDA = $last.DA * (1 + $growth)
    $terminalCapex = $last.Capex * (1 + $growth)
    $terminalWC = $last.NWC * $growth
    $terminalInvestment = $terminalNopat * $growth / $returnOnNewCapital
    $terminalOther = $terminalInvestment - ($terminalCapex - $terminalDA + $terminalWC)
    $terminalBorrow = $terminalInvestment * $shareBorrowed
    $terminalOwnerCash = $terminalCommon - $terminalInvestment + $terminalBorrow
    # Net borrowing grows with operating investment. A fixed legacy-debt component
    # remains when opening debt differs from the steady-state debt implied by that policy.
    $legacyDebt = $last.Debt - $terminalBorrow/$growth
    $legacyInterestAfterTax = $legacyDebt*$fundingRate*(1-$taxRate)
    $terminalValue = ($terminalOwnerCash+$legacyInterestAfterTax)/($discountRate-$growth) -
        $legacyInterestAfterTax/$discountRate

    $pvTerminal = $terminalValue / $divisor
    $unfloored = ($pvExplicit + $pvTerminal + $excess) / $DilutedShares
    [pscustomobject]@{
        ID=$Id; Name=$path.Name; Probability=[decimal]$path.Probability; Rate=$discountRate; Growth=$growth
        NewReturn=$returnOnNewCapital; ReinvestShare=$growth/$returnOnNewCapital; Equity=[math]::Max([decimal]0, [decimal]$unfloored)
        Unfloored=$unfloored; ExplicitPV=$pvExplicit; TerminalPV=$pvTerminal; Excess=$excess
        TerminalRevenue=$terminalRevenue; TerminalOperating=$terminalOperating; TerminalNopat=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalCommon=$terminalCommon; TerminalDA=$terminalDA
        TerminalCapex=$terminalCapex; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TerminalBorrow=$terminalBorrow; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; TerminalLegacyDebt=$legacyDebt; Rows=$rows
    }
}

function Invoke-Default([decimal]$Discount) {
    $residual = $Default.SubsidiaryBook*$Default.Realization + $Default.Cash - $Default.ExternalDebt - $Default.ParentTrade - $Default.Intercompany - $Default.ResolutionCosts
    $raw = $residual / (Get-DiscountFactor $Discount $Default.RecoveryYear) / $DilutedShares
    [pscustomobject]@{
        ID='E'; Name=$Default.Name; Probability=$Default.Probability; Equity=[math]::Max([decimal]0,[decimal]$raw)
        Unfloored=$raw; RawResidual=$residual
    }
}
function Invoke-Portfolio([hashtable]$Overrides) {
    $all = @(foreach ($id in $Paths.Keys) { Invoke-Path $id $Overrides })
    $all += Invoke-Default (Get-Setting $Overrides 'Discount' $r)
    [decimal]$weighted = 0
    [decimal]$probability = 0
    foreach ($entry in $all) {
        $weighted += $entry.Equity * $entry.Probability
        $probability += $entry.Probability
    }
    if ($probability -ne [decimal]1) { throw 'Scenario probabilities must sum to one.' }
    [pscustomobject]@{ Outcomes=$all; Weighted=$weighted }
}

$base = Invoke-Portfolio @{}
$minus = Invoke-Portfolio @{ Discount=$r-[decimal]0.01 }
$plus = Invoke-Portfolio @{ Discount=$r+[decimal]0.01 }
$unborrowed = Invoke-Portfolio @{ Borrowing=[decimal]0 }
$fixedRatios = Invoke-Portfolio @{ FreezeRatios=$true }
$summary = for ($j = 0; $j -lt $base.Outcomes.Count; $j++) {
    $item = $base.Outcomes[$j]
    [pscustomobject]@{
        ID=$item.ID; Name=$item.Name; Probability=$item.Probability; Unfloored=$item.Unfloored; Base=$item.Equity
        Minus100=$minus.Outcomes[$j].Equity; Plus100=$plus.Outcomes[$j].Equity
        NoBorrow=$unborrowed.Outcomes[$j].Equity; PreFade=$fixedRatios.Outcomes[$j].Equity
    }
}
'Valuation {0:yyyy-MM-dd}; 10Y {1:P2} ({2}); ERP {3:P2}; r {4:P2}; g {5:P2}; L {6:P6}; diluted {7}bn; excess {8}bn' -f
    $ValuationDate,$Treasury,$TreasuryDate,$EquityPremium,$r,$LongTermGrowth,$DebtShare,$DilutedShares,$ExcessAssets
'FY26 bridge: Q4 revenue {0:N2}bn, operating {1:N2}bn, common {2:N2}bn; FY26 revenue {3:N2}bn, operating {4:N2}bn, common {5:N2}bn' -f
    $q4Revenue,$Fiscal26Quarter4.Operating,$q4Common,([decimal]$Fiscal26NineMonth.Revenue+$q4Revenue),
    ([decimal]$Fiscal26NineMonth.Operating+[decimal]$Fiscal26Quarter4.Operating),([decimal]$Fiscal26NineMonth.Common+$q4Common)
'Opening at valuation: debt {0:N3}; common {1:N3}; NCI {2:N3}; invested capital {3:N3}; NWC {4:N3}; PPE {5:N3}; intangible {6:N3}; other net operating {7:N3}' -f
    $openingDebt,$openingCommon,$MinorityCapital,$openingCapital,$openingNwcDate,$openingPpeDate,$openingIntangiblesDate,$openingOtherCapital
$summary | Format-Table -AutoSize
'Probability-weighted value per share: ${0:N2}' -f $base.Weighted

if ($RangeTests) {
    $priorRx = Invoke-Portfolio @{RxCost=[decimal]0}
    for ($j = 0; $j -lt $Paths.Count; $j++) {
        'Rx test {0} {1:N4} to {2:N4}' -f $base.Outcomes[$j].ID,$priorRx.Outcomes[$j].Equity,$base.Outcomes[$j].Equity
    }
    'Rx test probability weighted {0:N4} to {1:N4}' -f $priorRx.Weighted,$base.Weighted
    $ranges = foreach ($test in $Tests) {
        $lo = Invoke-Portfolio @{$test.Key=$test.Low}
        $hi = Invoke-Portfolio @{$test.Key=$test.High}
        [pscustomobject]@{
            ID=$test.ID; Key=$test.Key; Low=$test.Low; High=$test.High; LowValue=$lo.Weighted
            HighValue=$hi.Weighted; Span=[math]::Abs([decimal]($hi.Weighted-$lo.Weighted))
        }
    }
    $ranges | Sort-Object Span -Descending | Format-Table -AutoSize
}

if ($WriteSchedules) {
    $folder = $PSScriptRoot
    foreach ($item in ($base.Outcomes | Where-Object ID -ne 'E')) {
        $item.Rows | Export-Csv -NoTypeInformation -Path (Join-Path $folder "02-model-$($item.ID)-schedule.csv")
    }
    $base.Outcomes | Select-Object ID,Probability,Unfloored,Equity,ExplicitPV,TerminalPV,NewReturn,ReinvestShare,
        TerminalRevenue,TerminalOperating,TerminalNopat,TerminalInterest,TerminalCommon,TerminalDA,TerminalCapex,
        TerminalWC,TerminalOther,TerminalBorrow,TerminalOwnerCash,TerminalValue,TerminalLegacyDebt,RawResidual |
        Export-Csv -NoTypeInformation -Path (Join-Path $folder '02-model-terminal.csv')
    $summary | Export-Csv -NoTypeInformation -Path (Join-Path $folder '02-model-values.csv')
    if ($RangeTests) {
        $ranges | Export-Csv -NoTypeInformation -Path (Join-Path $folder '02-model-evidence-values.csv')
    }
}










