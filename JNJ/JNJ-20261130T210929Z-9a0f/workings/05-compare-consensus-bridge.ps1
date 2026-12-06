# Currency amounts and share counts are in billions except values per share.
# The only valuation used by later stages is the revision-5 refute valuation.
$ErrorActionPreference = 'Stop'
$null = . (Join-Path $PSScriptRoot '04-refute-rebuild.ps1')

# MarketScreener annual and quarterly forecast statements, retrieved Nov 30.
$annualSales = [decimal[]]@(101.200,107.594,116.404)
$annualNI = [decimal[]]@(18.081,24.025,27.320)
$directQ4Sales = [decimal]'26.409'
$directQ4NI = [decimal]'5.876'
$fy27ThreeQuarterSales = [decimal[]]@(25.551,26.770,26.973)
$fy27ThreeQuarterNI = [decimal[]]@(5.590,6.071,6.482)
$fy28ThreeQuarterSales = [decimal[]]@(27.180,28.636,29.122)
$actual26NineAdjustedNI = [decimal]'20.034' # J&J Oct 13 release, non-GAAP table
$morningWacc = [decimal]'.072'
$morningGrowth = [decimal]'.035'
$morningReinvest = [decimal]'.20'
$morningShares = [decimal]'2.407'
$morningYear = 20
$morningFirm = [decimal]'421.999'
$morningCash = [decimal]'24.522'
$morningDebt = [decimal]'36.634'
$morningOther = [decimal]'-.945'
$morningEquity = [decimal]'404.624'
$mchWacc = [decimal]'.085'
$mchMultiple = [decimal]'19'
$mchGrowth = [decimal]'.025'
$mchNetDebt = [decimal]'28.278'
$mchShares = [decimal]'2.42'
$sureMultiple = [decimal]'17'
$q2NetDebt = [decimal]'11.692' + [decimal]'37.344' - [decimal]'20.422' - [decimal]'.336'

Check ([decimal]::Round([decimal]100 / ([decimal]'1.10' * [decimal]'1.10'),4)) ([decimal]'82.6446') 'Known discount'
Check $q2NetDebt $mchNetDebt 'June 28 filed net debt'
$cases = [ordered]@{}
$base = [decimal]0
foreach ($id in @('A','B','C','D')) {
    $model = PresentValue $id 5 $rate 'Base'
    $products = @(Curves $id)
    $spinWorking = $sepAssets[0]
    $spinDebt = $sepDebt
    $businessRows = @(for ($i=0; $i -lt 10; $i++) {
        $parent = $model.Rows[$i]
        $orth = $products[$i]
        $stubFraction = $periods[$i].Stub
        $stubInterest = $stubFraction * $q4Interest
        $stubEBIT = $stubFraction * $q4OperatingIncome
        $parentNopat = $parent.EBIT * (1-$taxes[$i]) - $stubEBIT * ($q4Tax-$taxes[$i])
        Check $parentNopat ($parent.NetIncome + $parent.Interest*(1-$taxes[$i]) + $stubInterest*($taxes[$i]-$q4Tax)) 'FCFF interest bridge'
        $spinNopat = $orth.SpinSales * $spinMargin * (1-$spinTax)
        $newSpinWorking = $orth.SpinRunRate * $spinWCfraction
        $spinInvestment = $orth.SpinSales*($spinCapex-$spinDA+$spinExternal) + $newSpinWorking-$spinWorking
        $spinInterest = $spinDebt*$spinCoupon
        if ($i -eq 0) { $spinInterest *= [decimal]($periods[0].End-$spin).Days/[decimal]365 }
        $spinNI = $spinNopat - $spinInterest*(1-$spinTax)
        Check ($spinNI-$spinInvestment*(1-$model.L)) $parent.SpinCash 'DePuy explicit cash'
        $spinWorking = $newSpinWorking
        $spinDebt += $model.L*$spinInvestment
        $parentCash = $parentNopat-$parent.Reinvestment
        $spinCash = $spinNopat-$spinInvestment
        [pscustomobject]@{ParentNopat=$parentNopat; SpinNopat=$spinNopat; SpinSales=$orth.SpinSales;
            SpinNI=$spinNI; ParentCash=$parentCash; SpinCash=$spinCash; FirmCash=$parentCash+$spinCash}
    })
    $cases[$id] = @{Model=$model; Business=$businessRows}
    $base += $prob[$id] * [math]::Max([decimal]0,[decimal]$model.Value)
}

$p1DaysInFY27 = $periods[0].Fiscal[0].Days
$p2DaysInFY27 = $periods[1].Fiscal[0].Days
$p2DaysInFY28 = $periods[1].Fiscal[1].Days
$daysFY27 = [decimal]($boundaries[2027]-$boundaries[2026]).Days
$daysFY28 = [decimal]($boundaries[2028]-$boundaries[2027]).Days
Check ($p1DaysInFY27+$p2DaysInFY27) $daysFY27 'Rebased FY27 days'
$actual26NineSales = $reported.Sales[3]/[decimal]1000
$actual26NineNI = $reported.NIContinued[3]/[decimal]1000
$fy26Q4Sales = $annualSales[0]-$actual26NineSales
$fy26Q4NI = $annualNI[0]-$actual26NineNI
$fy27SalesFirstNine = Total $fy27ThreeQuarterSales
$fy27NIFirstNine = Total $fy27ThreeQuarterNI
$fy28SalesFirstNine = Total $fy28ThreeQuarterSales
$quarterDays = [decimal]91
$firstThreeQuarterDays = 3*$quarterDays
$lastQuarterP1Fraction = ($p1DaysInFY27-$firstThreeQuarterDays)/$quarterDays
$lastQuarterP2FY27Fraction = $p2DaysInFY27/$quarterDays
$lastQuarterP2FY28Fraction = ($p2DaysInFY28-$firstThreeQuarterDays)/$quarterDays
$rebasedSales = [decimal[]]@(
    ($fy26Q4Sales*$periods[0].Stub+$annualSales[1]*$p1DaysInFY27/$daysFY27),
    ($annualSales[1]*$p2DaysInFY27/$daysFY27+$annualSales[2]*$p2DaysInFY28/$daysFY28)
)
$rebasedNI = [decimal[]]@(
    ($fy26Q4NI*$periods[0].Stub+$annualNI[1]*$p1DaysInFY27/$daysFY27),
    ($annualNI[1]*$p2DaysInFY27/$daysFY27+$annualNI[2]*$p2DaysInFY28/$daysFY28)
)
$weightedNI = [decimal[]]@(0,0)
$consensus = @(for ($i=0; $i -lt 2; $i++) {
    $weightedSales = [decimal]0
    foreach ($id in $cases.Keys) {
        $weightedSales += $prob[$id] * $cases[$id].Model.Rows[$i].Sales
        $weightedNI[$i] += $prob[$id] * $cases[$id].Model.Rows[$i].NetIncome
    }
    $a = $cases.A.Model.Rows[$i]
    $gap = $rebasedNI[$i]-$a.NetIncome
    $scale = ($rebasedSales[$i]-$a.Sales)*$a.NetIncome/$a.Sales
    [pscustomobject]@{P=$i+1; ConsensusSales=$rebasedSales[$i]; ConsensusNI=$rebasedNI[$i];
        ConsensusEPS=$rebasedNI[$i]/$shareCount; WeightedSales=$weightedSales; WeightedNI=$weightedNI[$i];
        WeightedEPS=$weightedNI[$i]/$shareCount; ASales=$a.Sales; ANI=$a.NetIncome; AEPS=$a.NetIncome/$shareCount;
        Gap=$gap; Scale=$scale; JointBasisAndMargin=$gap-$scale; Firefly=$a.FireflyAfterTax;
        DePuySales=$cases.A.Business[$i].SpinSales; DePuyNI=$cases.A.Business[$i].SpinNI;
        ParentPlusDePuySales=$a.Sales+$cases.A.Business[$i].SpinSales;
        ParentPlusDePuyNI=$a.NetIncome+$cases.A.Business[$i].SpinNI}
})

function Get-FirmBridgeValue([hashtable]$method) {
    $wacc = [decimal]$method.Wacc
    $endYear = [int]$method.Horizon
    $stageOne = [int]$method.Explicit
    $weighted = [decimal]0
    foreach ($id in $cases.Keys) {
        $business = $cases[$id].Business
        $model = $cases[$id].Model
        $pv = [decimal]0
        $discount = [decimal]1
        $step = [decimal]1/(1+$wacc)
        for ($i=0; $i -lt $stageOne; $i++) {
            $discount *= $step
            $pv += $business[$i].FirmCash*$discount
        }
        $last = $business[$stageOne-1]
        $parentNopat = $last.ParentNopat
        $deviceNopat = $last.SpinNopat
        $parentStageGrowth = $model.g
        $deviceStageGrowth = $spinG
        $parentStageReinvest = $model.g/$model.R
        $deviceStageReinvest = $spinG/$rate
        if ($method.ContainsKey('StageGrowth')) {
            $parentStageGrowth = $deviceStageGrowth = [decimal]$method.StageGrowth
        }
        if ($method.ContainsKey('StageReinvest')) {
            $parentStageReinvest = $deviceStageReinvest = [decimal]$method.StageReinvest
        }
        for ($i=$stageOne; $i -lt $endYear; $i++) {
            $discount *= $step
            $parentNopat *= 1+$parentStageGrowth
            $deviceNopat *= 1+$deviceStageGrowth
            $pv += ($parentNopat*(1-$parentStageReinvest) + $deviceNopat*(1-$deviceStageReinvest))*$discount
        }
        $terminalR = $model.R
        $deviceTerminalR = $rate
        if ($method.AtWacc) { $terminalR = $deviceTerminalR = $wacc }
        $terminal = $parentNopat*(1+$model.g)*(1-$model.g/$terminalR)/($wacc-$model.g) +
            $deviceNopat*(1+$spinG)*(1-$spinG/$deviceTerminalR)/($wacc-$spinG)
        if ($method.ContainsKey('ExitMultiple')) { $terminal = $last.FirmCash*[decimal]$method.ExitMultiple }
        if ($method.ContainsKey('CashGrowth')) {
            $g = [decimal]$method.CashGrowth
            $terminal = $last.FirmCash*(1+$g)/($wacc-$g)
        }
        if ($method.GrowFinalCashByDivision) {
            $terminal = $last.ParentCash*(1+$model.g)/($wacc-$model.g) + $last.SpinCash*(1+$spinG)/($wacc-$spinG)
        }
        $netDebt = $bankDebt-$model.Excess
        if ($method.ContainsKey('NetDebt')) { $netDebt = [decimal]$method.NetDebt }
        $equity = $pv+$terminal*$discount-$netDebt-$model.PVClaims
        $weighted += $prob[$id]*[math]::Max([decimal]0,$equity)/[decimal]$method.Shares
    }
    return $weighted
}

function Write-Bridge([string]$source,[string]$label,[decimal]$prior,[decimal]$value) {
    [pscustomobject]@{Source=$source; Convention=$label; Effect=$value-$prior; Level=$value}
}

$firmStart = @{Wacc=$rate; Horizon=10; Explicit=10; Shares=$shareCount}
$firmBase = Get-FirmBridgeValue $firmStart
$bridge = @(
    Write-Bridge 'All enterprise methods' 'Convert FCFE to FCFF, net funded debt once' $base $firmBase

    $method = $firmStart.Clone()
    $method.Wacc = $morningWacc
    $previous = $firmBase
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'Morningstar archived' 'Use 7.2% WACC' $previous $value
    $method.Horizon = $method.Explicit = 5
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'Morningstar archived' 'Use five fully forecast periods' $previous $value
    $method.Horizon = $morningYear
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Check $value $previous 'Splitting a constant perpetuity should have no effect'
    Write-Bridge 'Morningstar archived' 'Carry an interim stage through P20' $previous $value
    $method.StageGrowth = $morningGrowth
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'Morningstar archived' 'Use Stage II EBI growth of 3.5%' $previous $value
    $method.StageReinvest = $morningReinvest
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'Morningstar archived' 'Use Stage II investment of 20% of EBI' $previous $value
    $method.AtWacc = $true
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'Morningstar archived' 'Use marginal return equal to WACC after P20' $previous $value
    $method.Shares = $morningShares
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'Morningstar archived' 'Use 2.407bn diluted shares' $previous $value

    $method = $firmStart.Clone()
    $method.Horizon = $method.Explicit = 7
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'Trefis' 'Use seven explicit periods' $firmBase $value
    $method.GrowFinalCashByDivision = $true
    Write-Bridge 'Trefis' 'Grow year-seven division FCFF using model growth' $value (Get-FirmBridgeValue $method)

    $method = $firmStart.Clone()
    $method.Wacc = $mchWacc
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'MCH' 'Use 8.5% WACC' $firmBase $value
    $method.Horizon = $method.Explicit = 5
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'MCH' 'Use five explicit periods' $previous $value
    $fiveYearValue = $value
    $method.ExitMultiple = $mchMultiple
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'MCH exit' 'Replace terminal formula with 19x year-five FCFF' $previous $value
    $method.NetDebt = $mchNetDebt
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'MCH exit' 'Use USD 28.278bn June net debt' $previous $value
    $method.Shares = $mchShares
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'MCH exit' 'Use 2.42bn diluted shares' $previous $value
    $method.Remove('ExitMultiple')
    $method.Remove('NetDebt')
    $method.CashGrowth = $mchGrowth
    $method.Shares = $shareCount
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'MCH Gordon' 'Grow year-five FCFF in perpetuity at 2.5%' $fiveYearValue $value
    $method.NetDebt = $mchNetDebt
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'MCH Gordon' 'Use USD 28.278bn June net debt' $previous $value
    $method.Shares = $mchShares
    $previous = $value
    $value = Get-FirmBridgeValue $method
    Write-Bridge 'MCH Gordon' 'Use 2.42bn diluted shares' $previous $value

    $value = $sureMultiple*$weightedNI[0]/$shareCount
    Write-Bridge 'Sure Dividend' 'Capitalize P1 normalized net income at 17x' $base $value
    $weightedP1Adjusted = [decimal]0
    foreach ($id in $cases.Keys) {
        $p1 = $cases[$id].Model.Rows[0]
        $stub = $periods[0].Stub
        $postStubDA = $p1.DA-$stub*($q4PpeDep+$q4Amort)
        $postStubDep = $ppeFraction*($p1.Sales-$q4Total*$stub)
        $q4Addbacks = ($q4Amort+$q4Cost+$q4CashInterest)*(1-$q4Tax)
        $postStubAddbacks = ($postStubDA-$postStubDep+$separationCosts[0])*(1-$taxes[0])
        $weightedP1Adjusted += $prob[$id]*($p1.NetIncome+$stub*$q4Addbacks+$postStubAddbacks)
    }
    $previous = $value
    $value = $sureMultiple*$weightedP1Adjusted/$shareCount
    Write-Bridge 'Sure Dividend' 'Approximate issuer-adjusted basis in P1' $previous $value
    $previous = $value
    $adjustedQ4 = $q4Earnings+($q4Amort+$q4Cost+$q4CashInterest)*(1-$q4Tax)
    $value = $sureMultiple*(1-$prob.E)*($actual26NineAdjustedNI+$adjustedQ4)/$shareCount
    Write-Bridge 'Sure Dividend' 'Use FY26 actual nine months plus model Q4' $previous $value
)

[pscustomobject]@{Base=$base; Shares=$shareCount; Rate=$rate; Days=@($q4days,$laterDays,$p1DaysInFY27,$p2DaysInFY27,$p2DaysInFY28);
    Dates=@($boundaries[2026],$boundaries[2027],$boundaries[2028]); Q4ResidualSales=$fy26Q4Sales; Q4ResidualNI=$fy26Q4NI;
    DirectP1Sales=$rebasedSales[0]+($directQ4Sales-$fy26Q4Sales)*$periods[0].Stub;
    DirectP1NI=$rebasedNI[0]+($directQ4NI-$fy26Q4NI)*$periods[0].Stub;
    SeasonalP1Sales=$directQ4Sales*$periods[0].Stub+$fy27SalesFirstNine+($annualSales[1]-$fy27SalesFirstNine)*$lastQuarterP1Fraction;
    SeasonalP1NI=$directQ4NI*$periods[0].Stub+$fy27NIFirstNine+($annualNI[1]-$fy27NIFirstNine)*$lastQuarterP1Fraction;
    SeasonalP2Sales=($annualSales[1]-$fy27SalesFirstNine)*$lastQuarterP2FY27Fraction+$fy28SalesFirstNine+($annualSales[2]-$fy28SalesFirstNine)*$lastQuarterP2FY28Fraction;
    Q4ExcessCashInterestInP1=$q4CashInterest*(1-$q4Tax)*$periods[0].Stub;
    SureFY26AdjustedQ4=$adjustedQ4; MorningstarVisibleEquity=$morningFirm+$morningCash-$morningDebt+$morningOther;
    MorningstarVisibleEPS=$morningEquity/$morningShares; Q2NetDebt=$q2NetDebt;
    Consensus=$consensus; Bridge=$bridge} | ConvertTo-Json -Depth 5
