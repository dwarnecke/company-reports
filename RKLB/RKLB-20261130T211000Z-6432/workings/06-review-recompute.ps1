
# Read the disclosed Model inputs only; the calculations below rebuild every schedule.
$inputsPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$modelInputText = (Get-Content -Raw -LiteralPath $inputsPath) -split '(?m)^function Get-Capital',2
. ([scriptblock]::Create($modelInputText[0]))

# Corrections in 04-refute.md order, USD millions and millions of shares.
[decimal]$reviewSepAwards = '4.282'
[decimal]$reviewFinanceReceivableCurrent = '11.550'
[decimal]$reviewQuarterFinanceIncome = '0.630'
[decimal]$reviewActiveYield = 4 * $reviewQuarterFinanceIncome / ($rkOpening.ProjectLoans + $reviewFinanceReceivableCurrent)
[decimal]$reviewCurrentLoanMix = $reviewFinanceReceivableCurrent / $rkOpening.ProjectLoans
# Management forecast in the 424B3, fiscal years 2030 through 2035.
$forecastEbitda = [decimal[]]@(748,814,880,928,977,1024)
$forecastUnlevCash = [decimal[]]@(529,-21,28,66,103,135)
[decimal]$baseDifference = $forecastEbitda[0] - $forecastUnlevCash[0]
[decimal[]]$timingInputs = [decimal[]]::new(5)
[decimal]$timingDenominator = 0
for ($i=0; $i -lt 5; $i++) {
    $timingInputs[$i] = $forecastEbitda[$i+1] - $forecastUnlevCash[$i+1] - $baseDifference
    $timingDenominator += $timingInputs[$i]
}

# Independently check two numeric source comparisons at the center of R1 and R2.
[decimal]$awardsFromRoll = [decimal]'4.049' + [decimal]'2.272' - [decimal]'0.255' - [decimal]'1.784'
if ($awardsFromRoll -ne $reviewSepAwards) { throw 'Iridium award roll-forward failed.' }
[decimal]$historicalTargetCapital = (
    $ir24.Equity + $ir24.Debt - $ir24.Liquid - $ir24.Investment + $ir24.Sales*$irMinRate +
    $ir25.Equity + $ir25.Debt - $ir25.Liquid - $ir25.Investment + $ir25.Sales*$irMinRate
) / 2
[decimal]$steadyFleet = [decimal]3000 / [decimal]'17.5'
[decimal]$nonFleetAllowanceAtPremium = [decimal]'235.980'*(1-$federalTax-$irOtherTax) + [decimal]'210.207' -
    $moatReturn*$historicalTargetCapital - $steadyFleet
if ($nonFleetAllowanceAtPremium -ge 0) { throw 'Fixture for R2 no longer demonstrates the cycle spending gap.' }

$publishedValues = @{ A=[decimal]'5.2036'; B=[decimal]'3.0489'; C=[decimal]'1.2843'; D=[decimal]'7.2842'; E=[decimal]'6.9028'; F=[decimal]'5.5918'; G=[decimal]'0' }
$publishedSensitivities = @{
    A=[decimal[]]@(5.9629,4.6155,5.1615,3.9432); B=[decimal[]]@(3.2798,2.8725,3.0279,2.3321)
    C=[decimal[]]@(1.2588,1.3175,1.2714,0.0935); D=[decimal[]]@(7.8009,6.8921,7.2614,5.7447)
    E=[decimal[]]@(7.1497,6.7126,6.8943,6.4783); F=[decimal[]]@(5.6152,5.5787,5.5902,4.8763)
}
$publishedEffects=[decimal[]]@(0.000263,-0.129135,-0.000103,-0.042905,0.095579)
# Balance sheet and operating inputs of Rocket Lab and Iridium are from their September 2026 10-Qs.
[decimal]$reviewSepCapital = 0
foreach ($k in @('MinCash','Working','Ppe','Intangible','Goodwill','Other')) { $reviewSepCapital += $rkOpening[$k] }
[decimal]$reviewDebtShare = $rkOpening.Debt / $reviewSepCapital
[decimal]$q4Sales = $q4.Electron + $q4.Haste + $q4.Systems
[decimal]$q4Ebit = $q4.Gross - $q4.Research - $q4.Overhead
[decimal]$q4NetInvestment = $q4.Capex - $q4.DA + $q4.WorkingUse
[decimal]$reviewExcess = $rkOpening.Liquid - $rkOpening.MinCash + [decimal]2 / 3 *
    ($q4Ebit - $q4Sales * $rkCashTaxFloor - $q4NetInvestment + $q4.QuarterlySBC + $q4.NetInterest)
[decimal]$reviewOpeningCapital = $reviewSepCapital + $q4NetInvestment * 2 / 3
[decimal]$reviewOpeningCashWc = $rkOpening.MinCash + $rkOpening.Working + $q4.WorkingUse * 2 / 3
[decimal]$check = 121
for ($i=0; $i -lt 2; $i++) { $check /= [decimal]'1.10' }
if ($check -ne 100) { throw 'Known discount test failed.' }

function Get-AfterTaxOperatingIncome([decimal]$earnings,[decimal]$statutoryRate) {
    $earnings - [math]::Max([decimal]0,$earnings) * $statutoryRate
}

function Rebuild-Valuation($case,[int]$changes,[decimal]$discount,[bool]$fixedRatios,[bool]$cashOnly) {
    [decimal]$rocketRate = $federalTax + $rkOtherTax
    [decimal]$targetRate = $federalTax + $irOtherTax
    [decimal]$terminalReturn = $discount
    [decimal]$baseReturn = $rate
    if ($case.rPlus -and $changes -lt 2) { $terminalReturn = $moatReturn; $baseReturn = $moatReturn }
    [decimal]$acquiredShares = $irTargetAwards
    if ($changes -ge 1) { $acquiredShares = $reviewSepAwards }
    [decimal]$legacy = 1
    if ($case.close) {
        [decimal]$sharesAdded = $exchangeRatio * ($irTargetShares + 2 * $acquiredShares)
        $legacy = $existingShares / ($existingShares + $sharesAdded)
    }
    [decimal]$reviewYield = 0
    if ($changes -ge 5) { $reviewYield = $reviewActiveYield * (1 + $reviewCurrentLoanMix) }
    [decimal]$lendRatio = $reviewDebtShare
    if ($cashOnly) { $lendRatio = 0 }
    [decimal]$rkNol = $rkIndefiniteNol
    [decimal]$rkOldNol = $rkFiniteNol
    [decimal]$irNol = $targetLegacyNol
    [decimal]$irCredit = $targetCredits
    [decimal]$rkDebt = $rkOpening.Debt
    [decimal]$irDebt = 0
    [decimal]$rkCashWc = $reviewOpeningCashWc
    [decimal]$irCashWc = 0
    [decimal]$loans = $rkOpening.ProjectLoans
    [decimal]$service = $case.seed
    [decimal]$network = $case.ip
    [decimal]$launchPriceFactor = 1
    [decimal]$capital = $reviewOpeningCapital
    [decimal]$equity = $capital - $rkDebt
    [decimal]$discountDivisor = 1
    [decimal]$explicitPresentValue = 0
    $prior = [System.Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$rocketFraction = 1
        [decimal]$targetFraction = 1
        [decimal]$stub = 0
        [decimal]$shareTransaction = 0
        [decimal]$dealCapital = 0
        if ($i -eq 0) { $rocketFraction = [decimal]11 / 12; $targetFraction = [decimal]5 / 12; $stub = [decimal]1 / 3 }
        [decimal]$smallLaunch = $launchPriceFactor * ($case.e[$i]*$electronPrice + $case.h[$i]*$hastePrice)
        [decimal]$mediumLaunch = $case.n[$i]*$neutronPrices[$i]
        $service *= 1 + $case.s[$i]
        [decimal]$annualRocket = $smallLaunch + $mediumLaunch + $service
        [decimal]$rocketRevenue = $annualRocket * $rocketFraction + $q4Sales * $stub
        [decimal]$targetRevenue = 0
        [decimal]$rocketProfit = $rocketFraction * ($smallLaunch * $case.lg[$i] +
            $mediumLaunch * $case.ng[$i] + $service * $case.sg[$i] - $case.rd[$i] - $annualRocket * $case.ga[$i]) + $stub * $q4Ebit
        [decimal]$targetProfit = 0
        [decimal]$rocketDa = ($annualRocket*$case.dep[$i] + $rkAmort[$i])*$rocketFraction + $q4.DA*$stub
        [decimal]$targetDa = 0
        [decimal]$rocketCapex = $annualRocket*$case.cap[$i]*$rocketFraction + $q4.Capex*$stub
        [decimal]$targetCapex = 0
        [decimal]$newRocketWc = $annualRocket * ($rkMinRate + $case.wc[$i])
        [decimal]$newTargetWc = 0
        [decimal]$endLoanPortfolio = ($smallLaunch + $mediumLaunch) * $rkContractLoansRate
        if ($case.close) {
            $network *= 1 + $case.ig[$i]
            $targetRevenue = $network * $targetFraction
            $targetProfit = $targetRevenue * ($case.im[$i] - $irResearchRate - $irOverheadRate)
            $targetDa = $targetRevenue * $irDAratios[$i]
            $targetCapex = $case.ic[$i]*$targetFraction
            $newTargetWc = $network * ($irMinRate + $irWcRate)
            if ($changes -ge 4 -and $i -ge 4 -and $i -le 8) {
                [decimal]$normalFleet = $case.ic[3]
                [decimal]$totalUpgrade = 0
                for ($t=4; $t -le 8; $t++) { $totalUpgrade += $case.ic[$t] - $normalFleet }
                $targetCapex = $normalFleet + $totalUpgrade * $timingInputs[$i-4] / $timingDenominator
            }
            if ($i -eq 0) {
                [decimal]$networkCashFloor = $network * $irMinRate
                [decimal]$acquiredExcess = $irCashAtClose + $irOtherInvestmentAtClose - $networkCashFloor
                $irCashWc = $networkCashFloor + $irOpening.Working
                $irDebt = $irDebtAtClose
                $dealCapital = $irDebt + $nominalPurchaseEquity - $acquiredExcess
                $equity += $dealCapital - $irDebt
                $shareTransaction = $legacy * ($reviewExcess + $acquiredExcess - $dealCashUse) - $reviewExcess
            }
        }
        [decimal]$totalRevenue = $rocketRevenue + $targetRevenue
        if ($fixedRatios -and $i -ge $preFadePeriod) {
            $reference = $prior[[int]$preFadePeriod-1]
            [decimal]$currentScale = $totalRevenue / $reference.Sales
            $rocketProfit = $reference.Ebit * $currentScale - $targetProfit
            if ($case.close) {
                $targetDa = $targetRevenue * $reference.IrDa / $reference.IrSales
                $targetCapex = $targetRevenue * $reference.IrCap / $reference.IrSales
            }
            $rocketDa = $reference.Da * $currentScale - $targetDa
            $rocketCapex = $reference.Capex * $currentScale - $targetCapex
            $newRocketWc = $reference.EndWC * $currentScale - $newTargetWc
        }
        [decimal]$customerInterest = $loans * $reviewYield
        [decimal]$rocketInterestExpense = $rkDebt * $rkCoupon
        [decimal]$targetInterestExpense = $irDebt * $irCoupon * $targetFraction
        [decimal]$rocketTaxable = $rocketProfit + $customerInterest - $rocketInterestExpense
        [decimal]$targetTaxable = $targetProfit - $targetInterestExpense
        if ($i -eq 7) { $rkOldNol = 0 }
        [decimal]$rocketTaxes = $rocketRevenue * $rkCashTaxFloor
        if ($rocketTaxable -lt 0) {
            $rkNol -= $rocketTaxable * $postDateTaxLossRecognition
        } else {
            [decimal]$useFinite = [math]::Min($rocketTaxable,$rkOldNol)
            [decimal]$usePerpetual = [math]::Min($rkNol,($rocketTaxable-$useFinite)*$federalOffsetMax)
            $rkOldNol -= $useFinite
            $rkNol -= $usePerpetual
            $rocketTaxes = [math]::Max($rocketTaxes, $rocketTaxable*$rkOtherTax+($rocketTaxable-$useFinite-$usePerpetual)*$federalTax)
        }
        [decimal]$positiveTarget = [math]::Max([decimal]0,$targetTaxable)
        [decimal]$useTarget = [math]::Min($irNol,[math]::Min($positiveTarget*$federalOffsetMax,$targetNolAnnualMax*$targetFraction))
        $irNol -= $useTarget
        [decimal]$targetFederal = ($positiveTarget - $useTarget)*$federalTax
        [decimal]$credit = [math]::Min($irCredit,[math]::Min($targetFederal,$targetFraction))
        $irCredit -= $credit
        [decimal]$targetTaxes = [math]::Max($targetRevenue*$irCashTaxFloor,$targetFederal+$positiveTarget*$irOtherTax-$credit)
        [decimal]$rkIncome = $rocketTaxable - $rocketTaxes
        [decimal]$irIncome = $targetTaxable - $targetTaxes
        [decimal]$endWc = $newRocketWc + $newTargetWc
        [decimal]$growthMultiplier = 1 + $case.g
        [decimal]$nextRocketProfit = $rocketProfit*$growthMultiplier + $endLoanPortfolio*$reviewYield
        [decimal]$nextTargetProfit = $targetProfit*$growthMultiplier
        [decimal]$nextNopat = (Get-AfterTaxOperatingIncome $nextRocketProfit $rocketRate) +
            (Get-AfterTaxOperatingIncome $nextTargetProfit $targetRate)
        if ($i -eq 9 -and -not $fixedRatios) {
            [decimal]$netFixedBudget = ($nextNopat*$case.g/$baseReturn - ($endWc+$endLoanPortfolio)*$case.g) / $growthMultiplier
            if ($case.close) { $targetCapex = $netFixedBudget + $rocketDa + $targetDa - $rocketCapex }
            else { $rocketCapex = $netFixedBudget + $rocketDa }
        }
        [decimal]$settlement = 0
        if ($i -eq 1) { $settlement = $rkEarnout }
        [decimal]$rocketInvestment = $rocketCapex - $rocketDa + $newRocketWc - $rkCashWc + $endLoanPortfolio - $loans + $settlement
        [decimal]$targetInvestment = $targetCapex - $targetDa + $newTargetWc - $irCashWc
        [decimal]$newBorrowing = [math]::Max(-($rkDebt+$irDebt),$lendRatio*($rocketInvestment+$targetInvestment-$settlement))
        [decimal]$cashGenerated = $rkIncome+$irIncome-$rocketInvestment-$targetInvestment+$newBorrowing
        [decimal]$cashToOriginal = $legacy * $cashGenerated + $shareTransaction
        if ($case.close -and $i -eq 0) {
            [decimal]$rkCash = $rkIncome - $rocketInvestment + $lendRatio*$rocketInvestment
            [decimal]$beforeClosing = $rkCash * [decimal]7 / 12
            if ($changes -ge 3) {
                [decimal]$decemberCash = ($q4Ebit - $q4Sales*$rkCashTaxFloor - (1-$lendRatio)*$q4NetInvestment)/3 +
                    ($customerInterest-$rocketInterestExpense)/12
                $beforeClosing = $decemberCash + ($rkCash-$decemberCash)*6/11
            }
            $cashToOriginal += (1-$legacy)*$beforeClosing
        }
        $rkDebt += $newBorrowing
        $discountDivisor *= 1+$discount
        $explicitPresentValue += $cashToOriginal/$discountDivisor
        $capital += $dealCapital + $rocketInvestment + $targetInvestment
        $equity += $rkIncome+$irIncome-$cashGenerated
        if ([math]::Abs($capital-$rkDebt-$irDebt-$equity) -gt [decimal]'0.00000001') { throw "Operating balance failed, $($case.name) period $($i+1)." }
        $rkCashWc = $newRocketWc
        $irCashWc = $newTargetWc
        $loans = $endLoanPortfolio
        $prior.Add([pscustomobject]@{
            Sales=$totalRevenue; Ebit=$rocketProfit+$targetProfit; Da=$rocketDa+$targetDa; Capex=$rocketCapex+$targetCapex
            EndWC=$endWc; IrDa=$targetDa; IrCap=$targetCapex; IrSales=$targetRevenue; CashFlow=$cashGenerated
        })
        $launchPriceFactor *= 1 + $smallPriceRate
        if ($i -eq 9) {
            [decimal]$perpetuityNopat = $nextNopat
            [decimal]$perpetuityInvestment = $perpetuityNopat*$case.g/$terminalReturn
            [decimal]$implied = ($rocketCapex+$targetCapex-$rocketDa-$targetDa)*$growthMultiplier+($endWc+$loans)*$case.g
            if (-not $fixedRatios -and $discount -eq $rate -and [math]::Abs($implied-$perpetuityInvestment) -gt [decimal]'0.00000001') {
                throw "Terminal net investment mismatch in $($case.name)."
            }
            [decimal]$normalizedEquityIncome = (Get-AfterTaxOperatingIncome ($nextRocketProfit-$rkDebt*$rkCoupon) $rocketRate) +
                (Get-AfterTaxOperatingIncome ($nextTargetProfit-$irDebt*$irCoupon) $targetRate)
            [decimal]$terminalOwnerCash = $normalizedEquityIncome - $perpetuityInvestment*(1-$lendRatio)
            [decimal]$terminalPV = $legacy*$terminalOwnerCash / ($discount-$case.g) / $discountDivisor
            [decimal]$value = [math]::Max([decimal]0,$reviewExcess+$explicitPresentValue+$terminalPV)/$existingShares
            [pscustomobject]@{ Value=$value; ExplicitPV=$explicitPresentValue; TerminalPV=$terminalPV; Discount=$discountDivisor
                TerminalUse=$perpetuityInvestment; OwnerCash=$terminalOwnerCash; P1Cash=$prior[0].CashFlow }
        }
    }
}

$recon = [ordered]@{}
[decimal[]]$weighted = [decimal[]]::new(6)
foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    $recon[$id] = @(0..5 | ForEach-Object { Rebuild-Valuation $case $_ $rate $false $false })
    for ($i=0; $i -lt 6; $i++) { $weighted[$i] += $case.prob * $recon[$id][$i].Value }
    $value = $recon[$id][5]
    if ([math]::Round($value.Value,4) -ne $publishedValues[$id]) { throw "Base valuation mismatches published Refute and Compare rows for $id." }
    $sensitivities = @(
        (Rebuild-Valuation $case 5 ($rate-[decimal]'0.01') $false $false)
        (Rebuild-Valuation $case 5 ($rate+[decimal]'0.01') $false $false)
        (Rebuild-Valuation $case 5 $rate $false $true)
        (Rebuild-Valuation $case 5 $rate $true $false)
    )
    for ($i=0; $i -lt 4; $i++) {
        if ([math]::Round($sensitivities[$i].Value,4) -ne $publishedSensitivities[$id][$i]) { throw "Sensitivity $i mismatches Refute for $id." }
    }
    '{0}: P1 owner cash {1:F8}, explicit PV {2:F8}, terminal investment {3:F8}, terminal owner cash {4:F8}, terminal PV {5:F8}, value {6:F9}, agrees with published {7:F4}' -f
        $id,$value.P1Cash,$value.ExplicitPV,$value.TerminalUse,$value.OwnerCash,$value.TerminalPV,$value.Value,$publishedValues[$id]
}
[decimal]$grossAssets = $distress.Cash + $rkOpening.Ppe*$distress.RocketPpeRate + $irOpening.Ppe*$distress.IridiumPpeRate +
    ([decimal]'118.311'+[decimal]'124.361')*$distress.RocketReceivableRate + [decimal]'118.830' * $distress.IridiumReceivableRate +
    ([decimal]'280.885'+[decimal]'62.514')*$distress.InventoryRate + $rkOpening.Intangible*$distress.RocketIpRate +
    $irOpening.Intangible*$distress.IridiumIpRate
[decimal]$unfloored = $grossAssets-$rkOpening.Debt-$irDebtAtClose-$distress.PriorityClaims
[decimal]$divisorG = 1
for ($i=0; $i -lt $distress.Period; $i++) { $divisorG *= 1+$rate }
[decimal]$gValue = [math]::Max([decimal]0,$unfloored/$divisorG) / $existingShares
if ($gValue -ne $publishedValues.G) { throw 'Distress equity floor check failed.' }
'G gross assets {0:F8}, unfloored PV {1:F8}, published value {2:F4}' -f $grossAssets,($unfloored/$divisorG),$gValue
for ($i=0; $i -lt 5; $i++) {
    [decimal]$effect = $weighted[$i+1]-$weighted[$i]
    if ([math]::Round($effect,6) -ne $publishedEffects[$i]) { throw "Weighted finding R$($i+1) mismatch." }
    'R{0} weighted effect {1:F9}' -f ($i+1),$effect
}
'Excess assets {0:F6}; financing fraction {1:F12}; discount divisor P10 {2:F12}' -f $reviewExcess,$reviewDebtShare,$recon['A'][5].Discount

$docs = @{}
foreach ($stage in @('02-weigh','03-model','04-refute','05-compare')) {
    $docs[$stage] = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "..\$stage.md")
}
$outcomeRows = [System.Collections.Generic.List[object]]::new()
[decimal]$totalProbability = 0
[decimal]$centWeighted = 0
$arrow = [char]0x2192
$logPattern = '(?m)^\| R([1-5]) \| ([A-F]) \| ([0-9.]+) '+$arrow+' ([0-9.]+) \| \$([0-9.]+) '+$arrow+' \$([0-9.]+) \|\s*$'
$refuteChanges = [regex]::Matches($docs['04-refute'],$logPattern)
$logKeys = [System.Collections.Generic.HashSet[string]]::new()
foreach ($entry in $refuteChanges) {
    [int]$step = $entry.Groups[1].Value
    $id = $entry.Groups[2].Value
    $probability = $scenarios[$id].prob
    if ([decimal]$entry.Groups[3].Value -ne $probability -or [decimal]$entry.Groups[4].Value -ne $probability -or
        [decimal]$entry.Groups[5].Value -ne [math]::Round($recon[$id][$step-1].Value,2) -or
        [decimal]$entry.Groups[6].Value -ne [math]::Round($recon[$id][$step].Value,2) -or -not $logKeys.Add("$step/$id")) {
        throw "Invalid Refute change-log row R$step/$id."
    }
}
foreach ($id in (@($scenarios.Keys) + @('G'))) {
    $name = 'Distressed Restructuring'
    [decimal]$probability = $distress.Prob
    [decimal]$rawValue = $gValue
    if ($id -ne 'G') {
        $name = $scenarios[$id].name
        $probability = $scenarios[$id].prob
        $rawValue = $recon[$id][5].Value
        for ($step=1; $step -le 5; $step++) {
            if ([math]::Abs($recon[$id][$step].Value-$recon[$id][$step-1].Value) -gt [decimal]'0.00000001' -and -not $logKeys.Contains("$step/$id")) {
                throw "Missing log entry for R$step/$id."
            }
        }
    }
    $namePattern = [regex]::Escape($name)
    $weighRow = [regex]::Match($docs['02-weigh'],"(?m)^\| $id \| $namePattern \|[^|]+\| ([0-9.]+) \|")
    if (-not $weighRow.Success -or [decimal]$weighRow.Groups[1].Value -ne $probability) { throw "Weigh probability mismatch: $id." }
    foreach ($stage in @('03-model','04-refute','05-compare')) {
        $outcomePattern = '(?m)^\| {0} \| {1} \| ([0-9.]+) \| \$([0-9.]+) \|\s*$' -f $id,$namePattern
        $row = [regex]::Match($docs[$stage],$outcomePattern)
        [decimal]$expect = $publishedValues[$id]
        if ($stage -eq '03-model' -and $id -ne 'G') { $expect = [math]::Round($recon[$id][0].Value,4) }
        if (-not $row.Success -or [decimal]$row.Groups[1].Value -ne $probability -or [decimal]$row.Groups[2].Value -ne $expect) {
            throw "Outcome table does not reconcile: $stage, $id."
        }
    }
    [decimal]$stepSize = '0.05'
    if ($probability -lt [decimal]'0.10') { $stepSize = '0.01' }
    if ($probability % $stepSize -ne 0) { throw "Probability step invalid for $id." }
    [decimal]$rounded = [math]::Round($rawValue,2)
    $outcomeRows.Add([pscustomobject]@{Id=$id; name=$name; probability=$probability; fair_value=$rounded})
    $centWeighted += $probability*$rounded
    $totalProbability += $probability
}
if ([math]::Abs($totalProbability-1) -gt [decimal]'0.000000001' -or
    [math]::Round($centWeighted,2) -ne [math]::Round($weighted[5],2)) { throw 'Final total does not reconcile.' }
'Refute log rows checked: {0}; probability={1:F8}; unrounded weighted value={2:F9}; cent-table products={3:F9}; fair value={4:F2}' -f
    $refuteChanges.Count,$totalProbability,$weighted[5],$centWeighted,[math]::Round($weighted[5],2)
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$encodedRows = foreach ($row in $outcomeRows) {
    $encodedName = ConvertTo-Json -InputObject $row.name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        $encodedName,$row.probability.ToString('F2',$culture),$row.fair_value.ToString('F2',$culture)
}
$json = "[`n" + ($encodedRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed -isnot [array] -or $parsed.Count -ne $outcomeRows.Count) { throw 'JSON row count mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $item.name -cne $outcomeRows[$i].name -or [decimal]$item.probability -ne $outcomeRows[$i].probability -or
        [decimal]$item.fair_value -ne $outcomeRows[$i].fair_value) { throw "JSON row $i mismatch." }
}
$json

