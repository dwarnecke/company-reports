$ErrorActionPreference = 'Stop'

# GOOGL compare-stage calculations. Currency and shares are USD millions and
# millions; rates are decimals. Outside estimates are diagnostics only.
if (([decimal]1 / [decimal]4) -ne [decimal]'0.25') {
    throw 'Decimal arithmetic self-test failed.'
}

# Load the disclosed model functions and driver arrays, then apply the refute
# stage's corrected balance-sheet classifications.
$modelLoad = . .\03-model-dcf.ps1
$Shares = [decimal]'12460.458'
$OpeningDebt = [decimal]'126118'
$OpeningInvestedCapital = [decimal]'445819'
$LeverageShare = $OpeningDebt / $OpeningInvestedCapital
$ExcessAssets = [decimal]'291242'
$NoncontrollingInterests = [decimal]'6900'
$Hurdle = [decimal]'0.0927'
$definitions = Get-ScenarioDefinitions

function Get-Factor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    1..$Periods | ForEach-Object { $factor *= ([decimal]1 + $Rate) }
    return $factor
}

function Get-CorrectedValue($Model) {
    $equity = $Model.EquityValue - $NoncontrollingInterests
    if ($equity -lt 0) { $equity = [decimal]0 }
    return $equity / $Shares
}

function Get-AlternativeTerminalValue {
    param(
        $Model,
        $Definition,
        [int]$Horizon,
        [decimal]$Rate,
        [Nullable[decimal]]$GrowthOverride,
        [Nullable[decimal]]$RonicOverride
    )

    $idx = $Horizon - 1
    $row = $Model.Rows[$idx]
    $g = if ($null -ne $GrowthOverride) { [decimal]$GrowthOverride } else { [decimal]$Definition.TerminalGrowth }
    $terminalRevenue = $row.Revenue * ([decimal]1 + $g)
    $terminalSearch = $row.Search * ([decimal]1 + $g)
    $terminalOtherServices = $row.OtherServices * ([decimal]1 + $g)
    $terminalCloud = $row.Cloud * ([decimal]1 + $g)
    $terminalOtherBets = $row.OtherBets * ([decimal]1 + $g)
    $terminalOperatingIncome = `
        (($terminalSearch + $terminalOtherServices) * $Definition.ServicesMargin[$idx]) + `
        ($terminalCloud * $Definition.CloudMargin[$idx]) + `
        ($terminalOtherBets * $Definition.OtherBetsMargin[$idx]) - `
        ($terminalRevenue * $Definition.CorporateCostRatio[$idx])
    $terminalInterest = $row.ClosingDebt * $InterestRates[$idx]
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $TaxRates[$idx] } else { [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $TaxRates[$idx])

    if ($null -ne $RonicOverride) {
        $terminalNetInvestment = $terminalNopat * $g / [decimal]$RonicOverride
    } else {
        $terminalDandA = $terminalRevenue * $Definition.DandARatio[$idx]
        $terminalCapex = $terminalRevenue * $Definition.CapexRatio[$idx]
        $terminalWorkingCapital = $terminalRevenue * $Definition.WorkingCapitalRatio[$idx]
        $terminalOtherReinvestment = $terminalRevenue * $Definition.OtherReinvestmentRatio[$idx]
        $terminalNetInvestment = $terminalCapex - $terminalDandA + $terminalWorkingCapital + $terminalOtherReinvestment
    }
    $terminalNetBorrowing = $LeverageShare * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome - $terminalNetInvestment + $terminalNetBorrowing

    $pvExplicit = [decimal]0
    for ($i=0; $i -lt $Horizon; $i++) {
        $pvExplicit += $Model.Rows[$i].OwnerCash / (Get-Factor $Rate ($i + 1))
    }
    $terminalValue = $terminalOwnerCash / ($Rate - $g)
    $pvTerminal = $terminalValue / (Get-Factor $Rate $Horizon)
    $equity = $pvExplicit + $pvTerminal + $ExcessAssets - $NoncontrollingInterests
    if ($equity -lt 0) { $equity = [decimal]0 }
    return $equity / $Shares
}

$current = [ordered]@{}
$rateHenry = [ordered]@{}
$rateSonde = [ordered]@{}
$horizonSix = [ordered]@{}
$growthHenry = [ordered]@{}
$growthSonde = [ordered]@{}
$ronicHenry = [ordered]@{}

foreach ($key in $definitions.Keys) {
    $model = Build-Scenario $definitions[$key] $Hurdle $false $false
    $current[$key] = [pscustomobject]@{ Model=$model; PerShare=(Get-CorrectedValue $model) }

    $rateModel = Build-Scenario $definitions[$key] ([decimal]'0.0973') $false $false
    $rateHenry[$key] = Get-CorrectedValue $rateModel
    $rateSondeModel = Build-Scenario $definitions[$key] ([decimal]'0.095') $false $false
    $rateSonde[$key] = Get-CorrectedValue $rateSondeModel
    $horizonSix[$key] = Get-AlternativeTerminalValue $model $definitions[$key] 6 $Hurdle $null $null
    $growthHenry[$key] = Get-AlternativeTerminalValue $model $definitions[$key] 10 $Hurdle ([decimal]'0.075') $null
    $growthSonde[$key] = Get-AlternativeTerminalValue $model $definitions[$key] 10 $Hurdle ([decimal]'0.030') $null
    $ronicHenry[$key] = Get-AlternativeTerminalValue $model $definitions[$key] 10 $Hurdle $null ([decimal]'0.3249')
}

# Distress remains floored at zero under every diagnostic.
$current.O6 = [pscustomobject]@{ Model=(Build-Distress $Hurdle $false); PerShare=[decimal]0 }
$rateHenry.O6 = [decimal]0
$rateSonde.O6 = [decimal]0
$horizonSix.O6 = [decimal]0
$growthHenry.O6 = [decimal]0
$growthSonde.O6 = [decimal]0
$ronicHenry.O6 = [decimal]0

$probabilities = [ordered]@{O1=[decimal]'.42';O2=[decimal]'.18';O3=[decimal]'.25';O4=[decimal]'.12';O5=[decimal]'.025';O6=[decimal]'.005'}

function Get-Weighted([hashtable]$Values) {
    $total = [decimal]0
    foreach ($key in $probabilities.Keys) { $total += $probabilities[$key] * [decimal]$Values[$key] }
    return $total
}

$currentValues = [ordered]@{}
$shareHenry = [ordered]@{}
$shareSonde = [ordered]@{}
foreach ($key in $probabilities.Keys) {
    $currentValues[$key] = [decimal]$current[$key].PerShare
    $shareHenry[$key] = [decimal]$current[$key].PerShare * $Shares / [decimal]'12211'
    $shareSonde[$key] = [decimal]$current[$key].PerShare * $Shares / [decimal]'12348'
}

# Current consensus, re-based from calendar estimates to twelve-month periods
# ending 2027-11-09 and 2028-11-09. P1 uses 52 days of the Q4-2026 annualized
# estimate and 313 days of FY2027. P2 uses 52 days of FY2027 and 313 of FY2028.
$q4Revenue = [decimal]'142400'
$q4Eps = [decimal]'3.20'
$fy2027Revenue = [decimal]'634500'
$fy2027Eps = [decimal]'14.95'
$fy2028Revenue = [decimal]'779100'
$fy2028Eps = [decimal]'18.23'
$p1ConsensusRevenue = (($q4Revenue * 4 * 52) + ($fy2027Revenue * 313)) / 365
$p1ConsensusEps = (($q4Eps * 4 * 52) + ($fy2027Eps * 313)) / 365
$p1ConsensusNetIncome = $p1ConsensusEps * $Shares
$p2ConsensusRevenue = (($fy2027Revenue * 52) + ($fy2028Revenue * 313)) / 365
$p2ConsensusEps = (($fy2027Eps * 52) + ($fy2028Eps * 313)) / 365
$p2ConsensusNetIncome = $p2ConsensusEps * $Shares

function Get-WeightedRow([int]$RowIndex, [string]$Property) {
    $total = [decimal]0
    foreach ($key in $probabilities.Keys) {
        $rows = $current[$key].Model.Rows
        $value = if ($RowIndex -lt $rows.Count) { [decimal]$rows[$RowIndex].$Property } else { [decimal]0 }
        $total += $probabilities[$key] * $value
    }
    return $total
}

$weightedP1Revenue = Get-WeightedRow 0 'Revenue'
$weightedP1NetIncome = Get-WeightedRow 0 'NetIncomeCommon'
$weightedP2Revenue = Get-WeightedRow 1 'Revenue'
$weightedP2NetIncome = Get-WeightedRow 1 'NetIncomeCommon'
$o1P1 = $current.O1.Model.Rows[0]
$o1P2 = $current.O1.Model.Rows[1]

# Gap is consensus minus O1. The only quantified basis item is Q3 interest
# income annualized and taxed at the model's 19%; forecast securities gains are
# not separately disclosed by consensus. Margin is therefore a labeled residual.
$knownInterestBasis = ([decimal]'1768' * 4) * ([decimal]1 - [decimal]'.19')
function Get-Gap([decimal]$ConsensusRevenue,[decimal]$ConsensusNetIncome,$OutcomeRow) {
    $gap = $ConsensusNetIncome - [decimal]$OutcomeRow.NetIncomeCommon
    $scale = ($ConsensusRevenue - [decimal]$OutcomeRow.Revenue) * ([decimal]$OutcomeRow.NetIncomeCommon / [decimal]$OutcomeRow.Revenue)
    $marginResidual = $gap - $knownInterestBasis - $scale
    return [pscustomobject]@{Gap=$gap;Basis=$knownInterestBasis;Scale=$scale;MarginResidual=$marginResidual}
}
$gapP1 = Get-Gap $p1ConsensusRevenue $p1ConsensusNetIncome $o1P1
$gapP2 = Get-Gap $p2ConsensusRevenue $p2ConsensusNetIncome $o1P2

"CONSENSUS|P1|Revenue=$p1ConsensusRevenue|NetIncome=$p1ConsensusNetIncome|EPS=$p1ConsensusEps"
"CONSENSUS|P2|Revenue=$p2ConsensusRevenue|NetIncome=$p2ConsensusNetIncome|EPS=$p2ConsensusEps"
"MODEL|P1|WeightedRevenue=$weightedP1Revenue|WeightedNI=$weightedP1NetIncome|WeightedEPS=$($weightedP1NetIncome/$Shares)|O1Revenue=$($o1P1.Revenue)|O1NI=$($o1P1.NetIncomeCommon)|O1EPS=$($o1P1.NetIncomeCommon/$Shares)"
"MODEL|P2|WeightedRevenue=$weightedP2Revenue|WeightedNI=$weightedP2NetIncome|WeightedEPS=$($weightedP2NetIncome/$Shares)|O1Revenue=$($o1P2.Revenue)|O1NI=$($o1P2.NetIncomeCommon)|O1EPS=$($o1P2.NetIncomeCommon/$Shares)"
"GAP|P1|Gap=$($gapP1.Gap)|Basis=$($gapP1.Basis)|Scale=$($gapP1.Scale)|MarginResidual=$($gapP1.MarginResidual)|Check=$(($gapP1.Basis+$gapP1.Scale+$gapP1.MarginResidual)-$gapP1.Gap)"
"GAP|P2|Gap=$($gapP2.Gap)|Basis=$($gapP2.Basis)|Scale=$($gapP2.Scale)|MarginResidual=$($gapP2.MarginResidual)|Check=$(($gapP2.Basis+$gapP2.Scale+$gapP2.MarginResidual)-$gapP2.Gap)"

foreach ($key in $probabilities.Keys) {
    "VALUE|$key|Current=$($currentValues[$key])|Rate950=$($rateSonde[$key])|Rate950Effect=$($rateSonde[$key]-$currentValues[$key])|Growth30=$($growthSonde[$key])|Growth30Effect=$($growthSonde[$key]-$currentValues[$key])|Shares12348=$($shareSonde[$key])|Shares12348Effect=$($shareSonde[$key]-$currentValues[$key])|Rate973=$($rateHenry[$key])|Rate973Effect=$($rateHenry[$key]-$currentValues[$key])|Horizon6=$($horizonSix[$key])|HorizonEffect=$($horizonSix[$key]-$currentValues[$key])|Growth75=$($growthHenry[$key])|Growth75Effect=$($growthHenry[$key]-$currentValues[$key])|RONIC3249=$($ronicHenry[$key])|RONICEffect=$($ronicHenry[$key]-$currentValues[$key])|Shares12211=$($shareHenry[$key])|Shares12211Effect=$($shareHenry[$key]-$currentValues[$key])"
}

$weightedCurrent = Get-Weighted $currentValues
$weightedRate = Get-Weighted $rateHenry
$weightedRateSonde = Get-Weighted $rateSonde
$weightedHorizon = Get-Weighted $horizonSix
$weightedGrowth = Get-Weighted $growthHenry
$weightedGrowthSonde = Get-Weighted $growthSonde
$weightedRonic = Get-Weighted $ronicHenry
$weightedShares = Get-Weighted $shareHenry
$weightedSharesSonde = Get-Weighted $shareSonde
"WEIGHTED|Current=$weightedCurrent|Rate950=$weightedRateSonde|Rate950Effect=$($weightedRateSonde-$weightedCurrent)|Growth30=$weightedGrowthSonde|Growth30Effect=$($weightedGrowthSonde-$weightedCurrent)|Shares12348=$weightedSharesSonde|Shares12348Effect=$($weightedSharesSonde-$weightedCurrent)|Rate973=$weightedRate|Rate973Effect=$($weightedRate-$weightedCurrent)|Horizon6=$weightedHorizon|HorizonEffect=$($weightedHorizon-$weightedCurrent)|Growth75=$weightedGrowth|Growth75Effect=$($weightedGrowth-$weightedCurrent)|RONIC3249=$weightedRonic|RONICEffect=$($weightedRonic-$weightedCurrent)|Shares12211=$weightedShares|Shares12211Effect=$($weightedShares-$weightedCurrent)"
