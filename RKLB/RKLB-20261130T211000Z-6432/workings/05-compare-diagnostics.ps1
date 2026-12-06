
$ErrorActionPreference = 'Stop'

# Outside inputs are for diagnostics only, as retrieved 2026-11-30.
# MarketScreener, Projected Income Statement, annual and quarterly, USDm.
$sourceConsensus = [ordered]@{
    AnnualSales = [decimal[]]@(984.2,1343,1762)
    AnnualNI = [decimal[]]@(-198.5,-67.36,51.5)
    Q4FY26Sales = [decimal]'282.7'
    Q4FY26NI = [decimal]'-19.81'
    Q4FY27Sales = [decimal]'385.1'
    Q4FY27NI = [decimal]'-7.412'
    Q1Q2Q3FY28Sales = [decimal[]]@(394.6,441.2,459.7)
    Q1Q2Q3FY28NI = [decimal[]]@(.4125,17.73,24.12)
}
[decimal]$swsRate = '0.0816'
[decimal]$swsGrowth = '0.0391'
[decimal]$swsBasicShares = '632.020915'
[decimal]$grizzlyRk = '0.115'
[decimal]$grizzlyIr = '0.095'
[decimal]$grizzlyG = '0.03'
[decimal]$grizzlyExisting = '668.43'
[decimal]$grizzlyDealStock = '42.463392'
[decimal]$evercoreRate = '0.165'
[decimal]$evercoreExit = '30'
[decimal]$evercoreTrading27 = '40'
[decimal]$evercoreTrading28 = '30'
[decimal]$rocketSeptemberLiquid = '4703.849'
[decimal]$outsideFY27NetCash = '4224'
[decimal]$testDivisor = 1
1..2 | ForEach-Object { $testDivisor *= [decimal]'1.10' }
if (121 / $testDivisor -ne 100 -or 12 / [decimal]3 -ne 4) { throw 'Known timing and discount checks failed.' }

# Read the Refute audit functions and inputs without executing its report code.
$refutePath = Join-Path $PSScriptRoot '04-refute-dcf.ps1'
$engine = ((Get-Content -Raw -LiteralPath $refutePath) -split '(?m)^\[decimal\]\$grossRecovery',2)[0]
$engine = $engine.Replace('[int]$correction) {','[int]$correction, [bool]$fullYear, [decimal]$dealStockOverride) {')
$engine = $engine.Replace('$claim = 1 / (1 + ($irTargetShares * $exchangeRatio + $targetAwards * $exchangeRatio * 2) / $existingShares)', @'
[decimal]$issued = $irTargetShares * $exchangeRatio + $targetAwards * $exchangeRatio * 2
        if ($dealStockOverride -gt 0) { $issued = $dealStockOverride }
        $claim = $existingShares / ($existingShares + $issued)
'@)
$engine = $engine.Replace('$irYearPart = [decimal]5 / 12; $decShare = [decimal]1 / 3','if (-not $fullYear) { $irYearPart = [decimal]5 / 12 }; $decShare = [decimal]1 / 3')
$engine = $engine.Replace('[decimal]$annualDivisor = 1', "[decimal]`$previousTargetCashAndWc = 0`n    [decimal]`$annualDivisor = 1")
$engine = $engine.Replace('[decimal]$targetDeltaCashAndWc = 0','[decimal]$targetDeltaCashAndWc = 0; [decimal]$targetCashAndWc = 0')
$engine = $engine.Replace('$closeCashAndWc += $irRunRate * ($irMinRate + $irWcRate)', @'
$targetCashAndWc = $irRunRate * ($irMinRate + $irWcRate)
            $closeCashAndWc += $targetCashAndWc
            $targetDeltaCashAndWc = $targetCashAndWc - $previousTargetCashAndWc
'@)
$engine = $engine.Replace('[decimal]$preClose = 0','[decimal]$preClose = 0; [decimal]$preCloseNI = 0')
$engine = $engine.Replace('$flowToCurrentOwners += (1 - $claim) * $preClose', @'
[decimal]$decNI = ($qEbit - $qSales * $rkCashTaxFloor) / 3 + ($projectInterestIncome - $rkInterest) / 12
            $preCloseNI = $decNI + ($rkNi - $decNI) * 6 / 11
            if ($fullYear) { $preClose = 0; $preCloseNI = 0 }
            $flowToCurrentOwners += (1 - $claim) * $preClose
'@)
$engine = $engine.Replace('        $resultRows.Add([pscustomobject]@{', @'
        [decimal]$targetInvestment = $irCapex - $irDep + $targetDeltaCashAndWc
        [decimal]$targetOwnerFlow = $irNi - $targetInvestment + $targetInvestment * $financeRatio
        [decimal]$targetLegacyFlow = $targetOwnerFlow * $claim
        $previousTargetCashAndWc = $targetCashAndWc
        [decimal]$holderNI = ($rkNi + $irNi) * $claim + $preCloseNI * (1 - $claim)
        $resultRows.Add([pscustomobject]@{
'@)
$engine = $engine.Replace('Period=$year; Sales=$revenue;', 'Period=$year; Sales=$revenue; RkNI=$rkNi; IrNI=$irNi; HolderNI=$holderNI; RkLegacy=$flowToCurrentOwners-$targetLegacyFlow; IrLegacy=$targetLegacyFlow;')
$engine = $engine.Replace('TermGap=$termGap;', 'TermGap=$termGap; RkEndDebt=$rkDebt; IrEndDebt=$targetDebt; EndCustomerFinance=$project*$projectYield;')

$engine = $engine.Replace('$irState = @{ Carry=$targetLegacyNol; Credit=$targetCredits }', @'
$irState = @{ Carry=$targetLegacyNol; Credit=$targetCredits }
    $rocketFirmTax = @{ Carry=$rkIndefiniteNol; Finite=$rkFiniteNol }
    $targetFirmTax = @{ Carry=$targetLegacyNol; Credit=$targetCredits }
'@)
$engine = $engine.Replace('[decimal]$targetInvestment = $irCapex - $irDep + $targetDeltaCashAndWc', @'
[decimal]$targetInvestment = $irCapex - $irDep + $targetDeltaCashAndWc
        [decimal]$rocketAfterFirmTax = $rkProjectProfit - (Get-AuditTax $rkSales $rkProjectProfit $false $rkYearPart $year $rocketFirmTax)
        [decimal]$targetAfterFirmTax = $irEbit - (Get-AuditTax $irSales $irEbit $true $irYearPart $year $targetFirmTax)
        [decimal]$rocketFirmFlow = ($rocketAfterFirmTax - $investment + $targetInvestment) * $claim + $mergerFlow
        [decimal]$targetFirmFlow = ($targetAfterFirmTax - $targetInvestment) * $claim
        if ($s.close -and $i -eq 0) {
            $rocketFirmFlow -= $targetDebt * $claim
            if (-not $fullYear) {
                [decimal]$decemberFirm = ($qEbit - $qSales * $rkCashTaxFloor) / 3 + $projectInterestIncome / 12 - ($q4.Capex - $q4.DA + $q4.WorkingUse) / 3
                [decimal]$preCloseFirm = $decemberFirm + ($rocketAfterFirmTax - $investment + $targetInvestment - $decemberFirm) * 6 / 11
                $rocketFirmFlow += (1 - $claim) * $preCloseFirm
            }
        }
'@)
$engine = $engine.Replace('IrLegacy=$targetLegacyFlow;', 'IrLegacy=$targetLegacyFlow; RkFirm=$rocketFirmFlow; IrFirm=$targetFirmFlow;')
. ([scriptblock]::Create($engine))

function Get-ConsensusPeriod($yearSales,$yearNI,$decemberInSales,$decemberInNI,$decemberOutSales,$decemberOutNI) {
    [decimal]$sales = $yearSales + ($decemberInSales - $decemberOutSales) / 3
    [decimal]$income = $yearNI + ($decemberInNI - $decemberOutNI) / 3
    [pscustomobject]@{Sales=$sales; NI=$income; EPS=$income/$existingShares}
}
[decimal]$q4FY28Sales = $sourceConsensus.AnnualSales[2]
[decimal]$q4FY28NI = $sourceConsensus.AnnualNI[2]
foreach ($quarter in $sourceConsensus.Q1Q2Q3FY28Sales) { $q4FY28Sales -= $quarter }
foreach ($quarter in $sourceConsensus.Q1Q2Q3FY28NI) { $q4FY28NI -= $quarter }
$consensus = @(
    (Get-ConsensusPeriod $sourceConsensus.AnnualSales[1] $sourceConsensus.AnnualNI[1] $sourceConsensus.Q4FY26Sales $sourceConsensus.Q4FY26NI $sourceConsensus.Q4FY27Sales $sourceConsensus.Q4FY27NI),
    (Get-ConsensusPeriod $sourceConsensus.AnnualSales[2] $sourceConsensus.AnnualNI[2] $sourceConsensus.Q4FY27Sales $sourceConsensus.Q4FY27NI $q4FY28Sales $q4FY28NI)
)
$cases = [ordered]@{}
foreach ($id in $scenarios.Keys) { $cases[$id] = Invoke-Audit $scenarios[$id] $rate $false $false 5 $false 0 }
[decimal]$openingValue = 0
[decimal]$solventProbability = 0
foreach ($id in $cases.Keys) {
    $openingValue += $scenarios[$id].prob * $cases[$id].Value
    $solventProbability += $scenarios[$id].prob
}
[decimal]$sepProFormaNetCash = $rocketSeptemberLiquid + $irCashAtClose + $irOtherInvestmentAtClose - $dealCash - $irDebtAtClose - $rkOpening.Debt
'September pro forma net cash before post-date costs={0:F6}; aggregator FY27 net cash={1:F6}' -f $sepProFormaNetCash,$outsideFY27NetCash
foreach ($id in $scenarios.Keys) {
    $scenario = $scenarios[$id]
    $p2 = $cases[$id].Shell[1]
    [decimal]$rkDa = $p2.RkSales*$scenario.dep[1] + $rkAmort[1]
    [decimal]$rkSbcEstimate = $p2.RkSales*$rkSbc[1]
    'P2 approximate standalone adjusted EBITDA {0}: {1:F6}' -f $id,($p2.RkEbit+$rkDa+$rkSbcEstimate)
}
if ($solventProbability + $distress.Prob -ne 1 -or [math]::Abs($openingValue-[decimal]'4.399025174') -gt [decimal]'0.000000001') {
    throw 'Starting value or total probabilities differ from Refute.'
}
'Consensus FY28 Q4 residual sales={0:F6} net income={1:F6}; existing shares={2:F6}' -f $q4FY28Sales,$q4FY28NI,$existingShares
for ($i = 0; $i -lt 2; $i++) {
    [decimal]$weightedSales = 0
    [decimal]$weightedNI = 0
    [decimal]$weightedHolders = 0
    [decimal]$weightedRocketSales = 0
    foreach ($id in $cases.Keys) {
        $row = $cases[$id].Shell[$i]
        $weight = $scenarios[$id].prob
        $weightedSales += $weight * $row.Sales
        $weightedNI += $weight * $row.NI
        $weightedHolders += $weight * $row.HolderNI
        $weightedRocketSales += $weight * $row.RkSales
    }
    $b = $cases.B.Shell[$i]
    $outside = $consensus[$i]
    [decimal]$gap = $outside.NI - $b.NI
    [decimal]$scale = ($outside.Sales - $b.Sales) * $b.NI / $b.Sales
    'Consensus P{0} sales={1:F6} net={2:F6} eps={3:F6}' -f ($i+1),$outside.Sales,$outside.NI,$outside.EPS
    'Conditional P{0} sales={1:F6} net={2:F6} eps={3:F6} holderNet={4:F6} holderEps={5:F6} rocketSales={6:F6}' -f
        ($i+1),($weightedSales/$solventProbability),($weightedNI/$solventProbability),($weightedNI/$solventProbability/$existingShares),
        ($weightedHolders/$solventProbability),($weightedHolders/$solventProbability/$existingShares),($weightedRocketSales/$solventProbability)
    'Network Anchor P{0} sales={1:F6} net={2:F6} eps={3:F6} RkSales={4:F6} TargetSales={5:F6} RkNI={6:F6} TargetNI={7:F6} holderNI={8:F6} holderEps={9:F6}' -f
        ($i+1),$b.Sales,$b.NI,($b.NI/$existingShares),$b.RkSales,$b.IrSales,$b.RkNI,$b.IrNI,$b.HolderNI,($b.HolderNI/$existingShares)
    'Gaps P{0} total={1:F6} scale={2:F6} unallocated basis plus margin={3:F6}; B margin={4:P6}' -f ($i+1),$gap,$scale,($gap-$scale),($b.NI/$b.Sales)
}

function Get-StudyValue([decimal]$discountRocket, [decimal]$discountIridium, [decimal]$overrideRocketGrowth,
    [decimal]$overrideIridiumGrowth, [int]$explicitHorizon, [bool]$directFlow,
    [bool]$fullYear, [decimal]$departingExisting, [decimal]$additionOverride, [decimal]$exitMultiple, [bool]$unlevered = $false, [bool]$excludeExcessLine = $false) {
    if ($departingExisting -gt 0) { $existingShares = $departingExisting }
    [decimal]$weightedValue = 0
    foreach ($id in $scenarios.Keys) {
        $s = $scenarios[$id]
        $base = Invoke-Audit $s $rate $false $false 5 $fullYear $additionOverride
        [decimal]$growthRocket = $s.g
        [decimal]$growthIridium = $s.g
        if ($overrideRocketGrowth -gt 0) { $growthRocket = $overrideRocketGrowth }
        if ($overrideIridiumGrowth -gt 0) { $growthIridium = $overrideIridiumGrowth }
        [decimal]$rocketDivisor = 1
        [decimal]$iridiumDivisor = 1
        [decimal]$flowsPV = $excess
        if ($unlevered) { $flowsPV -= $rkOpening.Debt }
        if ($excludeExcessLine) { $flowsPV -= $excess }
        [decimal]$netAttribution = $base.Claim
        [int]$explicitYears = [math]::Min($explicitHorizon,10)
        for ($i = 0; $i -lt $explicitYears; $i++) {
            $rocketDivisor *= 1 + $discountRocket
            $iridiumDivisor *= 1 + $discountIridium
            if ($unlevered) {
                $flowsPV += $base.Shell[$i].RkFirm / $rocketDivisor + $base.Shell[$i].IrFirm / $iridiumDivisor
            } else {
                $flowsPV += $base.Shell[$i].RkLegacy / $rocketDivisor + $base.Shell[$i].IrLegacy / $iridiumDivisor
            }
        }
        if ($exitMultiple -gt 0) {
            $last = $base.Shell[$explicitYears-1]
            $flowsPV += ($last.Sales * $exitMultiple - $last.Debt) * $netAttribution / $rocketDivisor
        } else {
            # A shorter explicit display horizon rolls the known years into continuation at the same rates.
            for ($i = $explicitYears; $i -lt 10; $i++) {
                $rocketDivisor *= 1 + $discountRocket
                $iridiumDivisor *= 1 + $discountIridium
                if ($unlevered) {
                $flowsPV += $base.Shell[$i].RkFirm / $rocketDivisor + $base.Shell[$i].IrFirm / $iridiumDivisor
            } else {
                $flowsPV += $base.Shell[$i].RkLegacy / $rocketDivisor + $base.Shell[$i].IrLegacy / $iridiumDivisor
            }
            }
            $last = $base.Shell[9]
            [decimal]$rocketPretax = $last.RkEbit * (1 + $growthRocket) + $base.EndCustomerFinance - $base.RkEndDebt * $rkCoupon
            [decimal]$iridiumPretax = $last.IrEbit * (1 + $growthIridium) - $base.IrEndDebt * $irCoupon
            [decimal]$rkStat = $federalTax + $rkOtherTax
            [decimal]$irStat = $federalTax + $irOtherTax
            [decimal]$rkTermOp = $last.RkEbit * (1 + $growthRocket) + $base.EndCustomerFinance
            [decimal]$irTermOp = $last.IrEbit * (1 + $growthIridium)
            [decimal]$rocketNopat = $rkTermOp - [math]::Max([decimal]0,$rkTermOp) * $rkStat
            [decimal]$iridiumNopat = $irTermOp - [math]::Max([decimal]0,$irTermOp) * $irStat
            # Hold the return on incremental capital at Refute's 9.34% for single-convention rate tests.
            [decimal]$rocketCF = ($rocketPretax - [math]::Max([decimal]0,$rocketPretax) * $rkStat -
                (1 - $financeRatio) * $growthRocket / $rate * $rocketNopat) * $netAttribution
            [decimal]$iridiumCF = ($iridiumPretax - [math]::Max([decimal]0,$iridiumPretax) * $irStat -
                (1 - $financeRatio) * $growthIridium / $rate * $iridiumNopat) * $netAttribution
            if ($unlevered) {
                $rocketCF = $rocketNopat * (1 - $growthRocket / $rate) * $netAttribution
                $iridiumCF = $iridiumNopat * (1 - $growthIridium / $rate) * $netAttribution
            }
            if ($directFlow) {
                $rocketCF = $last.RkLegacy * (1 + $growthRocket)
                $iridiumCF = $last.IrLegacy * (1 + $growthIridium)
            }
            for ($i = 10; $i -lt $explicitHorizon; $i++) {
                $rocketDivisor *= 1 + $discountRocket
                $iridiumDivisor *= 1 + $discountIridium
                $flowsPV += $rocketCF / $rocketDivisor + $iridiumCF / $iridiumDivisor
                $rocketCF *= 1 + $growthRocket
                $iridiumCF *= 1 + $growthIridium
            }
            $flowsPV += $rocketCF / ($discountRocket - $growthRocket) / $rocketDivisor
            $flowsPV += $iridiumCF / ($discountIridium - $growthIridium) / $iridiumDivisor
        }
        $weightedValue += $s.prob * [math]::Max([decimal]0,$flowsPV) / $existingShares
    }
    $weightedValue
}

function Write-Bridge($name, [decimal[]]$values) {
    [decimal]$previous = $openingValue
    for ($i = 0; $i -lt $values.Length; $i++) {
        '{0} step {1}: level={2:F9} increment={3:F9}' -f $name,($i + 1),$values[$i],($values[$i] - $previous)
        $previous = $values[$i]
    }
}
[decimal]$studyCheck = Get-StudyValue $rate $rate 0 0 10 $false $false 0 0 0
if ([math]::Abs($studyCheck - $openingValue) -gt [decimal]'0.00000001') { throw "Diagnostic engine failed to reproduce Refute: $studyCheck / $openingValue." }
Write-Bridge 'Simply Wall St' @(
    (Get-StudyValue $swsRate $swsRate 0 0 10 $false $false 0 0 0)
    (Get-StudyValue $swsRate $swsRate $swsGrowth $swsGrowth 10 $false $false 0 0 0)
    (Get-StudyValue $swsRate $swsRate $swsGrowth $swsGrowth 10 $true $false 0 0 0)
    (Get-StudyValue $swsRate $swsRate $swsGrowth $swsGrowth 10 $true $false $swsBasicShares 0 0)
    (Get-StudyValue $swsRate $swsRate $swsGrowth $swsGrowth 10 $true $false $swsBasicShares 0 0 $false $true)
)
Write-Bridge 'Grizzly Bulls' @(
    (Get-StudyValue $grizzlyRk $rate 0 0 10 $false $false 0 0 0)
    (Get-StudyValue $grizzlyRk $grizzlyIr 0 0 10 $false $false 0 0 0)
    (Get-StudyValue $grizzlyRk $grizzlyIr $grizzlyG 0 10 $false $false 0 0 0)
    (Get-StudyValue $grizzlyRk $grizzlyIr $grizzlyG 0 14 $false $false 0 0 0)
    (Get-StudyValue $grizzlyRk $grizzlyIr $grizzlyG 0 14 $false $true 0 0 0)
    (Get-StudyValue $grizzlyRk $grizzlyIr $grizzlyG 0 14 $false $true $grizzlyExisting 0 0)
    (Get-StudyValue $grizzlyRk $grizzlyIr $grizzlyG 0 14 $false $true $grizzlyExisting $grizzlyDealStock 0)
    (Get-StudyValue $grizzlyRk $grizzlyIr $grizzlyG 0 14 $false $true $grizzlyExisting $grizzlyDealStock 0 $true)
)
Write-Bridge 'Evercore future value' @(
    (Get-StudyValue $evercoreRate $evercoreRate 0 0 10 $false $false 0 0 0)
    (Get-StudyValue $evercoreRate $evercoreRate 0 0 5 $false $false 0 0 0)
    (Get-StudyValue $evercoreRate $evercoreRate 0 0 5 $false $false 0 0 $evercoreExit)
)
Write-Bridge 'Evercore FY27 trading comps diagnostic' @(
    (Get-StudyValue $rate $rate 0 0 1 $false $false 0 0 $evercoreTrading27)
)
Write-Bridge 'Evercore FY28 trading comps diagnostic' @(
    (Get-StudyValue $rate $rate 0 0 2 $false $false 0 0 $evercoreTrading28)
)

