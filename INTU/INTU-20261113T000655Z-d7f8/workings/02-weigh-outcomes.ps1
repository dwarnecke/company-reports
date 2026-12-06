$ErrorActionPreference = 'Stop'

# INTU Stage 02 (Weigh) calculations.
# USD millions except ratios. All arithmetic uses [decimal].

# FY2026 / trailing-twelve-month owner-cash bridge.
$Revenue = [decimal]21448
$NetIncome = [decimal]4566
$DA = [decimal]846
$Capex = [decimal]221
$WorkingCapitalInvestment = [decimal]4
$OtherReinvestment = [decimal]292       # Increase in net business-loan assets.
$NetBorrowingReported = [decimal]1692   # New debt less repayment in FY2026.

# Normalization inventory: restructuring + disposal loss + net deferred-compensation
# mismatch - investment gain. A 24% tax rate is a judgment because item-specific tax
# effects were not disclosed.
$PretaxNormalization = [decimal]293 + [decimal]4 + [decimal]3 - [decimal]180
$NormalizationTaxRate = [decimal]0.24
$AfterTaxNormalization = $PretaxNormalization * ([decimal]1 - $NormalizationTaxRate)

$OwnerCashReported = $NetIncome + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowingReported
$OwnerCashBeforeFinancing = $NetIncome + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment
$NormalizedNetIncome = $NetIncome + $AfterTaxNormalization
$NormalizedOwnerCash = $NormalizedNetIncome + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment

# FY2027 company guidance midpoint.
$FY27RevenueLow = [decimal]23279
$FY27RevenueHigh = [decimal]23512
$FY27OpIncomeLow = [decimal]7408
$FY27OpIncomeHigh = [decimal]7490
$FY27RevenueMid = ($FY27RevenueLow + $FY27RevenueHigh) / [decimal]2
$FY27OpIncomeMid = ($FY27OpIncomeLow + $FY27OpIncomeHigh) / [decimal]2

# Outcome probabilities and normalized mature owner-cash-margin bridge assumptions.
# Net income is attributable to common and already includes interest, acquired
# amortization and SBC. Net borrowing is zero in the normalized mature year; the
# model stage must schedule contractual repayments/refinancing separately.
$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Platform flywheel'; Probability=[decimal]0.25
        NetIncomeMargin=[decimal]0.270; DAMargin=[decimal]0.030; CapexMargin=[decimal]0.010
        WCMargin=[decimal]0.002; OtherReinvestmentMargin=[decimal]0.013; NetBorrowingMargin=[decimal]0.000
        OwnerCashLow=[decimal]0.260; OwnerCashHigh=[decimal]0.290
    },
    [pscustomobject]@{
        ID='O2'; Name='Business-led growth'; Probability=[decimal]0.30
        NetIncomeMargin=[decimal]0.240; DAMargin=[decimal]0.032; CapexMargin=[decimal]0.011
        WCMargin=[decimal]0.002; OtherReinvestmentMargin=[decimal]0.012; NetBorrowingMargin=[decimal]0.000
        OwnerCashLow=[decimal]0.230; OwnerCashHigh=[decimal]0.260
    },
    [pscustomobject]@{
        ID='O3'; Name='Consumer-led recovery'; Probability=[decimal]0.12
        NetIncomeMargin=[decimal]0.220; DAMargin=[decimal]0.032; CapexMargin=[decimal]0.012
        WCMargin=[decimal]0.003; OtherReinvestmentMargin=[decimal]0.007; NetBorrowingMargin=[decimal]0.000
        OwnerCashLow=[decimal]0.210; OwnerCashHigh=[decimal]0.250
    },
    [pscustomobject]@{
        ID='O4'; Name='Installed-base harvest'; Probability=[decimal]0.25
        NetIncomeMargin=[decimal]0.240; DAMargin=[decimal]0.032; CapexMargin=[decimal]0.009
        WCMargin=[decimal]0.001; OtherReinvestmentMargin=[decimal]0.005; NetBorrowingMargin=[decimal]0.000
        OwnerCashLow=[decimal]0.230; OwnerCashHigh=[decimal]0.280
    },
    [pscustomobject]@{
        ID='O5'; Name='Workflow displacement'; Probability=[decimal]0.08
        NetIncomeMargin=[decimal]0.120; DAMargin=[decimal]0.038; CapexMargin=[decimal]0.018
        WCMargin=[decimal]0.005; OtherReinvestmentMargin=[decimal]0.002; NetBorrowingMargin=[decimal]0.000
        OwnerCashLow=[decimal]0.080; OwnerCashHigh=[decimal]0.150
    }
)

$ProbabilitySum = [decimal]0
foreach ($Outcome in $Outcomes) {
    $Outcome | Add-Member -NotePropertyName OwnerCashMid -NotePropertyValue (
        $Outcome.NetIncomeMargin + $Outcome.DAMargin - $Outcome.CapexMargin -
        $Outcome.WCMargin - $Outcome.OtherReinvestmentMargin + $Outcome.NetBorrowingMargin
    )
    $ProbabilitySum += $Outcome.Probability
}

$WeightedMatureOwnerCashMargin = [decimal]0
foreach ($Outcome in $Outcomes) {
    $WeightedMatureOwnerCashMargin += $Outcome.Probability * $Outcome.OwnerCashMid
}

Write-Output 'FY2026 / TTM owner-cash bridge (USD millions)'
Write-Output ('  Net income attributable to common:          {0:N1}' -f $NetIncome)
Write-Output ('  + D&A:                                      {0:N1}' -f $DA)
Write-Output ('  - Capex:                                    {0:N1}' -f $Capex)
Write-Output ('  - Working-capital investment:               {0:N1}' -f $WorkingCapitalInvestment)
Write-Output ('  - Other reinvestment (net loan-book growth):{0:N1}' -f $OtherReinvestment)
Write-Output ('  + Net borrowing:                            {0:N1}' -f $NetBorrowingReported)
Write-Output ('  = Reported mechanical owner cash:           {0:N1} ({1:P3} of revenue)' -f $OwnerCashReported, ($OwnerCashReported/$Revenue))
Write-Output ('  = Before nonrecurring net borrowing:        {0:N1} ({1:P3} of revenue)' -f $OwnerCashBeforeFinancing, ($OwnerCashBeforeFinancing/$Revenue))
Write-Output ('  Pretax normalization inventory:             {0:N1}' -f $PretaxNormalization)
Write-Output ('  After-tax normalization at {0:P1}:          {1:N1}' -f $NormalizationTaxRate, $AfterTaxNormalization)
Write-Output ('  = Normalized owner cash, net borrowing 0:   {0:N1} ({1:P3} of revenue)' -f $NormalizedOwnerCash, ($NormalizedOwnerCash/$Revenue))
Write-Output ('  Normalized bridge margins: NI {0:P3}; D&A {1:P3}; capex {2:P3}; WC {3:P3}; other reinvestment {4:P3}; net borrowing 0.000%' -f ($NormalizedNetIncome/$Revenue), ($DA/$Revenue), ($Capex/$Revenue), ($WorkingCapitalInvestment/$Revenue), ($OtherReinvestment/$Revenue))

Write-Output ''
Write-Output 'FY2027 guidance midpoint checks'
Write-Output ('  Revenue midpoint:                           {0:N1}' -f $FY27RevenueMid)
Write-Output ('  Growth from FY2026:                         {0:P3}' -f (($FY27RevenueMid/$Revenue)-[decimal]1))
Write-Output ('  GAAP operating-income midpoint:             {0:N1}' -f $FY27OpIncomeMid)
Write-Output ('  GAAP operating margin:                      {0:P3}' -f ($FY27OpIncomeMid/$FY27RevenueMid))

Write-Output ''
Write-Output 'Outcome probabilities and normalized mature owner-cash margins'
foreach ($Outcome in $Outcomes) {
    Write-Output ('  {0} {1,-24} p={2:P2}; midpoint={3:P2}; range={4:P0}-{5:P0}' -f $Outcome.ID, $Outcome.Name, $Outcome.Probability, $Outcome.OwnerCashMid, $Outcome.OwnerCashLow, $Outcome.OwnerCashHigh)
}
Write-Output ('  Probability sum:                            {0:N10}' -f $ProbabilitySum)
Write-Output ('  Weighted mature owner-cash margin (memo):   {0:P3}' -f $WeightedMatureOwnerCashMargin)
Write-Output ('  Business growth mechanism succeeds (O1+O2):{0:P2}' -f (($Outcomes[0].Probability)+($Outcomes[1].Probability)))
Write-Output ('  Consumer growth mechanism succeeds (O1+O3):{0:P2}' -f (($Outcomes[0].Probability)+($Outcomes[2].Probability)))

if ([math]::Abs([double]($ProbabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Outcome probabilities do not sum to 1 within 1e-9: $ProbabilitySum"
}
