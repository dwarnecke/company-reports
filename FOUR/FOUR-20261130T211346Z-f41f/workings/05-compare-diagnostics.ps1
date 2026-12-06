$ErrorActionPreference = 'Stop'

# Figures in USD millions. These outside inputs are used only in this script.
$consensus = @{
    # MarketScreener Annual and Quarterly Projected Income Statement, retrieved 2026-11-30.
    SalesAnnual=@(5037d,5513d,6025d); IncomeAnnual=@(106.7d,164.7d,206.1d)
    SalesQ4=@(1300d,1446d); IncomeQ4=@(29.91d,55.74d)
    Sales28FirstThree=@(1342d,1526d,1577d); Income28FirstThree=@(14.8d,43.63d,71.47d)
    # Shift4 Q3 2026 Form 10-Q, statutory income statement (post preferred dividends).
    Filed26NineMonthsSales=3735d; Filed26NineMonthsCommon=28d
    # MarketScreener 2026–28 averaged EBIT and December-quarter inputs.
    EbitAnnual=@(409.8d,534.5d,607d); EbitQ4=@(121.7d,156.8d); Ebit28FirstThree=@(98.48d,139.6d,168.6d)
}
$outside = @{
    # MCH Analysis, DCF and assumption register (October basis, November re-run).
    Discount=.09d; LastYear=5; FinalFlowMultiple=8d; NetDebt=4110d; GrossCapex=.04d
    GordonGrowth=.025d; Shares=96d
}
$slate = @{ Discount=.085d; GordonGrowth=.025d; Shares=75d }
$vantageShares = 74.943944d

# Reuse the audited model functions and printed annual flows without changing the audit file.
$audit = . "$PSScriptRoot\04-refute-rebuild.ps1"
$annual = @{}
$baseValues = @{}
foreach ($line in $audit) {
    $fields = $line -split '\|'
    if ($fields[0] -eq 'YEAR') {
        $annual["$($fields[1])-$($fields[2])"] = [pscustomobject]@{
            NetRevenue=[decimal]$fields[3]; Revenue=[decimal]$fields[4]; Ebit=[decimal]$fields[5]
            Common=[decimal]$fields[6]; DA=[decimal]$fields[7]; Capex=[decimal]$fields[8]; WC=[decimal]$fields[9]
            Other=[decimal]$fields[10]; Borrowing=[decimal]$fields[11]; Owner=[decimal]$fields[12]; Debt=[decimal]$fields[16]
        }
    }
    if ($fields[0] -eq 'STAGE' -and $fields[1] -eq '4') { $baseValues[$fields[2]] = [decimal]$fields[3] }
}

function Rebase-December([decimal]$fiscal, [decimal]$lastQ4, [decimal]$currentQ4) {
    return $fiscal + ($lastQ4-$currentQ4)/3d
}
function Fourth-Quarter([decimal]$fiscal, [decimal[]]$firstThree) {
    foreach ($quarter in $firstThree) { $fiscal -= $quarter }
    return $fiscal
}
Assert-Tie (Rebase-December 120d 21d 30d) 117d 'December rebasing check'

$lastSales = Fourth-Quarter $consensus.SalesAnnual[2] $consensus.Sales28FirstThree
$lastIncome = Fourth-Quarter $consensus.IncomeAnnual[2] $consensus.Income28FirstThree
$lastEbit = Fourth-Quarter $consensus.EbitAnnual[2] $consensus.Ebit28FirstThree
Print-Row @('Q4 2028 residuals',$lastSales,$lastIncome,$lastEbit)
$firstSales = @($consensus.SalesQ4[0],$consensus.SalesQ4[1],$lastSales)
$firstIncome = @($consensus.IncomeQ4[0],$consensus.IncomeQ4[1],$lastIncome)
$firstEbit = @($consensus.EbitQ4[0],$consensus.EbitQ4[1],$lastEbit)
for ($period=1;$period -le 2;$period++) {
    $streetSales = Rebase-December $consensus.SalesAnnual[$period] $firstSales[$period-1] $firstSales[$period]
    $streetIncome = Rebase-December $consensus.IncomeAnnual[$period] $firstIncome[$period-1] $firstIncome[$period]
    $streetEbit = Rebase-December $consensus.EbitAnnual[$period] $firstEbit[$period-1] $firstEbit[$period]
    $a = $annual["A-$period"]
    $weightedSales = 0d
    $weightedIncome = 0d
    $survivalProbability = 0d
    foreach ($case in $caseList) {
        $year = $annual["$($case.ID)-$period"]
        $weight = [decimal]$case.P
        $weightedSales += $year.Revenue*$weight
        $weightedIncome += $year.Common*$weight
        $survivalProbability += $weight
    }
    Print-Row @('CONSENSUS',$period,$streetSales,$streetIncome,($streetIncome/$shares),$streetEbit)
    Print-Row @('A',$period,$a.Revenue,$a.Common,($a.Common/$shares),$a.Ebit)
    Print-Row @('WEIGHTED',$period,$weightedSales,$weightedIncome,($weightedIncome/$shares))
    Print-Row @('SURVIVORS',$period,($weightedSales/$survivalProbability),($weightedIncome/$survivalProbability),
        ($weightedIncome/$survivalProbability/$shares))
    $gap = $streetIncome-$a.Common
    $scale = ($streetSales-$a.Revenue)*$a.Common/$a.Revenue
    $residual = $gap-$scale
    Assert-Tie ($gap-$scale-$residual) 0d 'Consensus gap components'
    Print-Row @('GAP',$period,$gap,$scale,$residual,($streetSales-$a.Revenue),($a.Common/$a.Revenue))
}
$impliedFY26Q4 = $consensus.IncomeAnnual[0]-$consensus.Filed26NineMonthsCommon
$impliedSalesQ4 = $consensus.SalesAnnual[0]-$consensus.Filed26NineMonthsSales
Print-Row @('2026 CHECK',$impliedFY26Q4,$impliedSalesQ4,(($impliedFY26Q4-$firstIncome[0])/3d),
    (($impliedSalesQ4-$firstSales[0])/3d))

function Terminal-FromAudit($case, $lastYear, $reference, [decimal]$discount, [decimal]$growth, [decimal]$returnOnCapital) {
    $current = $lastYear.Ebit*(1d+$growth)
    $terminalSbc = $lastYear.NetRevenue*(Expand-Values $case.SBC)[-1]
    $lenderEbitda = ($lastYear.Ebit+$lastYear.DA+$terminalSbc)*(1d+$growth)
    $minority = $budget.MinorityAnnual*(1d+9d*[decimal]$case.NCI)*(1d+$growth)
    $balance = $lastYear.Debt
    $oldBasis = $reference.ResidualLegacy
    $factor = 1d
    $scale = 1d
    $pv = 0d
    for ($period=0;$period -lt $budget.TerminalYears;$period++) {
        $factor *= 1d+$discount
        $legacy = [Math]::Min($oldBasis,[Math]::Max(0d,$reference.TerminalLegacy-$budget.LegacyAmortStep*$period))
        $oldBasis -= $legacy
        $ebit = $current*$scale
        $taxBasis = $legacy*$budget.OldTaxBasisPenalty
        $nopat = $ebit-[Math]::Max(0d,($ebit+$taxBasis)*$budget.CashTax)
        $investment = $growth/$returnOnCapital*$nopat
        $borrowing = Incremental-Debt $investment ($lenderEbitda*$scale) $balance ([decimal]$case.Ceiling) $false
        $interest = $balance*[decimal]$case.K
        $tax = [Math]::Max(0d,($ebit+$taxBasis-$interest)*$budget.CashTax)
        $flow = $ebit-$interest-$tax-$minority*$scale-$investment+$borrowing
        $pv += $flow/$factor
        $balance += $borrowing
        $scale *= 1d+$growth
    }
    return $pv
}
function Present-OwnerFlows([string]$id, [decimal]$discount, [decimal]$terminal) {
    $factor = 1d
    $pv = 0d
    for ($i=1;$i -le 10;$i++) {
        $factor *= 1d+$discount
        $pv += $annual["$id-$i"].Owner/$factor
    }
    return $pv+$terminal/$factor
}

# Unlevered cash flow uses the same operating assets and modeled cash-tax assumptions.
# Capital claims are taken once when converting enterprise cash flow to a common value.
$bridgeWeights = [ordered]@{
    Base=0d; Rate=0d; Horizon=0d; Exit=0d; Enterprise=0d; Capex=0d; Other=0d; Debt=0d; Shares=0d; Gordon=0d
    SlateRate=0d; SlateR=0d; SlateGrowth=0d; SlateShares=0d; VantageShares=0d
}
foreach ($case in $caseList) {
    $reference = Calculate-Scenario $case $r $false $false 4 $false
    Assert-Tie $reference.Value $baseValues[$case.ID] 'Refute starting value'
    $last = $annual["$($case.ID)-10"]
    $atBase = Terminal-FromAudit $case $last $reference $r ([decimal]$case.G) $r
    $auditFactor = 1d
    for ($i=1;$i -le 10;$i++) { $auditFactor *= 1d+$r }
    # The prior stage prints ledger balances to six decimal places.
    if ([Math]::Abs($atBase/$auditFactor-$reference.PVTV) -gt .00002d) { throw 'Independent terminal timing failed.' }
    $atOutside = Terminal-FromAudit $case $last $reference $outside.Discount ([decimal]$case.G) $r
    $atGordon = Terminal-FromAudit $case $last $reference $outside.Discount $outside.GordonGrowth $r
    $slateRateTV = Terminal-FromAudit $case $last $reference $slate.Discount ([decimal]$case.G) $r
    $slateReturnTV = Terminal-FromAudit $case $last $reference $slate.Discount ([decimal]$case.G) $slate.Discount
    $slateGrowthTV = Terminal-FromAudit $case $last $reference $slate.Discount $slate.GordonGrowth $slate.Discount
    $factor = 1d
    $firstPV = 0d
    $laterPV = 0d
    $p5Owner = 0d
    $p5Factor = 1d
    $prefsPV = 0d
    $netLoss = $budget.NOLBalance
    $legacyAnnual = $q4.LegacyDA*4d
    $enterprisePV = @(0d,0d,0d)
    for ($i=1;$i -le 10;$i++) {
        $factor *= 1d+$outside.Discount
        $year = $annual["$($case.ID)-$i"]
        if ($i -gt $outside.LastYear) { $laterPV += $year.Owner/$factor; continue }
        $firstPV += $year.Owner/$factor
        $p5Owner = $year.Owner
        $p5Factor = $factor
        if ($i -eq 1) { $prefsPV += 4d*$quarterDiv/$factor }
        if ($i -eq 2) { $prefsPV += 2d*$quarterDiv/$factor }
        $legacy = ($legacyAnnual+11d*$budget.LegacyCalendar[$i-1])/12d
        $legacyAnnual = $budget.LegacyCalendar[$i-1]
        $pretax = $year.Ebit+$budget.OldTaxBasisPenalty*$legacy
        $used = [Math]::Max(0d,[Math]::Min($netLoss,[Math]::Min($budget.AnnualNOL,$pretax*$budget.DomesticShare*$budget.NOLLimit)))
        $netLoss -= $used
        $tax = [Math]::Max(0d,$pretax*$budget.CashTax-$used*$budget.FederalTax)
        $unlevered = $year.Ebit-$tax+$year.DA-$year.Capex-$year.WC-$year.Other
        $atLowerCapex = $unlevered+$year.Capex-$outside.GrossCapex*$year.Revenue
        $flowVariants = @($unlevered,$atLowerCapex,($atLowerCapex+$year.Other))
        for ($j=0;$j -lt $flowVariants.Count;$j++) {
            $enterprisePV[$j] += $flowVariants[$j]/$factor
            if ($i -eq $outside.LastYear) { $enterprisePV[$j] += $outside.FinalFlowMultiple*$flowVariants[$j]/$factor }
        }
    }
    $netDebt = $opening.Debt-$excess
    $otherClaims = $opening.Claims+$sep.NCI+$prefsPV
    $p5ContinuationValue = ($laterPV+$atOutside/$factor)*$p5Factor
    $slateGrowthAssets = (Present-OwnerFlows $case.ID $slate.Discount $slateGrowthTV)+$excess
    $caseValues = [ordered]@{
        Base=$reference.Value*$shares
        Rate=$firstPV+$laterPV+$atOutside/$factor+$excess
        Horizon=$firstPV+$p5ContinuationValue/$p5Factor+$excess
        Exit=$firstPV+$outside.FinalFlowMultiple*$p5Owner/$p5Factor+$excess
        Enterprise=$enterprisePV[0]-$netDebt-$otherClaims
        Capex=$enterprisePV[1]-$netDebt-$otherClaims
        Other=$enterprisePV[2]-$netDebt-$otherClaims
        Debt=$enterprisePV[2]-$outside.NetDebt-$otherClaims
        Shares=($enterprisePV[2]-$outside.NetDebt-$otherClaims)*$shares/$outside.Shares
        Gordon=$firstPV+$laterPV+$atGordon/$factor+$excess
        SlateRate=(Present-OwnerFlows $case.ID $slate.Discount $slateRateTV)+$excess
        SlateR=(Present-OwnerFlows $case.ID $slate.Discount $slateReturnTV)+$excess
        SlateGrowth=$slateGrowthAssets
        SlateShares=$slateGrowthAssets*$shares/$slate.Shares
        VantageShares=$reference.Value*$shares*$shares/$vantageShares
    }
    foreach ($name in $caseValues.Keys) {
        $bridgeWeights[$name] += [decimal]$case.P*[Math]::Max(0d,$caseValues[$name])/$shares
    }
}
$previous = $bridgeWeights.Base
foreach ($name in $bridgeWeights.Keys) {
    if ($name -eq 'Gordon') { $previous = $bridgeWeights.Rate }
    if ($name -in @('SlateRate','VantageShares')) { $previous = $bridgeWeights.Base }
    Print-Row @('BRIDGE',$name,$bridgeWeights[$name],($bridgeWeights[$name]-$previous))
    $previous = $bridgeWeights[$name]
}
