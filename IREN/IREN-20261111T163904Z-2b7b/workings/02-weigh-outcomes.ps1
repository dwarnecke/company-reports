# IREN Stage 02 (Weigh) reproducible arithmetic
# Valuation date and all inputs are stated here so later stages can change them.

$ValuationDate = [datetime]'2026-11-11'

# Subjective unconditional outcome probabilities. These are judgments, not frequencies.
$Probability = [ordered]@{
    S1_RepeatableScale = [decimal]'0.30'
    S2_FiniteBuildout   = [decimal]'0.43'
    S3_ContractReset    = [decimal]'0.20'
    S4_CreditorControl  = [decimal]'0.07'
}

# Sourced operating anchors, USD millions unless otherwise indicated.
$OperatingARR = [decimal]'1000'
$OperatingITMW = [decimal]'93'
$FundedProgramARR = [decimal]'4000'       # company says more than this amount
$FundedProgramITMW = [decimal]'300'
$FiveYearRevenuePerITMW = [decimal]'22'
$ShortTermRevenuePerITMW = [decimal]'40'
$IllustrativeAnnualRevenuePerITMW = [decimal]'20'
$IllustrativeDataCenterCapexPerITMW = [decimal]'20'
$IllustrativeGPUCapexPerITMW = [decimal]'40'
$IllustrativePrepayPercent = [decimal]'0.90'
$RevenueBacklog = [decimal]'20300'
$BacklogInvestmentGradeShare = [decimal]'0.6666666666666666666666666667'
$CashAndCommittedSources = [decimal]'9000'
$RemainingFY27Capex = [decimal]'15000'
$TotalDebtPrincipal = [decimal]'10041'
$UnrestrictedCash = [decimal]'3522'
$RestrictedCash = [decimal]'2256'
$CapitalCommitments = [decimal]'18947'

# Test decimal behavior before material calculations.
$Known = [decimal]'0.1' + [decimal]'0.2'
if ($Known -ne [decimal]'0.3') { throw 'Decimal arithmetic test failed.' }

$ProbabilityTotal = [decimal]0
foreach ($p in $Probability.Values) { $ProbabilityTotal += $p }
$ProbabilityDifference = $ProbabilityTotal - [decimal]1
if ($ProbabilityDifference -lt [decimal]0) { $ProbabilityDifference = -$ProbabilityDifference }
if ($ProbabilityDifference -gt [decimal]'0.000000001') {
    throw "Probabilities do not sum to one: $ProbabilityTotal"
}

# Conditional framing, derived from the unconditional judgments; no rescaling is performed.
$NoCreditorControl = [decimal]1 - $Probability.S4_CreditorControl
$ResetGivenNoCreditorControl = $Probability.S3_ContractReset / $NoCreditorControl
$NoResetOrCreditorControl = $NoCreditorControl - $Probability.S3_ContractReset
$ScaleGivenNoResetOrCreditorControl = $Probability.S1_RepeatableScale / $NoResetOrCreditorControl
$FiniteGivenNoResetOrCreditorControl = $Probability.S2_FiniteBuildout / $NoResetOrCreditorControl

# Derived operating and funding anchors.
$OperatingARRPerITMW = $OperatingARR / $OperatingITMW
$FundedProgramARRPerITMW = $FundedProgramARR / $FundedProgramITMW
$FiveYearAnnualRevenueAt300MW = $FiveYearRevenuePerITMW * $FundedProgramITMW
$IllustrativeTotalCapexPerITMW = $IllustrativeDataCenterCapexPerITMW + $IllustrativeGPUCapexPerITMW
$IllustrativePrepayPerITMW = $IllustrativeGPUCapexPerITMW * $IllustrativePrepayPercent
$IllustrativeNetIRENFundingPerITMW = $IllustrativeTotalCapexPerITMW - $IllustrativePrepayPerITMW
$InvestmentGradeBacklog = $RevenueBacklog * $BacklogInvestmentGradeShare
$TargetFundingGap = $RemainingFY27Capex - $CashAndCommittedSources
$GrossCashIncludingRestricted = $UnrestrictedCash + $RestrictedCash
$DebtLessUnrestrictedCash = $TotalDebtPrincipal - $UnrestrictedCash

"Known decimal test: 0.1 + 0.2 = $Known"
""
"Rolling twelve-month period ends from valuation date $($ValuationDate.ToString('yyyy-MM-dd')):"
1..10 | ForEach-Object {
    $PeriodEnd = $ValuationDate.AddYears($_)
    "P$_ end = $($PeriodEnd.ToString('yyyy-MM-dd'))"
}
""
"Outcome probabilities:"
foreach ($entry in $Probability.GetEnumerator()) {
    "{0} = {1:P2}" -f $entry.Key, $entry.Value
}
"Total = {0:F12}" -f $ProbabilityTotal
"Tolerance check = {0}" -f ($ProbabilityDifference -le [decimal]'0.000000001')
""
"Conditional arithmetic implied by, but not used to rescale, the judgments:"
"P(S3 | no S4) = {0:P6}" -f $ResetGivenNoCreditorControl
"P(S1 | no S3 or S4) = {0:P6}" -f $ScaleGivenNoResetOrCreditorControl
"P(S2 | no S3 or S4) = {0:P6}" -f $FiniteGivenNoResetOrCreditorControl
"Conditional S1 + S2 = {0:P6}" -f ($ScaleGivenNoResetOrCreditorControl + $FiniteGivenNoResetOrCreditorControl)
""
"Derived operating anchors (USD millions per IT-MW unless stated):"
"Operating ARR / 93 IT-MW = {0:F6}" -f $OperatingARRPerITMW
'>${0}m funded-program ARR / 300 IT-MW = >{1:F6}' -f '4,000', $FundedProgramARRPerITMW
'Five-year $22m/IT-MW annualized revenue at 300 IT-MW = {0:F3}' -f $FiveYearAnnualRevenueAt300MW
"Illustrative capex / IT-MW = {0:F3}" -f $IllustrativeTotalCapexPerITMW
"90% GPU prepay / IT-MW = {0:F3}" -f $IllustrativePrepayPerITMW
"Illustrative IREN funding after prepay / IT-MW = {0:F3}" -f $IllustrativeNetIRENFundingPerITMW
'Investment-grade portion of $20,300m backlog (using 2/3) = {0:F3}' -f $InvestmentGradeBacklog
'Targeted funding gap: $15,000m - $9,000m = {0:F3}' -f $TargetFundingGap
"Cash including restricted = {0:F3}" -f $GrossCashIncludingRestricted
"Debt principal less unrestricted cash = {0:F3}" -f $DebtLessUnrestrictedCash
"Capital commitments / unrestricted cash = {0:F6}x" -f ($CapitalCommitments / $UnrestrictedCash)
