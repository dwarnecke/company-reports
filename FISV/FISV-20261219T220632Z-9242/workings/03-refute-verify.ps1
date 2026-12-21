$ErrorActionPreference = 'Stop'

$shares = [decimal]0.533147720
$discount = [decimal]0.0960
$growth = [decimal]0.0275
$taxRate = [decimal]0.24
$leverage = [decimal]26.422 / [decimal]46.275
$extraAssets = [decimal]1.231
$recovery = 'F'
$size = @{
    A = @(25,31); B = @(29,40); C = @([decimal]21.5,25)
    D = @(22,[decimal]25.5); E = @(22,26)
}
$expectedIds = @('A','B','C','D','E','F')
$working = @(0..3 | ForEach-Object {
    ,@(Import-Csv -LiteralPath (Join-Path $PSScriptRoot ("03-refute-stage{0}-values.csv" -f $_)))
})
$forecast = $working[3]
$sheet = New-Object 'System.Collections.Generic.List[string]'
$changes = New-Object 'System.Collections.Generic.List[string]'
$sheet.Add('| ID | P | M / F / C | Revenue | EBIT | Interest / tax | Common NI | D&A / capex | WC / other investment | Net borrowing | Owner cash | Capital / debt |')
$sheet.Add('|---|---:|---|---:|---:|---|---:|---|---|---:|---:|---|')
$changes.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$changes.Add('|---|---|---|---|')
$terminal = foreach ($row in $forecast) {
    $id = $row.ID
    if ($id -eq $recovery) { continue }
    $annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot ("03-refute-stage3-{0}.csv" -f $id))
    if ($annual.Count -ne 10) { throw "Expected ten forecast rows for $id" }
    $pv = [decimal]0
    $discountFactor = [decimal]1
    $startingDebt = [decimal]26.422
    $priorCapital = [decimal]46.275
    $priorEquity = [decimal]19.853
    foreach ($year in $annual) {
        $netInvestment = [decimal]$year.Capex - [decimal]$year.DA + [decimal]$year.WorkingCapitalInvestment + [decimal]$year.OtherInvestment
        $revenue = [decimal]$year.Merchant + [decimal]$year.Financial + [decimal]$year.Corporate
        $capital = [decimal]$year.WC + [decimal]$year.Advances + [decimal]$year.Productive + [decimal]$year.Other
        $equity = $priorEquity + [decimal]$year.NI - [decimal]$year.Owner
        $ni = [decimal]$year.EBIT - [decimal]$year.Interest - [decimal]$year.Tax - $revenue*[decimal]0.0004
        $checks = @(
            ($revenue - [decimal]$year.Revenue), ($ni - [decimal]$year.NI),
            ([decimal]$year.Owner - ($ni - $netInvestment + [decimal]$year.Borrow)),
            ([decimal]$year.Borrow - $leverage * $netInvestment), ($equity - [decimal]$year.Equity),
            ($capital - [decimal]$year.Capital), ($capital - $priorCapital - $netInvestment),
            ($capital - [decimal]$year.Debt - $equity),
            ([decimal]$year.Debt - $startingDebt - [decimal]$year.Borrow)
        )
        foreach ($difference in $checks) {
            if ([math]::Abs($difference) -gt [decimal]0.000000001) { throw "Flow or balance failed in $id P$($year.Period)" }
        }
        $startingDebt = [decimal]$year.Debt
        $priorCapital = $capital
        $priorEquity = $equity
        $discountFactor *= [decimal]1 / (1 + $discount)
        $pv += $discountFactor * [decimal]$year.Owner
        $columns = @($id, $year.Period,
          ('{0:F2}/{1:F2}/{2:F2}' -f [decimal]$year.Merchant,[decimal]$year.Financial,[decimal]$year.Corporate),
          ('{0:F2}' -f [decimal]$year.Revenue), ('{0:F2}' -f [decimal]$year.EBIT),
          ('{0:F2}/{1:F2}' -f [decimal]$year.Interest,[decimal]$year.Tax), ('{0:F2}' -f [decimal]$year.NI),
          ('{0:F2}/{1:F2}' -f [decimal]$year.DA,[decimal]$year.Capex),
          ('{0:F2}/{1:F2}' -f [decimal]$year.WorkingCapitalInvestment,[decimal]$year.OtherInvestment),
          ('{0:F2}' -f [decimal]$year.Borrow), ('{0:F2}' -f [decimal]$year.Owner),
          ('{0:F2}/{1:F2}' -f [decimal]$year.Capital,[decimal]$year.Debt))
        $sheet.Add('| ' + ($columns -join ' | ') + ' |')
    }
    $return = [decimal]0.13
    if ($id -eq 'C') { $return = $discount }
    $first = $annual[0]
    $last = $annual[9]
    $lastRate = [decimal]$last.Interest / [decimal]$annual[8].Debt
    $terminalRevenue = [decimal]$last.Revenue*(1+$growth)
    $nopat = [decimal]$last.EBIT*(1+$growth)*(1-$taxRate)
    $terminalInvestment = $growth/$return*$nopat
    $terminalNI = $nopat - [decimal]$last.Debt*$lastRate*(1-$taxRate) - $terminalRevenue*[decimal]0.0004
    $termOwner = $terminalNI - $terminalInvestment*(1-$leverage)
    $pvTerminal = $termOwner/($discount-$growth)*$discountFactor
    $value = ($pv + $pvTerminal + $extraAssets)/$shares
    if ([math]::Abs($value - [decimal]$row.Value) -gt [decimal]0.000000001) { throw "Value recheck failed in $id" }
    if ([math]::Abs($terminalInvestment - [decimal]$row.TVInvestment) -gt [decimal]0.000000001) { throw "Terminal investment recheck failed in $id" }
    foreach ($horizon in @(5,10)) {
        $reference = $size[$id][[int](($horizon-5)/5)]
        if ([math]::Abs([decimal]$annual[$horizon-1].Revenue/[decimal]$reference-1) -gt [decimal]0.25) {
            throw "Size discrepancy needs a finding for $id at P$horizon"
        }
    }
    $extraRevenue = [decimal]$last.Revenue - [decimal]$first.Revenue
    $mid = $annual[6]
    [pscustomobject]@{
        ID=$id; LastMargin=[decimal]$last.Margin; PrefadeMargin=[decimal]$mid.Margin
        PrefadeDA=[decimal]$mid.DA/[decimal]$mid.Revenue; PrefadeCapex=[decimal]$mid.Capex/[decimal]$mid.Revenue
        PrefadeWC=[decimal]$mid.WC/[decimal]$mid.Revenue
        LastCapex=[decimal]$last.Capex/[decimal]$last.Revenue; IncrementalEBIT=([decimal]$last.EBIT-[decimal]$first.EBIT)/$extraRevenue
        TerminalR=$return; ReinvestmentShare=$growth/$return; NOPAT=$nopat; TerminalInvestment=$terminalInvestment
        TerminalNI=$terminalNI; TerminalOwner=$termOwner; PVOperating=$pv; PVTerminal=$pvTerminal; PerShare=$value
    }
}

$weightedByStage = foreach ($stage in 0..3) {
    $published = [decimal]0
    $raw = [decimal]0
    foreach ($row in $working[$stage]) {
        $probability = [decimal]$row.Probability
        $value = [decimal]$row.Value
        $published += $probability*[decimal]::Round($value,2)
        $raw += $probability*$value
        if ($stage -eq 0) { continue }
        $previous = $working[$stage-1] | Where-Object ID -eq $row.ID
        $priorProbability = [decimal]$previous.Probability
        $priorValue = [decimal]$previous.Value
        if ($priorProbability -ne $probability -or $priorValue -ne $value) {
            $changes.Add(('| F{0} | {1} | {2:F2} -> {3:F2} | {4:F2} -> {5:F2} |' -f $stage,$row.ID,$priorProbability,$probability,$priorValue,$value))
        }
    }
    [pscustomobject]@{Stage=$stage;Raw=$raw;Published=$published}
}

$jsonLines = for ($i=0; $i -lt $forecast.Count; $i++) {
    $row = $forecast[$i]
    if ($row.ID -cne $expectedIds[$i] -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Missing or misordered outcome' }
    $probability = [decimal]$row.Probability
    if ($probability -le 0 -or $probability -gt 1 -or $probability*100 % 1 -ne 0 -or ($probability -ge [decimal]0.10 -and $probability*20 % 1 -ne 0)) {
        throw "Incorrect probability step for $($row.ID)"
    }
    $jsonName = ConvertTo-Json -InputObject $row.Name -Compress
    $comma = ','
    if ($i -eq $forecast.Count-1) { $comma = '' }
    '  {' + ('"name": {0}, "probability": {1:F2}, "fair_value": {2:F2}' -f $jsonName,$probability,[decimal]$row.Value) + '}' + $comma
}
$json = (@('[') + $jsonLines + @(']')) -join [Environment]::NewLine
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $forecast.Count) { throw 'Incorrect number of JSON entries' }
$weighted = [decimal]0
$totalProbability = [decimal]0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $row = $forecast[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
      $item.name -cne $row.Name -or [decimal]$item.probability -ne [decimal]$row.Probability -or
      [decimal]$item.fair_value -ne [decimal]::Round([decimal]$row.Value,2)) { throw "JSON mismatch for $($row.ID)" }
    $totalProbability += [decimal]$item.probability
    $weighted += [decimal]$item.probability * [decimal]$item.fair_value
}
if ([math]::Abs($totalProbability-1) -gt [decimal]0.000000001 -or $weighted -ne $weightedByStage[3].Published) {
    throw 'Probability or weighted value check failed'
}
$sheet | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$changes | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.md') -Encoding UTF8
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-validated-outcomes.json') -Encoding UTF8
$terminal | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal-check.csv') -NoTypeInformation

$weightedByStage | Format-Table | Out-String
$terminal | Select-Object ID,LastMargin,PrefadeMargin,IncrementalEBIT,NOPAT,TerminalInvestment,TerminalOwner,PVOperating,PVTerminal,PerShare | Format-Table | Out-String
'Verified 50 forecast years and all terminal cash flows, probabilities sum to {0:F2}; weighted value {1:F4} from displayed outcomes, reported {1:F2}.' -f $totalProbability,$weighted
$json


