$ErrorActionPreference = 'Stop'
$ignored = . (Join-Path $PSScriptRoot '03-refute-dcf.ps1')
$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('| Outcome | P | Revenue HB / FS / MF / Other | EBIT / net income | D&A / capex / WC use / deals | Ending WC / PP&E / other LT | Capital / debt / common | Net borrow / owner CF / PV |')
$lines.Add('| --- | ---: | --- | --- | --- | --- | --- | --- |')
foreach ($item in $revised[0..2]) {
    foreach ($row in $item.Rows[1..9]) {
        $receipt = '{0:F0} / {1:F0} / {2:F0} / {3:F0}' -f ($row.HomeSales+$row.LotsAndUrban),$row.FS,$row.MF,$row.Other
        $profit = '{0:F0} / {1:F0}' -f $row.EBIT,$row.Net
        $investment = '{0:F0} / {1:F0} / {2:F0} / {3:F0}' -f $row.DA,$row.Capex,$row.WCUse,$row.Deals
        $assets = '{0:F0} / {1:F0} / {2:F0}' -f $row.WC,$row.PPE,$row.OtherCapital
        $funding = '{0:F0} / {1:F0} / {2:F0}' -f $row.Capital,$row.Debt,$row.Equity
        $payout = '{0:F0} / {1:F0} / {2:F0}' -f $row.Borrowing,$row.Cash,$row.PV
        $lines.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $item.ID,$row.P,$receipt,$profit,$investment,$assets,$funding,$payout))
    }
}
$lines.Add('')
$lines.Add('| ID | P10 growth / EBIT margin | P11 revenue / EBIT / interest / common NI | P11 NOPAT / R | P11 D&A / capex / WC use / other | P11 net investment / borrow / owner CF | PV explicit / terminal |')
$lines.Add('| --- | --- | --- | --- | --- | --- | --- |')
foreach ($item in $revised[0..2]) {
    $rates = '{0:P2} / {1:P2}' -f ($item.Rows[9].Revenue/$item.Rows[8].Revenue-1),$item.Rows[9].Margin
    $operations = '{0:F1} / {1:F1} / {2:F1} / {3:F1}' -f $item.TermRevenue,$item.TermEBIT,$item.TermInterest,$item.TermNet
    $economicReturn = '{0:F1} / {1:P2}' -f $item.TermNOPAT,$item.R
    $other = $item.TermInvestment-$item.TermCapex+$item.TermDA-$item.TermWC
    $investment = '{0:F1} / {1:F1} / {2:F1} / {3:F1}' -f $item.TermDA,$item.TermCapex,$item.TermWC,$other
    $payout = '{0:F1} / {1:F1} / {2:F1}' -f $item.TermInvestment,$item.TermBorrow,$item.TermCash
    $pv = '{0:F1} / {1:F1}' -f $item.YearPV,$item.TermPV
    $lines.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} |' -f $item.ID,$rates,$operations,$economicReturn,$investment,$payout,$pv))
}
$lines.Add('')
$lines.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$lines.Add('| --- | --- | --- | --- |')
$changes = [System.Collections.Generic.List[string]]::new()
$unroundedWeighted = [decimal]0
$tableWeighted = [decimal]0
for ($index=0; $index -lt $revised.Count; $index++) {
    $item = $revised[$index]
    $before = [Math]::Round($original[$index].Value,2)
    $after = [Math]::Round($item.Value,2)
    $unroundedWeighted += $item.P * $item.Value
    $tableWeighted += $item.P * $after
    if ($before -ne $after) {
        $changes.Add($item.ID)
        $lines.Add(('| F1 | {0} | {1:F2} -> {1:F2} | ${2:F2} -> ${3:F2} |' -f $item.ID,$item.P,$before,$after))
    }
}
if (($changes -join ',') -ne 'A,B,C') { throw 'Unexpected changed outcomes' }
if ([Math]::Round($tableWeighted,2) -ne [Math]::Round($unroundedWeighted,2)) { throw 'Table and full precision weighted values differ at the cent' }
$lines.Add('')
$lines.Add(('Weighted before rounding from printed per-share figures {0:F4}. Fair value to the cent ${1:F2}.' -f $tableWeighted,([Math]::Round($tableWeighted,2))))
$lines
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-recheck.md') -Encoding UTF8
