$ErrorActionPreference = 'Stop'

# MarketScreener Financials, November 19, 2026 displayed snapshot. USD millions.
$fy27Revenue = 5568d
$fy28Revenue = 5798d
$fy27NI = 750.8d
$fy28NI = 871.6d
$q426Revenue = 1295d
$q427Revenue = 1218d
$q426NI = 89.19d
$vendorBasic = 185.203d

# Bridge-only conventions, from the publishers' disclosed methods.
$calculatorRate = 0.103d
$atlasDefaultGrowth = 0.025d
$scotiaMultiple = 10d
$morningstarMidtermMargin = 0.24d

$knownDenominator = (1d+0.25d)*(1d+0.25d)
if (100d/$knownDenominator -ne 64d) { throw 'Known decimal DCF failed.' }

# Use the Refute reconstruction and preserve its assumptions for the reference case.
$null = . (Join-Path $PSScriptRoot '04-refute-valuation.ps1')
$p2Ending = $period1End.AddYears(1)
$fiscal2028End = [datetime]'2028-12-31'
$unelapsedFiscal27Q4 = [decimal]($fiscal2027End-$period1End).Days/91d
$unelapsedFiscal28Q4 = [decimal]($fiscal2028End-$p2Ending).Days/91d
$fy27NITail = $fy27NI*$q4SeasonalShare*$unelapsedFiscal27Q4
$fy27RevenueTail = $q427Revenue*$unelapsedFiscal27Q4
$outsideRevenues = @(
    $q426Revenue*$fy26Stub+$fy27Revenue-$fy27RevenueTail
    $fy27RevenueTail+$fy28Revenue*(1d-$q4SeasonalShare*$unelapsedFiscal28Q4)
)
$outsideNI = @(
    $q426NI*$fy26Stub+$fy27NI-$fy27NITail
    $fy27NITail+$fy28NI*(1d-$q4SeasonalShare*$unelapsedFiscal28Q4)
)

$baseTraces = @{}
$baseWeighted = 0d
foreach ($scenarioId in $scenarios.Keys) {
    $scenario = $scenarios[$scenarioId]
    $reference = Trace-Valuation $scenario $r $false $false
    $baseTraces[$scenarioId] = $reference
    $baseWeighted += $scenario.Odds*$reference.Value
}
Assert-Equal 44.694563531d $baseWeighted 'Refute value before outside conventions'

for ($i=0; $i -lt 2; $i++) {
    $s = $outsideRevenues[$i]
    $n = $outsideNI[$i]
    $weightedSales = 0d
    $weightedNI = 0d
    foreach ($scenarioId in $scenarios.Keys) {
        $row = $baseTraces[$scenarioId].Rows[$i]
        $weightedSales += $scenarios[$scenarioId].Odds*$row.Sales
        $weightedNI += $scenarios[$scenarioId].Odds*$row.NI
    }
    $a = $baseTraces['A'].Rows[$i]
    $gap = $n-$a.NI
    $scale = ($s-$a.Sales)*$a.NI/$a.Sales
    $p = $i+1
    'CONSENSUS|P{0}|Sales {1:F6}|NI {2:F6}|EPS {3:F6}|Basic denominator effect on EPS {4:F7}' -f $p,$s,$n,($n/$shares),($n/$shares-$n/$vendorBasic)
    'MODELED|P{0}|Weighted sales {1:F6}|NI {2:F6}|EPS {3:F6}|A sales {4:F6}|NI {5:F6}|EPS {6:F6}' -f $p,$weightedSales,$weightedNI,($weightedNI/$shares),$a.Sales,$a.NI,($a.NI/$shares)
    'GAP|P{0}|NI {1:F6}|Scale {2:F6}|Unallocated basis and margin {3:F6}' -f $p,$gap,$scale,($gap-$scale)
}
'CALENDAR|26Q4 included {0:F9}|27Q4 tail {1:F9}|28Q4 tail {2:F9}|27Q4 revenue carried to P2 {3:F6}|FY27 NI carried to P2 {4:F6}' -f $fy26Stub,$unelapsedFiscal27Q4,$unelapsedFiscal28Q4,$fy27RevenueTail,$fy27NITail
$aMiddle = $baseTraces['A'].Rows[4]
$aAdjustedProfitProxy = $aMiddle.EBIT+$aMiddle.Fees+$aMiddle.Rent+$aMiddle.Transition
'MARGIN|A P5 modeled {0:P6}|A P5 on 2026 presentation proxy {1:P6}|EBIT difference at A P5 sales {2:F6}' -f ($aMiddle.EBIT/$aMiddle.Sales),($aAdjustedProfitProxy/$aMiddle.Sales),($morningstarMidtermMargin*$aMiddle.Sales-$aAdjustedProfitProxy)

function Measure-Bridge($scenario, $reference, [decimal]$discount, [bool]$fcff, [decimal]$newReturn, [decimal]$growth, [bool]$addSbc) {
    $discountDenominator = 1d
    $explicitPV = 0d
    foreach ($row in $reference.Rows) {
        $discountDenominator *= 1d+$discount
        $taxRate = $scenario.Tax[$row.Year-1]
        $ownerCash = $row.FCFE
        if ($fcff) { $ownerCash = $row.EBIT*(1d-$taxRate)-$row.TotalInv }
        if ($addSbc) { $ownerCash += $row.SBC }
        $explicitPV += $ownerCash/$discountDenominator
    }
    $last = $reference.Rows[9]
    $terminalNOPAT = $last.EBIT*(1d+$growth)*(1d-$scenario.Tax[9])
    $terminalInvestment = $growth*$terminalNOPAT/$newReturn
    $terminalFlow = $terminalNOPAT-$terminalInvestment
    $adjustment = $excess
    if ($fcff) {
        $adjustment -= $debtAfterSale
    } else {
        $terminalFlow += $L*$terminalInvestment-$last.ClosingDebt*$scenario.DebtRate[9]*(1d-$scenario.Tax[9])
    }
    if ($addSbc) { $terminalFlow += $last.SBC*(1d+$growth) }
    $equity = $explicitPV+$terminalFlow/(($discount-$growth)*$discountDenominator)+$adjustment
    [math]::Max(0d,$equity/$shares)
}

$morningstarCashBasis = 0d
$morningstarTerminal = 0d
$calculator = 0d
$atlasSbcBasis = 0d
$atlasGrowth = 0d
$scotiaP1 = 0d
foreach ($scenarioId in $scenarios.Keys) {
    $scenario = $scenarios[$scenarioId]
    $reference = $baseTraces[$scenarioId]
    $g = $scenario.G
    $newReturn = $scenario.R
    if ($null -eq $newReturn) { $newReturn = $r }
    Assert-Equal $reference.Value (Measure-Bridge $scenario $reference $r $false $newReturn $g $false) "Bridge identity $scenarioId"
    $weight = $scenario.Odds
    $morningstarCashBasis += $weight*(Measure-Bridge $scenario $reference $r $true $newReturn $g $false)
    $morningstarTerminal += $weight*(Measure-Bridge $scenario $reference $r $true $r $g $false)
    $calculator += $weight*(Measure-Bridge $scenario $reference $calculatorRate $false $newReturn $g $false)
    $atlasSbcBasis += $weight*(Measure-Bridge $scenario $reference $r $true $newReturn $g $true)
    $atlasGrowth += $weight*(Measure-Bridge $scenario $reference $r $true $newReturn $atlasDefaultGrowth $true)
    $scotiaP1 += $weight*$scotiaMultiple*$reference.Rows[0].NI/$shares
}
$atlasBasis = $morningstarCashBasis
'BASE|{0:F9}' -f $baseWeighted
'BRIDGE|MS FCFF|Value {0:F9}|Delta {1:F9}' -f $morningstarCashBasis,($morningstarCashBasis-$baseWeighted)
'BRIDGE|MS R equal to capital cost|Value {0:F9}|Delta {1:F9}' -f $morningstarTerminal,($morningstarTerminal-$morningstarCashBasis)
'BRIDGE|Calculator rate only|Value {0:F9}|Delta {1:F9}' -f $calculator,($calculator-$baseWeighted)
'BRIDGE|ATLAS FCFF|Value {0:F9}|Delta {1:F9}' -f $atlasBasis,($atlasBasis-$baseWeighted)
'BRIDGE|ATLAS SBC basis|Value {0:F9}|Delta {1:F9}' -f $atlasSbcBasis,($atlasSbcBasis-$atlasBasis)
'BRIDGE|ATLAS default growth|Value {0:F9}|Delta {1:F9}' -f $atlasGrowth,($atlasGrowth-$atlasSbcBasis)
'BRIDGE|Scotia earlier 10x model P1 earnings only|Value {0:F9}|Delta {1:F9}' -f $scotiaP1,($scotiaP1-$baseWeighted)
