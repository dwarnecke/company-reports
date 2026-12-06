$ErrorActionPreference = 'Stop'

# Diagnostics only. Consensus never feeds the scenario schedules or fair values.
# MarketScreener Projected Income Statement, December quarter and fiscal-year panels,
# observed 2026-11-30. USD billion after conversion from the displayed USD million.
$street = [ordered]@{
    Q426 = @{ Revenue=29.097d; Net=0.9849d; EBIT=1.178d; EBT=1.291d; Interest=0.0885d }
    FY27 = @{ Revenue=122.306d; Net=5.062d; EBIT=5.641d; EBT=6.073d; Interest=0.3674d }
    FY28 = @{ Revenue=145.064d; Net=7.672d; EBIT=8.791d; EBT=10.579d; Interest=0.3606d }
}
# Public outside-method conventions for isolated, non-adopted bridges.
[decimal]$trefisRate = .09d
[decimal]$trefisGrowth = .03d
[int]$arkWindow = 5

. (Join-Path $PSScriptRoot '04-refute-dcf.ps1') > $null
$baseCases = $runs.Corrected
Check (121 / 1.1d / 1.1d) 100 'compare discount check'
Check (.1d + .2d) .3 'compare decimal check'
Check (Weighted $baseCases) 41.4407490604523d 'Refute opening value'

function Rebase($left,$right,[decimal]$leftDivisor,[decimal]$rightWeight) {
    $output = [ordered]@{}
    foreach ($line in 'Revenue','Net','EBIT','EBT','Interest') {
        $output[$line]=$left[$line]/$leftDivisor+$right[$line]*$rightWeight
    }
    $output.Other=$output.EBT-$output.EBIT+$output.Interest
    $output.EPS=$output.Net/$units
    return $output
}
function ModelPeriod([int]$index) {
    [decimal]$netEconomic=0; [decimal]$salesEconomic=0
    [decimal]$netConsolidated=0; [decimal]$salesConsolidated=0
    foreach ($key in $cases) {
        $scenario=$baseCases[$key].Base
        $row=$scenario.Series[$index]
        $odds=$verifiedOdds[$key]
        $netConsolidated+=$odds*$row.NI
        $salesConsolidated+=$odds*$row.Revenue
        $netEconomic+=$odds*$scenario.Share*$row.NI
        $salesEconomic+=$odds*$scenario.Share*$row.Revenue
    }
    $merger=$baseCases.M.Base
    $mRow=$merger.Series[$index]
    $mNet=$mRow.NI*$merger.Share
    $mSales=$mRow.Revenue*$merger.Share
    return [ordered]@{ WeightedRevenue=$salesEconomic; WeightedNI=$netEconomic; WeightedEPS=$netEconomic/$units
        WeightedConsolidatedRevenue=$salesConsolidated; WeightedConsolidatedNI=$netConsolidated
        MRevenue=$mSales; MNI=$mNet; MEPS=$mNet/$units
        MConsolidatedRevenue=$mRow.Revenue; MConsolidatedNI=$mRow.NI }
}

# Under an enterprise-cash-flow convention, removing financing interest also
# changes forecast cash taxes and the use of the existing tax attributes.
function OperatingTax($scenario,[string]$key) {
    $policy=$policies[$key]
    [decimal]$losses=0
    [decimal]$credits=$tslaTaxShield
    for ($i=0; $i -lt $scenario.Series.Count; $i++) {
        $row=$scenario.Series[$i]
        $base=$row.EBIT+$nonDeductibleCEO[$i]
        if ($key -eq 'R') { $base+=$robotAwardCost[$i] }
        if ($base -le 0d) {
            $losses-=.65d*$base
            0d
            continue
        }
        $offset=[math]::Min($losses,$base*$lossUseLimit)
        $losses-=$offset
        $tax=($base-$offset)*$policy.Tax
        if ($i -lt 5) {
            $benefit=[math]::Min([math]::Min($tax,$credits),$tslaShieldAnnualLimit)
            $tax-=$benefit
            $credits-=$benefit
        }
        $tax
    }
}
function DiagnosticValue([string]$key,[decimal]$rate,[bool]$unlever,
    [bool]$costReturn,[decimal]$growthOverride,[int]$periodCount) {
    if ($key -eq 'D') { return (Recovery $rate).Value }
    $scenario=$baseCases[$key].Base
    $policy=$policies[$key]
    $growth=$scenario.G
    if ($growthOverride -ge 0) { $growth=$growthOverride }
    $ron=$scenario.R
    if ($costReturn) { $ron=$rate }
    $taxes=$null
    if ($unlever) { $taxes=@(OperatingTax $scenario $key) }
    [decimal]$factor=1
    [decimal]$pv=0
    for ($i=0; $i -lt $periodCount; $i++) {
        $factor *= 1+$rate
        $row=$scenario.Series[$i]
        $cash=$row.OCF
        if ($unlever) {
            $cash+=$row.Interest+$row.Tax-$taxes[$i]-$row.Borrow
        }
        $pv+=$cash/$factor
    }
    $last=$scenario.Series[$periodCount-1]
    $ebit=$last.EBIT*(1+$growth)
    $nopat=$ebit*(1-$policy.Tax)
    $netInvest=$growth/$ron*$nopat
    $interest=$last.Debt*$policy.DebtRate
    $closingAdjustment=$scenario.StartExcess-$scenario.SellerClaim
    $nci=$last.NCI*(1+$growth)
    if ($unlever) {
        $termCash=$nopat-$nci-$netInvest
        # Do not create a second subtraction for asset-linked operating debt.
        $openingDebt=$scenario.Series[0].Debt-$scenario.Series[0].Borrow
        $closingAdjustment-=$openingDebt
    } else {
        $pretax=$ebit-$interest
        $income=$pretax-[math]::Max(0d,$pretax)*$policy.Tax-$nci
        $termCash=$income-$netInvest+$scenario.L*$netInvest
    }
    $claim=($pv+$termCash/($rate-$growth)/$factor+$closingAdjustment)*$scenario.Share
    return [math]::Max(0d,$claim/$units)
}
function DiagnosticWeight([bool]$standalone,[decimal]$rate,[bool]$fcff,
    [bool]$costReturn,[decimal]$growth,[int]$window) {
    [decimal]$result=0
    foreach ($key in $verifiedOdds.Keys) {
        if ($standalone -and $key -eq 'M') { continue }
        $result+=$verifiedOdds[$key]*(DiagnosticValue $key $rate $fcff $costReturn $growth $window)
    }
    if ($standalone) { $result/=1-$verifiedOdds.M }
    return $result
}

$knownBase=DiagnosticWeight $false $discountRate $false $false -1 10
Check $knownBase (Weighted $baseCases) 'diagnostic base reproduces corrected value'
$standaloneBase=DiagnosticWeight $true $discountRate $false $false -1 10
$enterpriseAtRunRate=DiagnosticWeight $true $discountRate $true $false -1 10
$morningstarPerpetuity=DiagnosticWeight $true $discountRate $true $true -1 10
$trefisDiscount=DiagnosticWeight $true $trefisRate $true $false -1 10
$trefisTerminal=DiagnosticWeight $true $trefisRate $true $false $trefisGrowth 10
$arkEndpoint=DiagnosticWeight $true $discountRate $false $false -1 $arkWindow

$diag = @(
    @{Name='Compare baseline'; Before=$knownBase; After=$knownBase}
    @{Name='Standalone conditioning'; Before=$knownBase; After=$standaloneBase}
    @{Name='FCFF at held run rate'; Before=$standaloneBase; After=$enterpriseAtRunRate}
    @{Name='Morningstar perpetuity marginal R at discount rate'; Before=$enterpriseAtRunRate; After=$morningstarPerpetuity}
    @{Name='Trefis fixed WACC 9%'; Before=$enterpriseAtRunRate; After=$trefisDiscount}
    @{Name='Trefis terminal growth 3%'; Before=$trefisDiscount; After=$trefisTerminal}
    @{Name='ARK explicit window P5'; Before=$standaloneBase; After=$arkEndpoint}
)
for ($p=0; $p -lt 2; $p++) {
    $modeled=ModelPeriod $p
    if ($p -eq 0) { $outside=Rebase $street.Q426 $street.FY27 3 (11/12d) }
    else { $outside=Rebase $street.FY27 $street.FY28 12 (11/12d) }
    $incomeGap=$outside.Net-$modeled.MNI
    $salesGap=$outside.Revenue-$modeled.MRevenue
    $marginM=$modeled.MNI/$modeled.MRevenue
    $scale=$salesGap*$marginM
    $identifiedBasis=$outside.Other*(1-$policies.M.Tax)
    $residual=$incomeGap-$scale-$identifiedBasis
    Check ($scale+$identifiedBasis+$residual) $incomeGap 'gap bridge'
    "Period=$($p+1)"
    foreach ($line in $modeled.Keys) { "MODEL $line=$($modeled[$line].ToString('F9'))" }
    foreach ($line in $outside.Keys) { "STREET $line=$($outside[$line].ToString('F9'))" }
    "GAP Net=$($incomeGap.ToString('F9')) Sales=$($salesGap.ToString('F9')) ModelMargin=$($marginM.ToString('F9')) Scale=$($scale.ToString('F9')) IdentifiedBasis=$($identifiedBasis.ToString('F9')) Residual=$($residual.ToString('F9'))"
}
foreach ($step in $diag) {
    $delta=$step.After-$step.Before
    "BRIDGE $($step.Name) | $($step.Before.ToString('F9')) -> $($step.After.ToString('F9')) | $($delta.ToString('F9'))"
}
foreach ($id in $verifiedOdds.Keys) {
    "OUTCOME $id | $($verifiedOdds[$id]) | $($baseCases[$id].Base.Value.ToString('F9'))"
}
"OUTCOME weighted=$(Weighted $baseCases)"
