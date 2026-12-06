# TELUS Compare-stage calculations
# All currency inputs and outputs are C$ millions except per-share values and EPS.
# Source inputs from the refute-adjusted model and outside consensus are stated here.

$ErrorActionPreference = 'Stop'

# Suppress the audit script's printed report while retaining its variables/functions.
. "$PSScriptRoot\04-refute-telus-audit.ps1" | Out-Null

# Known decimal arithmetic check required by the analytical policy.
[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

[decimal]$shares = 1615
$periodEnd = @([datetime]'2027-11-15', [datetime]'2028-11-15')

# QDD Research's complete consensus table retrieved 2026-11-15: revenue and
# normalized/adjusted EPS by calendar fiscal year. QDD does not name its
# underlying estimate provider; StockAnalysis's S&P snapshot is only a
# partial public cross-check and is not substituted for these inputs.
$consensusFY = [ordered]@{
    'FY2026' = [pscustomobject]@{ Revenue=[decimal]20118; EPS=[decimal]0.69 }
    'FY2027' = [pscustomobject]@{ Revenue=[decimal]20170; EPS=[decimal]0.73 }
    'FY2028' = [pscustomobject]@{ Revenue=[decimal]20344; EPS=[decimal]0.84 }
}

# Calendar-day rebasing from annual fiscal-year estimates to the model's
# November 16-November 15 periods. 2028 is a leap year.
function Rebase-ConsensusPeriod1 {
    param([string]$Series)
    return $consensusFY['FY2026'].$Series * ([decimal]46/[decimal]365) +
           $consensusFY['FY2027'].$Series * ([decimal]319/[decimal]365)
}
function Rebase-ConsensusPeriod2 {
    param([string]$Series)
    return $consensusFY['FY2027'].$Series * ([decimal]46/[decimal]365) +
           $consensusFY['FY2028'].$Series * ([decimal]320/[decimal]366)
}

$consensus = @(
    [pscustomobject]@{ Period=1; End=$periodEnd[0]; Revenue=(Rebase-ConsensusPeriod1 Revenue); EPS=(Rebase-ConsensusPeriod1 EPS) },
    [pscustomobject]@{ Period=2; End=$periodEnd[1]; Revenue=(Rebase-ConsensusPeriod2 Revenue); EPS=(Rebase-ConsensusPeriod2 EPS) }
)
foreach ($c in $consensus) { $c | Add-Member -NotePropertyName NetIncome -NotePropertyValue ([decimal]($c.EPS*$shares)) }

function Get-ModelPeriod([int]$period) {
    [decimal]$weightedRevenue=0
    [decimal]$weightedNI=0
    foreach ($x in $auditSets.Corrected) {
        if ($x.ID -eq 'O5') {
            # Independently reproduce the O5 revenue and NI rows for the first
            # two periods from the restructuring path in the refute audit.
            $growthT=@([decimal]-0.03,[decimal]-0.06)
            $growthH=@([decimal]-0.05,[decimal]-0.08)
            $growthD=@([decimal]-0.12,[decimal]-0.15)
            $marginT=@([decimal]0.35,[decimal]0.30)
            $marginH=@([decimal]0.10,[decimal]0.05)
            $marginD=@([decimal]0.00,[decimal]-0.05)
            $daRatio=@([decimal]0.18,[decimal]0.16)
            $interestRate=@([decimal]0.07,[decimal]0.09)
            [decimal]$t=$auditSegmentBase.TTech
            [decimal]$h=$auditSegmentBase.Health
            [decimal]$d=$auditSegmentBase.Digital
            [decimal]$e=$auditSegmentBase.Eliminations
            [decimal]$debt=$correctedGrossDebt
            [decimal]$revenue=0
            [decimal]$ni=0
            for ($i=0; $i -lt $period; $i++) {
                $t*=([decimal]1+$growthT[$i]); $h*=([decimal]1+$growthH[$i]); $d*=([decimal]1+$growthD[$i]); $e*=[decimal]0.97
                $revenue=$t+$h+$d+$e
                [decimal]$ebitda=$t*$marginT[$i]+$h*$marginH[$i]+$d*$marginD[$i]-([decimal]200+[decimal]50*$i)-$securitizationFunding*$interestRate[$i]
                [decimal]$da=$revenue*$daRatio[$i]
                $ni=$ebitda-$da-$debt*$interestRate[$i]
                $debt -= @([decimal]3854,[decimal]2422)[$i]
            }
            $weightedRevenue += $probabilities[$x.ID]*$revenue
            $weightedNI += $probabilities[$x.ID]*$ni
        } else {
            $row=$x.Rows[$period-1]
            $weightedRevenue += $probabilities[$x.ID]*$row.Revenue
            $weightedNI += $probabilities[$x.ID]*$row.NI
        }
    }
    $o1=($auditSets.Corrected | Where-Object ID -eq 'O1').Rows[$period-1]
    return [pscustomobject]@{
        Period=$period; End=$periodEnd[$period-1]
        WeightedRevenue=$weightedRevenue; WeightedNI=$weightedNI; WeightedEPS=$weightedNI/$shares
        O1Revenue=[decimal]$o1.Revenue; O1NI=[decimal]$o1.NI; O1EPS=[decimal]$o1.NI/$shares
    }
}

$model=@(
    Get-ModelPeriod 1
    Get-ModelPeriod 2
)

$gaps=@()
for ($i=0; $i -lt 2; $i++) {
    [decimal]$gap=$consensus[$i].NetIncome-$model[$i].O1NI
    [decimal]$o1Margin=$model[$i].O1NI/$model[$i].O1Revenue
    [decimal]$scale=($consensus[$i].Revenue-$model[$i].O1Revenue)*$o1Margin
    [decimal]$basisPlusMargin=$gap-$scale
    $gaps += [pscustomobject]@{Period=$i+1; Gap=$gap; O1NetMargin=$o1Margin; Scale=$scale; BasisPlusMargin=$basisPlusMargin}
}

# Diagnostic only: a January 2026 Simply Wall St TELUS narrative disclosed a
# 7.08% discount rate. It is stale and is not applied. Re-run the corrected
# paths one convention at a time to show the mechanical rate effect.
[decimal]$modelRate=$auditRate
[decimal]$outsideRate=[decimal]0.0708
$outsideRateSet=@()
$auditRate=$outsideRate
foreach ($o in $outcomes) {
    $outsideRateSet += Audit-OperatingOutcome $o $correctedGrossDebt $correctedInvestedCapital $correctedL $correctedShares $true $true $false
}
$outsideRateSet += Audit-Restructuring $correctedShares $correctedGrossDebt $true
$auditRate=$modelRate

[decimal]$outsideRateWeighted=WeightedValue $outsideRateSet
[decimal]$correctedWeighted=WeightedValue $auditSets.Corrected
[decimal]$probabilityTotal=Audit-Sum $probabilities.Values

'Known decimal check|2 + 3 = {0}' -f $known
'Probability total|{0:N12}' -f $probabilityTotal
'Corrected weighted value|{0:N6}' -f $correctedWeighted
'CONSENSUS FY INPUTS'
'FY|Revenue|Adjusted EPS|Net income rebased to 1,615m shares'
foreach ($y in $consensusFY.Keys) {
    '{0}|{1:N3}|{2:N6}|{3:N3}' -f $y,$consensusFY[$y].Revenue,$consensusFY[$y].EPS,($consensusFY[$y].EPS*$shares)
}
'PERIOD COMPARISON'
'Period|End|Series|Revenue|Net income|EPS'
for ($i=0; $i -lt 2; $i++) {
    '{0}|{1:yyyy-MM-dd}|Consensus|{2:N3}|{3:N3}|{4:N6}' -f ($i+1),$periodEnd[$i],$consensus[$i].Revenue,$consensus[$i].NetIncome,$consensus[$i].EPS
    '{0}|{1:yyyy-MM-dd}|Probability-weighted model|{2:N3}|{3:N3}|{4:N6}' -f ($i+1),$periodEnd[$i],$model[$i].WeightedRevenue,$model[$i].WeightedNI,$model[$i].WeightedEPS
    '{0}|{1:yyyy-MM-dd}|O1 highest probability|{2:N3}|{3:N3}|{4:N6}' -f ($i+1),$periodEnd[$i],$model[$i].O1Revenue,$model[$i].O1NI,$model[$i].O1EPS
}
'NET INCOME GAP: consensus minus O1'
'Period|Gap|O1 net margin|Scale|Basis plus margin residual'
foreach ($x in $gaps) { '{0}|{1:N3}|{2:P6}|{3:N3}|{4:N3}' -f $x.Period,$x.Gap,$x.O1NetMargin,$x.Scale,$x.BasisPlusMargin }
'OUTSIDE RATE DIAGNOSTIC (not applied)'
'ID|Model r=9.56%|Outside r=7.08%|Per-share effect'
for ($i=0; $i -lt 5; $i++) {
    '{0}|{1:N6}|{2:N6}|{3:N6}' -f $auditSets.Corrected[$i].ID,$auditSets.Corrected[$i].PerShare,$outsideRateSet[$i].PerShare,($outsideRateSet[$i].PerShare-$auditSets.Corrected[$i].PerShare)
}
'Weighted|{0:N6}|{1:N6}|{2:N6}' -f $correctedWeighted,$outsideRateWeighted,($outsideRateWeighted-$correctedWeighted)
