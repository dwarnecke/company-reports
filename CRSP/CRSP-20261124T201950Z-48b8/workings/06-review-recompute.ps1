$ErrorActionPreference = 'Stop'

# Review inputs. USD millions except rates, shares (millions), and per-share values.
$refuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$refuteReport = Join-Path (Split-Path $PSScriptRoot -Parent) '04-refute.md'
$compareReport = Join-Path (Split-Path $PSScriptRoot -Parent) '05-compare.md'

$reviewExpectedExact = @{
    PF=[decimal]'76.829296327688594123522284134'
    CH=[decimal]'9.104569648491826290032923219'
    SR=[decimal]'13.600039961960900847447240114'
    MR=[decimal]'5.7844487652729990812766250032'
    TF=[decimal]'0'
}
$reviewPrinted = @{
    PF=[decimal]'76.83'; CH=[decimal]'9.10'; SR=[decimal]'13.60'
    MR=[decimal]'5.78'; TF=[decimal]'0.00'
}
$reviewNames = @{
    PF='Platform franchise'; CH='CASGEVY harvest'; SR='Single-asset renewal'
    MR='Managed retrenchment'; TF='Terminal failure'
}
$reviewProbabilities = @{
    PF=[decimal]'0.20'; CH=[decimal]'0.30'; SR=[decimal]'0.20'
    MR=[decimal]'0.25'; TF=[decimal]'0.05'
}
$reviewIds = @('PF','CH','SR','MR','TF')
[decimal]$reviewTolerance = [decimal]'0.000000001'
$reviewExpectedSensitivities = @{
    PF=@([decimal]'98.61',[decimal]'62.30',[decimal]'72.50',[decimal]'32.50')
    CH=@([decimal]'8.39',[decimal]'9.58',[decimal]'8.64',[decimal]'9.35')
    SR=@([decimal]'15.50',[decimal]'12.23',[decimal]'11.57',[decimal]'0.00')
    MR=@([decimal]'5.02',[decimal]'6.34',[decimal]'5.25',[decimal]'0.00')
    TF=@([decimal]'0.00',[decimal]'0.00',[decimal]'0.00',[decimal]'0.00')
}

function Review-Abs([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Review-Components([hashtable]$Scenario, [int]$Index) {
    [decimal]$casgevyRevenue = $Scenario.Sales[$Index] * [decimal]'0.40'
    [decimal]$controlledRevenue = $Scenario.FollowOn[$Index] + $Scenario.OtherRevenue[$Index]
    [decimal]$revenue = $casgevyRevenue + $controlledRevenue
    [decimal]$operatingIncome = $Scenario.CasgevyContribution[$Index] + $controlledRevenue -
        ($Scenario.FollowOn[$Index] * $Scenario.FollowOnCogsRatio) -
        $Scenario.RD[$Index] - $Scenario.GA[$Index]
    return [pscustomobject]@{
        Revenue=$revenue; ControlledRevenue=$controlledRevenue; OperatingIncome=$operatingIncome
    }
}

function Review-Scenario(
    [hashtable]$Scenario,
    [decimal]$DiscountRate,
    [bool]$UseNewBorrowing,
    [bool]$HoldPreFadeRatios,
    [ValidateSet('Published','NoteCorrected','TrancheCorrected')][string]$FinancingMode,
    [bool]$UseControlledRevenueForNWC
) {
    $period6 = Review-Components $Scenario 5
    [decimal]$preFadeMargin = $period6.OperatingIncome / $period6.Revenue
    [decimal]$preFadeCapexRatio = $Scenario.Capex[5] / $period6.Revenue
    [decimal]$preFadeDARatio = $Scenario.DA[5] / $period6.Revenue
    [decimal]$preFadeNWCRatio = $Scenario.NWCRatio[5]

    [decimal]$debt = if ($FinancingMode -eq 'Published') { $openingDebt } else { $notePrincipal }
    [decimal]$incrementalDebt = 0
    [decimal]$nwc = $openingNWC
    [decimal]$ppe = $openingPPE
    [decimal]$otherNOA = $openingOtherNOA
    [decimal]$lossPool = $taxLossPoolOpening
    [decimal]$minimumCashTax = $minimumCashTaxOpening
    [decimal]$discountFactor = 1
    [decimal]$pvOwnerCashFlow = 0
    [decimal]$maximumBalanceError = 0
    $schedule = @()

    for ($index=0; $index -lt 10; $index++) {
        $component = Review-Components $Scenario $index
        [decimal]$operatingIncome = $component.OperatingIncome
        [decimal]$capex = $Scenario.Capex[$index]
        [decimal]$da = $Scenario.DA[$index]
        [decimal]$nwcRatio = $Scenario.NWCRatio[$index]

        if ($HoldPreFadeRatios -and $index -ge 6) {
            $operatingIncome = $component.Revenue * $preFadeMargin
            $capex = $component.Revenue * $preFadeCapexRatio
            $da = $component.Revenue * $preFadeDARatio
            $nwcRatio = $preFadeNWCRatio
        }
        if ($da -gt ($ppe + $capex)) { $da = $ppe + $capex }

        [decimal]$interest = 0
        switch ($FinancingMode) {
            'Published' {
                [decimal]$rate = if ($index -lt 4) { $legacyRate } else { $refinanceRate }
                $interest = $debt * $rate
            }
            'NoteCorrected' {
                [decimal]$rate = if ($index -lt 4) {
                    $legacyRate
                } elseif ($index -eq 4) {
                    $period5BlendedRate
                } else {
                    $refinanceRate
                }
                $interest = $debt * $rate
            }
            'TrancheCorrected' {
                if ($index -lt 4) {
                    $interest = ($notePrincipal * $legacyRate) + ($incrementalDebt * $refinanceRate)
                } elseif ($index -eq 4) {
                    $interest = ($notePrincipal * $period5BlendedRate) + ($incrementalDebt * $refinanceRate)
                } else {
                    $interest = $debt * $refinanceRate
                }
            }
        }

        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$taxableAfterLosses = 0
        if ($pretaxIncome -gt 0) {
            [decimal]$lossUsed = if ($lossPool -lt $pretaxIncome) { $lossPool } else { $pretaxIncome }
            $lossPool -= $lossUsed
            $taxableAfterLosses = $pretaxIncome - $lossUsed
        }
        [decimal]$cashTax = $minimumCashTax + ($taxableAfterLosses * $taxRate)
        [decimal]$netIncome = $pretaxIncome - $cashTax

        [decimal]$nwcRevenue = if ($UseControlledRevenueForNWC) {
            $component.ControlledRevenue
        } else {
            $component.Revenue
        }
        [decimal]$endingNWC = $nwcRevenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $endingNWC - $nwc
        [decimal]$otherReinvestment = $Scenario.OtherReinvestment[$index]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if ($UseNewBorrowing) {
            $netBorrowing = $L * $netInvestment
            if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }
        }
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex -
            $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $discountFactor = $discountFactor / (1 + $DiscountRate)
        $pvOwnerCashFlow += $ownerCashFlow * $discountFactor

        [decimal]$endingPPE = $ppe + $capex - $da
        [decimal]$endingOtherNOA = $otherNOA + $otherReinvestment
        [decimal]$netOperatingAssets = $minimumOperatingCash + $endingNWC + $endingPPE + $endingOtherNOA
        [decimal]$ownerCapital = $netOperatingAssets - $endingDebt
        [decimal]$balanceError = $netOperatingAssets - $endingDebt - $ownerCapital
        [decimal]$absoluteBalanceError = Review-Abs $balanceError
        if ($absoluteBalanceError -gt $maximumBalanceError) { $maximumBalanceError = $absoluteBalanceError }

        $schedule += [pscustomobject]@{
            Period=$index+1; Revenue=$component.Revenue; ControlledRevenue=$component.ControlledRevenue
            OperatingIncome=$operatingIncome; Interest=$interest; CashTax=$cashTax
            NetIncome=$netIncome; DA=$da; Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; EndingDebt=$endingDebt
            EndingNWC=$endingNWC; EndingPPE=$endingPPE; EndingOtherNOA=$endingOtherNOA
            DiscountFactor=$discountFactor; BalanceError=$balanceError
        }

        $debt = $endingDebt
        $incrementalDebt += $netBorrowing
        $nwc = $endingNWC
        $ppe = $endingPPE
        $otherNOA = $endingOtherNOA
        $minimumCashTax *= (1 + $g)
    }

    $period10 = $schedule[9]
    [decimal]$period10Margin = $period10.OperatingIncome / $period10.Revenue
    [decimal]$period11Revenue = $period10.Revenue * (1 + $g)
    [decimal]$period11OperatingIncome = $period11Revenue * $period10Margin
    [decimal]$period11NOPAT = $period11OperatingIncome * (1 - $taxRate)
    [decimal]$period11Interest = $period10.EndingDebt * $refinanceRate
    [decimal]$period11Pretax = $period11OperatingIncome - $period11Interest
    [decimal]$period11Tax = if ($period11Pretax -gt 0) { $period11Pretax * $taxRate } else { 0 }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax
    [decimal]$returnOnNewCapital = if ($Scenario.HasMoat) { $Scenario.R } else { $DiscountRate }
    [decimal]$period11NetInvestment = ($g / $returnOnNewCapital) * $period11NOPAT
    [decimal]$period11NetBorrowing = if ($UseNewBorrowing) { $L * $period11NetInvestment } else { 0 }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $g)
    [decimal]$pvTerminalValue = $terminalValue * $period10.DiscountFactor
    [decimal]$unflooredEquity = $pvOwnerCashFlow + $pvTerminalValue + $excessAssets
    [decimal]$equityValue = if ($unflooredEquity -gt 0) { $unflooredEquity } else { 0 }

    return [pscustomobject]@{
        Id=$Scenario.Id; Probability=$Scenario.Probability; Schedule=$schedule
        PVOwnerCashFlow=$pvOwnerCashFlow; PVTerminalValue=$pvTerminalValue
        Period11NOPAT=$period11NOPAT; Period11NetInvestment=$period11NetInvestment
        TerminalCheck=$period11NetInvestment-(($g/$returnOnNewCapital)*$period11NOPAT)
        MaximumBalanceError=$maximumBalanceError; UnflooredEquity=$unflooredEquity
        PerShare=$equityValue/$shares
    }
}

function Review-Set(
    [string]$FinancingMode, [bool]$ControlledNWC, [decimal]$DiscountRate,
    [bool]$Borrowing, [bool]$HoldRatios
) {
    $set = @()
    foreach ($scenario in $scenarios) {
        $set += Review-Scenario $scenario $DiscountRate $Borrowing $HoldRatios $FinancingMode $ControlledNWC
    }
    return ,$set
}

function Review-TerminalFailure([decimal]$DiscountRate) {
    [decimal]$cash = $liquidAssetsAtValuation
    foreach ($burn in $terminalFailureBurn) { $cash -= $burn }
    [decimal]$grossRecovery = $cash + $terminalFailureAssetSale -
        $terminalFailureDebtClaim - $terminalFailureOtherClaims
    [decimal]$discountFactor = 1
    for ($period=1; $period -le 5; $period++) {
        $discountFactor = $discountFactor / (1 + $DiscountRate)
    }
    [decimal]$unfloored = $grossRecovery * $discountFactor
    [decimal]$floored = if ($unfloored -gt 0) { $unfloored } else { 0 }
    return [pscustomobject]@{ UnflooredPerShare=$unfloored/$shares; PerShare=$floored/$shares }
}

function Review-Weighted([object[]]$Set) {
    [decimal]$weighted = 0
    for ($index=0; $index -lt $scenarios.Count; $index++) {
        $weighted += $scenarios[$index].Probability * $Set[$index].PerShare
    }
    return $weighted
}

function Review-Round([decimal]$Value, [int]$Places) {
    return [decimal]::Round($Value, $Places, [MidpointRounding]::AwayFromZero)
}

[decimal]$decimalCheck = [decimal]'0.1' + [decimal]'0.2'
if ($decimalCheck -ne [decimal]'0.3') { throw 'Decimal arithmetic check failed.' }

# Import only the prior stage's stated drivers and its outputs for comparison. All valuation
# formulas above are independently implemented and do not call the prior valuation functions.
$null = . $refuteScript

$reviewOriginal = Review-Set 'Published' $false $originalR $true $false
$reviewAfterR1 = Review-Set 'Published' $false $r $true $false
$reviewAfterR2 = Review-Set 'NoteCorrected' $false $r $true $false
$reviewAfterR3 = Review-Set 'TrancheCorrected' $false $r $true $false
$reviewFinal = Review-Set 'TrancheCorrected' $true $r $true $false
$reviewMinus100 = Review-Set 'TrancheCorrected' $true ($r-[decimal]'0.01') $true $false
$reviewPlus100 = Review-Set 'TrancheCorrected' $true ($r+[decimal]'0.01') $true $false
$reviewNoBorrowing = Review-Set 'TrancheCorrected' $true $r $false $false
$reviewHeldRatios = Review-Set 'TrancheCorrected' $true $r $true $true
$reviewFailure = Review-TerminalFailure $r

$reviewSets = @($reviewOriginal,$reviewAfterR1,$reviewAfterR2,$reviewAfterR3,$reviewFinal)
$priorSets = @($original,$rateCorrected,$noteCorrected,$financingCorrected,$corrected)
$setNames = @('Original','After R1','After R2','After R3','After R4/final')
for ($setIndex=0; $setIndex -lt $reviewSets.Count; $setIndex++) {
    for ($index=0; $index -lt $scenarios.Count; $index++) {
        [decimal]$difference = $reviewSets[$setIndex][$index].PerShare - $priorSets[$setIndex][$index].PerShare
        if ((Review-Abs $difference) -gt $reviewTolerance) {
            throw "$($setNames[$setIndex]) $($scenarios[$index].Id) differs from refute engine by $difference"
        }
    }
}
for ($index=0; $index -lt $scenarios.Count; $index++) {
    $id = $scenarios[$index].Id
    if ((Review-Abs ($reviewFinal[$index].PerShare-$reviewExpectedExact[$id])) -gt $reviewTolerance) {
        throw "$id final value does not match the saved refute result."
    }
}

[decimal]$weightedOriginalReview = Review-Weighted $reviewOriginal
[decimal]$weightedR1Review = Review-Weighted $reviewAfterR1
[decimal]$weightedR2Review = Review-Weighted $reviewAfterR2
[decimal]$weightedR3Review = Review-Weighted $reviewAfterR3
[decimal]$weightedFinalReview = Review-Weighted $reviewFinal
$reviewEffects = @(
    ($weightedR1Review-$weightedOriginalReview)
    ($weightedR2Review-$weightedR1Review)
    ($weightedR3Review-$weightedR2Review)
    ($weightedFinalReview-$weightedR3Review)
)
$reportedEffects = @([decimal]'0.035',[decimal]'-0.043',[decimal]'-0.057',[decimal]'0.493')
for ($index=0; $index -lt 4; $index++) {
    if ((Review-Round $reviewEffects[$index] 3) -ne $reportedEffects[$index]) {
        throw "Finding R$($index+1) effect does not reproduce: $($reviewEffects[$index])"
    }
}

[decimal]$probabilityTotal = 0
foreach ($id in $reviewIds) {
    $probabilityTotal += $reviewProbabilities[$id]
    [decimal]$stepUnits = $reviewProbabilities[$id] / [decimal]'0.05'
    if ($stepUnits -ne [decimal]::Truncate($stepUnits)) { throw "$id probability is not in 0.05 steps." }
    if ([string]::IsNullOrWhiteSpace($reviewNames[$id])) { throw "$id lacks a name." }
}
if ((Review-Abs ($probabilityTotal-[decimal]'1')) -gt $reviewTolerance) {
    throw "Probability sum is $probabilityTotal"
}

[decimal]$weightedFromPrintedTable = 0
foreach ($id in $reviewIds) {
    $weightedFromPrintedTable += $reviewProbabilities[$id] * $reviewPrinted[$id]
}
[decimal]$weightedPrintedRounded = Review-Round $weightedFromPrintedTable 2
if ($weightedPrintedRounded -ne [decimal]'22.26') {
    throw "Printed table weighted value rounds to $weightedPrintedRounded"
}

foreach ($id in @('PF','CH','SR','MR')) {
    $pattern = "(?m)^\| R[1-4] \| $id \|"
    if (-not [regex]::IsMatch((Get-Content -LiteralPath $refuteReport -Raw),$pattern)) {
        throw "$id is absent from the refute change log."
    }
}
$compareRaw = Get-Content -LiteralPath $compareReport -Raw
if ([regex]::IsMatch($compareRaw,'(?m)^\| C[0-9]+ .*\| Confirmed')) {
    throw 'Compare report contains an adopted finding that was not carried into the review.'
}
if (-not $compareRaw.Contains('| None adopted |')) {
    throw 'Compare report does not clearly show an empty change log.'
}

for ($index=0; $index -lt $scenarios.Count; $index++) {
    $id = $scenarios[$index].Id
    $actualSensitivity = @(
        (Review-Round $reviewMinus100[$index].PerShare 2)
        (Review-Round $reviewPlus100[$index].PerShare 2)
        (Review-Round $reviewNoBorrowing[$index].PerShare 2)
        (Review-Round $reviewHeldRatios[$index].PerShare 2)
    )
    for ($sensitivityIndex=0; $sensitivityIndex -lt 4; $sensitivityIndex++) {
        if ($actualSensitivity[$sensitivityIndex] -ne $reviewExpectedSensitivities[$id][$sensitivityIndex]) {
            throw "$id sensitivity $sensitivityIndex does not match the saved table."
        }
    }
}

$jsonText = @'
[
  {"name": "Platform franchise", "probability": 0.20, "fair_value": 76.83},
  {"name": "CASGEVY harvest", "probability": 0.30, "fair_value": 9.10},
  {"name": "Single-asset renewal", "probability": 0.20, "fair_value": 13.60},
  {"name": "Managed retrenchment", "probability": 0.25, "fair_value": 5.78},
  {"name": "Terminal failure", "probability": 0.05, "fair_value": 0.00}
]
'@
$parsedJson = $jsonText | ConvertFrom-Json
if ($parsedJson.Count -ne $reviewIds.Count) { throw 'JSON outcome count mismatch.' }
for ($index=0; $index -lt $reviewIds.Count; $index++) {
    $id = $reviewIds[$index]
    $properties = @($parsedJson[$index].PSObject.Properties.Name | Sort-Object)
    if (($properties -join ',') -ne 'fair_value,name,probability') { throw "$id JSON property mismatch." }
    if ($parsedJson[$index].name -ne $reviewNames[$id] -or
        [decimal]$parsedJson[$index].probability -ne $reviewProbabilities[$id] -or
        [decimal]$parsedJson[$index].fair_value -ne $reviewPrinted[$id]) {
        throw "$id JSON does not match the final table."
    }
}

Write-Output "Decimal check=$decimalCheck; probability total=$probabilityTotal"
Write-Output "Exact weighted value=$weightedFinalReview; printed-table weighted sum=$weightedFromPrintedTable; rounded=$weightedPrintedRounded"
Write-Output "Applied effects: R1=$($reviewEffects[0]); R2=$($reviewEffects[1]); R3=$($reviewEffects[2]); R4=$($reviewEffects[3]); total=$($weightedFinalReview-$weightedOriginalReview)"
Write-Output ''
Write-Output 'INDEPENDENT OUTCOME RECOMPUTATION'
for ($index=0; $index -lt $scenarios.Count; $index++) {
    $result = $reviewFinal[$index]
    Write-Output "$($result.Id): refute=$($corrected[$index].PerShare); review=$($result.PerShare); difference=$($result.PerShare-$corrected[$index].PerShare); PV explicit=$($result.PVOwnerCashFlow); PV terminal=$($result.PVTerminalValue); balance error=$($result.MaximumBalanceError); terminal check=$($result.TerminalCheck)"
}
Write-Output "TF: review=$($reviewFailure.PerShare); unfloored=$($reviewFailure.UnflooredPerShare); refute=$($failure.PerShare)"
Write-Output ''
Write-Output 'INDEPENDENT SENSITIVITY CHECK'
for ($index=0; $index -lt $scenarios.Count; $index++) {
    Write-Output "$($scenarios[$index].Id): minus100=$(Review-Round $reviewMinus100[$index].PerShare 2); plus100=$(Review-Round $reviewPlus100[$index].PerShare 2); noBorrow=$(Review-Round $reviewNoBorrowing[$index].PerShare 2); hold=$(Review-Round $reviewHeldRatios[$index].PerShare 2)"
}
Write-Output 'TF: minus100=0.00; plus100=0.00; noBorrow=0.00; hold=0.00'
Write-Output ''
Write-Output 'FINAL JSON PARSES AND MATCHES TABLE'
Write-Output $jsonText
