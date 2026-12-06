Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# AMD stage 05 outside-comparison diagnostics. USD billions for consensus
# statement figures; the imported DCF uses USD millions except per share.
# Stage 04 is the corrected model and is reused rather than retyped.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function F3([decimal]$x) { '{0:N3}' -f $x }
function F8([decimal]$x) { '{0:N8}' -f $x }

# Decimal smoke test required by the analytical policy.
[decimal]$smoke = [decimal]7 / [decimal]4 + [decimal]0.25
if ($smoke -ne 2) { throw 'Decimal arithmetic smoke test failed' }

# Consensus source: S&P Global Market Intelligence estimates displayed by
# Simply Wall St on 2026-11-15. FY2026 Q4 is derived from the annual estimate
# less AMD's filed 9M actual. Periods are rebased to the run's exact dates.
[decimal]$consRev26 = 52.234
[decimal]$consRev27 = 95.880
[decimal]$consRev28 = 135.119
[decimal]$consNi26 = 10.133
[decimal]$consNi27 = 25.648
[decimal]$consNi28 = 39.545
[decimal]$actual9mRev26 = 35.166
[decimal]$actual9mNi26 = 6.108
[decimal]$consQ4Rev26 = $consRev26 - $actual9mRev26
[decimal]$consQ4Ni26 = $consNi26 - $actual9mNi26
[decimal]$p1Q4Fraction = [decimal]41 / [decimal]91
[decimal]$p1Fy27Fraction = [decimal]324 / [decimal]364
[decimal]$p2Fy27Fraction = [decimal]40 / [decimal]364
[decimal]$p2Fy28Fraction = [decimal]326 / [decimal]371

[decimal]$consP1Rev = $consQ4Rev26*$p1Q4Fraction + $consRev27*$p1Fy27Fraction
[decimal]$consP1Ni = $consQ4Ni26*$p1Q4Fraction + $consNi27*$p1Fy27Fraction
[decimal]$consP2Rev = $consRev27*$p2Fy27Fraction + $consRev28*$p2Fy28Fraction
[decimal]$consP2Ni = $consNi27*$p2Fy27Fraction + $consNi28*$p2Fy28Fraction

# Model comparison series. O5 is an event/recovery method and has no operating
# revenue or net-income statement, so it contributes zero to these two series.
[decimal]$modelP1Rev = 0; [decimal]$modelP1Ni = 0
[decimal]$modelP2Rev = 0; [decimal]$modelP2Ni = 0
foreach ($m in $s4.Models) {
    $modelP1Rev += $m.Case.Probability * ($m.Rows[0].Revenue / 1000)
    $modelP1Ni += $m.Case.Probability * ($m.Rows[0].NI / 1000)
    $modelP2Rev += $m.Case.Probability * ($m.Rows[1].Revenue / 1000)
    $modelP2Ni += $m.Case.Probability * ($m.Rows[1].NI / 1000)
}
$o2 = $s4.Models | Where-Object { $_.Case.Id -eq 'O2' }
[decimal]$o2P1Rev = $o2.Rows[0].Revenue / 1000
[decimal]$o2P1Ni = $o2.Rows[0].NI / 1000
[decimal]$o2P2Rev = $o2.Rows[1].Revenue / 1000
[decimal]$o2P2Ni = $o2.Rows[1].NI / 1000

# Gap decomposition: scale is revenue gap at O2's modeled net margin. The
# outside source does not reconcile its forecast "earnings" basis to GAAP or
# AMD's non-GAAP definition, so basis and the remaining margin allocation are
# not separately computable. Their combined remainder is still shown.
[decimal]$p1Gap = $consP1Ni - $o2P1Ni
[decimal]$p2Gap = $consP2Ni - $o2P2Ni
[decimal]$p1Scale = ($consP1Rev-$o2P1Rev)*($o2P1Ni/$o2P1Rev)
[decimal]$p2Scale = ($consP2Rev-$o2P2Rev)*($o2P2Ni/$o2P2Rev)
[decimal]$p1BasisPlusMargin = $p1Gap-$p1Scale
[decimal]$p2BasisPlusMargin = $p2Gap-$p2Scale

function Copy-Case([object]$c) {
    New-Case $c.Id $c.Name $c.Probability $c.Dc1 $c.Cg1 $c.Emb1 `
        ([decimal[]]$c.DcGrowth.Clone()) ([decimal[]]$c.CgGrowth.Clone()) ([decimal[]]$c.EmbGrowth.Clone()) `
        ([decimal[]]$c.Margin.Clone()) ([decimal[]]$c.Tax.Clone()) ([decimal[]]$c.CapexPct.Clone()) `
        ([decimal[]]$c.DaPct.Clone()) ([decimal[]]$c.NwcPct.Clone()) ([decimal[]]$c.OtherPct.Clone()) $c.G
}

# C1 diagnostic: substitute consensus total revenue into only O2 P1 and P2,
# preserve O2's original segment mix in each period, and restore the original
# segment revenue levels in P3. Margins and all other assumptions are unchanged.
$c1 = Copy-Case $o2.Case
[decimal]$origP1 = $c1.Dc1+$c1.Cg1+$c1.Emb1
[decimal]$origDc2 = $c1.Dc1*(1+$c1.DcGrowth[0])
[decimal]$origCg2 = $c1.Cg1*(1+$c1.CgGrowth[0])
[decimal]$origEmb2 = $c1.Emb1*(1+$c1.EmbGrowth[0])
[decimal]$origP2 = $origDc2+$origCg2+$origEmb2
[decimal]$origDc3 = $origDc2*(1+$c1.DcGrowth[1])
[decimal]$origCg3 = $origCg2*(1+$c1.CgGrowth[1])
[decimal]$origEmb3 = $origEmb2*(1+$c1.EmbGrowth[1])
[decimal]$p1ScaleFactor = ($consP1Rev*1000)/$origP1
$c1.Dc1 *= $p1ScaleFactor; $c1.Cg1 *= $p1ScaleFactor; $c1.Emb1 *= $p1ScaleFactor
[decimal]$newDc2 = ($consP2Rev*1000)*$origDc2/$origP2
[decimal]$newCg2 = ($consP2Rev*1000)*$origCg2/$origP2
[decimal]$newEmb2 = ($consP2Rev*1000)*$origEmb2/$origP2
$c1.DcGrowth[0]=$newDc2/$c1.Dc1-1; $c1.CgGrowth[0]=$newCg2/$c1.Cg1-1; $c1.EmbGrowth[0]=$newEmb2/$c1.Emb1-1
$c1.DcGrowth[1]=$origDc3/$newDc2-1; $c1.CgGrowth[1]=$origCg3/$newCg2-1; $c1.EmbGrowth[1]=$origEmb3/$newEmb2-1
$c1Model = Invoke-Dcf $c1 $s4.L $minimumOperatingCash $correctedLongCapital $correctedExcessAssets $debtCarryingAmount
[decimal]$c1O2Effect = $c1Model.PerShare-$o2.PerShare
[decimal]$c1WeightedEffect = $o2.Case.Probability*$c1O2Effect

function Set-AtRate([decimal]$newRate) {
    [decimal]$savedRate=$script:r
    $script:r=$newRate
    try { Get-Set "Rate $newRate" $exactCases $s4.L $minimumOperatingCash $correctedLongCapital $correctedExcessAssets $debtCarryingAmount $minimumOperatingCash $correctedLongCapital }
    finally { $script:r=$savedRate }
}
function Set-AtShares([decimal]$newShares) {
    [decimal]$savedShares=$script:shares
    $script:shares=$newShares
    try { Get-Set "Shares $newShares" $exactCases $s4.L $minimumOperatingCash $correctedLongCapital $correctedExcessAssets $debtCarryingAmount $minimumOperatingCash $correctedLongCapital }
    finally { $script:shares=$savedShares }
}
function Set-AtTerminalGrowth([decimal]$newG) {
    $cases=@()
    foreach($c in $exactCases){$x=Copy-Case $c;$x.G=$newG;$cases+=$x}
    Get-Set "Terminal growth $newG" $cases $s4.L $minimumOperatingCash $correctedLongCapital $correctedExcessAssets $debtCarryingAmount $minimumOperatingCash $correctedLongCapital
}

$rate950=Set-AtRate 0.095
$rate900=Set-AtRate 0.09
$rate1000=Set-AtRate 0.10
$rate1830=Set-AtRate 0.183
$shares1630=Set-AtShares 1630
$shares1740=Set-AtShares 1740
$growth300=Set-AtTerminalGrowth 0.03
$growth250=Set-AtTerminalGrowth 0.025
[decimal]$safety15Value=$s4.Weighted*(1-0.15)

Write-Output 'CONSENSUS INPUTS AND REBASING (USD billions)'
Write-Output "FY26 revenue=$consRev26 earnings=$consNi26; filed 9M revenue=$actual9mRev26 NI=$actual9mNi26; implied Q4 revenue=$consQ4Rev26 NI=$consQ4Ni26"
Write-Output "FY27 revenue=$consRev27 earnings=$consNi27; FY28 revenue=$consRev28 earnings=$consNi28"
Write-Output "P1 fractions Q4FY26=41/91 FY27=324/364; revenue=$(F8 $consP1Rev) NI=$(F8 $consP1Ni) EPS=$(F8 ($consP1Ni*1000/$shares))"
Write-Output "P2 fractions FY27=40/364 FY28=326/371; revenue=$(F8 $consP2Rev) NI=$(F8 $consP2Ni) EPS=$(F8 ($consP2Ni*1000/$shares))"
Write-Output ''
Write-Output 'MODEL COMPARATORS (USD billions except EPS)'
Write-Output "P1 weighted revenue=$(F8 $modelP1Rev) NI=$(F8 $modelP1Ni) EPS=$(F8 ($modelP1Ni*1000/$shares)); O2 revenue=$(F8 $o2P1Rev) NI=$(F8 $o2P1Ni) EPS=$(F8 ($o2P1Ni*1000/$shares))"
Write-Output "P2 weighted revenue=$(F8 $modelP2Rev) NI=$(F8 $modelP2Ni) EPS=$(F8 ($modelP2Ni*1000/$shares)); O2 revenue=$(F8 $o2P2Rev) NI=$(F8 $o2P2Ni) EPS=$(F8 ($o2P2Ni*1000/$shares))"
Write-Output ''
Write-Output 'GAP DECOMPOSITION'
Write-Output "P1 consensus-minus-O2 NI gap=$(F8 $p1Gap); scale=$(F8 $p1Scale); basis-plus-margin remainder=$(F8 $p1BasisPlusMargin)"
Write-Output "P2 consensus-minus-O2 NI gap=$(F8 $p2Gap); scale=$(F8 $p2Scale); basis-plus-margin remainder=$(F8 $p2BasisPlusMargin)"
Write-Output ''
Write-Output 'DISCREPANCY AND BRIDGE EFFECTS (per share)'
Write-Output "C1 O2 two-period consensus revenue only effect=$(F8 $c1O2Effect); weighted=$(F8 $c1WeightedEffect); P3 restored=$([decimal]::Round($c1Model.Rows[2].Revenue-$o2.Rows[2].Revenue,8))"
Write-Output "Rate 9.50% effect weighted=$(F8 ($rate950.Weighted-$s4.Weighted)) result=$(F8 $rate950.Weighted)"
Write-Output "Rate 9.00% effect weighted=$(F8 ($rate900.Weighted-$s4.Weighted)) result=$(F8 $rate900.Weighted)"
Write-Output "Rate 10.00% effect weighted=$(F8 ($rate1000.Weighted-$s4.Weighted)) result=$(F8 $rate1000.Weighted)"
Write-Output "Rate 18.30% effect weighted=$(F8 ($rate1830.Weighted-$s4.Weighted)) result=$(F8 $rate1830.Weighted)"
Write-Output "Shares 1.630bn effect: O1=$(F8 ($shares1630.Models[0].PerShare-$s4.Models[0].PerShare)) O2=$(F8 ($shares1630.Models[1].PerShare-$s4.Models[1].PerShare)) O3=$(F8 ($shares1630.Models[2].PerShare-$s4.Models[2].PerShare)) O4=$(F8 ($shares1630.Models[3].PerShare-$s4.Models[3].PerShare)) O5=$(F8 ($shares1630.O5-$s4.O5)) weighted=$(F8 ($shares1630.Weighted-$s4.Weighted)) result=$(F8 $shares1630.Weighted)"
Write-Output "Shares 1.740bn effect: O1=$(F8 ($shares1740.Models[0].PerShare-$s4.Models[0].PerShare)) O2=$(F8 ($shares1740.Models[1].PerShare-$s4.Models[1].PerShare)) O3=$(F8 ($shares1740.Models[2].PerShare-$s4.Models[2].PerShare)) O4=$(F8 ($shares1740.Models[3].PerShare-$s4.Models[3].PerShare)) O5=$(F8 ($shares1740.O5-$s4.O5)) weighted=$(F8 ($shares1740.Weighted-$s4.Weighted)) result=$(F8 $shares1740.Weighted)"
Write-Output "Terminal g 3.00% effect weighted=$(F8 ($growth300.Weighted-$s4.Weighted)) result=$(F8 $growth300.Weighted)"
Write-Output "Terminal g 2.50% all outcomes effect weighted=$(F8 ($growth250.Weighted-$s4.Weighted)) result=$(F8 $growth250.Weighted)"
Write-Output "15% safety haircut effect weighted=$(F8 ($safety15Value-$s4.Weighted)) result=$(F8 $safety15Value)"
