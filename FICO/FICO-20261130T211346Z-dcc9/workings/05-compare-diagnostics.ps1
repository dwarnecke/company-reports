$ErrorActionPreference = 'Stop'

# Outside estimates are diagnostic inputs only. Amounts in USD millions.
# MarketScreener, Projected Income Statement, annual and quarterly tables.
$annualConsensus = @(
    @{Year=2027; Revenue=2590d; NI=828.7d}
    @{Year=2028; Revenue=2758d; NI=947d}
    @{Year=2029; Revenue=2827d; NI=977.4d}
)
$decemberConsensus = @(
    @{Year=2027; Revenue=609.6d; NI=177.5d}
    @{Year=2028; Revenue=636.2d; NI=194.9d}
    # TradeOnPurpose, estimated Q1 FY2029 revenue. Same-panel net income is unavailable.
    @{Year=2029; Revenue=638.62d; NI=$null}
)
$stubFraction = 2d/3d
# Simply Wall St published cost of equity, FactorsToday central enterprise conventions.
$simplyRate = 0.0946d
$factorsRate = 0.10d
$factorsHorizon = 3
$factorsMultiple = 19d
$factorsNetClaims = 5040d + 90d
# Diagnostic bracket, Morningstar's published generic methodology, not a FICO estimate.
$fadeWindows = @(5,10)
$basicShareDiagnostic = 21.380929d

$test = 121d
foreach ($step in 1..2) { $test /= 1.1d }
if ($test -ne 100d) { throw 'Known decimal calculation failed.' }

# Load the corrected model and its assertions. Its output stays outside this diagnostic.
$refutePath = Join-Path $PSScriptRoot '04-refute-dcf.ps1'
$refuteOutput = @(. $refutePath)
$official = @{}
foreach ($case in @('A','B','C')) {
    $official[$case] = Measure-Outcome $case $r $correctedOpening
}
$officialRecovery = (Measure-Recovery $r).Value
$baselineValue = $odds.D * $officialRecovery
foreach ($case in @('A','B','C')) { $baselineValue += $odds[$case] * $official[$case].Value }
Assert-Close $baselineValue $weighted 'Refute weighted model'

# Proxy the missing FY29 first-quarter net income using the previous year's
# share of the annual estimate. Do not infer a GAAP numerator from adjusted EPS.
$decemberConsensus[2].NI = $annualConsensus[2].NI *
    ($decemberConsensus[1].NI/$annualConsensus[1].NI)
foreach ($j in 0..1) {
    $annual = $annualConsensus[$j]
    $quarterOut = $decemberConsensus[$j]
    $quarterIn = $decemberConsensus[$j+1]
    $period = $j+1
    $estimateRevenue = $annual.Revenue + $stubFraction*($quarterIn.Revenue-$quarterOut.Revenue)
    $estimateIncome = $annual.NI + $stubFraction*($quarterIn.NI-$quarterOut.NI)
    $weightedRevenue = 0d
    $weightedIncome = 0d
    foreach ($case in @('A','B','C')) {
        $weightedRevenue += $odds[$case]*$official[$case].Schedule[$j].Revenue
        $weightedIncome += $odds[$case]*$official[$case].Schedule[$j].NI
    }
    $solventProbability = 1d-$odds.D
    $caseA = $official.A.Schedule[$j]
    $gap = $estimateIncome-$caseA.NI
    $scale = ($estimateRevenue-$caseA.Revenue)*($caseA.NI/$caseA.Revenue)
    $unallocated = $gap-$scale
    Assert-Close ($scale+$unallocated) $gap "Period $period gap"
    $end = $asOf.AddYears($period).ToString('yyyy-MM-dd')
    [pscustomobject]@{
        Period=$period; End=$end; ConsensusRevenue=$estimateRevenue; ConsensusNI=$estimateIncome
        ConsensusEPS=$estimateIncome/$shares; IncomingStubRevenue=$quarterIn.Revenue
        IncomingStubNI=$quarterIn.NI; CaseARevenue=$caseA.Revenue; CaseANI=$caseA.NI
        CaseAEPS=$caseA.NI/$shares; GoingConcernRevenueContribution=$weightedRevenue
        GoingConcernNIContribution=$weightedIncome; GoingConcernEPSContribution=$weightedIncome/$shares
        ConditionalRevenue=$weightedRevenue/$solventProbability
        ConditionalNI=$weightedIncome/$solventProbability
        ConditionalEPS=$weightedIncome/($solventProbability*$shares)
        IncomeGap=$gap; Scale=$scale; UnallocatedBasisAndMargin=$unallocated
    } | Format-List
}

function Measure-Bridge {
    param([decimal]$Rate, [int]$Horizon=10,
        [ValidateSet('Owner','BeforePrincipal','ReportedFCFProxy','Enterprise')][string]$Basis='Owner',
        [decimal]$ExitMultiple=0d, [int]$Fade=0, [decimal]$ShareDenominator=$shares,
        [decimal]$EnterpriseNetClaims=($faceDebt-$correctedOpening.Excess))

    $score = $odds.D*$officialRecovery
    foreach ($case in @('A','B','C')) {
        $original = $official[$case]
        $ending = $original.Schedule[$Horizon-1]
        $g = $original.g
        $newReturn = $original.Return
        $discount = 1d
        $total = 0d
        foreach ($row in $original.Schedule[0..($Horizon-1)]) {
            $cash = $row.FCFE
            switch ($Basis) {
                'BeforePrincipal' { $cash -= $row.Borrowing }
                'ReportedFCFProxy' { $cash += $row.SBC-$row.Borrowing }
                'Enterprise' { $cash += $row.Interest*(1d-$tax)-$row.Borrowing }
            }
            $discount *= 1d+$Rate
            $total += $cash/$discount
        }
        if ($ExitMultiple -gt 0d) {
            if ($Basis -ne 'Enterprise') { throw 'Enterprise multiple requires enterprise flows.' }
            $terminal = $ExitMultiple*($ending.EBIT+$ending.DA)
        } else {
            $nopat = $ending.EBIT*(1d-$tax)
            $interest = $ending.Debt*$policy[$case].Interest[$Horizon-1]*(1d-$tax)
            $terminalInvestment = $nopat*(1d+$g)*$g/$newReturn
            $borrow = [Math]::Min($correctedOpening.L*$terminalInvestment,$ending.Debt*$g)
            $sbc = $ending.SBC*(1d+$g)
            if ($Fade -gt 0) {
                if ($Basis -ne 'Enterprise') { throw 'The fade example uses enterprise flows.' }
                foreach ($k in 1..$Fade) {
                    $nopat *= 1d+$g
                    $fadeReturn = $newReturn+($Rate-$newReturn)*($k-1d)/$Fade
                    $discount *= 1d+$Rate
                    $total += ($nopat-$nopat*$g/$fadeReturn)/$discount
                }
                $terminalInvestment = $nopat*(1d+$g)*$g/$Rate
            }
            $firstTerminalCash = $nopat*(1d+$g)-$terminalInvestment
            switch ($Basis) {
                'Owner' { $firstTerminalCash += $borrow-$interest }
                'BeforePrincipal' { $firstTerminalCash -= $interest }
                'ReportedFCFProxy' { $firstTerminalCash += $sbc-$interest }
            }
            $terminal = $firstTerminalCash/($Rate-$g)
        }
        $equity = $total+$terminal/$discount
        if ($Basis -eq 'Enterprise') { $equity -= $EnterpriseNetClaims }
        else { $equity += $correctedOpening.Excess }
        $score += $odds[$case]*[Math]::Max(0d,$equity/$ShareDenominator)
    }
    return $score
}

function Show-BridgeStep {
    param([string]$Method,[string]$Step,[decimal]$From,[decimal]$To)
    [pscustomobject]@{Method=$Method; Step=$Step; Prior=$From; Value=$To; Effect=$To-$From}
}

$reproduced = Measure-Bridge $r
Assert-Close $reproduced $baselineValue 'Bridge starting value'
$simply1 = Measure-Bridge $simplyRate
$simply2 = Measure-Bridge $simplyRate -Basis BeforePrincipal
$simply3 = Measure-Bridge $simplyRate -Basis ReportedFCFProxy
Show-BridgeStep 'Simply Wall St' 'Cost of equity only' $baselineValue $simply1
Show-BridgeStep 'Simply Wall St' 'Cash before net principal' $simply1 $simply2
Show-BridgeStep 'Simply Wall St' 'SBC addback on historical cash-flow convention' $simply2 $simply3

$enterprise = Measure-Bridge $r -Basis Enterprise
Show-BridgeStep 'Morningstar' 'Enterprise cash flow, repeat starting rate' $baselineValue $enterprise
foreach ($n in $fadeWindows) {
    $fadeValue = Measure-Bridge $r -Basis Enterprise -Fade $n
    Show-BridgeStep 'Morningstar' "Illustrative Stage II of $n years" $enterprise $fadeValue
}

$factors2 = Measure-Bridge $factorsRate -Basis Enterprise
$factors3 = Measure-Bridge $factorsRate -Basis Enterprise -Horizon $factorsHorizon
$factors4 = Measure-Bridge $factorsRate -Basis Enterprise -Horizon $factorsHorizon -ExitMultiple $factorsMultiple
$factors5 = Measure-Bridge $factorsRate -Basis Enterprise -Horizon $factorsHorizon `
    -ExitMultiple $factorsMultiple -EnterpriseNetClaims $factorsNetClaims
Show-BridgeStep 'FactorsToday' 'Enterprise cash flow, repeat starting rate' $baselineValue $enterprise
Show-BridgeStep 'FactorsToday' 'Central 10 percent enterprise discount rate' $enterprise $factors2
Show-BridgeStep 'FactorsToday' 'Three annual periods; retain perpetuity for this step' $factors2 $factors3
Show-BridgeStep 'FactorsToday' 'Central 19x terminal EBITDA' $factors3 $factors4
Show-BridgeStep 'FactorsToday' 'Published net claims convention' $factors4 $factors5

$basicOnly = Measure-Bridge $r -ShareDenominator $basicShareDiagnostic
Show-BridgeStep 'Share-count check' 'Use filed basic shares only' $baselineValue $basicOnly
