Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: USD millions except rates, shares and per-share amounts.
[decimal]$treasury = 0.0492
[decimal]$erp = 0.0441
[decimal]$terminalGrowth = 0.04
[decimal]$taxRate = 0.21
[decimal]$shares = 271.590237
[decimal]$minimumCash = 100
[decimal]$reportedCash = 1936.114
[decimal]$reportedEquity = 2919.836
[decimal]$financingDebt = 63.926
[decimal]$o1TerminalReturn = 0.12
[decimal]$failureProbability = 0.15
[decimal]$oldO1Fy2027Services = 40
[decimal]$oldO2Fy2027Services = 30
[decimal]$newO1Fy2027Services = 45
[decimal]$newO2Fy2027Services = 50
[decimal]$failureClaims = 265.040
[decimal]$oldFailureReceivableBase = 83.124
[decimal]$filedRelatedPartyReceivable = 0.336
[decimal]$ppeRouRecoveryBase = 192.769
[decimal]$intangibleRecoveryBase = 101.027

[decimal]$known = 1.2 + 3.4
if ($known -ne 4.6) { throw 'Known decimal check failed.' }

function DecArray([string]$text) {
    return @($text.Split(',') | ForEach-Object { [decimal]::Parse($_, [Globalization.CultureInfo]::InvariantCulture) })
}
function MinDecimal([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function MaxDecimal([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function AbsDecimal([decimal]$a) { if ($a -lt 0) { return -$a }; return $a }
function Round2([decimal]$a) { return [decimal]::Round($a, 2, [MidpointRounding]::AwayFromZero) }

[decimal]$rate = $treasury + $erp
[decimal]$cashUse = ((229.912 + 64.705) / 273) * 55
[decimal]$excessAssets = $reportedCash - $cashUse - $minimumCash
[decimal]$bookEquityAtValuation = $reportedEquity - $cashUse
[decimal]$investedCapital = $bookEquityAtValuation + $financingDebt - $excessAssets
[decimal]$debtShare = $financingDebt / $investedCapital
[decimal]$openingNwc = 3.254 + 0.336 + 8.057 + 11.546 + 39.894 + 20.373 - 19.478 - (60.475 - 4.607 - 3.974 - 2.858) - 0.605
[decimal]$openingLongLived = 162.598 + 771.506 + 101.027 + 30.171 - 31.995
[decimal]$openingNetOperatingAssets = $minimumCash + $openingNwc + $openingLongLived
[decimal]$openingOwnerCapital = $openingNetOperatingAssets - $financingDebt
[decimal]$openingTaxShield = 54.546
if ((AbsDecimal ($openingNetOperatingAssets - $investedCapital)) -gt 0.000001) { throw 'Opening balance sheet does not reconcile.' }

[decimal]$q4Stub = (32.5 - 22.285) * 37 / 92
[decimal]$fy2027Fraction = 328 / 365

function New-ReviewScenario {
    param(
        [string]$id, [string]$name, [decimal]$probability,
        [decimal]$fyHardware, [decimal]$fyServices,
        [string]$hardwareGrowth, [string]$servicesGrowth, [string]$margin,
        [string]$da, [string]$capex, [string]$nwc, [string]$other
    )
    return [pscustomobject]@{
        Id=$id; Name=$name; Probability=$probability; FyHardware=$fyHardware; FyServices=$fyServices
        HardwareGrowth=(DecArray $hardwareGrowth); ServicesGrowth=(DecArray $servicesGrowth)
        Margin=(DecArray $margin); DaRatio=(DecArray $da); CapexRatio=(DecArray $capex)
        NwcRatio=(DecArray $nwc); OtherRatio=(DecArray $other)
    }
}

function New-ScenarioSet([decimal]$o1Services, [decimal]$o2Services) {
    return @(
        (New-ReviewScenario 'O1' 'Platform leader' 0.20 20 $o1Services `
            '1,.8,.7,.5,.35,.25,.18,.12,.06' '.7,.65,.55,.45,.35,.25,.18,.12,.06' `
            '-6,-3,-1.2,-.4,0,.08,.14,.18,.21,.22' '.7,.55,.4,.28,.2,.15,.12,.1,.09,.08' `
            '1.6,1,.7,.4,.25,.18,.14,.12,.11,.1' '.2,.18,.16,.14,.13,.12,.12,.12,.12,.12' `
            '.25,.15,.1,.07,.05,.04,.03,.025,.02,.02'),
        (New-ReviewScenario 'O2' 'Sovereign specialist' 0.35 15 $o2Services `
            '.3,.25,.2,.15,.1,.08,.06,.05,.04' '.35,.3,.25,.2,.15,.1,.08,.06,.04' `
            '-7,-4,-2,-1,-.4,-.1,.02,.05,.07,.08' '.7,.55,.4,.32,.25,.2,.17,.15,.13,.12' `
            '1.5,1,.7,.5,.35,.25,.2,.18,.16,.15' '.3,.28,.26,.24,.22,.2,.2,.2,.2,.2' `
            '.2,.15,.1,.08,.06,.05,.04,.03,.025,.02'),
        (New-ReviewScenario 'O3' 'Software survivor' 0.10 3 37 `
            '-.3,-.3,-.25,-.2,-.15,-.1,-.1,-.05,0' '.35,.35,.3,.25,.2,.15,.1,.07,.05' `
            '-6,-3,-1.2,-.4,0,.08,.14,.17,.18,.18' '.75,.5,.32,.22,.15,.1,.08,.065,.055,.05' `
            '.9,.5,.3,.2,.15,.1,.08,.07,.06,.06' '.15,.14,.13,.12,.11,.1,.1,.1,.1,.1' `
            '.2,.15,.1,.08,.06,.05,.04,.03,.025,.02'),
        (New-ReviewScenario 'O4' 'Modality displaced' 0.20 8 24 `
            '-.25,-.2,-.15,-.1,-.05,0,.02,.03,.03' '-.1,-.05,0,.02,.03,.04,.04,.03,.03' `
            '-6,-3.5,-2,-1.2,-.6,-.2,-.05,0,.01,.02' '.9,.7,.5,.35,.25,.15,.1,.08,.06,.05' `
            '.6,.3,.2,.15,.1,.08,.07,.06,.05,.05' '.3,.28,.25,.23,.22,.2,.2,.2,.2,.2' `
            '.1,.08,.06,.04,.03,.02,.015,.01,.01,.01')
    )
}

function Get-TerminalReturn([string]$id, [decimal]$discountRate) {
    if ($id -eq 'O1') { return $o1TerminalReturn }
    return $discountRate
}

function Invoke-IndependentDCF {
    param(
        [Parameter(Mandatory)]$scenario,
        [Parameter(Mandatory)][decimal]$discountRate,
        [Parameter(Mandatory)][decimal]$terminalReturn,
        [bool]$borrow = $true,
        [bool]$holdPreFade = $false,
        [bool]$correctTerminalMargin = $true
    )
    [decimal]$hardware = $scenario.FyHardware * $fy2027Fraction
    [decimal]$services = $q4Stub + $scenario.FyServices * $fy2027Fraction
    [decimal]$openingDebt = $financingDebt
    [decimal]$nwcBalance = $openingNwc
    [decimal]$longLived = $openingLongLived
    [decimal]$ownerCapital = $openingOwnerCapital
    [decimal]$taxShield = $openingTaxShield
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$maxBalanceError = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $hardware *= (1 + $scenario.HardwareGrowth[$i-1])
            $services *= (1 + $scenario.ServicesGrowth[$i-1])
        }
        [int]$ratioIndex = if ($holdPreFade -and $i -ge 7) { 6 } else { $i }
        [decimal]$revenue = $hardware + $services
        [decimal]$ebit = $revenue * $scenario.Margin[$ratioIndex]
        [decimal]$da = $revenue * $scenario.DaRatio[$ratioIndex]
        [decimal]$capex = $revenue * $scenario.CapexRatio[$ratioIndex]
        [decimal]$closingNwc = $revenue * $scenario.NwcRatio[$ratioIndex]
        [decimal]$workingCapitalInvestment = $closingNwc - $nwcBalance
        [decimal]$otherReinvestment = $revenue * $scenario.OtherRatio[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if ($borrow) {
            $netBorrowing = $debtShare * $netInvestment
            if (($openingDebt + $netBorrowing) -lt 0) { $netBorrowing = -$openingDebt }
        }
        [decimal]$closingDebt = $openingDebt + $netBorrowing
        [decimal]$interest = $openingDebt * $discountRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$cashTax = 0
        if ($pretax -gt 0) {
            [decimal]$taxBeforeShield = $pretax * $taxRate
            [decimal]$shieldUsed = MinDecimal $taxShield $taxBeforeShield
            $cashTax = $taxBeforeShield - $shieldUsed
            $taxShield -= $shieldUsed
        } else {
            $taxShield += -$pretax * $taxRate
        }
        [decimal]$netIncome = $pretax - $cashTax
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $longLived += $capex + $otherReinvestment - $da
        [decimal]$netOperatingAssets = $minimumCash + $closingNwc + $longLived
        [decimal]$closingOwnerCapital = $netOperatingAssets - $closingDebt
        [decimal]$balanceError = $netOperatingAssets - $closingDebt - $closingOwnerCapital
        [decimal]$rollError = $closingOwnerCapital - ($ownerCapital + $netIncome - $ownerCash)
        $maxBalanceError = MaxDecimal $maxBalanceError (MaxDecimal (AbsDecimal $balanceError) (AbsDecimal $rollError))
        $discountFactor /= (1 + $discountRate)
        [decimal]$presentValue = $ownerCash * $discountFactor
        $pvExplicit += $presentValue
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;EBIT=$ebit;NetIncome=$netIncome;DA=$da;Capex=$capex;WorkingCapitalInvestment=$workingCapitalInvestment;OtherReinvestment=$otherReinvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=$closingDebt;DiscountFactor=$discountFactor;PresentValue=$presentValue}
        $openingDebt = $closingDebt
        $nwcBalance = $closingNwc
        $ownerCapital = $closingOwnerCapital
    }
    if ($maxBalanceError -gt 0.000001) { throw "$($scenario.Id) balance sheet failed." }

    $last = $rows[-1]
    [decimal]$terminalMargin = if ($holdPreFade -and $correctTerminalMargin) { $scenario.Margin[6] } else { $scenario.Margin[9] }
    [decimal]$revenue11 = $last.Revenue * (1 + $terminalGrowth)
    [decimal]$ebit11 = $revenue11 * $terminalMargin
    [decimal]$nopat11 = $ebit11 * (1 - $taxRate)
    [decimal]$pretax11 = $ebit11 - $last.Debt * $discountRate
    [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $taxRate } else { 0 }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$netInvestment11 = ($terminalGrowth / $terminalReturn) * $nopat11
    [decimal]$netBorrowing11 = if ($borrow) { $debtShare * $netInvestment11 } else { 0 }
    [decimal]$ownerCash11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCash11 / ($discountRate - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $last.DiscountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$perShare = (MaxDecimal 0 $unflooredEquity) / $shares
    return [pscustomobject]@{Id=$scenario.Id;Rows=$rows;PVExplicit=$pvExplicit;NOPAT11=$nopat11;NetInvestment11=$netInvestment11;OwnerCash11=$ownerCash11;TerminalValue=$terminalValue;PVTerminal=$pvTerminal;UnflooredEquity=$unflooredEquity;PerShare=$perShare;BalanceError=$maxBalanceError;R=$terminalReturn}
}

$oldScenarios = New-ScenarioSet $oldO1Fy2027Services $oldO2Fy2027Services
$newScenarios = New-ScenarioSet $newO1Fy2027Services $newO2Fy2027Services
$oldById = @{}; $newById = @{}
foreach ($s in $oldScenarios) { $oldById[$s.Id] = $s }
foreach ($s in $newScenarios) { $newById[$s.Id] = $s }

$beforeC1 = @{}; $final = @{}; $sensitivities = @{}
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$terminalReturn = Get-TerminalReturn $id $rate
    $beforeC1[$id] = Invoke-IndependentDCF $oldById[$id] $rate $terminalReturn
    $final[$id] = Invoke-IndependentDCF $newById[$id] $rate $terminalReturn
    [decimal]$minusRate = $rate - 0.01
    [decimal]$plusRate = $rate + 0.01
    $sensitivities[$id] = [pscustomobject]@{
        Minus=(Invoke-IndependentDCF $newById[$id] $minusRate (Get-TerminalReturn $id $minusRate)).PerShare
        Plus=(Invoke-IndependentDCF $newById[$id] $plusRate (Get-TerminalReturn $id $plusRate)).PerShare
        NoBorrow=(Invoke-IndependentDCF $newById[$id] $rate $terminalReturn $false).PerShare
        PreFade=(Invoke-IndependentDCF $newById[$id] $rate $terminalReturn $true $true $true).PerShare
        PreFadeUncorrected=(Invoke-IndependentDCF $newById[$id] $rate $terminalReturn $true $true $false).PerShare
    }
}

$o3BeforeR1 = Invoke-IndependentDCF $oldById['O3'] $rate $o1TerminalReturn
[decimal]$oldFailureRecovery = $oldFailureReceivableBase * 0.5 + $ppeRouRecoveryBase * 0.2 + $intangibleRecoveryBase * 0.1 - $failureClaims
[decimal]$newFailureRecovery = ($oldFailureReceivableBase + $filedRelatedPartyReceivable) * 0.5 + $ppeRouRecoveryBase * 0.2 + $intangibleRecoveryBase * 0.1 - $failureClaims
[decimal]$failureDiscountFactor = 1
for ($i = 0; $i -lt 4; $i++) { $failureDiscountFactor /= (1 + $rate) }
[decimal]$oldFailureUnfloored = $oldFailureRecovery * $failureDiscountFactor / $shares
[decimal]$newFailureUnfloored = $newFailureRecovery * $failureDiscountFactor / $shares
[decimal]$failureFairValue = 0

[decimal]$probabilitySum = $failureProbability
foreach ($s in $newScenarios) { $probabilitySum += $s.Probability }
if ((AbsDecimal ($probabilitySum - 1)) -gt 0.000000001) { throw "Probability sum failed: $probabilitySum" }
foreach ($s in $newScenarios) {
    [decimal]$steps = $s.Probability / 0.05
    if ($steps -ne [decimal]::Truncate($steps)) { throw "$($s.Id) probability is off the required step." }
}

[decimal]$weightedExact = 0
[decimal]$weightedBeforeC1 = 0
foreach ($s in $newScenarios) {
    $weightedExact += $s.Probability * $final[$s.Id].PerShare
    $weightedBeforeC1 += $s.Probability * $beforeC1[$s.Id].PerShare
}
$weightedExact += $failureProbability * $failureFairValue
$weightedBeforeC1 += $failureProbability * $failureFairValue

$printedValues = [ordered]@{O1=6.47;O2=2.11;O3=5.17;O4=5.12;O5=0.00}
$probabilities = [ordered]@{O1=0.20;O2=0.35;O3=0.10;O4=0.20;O5=0.15}
[decimal]$weightedPrinted = 0
foreach ($id in $printedValues.Keys) { $weightedPrinted += [decimal]$probabilities[$id] * [decimal]$printedValues[$id] }
if ((Round2 $weightedPrinted) -ne 3.57) { throw "Printed weighted value failed: $weightedPrinted" }

$jsonText = '[{"name":"Platform leader","probability":0.20,"fair_value":6.47},{"name":"Sovereign specialist","probability":0.35,"fair_value":2.11},{"name":"Software survivor","probability":0.10,"fair_value":5.17},{"name":"Modality displaced","probability":0.20,"fair_value":5.12},{"name":"Capital failure","probability":0.15,"fair_value":0.00}]'
$jsonParsed = $jsonText | ConvertFrom-Json
if ($jsonParsed.Count -ne 5) { throw 'JSON outcome count failed.' }
foreach ($row in $jsonParsed) {
    $names = @($row.PSObject.Properties.Name)
    if ($names.Count -ne 3 -or $names[0] -ne 'name' -or $names[1] -ne 'probability' -or $names[2] -ne 'fair_value') { throw 'JSON shape failed.' }
}

[decimal]$ttmDa = 29.775 + 27.868 - 22.442
if ($ttmDa -ne 35.201) { throw 'TTM D&A check failed.' }

Write-Output "Known=$known r=$rate L=$debtShare excess=$excessAssets P1stub=$q4Stub probabilitySum=$probabilitySum"
Write-Output "TTM D&A=$ttmDa"
foreach ($id in @('O1','O2','O3','O4')) {
    $x = $final[$id]
    Write-Output "$id P1Revenue=$($x.Rows[0].Revenue) P1OwnerCash=$($x.Rows[0].OwnerCash) PVExplicit=$($x.PVExplicit) NOPAT11=$($x.NOPAT11) NetInvestment11=$($x.NetInvestment11) OwnerCash11=$($x.OwnerCash11) TerminalValue=$($x.TerminalValue) PVTerminal=$($x.PVTerminal) Equity=$($x.UnflooredEquity) PerShare=$($x.PerShare) BalanceError=$($x.BalanceError)"
}
Write-Output "C1 before=$weightedBeforeC1 after=$weightedExact effect=$($weightedExact-$weightedBeforeC1)"
Write-Output "R1 O3 before=$($o3BeforeR1.PerShare) after=$($final['O3'].PerShare) effect=$($final['O3'].PerShare-$o3BeforeR1.PerShare) weightedEffect=$((0.10)*($final['O3'].PerShare-$o3BeforeR1.PerShare))"
Write-Output "R3 recovery before=$oldFailureRecovery after=$newFailureRecovery unflooredBefore=$oldFailureUnfloored unflooredAfter=$newFailureUnfloored floored=$failureFairValue"
foreach ($id in @('O1','O2','O3','O4')) {
    $s = $sensitivities[$id]
    Write-Output "$id sensitivities minus=$($s.Minus) plus=$($s.Plus) noBorrow=$($s.NoBorrow) preFade=$($s.PreFade) preFadeUncorrected=$($s.PreFadeUncorrected)"
}
Write-Output "Weighted exact=$weightedExact printedInputs=$weightedPrinted printedRounded=$(Round2 $weightedPrinted)"
Write-Output "JSON=$jsonText"
