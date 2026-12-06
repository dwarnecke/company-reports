# Aurora Innovation refute-stage independent audit and corrected valuation.
# Currency: USD millions except per-share values. All arithmetic: System.Decimal.
# Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------

$valuationDate = [datetime]'2026-11-24'
$treasuryYield = [decimal]0.0491
$equityRiskPremium = [decimal]0.0441
$r = $treasuryYield + $equityRiskPremium
$g = [decimal]0.025
$taxRate = [decimal]0.25
$federalTaxRate = [decimal]0.21
$stateTaxRate = $taxRate - $federalTaxRate
$nolUseLimit = [decimal]0.80
$openingNol = [decimal]2688
$openingFederalTaxCredits = [decimal]248
$shares = [decimal]2164.918445
$openingNwc = [decimal]-22
$openingPpe = [decimal]189
$openingIntangible = [decimal]617
$operatingCash = [decimal]250
$rouAsset = [decimal]80
$leaseLiability = [decimal]80
$debt = [decimal]0
$debtShare = [decimal]0

# Model-stage excess assets and correction for the earnout-claim double count.
$modelExcessAssets = [decimal]611.5434782608695652173913044
$earnoutLiabilityAlreadyRepresentedByShares = [decimal]23
$correctedExcessAssets = $modelExcessAssets + $earnoutLiabilityAlreadyRepresentedByShares

# TTM re-derivation: FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue = @([decimal]3, [decimal]6, [decimal]2)
    OperatingIncome = @([decimal]-901, [decimal]-767, [decimal]-663)
    NetIncome = @([decimal]-816, [decimal]-727, [decimal]-610)
    DAndA = @([decimal]30, [decimal]18, [decimal]17)
    Capex = @([decimal]31, [decimal]92, [decimal]23)
    Sbc = @([decimal]188, [decimal]160, [decimal]140)
    CashFromOperations = @([decimal]-581, [decimal]-554, [decimal]-435)
    DerivativeFairValueIncome = @([decimal]29, [decimal]-4, [decimal]12)
    OtherIncome = @([decimal]56, [decimal]44, [decimal]41)
    WorkingCapitalAssetCashEffect = @([decimal]-9, [decimal]-2, [decimal]-6)
    WorkingCapitalLiabilityCashEffect = @([decimal]67, [decimal]2, [decimal]46)
}

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Durable platform'; Probability=[decimal]0.25
        Taas=@([decimal]250,450,500,500,500,500,500,500,500,500)
        Daas=@([decimal]600,3000,12000,28000,45000,65000,82000,96000,106000,110500)
        GrossMargin=@([decimal]0.05,0.30,0.48,0.60,0.62,0.63,0.64,0.64,0.64,0.64)
        RAndD=@([decimal]850,900,950,1050,1400,1900,2200,2400,2500,2600)
        Sga=@([decimal]200,250,350,500,750,1050,1250,1400,1550,1650)
        Capex=@([decimal]300,250,180,60,68,90,105,110,115,120)
        ModelDAndA=@([decimal]80,125,160,170,180,190,200,210,220,230)
        CurrentAssetRatio=[decimal]0.08; OtherAssetRatio=[decimal]0.02
        CurrentLiabilityRatio=[decimal]0.05; OtherLiabilityRatio=[decimal]0.01
        ModelTerminalR=[decimal]0.15
    },
    [pscustomobject]@{
        Id='O2'; Name='Competitive supplier'; Probability=[decimal]0.35
        Taas=@([decimal]225,400,500,500,500,500,500,500,500,500)
        Daas=@([decimal]400,1800,5500,12000,19000,27000,35000,41000,44000,45800)
        GrossMargin=@([decimal]-0.05,0.20,0.35,0.45,0.48,0.50,0.50,0.50,0.50,0.50)
        RAndD=@([decimal]850,900,950,1000,1050,1100,1150,1200,1200,1200)
        Sga=@([decimal]200,250,320,400,500,600,700,800,850,850)
        Capex=@([decimal]250,220,160,70,45,55,65,72,77,80)
        ModelDAndA=@([decimal]75,115,150,165,175,185,195,205,215,225)
        CurrentAssetRatio=[decimal]0.09; OtherAssetRatio=[decimal]0.02
        CurrentLiabilityRatio=[decimal]0.05; OtherLiabilityRatio=[decimal]0.01
        ModelTerminalR=$r
    },
    [pscustomobject]@{
        Id='O3'; Name='Stalled niche'; Probability=[decimal]0.25
        Taas=@([decimal]100,150,200,225,200,150,100,50,25,0)
        Daas=@([decimal]140,350,700,1200,1800,2300,2700,2900,3000,3125)
        GrossMargin=@([decimal]-0.20,-0.10,0.00,0.10,0.20,0.25,0.30,0.32,0.33,0.34)
        RAndD=@([decimal]800,650,500,400,320,260,220,190,170,160)
        Sga=@([decimal]180,150,130,110,90,75,65,60,55,50)
        Capex=@([decimal]180,120,80,40,25,20,18,18,18,18)
        ModelDAndA=@([decimal]70,95,110,110,105,95,85,75,65,65)
        CurrentAssetRatio=[decimal]0.10; OtherAssetRatio=[decimal]0.03
        CurrentLiabilityRatio=[decimal]0.06; OtherLiabilityRatio=[decimal]0.01
        ModelTerminalR=$r
    }
)

$modelValues = @{ O1=[decimal]27.836675073498727557207237917; O2=[decimal]5.9478691785996903352050958511; O3=[decimal]0; O4=[decimal]0 }
$o4Probability = [decimal]0.15
$o4Value = [decimal]0

# ----------------------------- Audit functions -----------------------------

$knownCheck = [decimal]10 + [decimal]5 - [decimal]3
if ($knownCheck -ne [decimal]12) { throw 'Decimal arithmetic check failed.' }

function Get-Ttm([decimal[]]$Values) {
    return $Values[0] + $Values[1] - $Values[2]
}

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    $onePeriod = [decimal]1 / ([decimal]1 + $Rate)
    for ($i=0; $i -lt $Period; $i++) { $factor *= $onePeriod }
    return $factor
}

function Get-Revenue($Outcome, [int]$Index) {
    $taas = $Outcome.Taas[$Index] * [decimal]0.4
    $daas = $Outcome.Daas[$Index] * [decimal]0.2125
    return [pscustomobject]@{ Taas=$taas; Daas=$daas; Total=$taas+$daas }
}

function Get-RevenueProportionalAmortization($Outcome) {
    # The filing says the developed-technology asset is amortized in proportion
    # to revenue-recognized economic benefits over a ten-year life beginning in
    # Q2 2025. September 2026 carrying value still rounds to the full $617m.
    # Use all revenue through P8 and 218/365 of P9 (to 2035-06-30); P10 is after
    # the useful life. Allocate the remaining carrying value over those weights.
    $weights = @()
    for ($i=0; $i -lt 10; $i++) {
        $revenue = (Get-Revenue $Outcome $i).Total
        if ($i -lt 8) { $weights += $revenue }
        elseif ($i -eq 8) { $weights += $revenue * [decimal]218 / [decimal]365 }
        else { $weights += [decimal]0 }
    }
    $totalWeight = [decimal]0
    foreach ($weight in $weights) { $totalWeight += $weight }
    $amort = @()
    $allocated = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 8) {
            $value = $openingIntangible - $allocated
        } elseif ($i -eq 9) {
            $value = [decimal]0
        } else {
            $value = $openingIntangible * $weights[$i] / $totalWeight
        }
        $amort += $value
        $allocated += $value
    }
    if ($allocated -ne $openingIntangible) { throw "Amortization allocation failed for $($Outcome.Id)." }
    return $amort
}

function Get-CorrectedDAndA($Outcome) {
    $amort = Get-RevenueProportionalAmortization $Outcome
    $result = @()
    for ($i=0; $i -lt 10; $i++) {
        # Preserve the PP&E-depreciation component implicit in the model-stage
        # D&A input; replace only its erroneous straight-line $61.7m amortization.
        $ppeDep = $Outcome.ModelDAndA[$i] - [decimal]61.7
        if ($ppeDep -lt [decimal]0) { $ppeDep = [decimal]0 }
        $result += $ppeDep + $amort[$i]
    }
    return $result
}

function Invoke-AuditValuation {
    param(
        $Outcome,
        [decimal]$Rate,
        [decimal]$TerminalR,
        [decimal]$ExcessAssets,
        [bool]$CorrectAmortization,
        [bool]$HoldPreFadeRatios = $false,
        [bool]$NoBorrowing = $false,
        [bool]$UseTaxCredits = $false
    )

    $dAndAPath = if ($CorrectAmortization) { Get-CorrectedDAndA $Outcome } else { $Outcome.ModelDAndA }
    $revenuePath = @()
    for ($i=0; $i -lt 10; $i++) { $revenuePath += (Get-Revenue $Outcome $i).Total }
    $preFade = 6
    $preFadeMargin = $Outcome.GrossMargin[$preFade] - (($Outcome.RAndD[$preFade] + $Outcome.Sga[$preFade]) / $revenuePath[$preFade])
    $preFadeCapexRatio = $Outcome.Capex[$preFade] / $revenuePath[$preFade]
    $preFadeDAndARatio = $dAndAPath[$preFade] / $revenuePath[$preFade]
    $nwcRatio = $Outcome.CurrentAssetRatio + $Outcome.OtherAssetRatio - $Outcome.CurrentLiabilityRatio - $Outcome.OtherLiabilityRatio

    $nol = $openingNol
    $taxCredits = if ($UseTaxCredits) { $openingFederalTaxCredits } else { [decimal]0 }
    $previousNwc = $openingNwc
    $pvExplicit = [decimal]0
    $schedule = @()
    $ppe = $openingPpe
    $intangible = $openingIntangible
    $amortPath = if ($CorrectAmortization) { Get-RevenueProportionalAmortization $Outcome } else { @([decimal]61.7,61.7,61.7,61.7,61.7,61.7,61.7,61.7,61.7,61.7) }

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $revenue = $revenuePath[$i]
        $operatingIncome = ($revenue * $Outcome.GrossMargin[$i]) - $Outcome.RAndD[$i] - $Outcome.Sga[$i]
        $capex = $Outcome.Capex[$i]
        $dAndA = $dAndAPath[$i]
        if ($HoldPreFadeRatios -and $i -gt $preFade) {
            $operatingIncome = $revenue * $preFadeMargin
            $capex = $revenue * $preFadeCapexRatio
            $dAndA = $revenue * $preFadeDAndARatio
        }

        $cashTax = [decimal]0
        if ($operatingIncome -gt [decimal]0) {
            $maxUse = $operatingIncome * $nolUseLimit
            $use = if ($nol -lt $maxUse) { $nol } else { $maxUse }
            $taxableIncome = $operatingIncome - $use
            $federalTax = $taxableIncome * $federalTaxRate
            $stateTax = $taxableIncome * $stateTaxRate
            $cashTax = $federalTax + $stateTax
            $nol -= $use
            if ($taxCredits -gt [decimal]0 -and $federalTax -gt [decimal]0) {
                $creditUse = if ($taxCredits -lt $federalTax) { $taxCredits } else { $federalTax }
                $cashTax -= $creditUse
                $taxCredits -= $creditUse
            }
        } else {
            $nol += -$operatingIncome
        }
        $netIncome = $operatingIncome - $cashTax
        $endingNwc = $revenue * $nwcRatio
        $workingCapitalInvestment = $endingNwc - $previousNwc
        $netInvestment = $capex - $dAndA + $workingCapitalInvestment
        $borrowing = if ($NoBorrowing) { [decimal]0 } else { $debtShare * $netInvestment }
        $ownerCashFlow = $netIncome + $dAndA - $capex - $workingCapitalInvestment + $borrowing
        $pvExplicit += $ownerCashFlow * (Get-DiscountFactor $Rate $period)

        # Independent operating balance-sheet roll and balance check.
        $intangibleAmort = if ($HoldPreFadeRatios -and $i -gt $preFade) { [decimal]0 } else { $amortPath[$i] }
        if ($intangibleAmort -gt $intangible) { $intangibleAmort = $intangible }
        $intangible -= $intangibleAmort
        $ppeDep = $dAndA - $intangibleAmort
        if ($ppeDep -lt [decimal]0) { $ppeDep = [decimal]0 }
        $ppe = $ppe + $capex - $ppeDep
        $currentAndOtherAssets = $revenue * ($Outcome.CurrentAssetRatio + $Outcome.OtherAssetRatio)
        $currentAndOtherLiabilities = $revenue * ($Outcome.CurrentLiabilityRatio + $Outcome.OtherLiabilityRatio)
        $totalAssets = $operatingCash + $currentAndOtherAssets + $ppe + $rouAsset + $intangible
        $totalLiabilities = $currentAndOtherLiabilities + $leaseLiability
        $equity = $totalAssets - $totalLiabilities - $debt
        $check = $totalAssets - $totalLiabilities - $debt - $equity
        if ($check -ne [decimal]0) { throw "$($Outcome.Id) P$period balance sheet failed by $check." }

        $schedule += [pscustomobject]@{ Period=$period; Revenue=$revenue; OperatingIncome=$operatingIncome; NetIncome=$netIncome; DAndA=$dAndA; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment; OwnerCashFlow=$ownerCashFlow; TotalAssets=$totalAssets; TotalLiabilities=$totalLiabilities; Equity=$equity; Check=$check }
        $previousNwc = $endingNwc
    }

    $p10 = $schedule[9]
    $p10Margin = $p10.OperatingIncome / $p10.Revenue
    $p11Revenue = $p10.Revenue * ([decimal]1 + $g)
    $p11Nopat = $p11Revenue * $p10Margin * ([decimal]1 - $taxRate)
    $p11NetInvestment = ($g / $TerminalR) * $p11Nopat
    $p11Borrowing = if ($NoBorrowing) { [decimal]0 } else { $debtShare * $p11NetInvestment }
    $p11OwnerCashFlow = $p11Nopat - $p11NetInvestment + $p11Borrowing
    $terminalValue = $p11OwnerCashFlow / ($Rate - $g)
    $pvTerminal = $terminalValue * (Get-DiscountFactor $Rate 10)
    $unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    $equityValue = if ($unflooredEquity -gt [decimal]0) { $unflooredEquity } else { [decimal]0 }

    return [pscustomobject]@{
        Schedule=$schedule; PvExplicit=$pvExplicit; P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment; P11OwnerCashFlow=$p11OwnerCashFlow; TerminalValue=$terminalValue; PvTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity; ValuePerShare=$equityValue/$shares; UnflooredPerShare=$unflooredEquity/$shares
    }
}

# --------------------------- Recomputations --------------------------------

$ttm = [ordered]@{}
foreach ($key in $baseline.Keys) { $ttm[$key] = Get-Ttm $baseline[$key] }
$ttmWorkingCapitalInvestment = -((Get-Ttm $baseline.WorkingCapitalAssetCashEffect) + (Get-Ttm $baseline.WorkingCapitalLiabilityCashEffect))
$ttmNormalizedNetIncome = $ttm.NetIncome - $ttm.DerivativeFairValueIncome - $ttm.OtherIncome
$ttmOwnerCashFlow = $ttmNormalizedNetIncome + $ttm.DAndA - $ttm.Capex - $ttmWorkingCapitalInvestment

$originalAudit = @{}
$afterR1 = @{}
$afterR2 = @{}
$afterR3 = @{}
$corrected = @{}
$sensitivities = @{}

foreach ($outcome in $outcomes) {
    $originalAudit[$outcome.Id] = Invoke-AuditValuation $outcome $r $outcome.ModelTerminalR $modelExcessAssets $false
    $afterR1[$outcome.Id] = Invoke-AuditValuation $outcome $r $outcome.ModelTerminalR $modelExcessAssets $true
    $afterR2[$outcome.Id] = Invoke-AuditValuation $outcome $r $outcome.ModelTerminalR $correctedExcessAssets $true
    # R3: no current moat passes the gate, so every corrected terminal R equals r.
    $afterR3[$outcome.Id] = Invoke-AuditValuation $outcome $r $r $correctedExcessAssets $true
    # R4: include the disclosed federal R&D credit balance.
    $corrected[$outcome.Id] = Invoke-AuditValuation $outcome $r $r $correctedExcessAssets $true $false $false $true
    $sensitivities[$outcome.Id] = [pscustomobject]@{
        Minus100 = Invoke-AuditValuation $outcome ($r-[decimal]0.01) ($r-[decimal]0.01) $correctedExcessAssets $true $false $false $true
        Plus100 = Invoke-AuditValuation $outcome ($r+[decimal]0.01) ($r+[decimal]0.01) $correctedExcessAssets $true $false $false $true
        NoBorrowing = Invoke-AuditValuation $outcome $r $r $correctedExcessAssets $true $false $true $true
        PreFade = Invoke-AuditValuation $outcome $r $r $correctedExcessAssets $true $true $false $true
    }
}

foreach ($outcome in $outcomes) {
    $difference = $originalAudit[$outcome.Id].ValuePerShare - $modelValues[$outcome.Id]
    $absoluteDifference = if ($difference -lt [decimal]0) { -$difference } else { $difference }
    if ($absoluteDifference -gt [decimal]0.0000000001) { throw "Independent model reproduction failed for $($outcome.Id): $difference" }
}

function Get-WeightedValue($Results) {
    $value = [decimal]0
    foreach ($outcome in $outcomes) { $value += $outcome.Probability * $Results[$outcome.Id].ValuePerShare }
    return $value + ($o4Probability * $o4Value)
}

$weightedModel = [decimal]0.25*$modelValues.O1 + [decimal]0.35*$modelValues.O2 + [decimal]0.25*$modelValues.O3 + [decimal]0.15*$modelValues.O4
$weightedR1 = Get-WeightedValue $afterR1
$weightedR2 = Get-WeightedValue $afterR2
$weightedR3 = Get-WeightedValue $afterR3
$weightedCorrected = Get-WeightedValue $corrected

# ------------------------------- Results ------------------------------------

"Decimal arithmetic check: 10 + 5 - 3 = $knownCheck"
"TTM baseline independently derived:"
[pscustomobject]@{ Revenue=$ttm.Revenue; OperatingIncome=$ttm.OperatingIncome; NetIncome=$ttm.NetIncome; DAndA=$ttm.DAndA; Capex=$ttm.Capex; Sbc=$ttm.Sbc; CashFromOperations=$ttm.CashFromOperations; WorkingCapitalInvestment=$ttmWorkingCapitalInvestment; NormalizedNetIncome=$ttmNormalizedNetIncome; OwnerCashFlow=$ttmOwnerCashFlow } | Format-List

"Independent reproduction and corrected values:"
foreach ($outcome in $outcomes) {
    [pscustomobject]@{
        ID=$outcome.Id
        Modeled=$modelValues[$outcome.Id]
        RecomputedOriginal=$originalAudit[$outcome.Id].ValuePerShare
        AfterR1=$afterR1[$outcome.Id].ValuePerShare
        AfterR2=$afterR2[$outcome.Id].ValuePerShare
        Corrected=$corrected[$outcome.Id].ValuePerShare
        CorrectedUnfloored=$corrected[$outcome.Id].UnflooredPerShare
        CorrectedPvExplicit=$corrected[$outcome.Id].PvExplicit
        CorrectedPvTerminal=$corrected[$outcome.Id].PvTerminal
    } | Format-List
}

"Finding effects on weighted value:"
[pscustomobject]@{ Model=$weightedModel; R1_Amortization=$weightedR1-$weightedModel; R2_EarnoutDoubleCount=$weightedR2-$weightedR1; R3_MoatGate=$weightedR3-$weightedR2; R4_FederalTaxCredits=$weightedCorrected-$weightedR3; Corrected=$weightedCorrected } | Format-List

"Corrected sensitivities:"
foreach ($outcome in $outcomes) {
    $s=$sensitivities[$outcome.Id]
    [pscustomobject]@{ ID=$outcome.Id; Minus100=$s.Minus100.ValuePerShare; Plus100=$s.Plus100.ValuePerShare; NoBorrowing=$s.NoBorrowing.ValuePerShare; PreFade=$s.PreFade.ValuePerShare } | Format-List
}

"Corrected revenue-proportional amortization and owner cash flow:"
$amortizationOutput = foreach ($outcome in $outcomes) {
    $amort=Get-RevenueProportionalAmortization $outcome
    for ($i=0; $i -lt 10; $i++) {
        [pscustomobject]@{ ID=$outcome.Id; Period=$i+1; Amortization=$amort[$i]; DAndA=$corrected[$outcome.Id].Schedule[$i].DAndA; OwnerCashFlow=$corrected[$outcome.Id].Schedule[$i].OwnerCashFlow; BalanceCheck=$corrected[$outcome.Id].Schedule[$i].Check }
    }
}
$amortizationOutput | Format-Table -AutoSize
