[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# MarketScreener, "Company Events Publications and Financial Calendar",
# annual and quarterly results, December 4, 2026 retrieval. USD billions.
$fiscalSales = [decimal[]]@(79.365, 88.442, 98.113)
$fiscalProfit = [decimal[]]@(12.244, 14.252, 16.555)
$q4Sales = [decimal[]]@(20.770, 22.945, (98.113d - 21.495d - 25.036d - 25.728d))
$q4Profit = [decimal[]]@(3.007, 3.624, (16.555d - 3.198d - 4.465d - 4.504d))
[decimal]$stub = [decimal]27 / 92
[decimal]$foreverGrowth = 0.03
[decimal]$tolerance = 0.000000001
$publishedOriginal = @{A=331.28d; B=419.24d; C=273.74d; E=258.87d; D=169.27d; Z=0d}
$publishedProbabilities = @{A=0.40d; B=0.25d; C=0.15d; E=0.10d; D=0.09d; Z=0.01d}
$culture = [Globalization.CultureInfo]::InvariantCulture
$engine = Join-Path $PSScriptRoot '03-refute-rebuild.ps1'

function AssertNear([decimal]$actual, [decimal]$expected, [string]$item) {
    if ([Math]::Abs($actual - $expected) -gt $tolerance) {
        throw "${item}: $actual did not equal $expected"
    }
}

function Fixed([decimal]$number, [int]$places = 2) {
    $number.ToString("F$places", $culture)
}

function Rounded([decimal]$number) {
    [Math]::Round($number, 2, [MidpointRounding]::AwayFromZero)
}

$original = & $engine -Edition Original -AsObject
$cycleOnly = & $engine -Edition Cycle -AsObject
$waterfall = & $engine -Edition Waterfall -AsObject
$final = & $engine -AsObject
$minus = & $engine -RateChange (-0.01d) -AsObject
$plus = & $engine -RateChange 0.01d -AsObject
$noNewDebt = & $engine -WithoutNewDebt -AsObject
$freeze = & $engine -FreezeBeforeFade -AsObject

AssertNear $original.Rate (0.0508d + 0.0462d) 'Base rate'
AssertNear $minus.Rate 0.0870d 'Lower rate'
AssertNear $plus.Rate 0.1070d 'Higher rate'
AssertNear ($final.Leverage * 28.008d) 10.650d 'Debt share'
AssertNear ($final.ShareCount * 1000d) (457.594174d - 0.4d + 1.8d) 'Share count'
AssertNear (1d / 1.10d / 1.10d * 121d) 100d 'Known discount example'

$sections = [Collections.Generic.List[string]]::new()
$sections.Add('## Internal rebuild')
$sections.Add('')
$sections.Add('| Outcome | Modeled value | Your recomputed value |')
$sections.Add('|---|---:|---:|')
foreach ($o in $original.Outcomes) {
    AssertNear $o.Printed $publishedOriginal[$o.ID] "$($o.ID) published original value"
    $sections.Add("| $($o.ID) $($o.Name) | $(Fixed $publishedOriginal[$o.ID]) | $(Fixed $o.Printed) |")
}

$sections.Add('')
$sections.Add('## Changed annual schedules')
$sections.Add('')
$sections.Add('| Period | Added EBIT, all going concerns | Added common NI and owner cash, all going concerns |')
$sections.Add('|---|---:|---:|')
for ($i=0; $i -lt 6; $i++) {
    $old = $original.Outcomes[0].Periods[$i]
    $new = $final.Outcomes[0].Periods[$i]
    $sections.Add("| P$($i+1) | $(Fixed ($new.Ebit-$old.Ebit) 4) | $(Fixed ($new.Ni-$old.Ni) 4) |")
}
$sections.Add('')
$sections.Add('| ID | Period | Construction / Resource / Generation / Other Energy / Finance | Sales | EBIT | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Operating capital / industrial debt / operating equity |')
$sections.Add('|---|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|')
$going = @($final.Outcomes | Where-Object ID -ne Z)
foreach ($o in $going) {
    $before = $original.Outcomes | Where-Object ID -eq $o.ID
    AssertNear ($o.Periods[6].Revenue / $o.Periods[5].Revenue) 0.76d "$($o.ID) exact downturn"
    for ($j=0; $j -lt $o.Periods.Count; $j++) {
        $row = $o.Periods[$j]
        AssertNear ($row.Capital - $row.Debt) $row.OperatingEquity "$($o.ID) P$($j+1) finance balance"
        AssertNear ($row.Cash+$row.NetPpe+$row.AcquisitionAssets+$row.Loans-$row.AssetFunding+$row.OtherNetAssets+$row.NonCashWc) $row.Capital "$($o.ID) P$($j+1) operating balance"
        AssertNear ($row.Ni+$row.Da-$row.Capex-$row.ChangeWc-$row.OtherReinvestment+$row.NetBorrowing) $row.OwnerCash "$($o.ID) P$($j+1) owner cash"
        if ($j -lt 6) {
            AssertNear ($row.OwnerCash-$before.Periods[$j].OwnerCash) ($row.Ni-$before.Periods[$j].Ni) "$($o.ID) P$($j+1) added cash"
            AssertNear ($row.Ebit-$before.Periods[$j].Ebit) $row.LicenseIncome "$($o.ID) P$($j+1) added EBIT"
            AssertNear $row.Capital $before.Periods[$j].Capital "$($o.ID) P$($j+1) capital"
            AssertNear $row.Debt $before.Periods[$j].Debt "$($o.ID) P$($j+1) debt"
            continue
        }
        $line = @(
            $row.ID
            $row.Period
            ((@($row.Construction, $row.Resource, $row.Generation, $row.OtherEnergy, $row.Finance) | ForEach-Object {Fixed $_}) -join '/')
            (Fixed $row.Revenue)
            (Fixed $row.Ebit)
            (Fixed $row.Ni)
            (Fixed $row.Da)
            (Fixed $row.Capex)
            (Fixed $row.ChangeWc)
            (Fixed $row.OtherReinvestment)
            (Fixed $row.NetBorrowing)
            (Fixed $row.OwnerCash)
            ((@($row.Capital, $row.Debt, $row.OperatingEquity) | ForEach-Object {Fixed $_}) -join '/')
        ) -join ' | '
        $sections.Add('| ' + $line + ' |')
    }
    AssertNear ($o.NOPAT * $foreverGrowth / $o.R) $o.TerminalInvest "$($o.ID) terminal investment"
    AssertNear ($o.TerminalNI - $o.TerminalInvest + $o.TerminalBorrow) $o.TerminalCash "$($o.ID) terminal owner cash"
    AssertNear (($o.ExplicitPV+$o.TerminalPV+$final.Excess)/$final.ShareCount) $o.Value "$($o.ID) final value"
}

$sections.Add('')
$sections.Add('| ID | Last margin | Terminal NOPAT | R | Reinvestment / NOPAT | Terminal net investment | Terminal common NI | Terminal net borrowing | Terminal owner cash | PV of explicit years | PV of terminal value |')
$sections.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($o in $going) {
    $line = @(
        $o.ID
        ((Fixed ($o.Periods[9].Margin*100d)) + '%')
        (Fixed $o.NOPAT)
        ((Fixed ($o.R*100d)) + '%')
        ((Fixed ($o.TerminalInvest/$o.NOPAT*100d)) + '%')
        (Fixed $o.TerminalInvest)
        (Fixed $o.TerminalNI)
        (Fixed $o.TerminalBorrow)
        (Fixed $o.TerminalCash)
        (Fixed $o.ExplicitPV)
        (Fixed $o.TerminalPV)
    ) -join ' | '
    $sections.Add('| ' + $line + ' |')
}

$sections.Add('')
$sections.Add('| ID | Original P6-to-P7 decline | Corrected decline | P5 model / research | P10 model / research |')
$sections.Add('|---|---:|---:|---:|---:|')
foreach ($o in $going) {
    $before = $original.Outcomes | Where-Object ID -eq $o.ID
    $drop = 100d * (1d - $before.Periods[6].Revenue / $before.Periods[5].Revenue)
    $sections.Add("| $($o.ID) | $(Fixed $drop)% | 24.00% | $(Fixed $o.Periods[4].Revenue) / $($o.Size5) | $(Fixed $o.Periods[9].Revenue) / $($o.Size10) |")
}
$z = $final.Outcomes | Where-Object ID -eq Z
$sections.Add('')
$sections.Add("Z proceeds $(Fixed $z.LiquidationAssets 5), claims $(Fixed $z.Claims 3), unfloored $(Fixed $z.Unfloored).")

$sections.Add('')
$sections.Add('## Consensus and gaps')
$sections.Add('')
$sections.Add('| Period | Series | Revenue | Net income | EPS |')
$sections.Add('|---|---|---:|---:|---:|')
$gaps = @()
for ($i=1; $i -le 2; $i++) {
    [decimal]$streetRevenue = $fiscalSales[$i] + $stub * ($q4Sales[$i-1] - $q4Sales[$i])
    [decimal]$streetProfit = $fiscalProfit[$i] + $stub * ($q4Profit[$i-1] - $q4Profit[$i])
    [decimal]$weightedRevenue = 0
    [decimal]$weightedProfit = 0
    [decimal]$goingProbability = 0
    foreach ($o in $going) {
        $weightedRevenue += $o.Probability * $o.Periods[$i-1].Revenue
        $weightedProfit += $o.Probability * $o.Periods[$i-1].Ni
        $goingProbability += $o.Probability
    }
    $a = $going[0].Periods[$i-1]
    foreach ($row in @(
        @{Label='MarketScreener rebased'; Sales=$streetRevenue; Net=$streetProfit}
        @{Label='Probability-weighted contribution'; Sales=$weightedRevenue; Net=$weightedProfit}
        @{Label='Probability-weighted, conditional on going concern'; Sales=$weightedRevenue/$goingProbability; Net=$weightedProfit/$goingProbability}
        @{Label='A Grid Bridge'; Sales=$a.Revenue; Net=$a.Ni}
    )) {
        $sections.Add("| P$i | $($row.Label) | $(Fixed $row.Sales 3) | $(Fixed $row.Net 3) | $(Fixed ($row.Net/$final.ShareCount)) |")
    }
    [decimal]$gap = $streetProfit-$a.Ni
    [decimal]$scale = ($streetRevenue-$a.Revenue)*$a.Ni/$a.Revenue
    [decimal]$shownGap = [Math]::Round($gap, 3, [MidpointRounding]::AwayFromZero)
    [decimal]$shownScale = [Math]::Round($scale, 3, [MidpointRounding]::AwayFromZero)
    $gaps += "| P$i | $(Fixed $shownGap 3) | Not computable | $(Fixed $shownScale 3) | Not computable separately. Basis plus margin $(Fixed ($shownGap-$shownScale) 3). |"
}
$sections.Add('')
$sections.Add('| Period | Net income gap | Basis | Scale | Margin |')
$sections.Add('|---|---:|---|---:|---|')
foreach ($line in $gaps) { $sections.Add($line) }

$sections.Add('')
$sections.Add('## Sensitivities')
$sections.Add('')
$sections.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |')
$sections.Add('|---|---:|---:|---:|---:|')
foreach ($o in $final.Outcomes) {
    $numbers = foreach ($test in @($minus, $plus, $noNewDebt, $freeze)) {
        $v = $test.Outcomes | Where-Object ID -eq $o.ID
        Fixed $v.Printed
    }
    $sections.Add('| ' + $o.ID + ' | ' + ($numbers -join ' | ') + ' |')
}

$sections.Add('')
$sections.Add('## Outcome table')
$sections.Add('')
$sections.Add('| ID | Name | Probability | Per-share value |')
$sections.Add('|---|---|---:|---:|')
$jsonObjects = @()
[decimal]$pSum = 0
[decimal]$fromPrinted = 0
foreach ($o in $final.Outcomes) {
    AssertNear $o.Probability $publishedProbabilities[$o.ID] "$($o.ID) original probability"
    if ($o.Probability -lt 0.10d) {
        AssertNear ($o.Probability % 0.01d) 0d "$($o.ID) rare probability step"
    } else {
        AssertNear ($o.Probability % 0.05d) 0d "$($o.ID) probability step"
    }
    $pSum += $o.Probability
    $fromPrinted += $o.Probability * $o.Printed
    $prob = Fixed $o.Probability
    $fv = Fixed $o.Printed
    $sections.Add("| $($o.ID) | $($o.Name) | $prob | $fv |")
    $jsonObjects += '  {"name": "' + $o.Name + '", "probability": ' + $prob + ', "fair_value": ' + $fv + '}'
}
$json = '[' + "`n" + ($jsonObjects -join ",`n") + "`n" + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $final.Outcomes.Count) {throw 'JSON outcome count differs'}
for ($i=0; $i -lt $parsed.Count; $i++) {
    $object = $parsed[$i]
    $expected = $final.Outcomes[$i]
    if (($object.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $object.name -cne $expected.Name) {
        throw "JSON outcome ${i} shape or name differs"
    }
    AssertNear ([decimal]$object.probability) $expected.Probability "JSON outcome $i probability"
    AssertNear ([decimal]$object.fair_value) $expected.Printed "JSON outcome $i value"
}
AssertNear $pSum 1d 'Probability sum'
AssertNear (Rounded $fromPrinted) $final.FromPublishedTable 'Weighted value from printed table'
AssertNear (Rounded $final.Weighted) $final.FromPublishedTable 'Rounded exact weighted value'

$sections.Add('')
$sections.Add('Weighted fair value **$' + (Fixed $final.FromPublishedTable) + '**')
$sections.Add('Original weighted value **$' + (Fixed $original.FromPublishedTable) + '**')
$sections.Add('F1 weighted effect **$' + (Fixed ($cycleOnly.Weighted-$original.Weighted)) + '**')
$sections.Add('F2 weighted effect **$' + (Fixed ($waterfall.Weighted-$cycleOnly.Weighted)) + '**')
$sections.Add('F5 weighted effect **$' + (Fixed ($final.Weighted-$waterfall.Weighted)) + '**')
$sections.Add('')
$sections.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$sections.Add('|---|---|---|---|')
foreach ($o in $going) {
    $before = $original.Outcomes | Where-Object ID -eq $o.ID
    $intermediate = $cycleOnly.Outcomes | Where-Object ID -eq $o.ID
    $sections.Add("| F1 | $($o.ID) | $(Fixed $before.Probability) -> $(Fixed $o.Probability) | $(Fixed $before.Printed) -> $(Fixed $intermediate.Printed) |")
}
$sections.Add('| F2 | Z | 0.01 -> 0.01 | 0.00 -> 0.00 |')
foreach ($o in $going) {
    $before = $waterfall.Outcomes | Where-Object ID -eq $o.ID
    $sections.Add("| F5 | $($o.ID) | $(Fixed $before.Probability) -> $(Fixed $o.Probability) | $(Fixed $before.Printed) -> $(Fixed $o.Printed) |")
}
$sections.Add('')
$sections.Add('```json')
$sections.Add($json)
$sections.Add('```')
$reportPath = Join-Path $PSScriptRoot '03-refute-tables.md'
$sections | Set-Content -LiteralPath $reportPath -Encoding UTF8
$sections
