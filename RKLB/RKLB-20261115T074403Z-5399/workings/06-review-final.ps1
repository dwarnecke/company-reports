$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Final RKLB review. USD millions except per-share values.
# The driver arrays are imported from the independent Refute reconstruction;
# all changed schedules, discounting, terminal values and share values are
# recomputed below in a separate function.
$null = . "$PSScriptRoot\04-refute-audit.ps1"

$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic sanity check failed.' }

# V1: the assumed 2027-06-30 transaction close repays the Aireon term loan
# before 2027-10-10, triggering the disclosed 1% prepayment premium.
$aireonPrepaymentRate = [decimal]0.01
$aireonPrepaymentPremium = $aireonTermAtClose * $aireonPrepaymentRate
$cashNeedReview = $cashNeedCorrected + $aireonPrepaymentPremium
$excessDealReview = $excessStandalone - $cashNeedReview

function Review-Case {
    param(
        [object]$Case,
        [bool]$FixDA=$true,
        [bool]$FixDeal=$true,
        [bool]$FixInterest=$true,
        [bool]$FixTerminal=$true,
        [bool]$FixDilution=$true,
        [bool]$FixPremium=$true
    )

    $openingDebt = if ($Case.Deal -and $FixDeal) { $debtDealCorrected } elseif ($Case.Deal) { $debtDealModeled } else { $debtStandalone }
    $excess = if ($Case.Deal -and $FixDeal) {
        if ($FixPremium) { $excessDealReview } else { $excessDealCorrected }
    } elseif ($Case.Deal) { $excessDealModeled } else { $excessStandalone }
    $lPath = @($Case.L)
    if ($Case.Deal -and $FixDeal) { $lPath = @(1..10 | ForEach-Object { $dealLCorrected }) }

    $openingDate = [datetime]'2026-11-15'
    $debt = $openingDebt
    $df = [decimal]1
    $pv = [decimal]0
    $rows = @()
    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $endDate = $openingDate.AddYears($period).ToString('yyyy-MM-dd')
        if ($Case.Stop -gt 0 -and $period -gt $Case.Stop) {
            $df *= ([decimal]1 + $r)
            $rows += [pscustomobject]@{Period=$period;EndDate=$endDate;Revenue=[decimal]0;Margin=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Interest=[decimal]0;Tax=[decimal]0;NI=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;ClosingDebt=$debt;DF=$df}
            continue
        }

        $revenue = $Case.EH[$i]*$Case.EHPrice[$i] + $Case.NP[$i]*$nPrice[$i] + $Case.Space[$i] + $Case.Network[$i]
        $da = $Case.DA[$i]
        if ($Case.Deal -and $FixDA -and $i -eq 0) { $da = [decimal]90 + [decimal]62.094*[decimal]4*[decimal]0.375 }
        $ebit = $revenue*$Case.Margin[$i]
        $interest = $debt*$Case.DebtRate[$i]
        if ($Case.Deal -and $i -eq 0) {
            if ($FixInterest) {
                $retainedTargetDebt = $openingDebt - $debtStandalone
                $interest = $debtStandalone*$Case.DebtRate[$i] + $retainedTargetDebt*$Case.DebtRate[$i]*[decimal]0.375
            } else {
                $interest = $openingDebt*$Case.DebtRate[$i]*[decimal]0.375
            }
        }
        $pretax = $ebit - $interest
        $tax = $Case.MinTax[$i]
        if ($pretax -gt 0) {
            $candidateTax = $pretax*$Case.Tax[$i]
            if ($candidateTax -gt $tax) { $tax = $candidateTax }
        }
        $ni = $pretax - $tax
        $netInvestment = $Case.Capex[$i] - $da + $Case.WC[$i]
        $netBorrowing = $lPath[$i]*$netInvestment
        $ownerCash = $ni + $da - $Case.Capex[$i] - $Case.WC[$i] + $netBorrowing
        $debt += $netBorrowing
        $df *= ([decimal]1 + $r)
        $pv += $ownerCash/$df
        $rows += [pscustomobject]@{Period=$period;EndDate=$endDate;Revenue=$revenue;Margin=$Case.Margin[$i];DA=$da;Capex=$Case.Capex[$i];WC=$Case.WC[$i];Interest=$interest;Tax=$tax;NI=$ni;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;ClosingDebt=$debt;DF=$df}
    }

    $terminalOwnerCash = [decimal]0
    $terminalValue = [decimal]0
    if ($Case.Stop -eq 0 -and $rows[9].OwnerCash -gt 0) {
        if ($FixTerminal) {
            $rev11 = $rows[9].Revenue*([decimal]1 + $g)
            $ebit11 = $rev11*$Case.Margin[9]
            $da11 = $rows[9].DA*([decimal]1 + $g)
            $capex11 = $rows[9].Capex*([decimal]1 + $g)
            $wc11 = $rows[9].WC*([decimal]1 + $g)
            $netInvestment11 = $capex11 - $da11 + $wc11
            $netBorrowing11 = $lPath[9]*$netInvestment11
            $interest11 = $rows[9].ClosingDebt*$Case.DebtRate[9]
            $pretax11 = $ebit11 - $interest11
            $tax11 = $Case.MinTax[9]
            if ($pretax11 -gt 0) {
                $candidateTax11 = $pretax11*$Case.Tax[9]
                if ($candidateTax11 -gt $tax11) { $tax11 = $candidateTax11 }
            }
            $terminalOwnerCash = $pretax11 - $tax11 + $da11 - $capex11 - $wc11 + $netBorrowing11
        } else {
            $terminalOwnerCash = $rows[9].OwnerCash*([decimal]1 + $g)
        }
        if ($terminalOwnerCash -gt 0) { $terminalValue = $terminalOwnerCash/($r-$g) }
    }

    $equityValue = $pv + $terminalValue/$rows[9].DF + $excess
    if ($Case.Deal) {
        $allocation = if ($FixDilution) { $existingOwnerShareBound } else { $existingOwnerShare }
        $equityValue *= $allocation
    }
    $unfloored = $equityValue/$shares
    $reported = if ($unfloored -lt 0) { [decimal]0 } else { $unfloored }
    [pscustomobject]@{Value=$reported;Unfloored=$unfloored;PVFlows=$pv;TerminalOwnerCash=$terminalOwnerCash;TerminalValue=$terminalValue;PVTerminal=$terminalValue/$rows[9].DF;Excess=$excess;Rows=$rows}
}

# Reproduce the Refute sequential effects, then apply V1.
$priorValues = @{I1=[decimal]4.465368;I2=[decimal]2.056252;I3=[decimal]0;I4=[decimal]0;I5=[decimal]6.384510;I6=[decimal]6.478635;I7=[decimal]4.513179}
$reviewed = @{}
$weightedPrior = [decimal]0
$weightedReview = [decimal]0
$probability = [decimal]0

Write-Output 'SOURCE-INPUT CHECKS'
'Aireon term at assumed close={0:N6}; premium rate={1:P4}; premium={2:N6}' -f $aireonTermAtClose,$aireonPrepaymentRate,$aireonPrepaymentPremium
'Prior corrected cash need={0:N6}; reviewed={1:N6}; reviewed deal excess={2:N6}' -f $cashNeedCorrected,$cashNeedReview,$excessDealReview

Write-Output "`nSEQUENTIAL CHANGE REPRODUCTION"
'ID        R1 DA       R2 deal   R3 interest  R4 terminal  R5 dilution  V1 premium       Final'
foreach ($case in $cases) {
    $a = Review-Case $case -FixDA $false -FixDeal $false -FixInterest $false -FixTerminal $false -FixDilution $false -FixPremium $false
    $b = Review-Case $case -FixDA $true -FixDeal $false -FixInterest $false -FixTerminal $false -FixDilution $false -FixPremium $false
    $c = Review-Case $case -FixDA $true -FixDeal $true -FixInterest $false -FixTerminal $false -FixDilution $false -FixPremium $false
    $d = Review-Case $case -FixDA $true -FixDeal $true -FixInterest $true -FixTerminal $false -FixDilution $false -FixPremium $false
    $e = Review-Case $case -FixDA $true -FixDeal $true -FixInterest $true -FixTerminal $true -FixDilution $false -FixPremium $false
    $f = Review-Case $case -FixDA $true -FixDeal $true -FixInterest $true -FixTerminal $true -FixDilution $true -FixPremium $false
    $v = Review-Case $case
    $reviewed[$case.ID] = $v
    $probability += $case.P
    $weightedPrior += $case.P*$priorValues[$case.ID]
    $weightedReview += $case.P*$v.Value
    '{0} {1,12:N6} {2,12:N6} {3,13:N6} {4,12:N6} {5,12:N6} {6,12:N6} {7,11:N6}' -f $case.ID,($b.Unfloored-$a.Unfloored),($c.Unfloored-$b.Unfloored),($d.Unfloored-$c.Unfloored),($e.Unfloored-$d.Unfloored),($f.Unfloored-$e.Unfloored),($v.Unfloored-$f.Unfloored),$v.Value
}
if ([math]::Abs([double]($probability-[decimal]1)) -gt 1e-9) { throw "Probability sum failed: $probability" }

Write-Output "`nCHANGED-SCHEDULE RECOMPUTATION"
foreach ($case in $cases | Where-Object {$_.ID -ne 'I7'}) {
    $v = $reviewed[$case.ID]
    Write-Output ("`n{0} {1}: prior={2:N6}; reviewed={3:N6}; difference={4:N6}; PV flows={5:N6}; PV terminal={6:N6}; terminal OCF={7:N6}; unfloored={8:N6}" -f $case.ID,$case.Name,$priorValues[$case.ID],$v.Value,($v.Value-$priorValues[$case.ID]),$v.PVFlows,$v.PVTerminal,$v.TerminalOwnerCash,$v.Unfloored)
    'Period End           Revenue Margin       D&A     Capex        WC  Interest       Tax        NI NetBorrow        OCF   CloseDebt          DF'
    foreach ($row in $v.Rows) {
        '{0,2} {1} {2,10:N3} {3,7:P2} {4,9:N3} {5,9:N3} {6,9:N3} {7,9:N3} {8,9:N3} {9,9:N3} {10,9:N3} {11,10:N3} {12,11:N3} {13,11:N6}' -f $row.Period,$row.EndDate,$row.Revenue,$row.Margin,$row.DA,$row.Capex,$row.WC,$row.Interest,$row.Tax,$row.NI,$row.NetBorrowing,$row.OwnerCash,$row.ClosingDebt,$row.DF
    }
}

Write-Output "`nFINAL TABLE CHECKS"
'Probability sum={0:N12}' -f $probability
'Prior weighted (from displayed six-decimal values)={0:N9}' -f $weightedPrior
'Reviewed weighted={0:N9}; rounded={1:N2}; V1 effect={2:N9}' -f $weightedReview,$weightedReview,($weightedReview-$weightedPrior)

# Validate the required final bare-array JSON against the cent-rounded table.
$jsonText = @'
[
  {"name": "Integrated Network", "probability": 0.32, "fair_value": 4.46},
  {"name": "Network Anchor", "probability": 0.28, "fair_value": 2.05},
  {"name": "Merger Overreach", "probability": 0.15, "fair_value": 0.00},
  {"name": "Capital Restructuring", "probability": 0.03, "fair_value": 0.00},
  {"name": "Launch Prime", "probability": 0.12, "fair_value": 6.38},
  {"name": "Standalone Platform", "probability": 0.08, "fair_value": 6.48},
  {"name": "Standalone Retrenchment", "probability": 0.02, "fair_value": 4.51}
]
'@
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne 7) { throw 'JSON outcome count failed.' }
$jsonProbability = [decimal]0
$jsonWeighted = [decimal]0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $properties = @($parsed[$i].PSObject.Properties.Name)
    if ($properties.Count -ne 3 -or $properties[0] -ne 'name' -or $properties[1] -ne 'probability' -or $properties[2] -ne 'fair_value') { throw "JSON property schema failed at index $i" }
    $case = $cases[$i]
    if ($parsed[$i].name -ne $case.Name) { throw "JSON name failed at index $i" }
    if ([math]::Abs([double]([decimal]$parsed[$i].probability-$case.P)) -gt 1e-9) { throw "JSON probability failed at index $i" }
    $roundedValue = [math]::Round([decimal]$reviewed[$case.ID].Value,2,[System.MidpointRounding]::AwayFromZero)
    if ([decimal]$parsed[$i].fair_value -ne $roundedValue) { throw "JSON fair value failed at index $i" }
    $jsonProbability += [decimal]$parsed[$i].probability
    $jsonWeighted += [decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
}
if ([math]::Abs([double]($jsonProbability-[decimal]1)) -gt 1e-9) { throw 'JSON probability sum failed.' }
'JSON parse/schema/table match=PASS; probability={0:N12}; weighted from cent-rounded JSON={1:N6}; rounded={2:N2}' -f $jsonProbability,$jsonWeighted,$jsonWeighted
Write-Output "`nFINAL JSON"
Write-Output $jsonText
