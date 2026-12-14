$ErrorActionPreference = 'Stop'
$names = [ordered]@{
    A='Broad Coverage'; B='Restricted Coverage'; C='Rival Preference'; D='Angelman Breakthrough'; E='Early Generic Entry'; F='Capital Restructuring'; G='Tau Drug Launch'
}
$rate = .0955d
$growth = .025d
$shares = 176.260493d
$federalRate = .21d
$statutory = .245d
$bookDebt = 569.974d+754.289d+(8.561d-.128d)
$leverage = $bookDebt / ($bookDebt+393.640d)
$loanRates = @{A=.0625d; B=.0675d; C=.08d; D=.0625d; E=.0725d; G=.0675d}
$forecast = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv'))
$values = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))
$original = @(Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv'))
$movements = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv'))
$sens = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv'))
$actual9m = @{Revenue=756.762d; NI=-317.145d; EBIT=-350.416d; EBT=-315.804d}
$calendar = @{
    Revenue=@(922.8d,1147d,1513d); NI=@(-538.6d,-484.5d,-220.5d)
    EBIT=@(-575.9d,-542.1d,-254.9d); EBT=@(-542.3d,-514.5d,-252.4d)
}
$valuationStart = [datetime]'2026-12-11'
$stub1 = [decimal](([datetime]'2026-12-31' - $valuationStart).Days) / 92d
$stub2 = [decimal](([datetime]'2027-12-31' - $valuationStart.AddYears(1)).Days) / 365d
$fy27 = 1d - $stub2
$fy28 = [decimal](($valuationStart.AddYears(2) - [datetime]'2027-12-31').Days) / 366d

function Near([decimal]$actual,[decimal]$expected,[string]$field) {
    $gap = $actual - $expected
    if ($gap -lt -.000001d -or $gap -gt .000001d) { throw "$field differs by $gap" }
}
function Rebase-Fiscal([string]$field,[int]$p) {
    $f = $calendar[$field]
    if ($p -eq 1) { return ($f[0] - $actual9m[$field]) * $stub1 + $f[1] * $fy27 }
    $f[1] * $stub2 + $f[2] * $fy28
}
function Money([decimal]$number) { $number.ToString('0.00',[cultureinfo]::InvariantCulture) }
function Cents([decimal]$number) { [decimal]::Round($number,2,[MidpointRounding]::AwayFromZero) }
function Min-Val([decimal]$a,[decimal]$b) { if ($a -le $b) { return $a }; $b }
function Nonnegative([decimal]$number) { if ($number -gt 0d) { return $number }; 0d }
Near (121d/1.1d/1.1d) 100d 'Decimal check'

'### Consensus'
''
'| Period | Series | Revenue | Net income | EPS |'
'|---|---|---:|---:|---:|'
$gapText=@()
foreach ($p in 1,2) {
    $outsideRevenue = Rebase-Fiscal 'Revenue' $p
    $outsideNet = Rebase-Fiscal 'NI' $p
    $outsideEbit = Rebase-Fiscal 'EBIT' $p
    $outsideEbt = Rebase-Fiscal 'EBT' $p
    $avgRevenue = 0d; $avgNet = 0d
    $yearRows = @($forecast | Where-Object Period -eq $p)
    foreach ($f in $yearRows) {
        $chance = [decimal](($values | Where-Object ID -eq $f.ID).Probability)
        $avgRevenue += $chance * [decimal]$f.Revenue
        $avgNet += $chance * [decimal]$f.NI
    }
    $fav = $yearRows | Where-Object ID -eq B
    $bRevenue = [decimal]$fav.Revenue
    $bIncome = [decimal]$fav.NI
    '| {0} | MarketScreener rebased | {1:N2} | {2:N2} | {3:N2} |' -f $p,$outsideRevenue,$outsideNet,($outsideNet/$shares)
    '| {0} | Probability-weighted model | {1:N2} | {2:N2} | {3:N2} |' -f $p,$avgRevenue,$avgNet,($avgNet/$shares)
    '| {0} | B Restricted Coverage | {1:N2} | {2:N2} | {3:N2} |' -f $p,$bRevenue,$bIncome,($bIncome/$shares)
    $gap = $outsideNet - $bIncome
    $scale = ($outsideRevenue - $bRevenue) * $bIncome / $bRevenue
    $taxBasis = $outsideNet - $outsideEbt + [decimal]$fav.Tax
    $partialBasis = $taxBasis + [decimal]$fav.SaleRoyalty
    $gapText += '| {0} | {1:N2} | Partial {2:N2}, full basis not computable | {3:N2} | Not computable, residual after known basis {4:N2} |' -f $p,$gap,$partialBasis,$scale,($gap - $partialBasis - $scale)
    $gapText += 'P{0} diagnostics: tax-only basis {1:N3}m; modeled royalty remittance {2:N3}m; external EBIT {3:N3}m and other pretax income {4:N3}m; B EBIT {5:N3}m and cash interest {6:N3}m.' -f $p,$taxBasis,([decimal]$fav.SaleRoyalty),$outsideEbit,($outsideEbt-$outsideEbit),([decimal]$fav.EBIT),([decimal]$fav.Interest)
}
''
'| Period | Net income gap | Basis | Scale | Margin |'
'|---|---:|---|---:|---|'
$gapText | Where-Object { $_ -like '|*' }
$gapText | Where-Object { $_ -notlike '|*' }

''
'### Annual schedules'
''
'| ID | Period | Revenue / COGS / R&D / SG&A / SBC / EBIT | Sold / Interest / Tax / NI | D&A / Capex / dWC / Other / Borrow / OCF | PV | Assets / Operating liab. / Debt / Common |'
'|---|---:|---|---|---|---:|---|'
function Cells($entry,[string[]]$fields) {
    $strings = foreach ($field in $fields) { ([decimal]$entry.$field).ToString('0',[cultureinfo]::InvariantCulture) }
    $strings -join ' / '
}
foreach ($line in $forecast) {
    '| {0} | {1} | {2} | {3} | {4} | {5:N0} | {6} |' -f $line.ID,$line.Period,(Cells $line @('Revenue','Cogs','RD','SGA','SBC','EBIT')),(Cells $line @('SaleRoyalty','Interest','Tax','NI')),(Cells $line @('DA','Capex','WCInvestment','OtherInvest','NewDebt','OCF')),([decimal]$line.PV),(Cells $line @('Assets','OpLiabs','Debt','CommonBook'))
}

''
'### Terminal bridge'
''
'| ID | P11 NOPAT | P11 net investment | P11 borrowing | P11 OCF before tax overlays | PV P1–10 | PV growing perpetuity | PV debt timing | PV usable tax assets | PV interest limitation | Raw/share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$probSum = 0d
$weighted = 0d
$outputObjects = @()
foreach ($entry in $values) {
    $id = $entry.ID
    $probability = [decimal]$entry.Probability
    $probSum += $probability
    if ($probability -lt .1d) { Near ($probability % .01d) 0d "Allowed $id probability" }
    else { Near ($probability % .05d) 0d "Allowed $id probability" }
    $value = Cents ([decimal]$entry.Value)
    $weighted += $value * $probability
    $outputObjects += [pscustomobject][ordered]@{name=$names[$id]; probability=$probability; fair_value=$value}
    if ($id -eq 'F') {
        $rawF = ([decimal]$entry.DistressAssets - [decimal]$entry.DistressClaims) / (1d+$rate) / (1d+$rate) / $shares
        Near $rawF ([decimal]$entry.Raw) 'Distress recovery'
        Near (Nonnegative $rawF) 0d 'Distress floor'
        continue
    }
    $rows = @($forecast | Where-Object ID -eq $id)
    $discount = 1d
    $pvOperations = 0d
    foreach ($row in $rows) {
        $discount *= (1d + $rate)
        $accrual = [decimal]$row.Revenue - [decimal]$row.Cogs - [decimal]$row.RD - [decimal]$row.SGA - [decimal]$row.SBC
        Near $accrual ([decimal]$row.EBIT) "$id EBIT P$($row.Period)"
        $common = $accrual - [decimal]$row.SaleRoyalty - [decimal]$row.Interest - [decimal]$row.Tax
        Near $common ([decimal]$row.NI) "$id income P$($row.Period)"
        $netInv = [decimal]$row.Capex - [decimal]$row.DA + [decimal]$row.WCInvestment + [decimal]$row.OtherInvest
        Near ($netInv*$leverage) ([decimal]$row.NewDebt) "$id borrow P$($row.Period)"
        $owner = $common - $netInv + [decimal]$row.NewDebt
        Near $owner ([decimal]$row.OCF) "$id owner cash P$($row.Period)"
        Near ([decimal]$row.Assets) (([decimal]$row.OpLiabs)+([decimal]$row.Debt)+([decimal]$row.CommonBook)) "$id balance P$($row.Period)"
        Near ($owner/$discount) ([decimal]$row.PV) "$id PV P$($row.Period)"
        $pvOperations += $owner / $discount
    }
    Near $pvOperations ([decimal]$entry.PvPeriods) "$id PV explicit"
    $last = $rows[-1]
    $debt = [decimal]$last.Debt
    $earn = [decimal]$last.EBIT * (1d+$growth)
    $depreciation = [decimal]$last.DA * (1d+$growth)
    $net = $growth / $rate * $earn * (1d - $statutory)
    Near $net ([decimal]$entry.TermInvestment) "$id starting terminal investment"
    $demandDebt = [decimal]$last.InterestCarry
    $nolBank = [decimal]$last.NOL
    $creditBank = [decimal]$last.Credits
    $tail = 0d
    if ([decimal]$entry.RoyaltyTailPV -ne 0d) { throw 'Recheck requires remaining royalty basis' }
    for ($year = 11; $year -le 560; $year++) {
        $discount *= 1d + $rate
        $interest = $debt * $loanRates[$id]
        $beforeTax = $earn - $interest
        $available = $interest + $demandDebt
        $allowed = Min-Val $available (.30d * ($earn + $depreciation))
        $demandDebt = $available - $allowed
        $taxable = $earn - $allowed
        $cashTax = .035d * (Nonnegative $beforeTax) + .21d * (Nonnegative $taxable)
        if ($year -le 21 -and $taxable -gt 0d) {
            $creditBank *= .88d
            $lossClaim = Min-Val $nolBank (.80d * $taxable)
            $nolBank -= $lossClaim
            $creditClaim = Min-Val $creditBank (.75d * .21d * ($taxable - $lossClaim))
            $creditBank -= $creditClaim
            $cashTax -= $lossClaim * $federalRate + $creditClaim
        }
        $add = $leverage * $net
        $tail += ($earn - $interest - $cashTax - $net + $add) / $discount
        $debt += $add
        $net *= 1d+$growth
        $earn *= 1d+$growth
        $depreciation *= 1d+$growth
    }
    $excessCheck = 1680d + (1883.907d + 30d - 1680d) * $stub1 - 150d + 1.879d + (204d - 4d + 55.4d + 35d) * .965d / (1d+$rate)
    Near $excessCheck ([decimal]$entry.Excess) "$id surplus assets"
    $finalRaw = ($pvOperations + $tail + $excessCheck) / $shares
    Near $finalRaw ([decimal]$entry.Raw) "$id direct terminal recheck"
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} |' -f $id,([decimal]$entry.NOPAT),([decimal]$entry.TermInvestment),([decimal]$entry.TermBorrow),([decimal]$entry.TermOwner),$pvOperations,([decimal]$entry.PvTerm),([decimal]$entry.DebtTimingPV),([decimal]$entry.TaxTailPV),([decimal]$entry.InterestTaxPV),$finalRaw
}
Near $probSum 1d 'Probability sum'

''
'### Workings and sensitivities'
''
foreach ($entry in $values) {
    $prior = $original | Where-Object Id -eq $entry.ID
    $s = $sens | Where-Object ID -eq $entry.ID
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} |' -f $entry.ID,([decimal]$prior.Value),([decimal]$entry.Value),([decimal]$s.Lower),([decimal]$s.Higher),([decimal]$s.NoNewBorrowing),([decimal]$s.HoldP7)
}
''
'### Change log'
''
foreach ($m in $movements) {
    if ([decimal]$m.Before -eq [decimal]$m.After) { continue }
    '| {0} | {1} | {2:N2} -> {3:N2} | {4:N2} -> {5:N2} |' -f $m.Finding,$m.ID,([decimal]$m.ProbabilityBefore),([decimal]$m.ProbabilityAfter),(Cents ([decimal]$m.Before)),(Cents ([decimal]$m.After))
}
for ($n=1; $n -le 8; $n++) {
    $effect = 0d
    foreach ($m in @($movements | Where-Object Finding -eq "F$n")) { $effect += [decimal]$m.ProbabilityAfter*[decimal]$m.After - [decimal]$m.ProbabilityBefore*[decimal]$m.Before }
    'F{0} precise impact {1:N8}' -f $n,$effect
}
''
'### Outcome table and JSON'
''
foreach ($entry in $outputObjects) { '| {0} | {1:0.00} | {2:0.00} |' -f $entry.name,$entry.probability,$entry.fair_value }
'Weighted fair value {0:N2}, sum from printed inputs {1:N6}.' -f (Cents $weighted),$weighted
$jsonLines = foreach ($entry in $outputObjects) {
    '  {"name": "' + $entry.name + '", "probability": ' + (Money $entry.probability) + ', "fair_value": ' + (Money $entry.fair_value) + '}'
}
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = @($json | ConvertFrom-Json)
if ($parsed.Count -eq 1 -and $parsed[0] -is [array]) { $parsed = $parsed[0] }
if ($parsed.Count -ne $values.Count) { throw 'JSON does not have one object per outcome' }
$checkWeighted = 0d
for ($i=0; $i -lt $parsed.Count; $i++) {
    $actual = $parsed[$i]; $expected = $outputObjects[$i]
    if (($actual.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $actual.name -cne $expected.name) { throw 'JSON shape or name mismatch' }
    Near ([decimal]$actual.probability) $expected.probability 'JSON probability'
    Near ([decimal]$actual.fair_value) $expected.fair_value 'JSON fair value'
    if ([decimal]$actual.fair_value -ne (Cents ([decimal]$actual.fair_value))) { throw 'JSON values are not at cent precision' }
    $checkWeighted += [decimal]$actual.probability * [decimal]$actual.fair_value
}
Near $checkWeighted $weighted 'Outcome table and JSON weighted value'
$json
