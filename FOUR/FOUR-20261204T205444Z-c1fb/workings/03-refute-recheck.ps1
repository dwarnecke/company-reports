$ErrorActionPreference = 'Stop'
$units = [System.Globalization.CultureInfo]::InvariantCulture
$asOf = [datetime]'2026-12-04'
$rate = [decimal]0.0508+[decimal]0.0462
$growth = [decimal]0.035
$shareCount = [decimal]88.178732
$l = [decimal]5539/[decimal]6238
$return = @{A=[decimal]0.11; B=[decimal]0.13; C=$rate; D=[decimal]0.108}
$coupons = @{A=[decimal]0.063; B=[decimal]0.061; C=[decimal]0.075; D=[decimal]0.069}
$tolerance = [decimal]0.000000001
$findingStages = @('Original','F1','F2','F3','F4','Final')
$waterfall = [decimal[]](3850,350,-5350,-250)
$caseCount = 5

function Confirm-Equal([decimal]$Actual,[decimal]$Expected,[string]$Message) {
    if ([math]::Abs($Actual-$Expected) -gt $tolerance) { throw "$Message | actual $Actual | expected $Expected" }
}
function Format-Decimal([decimal]$Number,[int]$Places=2) {
    $Number.ToString("F$Places",$units)
}

Confirm-Equal ([decimal]121/([decimal]1.10*[decimal]1.10)) 100 'Decimal test'
$checks = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-checks.csv')
$previous = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-final-values.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
if ($checks.Count -ne $caseCount) { throw 'Outcome count' }
$changes = New-Object 'System.Collections.Generic.List[string]'
$lines = New-Object 'System.Collections.Generic.List[string]'
$lines.Add('| ID | P | D&A | Interest | Tax | Preferred | Common income | Other investment | Net borrowing | Owner cash | Operating capital | Debt | Book equity |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$calc = New-Object 'System.Collections.Generic.List[object]'
$parts = for ($index=0; $index -lt $caseCount; $index++) {
    $row=$checks[$index]
    $id=$row.Id
    $t=$terminal[$index]
    Confirm-Equal $row.Original $previous[$index].Value "Original $id"
    $p = [decimal]$row.Probability
    $step = if ($p -lt [decimal]0.10) {[decimal]0.01} else {[decimal]0.05}
    if ($p % $step -ne 0 -or $p -le 0) { throw "Invalid probability in $id" }
    if ([string]::IsNullOrWhiteSpace($row.Name)) { throw "Missing name in $id" }
    for ($s=1;$s -lt $findingStages.Count;$s++) {
        $before = [decimal]$row.($findingStages[$s-1])
        $after = [decimal]$row.($findingStages[$s])
        if ($before -eq $after) { continue }
        $changes.Add("F$s | $id | $p -> $p | $(Format-Decimal $before) -> $(Format-Decimal $after)")
    }
    if ($id -eq 'E') {
        $discount = [decimal]1
        $available = [decimal]0
        foreach ($amount in $waterfall) { $available += $amount }
        for ($year=1;$year -le 6;$year++) { $discount *= [decimal]1+$rate }
        Confirm-Equal ($available/$discount/$shareCount) $row.Raw 'Recovery equity'
        Confirm-Equal ([math]::Max([decimal]0,$available/$discount/$shareCount)) $row.Final 'Recovery floor'
    } else {
        $annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id.csv")
        $openingDebt = [decimal]5539
        $period = 0
        $discount = [decimal]1
        $pv = [decimal]0
        foreach ($a in $annual) {
            $period++
            $discount *= [decimal]1+$rate
            $income = [decimal]$a.EBIT-[decimal]$a.Interest-[decimal]$a.Tax-[decimal]$a.Minority-[decimal]$a.Pref
            $netInvestment = [decimal]$a.Capex+[decimal]$a.Wc+[decimal]$a.Other-[decimal]$a.DAndA
            $debtChange = [decimal]$a.Debt-$openingDebt
            $owner = $income-$netInvestment+$debtChange
            Confirm-Equal $debtChange ($l*$netInvestment) "Borrowing $id/$period"
            Confirm-Equal $income $a.Common "Net income $id/$period"
            Confirm-Equal $owner $a.Owner "Owner flow $id/$period"
            Confirm-Equal ($owner/$discount) $a.Present "Discounting $id/$period"
            Confirm-Equal ([decimal]$a.Debt+[decimal]$a.Equity) $a.Capital "Balance $id/$period"
            $pv += $owner/$discount
            $openingDebt = [decimal]$a.Debt
            $columns = @($a.DAndA,$a.Interest,$a.Tax,$a.Pref,$a.Common,$a.Other,$a.Borrowing,$a.Owner,$a.Capital,$a.Debt,$a.Equity)
            $cells = $columns | ForEach-Object { Format-Decimal ([decimal]$_) 1 }
            $lines.Add("| $id | $period | "+($cells -join ' | ')+' |')
        }
        $last = $annual[-1]
        $terminalEbit = [decimal]$last.EBIT*([decimal]1+$growth)
        $terminalNopat = $terminalEbit*[decimal]0.75
        $terminalInvest = $growth*$terminalNopat/$return[$id]
        $terminalCommon = ($terminalEbit-$coupons[$id]*[decimal]$last.Debt)*[decimal]0.75-[decimal]$last.Minority*([decimal]1+$growth)
        $terminalOwner = $terminalCommon-([decimal]1-$l)*$terminalInvest
        $terminalPv = $terminalOwner/($rate-$growth)/$discount
        Confirm-Equal $terminalNopat $t.TNopat "Terminal NOPAT $id"
        Confirm-Equal $terminalInvest $t.TInvestment "Terminal investment $id"
        Confirm-Equal $terminalOwner $t.TFCFE "Terminal owner cash $id"
        Confirm-Equal $terminalPv $t.TerminalPV "Terminal PV $id"
        Confirm-Equal $pv $t.ExplicitPV "Explicit PV $id"
        Confirm-Equal (($pv+$terminalPv+[decimal]$t.Excess)/$shareCount) $row.Final "Final equity $id"
    }
    $value = [math]::Round([decimal]$row.Final,2)
    $calc.Add([pscustomobject]@{Id=$id; Probability=$p; Value=$value})
    '  {{"name":"{0}","probability":{1},"fair_value":{2}}}' -f $row.Name,(Format-Decimal $p),(Format-Decimal $value)
}
$json = "[`r`n"+($parts -join ",`r`n")+"`r`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $caseCount) { throw 'JSON row count' }
$probability = [decimal]0
$weighted = [decimal]0
for ($i=0;$i -lt $caseCount;$i++) {
    $j = $parsed[$i]
    if (($j.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON keys' }
    if ($j.name -ne $checks[$i].Name) { throw 'JSON name' }
    Confirm-Equal $j.probability $calc[$i].Probability 'JSON probability'
    Confirm-Equal $j.fair_value $calc[$i].Value 'JSON fair value'
    $probability += $calc[$i].Probability
    $weighted += $calc[$i].Probability*$calc[$i].Value
    if ($checks[$i].Original -ne $checks[$i].Final -and -not ($changes -match "^F[1-5] \| $($checks[$i].Id) \|")) {
        throw "Missing log row for $($checks[$i].Id)"
    }
}
Confirm-Equal $probability 1 'Final probability total'
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')
$changes | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-changes.txt')
'Printed weighted value {0}; raw product of printed data {1}; probability total {2}' -f (Format-Decimal $weighted),$weighted,$probability
$json
