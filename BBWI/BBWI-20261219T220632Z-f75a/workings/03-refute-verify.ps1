$ErrorActionPreference = 'Stop'
$tolerance = [decimal]0.000000001
$printFloor = [decimal]0.0000001
$shares = [decimal]198.824759
$rate = [decimal]0.0498 + [decimal]0.0462
$growth = [decimal]0.025
$names = [ordered]@{ A = 'Incremental Discovery'; B = 'Core Stabilization'; C = 'Brand Substitution'; D = 'Distressed Recapitalization' }
$sizes = @{ A = @(8700,11200); B = @(7000,8000); C = @(5600,5400) }
$stages = @(Import-Csv "$PSScriptRoot/03-refute-rebuilt-values.csv")
$baseline = @(Import-Csv "$PSScriptRoot/03-refute-rebuilt-baseline.csv")
$final = @(Import-Csv "$PSScriptRoot/03-refute-rebuilt-final.csv")
$published = @(Import-Csv "$PSScriptRoot/02-model-schedules-final.csv")
$publishedValues = @(Import-Csv "$PSScriptRoot/02-model-values-final.csv")
$priorSensitivity = @(Import-Csv "$PSScriptRoot/02-model-sensitivities-final.csv")
$newSensitivity = @(Import-Csv "$PSScriptRoot/03-refute-sensitivities.csv")

function Equal([decimal]$a,[decimal]$b,[string]$location) {
    if ([math]::Abs($a-$b) -gt $tolerance) { throw "$location failed ($a versus $b)" }
}
function Cents([decimal]$n) { [math]::Round($n,2,[MidpointRounding]::AwayFromZero) }
function Fmt([decimal]$n,[string]$pattern='0.00') { $n.ToString($pattern,[cultureinfo]::InvariantCulture) }
function Sum($items) { $total = [decimal]0; foreach($item in $items) { $total += [decimal]$item }; $total }
function DiscountFactor([int]$years) {
    $factor = [decimal]1
    foreach($i in 1..$years) { $factor *= 1+$rate }
    return $factor
}
Equal (121 / ([decimal]1.10*[decimal]1.10)) 100 'known decimal check'
$common = @('Revenue','Growth','Stores','Direct','Wholesale','Intl','Product','Buying','Selling','Marketing','GA','Closing','EBIT','Margin','EBITDAR','Interest','Tax','NI','DA','Capex','WCInvestment','NetInvestment','Borrowing','OwnerCF','PV','AR','Prepaid','Inventory','AP','Accrual','WC','PPE','OpLease','ABL','Debt','Equity','Assets','Liabilities')
if ($published.Count -ne 30 -or $baseline.Count -ne 30 -or $final.Count -ne 30) { throw 'Expected 30 records per ledger.' }
foreach($b in $baseline) {
    $matchesForPeriod = @($published | Where-Object { $_.ID -eq $b.ID -and $_.P -eq $b.P })
    if ($matchesForPeriod.Count -ne 1 -or $matchesForPeriod[0].End -ne $b.End) { throw 'Missing or incorrect dated baseline period' }
    $p = $matchesForPeriod[0]
    foreach($field in $common) { Equal $b.$field $p.$field "$($b.ID) P$($b.P) $field" }
    Equal $b.ABLLimit $p.ABLCapacity "$($b.ID) P$($b.P) availability"
    Equal $b.LeaseAsset $p.LeaseROU "$($b.ID) P$($b.P) lease asset"
}
foreach($f in $final) {
    $key = "$($f.ID) P$($f.P)"
    Equal $f.Assets ([decimal]$f.Liabilities+[decimal]$f.Equity) "$key balance"
    Equal $f.Revenue (Sum @($f.Stores,$f.Direct,$f.Wholesale,$f.Intl)) "$key sales total"
    Equal $f.EBIT ([decimal]$f.Revenue-(Sum @($f.Product,$f.Buying,$f.Selling,$f.Marketing,$f.GA,$f.Closing))) "$key operating profit"
    Equal $f.NI ([decimal]$f.EBIT-[decimal]$f.Interest-[decimal]$f.Tax) "$key net income"
    Equal $f.NetInvestment ([decimal]$f.Capex-[decimal]$f.DA+[decimal]$f.WCInvestment) "$key net investment"
    Equal $f.OwnerCF ([decimal]$f.NI-[decimal]$f.NetInvestment+[decimal]$f.Borrowing) "$key owner cash flow"
    Equal $f.PV ([decimal]$f.OwnerCF/(DiscountFactor ([int]$f.P))) "$key timing"
    Equal $f.FeeBase $f.Issued "$key fee base"
}
$original = @($stages | Where-Object Stage -eq 0)
$corrected = @($stages | Where-Object Stage -eq 4)
foreach($v in $original) {
    $p = $publishedValues | Where-Object ID -eq $v.ID
    Equal $v.Raw $p.Raw "$($v.ID) published raw value"
    Equal $v.Value $p.Value "$($v.ID) published floored value"
}
foreach($v in ($corrected | Where-Object ID -ne D)) {
    $rows = @($final | Where-Object ID -eq $v.ID)
    Equal $v.PVForecast (Sum $rows.PV) "$($v.ID) explicit PV"
    Equal $v.TNOPAT ([decimal]$rows[-1].EBIT*(1+$growth)*[decimal]0.745) "$($v.ID) terminal NOPAT"
    Equal $v.TNetInvestment ($growth/[decimal]$v.R*[decimal]$v.TNOPAT) "$($v.ID) terminal reinvestment"
    Equal $v.TCF ([decimal]$v.TNI-[decimal]$v.TNetInvestment+[decimal]$v.TBorrow) "$($v.ID) terminal cash flow"
    Equal $v.TValue ([decimal]$v.TCF/($rate-$growth)) "$($v.ID) terminal value"
    Equal $v.PVTerminal ([decimal]$v.TValue/(DiscountFactor 10)) "$($v.ID) terminal PV"
    Equal $v.Value (((Sum @($v.PVForecast,$v.PVTerminal,$v.Excess))/$shares)) "$($v.ID) shareholder value"
    for($i=0;$i -lt 2;$i++) {
        $size = $sizes[$v.ID][$i]
        $row = $rows[(4+5*$i)]
        if ([math]::Abs([decimal]$row.Revenue/$size-1) -gt [decimal]0.25) { throw "Size exception for $($v.ID) P$($row.P)" }
        "Size $($v.ID) P$($row.P): $(Fmt $row.Revenue) against $size, $(Fmt ([decimal]$row.Revenue/$size-1) '0.0%')"
    }
}
Equal $corrected[-1].Raw (([decimal]1395-3580)/(DiscountFactor 4)/$shares) 'D recovery timing'
Equal $corrected[-1].Value 0 'D common floor'
Equal (Sum $corrected.Probability) 1 'probability sum'
foreach($v in $corrected) {
    $w = [decimal]$v.Probability
    $increment = if ($w -lt [decimal]0.10) {[decimal]0.01} else {[decimal]0.05}
    Equal ($w % $increment) 0 "$($v.ID) probability increment"
}

$valueLines = @(for($i=0;$i -lt $corrected.Count;$i++) {
    $v = $corrected[$i]
    "  {`"name`": `"$($names[$v.ID])`", `"probability`": $(Fmt $v.Probability), `"fair_value`": $(Fmt $v.Value)}"
})
$json = "[`n" + ($valueLines -join ",`n") + "`n]"
$json | Set-Content -Encoding utf8 "$PSScriptRoot/03-refute-outcomes-check.json"
$parsed = ConvertFrom-Json $json
if ($parsed.Count -ne $corrected.Count) { throw 'JSON count mismatch' }
for($i=0;$i -lt $parsed.Count;$i++) {
    $row = $parsed[$i]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON keys mismatch' }
    $v = $corrected[$i]
    if ($row.name -cne $names[$v.ID]) { throw 'JSON name mismatch' }
    Equal $row.probability $v.Probability 'JSON probability'
    Equal $row.fair_value (Cents $v.Value) 'JSON value'
}

$out = @(foreach($stage in 0..4) {
    $vals = @($stages | Where-Object Stage -eq $stage)
    $rounded = Sum @($vals | ForEach-Object { [decimal]$_.Probability*(Cents $_.Value) })
    $raw = Sum @($vals | ForEach-Object { [decimal]$_.Probability*[decimal]$_.Value })
    [pscustomobject]@{Stage=$stage; PrintedWeighted=(Cents $rounded); WeightedFromPrinted=$rounded; UnroundedWeighted=$raw}
})
$out | Format-Table -AutoSize
Equal (Sum @($parsed | ForEach-Object { [decimal]$_.probability*[decimal]$_.fair_value })) $out[-1].WeightedFromPrinted 'weighted parsed JSON'
"Audited 30 baseline rows across $($common.Count+2) figures each, 30 corrected balances and both cash-flow identities."

$tables = [System.Collections.Generic.List[string]]::new()
$tables.Add('| ID/P | Interest | Tax | Net income | Capex | Net investment | Net borrowing | Owner CF | PV | PP&E | ABL | Debt | Assets | Liabilities | Equity |')
$tables.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$fields = @('Interest','Tax','NI','Capex','NetInvestment','Borrowing','OwnerCF','PV','PPE','ABL','Debt','Assets','Liabilities','Equity')
foreach($row in $final) {
    $base = $baseline | Where-Object { $_.ID -eq $row.ID -and $_.P -eq $row.P }
    $change = @($fields | Where-Object { [math]::Abs([decimal]$row.$_-[decimal]$base.$_) -gt $printFloor })
    if ($change.Count -gt 0) {
        $cells = foreach($name in $fields) { if ($change -contains $name) { Fmt $row.$name } else { '-' } }
        $tables.Add("| $($row.ID)/$($row.P) | " + ($cells -join ' | ') + ' |')
    }
}
$tables.Add('')
$tables.Add('| ID | Terminal interest and fees | Terminal NI | Terminal NOPAT | Terminal net investment | Terminal net borrowing | Terminal owner CF | Terminal value | PV terminal | PV forecast |')
$tables.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach($v in ($corrected | Where-Object ID -ne D)) {
    $cells = @($v.TInterest,$v.TNI,$v.TNOPAT,$v.TNetInvestment,$v.TBorrow,$v.TCF,$v.TValue,$v.PVTerminal,$v.PVForecast) | ForEach-Object { Fmt $_ }
    $tables.Add("| $($v.ID) | " + ($cells -join ' | ') + ' |')
}
$tables.Add('')
$tables.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$tables.Add('|---|---|---:|---:|')
foreach($stage in 1..4) {
    foreach($v in ($stages | Where-Object Stage -eq $stage)) {
        $before = $stages | Where-Object { [int]$_.Stage -eq $stage-1 -and $_.ID -eq $v.ID }
        if ([math]::Abs([decimal]$before.Value-[decimal]$v.Value) -gt $printFloor) {
            $tables.Add("| F$stage | $($v.ID) | $(Fmt $before.Probability) -> $(Fmt $v.Probability) | $(Fmt $before.Value) -> $(Fmt $v.Value) |")
        }
    }
}
$tables | Set-Content -Encoding utf8 "$PSScriptRoot/03-refute-changed-tables.md"
