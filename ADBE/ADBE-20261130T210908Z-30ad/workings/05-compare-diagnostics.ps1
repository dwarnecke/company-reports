$ErrorActionPreference = 'Stop'

# The consensus inputs below are a separate diagnostic. They never enter any DCF.
# MarketScreener, Adobe Finances, November 30, 2026 retrieval, annual columns.
$consensus = @{
    Fy27Revenue=[decimal]29037; Fy28Revenue=[decimal]31232
    Fy27NetIncome=[decimal]8204; Fy28NetIncome=[decimal]9129
    Fy27PublishedEps=[decimal]'21.43'; Fy28PublishedEps=[decimal]'24.36'
}
$publishedAdjustedEps = [decimal[]]@(24.45,24.50)
$publishedGaapEps = [decimal[]]@(18.12,18.17)
$publishedFy26Shares = [decimal]400
$reportedFy26NineMonthEarnings = [decimal]5428
$earningsMultiple = [decimal]13
$phillipGrowth = [decimal]'.02'
$phillipJuneWacc = [decimal]'.079'
$mesarosEarlyWacc = [decimal]'.1066'
$mesarosTerminalWacc = [decimal]'.0842'
$mesarosTerminalGrowth = [decimal]'.0447'

# Keep the refuted model intact. Its original inputs supply cash flows on our dates.
. (Join-Path $PSScriptRoot '03-model-dcf.ps1') | Out-Null
if ([decimal]100 / ([decimal]1.25 * [decimal]1.25) -ne [decimal]64) {
    throw 'Known-value discount check failed.'
}

$datedAsOf = [datetime]'2026-11-30'
$fy27Start = [datetime]'2026-11-28'
$fy28Start = [datetime]'2027-12-04'
$fy29Start = [datetime]'2028-12-02'
$fy27Span = [decimal]($fy28Start-$fy27Start).Days
$fy28Span = [decimal]($fy29Start-$fy28Start).Days
$p1End = $datedAsOf.AddYears(1)
$p2End = $datedAsOf.AddYears(2)
$p1Fy27 = [decimal]($p1End-$datedAsOf).Days / $fy27Span
$p2Fy27 = [decimal]($fy28Start-$p1End.AddDays(1)).Days / $fy27Span
$p2Fy28 = [decimal]($p2End.AddDays(1)-$fy28Start).Days / $fy28Span

$revenueOnDates = @(
    $consensus.Fy27Revenue*$p1Fy27
    $consensus.Fy27Revenue*$p2Fy27+$consensus.Fy28Revenue*$p2Fy28
)
$incomeOnDates = @(
    $consensus.Fy27NetIncome*$p1Fy27
    $consensus.Fy27NetIncome*$p2Fy27+$consensus.Fy28NetIncome*$p2Fy28
)
$postedEpsDayProrata = @(
    $consensus.Fy27PublishedEps*$p1Fy27
    $consensus.Fy27PublishedEps*$p2Fy27+$consensus.Fy28PublishedEps*$p2Fy28
)

$baseCases = [ordered]@{}
foreach ($caseItem in $cases.GetEnumerator()) {
    $baseCases[$caseItem.Key] = Get-CaseValue $caseItem.Value $r
}
$initialWeightedValue = [decimal]0
foreach ($caseItem in $baseCases.GetEnumerator()) {
    $initialWeightedValue += $cases[$caseItem.Key].Probability*$caseItem.Value.PerShare
}

'Calendar: fiscal years {0}/{1} days; P1 portion {2}; P2 portions {3}/{4}' -f $fy27Span,$fy28Span,$p1Fy27,$p2Fy27,$p2Fy28
'Implied fiscal share counts, if the consensus samples are paired: {0:N6}/{1:N6} million' -f ($consensus.Fy27NetIncome/$consensus.Fy27PublishedEps),($consensus.Fy28NetIncome/$consensus.Fy28PublishedEps)
'Period | Series | Revenue (USD m) | NI (USD m) | EPS'
for ($p=0; $p -lt 2; $p++) {
    $weightedRevenue = [decimal]0
    $weightedNetIncome = [decimal]0
    foreach ($caseItem in $baseCases.GetEnumerator()) {
        $weight = $cases[$caseItem.Key].Probability
        $weightedRevenue += $weight*$caseItem.Value.Rows[$p].Revenue
        $weightedNetIncome += $weight*$caseItem.Value.Rows[$p].NetIncome
    }
    $a = $baseCases.A.Rows[$p]
    $otherRevenue = $revenueOnDates[$p]
    $otherIncome = $incomeOnDates[$p]
    $niGap = $otherIncome-$a.NetIncome
    $scale = ($otherRevenue-$a.Revenue)*$a.NetIncome/$a.Revenue
    $basisAndMargin = $niGap-$scale
    '{0} | Consensus fixed shares | {1:N4} | {2:N4} | {3:N5}' -f ($p+1),$otherRevenue,$otherIncome,($otherIncome/$shares)
    '{0} | Weighted modeled contributions | {1:N4} | {2:N4} | {3:N5}' -f ($p+1),$weightedRevenue,$weightedNetIncome,($weightedNetIncome/$shares)
    '{0} | A | {1:N4} | {2:N4} | {3:N5}' -f ($p+1),$a.Revenue,$a.NetIncome,($a.NetIncome/$shares)
    '{0} | GAP NI {1:N4}; scale {2:N4}; combined basis and margin {3:N4}; share-only EPS effect {4:N5}' -f ($p+1),$niGap,$scale,$basisAndMargin,($otherIncome/$shares-$postedEpsDayProrata[$p])
}

function Get-BridgeValue($Method) {
    $weightedPerShare = [decimal]0
    foreach ($caseItem in $baseCases.GetEnumerator()) {
        $path = $caseItem.Value
        $pv = [decimal]0
        $divisor = [decimal]1
        foreach ($annual in $path.Rows) {
            $periodRate = $Method.LateRate
            if ($annual.Year -le 5) { $periodRate = $Method.EarlyRate }
            $divisor *= 1+$periodRate
            $cashFlow = $annual.OwnerCash
            if ($Method.Basis -eq 'Firm') {
                $cashFlow += $annual.Interest*(1-$annual.TaxRate)-$annual.NewDebt
            }
            $pv += $cashFlow/$divisor
        }
        $finalAnnual = $path.Rows[9]
        $growth = $path.G
        if ($null -ne $Method.Growth) { $growth=$Method.Growth }
        $capitalReturn = $path.R
        if ($null -ne $Method.TerminalReturn) { $capitalReturn = $Method.TerminalReturn }
        $nopatNext = $finalAnnual.Ebit*(1+$growth)*(1-$finalAnnual.TaxRate)
        $investmentNext = $growth/$capitalReturn*$nopatNext
        $terminalCash = $nopatNext-$investmentNext
        $debtClaim = [decimal]$reported.Debt
        if ($Method.Basis -eq 'Owner') {
            $terminalCash += $borrowingShare*$investmentNext-$finalAnnual.Debt*$finalAnnual.DebtCost*(1-$finalAnnual.TaxRate)
            $debtClaim = [decimal]0
        }
        $rawEquity = $excess-$debtClaim+$pv+$terminalCash/($Method.TerminalRate-$growth)/$divisor
        if ($rawEquity -gt 0) {
            $weightedPerShare += $cases[$caseItem.Key].Probability*$rawEquity/$shares
        }
    }
    return $weightedPerShare
}

function Write-Step([string]$Name, [decimal]$Value, [decimal]$Prior) {
    '{0} | weighted value {1:N6} | one-step difference {2:+0.000000;-0.000000;0.000000}' -f $Name,$Value,($Value-$Prior)
}

$originalMethod = @{ Basis='Owner'; EarlyRate=$r; LateRate=$r; TerminalRate=$r; TerminalReturn=$null; Growth=$null }
$reproducedBridgeStart = Get-BridgeValue $originalMethod
if ([math]::Abs([decimal]($reproducedBridgeStart-$initialWeightedValue)) -gt [decimal]'.000000001') {
    throw 'Bridge does not start at the refuted model value.'
}
$firmMethod = $originalMethod.Clone()
$firmMethod.Basis = 'Firm'
$firmValue = Get-BridgeValue $firmMethod
Write-Step 'Common starting basis step, FCFE to FCFF' $firmValue $initialWeightedValue

$morningstarMethod = $firmMethod.Clone()
$morningstarMethod.TerminalReturn = $r
$morningstarNeutralReturn = Get-BridgeValue $morningstarMethod
Write-Step 'Morningstar, terminal R becomes illustrative cost of capital' $morningstarNeutralReturn $firmValue

$phillipCurrent = $originalMethod.Clone()
$phillipCurrent.Growth = $phillipGrowth
$phillipGOnly = Get-BridgeValue $phillipCurrent
Write-Step 'Phillip Sep, only terminal g becomes 2.0%' $phillipGOnly $initialWeightedValue
$phillipOlder = $firmMethod.Clone()
$phillipOlder.EarlyRate=$phillipJuneWacc
$phillipOlder.LateRate=$phillipJuneWacc
$phillipOlder.TerminalRate=$phillipJuneWacc
$phillipOlderRate = Get-BridgeValue $phillipOlder
Write-Step 'Phillip Jun, substitute disclosed 7.9% WACC' $phillipOlderRate $firmValue
$phillipOlder.Growth=$phillipGrowth
$phillipOlderGrowth = Get-BridgeValue $phillipOlder
Write-Step 'Phillip Jun, terminal g becomes 2.0%' $phillipOlderGrowth $phillipOlderRate

$mesarosMethod = $firmMethod.Clone()
$mesarosMethod.EarlyRate=$mesarosEarlyWacc
$early = Get-BridgeValue $mesarosMethod
Write-Step 'Mesaros, discount P1-P5 at 10.66%' $early $firmValue
$mesarosMethod.TerminalRate=$mesarosTerminalWacc
$termRate = Get-BridgeValue $mesarosMethod
Write-Step 'Mesaros, use 8.42% terminal capitalization rate' $termRate $early
$mesarosMethod.TerminalReturn=$mesarosTerminalWacc
$termReturn = Get-BridgeValue $mesarosMethod
Write-Step 'Mesaros, terminal R becomes 8.42%' $termReturn $termRate
$mesarosMethod.Growth=$mesarosTerminalGrowth
$termGrowth = Get-BridgeValue $mesarosMethod
Write-Step 'Mesaros, terminal g becomes 4.47%' $termGrowth $termReturn

$fy26ModelGaap = $reportedFy26NineMonthEarnings+$q4NetIncome
$guidanceGaapMiddle = ([decimal]$publishedGaapEps[0]+$publishedGaapEps[1])/2
$guidanceAdjMiddle = ([decimal]$publishedAdjustedEps[0]+$publishedAdjustedEps[1])/2
$earningsAdjustments = ($guidanceAdjMiddle-$guidanceGaapMiddle)*$publishedFy26Shares
$modelFy26Multiple = $earningsMultiple*$fy26ModelGaap/$shares
Write-Step 'Moschovakis, replace DCF by 13x FY26 GAAP earnings' $modelFy26Multiple $initialWeightedValue
$adjustedMultiple = $earningsMultiple*($fy26ModelGaap+$earningsAdjustments)/$shares
Write-Step 'Moschovakis, add issuer-disclosed non-GAAP adjustment' $adjustedMultiple $modelFy26Multiple
$fiscalDenomMultiple = $earningsMultiple*($fy26ModelGaap+$earningsAdjustments)/$publishedFy26Shares
Write-Step 'Moschovakis, use issuer FY26 share convention' $fiscalDenomMultiple $adjustedMultiple
$guidanceMultiple = $earningsMultiple*$guidanceAdjMiddle
Write-Step 'Moschovakis, use issuer full-year guidance earnings dollars' $guidanceMultiple $fiscalDenomMultiple
'Moschovakis midpoint check: adjustments USD m {0:N4}, guidance midpoint {1:N4}, quoted lower endpoint multiple {2:N4}, actual midpoint multiple {3:N4}.' -f $earningsAdjustments,$guidanceAdjMiddle,($earningsMultiple*$publishedAdjustedEps[0]),$guidanceMultiple
