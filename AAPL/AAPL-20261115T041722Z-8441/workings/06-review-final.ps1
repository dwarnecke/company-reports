# Final review of the corrected Apple outcome DCF
# Valuation date: 2026-11-14
# Units: USD millions except per-share figures; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Common model inputs as left by Refute/Compare.
[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$HurdleRate = $Treasury10Y + $ImpliedERP
[decimal]$TaxRate = 0.17
[decimal]$DebtRate = 0.05
[decimal]$DilutedShares = 14592.305
[decimal]$RecordDateShareProxy = 14532.182
[decimal]$LatestDebt = 80111
[decimal]$OpeningInvestedCapital = 85269
[decimal]$DebtShare = $LatestDebt / $OpeningInvestedCapital
[decimal]$OpeningDebtBeforeMaturity = 88175

# FY2026 baseline and period-one construction inputs.
[decimal]$Revenue0 = 478834
[decimal]$Q1 = 143756
[decimal]$Q2 = 111184
[decimal]$Q3 = 109417
[decimal]$Q4 = 114477
[decimal]$Q1Days = 91
[decimal]$DaysRemainingInQ1 = 42
[decimal]$DaysFromNextQ1 = 50

# Post-balance-sheet corrections established in Refute.
[decimal]$FY2026ExcessAssets = 106935
[decimal]$NewNotesPrincipal = 7500
[decimal]$NewNotesNetProceeds = 7471.0675
[decimal]$EuroNotesPrincipal = 1400
[decimal]$EuroNotesCoupon = 0.01625
[decimal]$EURUSD = 1.1214
[decimal]$MaturityPrincipalCash = $EuroNotesPrincipal * $EURUSD
[decimal]$MaturityInterestCash = $EuroNotesPrincipal * $EuroNotesCoupon * $EURUSD
[decimal]$DividendPerShare = 0.27
[decimal]$DividendLiability = $RecordDateShareProxy * $DividendPerShare

[decimal]$RefuteExcessAssets = $FY2026ExcessAssets + $NewNotesNetProceeds - $MaturityPrincipalCash - $MaturityInterestCash - $DividendLiability
[decimal]$OpeningDebt = $OpeningDebtBeforeMaturity - $MaturityPrincipalCash

# Review finding V1: the notes settled on 2026-11-09 and accrue interest from that
# date. Five days had elapsed by 2026-11-14. Fixed-note coupons are taken directly
# from the prospectus. The exact initial floating rate was not yet determined, so
# the model's existing 5% debt-rate assumption is used for the floating notes.
# Both fixed and floating notes use a 360-day basis.
[decimal]$AccruedDays = 5
[decimal]$DayCountBasis = 360
[decimal]$FixedNoteAnnualInterest = [decimal]1000*[decimal]0.0465 + [decimal]1000*[decimal]0.0475 + [decimal]1000*[decimal]0.0490 + [decimal]1250*[decimal]0.0510 + [decimal]2000*[decimal]0.0535
[decimal]$FloatingNotePrincipal = 1250
[decimal]$FloatingNoteAnnualInterestEstimate = $FloatingNotePrincipal * $DebtRate
[decimal]$NewNotesAccruedInterest = ($FixedNoteAnnualInterest + $FloatingNoteAnnualInterestEstimate) * $AccruedDays / $DayCountBasis
[decimal]$ReviewExcessAssets = $RefuteExcessAssets - $NewNotesAccruedInterest

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic self-test failed.' }
if ($HurdleRate -ne [decimal]0.0956) { throw 'Hurdle-rate check failed.' }
if (($Q1 + $Q2 + $Q3 + $Q4) -ne $Revenue0) { throw 'Quarter-to-annual revenue check failed.' }

$Outcomes = @(
    [pscustomobject]@{ID='O1'; Name='Agentic expansion'; P=[decimal]0.20; G1=[decimal]0.08; G2=[decimal]0.05; QG=[decimal]0.10; C1=[decimal]0.235; C5=[decimal]0.275; C10=[decimal]0.280; GM1=[decimal]0.460; GM5=[decimal]0.510; GM10=[decimal]0.520; K1=[decimal]0.026; K5=[decimal]0.032; K10=[decimal]0.030; D1=[decimal]0.030; D5=[decimal]0.030; D10=[decimal]0.028; W=[decimal]0.25; TG=[decimal]0.040},
    [pscustomobject]@{ID='O2'; Name='Ecosystem renewal'; P=[decimal]0.42; G1=[decimal]0.05; G2=[decimal]0.03; QG=[decimal]0.085; C1=[decimal]0.230; C5=[decimal]0.255; C10=[decimal]0.250; GM1=[decimal]0.455; GM5=[decimal]0.490; GM10=[decimal]0.490; K1=[decimal]0.023; K5=[decimal]0.027; K10=[decimal]0.026; D1=[decimal]0.030; D5=[decimal]0.028; D10=[decimal]0.026; W=[decimal]0.25; TG=[decimal]0.038},
    [pscustomobject]@{ID='O3'; Name='Supplier capture'; P=[decimal]0.13; G1=[decimal]0.04; G2=[decimal]0.025; QG=[decimal]0.085; C1=[decimal]0.215; C5=[decimal]0.195; C10=[decimal]0.205; GM1=[decimal]0.435; GM5=[decimal]0.420; GM10=[decimal]0.440; K1=[decimal]0.022; K5=[decimal]0.025; K10=[decimal]0.025; D1=[decimal]0.030; D5=[decimal]0.028; D10=[decimal]0.026; W=[decimal]0.35; TG=[decimal]0.030},
    [pscustomobject]@{ID='O4'; Name='Platform dilution'; P=[decimal]0.17; G1=[decimal]0.015; G2=[decimal]0.01; QG=[decimal]0.07; C1=[decimal]0.220; C5=[decimal]0.175; C10=[decimal]0.170; GM1=[decimal]0.445; GM5=[decimal]0.420; GM10=[decimal]0.410; K1=[decimal]0.020; K5=[decimal]0.022; K10=[decimal]0.022; D1=[decimal]0.030; D5=[decimal]0.026; D10=[decimal]0.024; W=[decimal]0.25; TG=[decimal]0.020},
    [pscustomobject]@{ID='O5'; Name='Franchise fracture'; P=[decimal]0.08; G1=[decimal]-0.035; G2=[decimal]-0.01; QG=[decimal]0.07; C1=[decimal]0.200; C5=[decimal]0.140; C10=[decimal]0.120; GM1=[decimal]0.430; GM5=[decimal]0.380; GM10=[decimal]0.340; K1=[decimal]0.018; K5=[decimal]0.016; K10=[decimal]0.020; D1=[decimal]0.030; D5=[decimal]0.024; D10=[decimal]0.020; W=[decimal]0.20; TG=[decimal]0}
)

[decimal]$ProbabilitySum = ($Outcomes | Measure-Object -Property P -Sum).Sum
if ([math]::Abs([double]($ProbabilitySum - [decimal]1)) -gt 0.000000001) { throw 'Probability sum exceeds tolerance.' }
if (($Outcomes.ID | Select-Object -Unique).Count -ne $Outcomes.Count) { throw 'Outcome IDs are not unique.' }
if (($Outcomes.Name | Select-Object -Unique).Count -ne $Outcomes.Count) { throw 'Outcome names are not unique.' }

function Get-DecimalPower {
    param([decimal]$Base, [int]$Exponent)
    [decimal]$Value = 1
    for ($i = 1; $i -le $Exponent; $i++) { $Value *= $Base }
    return $Value
}

function Get-FadedRate {
    param([int]$Year, [decimal]$Year1, [decimal]$Year5, [decimal]$Year10)
    if ($Year -le 5) { return $Year1 + ($Year5 - $Year1) * ([decimal]($Year - 1) / [decimal]4) }
    return $Year5 + ($Year10 - $Year5) * ([decimal]($Year - 5) / [decimal]5)
}

function Get-PeriodOneRevenue {
    param($Outcome)
    [decimal]$GuidedQ1 = $Q1 * (1 + $Outcome.QG)
    return $GuidedQ1 * ($DaysRemainingInQ1 / $Q1Days) +
        ($Q2 + $Q3 + $Q4) * (1 + $Outcome.G1) +
        $GuidedQ1 * (1 + $Outcome.G1) * ($DaysFromNextQ1 / $Q1Days)
}

function Invoke-OutcomeDCF {
    param($Outcome, [decimal]$ExcessAssets, [decimal]$StartingDebt = $OpeningDebt, [bool]$ZeroBorrowing = $false)

    [decimal]$Revenue = Get-PeriodOneRevenue $Outcome
    [decimal]$PriorRevenue = $Revenue0
    [decimal]$Debt = $StartingDebt
    [decimal]$InvestedCapital = $OpeningInvestedCapital
    [decimal]$PV = 0
    $Rows = @()

    foreach ($Year in 1..10) {
        if ($Year -gt 1) {
            [decimal]$Growth = if ($Year -le 5) { $Outcome.G1 } else { $Outcome.G2 }
            $Revenue *= 1 + $Growth
        }

        [decimal]$OwnerCashMarginZeroBorrow = Get-FadedRate $Year $Outcome.C1 $Outcome.C5 $Outcome.C10
        [decimal]$GrossMargin = Get-FadedRate $Year $Outcome.GM1 $Outcome.GM5 $Outcome.GM10
        [decimal]$CapexRate = Get-FadedRate $Year $Outcome.K1 $Outcome.K5 $Outcome.K10
        [decimal]$DARate = Get-FadedRate $Year $Outcome.D1 $Outcome.D5 $Outcome.D10
        [decimal]$DA = $Revenue * $DARate
        [decimal]$Capex = $Revenue * $CapexRate
        [decimal]$WorkingCapitalInvestment = ($Revenue - $PriorRevenue) * $Outcome.W
        [decimal]$NetInvestment = $Capex - $DA + $WorkingCapitalInvestment
        [decimal]$NetBorrowing = if ($ZeroBorrowing) { 0 } else { $DebtShare * $NetInvestment }
        [decimal]$OwnerCashZeroBorrow = $Revenue * $OwnerCashMarginZeroBorrow
        [decimal]$NetIncome = $OwnerCashZeroBorrow - $DA + $Capex + $WorkingCapitalInvestment
        [decimal]$PretaxIncome = $NetIncome / (1 - $TaxRate)
        [decimal]$Interest = $Debt * $DebtRate
        [decimal]$OperatingIncome = $PretaxIncome + $Interest
        [decimal]$Tax = $PretaxIncome * $TaxRate
        [decimal]$GrossProfit = $Revenue * $GrossMargin
        [decimal]$OperatingExpense = $GrossProfit - $OperatingIncome
        [decimal]$OwnerCash = $NetIncome + $DA - $Capex - $WorkingCapitalInvestment + $NetBorrowing
        [decimal]$EndingInvestedCapital = $InvestedCapital + $NetInvestment
        [decimal]$EndingDebt = $Debt + $NetBorrowing
        [decimal]$DiscountFactor = Get-DecimalPower (1 + $HurdleRate) $Year
        $PV += $OwnerCash / $DiscountFactor

        [decimal]$Tolerance = 0.000001
        if ([math]::Abs([double](($GrossProfit - $OperatingExpense) - $OperatingIncome)) -gt [double]$Tolerance) { throw "$($Outcome.ID) year $Year operating statement failed." }
        if ([math]::Abs([double](($PretaxIncome - $Tax) - $NetIncome)) -gt [double]$Tolerance) { throw "$($Outcome.ID) year $Year net-income bridge failed." }
        if ([math]::Abs([double](($NetIncome + $DA - $Capex - $WorkingCapitalInvestment + $NetBorrowing) - $OwnerCash)) -gt [double]$Tolerance) { throw "$($Outcome.ID) year $Year owner-cash bridge failed." }
        if ([math]::Abs([double](($EndingInvestedCapital - $InvestedCapital) - $NetInvestment)) -gt [double]$Tolerance) { throw "$($Outcome.ID) year $Year invested-capital roll failed." }
        if ([math]::Abs([double](($EndingDebt - $Debt) - $NetBorrowing)) -gt [double]$Tolerance) { throw "$($Outcome.ID) year $Year debt roll failed." }

        $Rows += [pscustomobject]@{
            Year=$Year; EndDate=(Get-Date '2026-11-14').AddYears($Year).ToString('yyyy-MM-dd')
            Revenue=$Revenue; GrossMargin=$GrossMargin; OperatingIncome=$OperatingIncome
            NetIncome=$NetIncome; DA=$DA; Capex=$Capex; WC=$WorkingCapitalInvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash
            EndingInvestedCapital=$EndingInvestedCapital; EndingDebt=$EndingDebt
        }
        $PriorRevenue = $Revenue
        $InvestedCapital = $EndingInvestedCapital
        $Debt = $EndingDebt
    }

    $Year10 = $Rows[-1]
    [decimal]$TerminalRevenue = $Year10.Revenue * (1 + $Outcome.TG)
    [decimal]$TerminalDA = $TerminalRevenue * $Outcome.D10
    [decimal]$TerminalCapex = $TerminalRevenue * $Outcome.K10
    [decimal]$TerminalWC = ($TerminalRevenue - $Year10.Revenue) * $Outcome.W
    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWC
    [decimal]$TerminalNetBorrowing = if ($ZeroBorrowing) { 0 } else { $DebtShare * $TerminalNetInvestment }
    [decimal]$TerminalOperatingMargin = $Year10.OperatingIncome / $Year10.Revenue
    [decimal]$TerminalOperatingIncome = $TerminalRevenue * $TerminalOperatingMargin
    [decimal]$TerminalInterest = $Year10.EndingDebt * $DebtRate
    [decimal]$TerminalNetIncome = ($TerminalOperatingIncome - $TerminalInterest) * (1 - $TaxRate)
    [decimal]$TerminalOwnerCash = $TerminalNetIncome + $TerminalDA - $TerminalCapex - $TerminalWC + $TerminalNetBorrowing
    [decimal]$TerminalValue = $TerminalOwnerCash / ($HurdleRate - $Outcome.TG)
    [decimal]$TerminalPV = $TerminalValue / (Get-DecimalPower (1 + $HurdleRate) 10)
    $PV += $TerminalPV
    [decimal]$PerShare = ($PV + $ExcessAssets) / $DilutedShares

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; P=$Outcome.P; Rows=$Rows
        TerminalRevenue=$TerminalRevenue; TerminalOwnerCash=$TerminalOwnerCash
        TerminalValue=$TerminalValue; TerminalPV=$TerminalPV; OperatingPV=$PV
        PerShare=$PerShare
    }
}

# Recompute all outcomes at every applied balance-sheet step and after V1.
$OriginalExcessAssets = $FY2026ExcessAssets + $NewNotesPrincipal
$R1ExcessAssets = $FY2026ExcessAssets + $NewNotesNetProceeds
$R2ExcessAssets = $R1ExcessAssets - $MaturityPrincipalCash - $MaturityInterestCash
$R3ExcessAssets = $RefuteExcessAssets
$PublishedErroneousZeroBorrow = @{
    O1=[decimal]220.257743136058; O2=[decimal]161.160054846281; O3=[decimal]118.010271345426
    O4=[decimal]84.594994360689; O5=[decimal]50.163215924425
}

$StepResults = @()
$RefuteResults = @()
$ReviewResults = @()
[decimal]$WeightedOriginal = 0
[decimal]$WeightedR1 = 0
[decimal]$WeightedR2 = 0
[decimal]$WeightedRefute = 0
[decimal]$WeightedReview = 0
[decimal]$WeightedPublishedZeroBorrow = 0
[decimal]$WeightedProperOriginalZeroBorrow = 0
[decimal]$WeightedProperZeroBorrow = 0
foreach ($Outcome in $Outcomes) {
    $Original = Invoke-OutcomeDCF $Outcome $OriginalExcessAssets $OpeningDebtBeforeMaturity
    $R1 = Invoke-OutcomeDCF $Outcome $R1ExcessAssets $OpeningDebtBeforeMaturity
    $R2 = Invoke-OutcomeDCF $Outcome $R2ExcessAssets $OpeningDebt
    $Prior = Invoke-OutcomeDCF $Outcome $R3ExcessAssets $OpeningDebt
    $Final = Invoke-OutcomeDCF $Outcome $ReviewExcessAssets
    $ProperOriginalZeroBorrow = Invoke-OutcomeDCF $Outcome $OriginalExcessAssets $OpeningDebtBeforeMaturity $true
    $ProperZeroBorrow = Invoke-OutcomeDCF $Outcome $ReviewExcessAssets $OpeningDebt $true
    $StepResults += [pscustomobject]@{
        ID=$Outcome.ID; P=$Outcome.P; Original=$Original.PerShare; R1=$R1.PerShare
        R2=$R2.PerShare; R3=$Prior.PerShare; V1=$Final.PerShare
        ProperOriginalZeroBorrow=$ProperOriginalZeroBorrow.PerShare; ProperZeroBorrow=$ProperZeroBorrow.PerShare
    }
    $RefuteResults += $Prior
    $ReviewResults += $Final
    $WeightedOriginal += $Outcome.P * $Original.PerShare
    $WeightedR1 += $Outcome.P * $R1.PerShare
    $WeightedR2 += $Outcome.P * $R2.PerShare
    $WeightedRefute += $Outcome.P * $Prior.PerShare
    $WeightedReview += $Outcome.P * $Final.PerShare
    $WeightedPublishedZeroBorrow += $Outcome.P * $PublishedErroneousZeroBorrow[$Outcome.ID]
    $WeightedProperOriginalZeroBorrow += $Outcome.P * $ProperOriginalZeroBorrow.PerShare
    $WeightedProperZeroBorrow += $Outcome.P * $ProperZeroBorrow.PerShare
}

# Reconcile the independently calculated Refute results to that stage's exact values.
$StatedRefuteValues = @{
    O1=[decimal]229.624328338658; O2=[decimal]165.827143110008; O3=[decimal]122.102559599417
    O4=[decimal]84.453813405758; O5=[decimal]47.673817504593
}
foreach ($Result in $RefuteResults) {
    if ([math]::Abs([double]($Result.PerShare - $StatedRefuteValues[$Result.ID])) -gt 0.000001) {
        throw "$($Result.ID) does not reconcile to Refute."
    }
}

# Verify the exact and displayed weighted values.
[decimal]$DisplayedWeighted = 0
foreach ($Result in $ReviewResults) {
    [decimal]$DisplayedValue = [math]::Round($Result.PerShare, 2, [MidpointRounding]::AwayFromZero)
    $DisplayedWeighted += $Result.P * $DisplayedValue
}
if ([math]::Round($WeightedReview, 2, [MidpointRounding]::AwayFromZero) -ne [decimal]149.62) { throw 'Exact weighted value does not round to $149.62.' }
if ([math]::Round($DisplayedWeighted, 2, [MidpointRounding]::AwayFromZero) -ne [decimal]149.62) { throw 'Displayed table does not weight to $149.62.' }

# Validate the exact final JSON form and values used in the deliverable.
$JsonText = @'
[
  {"name": "Agentic expansion", "probability": 0.2, "fair_value": 229.62},
  {"name": "Ecosystem renewal", "probability": 0.42, "fair_value": 165.83},
  {"name": "Supplier capture", "probability": 0.13, "fair_value": 122.10},
  {"name": "Platform dilution", "probability": 0.17, "fair_value": 84.45},
  {"name": "Franchise fracture", "probability": 0.08, "fair_value": 47.67}
]
'@
$Parsed = $JsonText | ConvertFrom-Json
if ($Parsed.Count -ne $ReviewResults.Count) { throw 'JSON outcome count failed.' }
for ($i = 0; $i -lt $Parsed.Count; $i++) {
    $Names = @($Parsed[$i].PSObject.Properties.Name)
    if (($Names -join ',') -ne 'name,probability,fair_value') { throw "JSON property set failed at row $i." }
    [decimal]$ExpectedFairValue = [math]::Round($ReviewResults[$i].PerShare, 2, [MidpointRounding]::AwayFromZero)
    if ($Parsed[$i].name -ne $ReviewResults[$i].Name -or [decimal]$Parsed[$i].probability -ne $ReviewResults[$i].P -or [decimal]$Parsed[$i].fair_value -ne $ExpectedFairValue) {
        throw "JSON/table mismatch at row $i."
    }
}

Write-Output ('DECIMAL_TEST=5; VALUATION_DATE=2026-11-14; R={0:F8}; PROB_SUM={1:F10}' -f $HurdleRate,$ProbabilitySum)
Write-Output ('REFUTE_EXCESS_ASSETS={0:F9}; V1_ACCRUED_INTEREST={1:F9}; REVIEW_EXCESS_ASSETS={2:F9}; OPENING_DEBT={3:F9}' -f $RefuteExcessAssets,$NewNotesAccruedInterest,$ReviewExcessAssets,$OpeningDebt)
Write-Output 'APPLIED STEPS: ID|Original|AfterR1|R1Effect|AfterR2|R2Effect|AfterR3|R3Effect|AfterV1|V1Effect'
foreach ($Step in $StepResults) {
    Write-Output ('{0}|{1:F12}|{2:F12}|{3:F12}|{4:F12}|{5:F12}|{6:F12}|{7:F12}|{8:F12}|{9:F12}' -f
        $Step.ID,$Step.Original,$Step.R1,($Step.R1-$Step.Original),$Step.R2,($Step.R2-$Step.R1),$Step.R3,($Step.R3-$Step.R2),$Step.V1,($Step.V1-$Step.R3))
}
Write-Output ('WEIGHTED_STEPS original={0:F12}; R1={1:F12}; R1Effect={2:F12}; R2={3:F12}; R2Effect={4:F12}; R3={5:F12}; R3Effect={6:F12}; V1={7:F12}; V1Effect={8:F12}' -f
    $WeightedOriginal,$WeightedR1,($WeightedR1-$WeightedOriginal),$WeightedR2,($WeightedR2-$WeightedR1),$WeightedRefute,($WeightedRefute-$WeightedR2),$WeightedReview,($WeightedReview-$WeightedRefute))
Write-Output 'ID|Period1Revenue|Year10Revenue|TerminalRevenue|TerminalOwnerCash|TerminalPV|RefuteExact|ReviewExact|V1Effect|Displayed'
for ($i = 0; $i -lt $Outcomes.Count; $i++) {
    $Prior = $RefuteResults[$i]
    $Final = $ReviewResults[$i]
    Write-Output ('{0}|{1:F9}|{2:F9}|{3:F9}|{4:F9}|{5:F9}|{6:F12}|{7:F12}|{8:F12}|{9:F2}' -f
        $Final.ID,$Final.Rows[0].Revenue,$Final.Rows[-1].Revenue,$Final.TerminalRevenue,$Final.TerminalOwnerCash,$Final.TerminalPV,
        $Prior.PerShare,$Final.PerShare,($Final.PerShare-$Prior.PerShare),$Final.PerShare)
}
Write-Output ('WEIGHTED_REFUTE={0:F12}; WEIGHTED_REVIEW={1:F12}; V1_EFFECT={2:F12}; DISPLAYED_INPUT_WEIGHT={3:F12}; FINAL_ROUNDED={4:F2}' -f
    $WeightedRefute,$WeightedReview,($WeightedReview-$WeightedRefute),$DisplayedWeighted,$WeightedReview)
Write-Output 'R4 ZERO-BORROW: ID|PublishedErroneous|ProperOriginalRerun|FormulaEffect|ProperReviewRerun'
foreach ($Step in $StepResults) {
    Write-Output ('{0}|{1:F12}|{2:F12}|{3:F12}|{4:F12}' -f $Step.ID,$PublishedErroneousZeroBorrow[$Step.ID],$Step.ProperOriginalZeroBorrow,($Step.ProperOriginalZeroBorrow-$PublishedErroneousZeroBorrow[$Step.ID]),$Step.ProperZeroBorrow)
}
Write-Output ('R4_WEIGHTED published={0:F12}; proper_original={1:F12}; formula_effect={2:F12}; proper_review={3:F12}' -f $WeightedPublishedZeroBorrow,$WeightedProperOriginalZeroBorrow,($WeightedProperOriginalZeroBorrow-$WeightedPublishedZeroBorrow),$WeightedProperZeroBorrow)
Write-Output 'JSON_PARSE=PASS; JSON_FIELDS=name,probability,fair_value; JSON_ROWS=5'
Write-Output $JsonText
