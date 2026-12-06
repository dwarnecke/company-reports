$ErrorActionPreference = 'Stop'

# MarketScreener projected income statements, retrieved 2026-11-30. USD millions.
# For each row, the order is revenue / net income.
$annual2027 = @(19590d, 3603d)
$annual2028 = @(23983d, 4670d)
$q4of2026 = @(4488d, 823d)
$q4of2027 = @(5616d, 1088d)
$q1to3of2028Revenue = @(4871d, 5859d, 6641d)
$q1to3of2028Income = @(921.9d, 1163d, 1367d)
$annual2026 = @(14717d, 2486d)
$consensusFY26NetCash = 799d
$annualInterestPaid = @(78.84d, 69.11d)
$q4InterestPaid2026 = 15.11d
$q4InterestPaid2027 = 17.82d
$q1to3of2028InterestPaid = @(14.8d, 14.8d, 14.8d)

# Published diagnostics. They are kept outside the corrected valuation inputs.
$swsKe = 0.0948d
$swsTerminalValue = 144700d
$swsFinalYearCash = 7800d
$swsEquity = 94900d
$swsEquityValuePerShare = 246.50d
$chargedKe = 0.095d
$chargedG = 0.035d
$chargedHorizon = 5
$chargedShares = 392.7d
$chargedMultiple = 30d
$chargedYield = 0.035d
$pedrumRate = 0.12d
$pedrumG = 0.03d
$pedrumShares = 392.7d
$pedrumSbc = 0.025d

# Import approved independent operating and debt formulas, stopping before the audit's reports.
$compareRoot = $PSScriptRoot
$auditCode = Get-Content -LiteralPath (Join-Path $compareRoot '04-refute-audit.ps1') -Raw
$reportMarker = $auditCode.IndexOf("'RECON | r")
$startMarker = $auditCode.IndexOf('$ErrorActionPreference')
if ($reportMarker -le $startMarker -or $startMarker -lt 0) { throw 'Unexpected refute audit layout.' }
$auditSetup = $auditCode.Substring($startMarker, $reportMarker - $startMarker).Replace('Join-Path $PSScriptRoot', 'Join-Path $compareRoot')
. ([scriptblock]::Create($auditSetup)) | Out-Null
if ((121d / (1.10d * 1.10d)) -ne 100d) { throw 'Decimal compounding check failed.' }

$correctedCases = foreach ($original in $scenarios) {
    $current = $original | Select-Object *
    if ($current.ID -eq 'B') { $current.UigEarn1 = 287.5d; $current.UigEarn2 = 287.5d }
    if ($current.ID -eq 'C') { $current.UigEarn1 = 0d; $current.UigEarn2 = 0d }
    $state = Rebuild-Case $current $requiredRate $loanFraction $false $requiredRate 2
    [pscustomobject]@{ Case=$current; Audit=$state }
}

function Measure-Convention($Configuration) {
    [decimal]$weightedValue = 0d
    foreach ($entry in $correctedCases) {
        $design = $entry.Case
        $rows = $entry.Audit.Forecast
        $discountFactor = 1d
        $pv = 0d
        $olderDebt = $notePrincipal
        $deltaSbcRate = $Configuration.Sbc - $sbcRatio
        for ($year = 1; $year -le $Configuration.Horizon; $year++) {
            $row = $rows[$year - 1]
            $flow = $row.OwnerCash - $deltaSbcRate*$row.Sales*(1d-$taxRate)
            if ($Configuration.Unlevered) {
                $flow += (Coupon-Charge $olderDebt $design.FundingRate $year)*(1d-$taxRate) - $row.Borrow
            }
            $discountFactor *= 1d + $Configuration.Discount
            $pv += $flow / $discountFactor
            $olderDebt = $row.Debt
        }
        $persist = $rows[$Configuration.Horizon - 1]
        $growth = $design.G
        if ($null -ne $Configuration.Growth) { $growth = $Configuration.Growth }
        $nextNopat = ($persist.EBIT - $deltaSbcRate*$persist.Sales)*(1d+$growth)*(1d-$taxRate)
        $nextInvestment = $growth/$requiredRate*$nextNopat
        $nextFlow = $nextNopat - $nextInvestment
        $equityBridge = $Configuration.Excess
        if ($Configuration.Unlevered) {
            $equityBridge -= $notePrincipal
        } else {
            $nextFlow -= (Coupon-Charge $persist.Debt $design.FundingRate ($Configuration.Horizon+1))*(1d-$taxRate)
            $nextFlow += $loanFraction*$nextInvestment
        }
        if ($Configuration.TerminalFromLastCash) {
            $nextFlow = $flow*(1d+$growth)
        }
        $terminal = $nextFlow/($Configuration.Discount-$growth)/$discountFactor
        $weightedValue += [Math]::Max(0d,($pv+$terminal+$equityBridge)/$Configuration.Shares)*$design.Probability
    }
    $weightedValue
}

function Write-Bridge([string]$Source,$Changes) {
    $settings = $baseline.Clone()
    $prior = Measure-Convention $settings
    "BRIDGE SOURCE | $Source"
    foreach ($change in $Changes) {
        $settings[$change.Field] = $change.Value
        $thisValue = Measure-Convention $settings
        'BRIDGE | {0} | effect {1:F6} | resulting {2:F6}' -f $change.Label,($thisValue-$prior),$thisValue
        $prior = $thisValue
    }
    $prior
}

$baseline = @{ Discount=$requiredRate; Growth=$null; Horizon=10; Unlevered=$false; Excess=$excessAtStart; Shares=$shares; Sbc=$sbcRatio; TerminalFromLastCash=$false }
$correctedTotal = Measure-Convention $baseline
$refuteTotal = 0d
foreach ($entry in $correctedCases) { $refuteTotal += $entry.Case.Probability*$entry.Audit.Value }
if ([Math]::Abs($correctedTotal-$refuteTotal) -gt 0.000001d) { throw 'Diagnostic baseline departs from the audited valuation.' }
'BASE | weighted audited DCF {0:F6} | held shares {1:F6}' -f $correctedTotal,$shares

$q4of2028 = @(
    ($annual2028[0]-(Add-Decimal $q1to3of2028Revenue)),
    ($annual2028[1]-(Add-Decimal $q1to3of2028Income))
)
$outside = @()
for ($i=0; $i -lt 2; $i++) {
    $annualOne = $annual2027[$i] + ($q4of2026[$i]-$q4of2027[$i])/3d
    $annualTwo = $annual2028[$i] + ($q4of2027[$i]-$q4of2028[$i])/3d
    $outside += ,@($annualOne,$annualTwo)
}
'Q4 2028 CONSENSUS RESIDUAL | revenue {0:F1} | NI {1:F1}' -f $q4of2028[0],$q4of2028[1]
'FY26 SOURCE NONADDITIVITY | sales {0:F1} | income {1:F1}' -f ($annual2026[0]-$nine26[0]-$q4of2026[0]),($annual2026[1]-$nine26[2]-$q4of2026[1])
$q4InterestPaid2028 = $annualInterestPaid[1] - (Add-Decimal $q1to3of2028InterestPaid)
$interestOnRunDates = @(
    ($annualInterestPaid[0] + ($q4InterestPaid2026 - $q4InterestPaid2027) / 3d),
    ($annualInterestPaid[1] + ($q4InterestPaid2027 - $q4InterestPaid2028) / 3d)
)
$periodOneWeightedIncome = 0d
$periodOneWeightedCash = 0d
for ($i=0; $i -lt 2; $i++) {
    $mostLikely = $correctedCases[0].Audit.Forecast[$i]
    $weightedRevenue = 0d
    $weightedIncome = 0d
    foreach ($entry in $correctedCases) {
        $weightedRevenue += $entry.Case.Probability*$entry.Audit.Forecast[$i].Sales
        $weightedIncome += $entry.Case.Probability*$entry.Audit.Forecast[$i].NI
        if ($i -eq 0) {
            $periodOneWeightedIncome += $entry.Case.Probability*$entry.Audit.Forecast[$i].NI
            $periodOneWeightedCash += $entry.Case.Probability*$entry.Audit.Forecast[$i].OwnerCash
        }
    }
    # D has no projected operating income or sales in the recovery model. Keep the going-concern denominator explicit.
    $goingConcernWeight = 1d - $probabilityD
    $period = $i+1
    $cRevenue = $outside[0][$i]
    $cIncome = $outside[1][$i]
    $scale = ($cRevenue-$mostLikely.Sales)*($mostLikely.NI/$mostLikely.Sales)
    $netGap = $cIncome-$mostLikely.NI
    'P{0} | CONSENSUS {1:F6}, {2:F6}, {3:F6} | MODEL P-W {4:F6}, {5:F6}, {6:F6} | MODEL conditional {7:F6}, {8:F6}, {9:F6}' -f $period,$cRevenue,$cIncome,($cIncome/$shares),$weightedRevenue,$weightedIncome,($weightedIncome/$shares),($weightedRevenue/$goingConcernWeight),($weightedIncome/$goingConcernWeight),($weightedIncome/$goingConcernWeight/$shares)
    'P{0} | A {1:F6}, {2:F6}, {3:F6} | NI gap {4:F6} | SCALE {5:F6} | UNALLOCATED BASIS PLUS MARGIN {6:F6}' -f $period,$mostLikely.Sales,$mostLikely.NI,($mostLikely.NI/$shares),$netGap,$scale,($netGap-$scale)
    'P{0} | vendor interest field {1:F6} | A gross modeled interest charge {2:F6}' -f $period,$interestOnRunDates[$i],($mostLikely.EBIT - ($mostLikely.NI - $taxCredits[$i])/(1d-$taxRate))
}

$cashDebtAtFY26 = $reportedLiquid - $uigCash + $fourthQuarterFcf - $notePrincipal - $dividendPayable
'FY26 CASH BRIDGE | from issuer midpoint net cash {0:F3} | forecast net cash {1:F3} | unreconciled difference {2:F3}' -f $cashDebtAtFY26,$consensusFY26NetCash,($consensusFY26NetCash-$cashDebtAtFY26)

# Published year-10 cash and terminal value imply g by the reported Gordon calculation.
$swsImpliedGrowth = ($swsTerminalValue*$swsKe-$swsFinalYearCash)/($swsTerminalValue+$swsFinalYearCash)
$swsImpliedShares = $swsEquity/$swsEquityValuePerShare
'SWS DIAGNOSTICS | implied g {0:P6} | implied shares {1:F6}' -f $swsImpliedGrowth,$swsImpliedShares
$swsOutput = @(Write-Bridge 'Simply Wall St' @(
    @{Field='Discount'; Value=$swsKe; Label='Cost of equity'},
    @{Field='Growth'; Value=$swsImpliedGrowth; Label='Implied terminal growth'},
    @{Field='TerminalFromLastCash'; Value=$true; Label='Grow the last explicit owner cash flow into the terminal year'},
    @{Field='Excess'; Value=0d; Label='Remove separate excess asset add'},
    @{Field='Shares'; Value=$swsImpliedShares; Label='Implied reported share basis'}
))
$swsOutput | Select-Object -SkipLast 1
$chargedOutput = @(Write-Bridge 'Charged Alpha equity DCF' @(
    @{Field='Discount'; Value=$chargedKe; Label='Cost of equity'},
    @{Field='Horizon'; Value=$chargedHorizon; Label='Five explicit periods'},
    @{Field='Growth'; Value=$chargedG; Label='Terminal growth'},
    @{Field='TerminalFromLastCash'; Value=$true; Label='Grow the last explicit owner cash flow into the terminal year'},
    @{Field='Excess'; Value=0d; Label='Remove separate excess asset add'},
    @{Field='Shares'; Value=$chargedShares; Label='Diluted share rounding'}
))
$chargedOutput | Select-Object -SkipLast 1
$earningsRoute = $periodOneWeightedIncome*$chargedMultiple/$chargedShares
$yieldRoute = $periodOneWeightedCash/$chargedYield/$chargedShares
$composite = ($earningsRoute + $yieldRoute + $chargedOutput[-1])/3d
'CHARGED EARNINGS ROUTE | with P1 income {0:F6} | effect {1:F6} | resulting {2:F6}' -f $periodOneWeightedIncome,($earningsRoute-$correctedTotal),$earningsRoute
'CHARGED YIELD ROUTE | with P1 cash {0:F6} | effect {1:F6} | resulting {2:F6}' -f $periodOneWeightedCash,($yieldRoute-$correctedTotal),$yieldRoute
'CHARGED COMPOSITE | effect {0:F6} | resulting {1:F6}' -f ($composite-$correctedTotal),$composite
$pedrumOutput = @(Write-Bridge 'Pedrum Shokouhi forward DCF' @(
    @{Field='Unlevered'; Value=$true; Label='Before financing cash flow and opening funded debt deduction'},
    @{Field='Discount'; Value=$pedrumRate; Label='Discount rate'},
    @{Field='Growth'; Value=$pedrumG; Label='Long-run growth'},
    @{Field='Sbc'; Value=$pedrumSbc; Label='Replacement stock cost convention, net of model tax'},
    @{Field='TerminalFromLastCash'; Value=$true; Label='Grow the last explicit owner cash flow into the terminal year'},
    @{Field='Shares'; Value=$pedrumShares; Label='Diluted share rounding'}
))
$pedrumOutput | Select-Object -SkipLast 1
