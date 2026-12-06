$ErrorActionPreference = 'Stop'

# Charter Communications weigh-stage calculations.
# USD inputs are millions unless stated otherwise. Percentages are entered as
# percentage points. Outcome figures are path-sizing judgments, not DCF values.

$known = ([decimal]2 + [decimal]3) * [decimal]4
if ($known -ne [decimal]20) { throw 'Decimal arithmetic smoke test failed' }
Write-Output "Decimal arithmetic smoke test: (2 + 3) * 4 = $known (expected 20)"

function Get-Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fy + $currentYtd - $priorYtd
}

# Combined-company pro forma baseline from Charter's 3Q26 trending schedule.
$proForma = [ordered]@{
    Revenue = [decimal[]]@(67359, 49720, 50615)
    AdjustedEbitda = [decimal[]]@(27972, 20310, 20983)
    DepreciationAmortization = [decimal[]]@(12043, 9008, 9016)
    CapitalExpenditures = [decimal[]]@(13906, 9924, 10052)
}

Write-Output "`nCombined-company pro forma LTM baseline (FY2025 + 9M26 - 9M25):"
foreach ($name in $proForma.Keys) {
    $v = $proForma[$name]
    $ttm = Get-Ttm $v[0] $v[1] $v[2]
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $name, $v[0], $v[1], $v[2], $ttm)
}

$ltmRevenue = Get-Ttm $proForma.Revenue[0] $proForma.Revenue[1] $proForma.Revenue[2]
$ltmEbitda = Get-Ttm $proForma.AdjustedEbitda[0] $proForma.AdjustedEbitda[1] $proForma.AdjustedEbitda[2]
$ltmDa = Get-Ttm $proForma.DepreciationAmortization[0] $proForma.DepreciationAmortization[1] $proForma.DepreciationAmortization[2]
$ltmCapex = Get-Ttm $proForma.CapitalExpenditures[0] $proForma.CapitalExpenditures[1] $proForma.CapitalExpenditures[2]

Write-Output ("Pro forma LTM adjusted EBITDA margin = {0:N3}%" -f (($ltmEbitda / $ltmRevenue) * 100))
Write-Output ("Pro forma LTM D&A / revenue = {0:N3}%" -f (($ltmDa / $ltmRevenue) * 100))
Write-Output ("Pro forma LTM capex / revenue = {0:N3}%" -f (($ltmCapex / $ltmRevenue) * 100))

# Customer trends. 2026 is nine months through September; annualization is only
# a pace indicator and is not an outcome assumption.
$internetLoss2024 = [decimal]690
$internetLoss2025 = [decimal]666
$internetLoss9m2026 = [decimal](204 + 275 + 233)
$internetLoss2026Annualized = ($internetLoss9m2026 / [decimal]9) * [decimal]12
$currentInternetCustomers = [decimal]34314
$currentRelationships = [decimal]36691
$p5SevereInternetThreshold = $currentInternetCustomers * [decimal]'0.85'
$p10SevereInternetThreshold = $currentInternetCustomers * [decimal]'0.80'
Write-Output "`nCustomer evidence:"
Write-Output "Pro forma internet losses: 2024=$internetLoss2024; 2025=$internetLoss2025; 9M26=$internetLoss9m2026"
Write-Output ("9M26 loss annualized as a pace indicator = {0:N3}; {1:N3}% of the September base" -f $internetLoss2026Annualized, (($internetLoss2026Annualized / $currentInternetCustomers) * 100))
Write-Output ("September internet customers={0}; relationships={1}" -f $currentInternetCustomers, $currentRelationships)
Write-Output ("Partition thresholds: 15% below September internet base={0:N3}; 20% below={1:N3}" -f $p5SevereInternetThreshold, $p10SevereInternetThreshold)

# Gross cash-flow levers stated by management, measured against the LTM pro
# forma revenue baseline. They are not added mechanically in any outcome.
$coxSynergies = [decimal]1000
$additionalSavings = [decimal]2000
$grossSavings = $coxSynergies + $additionalSavings
$ltmCapex = Get-Ttm $proForma.CapitalExpenditures[0] $proForma.CapitalExpenditures[1] $proForma.CapitalExpenditures[2]
$capex2027Ceiling = [decimal]11000
$grossCapexStepDown = $ltmCapex - $capex2027Ceiling
$runRateCashInterest = [decimal]5800
Write-Output "`nManagement targets relative to current pro forma revenue:"
Write-Output ("$grossSavings gross annual savings = {0:N3}% of revenue" -f (($grossSavings / $ltmRevenue) * 100))
Write-Output ("LTM capex $ltmCapex less 2027 ceiling $capex2027Ceiling = $grossCapexStepDown, or {0:N3}% of revenue" -f (($grossCapexStepDown / $ltmRevenue) * 100))
Write-Output ("2027 capex ceiling / current pro forma revenue = {0:N3}%" -f (($capex2027Ceiling / $ltmRevenue) * 100))
Write-Output ("Run-rate cash interest $runRateCashInterest = {0:N3}% of revenue" -f (($runRateCashInterest / $ltmRevenue) * 100))

$maturities2029To2031 = [decimal]7183 + [decimal]16588 + [decimal]9383
Write-Output ("2029-2031 debt maturities = $maturities2029To2031, or {0:N3}x current pro forma LTM adjusted EBITDA" -f ($maturities2029To2031 / $ltmEbitda))

# Unconditional subjective probabilities. Do not rescale; revisit judgments if
# this sum fails.
$probabilities = [ordered]@{
    O1_ConvergedRevival = [decimal]'0.24'
    O2_CashHarvest = [decimal]'0.49'
    O3_AccessErosion = [decimal]'0.22'
    O4_CreditBreak = [decimal]'0.05'
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
Write-Output "`nOutcome probabilities:"
foreach ($name in $probabilities.Keys) { Write-Output "$name = $($probabilities[$name])" }
Write-Output "Probability sum = $probabilitySum"
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probability sum is not 1 within 1e-9"
}
$noCreditBreak = [decimal]1 - $probabilities.O4_CreditBreak
Write-Output ("Conditional on no credit break: O1={0:N3}%; O2={1:N3}%; O3={2:N3}%" -f `
    (($probabilities.O1_ConvergedRevival / $noCreditBreak) * 100), `
    (($probabilities.O2_CashHarvest / $noCreditBreak) * 100), `
    (($probabilities.O3_AccessErosion / $noCreditBreak) * 100))

# Owner cash margin = normalized NI attributable to the economic common claims
# + D&A - capex - working-capital investment - other reinvestment + net borrowing.
# These point bridges sit inside the ranges in the report and keep financing
# explicit. No SBC addback is made.
function Get-OwnerCashMargin(
    [decimal]$ni,
    [decimal]$da,
    [decimal]$capex,
    [decimal]$wcInvestment,
    [decimal]$otherReinvestment,
    [decimal]$netBorrowing
) {
    return $ni + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
}

$ownerCashPoints = @(
    [pscustomobject]@{ Outcome='O1 Converged Revival'; Period='P5'; NI=[decimal]'8.5'; DA=[decimal]'16.5'; Capex=[decimal]'15.0'; WC=[decimal]'0.5'; Other=[decimal]'0.5'; NetBorrowing=[decimal]'-2.0' },
    [pscustomobject]@{ Outcome='O1 Converged Revival'; Period='P10'; NI=[decimal]'9.5'; DA=[decimal]'15.5'; Capex=[decimal]'14.5'; WC=[decimal]'0.5'; Other=[decimal]'0.5'; NetBorrowing=[decimal]'-0.5' },
    [pscustomobject]@{ Outcome='O2 Cash Harvest'; Period='P5'; NI=[decimal]'6.5'; DA=[decimal]'17.0'; Capex=[decimal]'15.0'; WC=[decimal]'0.5'; Other=[decimal]'0.3'; NetBorrowing=[decimal]'-2.0' },
    [pscustomobject]@{ Outcome='O2 Cash Harvest'; Period='P10'; NI=[decimal]'5.5'; DA=[decimal]'16.5'; Capex=[decimal]'14.5'; WC=[decimal]'0.5'; Other=[decimal]'0.5'; NetBorrowing=[decimal]'-1.0' },
    [pscustomobject]@{ Outcome='O3 Access Erosion'; Period='P5'; NI=[decimal]'2.0'; DA=[decimal]'18.0'; Capex=[decimal]'16.5'; WC=[decimal]'0.5'; Other=[decimal]'0.5'; NetBorrowing=[decimal]'-1.0' },
    [pscustomobject]@{ Outcome='O3 Access Erosion'; Period='P10'; NI=[decimal]'0.0'; DA=[decimal]'19.0'; Capex=[decimal]'17.0'; WC=[decimal]'0.5'; Other=[decimal]'0.5'; NetBorrowing=[decimal]'0.0' },
    [pscustomobject]@{ Outcome='O4 Credit Break'; Period='Pre-event'; NI=[decimal]'-2.0'; DA=[decimal]'20.0'; Capex=[decimal]'15.0'; WC=[decimal]'1.0'; Other=[decimal]'1.0'; NetBorrowing=[decimal]'-5.0' }
)

Write-Output "`nOwner-cash margin point bridges (percentage of outcome revenue):"
foreach ($row in $ownerCashPoints) {
    $margin = Get-OwnerCashMargin $row.NI $row.DA $row.Capex $row.WC $row.Other $row.NetBorrowing
    Write-Output ("{0}, {1}: {2} + {3} - {4} - {5} - {6} + ({7}) = {8:N1}%" -f $row.Outcome, $row.Period, $row.NI, $row.DA, $row.Capex, $row.WC, $row.Other, $row.NetBorrowing, $margin)
}
