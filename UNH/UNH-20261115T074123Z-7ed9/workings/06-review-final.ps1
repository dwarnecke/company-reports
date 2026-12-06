# UnitedHealth Group review-stage final audit
# All monetary amounts are USD millions; shares are millions; rates are decimals.
# This script reruns the Refute reconstruction from the original disclosed model
# drivers, validates every applied edit, and tests the final table/JSON contract.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function ReviewDec([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function ReviewRound2([decimal]$x) { return [math]::Round($x, 2, [MidpointRounding]::AwayFromZero) }

[decimal]$known = (ReviewDec '100') * ((ReviewDec '1') + (ReviewDec '0.10'))
if ($known -ne (ReviewDec '110')) { throw 'Decimal arithmetic test failed.' }

# Load the original driver objects and the Refute-stage reconstruction. Its output
# is suppressed; all checks and final outputs below are generated afresh here.
. .\04-refute-audit.ps1 | Out-Null

# Re-derive the TTM figures that the applied R3 finding touched.
[decimal]$reviewTtmRevenue = (ReviewDec '447567') + (ReviewDec '336447') - (ReviewDec '334352')
[decimal]$reviewTtmCommonIncome = (ReviewDec '12056') + (ReviewDec '15874') - (ReviewDec '12046')
[decimal]$reviewTtmDa = (ReviewDec '4361') + (ReviewDec '3142') - (ReviewDec '3244')
[decimal]$reviewTtmCapex = (ReviewDec '3622') + (ReviewDec '2421') - (ReviewDec '2674')
[decimal]$reviewTtmWc = (ReviewDec '-2282') + (ReviewDec '-4327') - (ReviewDec '-2777')
[decimal]$reviewTtmLoans = (ReviewDec '2815') + (ReviewDec '2232') - (ReviewDec '2288')
[decimal]$reviewTtmAcquisitions = (ReviewDec '4509') + (ReviewDec '1538') - (ReviewDec '4436')
[decimal]$reviewTtmCyberRecovery = (ReviewDec '1680') + (ReviewDec '282') - (ReviewDec '1543')
[decimal]$reviewTtmOther = $reviewTtmAcquisitions + $reviewTtmLoans - $reviewTtmCyberRecovery
[decimal]$reviewTtmNetBorrowing = (ReviewDec '726') + (ReviewDec '-3075') - (ReviewDec '2438')
[decimal]$reviewTtmOwnerCash = $reviewTtmCommonIncome + $reviewTtmDa - $reviewTtmCapex - $reviewTtmWc - $reviewTtmOther + $reviewTtmNetBorrowing
if ($reviewTtmRevenue -ne (ReviewDec '449662') -or $reviewTtmCommonIncome -ne (ReviewDec '15884') -or
    $reviewTtmDa -ne (ReviewDec '4259') -or $reviewTtmCapex -ne (ReviewDec '3369') -or
    $reviewTtmWc -ne (ReviewDec '-3832') -or $reviewTtmLoans -ne (ReviewDec '2759') -or
    $reviewTtmOther -ne (ReviewDec '3951') -or $reviewTtmNetBorrowing -ne (ReviewDec '-4787') -or
    $reviewTtmOwnerCash -ne (ReviewDec '11868')) { throw 'TTM baseline or owner-cash bridge failed.' }

# Source facts behind R3: customer funds did not incrementally fund all loan growth.
[decimal]$fy2025NetLoanInvestment = ReviewDec '2815'
[decimal]$fy2025CustomerFundInflow = ReviewDec '366'
[decimal]$nineMonth2026NetLoanInvestment = ReviewDec '2232'
[decimal]$nineMonth2026CustomerFundFlow = ReviewDec '-743'
if ($fy2025CustomerFundInflow -ge $fy2025NetLoanInvestment -or $nineMonth2026CustomerFundFlow -ge $nineMonth2026NetLoanInvestment) {
    throw 'R3 source-fact check failed.'
}

# Recompute all outcomes changed by Refute. O1 receives both the exact-tail fix and
# the corrected moat-limited terminal RONIC; O2-O5 receive the exact-tail fix.
$reviewResults = [System.Collections.Generic.List[object]]::new()
foreach ($scenario in $scenarios) {
    if ($scenario.Id -eq 'O1') {
        $reviewResults.Add((Recompute-Scenario $o1CorrectedScenario))
    } else {
        $reviewResults.Add((Recompute-Scenario $scenario))
    }
}

# The prior stage's exact (unrounded) corrected values are independently checked.
$expectedExact = @{
    O1 = ReviewDec '482.74437731981518129893960231'
    O2 = ReviewDec '344.04384231763450870947230228'
    O3 = ReviewDec '155.81265362291256371715486710'
    O4 = ReviewDec '175.69961646859921573836086114'
    O5 = ReviewDec '15.56411339111271556009982228'
}
foreach ($result in $reviewResults) {
    if ([math]::Abs([double]([decimal]$result.ExactPerShare - [decimal]$expectedExact[$result.Id])) -gt 0.00000001) {
        throw "Recomputed value differs for $($result.Id)."
    }
}

# Reproduce R1 and R2 effects from the original driver outputs.
[decimal]$reviewR1Weighted = 0
foreach ($scenario in $scenarios) {
    $modelResult = $results | Where-Object { $_.Scenario.Id -eq $scenario.Id }
    $tailResult = $auditResults | Where-Object Id -eq $scenario.Id
    $reviewR1Weighted += [decimal]$scenario.Probability * ([decimal]$tailResult.ExactPerShare - [decimal]$modelResult.PerShare)
}
[decimal]$reviewR2O1 = [decimal]$o1AuditCorrected.ExactPerShare - [decimal]$o1AuditOriginal.ExactPerShare
[decimal]$reviewR2Weighted = (ReviewDec '0.17') * $reviewR2O1
if ((ReviewRound2 $reviewR1Weighted) -ne (ReviewDec '-5.32') -or
    (ReviewRound2 $reviewR2O1) -ne (ReviewDec '-20.73') -or
    (ReviewRound2 $reviewR2Weighted) -ne (ReviewDec '-3.52')) {
    throw 'Applied Refute finding effects do not reproduce.'
}

# Recompute O6 and its equity floor.
[decimal]$reviewO6UnflooredEquity = ((ReviewDec '-5000') * (RDF ([decimal]$r) 1)) + ((ReviewDec '-10000') * (RDF ([decimal]$r) 2)) + [decimal]$excessAssets
[decimal]$reviewO6UnflooredPerShare = $reviewO6UnflooredEquity / [decimal]$shares
[decimal]$reviewO6 = if ($reviewO6UnflooredPerShare -lt 0) { ReviewDec '0' } else { $reviewO6UnflooredPerShare }
if ($reviewO6 -ne 0) { throw 'O6 common-equity floor failed.' }

$finalRows = @(
    [pscustomobject]@{Id='O1';Name='Integrated compounding';Probability=ReviewDec '0.17';FairValue=ReviewDec '482.74'},
    [pscustomobject]@{Id='O2';Name='Selective normalization';Probability=ReviewDec '0.44';FairValue=ReviewDec '344.04'},
    [pscustomobject]@{Id='O3';Name='Public-program squeeze';Probability=ReviewDec '0.22';FairValue=ReviewDec '155.81'},
    [pscustomobject]@{Id='O4';Name='Forced separation';Probability=ReviewDec '0.10';FairValue=ReviewDec '175.70'},
    [pscustomobject]@{Id='O5';Name='Trust-led erosion';Probability=ReviewDec '0.065';FairValue=ReviewDec '15.56'},
    [pscustomobject]@{Id='O6';Name='Parent restructuring';Probability=ReviewDec '0.005';FairValue=ReviewDec '0.00'}
)

[decimal]$probabilityTotal = 0
[decimal]$weightedExactSchedules = 0
[decimal]$weightedFinalTable = 0
foreach ($row in $finalRows) {
    $probabilityTotal += [decimal]$row.Probability
    $weightedFinalTable += [decimal]$row.Probability * [decimal]$row.FairValue
    if ($row.Id -eq 'O6') {
        $weightedExactSchedules += [decimal]$row.Probability * $reviewO6
    } else {
        $result = $reviewResults | Where-Object Id -eq $row.Id
        if ((ReviewRound2 ([decimal]$result.ExactPerShare)) -ne [decimal]$row.FairValue) { throw "Final table differs from recomputation for $($row.Id)." }
        $weightedExactSchedules += [decimal]$row.Probability * [decimal]$result.ExactPerShare
    }
}
if ([math]::Abs([double]($probabilityTotal - (ReviewDec '1'))) -gt 0.000000001) { throw 'Probability total is not one.' }
if ((ReviewRound2 $weightedExactSchedules) -ne (ReviewDec '286.31')) { throw 'Exact-schedule weighted value failed.' }
if ((ReviewRound2 $weightedFinalTable) -ne (ReviewDec '286.30')) { throw 'Final-table weighted value failed.' }

# Validate the exact bare JSON that the report will print last.
$finalJson = @'
[
  {"name": "Integrated compounding", "probability": 0.17, "fair_value": 482.74},
  {"name": "Selective normalization", "probability": 0.44, "fair_value": 344.04},
  {"name": "Public-program squeeze", "probability": 0.22, "fair_value": 155.81},
  {"name": "Forced separation", "probability": 0.10, "fair_value": 175.70},
  {"name": "Trust-led erosion", "probability": 0.065, "fair_value": 15.56},
  {"name": "Parent restructuring", "probability": 0.005, "fair_value": 0.00}
]
'@
$parsedJson = $finalJson | ConvertFrom-Json
if ($parsedJson.Count -ne $finalRows.Count) { throw 'JSON outcome count failed.' }
for ($index = 0; $index -lt $finalRows.Count; $index++) {
    $propertyNames = @($parsedJson[$index].PSObject.Properties.Name)
    if ($propertyNames.Count -ne 3 -or $propertyNames[0] -ne 'name' -or $propertyNames[1] -ne 'probability' -or $propertyNames[2] -ne 'fair_value') { throw 'JSON shape failed.' }
    if ($parsedJson[$index].name -ne $finalRows[$index].Name -or
        [decimal]$parsedJson[$index].probability -ne [decimal]$finalRows[$index].Probability -or
        [decimal]$parsedJson[$index].fair_value -ne [decimal]$finalRows[$index].FairValue) { throw 'JSON/table match failed.' }
}

Write-Output ("Known decimal test: 100 * 1.10 = {0}" -f $known)
Write-Output ("TTM baseline: revenue {0}; common NI {1}; D&A {2}; capex {3}; WC investment {4}; loan reinvestment {5}; other reinvestment {6}; net borrowing {7}; owner cash {8}" -f $reviewTtmRevenue,$reviewTtmCommonIncome,$reviewTtmDa,$reviewTtmCapex,$reviewTtmWc,$reviewTtmLoans,$reviewTtmOther,$reviewTtmNetBorrowing,$reviewTtmOwnerCash)
Write-Output ("R3 funding check: FY2025 loan investment {0} vs customer-fund inflow {1}; 9M2026 loan investment {2} vs customer-fund flow {3}" -f $fy2025NetLoanInvestment,$fy2025CustomerFundInflow,$nineMonth2026NetLoanInvestment,$nineMonth2026CustomerFundFlow)
Write-Output ("O1 moated EBIT share {0:P6}; corrected terminal RONIC {1:P6}" -f $moatedEbitShare,$correctedO1Ronic)
Write-Output ("Applied effects: R1 weighted {0:N6}; R2 O1 {1:N6}; R2 weighted {2:N6}; R3 numeric 0.000000" -f $reviewR1Weighted,$reviewR2O1,$reviewR2Weighted)
Write-Output ''
Write-Output 'Changed-outcome valuation schedules:'
foreach ($result in $reviewResults) {
    [decimal]$pvExactTail = [decimal]$result.ExactTailAtYear10 * (RDF ([decimal]$r) 10)
    [decimal]$equityValue = [decimal]$result.PVCash + $pvExactTail + [decimal]$excessAssets
    Write-Output ("{0}: P1 owner cash {1:N3}; P10 owner cash {2:N3}; PV P1-P10 {3:N3}; exact tail at P10 {4:N3}; PV tail {5:N3}; excess assets {6:N3}; equity {7:N3}; per share {8:N9}" -f $result.Id,$result.Rows[0].OwnerCash,$result.Rows[9].OwnerCash,$result.PVCash,$result.ExactTailAtYear10,$pvExactTail,$excessAssets,$equityValue,$result.ExactPerShare)
}
Write-Output ("O6: unfloored equity {0:N3}; unfloored per share {1:N9}; floored per share {2:N2}" -f $reviewO6UnflooredEquity,$reviewO6UnflooredPerShare,$reviewO6)
Write-Output ''
Write-Output ("Probability total: {0}" -f $probabilityTotal)
Write-Output ("Weighted from unrounded schedules: {0:N9} -> {1:N2}" -f $weightedExactSchedules,(ReviewRound2 $weightedExactSchedules))
Write-Output ("Weighted from final two-decimal table/JSON: {0:N9} -> {1:N2}" -f $weightedFinalTable,(ReviewRound2 $weightedFinalTable))
Write-Output 'JSON parse/shape/table match: PASS'
Write-Output $finalJson
