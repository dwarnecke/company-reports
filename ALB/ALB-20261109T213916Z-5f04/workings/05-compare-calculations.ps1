$ErrorActionPreference = 'Stop'

# ALB compare-stage calculations. USD millions except per-share values and
# shares (millions). All material arithmetic is decimal.
if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal test failed.' }

# Reload the independently recomputed, post-refute schedules and suppress their
# report output. Dot-sourcing preserves Run-Model, $final and the input objects.
$priorOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

$modelShares = [decimal]'137.136849'
$correctConfig = [pscustomobject]@{
    Name='Corrected'; R=[decimal]'.0906'; Equity=$correctEquity; NWC=$correctNWC
    PreferredDividend=$correctPreferredDividend; RemoveO4Assets=$true
}
$correct = Run-Model $correctConfig

# Current public consensus snapshot from QDD Research, retrieved 2026-11-09.
# QDD labels EPS as consensus; it is broker-adjusted/non-GAAP. Net income below
# is therefore a derived adjusted earnings equivalent at this run's share count.
$consensus = @{
    2026 = [pscustomobject]@{Revenue=[decimal]'6024'; EPS=[decimal]'10.83'}
    2027 = [pscustomobject]@{Revenue=[decimal]'5980'; EPS=[decimal]'9.89'}
    2028 = [pscustomobject]@{Revenue=[decimal]'6206'; EPS=[decimal]'10.59'}
}

function Blend-Consensus([int]$yearA,[decimal]$daysA,[int]$yearB,[decimal]$daysB) {
    [decimal]$days=$daysA+$daysB
    [decimal]$revenue=($consensus[$yearA].Revenue*$daysA+$consensus[$yearB].Revenue*$daysB)/$days
    [decimal]$eps=($consensus[$yearA].EPS*$daysA+$consensus[$yearB].EPS*$daysB)/$days
    [decimal]$ni=$eps*$modelShares
    [pscustomobject]@{Revenue=$revenue;EPS=$eps;NI=$ni;Days=$days}
}

# P1 contains 52 days of 2026 and 313 of 2027. P2 contains 52 days of 2027
# and 314 of leap-year 2028.
$consP1=Blend-Consensus 2026 ([decimal]52) 2027 ([decimal]313)
$consP2=Blend-Consensus 2027 ([decimal]52) 2028 ([decimal]314)

function Weighted-Model-Period([int]$period) {
    [decimal]$rev=0;[decimal]$ni=0
    foreach($o in $correct.Outcomes){
        $rev += $o.Probability*$o.Rows[$period-1].Revenue
        $ni += $o.Probability*$o.Rows[$period-1].NI
    }
    [pscustomobject]@{Revenue=$rev;NI=$ni;EPS=$ni/$modelShares}
}
$weightedP1=Weighted-Model-Period 1
$weightedP2=Weighted-Model-Period 2
$o2=$correct.Outcomes|Where-Object ID -eq 'O2'
$o2P1=[pscustomobject]@{Revenue=$o2.Rows[0].Revenue;NI=$o2.Rows[0].NI;EPS=$o2.Rows[0].NI/$modelShares}
$o2P2=[pscustomobject]@{Revenue=$o2.Rows[1].Revenue;NI=$o2.Rows[1].NI;EPS=$o2.Rows[1].NI/$modelShares}

# Gap decomposition: consensus adjusted NI minus O2 common NI. The adjusted
# consensus uses the if-converted method, while O2 pays the two remaining
# preferred dividends in P1. Scale applies O2's own net margin to the revenue
# difference. Margin is the exact residual, including unseparated nonoperating
# and accounting-basis differences.
function Gap-Parts($c,$m,[decimal]$basis) {
    [decimal]$gap=$c.NI-$m.NI
    [decimal]$scale=($c.Revenue-$m.Revenue)*($m.NI/$m.Revenue)
    [decimal]$margin=$gap-$basis-$scale
    [pscustomobject]@{Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin;Check=$basis+$scale+$margin}
}
$gapP1=Gap-Parts $consP1 $o2P1 $correctPreferredDividend
$gapP2=Gap-Parts $consP2 $o2P2 ([decimal]0)

# Diagnostic rate conventions from outside DCFs. These preserve every model
# driver and change only r.
$at10=Run-Model ([pscustomobject]@{Name='Morningstar rate';R=[decimal]'.10';Equity=$correctEquity;NWC=$correctNWC;PreferredDividend=$correctPreferredDividend;RemoveO4Assets=$true})
$at105=Run-Model ([pscustomobject]@{Name='MCH rate';R=[decimal]'.105';Equity=$correctEquity;NWC=$correctNWC;PreferredDividend=$correctPreferredDividend;RemoveO4Assets=$true})

function Weighted-With-TerminalMultiple([decimal]$multiple,[string]$basis) {
    [decimal]$weighted=0
    $values=@()
    foreach($o in $correct.Outcomes){
        if($o.ID -eq 'O5'){$value=[decimal]0}
        else {
            $last=$o.Rows[9]
            if($basis -eq 'EBITDA'){
                # Forward P11 EBITDA; all P10 components grow at the outcome g.
                $sp=$S|Where-Object ID -eq $o.ID
                [decimal]$terminalMetric=$last.EBITDA*(1+$sp.G)
                # EV/EBITDA terminal is converted to common equity by removing
                # terminal debt. No terminal excess cash is assumed.
                [decimal]$terminalEquity=$terminalMetric*$multiple-$last.Debt
            } elseif($basis -eq 'FCF') {
                # MCH defines FCF as NOPAT + D&A - capex - delta NWC. The
                # closest policy-aligned model metric excludes net borrowing
                # and other financing from owner cash.
                [decimal]$terminalMetric=$last.Owner-$last.NB
                [decimal]$terminalEquity=$terminalMetric*$multiple
            } else {throw "Unknown terminal basis $basis"}
            [decimal]$pvTerminal=$terminalEquity/$last.DF
            [decimal]$equity=$o.PVExplicit+$pvTerminal+$excessAssets
            $value=$equity/$modelShares
            if($value -lt 0){$value=[decimal]0}
        }
        $values += [pscustomobject]@{ID=$o.ID;Value=$value}
        $weighted += $o.Probability*$value
    }
    return [pscustomobject]@{Weighted=$weighted;Values=$values}
}

$morningstarMultiple=Weighted-With-TerminalMultiple ([decimal]'11.5') 'EBITDA'
$mchMultiple=Weighted-With-TerminalMultiple ([decimal]'10') 'FCF'

# MCH used 119m diluted shares from stale annual data. This diagnostic changes
# only the denominator, not the post-refute dollar equity values.
$mchShareDiagnostic=$correct.Weighted*$modelShares/[decimal]'119'

Write-Output 'CONSENSUS REBASE'
Write-Output 'Period|Series|Revenue|Net income|EPS'
Write-Output ("P1|Consensus adjusted|{0:N3}|{1:N3}|{2:N4}" -f $consP1.Revenue,$consP1.NI,$consP1.EPS)
Write-Output ("P1|Probability-weighted model|{0:N3}|{1:N3}|{2:N4}" -f $weightedP1.Revenue,$weightedP1.NI,$weightedP1.EPS)
Write-Output ("P1|O2 Core harvest|{0:N3}|{1:N3}|{2:N4}" -f $o2P1.Revenue,$o2P1.NI,$o2P1.EPS)
Write-Output ("P2|Consensus adjusted|{0:N3}|{1:N3}|{2:N4}" -f $consP2.Revenue,$consP2.NI,$consP2.EPS)
Write-Output ("P2|Probability-weighted model|{0:N3}|{1:N3}|{2:N4}" -f $weightedP2.Revenue,$weightedP2.NI,$weightedP2.EPS)
Write-Output ("P2|O2 Core harvest|{0:N3}|{1:N3}|{2:N4}" -f $o2P2.Revenue,$o2P2.NI,$o2P2.EPS)

Write-Output ''
Write-Output 'GAP DECOMPOSITION (CONSENSUS LESS O2)'
Write-Output 'Period|Gap|Basis|Scale|Margin|Check'
Write-Output ("P1|{0:N3}|{1:N3}|{2:N3}|{3:N3}|{4:N3}" -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,$gapP1.Check)
Write-Output ("P2|{0:N3}|{1:N3}|{2:N3}|{3:N3}|{4:N3}" -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,$gapP2.Check)

Write-Output ''
Write-Output 'OUTSIDE-METHOD DIAGNOSTICS'
Write-Output 'Method|Changed convention|Value|Effect versus corrected 77.9646'
Write-Output ("Morningstar|r 9.06% to 10.00%|{0:N4}|{1:N4}" -f $at10.Weighted,($at10.Weighted-$correct.Weighted))
Write-Output ("Morningstar|Gordon terminal to 11.5x P11 EBITDA less debt|{0:N4}|{1:N4}" -f $morningstarMultiple.Weighted,($morningstarMultiple.Weighted-$correct.Weighted))
Write-Output ("MCH|r 9.06% to 10.50%|{0:N4}|{1:N4}" -f $at105.Weighted,($at105.Weighted-$correct.Weighted))
Write-Output ("MCH|Gordon terminal to 10x P10 pre-borrowing owner cash|{0:N4}|{1:N4}" -f $mchMultiple.Weighted,($mchMultiple.Weighted-$correct.Weighted))
Write-Output ("MCH|shares 137.136849m to 119m|{0:N4}|{1:N4}" -f $mchShareDiagnostic,($mchShareDiagnostic-$correct.Weighted))

Write-Output ''
Write-Output 'PER-OUTCOME DIAGNOSTIC EFFECTS'
Write-Output 'Convention|O1|O2|O3|O4|O5|Weighted'
Write-Output ("Morningstar rate|{0:N4}|{1:N4}|{2:N4}|{3:N4}|{4:N4}|{5:N4}" -f ($at10.Outcomes[0].Value-$correct.Outcomes[0].Value),($at10.Outcomes[1].Value-$correct.Outcomes[1].Value),($at10.Outcomes[2].Value-$correct.Outcomes[2].Value),($at10.Outcomes[3].Value-$correct.Outcomes[3].Value),($at10.Outcomes[4].Value-$correct.Outcomes[4].Value),($at10.Weighted-$correct.Weighted))
Write-Output ("Morningstar terminal|{0:N4}|{1:N4}|{2:N4}|{3:N4}|{4:N4}|{5:N4}" -f ($morningstarMultiple.Values[0].Value-$correct.Outcomes[0].Value),($morningstarMultiple.Values[1].Value-$correct.Outcomes[1].Value),($morningstarMultiple.Values[2].Value-$correct.Outcomes[2].Value),($morningstarMultiple.Values[3].Value-$correct.Outcomes[3].Value),($morningstarMultiple.Values[4].Value-$correct.Outcomes[4].Value),($morningstarMultiple.Weighted-$correct.Weighted))
Write-Output ("MCH shares|{0:N4}|{1:N4}|{2:N4}|{3:N4}|{4:N4}|{5:N4}" -f ($correct.Outcomes[0].Value*$modelShares/[decimal]'119'-$correct.Outcomes[0].Value),($correct.Outcomes[1].Value*$modelShares/[decimal]'119'-$correct.Outcomes[1].Value),($correct.Outcomes[2].Value*$modelShares/[decimal]'119'-$correct.Outcomes[2].Value),($correct.Outcomes[3].Value*$modelShares/[decimal]'119'-$correct.Outcomes[3].Value),([decimal]0),($mchShareDiagnostic-$correct.Weighted))

# Reproducibility assertions.
if ([math]::Abs([double]($correct.Weighted-[decimal]'77.9646')) -gt .0001){throw 'Corrected weighted value mismatch'}
if ($gapP1.Check -ne $gapP1.Gap -or $gapP2.Check -ne $gapP2.Gap){throw 'Gap decomposition does not add'}
