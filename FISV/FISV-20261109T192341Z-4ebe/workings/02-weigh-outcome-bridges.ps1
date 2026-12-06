$ErrorActionPreference = 'Stop'

# Fiserv Stage Weigh calculations. Monetary inputs are USD millions.
# Valuation date: 2026-11-09.
# Owner cash follows the policy bridge:
# normalized net income attributable to common + D&A - capex
# - working-capital investment - other identified reinvestment + net borrowing.

# Known arithmetic test required before material calculations.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }
Write-Output ("Known decimal test: 2 + 3 = {0}" -f $known)

# Research-stage TTM baseline: FY2025 + 9M2026 - 9M2025.
$ttmRevenue = [decimal]20799
$ttmNetIncome = [decimal]-3932
$ttmDA = [decimal]3369
$ttmCapex = [decimal]1880
$ttmWorkingCapitalInvestment = [decimal]270
$ttmOtherReinvestment = [decimal]0
$ttmNetBorrowing = [decimal]-3457

# Directional normalization limited to separately identified TTM one-offs.
# The goodwill impairment tax benefit is filed. A 21% tax rate for the other
# pre-tax items is a judgment anchored to management's 21%-22% medium-term rate.
# Transformation and severance are NOT added back: they consumed cash and are
# part of the current operating path.
$goodwillImpairmentAfterTax = [decimal]6452 - [decimal]50
$taxRateJudgment = [decimal]0.21
$facilityImpairmentAfterTax = [decimal]68 * ([decimal]1 - $taxRateJudgment)
$dispositionGainAfterTax = [decimal]191 * ([decimal]1 - $taxRateJudgment)
$debtExtinguishmentGainAfterTax = [decimal]183 * ([decimal]1 - $taxRateJudgment)

$normalizedTtmNetIncome = $ttmNetIncome + $goodwillImpairmentAfterTax + $facilityImpairmentAfterTax - $dispositionGainAfterTax - $debtExtinguishmentGainAfterTax
$rawTtmOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
$normalizedTtmOwnerCashBeforeFinancing = $normalizedTtmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment
$normalizedTtmOwnerCashAfterFinancing = $normalizedTtmOwnerCashBeforeFinancing + $ttmNetBorrowing

Write-Output ''
Write-Output 'TTM directional owner-cash anchor (USD mm):'
Write-Output ("Normalized NI attributable to common = {0:N2}" -f $normalizedTtmNetIncome)
Write-Output ("Raw owner cash = {0:N2}; margin = {1:N4}%" -f $rawTtmOwnerCash, (($rawTtmOwnerCash / $ttmRevenue) * [decimal]100))
Write-Output ("Normalized owner cash before net borrowing = {0:N2}; margin = {1:N4}%" -f $normalizedTtmOwnerCashBeforeFinancing, (($normalizedTtmOwnerCashBeforeFinancing / $ttmRevenue) * [decimal]100))
Write-Output ("Normalized owner cash after net borrowing = {0:N2}; margin = {1:N4}%" -f $normalizedTtmOwnerCashAfterFinancing, (($normalizedTtmOwnerCashAfterFinancing / $ttmRevenue) * [decimal]100))

# September 30, 2026 debt cross-check from Note 10.
$shortTermDebt = [decimal]1254
$longTermDebt = [decimal]25809
$totalDebt = $shortTermDebt + $longTermDebt
$notesDue2027 = [decimal]234 + [decimal]1000 + [decimal]569
$notesDue2028 = [decimal]900 + [decimal]852 + [decimal]700 + [decimal]1000
$notesDue2029 = [decimal]3000
$notesDue2027To2029 = $notesDue2027 + $notesDue2028 + $notesDue2029
Write-Output ("Debt cross-check: {0:N0} + {1:N0} = {2:N0}" -f $shortTermDebt, $longTermDebt, $totalDebt)
Write-Output ("Senior notes due 2027-2029: {0:N0} + {1:N0} + {2:N0} = {3:N0}" -f $notesDue2027, $notesDue2028, $notesDue2029, $notesDue2027To2029)

# Subjective unconditional probabilities. These are judgments, not frequencies.
$probabilities = [ordered]@{
    'E1 Ecosystem breakout' = [decimal]0.08
    'E2 Integrated renewal' = [decimal]0.27
    'E3 Processing utility' = [decimal]0.47
    'E4 Client erosion' = [decimal]0.16
    'E5 Financial restructuring' = [decimal]0.02
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw 'Probabilities do not sum to one within 1e-9.' }
Write-Output ''
Write-Output 'Outcome probabilities:'
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1:N2}%" -f $entry.Key, ($entry.Value * [decimal]100))
}
Write-Output ("Probability sum = {0:N12}" -f $probabilitySum)

$valuationDate = [datetime]'2026-11-09'
Write-Output ''
Write-Output 'Twelve-month outcome-test periods:'
1..10 | ForEach-Object {
    $periodStart = $valuationDate.AddYears($_ - 1)
    $periodEnd = $valuationDate.AddYears($_).AddDays(-1)
    Write-Output ("P{0}: {1:yyyy-MM-dd} through {2:yyyy-MM-dd}" -f $_, $periodStart, $periodEnd)
}

function Get-OwnerCashRange {
    param(
        [string]$Outcome,
        [string]$Period,
        [decimal]$NiMin,
        [decimal]$NiMax,
        [decimal]$DaMin,
        [decimal]$DaMax,
        [decimal]$CapexMin,
        [decimal]$CapexMax,
        [decimal]$WcMin,
        [decimal]$WcMax,
        [decimal]$OtherMin,
        [decimal]$OtherMax,
        [decimal]$NetBorrowMin,
        [decimal]$NetBorrowMax
    )
    $minimum = $NiMin + $DaMin - $CapexMax - $WcMax - $OtherMax + $NetBorrowMin
    $maximum = $NiMax + $DaMax - $CapexMin - $WcMin - $OtherMin + $NetBorrowMax
    [pscustomobject]@{
        Outcome = $Outcome
        Period = $Period
        NiRange = ("{0:N1}% to {1:N1}%" -f $NiMin, $NiMax)
        DaRange = ("{0:N1}% to {1:N1}%" -f $DaMin, $DaMax)
        CapexRange = ("{0:N1}% to {1:N1}%" -f $CapexMin, $CapexMax)
        WcInvestmentRange = ("{0:N1}% to {1:N1}%" -f $WcMin, $WcMax)
        OtherReinvestmentRange = ("{0:N1}% to {1:N1}%" -f $OtherMin, $OtherMax)
        NetBorrowingRange = ("{0:N1}% to {1:N1}%" -f $NetBorrowMin, $NetBorrowMax)
        OwnerCashMargin = ("{0:N1}% to {1:N1}%" -f $minimum, $maximum)
    }
}

# All component ranges are percentages of revenue. Negative working-capital
# investment is a release; negative net borrowing is net debt repayment.
$ranges = @(
    Get-OwnerCashRange 'E1 Ecosystem breakout' 'P4' 15 18 12 14 8.5 10 1 2 0 0 -2 -0.5
    Get-OwnerCashRange 'E1 Ecosystem breakout' 'P10' 18 21 8 11 7 9 1 2 0 0 0 0
    Get-OwnerCashRange 'E2 Integrated renewal' 'P4' 14 17 12 14 8 9.5 0.5 1.5 0 0 -2 -0.5
    Get-OwnerCashRange 'E2 Integrated renewal' 'P10' 16 19 9 12 7 8.5 0.5 1.5 0 0 -0.5 0
    Get-OwnerCashRange 'E3 Processing utility' 'P4' 12 15 12 14 8 9.5 0 1 0 0 -1 0
    Get-OwnerCashRange 'E3 Processing utility' 'P10' 13 16 9 12 7 8.5 0 1 0 0 -0.5 0
    Get-OwnerCashRange 'E4 Client erosion' 'P4' 6 11 12 14 9 11 -0.5 1 0 0 -0.5 1
    Get-OwnerCashRange 'E4 Client erosion' 'P10' 2 8 7 10 7 9 -1 0.5 0 0 0 2
    Get-OwnerCashRange 'E5 Financial restructuring' 'Trigger period' -8 2 8 13 5 9 -2 1 0 0 -15 -5
)

Write-Output ''
Write-Output 'Outcome owner-cash bridge ranges (% of revenue):'
$ranges | Format-Table -AutoSize | Out-String -Width 260 | Write-Output

function Get-RevenuePathRange {
    param(
        [string]$Outcome,
        [decimal]$StartRevenue,
        [decimal]$P1ToP4GrowthMin,
        [decimal]$P1ToP4GrowthMax,
        [decimal]$P5ToP10GrowthMin,
        [decimal]$P5ToP10GrowthMax
    )
    $p4MinFactor = [decimal]1
    $p4MaxFactor = [decimal]1
    1..4 | ForEach-Object {
        $p4MinFactor *= ([decimal]1 + $P1ToP4GrowthMin)
        $p4MaxFactor *= ([decimal]1 + $P1ToP4GrowthMax)
    }
    $p10MinFactor = $p4MinFactor
    $p10MaxFactor = $p4MaxFactor
    1..6 | ForEach-Object {
        $p10MinFactor *= ([decimal]1 + $P5ToP10GrowthMin)
        $p10MaxFactor *= ([decimal]1 + $P5ToP10GrowthMax)
    }
    [pscustomobject]@{
        Outcome = $Outcome
        P1ToP4Growth = ("{0:N1}% to {1:N1}%" -f ($P1ToP4GrowthMin * 100), ($P1ToP4GrowthMax * 100))
        P5ToP10Growth = ("{0:N1}% to {1:N1}%" -f ($P5ToP10GrowthMin * 100), ($P5ToP10GrowthMax * 100))
        P4Revenue = ('${0:N0} to ${1:N0}' -f ($StartRevenue * $p4MinFactor), ($StartRevenue * $p4MaxFactor))
        P10Revenue = ('${0:N0} to ${1:N0}' -f ($StartRevenue * $p10MinFactor), ($StartRevenue * $p10MaxFactor))
    }
}

# Growth bands size the economic consequence of each mechanism; they do not
# define the outcome and are not valuation schedules.
$revenuePaths = @(
    Get-RevenuePathRange 'E1 Ecosystem breakout' $ttmRevenue 0.05 0.08 0.05 0.08
    Get-RevenuePathRange 'E2 Integrated renewal' $ttmRevenue 0.03 0.05 0.03 0.045
    Get-RevenuePathRange 'E3 Processing utility' $ttmRevenue 0.00 0.03 0.00 0.025
    Get-RevenuePathRange 'E4 Client erosion' $ttmRevenue -0.05 0.00 -0.04 0.00
)

Write-Output ''
Write-Output 'Revenue path sizing from $20,799mm TTM baseline (USD mm):'
$revenuePaths | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
