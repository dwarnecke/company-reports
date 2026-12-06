# Reddit review-stage independent final check.
# USD millions except per-share amounts. All valuation arithmetic is [decimal].
# Discount factors are built by repeated division; [math]::Pow is not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: reuse the complete driver set recorded by Refute, then independently
# project and value every outcome with a separately implemented calculation.
$SourceModelScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$PrintedValues = [ordered]@{
    O1=[decimal]172.84; O2=[decimal]111.53; O3=[decimal]179.09
    O4=[decimal]56.99; O5=[decimal]27.59; O6=[decimal]46.44; O7=[decimal]0.00
}
$PrintedProbabilities = [ordered]@{
    O1=[decimal]0.35; O2=[decimal]0.25; O3=[decimal]0.15; O4=[decimal]0.15
    O5=[decimal]0.05; O6=[decimal]0.04; O7=[decimal]0.01
}
$PrintedNames = [ordered]@{
    O1='Direct Community'; O2='Hybrid Open Utility'; O3='Paid Data Gateway'
    O4='AI Extraction'; O5='Community Fracture'; O6='Regulatory Enclosure'
    O7='Financial Failure'
}
$PrintedSensitivities = @{
    O1=@([decimal]210.28,[decimal]147.19,[decimal]172.84,[decimal]163.17)
    O2=@([decimal]131.54,[decimal]97.34,[decimal]111.53,[decimal]107.96)
    O3=@([decimal]218.06,[decimal]152.40,[decimal]179.09,[decimal]164.70)
    O4=@([decimal]63.87,[decimal]51.84,[decimal]56.99,[decimal]55.52)
    O5=@([decimal]29.47,[decimal]26.10,[decimal]27.59,[decimal]21.94)
    O6=@([decimal]51.51,[decimal]42.64,[decimal]46.44,[decimal]45.23)
}
$FinalJson = @'
[
  {"name": "Direct Community", "probability": 0.35, "fair_value": 172.84},
  {"name": "Hybrid Open Utility", "probability": 0.25, "fair_value": 111.53},
  {"name": "Paid Data Gateway", "probability": 0.15, "fair_value": 179.09},
  {"name": "AI Extraction", "probability": 0.15, "fair_value": 56.99},
  {"name": "Community Fracture", "probability": 0.05, "fair_value": 27.59},
  {"name": "Regulatory Enclosure", "probability": 0.04, "fair_value": 46.44},
  {"name": "Financial Failure", "probability": 0.01, "fair_value": 0.00}
]
'@

# Load inputs while suppressing the earlier script's report. Dot-sourcing keeps
# the driver arrays available but the valuation below does not call Get-Value.
$null = . $SourceModelScript

# Small known decimal check required by the common policy.
$Known = [decimal]0.25 + [decimal]0.75
if ($Known -ne [decimal]1.00) { throw 'Decimal self-check failed.' }

function Get-ReviewFade {
    param([decimal]$From,[decimal]$To,[int]$Year,[bool]$Hold)
    if ($Hold -or $Year -le 3) { return [decimal]$From }
    $Weight = [decimal]($Year - 3) / [decimal]7
    return [decimal]($From * ([decimal]1 - $Weight) + $To * $Weight)
}

function Get-ReviewMinimum {
    param([decimal]$First,[decimal]$Second)
    if ($First -le $Second) { return [decimal]$First }
    return [decimal]$Second
}

# Re-derive the baseline used by the affected calculations.
$ReviewTTMRevenue = [decimal]($FY25.Revenue + $M9_26.Revenue - $M9_25.Revenue)
$ReviewTTMOI = [decimal]($FY25.OperatingIncome + $M9_26.OperatingIncome - $M9_25.OperatingIncome)
$ReviewOperatingCash = [decimal]($ReviewTTMRevenue * [decimal]0.05)
$ReviewExcessAtSep30 = [decimal]($Cash + $Securities - $ReviewOperatingCash)
$ReviewOpeningWC = [decimal]($OpeningAR + $OpeningPrepaid - $OpeningAP - $OpeningAccrued)
$ReviewWC0 = [decimal]($ReviewOpeningWC / $ReviewTTMRevenue)
$ReviewFY26Ad = [decimal]($M9Ad + $Q4Ad)
$ReviewFY26Other = [decimal]($M9Other + $Q4Other)

# Independently reconstruct R1's 55-day valuation-date cash stub.
$ReviewQ4Revenue = [decimal]($Q4Ad + $Q4Other)
$ReviewQ4SbcTax = [decimal]($ReviewQ4Revenue * $Q3SBCAndRelatedTax / $Q3Revenue)
$ReviewQ4OI = [decimal]($Q4AdjustedEbitda - $ReviewQ4SbcTax - $Q3DA)
$ReviewQ4CashTax = [decimal]($ReviewQ4OI * ([decimal]1 - $NolLimit) * $TaxRate)
$ReviewFY26Revenue = [decimal]($M9_26.Revenue + $ReviewQ4Revenue)
$ReviewQ4WCInvestment = [decimal]($ReviewFY26Revenue * $ReviewWC0 - $ReviewOpeningWC)
$ReviewQ4OwnerCF = [decimal]($ReviewQ4OI - $ReviewQ4CashTax + $Q3DA - $Q3Capex - $ReviewQ4WCInvestment)
$ReviewAfterTaxInterest = [decimal]($Q3InterestIncomeNet * ([decimal]1 - (([decimal]1 - $NolLimit) * $TaxRate)))
$ReviewQ4PriorRevenue = [decimal]($FY25.Revenue - $M9_25.Revenue)
$ReviewTTMRevenueChange = [decimal](($ReviewQ4Revenue - $ReviewQ4PriorRevenue) * $StubDays / $DaysQ4)
$ReviewRequiredCashChange = [decimal]($ReviewTTMRevenueChange * [decimal]0.05)
$ReviewStub = [decimal]((($ReviewQ4OwnerCF + $ReviewAfterTaxInterest) * $StubDays / $DaysQ4) - $ReviewRequiredCashChange)
$ReviewStubPerShare = [decimal]($ReviewStub / $Shares)
$ReviewExcessAtValuation = [decimal]($ReviewExcessAtSep30 + $ReviewStub)

function Get-ReviewValue {
    param(
        [System.Collections.IDictionary]$Case,
        [decimal]$Rate,
        [bool]$NoBorrowing,
        [bool]$HoldRatios,
        [bool]$ApplyR2,
        [bool]$ApplyR1
    )

    $AdRevenue = [decimal](
        $Q4Ad * $DaysQ4Remaining / $DaysQ4 +
        $ReviewFY26Ad * ([decimal]1 + $Case.FY27Ad) * $DaysFY27 / $DaysYear
    )
    $OtherRevenue = [decimal](
        $Q4Other * $DaysQ4Remaining / $DaysQ4 +
        $ReviewFY26Other * ([decimal]1 + $Case.FY27Other) * $DaysFY27 / $DaysYear
    )
    $PriorWC = [decimal]$ReviewOpeningWC
    $OpeningDebt = [decimal]$Debt
    $NolRemaining = [decimal]$OpeningNol
    $Discount = [decimal]1
    $PVExplicit = [decimal]0
    $Schedule = @()

    for ($Year=1; $Year -le 10; $Year++) {
        if ($Year -gt 1) {
            $AdRevenue = [decimal]($AdRevenue * ([decimal]1 + $Case.Ad[$Year-2]))
            $OtherRevenue = [decimal]($OtherRevenue * ([decimal]1 + $Case.Other[$Year-2]))
        }
        $Revenue = [decimal]($AdRevenue + $OtherRevenue)
        $CostRevenue = Get-ReviewFade $Case.Cost0[0] $Case.Cost10[0] $Year $HoldRatios
        $RAndD = Get-ReviewFade $Case.Cost0[1] $Case.Cost10[1] $Year $HoldRatios
        $Sales = Get-ReviewFade $Case.Cost0[2] $Case.Cost10[2] $Year $HoldRatios
        $GAndA = Get-ReviewFade $Case.Cost0[3] $Case.Cost10[3] $Year $HoldRatios
        $OperatingMargin = [decimal]([decimal]1 - $CostRevenue - $RAndD - $Sales - $GAndA)
        $OperatingIncome = [decimal]($Revenue * $OperatingMargin)
        $Interest = [decimal]($OpeningDebt * $Rate)
        $Pretax = [decimal]($OperatingIncome - $Interest)
        $PositivePretax = if ($Pretax -gt [decimal]0) { [decimal]$Pretax } else { [decimal]0 }
        $NolUsed = Get-ReviewMinimum $NolRemaining ([decimal]($PositivePretax * $NolLimit))
        $CashTax = [decimal](($PositivePretax - $NolUsed) * $TaxRate)
        $NetIncome = [decimal]($Pretax - $CashTax)
        $DA = [decimal]($Revenue * (Get-ReviewFade $Case.DA0 $Case.DA10 $Year $HoldRatios))
        $Capex = [decimal]($Revenue * (Get-ReviewFade $Case.Capex0 $Case.Capex10 $Year $HoldRatios))
        $WorkingCapital = [decimal]($Revenue * (Get-ReviewFade $ReviewWC0 $Case.WC10 $Year $HoldRatios))
        $WorkingCapitalInvestment = [decimal]($WorkingCapital - $PriorWC)
        $NetInvestment = [decimal]($Capex - $DA + $WorkingCapitalInvestment)
        $NewBorrowing = if ($NoBorrowing) { [decimal]0 } else { [decimal]($L * $NetInvestment) }
        $OwnerCashFlow = [decimal]($NetIncome + $DA - $Capex - $WorkingCapitalInvestment + $NewBorrowing)
        $Discount = [decimal]($Discount / ([decimal]1 + $Rate))
        $PresentValue = [decimal]($OwnerCashFlow * $Discount)
        $PVExplicit = [decimal]($PVExplicit + $PresentValue)
        $Schedule += [pscustomobject]@{
            Year=$Year; Revenue=$Revenue; OperatingMargin=$OperatingMargin
            NetIncome=$NetIncome; DA=$DA; Capex=$Capex
            WorkingCapitalInvestment=$WorkingCapitalInvestment
            OwnerCashFlow=$OwnerCashFlow; Discount=$Discount; PresentValue=$PresentValue
        }
        $NolRemaining = [decimal]($NolRemaining - $NolUsed)
        $PriorWC = [decimal]$WorkingCapital
        $OpeningDebt = [decimal]($OpeningDebt + $NewBorrowing)
    }

    $Year10 = $Schedule[9]
    $TerminalReturn = if ($Case.ID -eq 'O5') {
        [decimal]$Rate
    } elseif ($ApplyR2 -and ($Case.ID -eq 'O1' -or $Case.ID -eq 'O3')) {
        [decimal]$CorrectedHighMoatR
    } else {
        [decimal]$Case.R
    }
    $Year11Revenue = [decimal]($Year10.Revenue * ([decimal]1 + $Case.G))
    $Year11OI = [decimal]($Year11Revenue * $Year10.OperatingMargin)
    $Year11Nopat = [decimal]($Year11OI * ([decimal]1 - $TaxRate))
    $Year11Investment = [decimal]($Case.G * $Year11Nopat / $TerminalReturn)
    $Year11Borrowing = if ($NoBorrowing) { [decimal]0 } else { [decimal]($L * $Year11Investment) }
    $Year11OwnerCF = [decimal]($Year11Nopat - $Year11Investment + $Year11Borrowing)
    $TerminalValue = [decimal]($Year11OwnerCF / ($Rate - $Case.G))
    $PVTerminal = [decimal]($TerminalValue * $Discount)
    $ExcessAssets = if ($ApplyR1) { [decimal]$ReviewExcessAtValuation } else { [decimal]$ReviewExcessAtSep30 }
    $UnflooredPerShare = [decimal](($PVExplicit + $PVTerminal + $ExcessAssets) / $Shares)
    $PerShare = if ($UnflooredPerShare -gt [decimal]0) { [decimal]$UnflooredPerShare } else { [decimal]0 }

    return [pscustomobject]@{
        ID=$Case.ID; Name=$Case.Name; Probability=$Case.P; Schedule=$Schedule
        PVExplicit=$PVExplicit; Year11Nopat=$Year11Nopat
        Year11Investment=$Year11Investment; Year11OwnerCF=$Year11OwnerCF
        TerminalValue=$TerminalValue; PVTerminal=$PVTerminal
        ExcessAssets=$ExcessAssets; TerminalReturn=$TerminalReturn
        UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
    }
}

$ReviewResults = @()
$ReviewSensitivities = @()
$BeforeR1R2 = @()
$AfterR1BeforeR2 = @()
foreach ($Case in $Outcomes) {
    $BeforeR1R2 += Get-ReviewValue $Case $BaseRate $false $false $false $false
    $AfterR1BeforeR2 += Get-ReviewValue $Case $BaseRate $false $false $false $true
    $ReviewResults += Get-ReviewValue $Case $BaseRate $false $false $true $true
    $Minus = Get-ReviewValue $Case ([decimal]($BaseRate - [decimal]0.01)) $false $false $true $true
    $Plus = Get-ReviewValue $Case ([decimal]($BaseRate + [decimal]0.01)) $false $false $true $true
    $NoBorrowing = Get-ReviewValue $Case $BaseRate $true $false $true $true
    $HoldRatios = Get-ReviewValue $Case $BaseRate $false $true $true $true
    $ReviewSensitivities += [pscustomobject]@{
        ID=$Case.ID; Minus100=$Minus.PerShare; Plus100=$Plus.PerShare
        NoBorrowing=$NoBorrowing.PerShare; HoldRatios=$HoldRatios.PerShare
    }
}

# O7 is a recovery calculation, not a going-concern DCF.
$O7Unfloored = [decimal](([decimal]100 + [decimal]50 - [decimal]500 - [decimal]300 - [decimal]200) / $Shares)
$O7PerShare = if ($O7Unfloored -gt [decimal]0) { [decimal]$O7Unfloored } else { [decimal]0 }

# Recheck the two numerical effects and the display-only R3 correction.
$R1WeightedEffect = [decimal]([decimal]0.99 * $ReviewStubPerShare)
$WeightedBeforeR1R2 = [decimal]0
$WeightedAfterR1BeforeR2 = [decimal]0
$WeightedFinalExact = [decimal]0
foreach ($Result in $BeforeR1R2) { $WeightedBeforeR1R2 += [decimal]($Result.Probability * $Result.PerShare) }
foreach ($Result in $AfterR1BeforeR2) { $WeightedAfterR1BeforeR2 += [decimal]($Result.Probability * $Result.PerShare) }
foreach ($Result in $ReviewResults) { $WeightedFinalExact += [decimal]($Result.Probability * $Result.PerShare) }
$R2WeightedEffect = [decimal]($WeightedFinalExact - $WeightedAfterR1BeforeR2)

$ReviewSep25RevenueTTM = [decimal]([decimal]1300.205 + [decimal]1476.899 - [decimal]872.498)
$ReviewSep25OperatingCash = [decimal]($ReviewSep25RevenueTTM * [decimal]0.05)
$ReviewSep25IC = [decimal]([decimal]2610.663 - (([decimal]911.653 + [decimal]1314.170) - $ReviewSep25OperatingCash))
$ReviewSep26IC = [decimal]($Debt + $BookEquity - $ReviewExcessAtSep30)
$ReviewAverageIC = [decimal](($ReviewSep25IC + $ReviewSep26IC) / [decimal]2)
$ReviewHistoricalNopat = [decimal]($ReviewTTMOI * ([decimal]1 - [decimal]0.21))
$ReviewHistoricalROIC = [decimal]($ReviewHistoricalNopat / $ReviewAverageIC)

# Final-table checks use the displayed values, because that is what the JSON
# must repeat and what the weighted value must recompute from.
$ProbabilityTotal = [decimal]0
$WeightedFromPrinted = [decimal]0
foreach ($ID in $PrintedProbabilities.Keys) {
    $ProbabilityTotal += [decimal]$PrintedProbabilities[$ID]
    $WeightedFromPrinted += [decimal]($PrintedProbabilities[$ID] * $PrintedValues[$ID])
}
$ProbabilityDifference = [decimal]($ProbabilityTotal - [decimal]1)
if ($ProbabilityDifference -lt [decimal]0) { $ProbabilityDifference = [decimal]-$ProbabilityDifference }
if ($ProbabilityDifference -gt [decimal]0.000000001) { throw 'Final probabilities fail the 1e-9 sum check.' }
foreach ($ID in $PrintedProbabilities.Keys) {
    $P = [decimal]$PrintedProbabilities[$ID]
    if ($P -ge [decimal]0.10 -and (($P * [decimal]100) % [decimal]5) -ne [decimal]0) { throw "$ID probability violates 0.05 steps." }
    if ([string]::IsNullOrWhiteSpace($PrintedNames[$ID])) { throw "$ID has no name." }
}

foreach ($Result in $ReviewResults) {
    if ([decimal]::Round($Result.PerShare,2) -ne $PrintedValues[$Result.ID]) { throw "$($Result.ID) value does not match the final table." }
}
if ([decimal]::Round($O7PerShare,2) -ne $PrintedValues.O7) { throw 'O7 value does not match the final table.' }
foreach ($Sensitivity in $ReviewSensitivities) {
    $Expected = $PrintedSensitivities[$Sensitivity.ID]
    $Actual = @($Sensitivity.Minus100,$Sensitivity.Plus100,$Sensitivity.NoBorrowing,$Sensitivity.HoldRatios)
    for ($i=0; $i -lt 4; $i++) {
        if ([decimal]::Round($Actual[$i],2) -ne $Expected[$i]) { throw "$($Sensitivity.ID) sensitivity $i does not match Refute." }
    }
}

$ParsedJson = $FinalJson | ConvertFrom-Json
if ($ParsedJson.Count -ne 7) { throw 'JSON outcome count is not seven.' }
for ($i=0; $i -lt $ParsedJson.Count; $i++) {
    $ID = 'O' + ($i + 1)
    $Fields = @($ParsedJson[$i].PSObject.Properties.Name)
    if (($Fields -join ',') -ne 'name,probability,fair_value') { throw "$ID JSON fields are not exact." }
    if ($ParsedJson[$i].name -ne $PrintedNames[$ID]) { throw "$ID JSON name mismatch." }
    if ([decimal]$ParsedJson[$i].probability -ne $PrintedProbabilities[$ID]) { throw "$ID JSON probability mismatch." }
    if ([decimal]$ParsedJson[$i].fair_value -ne $PrintedValues[$ID]) { throw "$ID JSON value mismatch." }
}

# Verify that every Refute value change is recorded and that Compare adopted
# no discrepancy. These are document-integrity checks, not valuation inputs.
$RefuteDocument = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw
foreach ($ID in @('O1','O2','O3','O4','O5','O6')) {
    if ($RefuteDocument -notmatch [regex]::Escape("| R1 | $ID |")) { throw "R1/$ID is missing from Refute's change log." }
}
foreach ($ID in @('O1','O3')) {
    if ($RefuteDocument -notmatch [regex]::Escape("| R2 | $ID |")) { throw "R2/$ID is missing from Refute's change log." }
}
$CompareDocument = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md') -Raw
if ($CompareDocument -match '\| C[0-9]+ \| O[0-9]+ \|') { throw 'Compare contains an adopted change-log row, contrary to its conclusion.' }

Write-Output ('Decimal self-check={0:N2}; r={1:P2}; probability total={2:N10}' -f $Known,$BaseRate,$ProbabilityTotal)
Write-Output ('Rebuilt baseline: TTM revenue={0:N3}; OI={1:N3}; Sep30 excess={2:N3}; valuation-date excess={3:N3}' -f $ReviewTTMRevenue,$ReviewTTMOI,$ReviewExcessAtSep30,$ReviewExcessAtValuation)
Write-Output ('R1: stub={0:N6}; per share={1:N9}; weighted effect={2:N9}' -f $ReviewStub,$ReviewStubPerShare,$R1WeightedEffect)
Write-Output ('R2 weighted effect={0:N9}; R3 date-matched ROIC={1:P4}' -f $R2WeightedEffect,$ReviewHistoricalROIC)
Write-Output ''
Write-Output 'Independent final recomputation:'
$ReviewResults | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID; P1Revenue=$_.Schedule[0].Revenue; PV10=$_.PVExplicit
        P11NOPAT=$_.Year11Nopat; P11Investment=$_.Year11Investment
        TerminalValue=$_.TerminalValue; PVTerminal=$_.PVTerminal
        Excess=$_.ExcessAssets; PerShare=$_.PerShare; Printed=$PrintedValues[$_.ID]
    }
} | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output ('O7 unfloored={0:N9}; floored={1:N2}' -f $O7Unfloored,$O7PerShare)
Write-Output ('Exact weighted={0:N9}; weighted from printed table={1:N9}; displayed={2:N2}' -f $WeightedFinalExact,$WeightedFromPrinted,([decimal]::Round($WeightedFromPrinted,2)))
Write-Output ''
Write-Output 'Independent final sensitivities:'
$ReviewSensitivities | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output 'JSON parse and exact-field/table checks: PASS'
Write-Output 'Prior-stage change-log completeness checks: PASS'
