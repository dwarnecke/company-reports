# QNT refute-stage independent recomputation
# Valuation date: 2026-11-24. Units: USD millions except per-share values.
# This script restates the reported inputs and forecast drivers; it does not
# import or execute the model-stage script or use its schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$known = [decimal]'1.2' + [decimal]'3.4'
if ($known -ne [decimal]'4.6') { throw 'Known decimal calculation failed.' }

function D([string]$Text) { return [decimal]$Text }
function DA([string]$Text) {
    return @($Text.Split(',') | ForEach-Object { [decimal]::Parse($_, [Globalization.CultureInfo]::InvariantCulture) })
}
function AbsD([decimal]$Value) { if ($Value -lt 0) { return -$Value }; return $Value }
function MinD([decimal]$A, [decimal]$B) { if ($A -lt $B) { return $A }; return $B }
function MaxD([decimal]$A, [decimal]$B) { if ($A -gt $B) { return $A }; return $B }
function F([decimal]$Value, [int]$Places = 4) { return $Value.ToString("F$Places") }

# Independently rebuild the TTM baseline: FY2025 + 9M2026 - 9M2025.
$baselineInputs = [ordered]@{
    Revenue = @((D '30.931'), (D '22.285'), (D '23.908'))
    OperatingIncome = @((D '-199.295'), (D '-764.992'), (D '-133.841'))
    NetIncome = @((D '-192.561'), (D '-850.964'), (D '-139.442'))
    DA = @((D '29.775'), (D '27.868'), (D '22.442'))
    Capex = @((D '65.077'), (D '64.705'), (D '61.021'))
    SBC = @((D '0'), (D '484.699'), (D '0'))
    CFO = @((D '-160.273'), (D '-229.912'), (D '-96.859'))
}
$baseline = [ordered]@{}
foreach ($line in $baselineInputs.Keys) {
    $x = $baselineInputs[$line]
    $baseline[$line] = $x[0] + $x[1] - $x[2]
}
[decimal]$wcFy2025CashEffect = D '5.549'
[decimal]$wc9m2026CashEffect = D '-14.612'
[decimal]$wc9m2025CashEffect = D '19.315'
[decimal]$ttmWorkingCapitalInvestment = -($wcFy2025CashEffect + $wc9m2026CashEffect - $wc9m2025CashEffect)
[decimal]$ttmOtherReinvestment = D '69.952'
[decimal]$ttmOwnerCashBeforeBorrowing = $baseline.NetIncome + $baseline.DA - $baseline.Capex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment
[decimal]$ttmWarrantLoss = D '104.815'
[decimal]$ttmNormalizedOwnerCash = ($baseline.NetIncome + $ttmWarrantLoss) + $baseline.DA - $baseline.Capex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment

# Market, balance-sheet, bridge and policy inputs.
[decimal]$treasury = D '0.0492'
[decimal]$erp = D '0.0441'
[decimal]$baseRate = $treasury + $erp
[decimal]$g = D '0.04'
[decimal]$taxRate = D '0.21'
[decimal]$shares = D '271.590237'
[decimal]$minimumCash = D '100'
[decimal]$reportedCash = D '1936.114'
[decimal]$cashBridgeUse = (((D '229.912') + (D '64.705')) / (D '273')) * (D '55')
[decimal]$excessAssets = $reportedCash - $cashBridgeUse - $minimumCash
[decimal]$reportedEquity = D '2919.836'
[decimal]$debt = D '63.926'
[decimal]$bookEquityAtValuation = $reportedEquity - $cashBridgeUse
[decimal]$investedCapital = $bookEquityAtValuation + $debt - $excessAssets
[decimal]$L = $debt / $investedCapital
[decimal]$openingNwc = (D '3.254') + (D '0.336') + (D '8.057') + (D '11.546') + (D '39.894') + (D '20.373') - (D '19.478') - ((D '60.475') - (D '4.607') - (D '3.974') - (D '2.858')) - (D '0.605')
[decimal]$openingLongLived = (D '162.598') + (D '771.506') + (D '101.027') + (D '30.171') - (D '31.995')
[decimal]$openingNetOperatingAssets = $minimumCash + $openingNwc + $openingLongLived
[decimal]$openingOwnerCapital = $openingNetOperatingAssets - $debt
[decimal]$openingTaxShield = D '54.546'
if ((AbsD ($openingNetOperatingAssets - $investedCapital)) -gt (D '0.000001')) { throw 'Opening balance sheet does not reconcile.' }

# Period 1 is 37/92 of implied Q4 2026 plus 328/365 of FY2027.
[decimal]$q4Stub = ((D '32.5') - (D '22.285')) * (D '37') / (D '92')
[decimal]$fy2027Fraction = (D '328') / (D '365')

function New-Scenario {
    param(
        [string]$Id, [string]$Name, [string]$Probability,
        [string]$FyHardware, [string]$FyServices,
        [string]$HardwareGrowth, [string]$ServicesGrowth,
        [string]$Margin, [string]$DA, [string]$Capex, [string]$Nwc, [string]$Other
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=(D $Probability); FyHardware=(D $FyHardware); FyServices=(D $FyServices)
        HardwareGrowth=(DA $HardwareGrowth); ServicesGrowth=(DA $ServicesGrowth); Margin=(DA $Margin)
        DaRatio=(DA $DA); CapexRatio=(DA $Capex); NwcRatio=(DA $Nwc); OtherRatio=(DA $Other)
    }
}

$scenarios = @(
    (New-Scenario 'O1' 'Platform leader' '0.20' '20' '40' `
        '1,.8,.7,.5,.35,.25,.18,.12,.06' '.7,.65,.55,.45,.35,.25,.18,.12,.06' `
        '-6,-3,-1.2,-.4,0,.08,.14,.18,.21,.22' '.7,.55,.4,.28,.2,.15,.12,.1,.09,.08' `
        '1.6,1,.7,.4,.25,.18,.14,.12,.11,.1' '.2,.18,.16,.14,.13,.12,.12,.12,.12,.12' `
        '.25,.15,.1,.07,.05,.04,.03,.025,.02,.02'),
    (New-Scenario 'O2' 'Sovereign specialist' '0.35' '15' '30' `
        '.3,.25,.2,.15,.1,.08,.06,.05,.04' '.35,.3,.25,.2,.15,.1,.08,.06,.04' `
        '-7,-4,-2,-1,-.4,-.1,.02,.05,.07,.08' '.7,.55,.4,.32,.25,.2,.17,.15,.13,.12' `
        '1.5,1,.7,.5,.35,.25,.2,.18,.16,.15' '.3,.28,.26,.24,.22,.2,.2,.2,.2,.2' `
        '.2,.15,.1,.08,.06,.05,.04,.03,.025,.02'),
    (New-Scenario 'O3' 'Software survivor' '0.10' '3' '37' `
        '-.3,-.3,-.25,-.2,-.15,-.1,-.1,-.05,0' '.35,.35,.3,.25,.2,.15,.1,.07,.05' `
        '-6,-3,-1.2,-.4,0,.08,.14,.17,.18,.18' '.75,.5,.32,.22,.15,.1,.08,.065,.055,.05' `
        '.9,.5,.3,.2,.15,.1,.08,.07,.06,.06' '.15,.14,.13,.12,.11,.1,.1,.1,.1,.1' `
        '.2,.15,.1,.08,.06,.05,.04,.03,.025,.02'),
    (New-Scenario 'O4' 'Modality displaced' '0.20' '8' '24' `
        '-.25,-.2,-.15,-.1,-.05,0,.02,.03,.03' '-.1,-.05,0,.02,.03,.04,.04,.03,.03' `
        '-6,-3.5,-2,-1.2,-.6,-.2,-.05,0,.01,.02' '.9,.7,.5,.35,.25,.15,.1,.08,.06,.05' `
        '.6,.3,.2,.15,.1,.08,.07,.06,.05,.05' '.3,.28,.25,.23,.22,.2,.2,.2,.2,.2' `
        '.1,.08,.06,.04,.03,.02,.015,.01,.01,.01')
)

function Invoke-RecomputedScenario {
    param(
        [Parameter(Mandatory)]$Scenario,
        [Parameter(Mandatory)][decimal]$Rate,
        [Parameter(Mandatory)][decimal]$TerminalReturn,
        [bool]$Borrow = $true,
        [bool]$HoldP7 = $false,
        [bool]$FreezeTerminalMargin = $true
    )
    [decimal]$hardware = $Scenario.FyHardware * $fy2027Fraction
    [decimal]$services = $q4Stub + $Scenario.FyServices * $fy2027Fraction
    [decimal]$openingDebt = $debt
    [decimal]$periodNwc = $openingNwc
    [decimal]$longLived = $openingLongLived
    [decimal]$ownerCapital = $openingOwnerCapital
    [decimal]$taxShield = $openingTaxShield
    [decimal]$df = D '1'
    [decimal]$pvExplicit = D '0'
    [decimal]$maxBalanceError = D '0'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $hardware *= ((D '1') + $Scenario.HardwareGrowth[$i - 1])
            $services *= ((D '1') + $Scenario.ServicesGrowth[$i - 1])
        }
        [decimal]$revenue = $hardware + $services
        [int]$j = if ($HoldP7 -and $i -ge 7) { 6 } else { $i }
        [decimal]$ebit = $revenue * $Scenario.Margin[$j]
        [decimal]$da = $revenue * $Scenario.DaRatio[$j]
        [decimal]$capex = $revenue * $Scenario.CapexRatio[$j]
        [decimal]$closingNwc = $revenue * $Scenario.NwcRatio[$j]
        [decimal]$deltaNwc = $closingNwc - $periodNwc
        [decimal]$other = $revenue * $Scenario.OtherRatio[$i]
        [decimal]$netInvestment = $capex - $da + $deltaNwc + $other
        [decimal]$netBorrowing = D '0'
        if ($Borrow) {
            $netBorrowing = $L * $netInvestment
            if (($openingDebt + $netBorrowing) -lt 0) { $netBorrowing = -$openingDebt }
        }
        [decimal]$closingDebt = $openingDebt + $netBorrowing
        [decimal]$interest = $openingDebt * $Rate
        [decimal]$pretax = $ebit - $interest
        [decimal]$cashTax = D '0'
        if ($pretax -gt 0) {
            [decimal]$taxBeforeShield = $pretax * $taxRate
            [decimal]$used = MinD $taxShield $taxBeforeShield
            $cashTax = $taxBeforeShield - $used
            $taxShield -= $used
        } else { $taxShield += (-$pretax * $taxRate) }
        [decimal]$netIncome = $pretax - $cashTax
        # SBC remains inside EBIT/net income and is deliberately not added back.
        [decimal]$ownerCash = $netIncome + $da - $capex - $deltaNwc - $other + $netBorrowing
        $longLived += $capex + $other - $da
        [decimal]$netOperatingAssets = $minimumCash + $closingNwc + $longLived
        [decimal]$closingOwnerCapital = $netOperatingAssets - $closingDebt
        [decimal]$balanceError = $netOperatingAssets - $closingDebt - $closingOwnerCapital
        [decimal]$rollError = $closingOwnerCapital - ($ownerCapital + $netIncome - $ownerCash)
        $maxBalanceError = MaxD $maxBalanceError (MaxD (AbsD $balanceError) (AbsD $rollError))
        if ($maxBalanceError -gt (D '0.000001')) { throw "$($Scenario.Id) balance or capital roll failed in period $($i + 1)." }
        $df /= ((D '1') + $Rate)
        [decimal]$pv = $ownerCash * $df
        $pvExplicit += $pv
        $rows += [pscustomobject]@{ Period=($i+1); Revenue=$revenue; EBIT=$ebit; NetIncome=$netIncome; DA=$da; Capex=$capex; DeltaNwc=$deltaNwc; Other=$other; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Debt=$closingDebt; Nwc=$closingNwc; LongLived=$longLived; OwnerCapital=$closingOwnerCapital; DF=$df; PV=$pv }
        $openingDebt = $closingDebt
        $periodNwc = $closingNwc
        $ownerCapital = $closingOwnerCapital
    }

    $last = $rows[-1]
    [decimal]$terminalMargin = if ($HoldP7 -and $FreezeTerminalMargin) { $Scenario.Margin[6] } else { $Scenario.Margin[9] }
    [decimal]$revenue11 = $last.Revenue * ((D '1') + $g)
    [decimal]$ebit11 = $revenue11 * $terminalMargin
    [decimal]$nopat11 = $ebit11 * ((D '1') - $taxRate)
    [decimal]$interest11 = $last.Debt * $Rate
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $taxRate } else { D '0' }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$netInvestment11 = ($g / $TerminalReturn) * $nopat11
    [decimal]$netBorrowing11 = if ($Borrow) { $L * $netInvestment11 } else { D '0' }
    [decimal]$ownerCash11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCash11 / ($Rate - $g)
    [decimal]$pvTerminal = $terminalValue * $last.DF
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$value = (MaxD (D '0') $unflooredEquity) / $shares
    return [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows
        PvExplicit=$pvExplicit; TerminalMargin=$terminalMargin; Nopat11=$nopat11
        NetInvestment11=$netInvestment11; OwnerCash11=$ownerCash11; TerminalValue=$terminalValue
        PvTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity; PerShare=$value
        R=$TerminalReturn; MaxBalanceError=$maxBalanceError; TaxShield=$taxShield
    }
}

function R-For([string]$Id, [decimal]$Rate, [bool]$Corrected) {
    if ($Id -eq 'O1') { return D '0.12' }
    if ($Id -eq 'O3' -and -not $Corrected) { return D '0.12' }
    return $Rate
}

$original = @{}
$corrected = @{}
$sensitivities = @{}
$oldRatioSensitivities = @{}
foreach ($s in $scenarios) {
    $original[$s.Id] = Invoke-RecomputedScenario $s $baseRate (R-For $s.Id $baseRate $false)
    $corrected[$s.Id] = Invoke-RecomputedScenario $s $baseRate (R-For $s.Id $baseRate $true)
    $sensitivities[$s.Id] = [pscustomobject]@{
        Minus=(Invoke-RecomputedScenario $s ($baseRate - (D '.01')) (R-For $s.Id ($baseRate - (D '.01')) $true)).PerShare
        Plus=(Invoke-RecomputedScenario $s ($baseRate + (D '.01')) (R-For $s.Id ($baseRate + (D '.01')) $true)).PerShare
        NoBorrow=(Invoke-RecomputedScenario $s $baseRate (R-For $s.Id $baseRate $true) $false).PerShare
        HoldP7=(Invoke-RecomputedScenario $s $baseRate (R-For $s.Id $baseRate $true) $true $true).PerShare
    }
    $oldRatioSensitivities[$s.Id] = (Invoke-RecomputedScenario $s $baseRate (R-For $s.Id $baseRate $false) $true $true $false).PerShare
}
$o3Scenario = $scenarios | Where-Object Id -eq 'O3'
[decimal]$o3HoldP7AfterROnly = (Invoke-RecomputedScenario $o3Scenario $baseRate (R-For 'O3' $baseRate $true) $true $true $false).PerShare

[decimal]$probabilitySum = D '.15'
foreach ($s in $scenarios) { $probabilitySum += $s.Probability }
if ($probabilitySum -ne (D '1')) { throw "Probabilities sum to $probabilitySum." }

# Liquidation recovery: the prior model omitted the separately filed $0.336m
# related-party receivable from its current operating-asset recovery base.
[decimal]$oldReceivableBase = D '83.124'
[decimal]$correctedReceivableBase = $oldReceivableBase + (D '.336')
[decimal]$ppeRouBase = D '192.769'
[decimal]$intangiblesBase = D '101.027'
[decimal]$claims = (D '165.040') + (D '100')
[decimal]$oldFailureRecovery = $oldReceivableBase * (D '.5') + $ppeRouBase * (D '.2') + $intangiblesBase * (D '.1') - $claims
[decimal]$newFailureRecovery = $correctedReceivableBase * (D '.5') + $ppeRouBase * (D '.2') + $intangiblesBase * (D '.1') - $claims
[decimal]$liquidationDf = D '1'
for ($i = 0; $i -lt 4; $i++) { $liquidationDf /= ((D '1') + $baseRate) }
[decimal]$oldLiquidationUnfloored = $oldFailureRecovery * $liquidationDf / $shares
[decimal]$newLiquidationUnfloored = $newFailureRecovery * $liquidationDf / $shares
[decimal]$liquidationFloored = D '0'

[decimal]$oldWeighted = D '0'
[decimal]$newWeighted = D '0'
foreach ($s in $scenarios) {
    $oldWeighted += $s.Probability * $original[$s.Id].PerShare
    $newWeighted += $s.Probability * $corrected[$s.Id].PerShare
}

Write-Output "Known check: $(F $known 1)"
Write-Output 'TTM baseline (FY2025 + 9M2026 - 9M2025, USDm)'
foreach ($line in $baseline.Keys) { Write-Output "$line=$(F $baseline[$line] 3)" }
Write-Output "WorkingCapitalInvestment=$(F $ttmWorkingCapitalInvestment 3); OtherReinvestment=$(F $ttmOtherReinvestment 3); ReportedOwnerCashBeforeBorrowing=$(F $ttmOwnerCashBeforeBorrowing 3); WarrantNormalizedOwnerCash=$(F $ttmNormalizedOwnerCash 3)"
Write-Output "r=$(F $baseRate 4); L=$(F $L 8); excess=$(F $excessAssets 6); P1stub=$(F $q4Stub 6); probabilitySum=$(F $probabilitySum 2)"
Write-Output ''
Write-Output 'Base recomputation'
Write-Output 'ID|OriginalR|OriginalValue|CorrectedR|CorrectedValue|PVExplicit|PVTerminal|P11NOPAT|P11NetInvestment|BalanceError'
foreach ($s in $scenarios) {
    $o = $original[$s.Id]; $c = $corrected[$s.Id]
    Write-Output "$($s.Id)|$(F $o.R 4)|$(F $o.PerShare 6)|$(F $c.R 4)|$(F $c.PerShare 6)|$(F $c.PvExplicit 6)|$(F $c.PvTerminal 6)|$(F $c.Nopat11 6)|$(F $c.NetInvestment11 6)|$(F $c.MaxBalanceError 8)"
}
Write-Output "O5|unfloored old=$(F $oldLiquidationUnfloored 6)|unfloored corrected=$(F $newLiquidationUnfloored 6)|floored=$(F $liquidationFloored 2)|failure recovery old=$(F $oldFailureRecovery 3)|corrected=$(F $newFailureRecovery 3)"
Write-Output "Weighted old=$(F $oldWeighted 6); corrected=$(F $newWeighted 6); change=$(F ($newWeighted-$oldWeighted) 6)"
Write-Output ''
Write-Output 'Corrected sensitivities'
Write-Output 'ID|Minus100bp|Plus100bp|NoBorrowing|HoldP7Corrected|HoldP7OldModelLogic'
foreach ($s in $scenarios) {
    $x = $sensitivities[$s.Id]
    Write-Output "$($s.Id)|$(F $x.Minus 6)|$(F $x.Plus 6)|$(F $x.NoBorrow 6)|$(F $x.HoldP7 6)|$(F $oldRatioSensitivities[$s.Id] 6)"
}
Write-Output 'O5|0|0|0|0|0'
Write-Output "O3 sequential hold-P7 check: model=$(F $oldRatioSensitivities['O3'] 6); after R correction=$(F $o3HoldP7AfterROnly 6); after terminal-margin correction=$(F $sensitivities['O3'].HoldP7 6)"
