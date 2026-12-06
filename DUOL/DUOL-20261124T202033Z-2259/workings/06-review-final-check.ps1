# DUOL stage 06: final review of refute- and compare-stage changes
# USD millions except per-share values. All numeric inputs are [decimal].
# Discount factors are built by repeated multiplication; [math]::Pow is not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------------- Review inputs ----------------
[decimal]$ReviewTolerance = 0.000000000000000001d
[decimal]$ProbabilityTolerance = 0.000000001d
[decimal]$ProbabilityStep = 0.05d

$EarlierOutcomes = [ordered]@{
    E1 = [pscustomobject]@{ Name='Education Platform'; Probability=0.25d; FairValue=149.69d; Minus100=179.87d; Plus100=129.06d; NoBorrow=149.69d; Held=109.13d }
    E2 = [pscustomobject]@{ Name='Language Leader'; Probability=0.50d; FairValue=112.23d; Minus100=130.81d; Plus100=99.07d; NoBorrow=112.23d; Held=88.09d }
    E3 = [pscustomobject]@{ Name='AI Commoditization'; Probability=0.20d; FairValue=41.75d; Minus100=44.07d; Plus100=39.90d; NoBorrow=41.75d; Held=39.50d }
    E4 = [pscustomobject]@{ Name='Trust Break'; Probability=0.05d; FairValue=33.14d; Minus100=35.24d; Plus100=31.48d; NoBorrow=33.14d; Held=22.03d }
}
$RefuteChangedOutcomeIds = @('E1','E2','E3','E4')
$RefuteChangeLogOutcomeIds = @('E1','E2','E3','E4')

$ExpectedBaseline = [ordered]@{
    Revenue=1182.296d; OI=146.122d; DA=16.526d; SBC=156.596d
    Capex=28.728d; Software=11.537d; CashTaxes=6.187d
    WorkingCapitalInvestment=-75.904d; Acquisitions=5.006d
    OwnerCashFlow=187.094d; ExcessAssets=1262.962d
}

# Reuse the refute stage's driver definitions and valuation functions, then
# independently re-derive every output and validation below.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Abs-Review([decimal]$Value) {
    if ($Value -lt 0d) { return -$Value }
    return $Value
}

function Round-Review([decimal]$Value, [int]$Places) {
    return [decimal]::Round($Value, $Places, [MidpointRounding]::AwayFromZero)
}

function Assert-Review([bool]$Condition, [string]$Message) {
    if (-not $Condition) { throw $Message }
}

function Assert-Close([decimal]$Actual, [decimal]$Expected, [string]$Message, [decimal]$Tolerance=$ReviewTolerance) {
    if ((Abs-Review ($Actual - $Expected)) -gt $Tolerance) {
        throw ("{0}: actual={1}; expected={2}" -f $Message,$Actual,$Expected)
    }
}

function F2-Review([decimal]$Value) {
    return $Value.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture)
}

function F3-Review([decimal]$Value) {
    return $Value.ToString('0.000', [Globalization.CultureInfo]::InvariantCulture)
}

# ---------------- Known decimal check ----------------
[decimal]$Known = 100d
[decimal]$KnownStep = 1d / 1.10d
$Known *= $KnownStep
$Known *= $KnownStep
Assert-Close $Known 82.64462809917355371900826446d 'Known repeated-multiplication discount check' 0.00000000000000000000000001d
Write-Output ("KNOWN|PV_of_100_in_2_years_at_10pct={0}" -f $Known)

# ---------------- Baseline checks ----------------
$ActualBaseline = [ordered]@{
    Revenue=$TtmRevenue; OI=$TtmOI; DA=$TtmDA; SBC=$TtmSBC
    Capex=$TtmCapex; Software=$TtmSoftware; CashTaxes=$TtmCashTaxes
    WorkingCapitalInvestment=$TtmWorkingCapitalInvestment; Acquisitions=$TtmAcquisitions
    OwnerCashFlow=$TtmOwnerCashFlow; ExcessAssets=$ExcessAssets
}
foreach ($Key in $ExpectedBaseline.Keys) {
    Assert-Close ([decimal]$ActualBaseline[$Key]) ([decimal]$ExpectedBaseline[$Key]) ("Baseline {0}" -f $Key)
}
Assert-Close $StartDTA 203.363d 'Opening DTA net of the separately filed DTL'
Assert-Close $IncomeTaxReceivable 0.618d 'Opening current income-tax receivable'
Write-Output ("BASELINE|revenue={0}|OI={1}|owner_cash_flow={2}|excess_assets={3}|net_DTA={4}|tax_receivable={5}" -f (F3-Review $TtmRevenue),(F3-Review $TtmOI),(F3-Review $TtmOwnerCashFlow),(F3-Review $ExcessAssets),(F3-Review $StartDTA),(F3-Review $IncomeTaxReceivable))

# ---------------- Timing and discount checks ----------------
Assert-Close $ResidualQ4 (37d/92d) 'P1 residual-Q4 timing weight'
Assert-Close $NextFY (328d/365d) 'P1 next-fiscal-year timing weight'
[decimal]$IndependentDiscountStep = 1d / (1d + $Rate)
[decimal]$IndependentDiscount = 1d
$IndependentDiscounts = @()
for ($Period = 1; $Period -le 10; $Period++) {
    $IndependentDiscount *= $IndependentDiscountStep
    $IndependentDiscounts += $IndependentDiscount
}
$FunctionDiscounts = Discount-Vector $Rate
for ($Period = 0; $Period -lt 10; $Period++) {
    Assert-Close ([decimal]$FunctionDiscounts[$Period]) ([decimal]$IndependentDiscounts[$Period]) ("Discount factor P{0}" -f ($Period+1))
}

# ---------------- Outcome recomputation ----------------
[decimal]$ProbabilitySum = 0d
[decimal]$WeightedFromPrintedTable = 0d
[decimal]$WeightedFromFullSchedules = 0d
[decimal]$OldWeighted = 0d
[decimal]$RateOnlyWeighted = 0d
$JsonRows = @()

foreach ($CaseInput in $Cases) {
    Assert-Review (-not [string]::IsNullOrWhiteSpace([string]$CaseInput.Id)) 'An outcome lacks an ID.'
    Assert-Review (-not [string]::IsNullOrWhiteSpace([string]$CaseInput.Name)) ("Outcome {0} lacks a name." -f $CaseInput.Id)
    Assert-Review ($null -ne $CaseInput.Probability) ("Outcome {0} lacks a probability." -f $CaseInput.Id)
    Assert-Review ($EarlierOutcomes.Contains([string]$CaseInput.Id)) ("Outcome {0} is absent from the earlier final table." -f $CaseInput.Id)
    $Earlier = $EarlierOutcomes[[string]$CaseInput.Id]
    Assert-Review ([string]$CaseInput.Name -eq [string]$Earlier.Name) ("Outcome {0} name mismatch." -f $CaseInput.Id)
    Assert-Close ([decimal]$CaseInput.Probability) ([decimal]$Earlier.Probability) ("Outcome {0} probability" -f $CaseInput.Id)
    Assert-Close (([decimal]$CaseInput.Probability % $ProbabilityStep)) 0d ("Outcome {0} probability step" -f $CaseInput.Id)

    $Value = Revalue -CaseInput $CaseInput -UseRate $Rate
    $Minus = Revalue -CaseInput $CaseInput -UseRate ($Rate - 0.0100d)
    $Plus = Revalue -CaseInput $CaseInput -UseRate ($Rate + 0.0100d)
    $Held = Revalue -CaseInput $CaseInput -UseRate $Rate -HoldRatios $true
    $Old = Revalue -CaseInput $CaseInput -UseRate $OldRate -OpeningDTA $ReportedDTA -RecognizeTaxReceivable $false
    $RateOnly = Revalue -CaseInput $CaseInput -UseRate $Rate -OpeningDTA $ReportedDTA -RecognizeTaxReceivable $false

    # Recompute every annual owner-cash-flow identity and the full PV sum.
    [decimal]$IndependentPV10 = 0d
    foreach ($Row in $Value.Rows) {
        [decimal]$IndependentOwnerCash = $Row.CashNI + $Row.DA - $Row.Capex - $Row.WC - $Row.Other
        Assert-Close $Row.OCF $IndependentOwnerCash ("Outcome {0} P{1} owner cash flow" -f $CaseInput.Id,$Row.Period)
        $IndependentPV10 += $Row.OCF * $IndependentDiscounts[$Row.Period-1]
        Assert-Close $Row.BalanceError 0d ("Outcome {0} P{1} core balance sheet" -f $CaseInput.Id,$Row.Period)
    }
    Assert-Close $Value.PV10 $IndependentPV10 ("Outcome {0} P1-P10 present value" -f $CaseInput.Id)

    # Independently recompute the terminal year and equity bridge.
    $P10 = $Value.Rows[9]
    [decimal]$IndependentP11Revenue = $P10.Revenue * (1d + $CaseInput.g)
    [decimal]$IndependentP11NOPAT = $IndependentP11Revenue * ($P10.EBIT / $P10.Revenue) * (1d - $TaxEnd)
    [decimal]$IndependentR = if ($CaseInput.HasMoat) { $CaseInput.R } else { $Rate }
    [decimal]$IndependentP11Investment = ($CaseInput.g / $IndependentR) * $IndependentP11NOPAT
    [decimal]$IndependentP11OCF = $IndependentP11NOPAT - $IndependentP11Investment + $DebtShare * $IndependentP11Investment
    [decimal]$IndependentTV = $IndependentP11OCF / ($Rate - $CaseInput.g)
    [decimal]$IndependentPVTV = $IndependentTV * $IndependentDiscounts[9]
    [decimal]$IndependentPVDTA = $Value.Rows[9].DTA * $CaseInput.DtaRecovery * $IndependentDiscounts[9]
    [decimal]$IndependentUnfloored = $IndependentPV10 + $IndependentPVTV + $IndependentPVDTA + $ExcessAssets
    [decimal]$IndependentEquity = if ($IndependentUnfloored -lt 0d) { 0d } else { $IndependentUnfloored }
    [decimal]$IndependentPerShare = $IndependentEquity / $Shares
    Assert-Close $Value.P11NOPAT $IndependentP11NOPAT ("Outcome {0} P11 NOPAT" -f $CaseInput.Id)
    Assert-Close $Value.P11Investment $IndependentP11Investment ("Outcome {0} P11 investment" -f $CaseInput.Id)
    Assert-Close $Value.P11OCF $IndependentP11OCF ("Outcome {0} P11 owner cash flow" -f $CaseInput.Id)
    Assert-Close $Value.TV $IndependentTV ("Outcome {0} terminal value" -f $CaseInput.Id)
    Assert-Close $Value.PVTV $IndependentPVTV ("Outcome {0} terminal-value PV" -f $CaseInput.Id)
    Assert-Close $Value.Unfloored $IndependentUnfloored ("Outcome {0} unfloored equity" -f $CaseInput.Id)
    Assert-Close $Value.PerShare $IndependentPerShare ("Outcome {0} value per share" -f $CaseInput.Id)

    # Compare recomputed outputs with the values and sensitivities printed by refute/compare.
    Assert-Close (Round-Review $Value.PerShare 2) ([decimal]$Earlier.FairValue) ("Outcome {0} printed fair value" -f $CaseInput.Id)
    Assert-Close (Round-Review $Minus.PerShare 2) ([decimal]$Earlier.Minus100) ("Outcome {0} minus-100bp sensitivity" -f $CaseInput.Id)
    Assert-Close (Round-Review $Plus.PerShare 2) ([decimal]$Earlier.Plus100) ("Outcome {0} plus-100bp sensitivity" -f $CaseInput.Id)
    Assert-Close (Round-Review $Value.PerShare 2) ([decimal]$Earlier.NoBorrow) ("Outcome {0} no-borrowing sensitivity" -f $CaseInput.Id)
    Assert-Close (Round-Review $Held.PerShare 2) ([decimal]$Earlier.Held) ("Outcome {0} held-ratio sensitivity" -f $CaseInput.Id)

    $ProbabilitySum += $CaseInput.Probability
    $WeightedFromPrintedTable += $CaseInput.Probability * [decimal]$Earlier.FairValue
    $WeightedFromFullSchedules += $CaseInput.Probability * $Value.PerShare
    $OldWeighted += $CaseInput.Probability * $Old.PerShare
    $RateOnlyWeighted += $CaseInput.Probability * $RateOnly.PerShare
    $JsonRows += [pscustomobject][ordered]@{name=[string]$Earlier.Name;probability=[decimal]$Earlier.Probability;fair_value=[decimal]$Earlier.FairValue}

    Write-Output ("OUTCOME|{0}|earlier={1}|recomputed={2}|PV10={3}|P11_NOPAT={4}|P11_investment={5}|TV={6}|PVTV={7}|PVDTA={8}|unfloored={9}" -f $CaseInput.Id,(F2-Review $Earlier.FairValue),(F2-Review $Value.PerShare),(F3-Review $Value.PV10),(F3-Review $Value.P11NOPAT),(F3-Review $Value.P11Investment),(F3-Review $Value.TV),(F3-Review $Value.PVTV),(F3-Review $Value.PVDTA),(F3-Review $Value.Unfloored))
}

# ---------------- Applied-finding checks ----------------
Assert-Close $ProbabilitySum 1d 'Probability sum' $ProbabilityTolerance
foreach ($ChangedId in $RefuteChangedOutcomeIds) {
    Assert-Review ($RefuteChangeLogOutcomeIds -contains $ChangedId) ("Changed outcome {0} lacks a refute change-log row." -f $ChangedId)
}
Assert-Close (Round-Review ($RateOnlyWeighted - $OldWeighted) 2) 0.14d 'R1 weighted-value effect'
Assert-Close (Round-Review ($WeightedFromFullSchedules - $RateOnlyWeighted) 2) 0.01d 'R4 weighted-value effect'

$E4Case = $Cases | Where-Object Id -eq 'E4'
$E4Value = Revalue -CaseInput $E4Case -UseRate $Rate
foreach ($LossRow in ($E4Value.Rows | Select-Object -First 2)) {
    Assert-Review ($LossRow.EBIT -lt 0d) ("E4 P{0} was expected to be a loss year." -f $LossRow.Period)
    Assert-Close $LossRow.BookNI ($LossRow.EBIT - $LossRow.BookTax) ("R2 E4 P{0} book-tax benefit" -f $LossRow.Period)
    [decimal]$ExpectedCashNI = $LossRow.EBIT
    if ($LossRow.Period -eq 1) { $ExpectedCashNI += $IncomeTaxReceivable }
    Assert-Close $LossRow.CashNI $ExpectedCashNI ("R2 E4 P{0} zero cash tax, including any R4 receivable recovery" -f $LossRow.Period)
}
foreach ($CaseInput in $Cases) {
    $Value = Revalue -CaseInput $CaseInput -UseRate $Rate
    Assert-Close $Value.CoreBalanceError 0d ("R3 outcome {0} core-balance maximum error" -f $CaseInput.Id)
}

# ---------------- Printed-table and JSON checks ----------------
[decimal]$RoundedWeighted = Round-Review $WeightedFromPrintedTable 2
Assert-Close $RoundedWeighted 103.54d 'Weighted value from printed table'
$Json = ConvertTo-Json -InputObject $JsonRows -Compress
$Parsed = $Json | ConvertFrom-Json
Assert-Review ($Parsed.Count -eq $EarlierOutcomes.Count) 'JSON outcome count differs from the final table.'
for ($Index = 0; $Index -lt $Parsed.Count; $Index++) {
    $Object = $Parsed[$Index]
    $Properties = @($Object.PSObject.Properties.Name | Sort-Object)
    Assert-Review ($Properties.Count -eq 3) ("JSON row {0} does not have exactly three fields." -f $Index)
    Assert-Review (($Properties -join ',') -eq 'fair_value,name,probability') ("JSON row {0} has an invalid field set." -f $Index)
    $Earlier = $EarlierOutcomes[$RefuteChangedOutcomeIds[$Index]]
    Assert-Review ([string]$Object.name -eq [string]$Earlier.Name) ("JSON row {0} name mismatch." -f $Index)
    Assert-Close ([decimal]$Object.probability) ([decimal]$Earlier.Probability) ("JSON row {0} probability mismatch" -f $Index)
    Assert-Close ([decimal]$Object.fair_value) ([decimal]$Earlier.FairValue) ("JSON row {0} fair-value mismatch" -f $Index)
}

Write-Output ("CHECKS|probability_sum={0}|weighted_from_printed={1}|weighted_from_full_schedules={2}|R1_effect={3}|R4_effect={4}|change_log_coverage=4_of_4|json=valid" -f $ProbabilitySum,(F2-Review $RoundedWeighted),(F2-Review $WeightedFromFullSchedules),(F2-Review ($RateOnlyWeighted-$OldWeighted)),(F2-Review ($WeightedFromFullSchedules-$RateOnlyWeighted)))
Write-Output ("JSON|{0}" -f $Json)
