$ErrorActionPreference = 'Stop'
$path = $PSScriptRoot
$rows = Import-Csv -LiteralPath (Join-Path $path '03-refute-schedules.csv')
$vals = Import-Csv -LiteralPath (Join-Path $path '03-refute-values.csv') | Where-Object Stage -eq '4'
$changes = Import-Csv -LiteralPath (Join-Path $path '03-refute-changes.csv')
$gaps = Import-Csv -LiteralPath (Join-Path $path '03-refute-gaps.csv')
$consensus = Import-Csv -LiteralPath (Join-Path $path '03-refute-consensus.csv')
$researchSize = @{ A=@(4150d,5250d); B=@(3250d,3650d); C=@(2850d,3150d) }
$discount = 0.0955d
$perpetuity = 0.025d
$financingRatio = 2200d/3549d
$shares = 199.153678d
$lines = [System.Collections.Generic.List[string]]::new()
function Number([decimal]$figure, [string]$format='0.0') {
    return $figure.ToString($format,[System.Globalization.CultureInfo]::InvariantCulture)
}
$lines.Add('| ID | P | Segment sales CTS / EDS / OIS / Wellspect | Group sales | Product cost | EBIT | NI common | D&A / capex / WC / other | Net borrowing | Owner CF | NWC | Operating capital / debt / equity |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $rows) {
    $mix = @((Number $row.CTS),(Number $row.EDS),(Number $row.OIS),(Number $row.Well)) -join ' / '
    $cf = @((Number $row.DA),(Number $row.Capex),(Number $row.WCI),(Number $row.Other)) -join ' / '
    $bs = @((Number $row.OpCapital),(Number $row.Debt),(Number $row.Equity)) -join ' / '
    $lines.Add('| '+(@($row.ID,$row.P,$mix,(Number $row.Revenue),(Number $row.Product),(Number $row.EBIT),(Number $row.NetIncome),$cf,(Number $row.Borrowing),(Number $row.OCF),(Number $row.NWC),$bs) -join ' | ')+' |')
    if ([math]::Abs([decimal]$row.OpCapital-[decimal]$row.Debt-[decimal]$row.Equity) -gt 0.00000001d) { throw 'Printed source balance did not tie.' }
}
$lines.Add('')
$lines.Add('| ID | P7/P10 EBIT margin (%) | P7/P10 capex / sales (%) | P7/P10 D&A / sales (%) | P7/P10 NWC / sales (%) | P5 / P10 sales gap (%) |')
$lines.Add('|---|---:|---:|---:|---:|---:|')
foreach ($id in @('A','B','C')) {
    $p5 = $rows | Where-Object { $_.ID -eq $id -and $_.P -eq '5' }
    $p7 = $rows | Where-Object { $_.ID -eq $id -and $_.P -eq '7' }
    $p10 = $rows | Where-Object { $_.ID -eq $id -and $_.P -eq '10' }
    $salesGap5 = 100d*([decimal]$p5.Revenue/$researchSize[$id][0]-1d)
    $salesGap10 = 100d*([decimal]$p10.Revenue/$researchSize[$id][1]-1d)
    if ([math]::Abs($salesGap5) -gt 25d -or [math]::Abs($salesGap10) -gt 25d) { throw 'Revenue endpoint needs an assumption determination.' }
    $statistics = foreach ($metric in @('EBIT','Capex','DA','NWC')) {
        (Number (100d*[decimal]$p7.$metric/[decimal]$p7.Revenue))+'/'+(Number (100d*[decimal]$p10.$metric/[decimal]$p10.Revenue))
    }
    $lines.Add('| '+(@($id)+@($statistics)+@((Number $salesGap5)+'/'+(Number $salesGap10)) -join ' | ')+' |')
}
$lines.Add('')
$lines.Add('| ID | Terminal NOPAT | NI common | Net investment | Borrowing | Owner CF | Terminal value | Explicit PV | Terminal PV | Raw/share |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$discFactor = 1d
for ($n=1; $n -le 10; $n++) { $discFactor *= 1d+$discount }
foreach ($v in $vals | Where-Object ID -ne 'D') {
    $checkInvestment = [decimal]$v.NOPAT*$perpetuity/$discount
    $checkTermCash = [decimal]$v.TermNI-$checkInvestment*(1d-$financingRatio)
    $checkTermPV = $checkTermCash/($discount-$perpetuity)/$discFactor
    $cfPresentValue = 0d
    $discFactorAnnual = 1d
    foreach ($row in $rows | Where-Object ID -eq $v.ID) {
        $discFactorAnnual *= 1d+$discount
        $cfPresentValue += ([decimal]$row.NetIncome+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WCI-[decimal]$row.Other+[decimal]$row.Borrowing)/$discFactorAnnual
    }
    if ([math]::Abs($checkTermPV-[decimal]$v.TerminalPV) -gt 0.00000001d -or
        [math]::Abs($checkInvestment-[decimal]$v.Reinvestment) -gt 0.00000001d -or
        [math]::Abs(($checkTermPV+$cfPresentValue+22d)/$shares-[decimal]$v.Raw) -gt 0.000000001d) {
        throw 'Terminal or share bridge failed.'
    }
    $lines.Add('| '+(@($v.ID,(Number $v.NOPAT),(Number $v.TermNI),(Number $v.Reinvestment),(Number $v.TermBorrowing),(Number $v.TerminalCash),(Number $v.TerminalValue),(Number $v.ExplicitPV),(Number $v.TerminalPV),(Number $v.Raw '0.00')) -join ' | ')+' |')
}
$lines.Add('')
$lines.Add('| Period | Series | Revenue | Net income | EPS |')
$lines.Add('|---|---|---:|---:|---:|')
foreach ($item in $consensus) {
    $lines.Add('| '+(@($item.Period,$item.Series,(Number $item.Revenue '0.00'),(Number $item.NI '0.00'),(Number $item.EPS '0.00')) -join ' | ')+' |')
}
$lines.Add('')
$lines.Add('| Period | Net income gap | Basis | Scale | Margin |')
$lines.Add('|---|---:|---|---:|---|')
foreach ($gap in $gaps) {
    $periodLabel = $gap.Period+' vs '+$gap.ID
    $lines.Add('| '+(@($periodLabel,(Number $gap.Gap '+0.00;-0.00;0.00'),'Not computable',(Number $gap.Scale '+0.00;-0.00;0.00'),('Not computable. Basis plus margin '+(Number $gap.BasisPlusMargin '+0.00;-0.00;0.00'))) -join ' | ')+' |')
}
$lines.Add('')
$lines.Add('| Finding | ID | Probability before to after | Value before to after |')
$lines.Add('|---|---|---:|---:|')
foreach ($change in $changes) {
    $v = $vals | Where-Object ID -eq $change.ID
    $probability = Number $v.Probability '0.00'
    $dollar = [char]36
    $record = $dollar+(Number $change.From '0.00')+' to '+$dollar+(Number $change.To '0.00')
    $raw = ' (raw '+(Number $change.RawFrom '0.00')+' to '+(Number $change.RawTo '0.00')+')'
    $lines.Add('| '+(@($change.Finding,$change.ID,($probability+' to '+$probability),($record+$raw)) -join ' | ')+' |')
}
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $path '03-refute-tables.md')
$lines
