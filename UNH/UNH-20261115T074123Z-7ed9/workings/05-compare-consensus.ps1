# Stage 05 Compare: date-rebase current Street consensus, compare it with
# the Refute-corrected model, decompose the net-income gaps, and quantify
# the disclosed share-count convention in an outside valuation.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load the Refute-stage independent schedules and corrected outcome values.
. .\04-refute-audit.ps1 | Out-Null

function CDec([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }

# Required known-value decimal test before the stage calculations.
[decimal]$known = ((CDec '2') + (CDec '3')) * (CDec '4')
if ($known -ne (CDec '20')) { throw "Decimal arithmetic test failed: $known" }

[decimal]$daysFirstFiscalYear = CDec '46'
[decimal]$daysSecondFiscalYear = CDec '319'
[decimal]$daysPerPeriod = CDec '365'
[decimal]$wFirst = $daysFirstFiscalYear / $daysPerPeriod
[decimal]$wSecond = $daysSecondFiscalYear / $daysPerPeriod

# Tenet consensus as of 2026-11-13, USD millions. The source reports rounded
# $bn amounts and labels the estimates as Street basis rather than GAAP.
[decimal]$fy26Revenue = CDec '448300'
[decimal]$fy27Revenue = CDec '463100'
[decimal]$fy28Revenue = CDec '487800'
[decimal]$fy26NetIncome = CDec '18800'
[decimal]$fy27NetIncome = CDec '20800'
[decimal]$fy28NetIncome = CDec '23900'

function Rebase-Period([decimal]$firstFiscalYear, [decimal]$secondFiscalYear) {
    return (($firstFiscalYear * $daysFirstFiscalYear) + ($secondFiscalYear * $daysSecondFiscalYear)) / $daysPerPeriod
}

[decimal]$consensusP1Revenue = Rebase-Period $fy26Revenue $fy27Revenue
[decimal]$consensusP2Revenue = Rebase-Period $fy27Revenue $fy28Revenue
[decimal]$consensusP1NetIncome = Rebase-Period $fy26NetIncome $fy27NetIncome
[decimal]$consensusP2NetIncome = Rebase-Period $fy27NetIncome $fy28NetIncome
[decimal]$consensusP1Eps = $consensusP1NetIncome / [decimal]$shares
[decimal]$consensusP2Eps = $consensusP2NetIncome / [decimal]$shares

# The outside source's directional implied share counts, before rebasing all
# EPS onto the run's fixed 901.023 million diluted shares.
[decimal]$impliedFy26Shares = $fy26NetIncome / (CDec '20.60')
[decimal]$impliedFy27Shares = $fy27NetIncome / (CDec '23.43')
[decimal]$impliedFy28Shares = $fy28NetIncome / (CDec '27.18')

# Model period 1 and 2: unconditional probability weights. O6 is a 0.5%
# restructuring path with no continuing revenue or common-income series and
# therefore contributes zero to these operating aggregates.
[decimal]$weightedP1Revenue = CDec '0'
[decimal]$weightedP1NetIncome = CDec '0'
[decimal]$weightedP2Revenue = CDec '0'
[decimal]$weightedP2NetIncome = CDec '0'
foreach ($scenario in $scenarios) {
    $audited = $auditResults | Where-Object Id -eq $scenario.Id
    [decimal]$probability = [decimal]$scenario.Probability
    $weightedP1Revenue += $probability * [decimal]$audited.Rows[0].Revenue
    $weightedP1NetIncome += $probability * [decimal]$audited.Rows[0].CommonIncome
    $weightedP2Revenue += $probability * [decimal]$audited.Rows[1].Revenue
    $weightedP2NetIncome += $probability * [decimal]$audited.Rows[1].CommonIncome
}
[decimal]$weightedP1Eps = $weightedP1NetIncome / [decimal]$shares
[decimal]$weightedP2Eps = $weightedP2NetIncome / [decimal]$shares

$o2Audit = $auditResults | Where-Object Id -eq 'O2'
[decimal]$o2P1Revenue = [decimal]$o2Audit.Rows[0].Revenue
[decimal]$o2P1NetIncome = [decimal]$o2Audit.Rows[0].CommonIncome
[decimal]$o2P2Revenue = [decimal]$o2Audit.Rows[1].Revenue
[decimal]$o2P2NetIncome = [decimal]$o2Audit.Rows[1].CommonIncome
[decimal]$o2P1Eps = $o2P1NetIncome / [decimal]$shares
[decimal]$o2P2Eps = $o2P2NetIncome / [decimal]$shares

# Known Street-vs-model basis items. UNH's adjusted EPS excludes intangible
# amortization. 2026 uses the updated Q3 outlook; 2027-28 use the 2025 10-K
# runoff schedule. Both the amortization and the $200m excess-asset income are
# converted at the model's 21% normalized tax rate.
[decimal]$fy26IntangibleAmortization = CDec '1405'
[decimal]$fy27IntangibleAmortization = CDec '1257'
[decimal]$fy28IntangibleAmortization = CDec '1178'
[decimal]$p1IntangibleAmortization = Rebase-Period $fy26IntangibleAmortization $fy27IntangibleAmortization
[decimal]$p2IntangibleAmortization = Rebase-Period $fy27IntangibleAmortization $fy28IntangibleAmortization
[decimal]$afterTaxFactor = (CDec '1') - [decimal]$normalizedTaxRate
[decimal]$p1AmortizationBasis = $p1IntangibleAmortization * $afterTaxFactor
[decimal]$p2AmortizationBasis = $p2IntangibleAmortization * $afterTaxFactor
[decimal]$excessAssetIncomeAfterTax = [decimal]$excessAssetIncome * $afterTaxFactor
[decimal]$p1Basis = $p1AmortizationBasis + $excessAssetIncomeAfterTax
[decimal]$p2Basis = $p2AmortizationBasis + $excessAssetIncomeAfterTax
[decimal]$consensusP1KnownBasisAlignedNetIncome = $consensusP1NetIncome - $p1Basis
[decimal]$consensusP2KnownBasisAlignedNetIncome = $consensusP2NetIncome - $p2Basis
[decimal]$consensusP1KnownBasisAlignedEps = $consensusP1KnownBasisAlignedNetIncome / [decimal]$shares
[decimal]$consensusP2KnownBasisAlignedEps = $consensusP2KnownBasisAlignedNetIncome / [decimal]$shares
[decimal]$consensusP1KnownBasisAlignedMargin = $consensusP1KnownBasisAlignedNetIncome / $consensusP1Revenue
[decimal]$consensusP2KnownBasisAlignedMargin = $consensusP2KnownBasisAlignedNetIncome / $consensusP2Revenue

# Gap sign is outside Street consensus minus O2. Scale prices the revenue gap
# at O2's common net margin; margin is the exact residual so all parts add.
[decimal]$p1Gap = $consensusP1NetIncome - $o2P1NetIncome
[decimal]$p2Gap = $consensusP2NetIncome - $o2P2NetIncome
[decimal]$o2P1NetMargin = $o2P1NetIncome / $o2P1Revenue
[decimal]$o2P2NetMargin = $o2P2NetIncome / $o2P2Revenue
[decimal]$p1Scale = ($consensusP1Revenue - $o2P1Revenue) * $o2P1NetMargin
[decimal]$p2Scale = ($consensusP2Revenue - $o2P2Revenue) * $o2P2NetMargin
[decimal]$p1Margin = $p1Gap - $p1Basis - $p1Scale
[decimal]$p2Margin = $p2Gap - $p2Basis - $p2Scale

if (($p1Basis + $p1Scale + $p1Margin) -ne $p1Gap) { throw 'P1 gap decomposition failed.' }
if (($p2Basis + $p2Scale + $p2Margin) -ne $p2Gap) { throw 'P2 gap decomposition failed.' }

# Diagnostic: BYU Silver Fund used 906m shares. Change only that denominator
# while holding this run's corrected equity values fixed.
[decimal]$outsideShares = CDec '906'
[decimal]$weightedAtOutsideShares = $weightedCorrected * ([decimal]$shares / $outsideShares)
[decimal]$outsideShareEffect = $weightedAtOutsideShares - $weightedCorrected

$correctedValues = [ordered]@{
    O1 = [decimal]$o1AuditCorrected.ExactPerShare
    O2 = [decimal]($auditResults | Where-Object Id -eq 'O2').ExactPerShare
    O3 = [decimal]($auditResults | Where-Object Id -eq 'O3').ExactPerShare
    O4 = [decimal]($auditResults | Where-Object Id -eq 'O4').ExactPerShare
    O5 = [decimal]($auditResults | Where-Object Id -eq 'O5').ExactPerShare
    O6 = CDec '0'
}

Write-Output ("Valuation/retrieval date from shell: {0}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K'))
Write-Output ("Known decimal test: (2 + 3) * 4 = {0}" -f $known)
Write-Output ("Date weights: 46/365 = {0}; 319/365 = {1}; sum = {2}" -f $wFirst,$wSecond,($wFirst+$wSecond))
Write-Output ("Consensus implied FY shares: 2026 {0:N6}; 2027 {1:N6}; 2028 {2:N6}" -f $impliedFy26Shares,$impliedFy27Shares,$impliedFy28Shares)
Write-Output ''
Write-Output 'Consensus/model period comparison (USD millions except EPS):'
Write-Output ("P1 consensus: revenue {0:N6}; NI {1:N6}; EPS {2:N6}" -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps)
Write-Output ("P1 consensus less known basis: revenue {0:N6}; NI {1:N6}; EPS {2:N6}" -f $consensusP1Revenue,$consensusP1KnownBasisAlignedNetIncome,$consensusP1KnownBasisAlignedEps)
Write-Output ("P1 weighted model: revenue {0:N6}; NI {1:N6}; EPS {2:N6}" -f $weightedP1Revenue,$weightedP1NetIncome,$weightedP1Eps)
Write-Output ("P1 O2: revenue {0:N6}; NI {1:N6}; EPS {2:N6}" -f $o2P1Revenue,$o2P1NetIncome,$o2P1Eps)
Write-Output ("P2 consensus: revenue {0:N6}; NI {1:N6}; EPS {2:N6}" -f $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps)
Write-Output ("P2 consensus less known basis: revenue {0:N6}; NI {1:N6}; EPS {2:N6}" -f $consensusP2Revenue,$consensusP2KnownBasisAlignedNetIncome,$consensusP2KnownBasisAlignedEps)
Write-Output ("P2 weighted model: revenue {0:N6}; NI {1:N6}; EPS {2:N6}" -f $weightedP2Revenue,$weightedP2NetIncome,$weightedP2Eps)
Write-Output ("P2 O2: revenue {0:N6}; NI {1:N6}; EPS {2:N6}" -f $o2P2Revenue,$o2P2NetIncome,$o2P2Eps)
Write-Output ''
Write-Output 'Consensus minus O2 common-net-income gap decomposition:'
Write-Output ("P1 gap {0:N6} = basis {1:N6} (amort {2:N6} + excess income {3:N6}) + scale {4:N6} + margin {5:N6}" -f $p1Gap,$p1Basis,$p1AmortizationBasis,$excessAssetIncomeAfterTax,$p1Scale,$p1Margin)
Write-Output ("P2 gap {0:N6} = basis {1:N6} (amort {2:N6} + excess income {3:N6}) + scale {4:N6} + margin {5:N6}" -f $p2Gap,$p2Basis,$p2AmortizationBasis,$excessAssetIncomeAfterTax,$p2Scale,$p2Margin)
Write-Output ("O2 common net margins: P1 {0:P8}; P2 {1:P8}" -f $o2P1NetMargin,$o2P2NetMargin)
Write-Output ("Consensus less-known-basis common net margins: P1 {0:P8}; P2 {1:P8}" -f $consensusP1KnownBasisAlignedMargin,$consensusP2KnownBasisAlignedMargin)
Write-Output ''
Write-Output 'Corrected values and 906m-share diagnostic:'
foreach ($entry in $correctedValues.GetEnumerator()) {
    [decimal]$atOutsideShares = [decimal]$entry.Value * ([decimal]$shares / $outsideShares)
    Write-Output ("{0}: current {1:N6}; at 906m {2:N6}; effect {3:N6}" -f $entry.Key,$entry.Value,$atOutsideShares,($atOutsideShares-[decimal]$entry.Value))
}
Write-Output ("Weighted: current {0:N6}; at 906m {1:N6}; effect {2:N6}" -f $weightedCorrected,$weightedAtOutsideShares,$outsideShareEffect)
