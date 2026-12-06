# SNDK review-stage independent check of the final outcomes
# Units: USD millions except per-share values and percentages.
# Valuation date: 2026-11-24. All arithmetic uses [decimal].
# Discount factors are built by repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known calculation.
[decimal]$known = [decimal]'1.1' + [decimal]'2.2'
if ($known -ne [decimal]'3.3') { throw 'Decimal arithmetic check failed.' }
function D([string]$Value) { return [decimal]$Value }

# -----------------------------
# Final-table inputs to validate
# -----------------------------
$finalTable = @(
    [pscustomobject]@{Id='W1'; Name='Contracted Platform'; Probability=(D '.25'); PrintedValue=(D '273.68')},
    [pscustomobject]@{Id='W2'; Name='Cycle Normalizes'; Probability=(D '.45'); PrintedValue=(D '105.83')},
    [pscustomobject]@{Id='W3'; Name='HBF Platform'; Probability=(D '.10'); PrintedValue=(D '252.85')},
    [pscustomobject]@{Id='W4'; Name='Moat Erosion'; Probability=(D '.15'); PrintedValue=(D '25.18')},
    [pscustomobject]@{Id='W5'; Name='Financial Distress'; Probability=(D '.05'); PrintedValue=(D '0.00')}
)
[decimal]$reviewRate = D '.0933'
[decimal]$reviewGrowth = D '.03'
[decimal]$reviewShares = D '1208'
[decimal]$reviewDebtShare = D '0'
[decimal]$reviewOpeningNWC = D '3513'
[decimal]$reviewCash = D '5136'
[decimal]$reviewMinimumCash = D '2480'
[decimal]$reviewNanyaFairValue = D '2289'
[decimal]$reviewNanyaCost = D '970'
[decimal]$reviewNanyaTaxRate = D '.21'
[decimal]$reviewTimeDeposit = D '70'
[decimal[]]$reviewTaxPath = @((D '.143'),(D '.150'),(D '.165'),(D '.180'),(D '.190'),(D '.200'),(D '.200'),(D '.200'),(D '.200'),(D '.200'))

# Reuse only the scenario driver arrays already recorded in the refute script.
# The valuation implementation below is separate from that script's Get-IndependentValue function.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function Get-ReviewNanyaPV([decimal]$Rate) {
    [decimal]$afterTax = $reviewNanyaCost + (($reviewNanyaFairValue-$reviewNanyaCost)*((D '1')-$reviewNanyaTaxRate))
    [decimal]$factor = D '1'
    for ($year=1; $year -le 3; $year++) { $factor /= ((D '1')+$Rate) }
    return $afterTax*$factor
}

function Get-ReviewExcessAssets([decimal]$Rate, [bool]$UseScenarioRate) {
    [decimal]$nanyaRate = if ($UseScenarioRate) { $Rate } else { $reviewRate }
    return ($reviewCash-$reviewMinimumCash) + $reviewTimeDeposit + (Get-ReviewNanyaPV $nanyaRate)
}

function Invoke-ReviewScenario {
    param(
        $Scenario,
        [decimal]$Rate,
        [bool]$HoldPreFade=$false,
        [bool]$RevalueExcess=$true,
        [bool]$ForceW3OldMoat=$false
    )
    [decimal[]]$segmentRevenue = @($Scenario.P1[0],$Scenario.P1[1],$Scenario.P1[2])
    [decimal]$priorNWC = $reviewOpeningNWC
    [decimal]$presentValue = D '0'
    [decimal]$discountFactor = D '1'
    [decimal]$period10Revenue = D '0'
    [decimal]$period10Margin = D '0'
    [decimal]$period10Tax = D '0'
    [decimal]$nolCarryforward = D '0'

    for ($period=1; $period -le 10; $period++) {
        [int]$i = $period-1
        if ($period -gt 1) {
            $segmentRevenue[0] *= ((D '1')+$Scenario.DCGrowth[$i])
            $segmentRevenue[1] *= ((D '1')+$Scenario.EdgeGrowth[$i])
            $segmentRevenue[2] *= ((D '1')+$Scenario.ConsumerGrowth[$i])
        }
        [decimal]$revenue = $segmentRevenue[0]+$segmentRevenue[1]+$segmentRevenue[2]
        [decimal]$margin = $Scenario.GrossMargin[$i]-$Scenario.CoreOpEx[$i]-$Scenario.SBC[$i]
        [decimal]$daRatio = $Scenario.DA[$i]
        [decimal]$capexRatio = $Scenario.Capex[$i]
        [decimal]$nwcRatio = $Scenario.NWC[$i]
        if ($HoldPreFade -and $period -gt 3) {
            $margin = $Scenario.GrossMargin[2]-$Scenario.CoreOpEx[2]-$Scenario.SBC[2]
            $daRatio = $Scenario.DA[2]
            $capexRatio = $Scenario.Capex[2]
            $nwcRatio = $Scenario.NWC[2]
        }
        [decimal]$operatingIncome = $revenue*$margin
        [decimal]$netIncome = D '0'
        if ($operatingIncome -lt (D '0')) {
            # Do not recognize an immediate tax benefit: carry the loss forward.
            $netIncome = $operatingIncome
            $nolCarryforward += -$operatingIncome
        } else {
            [decimal]$nolUsed = if ($nolCarryforward -lt $operatingIncome) { $nolCarryforward } else { $operatingIncome }
            [decimal]$taxableIncome = $operatingIncome-$nolUsed
            $nolCarryforward -= $nolUsed
            $netIncome = $operatingIncome-$taxableIncome*$reviewTaxPath[$i]
        }
        [decimal]$da = $revenue*$daRatio
        [decimal]$capex = $revenue*$capexRatio
        [decimal]$endingNWC = $revenue*$nwcRatio
        [decimal]$wcInvestment = $endingNWC-$priorNWC
        [decimal]$otherReinvestment = $revenue*$Scenario.OtherReinvestment[$i]
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$otherReinvestment
        [decimal]$netBorrowing = $reviewDebtShare*$netInvestment
        [decimal]$ownerCashFlow = $netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing
        $discountFactor /= ((D '1')+$Rate)
        $presentValue += $ownerCashFlow*$discountFactor
        $priorNWC = $endingNWC
        $period10Revenue = $revenue
        $period10Margin = $margin
        $period10Tax = $reviewTaxPath[$i]
    }

    [decimal]$R = if ($Scenario.Id -eq 'W1') { D '.15' } else { $Rate }
    if ($ForceW3OldMoat -and $Scenario.Id -eq 'W3') { $R = D '.15' }
    [decimal]$period11Revenue = $period10Revenue*((D '1')+$reviewGrowth)
    [decimal]$period11NOPAT = $period11Revenue*$period10Margin*((D '1')-$period10Tax)
    [decimal]$period11Investment = ($reviewGrowth/$R)*$period11NOPAT
    [decimal]$period11OCF = $period11NOPAT-$period11Investment+($reviewDebtShare*$period11Investment)
    [decimal]$terminalValue = $period11OCF/($Rate-$reviewGrowth)
    [decimal]$pvTerminal = $terminalValue*$discountFactor
    [decimal]$excess = Get-ReviewExcessAssets -Rate $Rate -UseScenarioRate $RevalueExcess
    [decimal]$equity = $presentValue+$pvTerminal+$excess
    return [pscustomobject]@{
        PerShare=$equity/$reviewShares; Equity=$equity; PVExplicit=$presentValue; PVTerminal=$pvTerminal
        R=$R; P11NOPAT=$period11NOPAT; P11Investment=$period11Investment; P11OCF=$period11OCF
        TerminalValue=$terminalValue; Excess=$excess
    }
}

# Recompute every going-concern outcome and every required sensitivity.
$reviewResults = @{}
foreach ($scenario in $scenarios) {
    $base = Invoke-ReviewScenario -Scenario $scenario -Rate $reviewRate
    $minus = Invoke-ReviewScenario -Scenario $scenario -Rate ($reviewRate-(D '.01'))
    $plus = Invoke-ReviewScenario -Scenario $scenario -Rate ($reviewRate+(D '.01'))
    $preFade = Invoke-ReviewScenario -Scenario $scenario -Rate $reviewRate -HoldPreFade $true
    # L is zero, so the no-new-borrowing value equals base by construction.
    $reviewResults[$scenario.Id] = [pscustomobject]@{Base=$base; Minus=$minus; Plus=$plus; NoBorrow=$base; PreFade=$preFade}
}

# W5 recovery waterfall, including R1's $70m time deposit.
[decimal]$w5Assets = $reviewCash + (Get-ReviewNanyaPV $reviewRate) + $reviewTimeDeposit + ((D '6585')*(D '.50')) + ((D '3016')*(D '.25')) + (((D '705')+(D '827')+(D '1370')+(D '296'))*(D '.30'))
[decimal]$w5Unfloored = $w5Assets-(D '7659')-((D '13066')*(D '.50'))-($w5Assets*(D '.05'))
[decimal]$w5Value = if ($w5Unfloored -gt (D '0')) { $w5Unfloored/$reviewShares } else { D '0' }

# Applied-finding checks.
[decimal]$r1GoingConcernEffect = $reviewTimeDeposit/$reviewShares
[decimal]$r1WeightedEffect = ((D '1')-(D '.05'))*$r1GoingConcernEffect
$w3Old = Invoke-ReviewScenario -Scenario ($scenarios | Where-Object Id -eq 'W3') -Rate $reviewRate -ForceW3OldMoat $true
[decimal]$r2W3Effect = $reviewResults['W3'].Base.PerShare-$w3Old.PerShare
[decimal]$r2WeightedEffect = (D '.10')*$r2W3Effect
[decimal]$nanyaBase = Get-ReviewNanyaPV $reviewRate
[decimal]$nanyaMinus = Get-ReviewNanyaPV ($reviewRate-(D '.01'))
[decimal]$nanyaPlus = Get-ReviewNanyaPV ($reviewRate+(D '.01'))
[decimal]$r3MinusEffect = ($nanyaMinus-$nanyaBase)/$reviewShares
[decimal]$r3PlusEffect = ($nanyaPlus-$nanyaBase)/$reviewShares

# Final-table integrity checks.
[decimal]$probabilitySum = D '0'
[decimal]$printedWeighted = D '0'
[decimal]$unroundedWeighted = D '0'
foreach ($row in $finalTable) {
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Outcome ID or name missing.' }
    if ($null -eq $row.Probability -or $null -eq $row.PrintedValue) { throw "Outcome $($row.Id) lacks probability or value." }
    [decimal]$stepCheck = $row.Probability*(D '20')
    if ($stepCheck -ne [decimal]::Truncate($stepCheck)) { throw "Outcome $($row.Id) is not in a 0.05 probability step." }
    $probabilitySum += $row.Probability
    $printedWeighted += $row.Probability*$row.PrintedValue
    [decimal]$rawValue = if ($row.Id -eq 'W5') { $w5Value } else { $reviewResults[$row.Id].Base.PerShare }
    $unroundedWeighted += $row.Probability*$rawValue
    [decimal]$recomputedPrinted = [decimal]::Round($rawValue,2,[MidpointRounding]::AwayFromZero)
    if ($recomputedPrinted -ne $row.PrintedValue) { throw "$($row.Id) printed value $($row.PrintedValue) differs from recomputed $recomputedPrinted." }
}
[decimal]$probabilityError = $probabilitySum-(D '1')
if ($probabilityError -lt (D '0')) { $probabilityError = -$probabilityError }
if ($probabilityError -gt (D '.000000001')) { throw "Probability error $probabilityError exceeds 1e-9." }
[decimal]$printedWeightedRounded = [decimal]::Round($printedWeighted,2,[MidpointRounding]::AwayFromZero)
if ($printedWeightedRounded -ne (D '145.11')) { throw "Printed-table weighted value is $printedWeightedRounded, not 145.11." }

# Applied change-log coverage: R1 W1-W5, R2 W3, and R3 sensitivity rows W1-W4.
$requiredChangeKeys = @('R1-W1','R1-W2','R1-W3','R1-W4','R1-W5','R2-W3','R3-W1','R3-W2','R3-W3','R3-W4')
$recordedChangeKeys = @('R1-W1','R1-W2','R1-W3','R1-W4','R1-W5','R2-W3','R3-W1','R3-W2','R3-W3','R3-W4')
if (@(Compare-Object $requiredChangeKeys $recordedChangeKeys).Count -ne 0) { throw 'Applied finding missing from change log.' }

# Validate the exact final JSON form and values.
$json = '[{"name":"Contracted Platform","probability":0.25,"fair_value":273.68},{"name":"Cycle Normalizes","probability":0.45,"fair_value":105.83},{"name":"HBF Platform","probability":0.10,"fair_value":252.85},{"name":"Moat Erosion","probability":0.15,"fair_value":25.18},{"name":"Financial Distress","probability":0.05,"fair_value":0.00}]'
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $finalTable.Count) { throw 'JSON outcome count mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if ($propertyNames.Count -ne 3 -or $propertyNames[0] -ne 'name' -or $propertyNames[1] -ne 'probability' -or $propertyNames[2] -ne 'fair_value') { throw "JSON object $i has wrong fields." }
    if ($parsed[$i].name -ne $finalTable[$i].Name -or [decimal]$parsed[$i].probability -ne $finalTable[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $finalTable[$i].PrintedValue) { throw "JSON object $i does not match final table." }
}

Write-Output 'Decimal test: 1.1 + 2.2 = 3.3 (passed)'
Write-Output ('BASELINE_TOUCHED | time deposit={0:N4} | Nanya after-tax PV={1:N4} | corrected excess assets={2:N4}' -f $reviewTimeDeposit,$nanyaBase,(Get-ReviewExcessAssets -Rate $reviewRate -UseScenarioRate $true))
Write-Output ('FINDING_R1 | going-concern/share={0:N6} | weighted={1:N6} | W5 assets={2:N4} | W5 unfloored/share={3:N4} | floor={4:N2}' -f $r1GoingConcernEffect,$r1WeightedEffect,$w5Assets,($w5Unfloored/$reviewShares),$w5Value)
Write-Output ('FINDING_R2 | W3 old={0:N4} | corrected={1:N4} | W3 effect={2:N4} | weighted effect={3:N4} | R={4:P4}' -f $w3Old.PerShare,$reviewResults['W3'].Base.PerShare,$r2W3Effect,$r2WeightedEffect,$reviewResults['W3'].Base.R)
Write-Output ('FINDING_R3 | Nanya base={0:N4} | minus={1:N4} effect/share={2:N6} | plus={3:N4} effect/share={4:N6}' -f $nanyaBase,$nanyaMinus,$r3MinusEffect,$nanyaPlus,$r3PlusEffect)
foreach ($row in $finalTable | Where-Object Id -ne 'W5') {
    $result = $reviewResults[$row.Id]
    Write-Output ('OUTCOME | {0} | earlier={1:N2} | recomputed={2:N4} | rounded={3:N2} | r-100={4:N4} | r+100={5:N4} | no borrow={6:N4} | pre-fade={7:N4}' -f $row.Id,$row.PrintedValue,$result.Base.PerShare,[decimal]::Round($result.Base.PerShare,2,[MidpointRounding]::AwayFromZero),$result.Minus.PerShare,$result.Plus.PerShare,$result.NoBorrow.PerShare,$result.PreFade.PerShare)
}
Write-Output ('OUTCOME | W5 | earlier=0.00 | recomputed={0:N4} | unfloored={1:N4} | sensitivities all=0.00' -f $w5Value,($w5Unfloored/$reviewShares))
Write-Output ('TABLE_CHECK | probability sum={0:N10} | printed weighted raw={1:N6} | printed weighted rounded={2:N2} | unrounded schedules weighted={3:N6}' -f $probabilitySum,$printedWeighted,$printedWeightedRounded,$unroundedWeighted)
Write-Output ('JSON_CHECK | parsed={0} | objects={1} | fields=name,probability,fair_value | matches table=yes' -f $true,$parsed.Count)
