$ErrorActionPreference = 'Stop'
$rebuild = Join-Path $PSScriptRoot '03-refute-rebuild.ps1'
$oldModel = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$names = [ordered]@{A='Incumbent Recovery';B='Production Impairment';C='Third Supplier';D='Distressed Restructuring'}
# MarketScreener annual and quarterly projected income statements, accessed 2026-12-15, USD billions.
$fiscalRevenue = @{2027=109.244d;2028=121.734d}
$fiscalCommon = @{2027=1.774d;2028=5.188d}
$q4Revenue = @{2026=25.518d;2027=29.231d;2028=121.734d - 29.422d - 30.258d - 31.718d}
$q4Common = @{2026=-.6026d;2027=.7485d;2028=5.188d - 1.244d - 1.319d - 1.562d}
$publishedBasisAmortization = @{2026=.034d;2027=.180d;2028=.221d}

$stages = foreach ($i in 0..3) { & $rebuild -Stage $i -Raw }
$base = $stages[0]
$final = $stages[3]
$prior = & $oldModel -Mode Raw
$caseKeys = @('A','B','C','D')
foreach ($i in 0..3) {
    if ([Math]::Abs([decimal]($base.Cases[$i].Value - $prior.Cases[$i].Value)) -gt .00000001d) { throw 'Legacy value did not reproduce.' }
}
$variants = [ordered]@{RateDown=@{RateShift=-.01d};RateUp=@{RateShift=.01d};NoDebt=@{BorrowingMultiplier=0d};NoFade=@{HoldRatios=$true}}
$sens = @{}
foreach ($variant in $variants.Keys) {
    $sim = & $rebuild -Stage 0 -Run $variant -Raw
    $legacy = & $oldModel -Mode Raw -Override $variants[$variant]
    foreach ($i in 0..3) {
        if ([Math]::Abs([decimal]($sim.Cases[$i].Value - $legacy.Cases[$i].Value)) -gt .00000001d) { throw "Legacy sensitivity failed: $variant" }
    }
    $sens[$variant] = & $rebuild -Stage 3 -Run $variant -Raw
}

function Round-Cent([decimal]$n) { [decimal]::Round($n,2,[MidpointRounding]::AwayFromZero) }
[decimal]$roundedWeighted = 0d
[decimal]$probSum = 0d
foreach ($case in $final.Cases) {
    $roundedWeighted += $case.Probability * (Round-Cent $case.Value)
    $probSum += $case.Probability
    if ($case.Probability -ge .10d -and $case.Probability % .05d -ne 0d) { throw 'Probability step failed.' }
    if ($case.Probability % .01d -ne 0d) { throw 'Probability precision failed.' }
}
if ([Math]::Abs([decimal]($probSum - 1d)) -gt .000000001d) { throw 'Probability sum failed.' }
if ((Round-Cent $roundedWeighted) -ne (Round-Cent $final.Weighted)) { throw 'Printed outcomes do not recompute to the printed fair value.' }
$jsonLines = for ($i=0; $i -lt $caseKeys.Count; $i++) {
    $id = $caseKeys[$i]
    $c = $final.Cases[$i]
    $separator = ','
    if ($i -eq $caseKeys.Count-1) { $separator = '' }
    $pText = $c.Probability.ToString('F2',[cultureinfo]::InvariantCulture)
    $vText = (Round-Cent $c.Value).ToString('F2',[cultureinfo]::InvariantCulture)
    '  {"name": "' + $names[$id] + '", "probability": ' + $pText + ', "fair_value": ' + $vText + '}' + $separator
}
$json = ( @('[') + $jsonLines + @(']') ) -join "`n"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne 4) { throw 'JSON does not have four objects.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $p = $parsed[$i]; $c = $final.Cases[$i]
    if (($p.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $p.name -ne $names[$c.ID] -or [decimal]$p.probability -ne $c.Probability -or [decimal]$p.fair_value -ne (Round-Cent $c.Value)) { throw 'JSON and printed table differ.' }
}

'## Consensus diagnostics'
$gcProb = .65d + .20d + .10d
foreach ($i in 0..1) {
    $year = 2027 + $i
    $stub = 16d / 92d
    $sales = $fiscalRevenue[$year] + $stub * ($q4Revenue[$year-1] - $q4Revenue[$year])
    $common = $fiscalCommon[$year] + $stub * ($q4Common[$year-1] - $q4Common[$year])
    $a = $final.Schedules.A[$i]; $b = $final.Schedules.B[$i]; $c = $final.Schedules.C[$i]
    $knownSales = .65d * $a.Sales + .20d * $b.Sales + .10d * $c.Sales
    $knownCommon = .65d * $a.Common + .20d * $b.Common + .10d * $c.Common
    $scale = ($sales - $a.Sales) * $a.Common / $a.Sales
    $gap = $common - $a.Common
    $unallocated = $gap - $scale
    $noncash = 16d / (365d + [int][datetime]::IsLeapYear($year))
    $knownAmortization = $publishedBasisAmortization[$year] * (1d - $noncash)
    if ($i -eq 0) { $knownAmortization += $publishedBasisAmortization[$year-1] * $stub }
    if ($i -eq 1) { $knownAmortization += $publishedBasisAmortization[$year-1] * 16d / 365d }
    '| {0} | Outside | {1:F4} | {2:F4} | {3:F4} |' -f ($i+1),$sales,$common,($common/$final.Shares)
    '| {0} | A | {1:F4} | {2:F4} | {3:F4} |' -f ($i+1),$a.Sales,$a.Common,($a.Common/$final.Shares)
    '| {0} | Weighted conditional on going concern | {1:F4} | {2:F4} | {3:F4} |' -f ($i+1),($knownSales/$gcProb),($knownCommon/$gcProb),($knownCommon/$gcProb/$final.Shares)
    '| {0} | Weighted known contribution | {1:F4} | {2:F4} | {3:F4} |' -f ($i+1),$knownSales,$knownCommon,($knownCommon/$final.Shares)
    'P{0} NI gap {1:F4}, scale {2:F4}, combined basis/margin {3:F4}, potential noncash revenue basis {4:F4}' -f ($i+1),$gap,$scale,$unallocated,$knownAmortization
}

'## Recomputed and revised'
'| ID | Before | Independent before | Revised | Unfloored revised | Explicit PV | TV | TV PV | Finite shield PV |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($i in 0..3) {
    $c = $final.Cases[$i]
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F3} | {6:F3} | {7:F3} | {8:F3} |' -f $c.ID,$prior.Cases[$i].Value,$base.Cases[$i].Value,$c.Value,$c.Unfloored,$c.ExplicitPV,$c.TerminalValue,$c.TerminalPV,$c.ShieldPV
}
'## Changes by finding'
foreach ($stage in 1..3) {
    'F{0} effect {1:+0.000000;-0.000000}' -f $stage,($stages[$stage].Weighted - $stages[$stage-1].Weighted)
    foreach ($i in 0..2) {
        '| F{0} | {1} | {2:F2} to {2:F2} | {3:F2} to {4:F2} |' -f $stage,$caseKeys[$i],$final.Cases[$i].Probability,$stages[$stage-1].Cases[$i].Value,$stages[$stage].Cases[$i].Value
    }
}
'## Cash-flow rows changed'
'| ID | P | Interest | Cash tax | Common NI | WC investment | Net borrowing | Owner cash flow | PV |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $caseKeys[0..2]) {
    foreach ($i in 0..9) {
        $c = $final.Schedules[$id][$i]; $b = $base.Schedules[$id][$i]
        $isChanged = $false
        foreach ($key in @('Interest','Tax','Common','WCInvestment','NetBorrow','OwnerCash','PV')) {
            if ([decimal]::Round($c.$key,3) -ne [decimal]::Round($b.$key,3)) { $isChanged = $true }
        }
        if ($isChanged) {
            '| {0} | {1} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} |' -f $id,$c.P,$c.Interest,$c.Tax,$c.Common,$c.WCInvestment,$c.NetBorrow,$c.OwnerCash,$c.PV
        }
    }
}
'## Revised operating capital rows'
'| ID | P | Payables and accruals | Net WC | Other assets | IC | Debt | Operating equity |'
'|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $caseKeys[0..2]) {
    foreach ($c in $final.Schedules[$id]) {
        '| {0} | {1} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} |' -f $id,$c.P,$c.Payables,$c.WorkingCapital,$c.OtherAssets,$c.IC,$c.Debt,$c.Equity
    }
}
'## Revised sensitivity, including weighted'
foreach ($i in 0..2) {
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $caseKeys[$i],$sens.RateDown.Cases[$i].Value,$sens.RateUp.Cases[$i].Value,$sens.NoDebt.Cases[$i].Value,$sens.NoFade.Cases[$i].Value
}
'| Weighted | {0:F2} | {1:F2} | {2:F2} | {3:F2} |' -f $sens.RateDown.Weighted,$sens.RateUp.Weighted,$sens.NoDebt.Weighted,$sens.NoFade.Weighted
'Weighted {0:F8}, from the printed values {1:F4}, to cent {2:F2}' -f $final.Weighted,$roundedWeighted,(Round-Cent $roundedWeighted)
$json
