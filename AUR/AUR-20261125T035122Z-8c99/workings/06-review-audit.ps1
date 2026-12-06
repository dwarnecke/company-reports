# Aurora Innovation review-stage independent recomputation.
# Currency: USD millions except per-share values. All arithmetic: System.Decimal.
# Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------

$valuationDate = [datetime]'2026-11-24'
$r = [decimal]0.0932
$g = [decimal]0.025
$taxRate = [decimal]0.25
$federalRate = [decimal]0.21
$stateRate = [decimal]0.04
$nolLimit = [decimal]0.80
$openingNol = [decimal]2688
$federalCredits = [decimal]248
$shares = [decimal]2164.918445
$openingNwc = [decimal]-22
$openingIntangible = [decimal]617
$debtShare = [decimal]0

$cashAndShortInvestments = [decimal]1034
$q4CashUseGuidance = [decimal]250
$daysFromQuarterEnd = [decimal]55
$daysInQuarter = [decimal]92
$minimumOperatingCash = [decimal]250
$earnoutLiability = [decimal]23
$postQuarterCashUse = $q4CashUseGuidance * $daysFromQuarterEnd / $daysInQuarter
$modelExcessAssets = $cashAndShortInvestments - $postQuarterCashUse - $minimumOperatingCash - $earnoutLiability
$correctedExcessAssets = $modelExcessAssets + $earnoutLiability

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Durable platform'; Probability=[decimal]0.25
        Taas=@([decimal]250,450,500,500,500,500,500,500,500,500)
        Daas=@([decimal]600,3000,12000,28000,45000,65000,82000,96000,106000,110500)
        GrossMargin=@([decimal]0.05,0.30,0.48,0.60,0.62,0.63,0.64,0.64,0.64,0.64)
        RAndD=@([decimal]850,900,950,1050,1400,1900,2200,2400,2500,2600)
        Sga=@([decimal]200,250,350,500,750,1050,1250,1400,1550,1650)
        Capex=@([decimal]300,250,180,60,68,90,105,110,115,120)
        OriginalDAndA=@([decimal]80,125,160,170,180,190,200,210,220,230)
        NwcRatio=[decimal]0.04
        OriginalTerminalR=[decimal]0.15
    },
    [pscustomobject]@{
        Id='O2'; Name='Competitive supplier'; Probability=[decimal]0.35
        Taas=@([decimal]225,400,500,500,500,500,500,500,500,500)
        Daas=@([decimal]400,1800,5500,12000,19000,27000,35000,41000,44000,45800)
        GrossMargin=@([decimal]-0.05,0.20,0.35,0.45,0.48,0.50,0.50,0.50,0.50,0.50)
        RAndD=@([decimal]850,900,950,1000,1050,1100,1150,1200,1200,1200)
        Sga=@([decimal]200,250,320,400,500,600,700,800,850,850)
        Capex=@([decimal]250,220,160,70,45,55,65,72,77,80)
        OriginalDAndA=@([decimal]75,115,150,165,175,185,195,205,215,225)
        NwcRatio=[decimal]0.05
        OriginalTerminalR=$r
    },
    [pscustomobject]@{
        Id='O3'; Name='Stalled niche'; Probability=[decimal]0.25
        Taas=@([decimal]100,150,200,225,200,150,100,50,25,0)
        Daas=@([decimal]140,350,700,1200,1800,2300,2700,2900,3000,3125)
        GrossMargin=@([decimal]-0.20,-0.10,0.00,0.10,0.20,0.25,0.30,0.32,0.33,0.34)
        RAndD=@([decimal]800,650,500,400,320,260,220,190,170,160)
        Sga=@([decimal]180,150,130,110,90,75,65,60,55,50)
        Capex=@([decimal]180,120,80,40,25,20,18,18,18,18)
        OriginalDAndA=@([decimal]70,95,110,110,105,95,85,75,65,65)
        NwcRatio=[decimal]0.06
        OriginalTerminalR=$r
    }
)

$expectedFinal = @{
    O1=[decimal]25.5348222127207902
    O2=[decimal]5.9988821797651143
    O3=[decimal]0
    O4=[decimal]0
}
$expectedProbabilities = @{ O1=[decimal]0.25; O2=[decimal]0.35; O3=[decimal]0.25; O4=[decimal]0.15 }
$expectedSensitivities = @{
    O1=@([decimal]30.0624143097,[decimal]21.9532210018,[decimal]25.5348222127,[decimal]24.8216834345)
    O2=@([decimal]7.2039027367,[decimal]5.0477127126,[decimal]5.9988821798,[decimal]5.3727534138)
    O3=@([decimal]0,[decimal]0,[decimal]0,[decimal]0)
}

# --------------------------- Independent methods ---------------------------

$knownCheck = [decimal]10 + [decimal]5 - [decimal]3
if ($knownCheck -ne [decimal]12) { throw 'Decimal arithmetic check failed.' }

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    $oneYear = [decimal]1 / ([decimal]1 + $Rate)
    for ($year=1; $year -le $Period; $year++) { $factor *= $oneYear }
    return $factor
}

function Get-RevenuePath($Outcome) {
    $path = @()
    for ($i=0; $i -lt 10; $i++) {
        $path += ($Outcome.Taas[$i] * [decimal]0.4) + ($Outcome.Daas[$i] * [decimal]0.2125)
    }
    return $path
}

function Get-CorrectedAmortization($Outcome, [decimal[]]$RevenuePath) {
    $weights = @()
    for ($i=0; $i -lt 10; $i++) {
        if ($i -lt 8) { $weights += $RevenuePath[$i] }
        elseif ($i -eq 8) { $weights += $RevenuePath[$i] * [decimal]218 / [decimal]365 }
        else { $weights += [decimal]0 }
    }
    $sumWeights = [decimal]0
    foreach ($weight in $weights) { $sumWeights += $weight }
    $path = @()
    $allocated = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 8) { $amount = $openingIntangible - $allocated }
        elseif ($i -eq 9) { $amount = [decimal]0 }
        else { $amount = $openingIntangible * $weights[$i] / $sumWeights }
        $path += $amount
        $allocated += $amount
    }
    if ($allocated -ne $openingIntangible) { throw "$($Outcome.Id) corrected amortization does not total $openingIntangible." }
    return $path
}

function Get-DAndAPath($Outcome, [decimal[]]$RevenuePath, [bool]$CorrectAmortization) {
    if (-not $CorrectAmortization) { return $Outcome.OriginalDAndA }
    $amortization = Get-CorrectedAmortization $Outcome $RevenuePath
    $path = @()
    for ($i=0; $i -lt 10; $i++) {
        $ppeDepreciation = $Outcome.OriginalDAndA[$i] - [decimal]61.7
        if ($ppeDepreciation -lt [decimal]0) { $ppeDepreciation = [decimal]0 }
        $path += $ppeDepreciation + $amortization[$i]
    }
    return $path
}

function Get-Value {
    param(
        $Outcome,
        [decimal]$Rate,
        [decimal]$TerminalReturn,
        [decimal]$ExcessAssets,
        [bool]$CorrectAmortization,
        [bool]$UseFederalCredits,
        [bool]$HoldPreFade = $false,
        [bool]$NoBorrowing = $false
    )

    $revenuePath = Get-RevenuePath $Outcome
    $dAndAPath = Get-DAndAPath $Outcome $revenuePath $CorrectAmortization
    $preFadeIndex = 6
    $preFadeOperatingMargin = $Outcome.GrossMargin[$preFadeIndex] - (($Outcome.RAndD[$preFadeIndex] + $Outcome.Sga[$preFadeIndex]) / $revenuePath[$preFadeIndex])
    $preFadeCapexRatio = $Outcome.Capex[$preFadeIndex] / $revenuePath[$preFadeIndex]
    $preFadeDAndARatio = $dAndAPath[$preFadeIndex] / $revenuePath[$preFadeIndex]

    $nol = $openingNol
    $credits = if ($UseFederalCredits) { $federalCredits } else { [decimal]0 }
    $priorNwc = $openingNwc
    $pvExplicit = [decimal]0
    $schedule = @()

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $revenue = $revenuePath[$i]
        $operatingIncome = ($revenue * $Outcome.GrossMargin[$i]) - $Outcome.RAndD[$i] - $Outcome.Sga[$i]
        $capex = $Outcome.Capex[$i]
        $dAndA = $dAndAPath[$i]
        if ($HoldPreFade -and $i -gt $preFadeIndex) {
            $operatingIncome = $revenue * $preFadeOperatingMargin
            $capex = $revenue * $preFadeCapexRatio
            $dAndA = $revenue * $preFadeDAndARatio
        }

        $cashTax = [decimal]0
        if ($operatingIncome -le [decimal]0) {
            $nol += -$operatingIncome
        } else {
            $allowedNol = $operatingIncome * $nolLimit
            $nolUsed = if ($nol -lt $allowedNol) { $nol } else { $allowedNol }
            $taxableIncome = $operatingIncome - $nolUsed
            $federalTax = $taxableIncome * $federalRate
            $stateTax = $taxableIncome * $stateRate
            $cashTax = $federalTax + $stateTax
            $nol -= $nolUsed
            if ($credits -gt [decimal]0) {
                $creditUsed = if ($credits -lt $federalTax) { $credits } else { $federalTax }
                $cashTax -= $creditUsed
                $credits -= $creditUsed
            }
        }

        $netIncome = $operatingIncome - $cashTax
        $endingNwc = $revenue * $Outcome.NwcRatio
        $workingCapitalInvestment = $endingNwc - $priorNwc
        $netInvestment = $capex - $dAndA + $workingCapitalInvestment
        $borrowing = if ($NoBorrowing) { [decimal]0 } else { $debtShare * $netInvestment }
        $ownerCashFlow = $netIncome + $dAndA - $capex - $workingCapitalInvestment + $borrowing
        $pvExplicit += $ownerCashFlow * (Get-DiscountFactor $Rate $period)
        $schedule += [pscustomobject]@{ Period=$period; Revenue=$revenue; OperatingIncome=$operatingIncome; NetIncome=$netIncome; DAndA=$dAndA; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment; OwnerCashFlow=$ownerCashFlow }
        $priorNwc = $endingNwc
    }

    $p10 = $schedule[9]
    $terminalMargin = $p10.OperatingIncome / $p10.Revenue
    $p11Revenue = $p10.Revenue * ([decimal]1 + $g)
    $p11Nopat = $p11Revenue * $terminalMargin * ([decimal]1 - $taxRate)
    $p11NetInvestment = ($g / $TerminalReturn) * $p11Nopat
    $p11Borrowing = if ($NoBorrowing) { [decimal]0 } else { $debtShare * $p11NetInvestment }
    $p11OwnerCashFlow = $p11Nopat - $p11NetInvestment + $p11Borrowing
    $terminalValue = $p11OwnerCashFlow / ($Rate - $g)
    $pvTerminal = $terminalValue * (Get-DiscountFactor $Rate 10)
    $unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    $equity = if ($unflooredEquity -gt [decimal]0) { $unflooredEquity } else { [decimal]0 }

    return [pscustomobject]@{
        Schedule=$schedule
        PvExplicit=$pvExplicit
        P11Nopat=$p11Nopat
        P11NetInvestment=$p11NetInvestment
        TerminalValue=$terminalValue
        PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity
        ValuePerShare=$equity/$shares
        UnflooredPerShare=$unflooredEquity/$shares
    }
}

function Get-WeightedValue($Values) {
    return ([decimal]0.25*$Values.O1.ValuePerShare) + ([decimal]0.35*$Values.O2.ValuePerShare) + ([decimal]0.25*$Values.O3.ValuePerShare)
}

function Get-Absolute([decimal]$Number) {
    if ($Number -lt [decimal]0) { return -$Number }
    return $Number
}

# ------------------------------ Recompute ----------------------------------

$beforeFindings = @{}
$afterR1 = @{}
$afterR2 = @{}
$afterR3 = @{}
$final = @{}
$sensitivities = @{}

foreach ($outcome in $outcomes) {
    $beforeFindings[$outcome.Id] = Get-Value $outcome $r $outcome.OriginalTerminalR $modelExcessAssets $false $false
    $afterR1[$outcome.Id] = Get-Value $outcome $r $outcome.OriginalTerminalR $modelExcessAssets $true $false
    $afterR2[$outcome.Id] = Get-Value $outcome $r $outcome.OriginalTerminalR $correctedExcessAssets $true $false
    $afterR3[$outcome.Id] = Get-Value $outcome $r $r $correctedExcessAssets $true $false
    $final[$outcome.Id] = Get-Value $outcome $r $r $correctedExcessAssets $true $true
    $sensitivities[$outcome.Id] = [pscustomobject]@{
        Minus100=Get-Value $outcome ($r-[decimal]0.01) ($r-[decimal]0.01) $correctedExcessAssets $true $true
        Plus100=Get-Value $outcome ($r+[decimal]0.01) ($r+[decimal]0.01) $correctedExcessAssets $true $true
        NoBorrowing=Get-Value $outcome $r $r $correctedExcessAssets $true $true $false $true
        PreFade=Get-Value $outcome $r $r $correctedExcessAssets $true $true $true $false
    }
}

$o4UnflooredEquity = [decimal]-200 * (Get-DiscountFactor $r 2)
$o4Value = [decimal]0
$weightedFinal = Get-WeightedValue $final
$probabilitySum = [decimal]0.25 + [decimal]0.35 + [decimal]0.25 + [decimal]0.15
$weightedFromPrintedFourDecimals = ([decimal]0.25*[decimal]25.5348) + ([decimal]0.35*[decimal]5.9989)
$weightedFromJsonCents = ([decimal]0.25*[decimal]25.53) + ([decimal]0.35*[decimal]6.00)

$weightedBefore = Get-WeightedValue $beforeFindings
$weightedR1 = Get-WeightedValue $afterR1
$weightedR2 = Get-WeightedValue $afterR2
$weightedR3 = Get-WeightedValue $afterR3

foreach ($id in @('O1','O2','O3')) {
    $difference = Get-Absolute ($final[$id].ValuePerShare - $expectedFinal[$id])
    if ($difference -gt [decimal]0.0000000001) { throw "$id final value differs from refute by $difference." }
}
if ($o4Value -ne $expectedFinal.O4) { throw 'O4 final value mismatch.' }
if ((Get-Absolute ($probabilitySum-[decimal]1)) -gt [decimal]0.000000001) { throw 'Probability sum fails tolerance.' }

foreach ($id in @('O1','O2','O3')) {
    $actual = @($sensitivities[$id].Minus100.ValuePerShare,$sensitivities[$id].Plus100.ValuePerShare,$sensitivities[$id].NoBorrowing.ValuePerShare,$sensitivities[$id].PreFade.ValuePerShare)
    for ($i=0; $i -lt 4; $i++) {
        if ((Get-Absolute ($actual[$i]-$expectedSensitivities[$id][$i])) -gt [decimal]0.0000001) { throw "$id sensitivity $i mismatch." }
    }
}

# ------------------------------- Results -----------------------------------

"Decimal arithmetic check: 10 + 5 - 3 = $knownCheck"
"Excess-assets reconstruction:"
[pscustomobject]@{ CashAndShortInvestments=$cashAndShortInvestments; PostQuarterCashUse=$postQuarterCashUse; MinimumOperatingCash=$minimumOperatingCash; ModelEarnoutDeduction=$earnoutLiability; BeforeR2=$modelExcessAssets; AfterR2=$correctedExcessAssets } | Format-List

"Independent outcome recomputation:"
foreach ($outcome in $outcomes) {
    $id=$outcome.Id
    [pscustomobject]@{ ID=$id; BeforeFindings=$beforeFindings[$id].ValuePerShare; AfterR1=$afterR1[$id].ValuePerShare; AfterR2=$afterR2[$id].ValuePerShare; AfterR3=$afterR3[$id].ValuePerShare; Final=$final[$id].ValuePerShare; UnflooredFinal=$final[$id].UnflooredPerShare; PvExplicit=$final[$id].PvExplicit; PvTerminal=$final[$id].PvTerminal } | Format-List
}
[pscustomobject]@{ ID='O4'; UnflooredEquity=$o4UnflooredEquity; Final=$o4Value } | Format-List

"Applied finding effects:"
[pscustomobject]@{ R1=$weightedR1-$weightedBefore; R2=$weightedR2-$weightedR1; R3=$weightedR3-$weightedR2; R4=$weightedFinal-$weightedR3; FinalWeighted=$weightedFinal } | Format-List

"Table and JSON checks:"
[pscustomobject]@{ ProbabilitySum=$probabilitySum; FullPrecisionWeighted=$weightedFinal; FromPrintedFourDecimals=$weightedFromPrintedFourDecimals; FromJsonCents=$weightedFromJsonCents; FullPrecisionRoundedToCent=[decimal]::Round($weightedFinal,2); PrintedRoundedToCent=[decimal]::Round($weightedFromPrintedFourDecimals,2); JsonRoundedToCent=[decimal]::Round($weightedFromJsonCents,2) } | Format-List

"Sensitivity verification:"
foreach ($outcome in $outcomes) {
    $s=$sensitivities[$outcome.Id]
    [pscustomobject]@{ ID=$outcome.Id; Minus100=$s.Minus100.ValuePerShare; Plus100=$s.Plus100.ValuePerShare; NoBorrowing=$s.NoBorrowing.ValuePerShare; PreFade=$s.PreFade.ValuePerShare } | Format-List
}
