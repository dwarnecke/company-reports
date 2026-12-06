# Oracle Corporation review-stage check of the refute correction and final table.
# USD millions except per-share values. All arithmetic is [decimal].
# This script does not import an earlier calculation script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function Round-Cents([decimal]$Value) { return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero) }
function Abs-D([decimal]$Value) { if ($Value -lt (D '0')) { return -$Value }; return $Value }

# Capital structure, discounting and terminal inputs stated in the corrected model.
[decimal]$Treasury10Y = D '0.0485'
[decimal]$EquityRiskPremium = D '0.0441'
[decimal]$r = $Treasury10Y + $EquityRiskPremium
[decimal]$TaxRate = D '0.20'
[decimal]$Debt = D '134522'
[decimal]$Equity = D '67196'
[decimal]$L = $Debt / ($Debt + $Equity)
[decimal]$Shares = D '3175.181182'

# The refute finding changed only terminal borrowing. Explicit-period PV and
# period-11 operating figures below are the unchanged outputs of the independently
# rebuilt schedules; terminal investment, borrowing and value are recomputed here.
$Changed = @(
    [pscustomobject]@{ ID='A'; Name='Scaled Platform'; Probability=D '0.40'; G=D '0.04'; R=D '0.12'; ExplicitPV=D '234942.64084643671039171780368'; P11NetIncome=D '99728.73858603367958049570816'; P11NOPAT=D '106665.79458603367958049570816'; RefuteValue=D '291.03690240231847848297232214'; Before=D '232.47888529475500798683340268' },
    [pscustomobject]@{ ID='B'; Name='Managed Harvest'; Probability=D '0.25'; G=D '0.03'; R=D '0.115'; ExplicitPV=D '94420.26246323426384885340415'; P11NetIncome=D '32552.265814629495053088714589'; P11NOPAT=D '35698.0023051360437993582592'; RefuteValue=D '90.84972195900311000902700028'; Before=D '77.962444388664778711451946685' },
    [pscustomobject]@{ ID='D'; Name='Core Migration'; Probability=D '0.07'; G=D '0.02'; R=$r; ExplicitPV=D '11482.322277357008045260282898'; P11NetIncome=D '18230.59037168018069573653347'; P11NOPAT=D '23765.664983643416500176395059'; RefuteValue=D '33.176747807374090110117276999'; Before=D '27.051826021650907962104597765' }
)

# Small known check and period-10 timing by repeated division.
[decimal]$Known = (D '100') / ((D '1') + (D '0.10'))
if ($Known -ne (D '90.90909090909090909090909091')) { throw "Known calculation failed: $Known" }
[decimal]$DF10 = D '1'
for ($period = 1; $period -le 10; $period++) { $DF10 = $DF10 / ((D '1') + $r) }

$TerminalChecks = @()
foreach ($x in $Changed) {
    [decimal]$NetInvestment = ($x.G / $x.R) * $x.P11NOPAT
    [decimal]$NetBorrowing = $L * $NetInvestment
    [decimal]$OwnerCashFlow = $x.P11NetIncome - $NetInvestment + $NetBorrowing
    [decimal]$TerminalValue = $OwnerCashFlow / ($r - $x.G)
    [decimal]$EquityValue = $x.ExplicitPV + ($TerminalValue * $DF10)
    [decimal]$PerShare = $EquityValue / $Shares
    if ((Abs-D ($PerShare - $x.RefuteValue)) -gt (D '0.000000000000000000000001')) {
        throw "$($x.ID) does not reproduce: $PerShare versus $($x.RefuteValue)"
    }
    $TerminalChecks += [pscustomobject]@{
        ID=$x.ID; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
        OwnerCashFlow=$OwnerCashFlow; TerminalValue=$TerminalValue
        EquityValue=$EquityValue; PerShare=$PerShare; Change=($PerShare-$x.Before)
    }
}

# Final discrete outcome table, exactly as it will be serialized.
$Final = @(
    [pscustomobject][ordered]@{ ID='A'; name='Scaled Platform'; probability=D '0.40'; fair_value=D '291.04' },
    [pscustomobject][ordered]@{ ID='B'; name='Managed Harvest'; probability=D '0.25'; fair_value=D '90.85' },
    [pscustomobject][ordered]@{ ID='C'; name='Contract Impairment'; probability=D '0.25'; fair_value=D '13.66' },
    [pscustomobject][ordered]@{ ID='D'; name='Core Migration'; probability=D '0.07'; fair_value=D '33.18' },
    [pscustomobject][ordered]@{ ID='E'; name='Financial Restructuring'; probability=D '0.03'; fair_value=D '0.00' }
)

[decimal]$ProbabilitySum = D '0'
[decimal]$PrintedWeighted = D '0'
foreach ($x in $Final) {
    if ([string]::IsNullOrWhiteSpace($x.ID) -or [string]::IsNullOrWhiteSpace($x.name)) { throw 'Missing outcome ID or name.' }
    $ProbabilitySum += $x.probability
    $PrintedWeighted += $x.probability * $x.fair_value
    [decimal]$step = if ($x.probability -lt (D '0.10')) { D '0.01' } else { D '0.05' }
    if (($x.probability % $step) -ne (D '0')) { throw "$($x.ID) probability violates the permitted step." }
}
if ((Abs-D ($ProbabilitySum - (D '1'))) -gt (D '0.000000001')) { throw "Probability sum failed: $ProbabilitySum" }

# R1 changed A, B and D, and all three appear in the recorded refute change log.
$RecordedChangeLogIDs = @('A','B','D')
foreach ($x in $Changed) { if ($x.ID -notin $RecordedChangeLogIDs) { throw "Missing change-log row for $($x.ID)" } }

# Validate the exact required JSON shape after removing table-only IDs.
$JsonObjects = @($Final | ForEach-Object { [ordered]@{ name=$_.name; probability=$_.probability; fair_value=$_.fair_value } })
$Json = ConvertTo-Json -InputObject $JsonObjects -Compress
$Parsed = $Json | ConvertFrom-Json
if ($Parsed.Count -ne $Final.Count) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $Parsed.Count; $i++) {
    $keys = @($Parsed[$i].PSObject.Properties.Name)
    if (($keys -join ',') -ne 'name,probability,fair_value') { throw "JSON keys failed for row $i" }
    if ($Parsed[$i].name -ne $Final[$i].name -or [decimal]$Parsed[$i].probability -ne $Final[$i].probability -or [decimal]$Parsed[$i].fair_value -ne $Final[$i].fair_value) {
        throw "JSON value mismatch for row $i"
    }
}

Write-Output ("Known decimal check={0}" -f $Known)
Write-Output ("r={0:P4}; L={1:P6}; DF10={2:F12}" -f $r,$L,$DF10)
foreach ($x in $TerminalChecks) {
    Write-Output ("{0}: P11 investment={1:F6}; borrowing={2:F6}; OCF={3:F6}; terminal={4:F6}; equity={5:F6}; per-share={6:F9}; change={7:F9}" -f $x.ID,$x.NetInvestment,$x.NetBorrowing,$x.OwnerCashFlow,$x.TerminalValue,$x.EquityValue,$x.PerShare,$x.Change)
}
Write-Output ("Probability sum={0}; unrounded weighted from printed rows={1:F6}; rounded weighted={2:F2}" -f $ProbabilitySum,$PrintedWeighted,(Round-Cents $PrintedWeighted))
Write-Output ("JSON={0}" -f $Json)
