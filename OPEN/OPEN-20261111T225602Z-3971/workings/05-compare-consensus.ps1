# Opendoor Technologies Inc. (OPEN) compare-stage calculations
# Financial statement amounts are USD millions except per-share amounts.
# Valuation date: 2026-11-11. Period 1 ends 2027-11-11; Period 2 ends 2028-11-11.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function CDec([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

# Load the independently recomputed model and the refute-stage cash-tax correction.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

Write-Output 'Arithmetic test'
$test = (CDec '2') + (CDec '3')
Write-Output ("2 + 3 = {0}; expected 5; pass={1}" -f $test, ($test -eq (CDec '5')))

# Outside consensus inputs, retrieved 2026-11-11 from QDD Research's OPEN page.
# Revenue is USD millions. EPS is the page's annual mean estimate; the page does
# not state a forecast share count, so net income is re-based to this run's shares.
$consensus = [ordered]@{
    FY2026 = [pscustomobject]@{ Revenue=(CDec '3770'); EPS=(CDec '-0.62') }
    FY2027 = [pscustomobject]@{ Revenue=(CDec '7243'); EPS=(CDec '-0.39') }
    FY2028 = [pscustomobject]@{ Revenue=(CDec '9172'); EPS=(CDec '-0.39') }
}

# Calendar-day alignment. P1 = 50 days of FY2026 + 315 days of FY2027.
# P2 = 50 days of FY2027 + 316 days of leap-year FY2028.
$p1Fy2026Days = CDec '50'
$p1Fy2027Days = CDec '315'
$p1TotalDays = CDec '365'
$p2Fy2027Days = CDec '50'
$p2Fy2028Days = CDec '316'
$p2TotalDays = CDec '366'

$consensusP1Revenue = ($consensus.FY2026.Revenue*$p1Fy2026Days + $consensus.FY2027.Revenue*$p1Fy2027Days)/$p1TotalDays
$consensusP1Eps = ($consensus.FY2026.EPS*$p1Fy2026Days + $consensus.FY2027.EPS*$p1Fy2027Days)/$p1TotalDays
$consensusP1NetIncome = $consensusP1Eps*$dilutedShares
$consensusP2Revenue = ($consensus.FY2027.Revenue*$p2Fy2027Days + $consensus.FY2028.Revenue*$p2Fy2028Days)/$p2TotalDays
$consensusP2Eps = ($consensus.FY2027.EPS*$p2Fy2027Days + $consensus.FY2028.EPS*$p2Fy2028Days)/$p2TotalDays
$consensusP2NetIncome = $consensusP2Eps*$dilutedShares

Write-Output ''
Write-Output 'Calendar rebase of outside consensus'
Write-Output 'Period | Revenue | EPS | Net income on 961.776919m shares'
Write-Output ("P1 | {0:N9} | {1:N12} | {2:N9}" -f $consensusP1Revenue,$consensusP1Eps,$consensusP1NetIncome)
Write-Output ("P2 | {0:N9} | {1:N12} | {2:N9}" -f $consensusP2Revenue,$consensusP2Eps,$consensusP2NetIncome)

# Probability-weighted model and highest-probability outcome D. The refute-stage
# correction adds the remaining 51/92 of the $1m Q4 cash-tax estimate to P1.
function Get-ModelPeriod([int]$PeriodIndex) {
    [decimal]$revenue = 0
    [decimal]$netIncome = 0
    foreach ($scenario in $scenarios) {
        $row = $auditBase[$scenario.ID].Rows[$PeriodIndex]
        $revenue += $scenario.Probability*$row.Revenue
        $scenarioNetIncome = $row.NetIncome
        if ($PeriodIndex -eq 0) { $scenarioNetIncome -= $omittedFutureQ4Tax }
        $netIncome += $scenario.Probability*$scenarioNetIncome
    }
    return [pscustomobject]@{Revenue=$revenue;NetIncome=$netIncome;EPS=$netIncome/$dilutedShares}
}

$modelP1 = Get-ModelPeriod 0
$modelP2 = Get-ModelPeriod 1
$dP1Row = $auditBase['D'].Rows[0]
$dP2Row = $auditBase['D'].Rows[1]
$dP1 = [pscustomobject]@{Revenue=$dP1Row.Revenue;NetIncome=($dP1Row.NetIncome-$omittedFutureQ4Tax);EPS=($dP1Row.NetIncome-$omittedFutureQ4Tax)/$dilutedShares}
$dP2 = [pscustomobject]@{Revenue=$dP2Row.Revenue;NetIncome=$dP2Row.NetIncome;EPS=$dP2Row.NetIncome/$dilutedShares}

Write-Output ''
Write-Output 'Model comparison series'
Write-Output 'Period | Series | Revenue | Net income | EPS'
foreach ($row in @(
    [pscustomobject]@{Period='P1';Series='Outside consensus';Revenue=$consensusP1Revenue;NetIncome=$consensusP1NetIncome;EPS=$consensusP1Eps},
    [pscustomobject]@{Period='P1';Series='Probability-weighted model';Revenue=$modelP1.Revenue;NetIncome=$modelP1.NetIncome;EPS=$modelP1.EPS},
    [pscustomobject]@{Period='P1';Series='D Marginal Survivor';Revenue=$dP1.Revenue;NetIncome=$dP1.NetIncome;EPS=$dP1.EPS},
    [pscustomobject]@{Period='P2';Series='Outside consensus';Revenue=$consensusP2Revenue;NetIncome=$consensusP2NetIncome;EPS=$consensusP2Eps},
    [pscustomobject]@{Period='P2';Series='Probability-weighted model';Revenue=$modelP2.Revenue;NetIncome=$modelP2.NetIncome;EPS=$modelP2.EPS},
    [pscustomobject]@{Period='P2';Series='D Marginal Survivor';Revenue=$dP2.Revenue;NetIncome=$dP2.NetIncome;EPS=$dP2.EPS}
)) {
    Write-Output ("{0} | {1} | {2:N9} | {3:N9} | {4:N12}" -f $row.Period,$row.Series,$row.Revenue,$row.NetIncome,$row.EPS)
}

# Gap decomposition. Positive gap means consensus is less loss-making than D.
# Basis uses the latest reported quarter's $8m other income, annualized to $32m.
# This is a diagnostic estimate because the aggregator does not publish its basis.
$basisOtherIncome = (CDec '8')*(CDec '4')
function Get-Gap($ConsensusRevenue,$ConsensusNetIncome,$Model) {
    [decimal]$gap = $ConsensusNetIncome-$Model.NetIncome
    [decimal]$netMargin = $Model.NetIncome/$Model.Revenue
    [decimal]$scale = ($ConsensusRevenue-$Model.Revenue)*$netMargin
    [decimal]$margin = $gap-$basisOtherIncome-$scale
    return [pscustomobject]@{Gap=$gap;Basis=$basisOtherIncome;Scale=$scale;Margin=$margin;ModelNetMargin=$netMargin;Check=($basisOtherIncome+$scale+$margin-$gap)}
}
$gapP1 = Get-Gap $consensusP1Revenue $consensusP1NetIncome $dP1
$gapP2 = Get-Gap $consensusP2Revenue $consensusP2NetIncome $dP2

Write-Output ''
Write-Output 'Consensus less D net-income gap decomposition'
Write-Output 'Period | Gap | Basis | Scale | Margin | D net margin | add-up error'
Write-Output ("P1 | {0:N9} | {1:N9} | {2:N9} | {3:N9} | {4:P9} | {5:N12}" -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,$gapP1.ModelNetMargin,$gapP1.Check)
Write-Output ("P2 | {0:N9} | {1:N9} | {2:N9} | {3:N9} | {4:P9} | {5:N12}" -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,$gapP2.ModelNetMargin,$gapP2.Check)

# Share-count diagnostics. QDD displays 971m. Simply Wall St's generic method
# divides by shares on issue, represented here by the filing cover count.
$qddShares = CDec '971'
$coverShares = CDec '930.238919'
Write-Output ''
Write-Output 'Share-count diagnostics on refute-corrected equity values'
Write-Output 'ID | corrected/share | on 971m | effect | on 930.238919m | effect'
[decimal]$qddWeighted = 0
[decimal]$coverWeighted = 0
foreach ($scenario in $scenarios) {
    [decimal]$equityValue = $taxCorrected[$scenario.ID].PerShare*$dilutedShares
    [decimal]$onQdd = $equityValue/$qddShares
    [decimal]$onCover = $equityValue/$coverShares
    $qddWeighted += $scenario.Probability*$onQdd
    $coverWeighted += $scenario.Probability*$onCover
    Write-Output ("{0} | {1:N12} | {2:N12} | {3:N12} | {4:N12} | {5:N12}" -f $scenario.ID,$taxCorrected[$scenario.ID].PerShare,$onQdd,($onQdd-$taxCorrected[$scenario.ID].PerShare),$onCover,($onCover-$taxCorrected[$scenario.ID].PerShare))
}
Write-Output ("Weighted | {0:N12} | {1:N12} | {2:N12} | {3:N12} | {4:N12}" -f $taxCorrectedWeighted,$qddWeighted,($qddWeighted-$taxCorrectedWeighted),$coverWeighted,($coverWeighted-$taxCorrectedWeighted))

# Management's Q3 2026 illustrative adjusted-net-income break-even framework.
# Both cases use $9bn annual revenue. The presentation labels these steady-state
# paired assumptions, not guidance, and says ANI break-even is not GAAP break-even.
$managementFrameworkRevenue = CDec '9000'
$managementCases = @(
    [pscustomobject]@{Name='Case A';ContributionMargin=(CDec '0.05');AdjustedOpexMargin=(CDec '0.03');NetInterestMargin=(CDec '0.02')},
    [pscustomobject]@{Name='Case B';ContributionMargin=(CDec '0.07');AdjustedOpexMargin=(CDec '0.04');NetInterestMargin=(CDec '0.03')}
)
Write-Output ''
Write-Output 'Management illustrative ANI break-even framework reproduction'
Write-Output 'Case | Revenue | Contribution | Adjusted opex | Adjusted EBITDA | Net interest and other | Adjusted net income'
foreach ($case in $managementCases) {
    [decimal]$contribution = $managementFrameworkRevenue*$case.ContributionMargin
    [decimal]$adjustedOpex = $managementFrameworkRevenue*$case.AdjustedOpexMargin
    [decimal]$adjustedEbitda = $contribution-$adjustedOpex
    [decimal]$netInterestAndOther = $managementFrameworkRevenue*$case.NetInterestMargin
    [decimal]$adjustedNetIncome = $adjustedEbitda-$netInterestAndOther
    Write-Output ("{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3}" -f $case.Name,$managementFrameworkRevenue,$contribution,$adjustedOpex,$adjustedEbitda,$netInterestAndOther,$adjustedNetIncome)
}

Write-Output ''
Write-Output 'Final checks'
$probabilityTotal = ($scenarios | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
Write-Output ("Probability sum={0}; pass={1}" -f $probabilityTotal, ($probabilityTotal -eq (CDec '1')))
Write-Output ("Refute corrected weighted value={0:N12}; expected 0.435071301501; pass={1}" -f $taxCorrectedWeighted, ([math]::Abs($taxCorrectedWeighted-(CDec '0.435071301501')) -lt (CDec '0.000000000001')))
