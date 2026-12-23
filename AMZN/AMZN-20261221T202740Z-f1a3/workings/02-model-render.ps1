$ErrorActionPreference='Stop'
# Same folder as 02-model-dcf.ps1. Run the DCF first to update the inputs below.
$AnnualFile='02-model-annual.csv'
$SummaryFile='02-model-outcomes.csv'
$TerminalFile='02-model-terminal.csv'
$DocumentFile='02-model-schedules.md'
$annual=Import-Csv (Join-Path $PSScriptRoot $AnnualFile)
$summary=Import-Csv (Join-Path $PSScriptRoot $SummaryFile)
$terminal=Import-Csv (Join-Path $PSScriptRoot $TerminalFile)
$culture=[Globalization.CultureInfo]::GetCultureInfo('en-US')
function F($v){([double]$v).ToString('N1',$culture)}
function D($v){([double]$v).ToString('N2',$culture)}
function P($v){([double]$v).ToString('P2',$culture)}
function G($a,$b,$c){ "$(F $a) / $(F $b) / $(F $c)" }

$t=@('## Annual forecasts','','Cash flows are at December 21 of the displayed year. Revenue order is North America, International, AWS. Working-capital use includes the change in minimum operating cash. Op. equity is the balancing owner investment in the operating business. All annual forecast figures are derived from judgment inputs, filed anchors and third-party benchmarks. The operating ledger retains the unrounded amounts.','')
foreach($s in $summary){
    if($s.ID -eq 'J'){continue}
    $t+=@("### $($s.ID) — $($s.Name)",'','| Year | Segment revenue | EBIT / margin | Interest / cash tax / normalized NI | Capex / D&A / WC use / other | Net investment / new debt / owner cash flow | Invested capital / debt / op. equity |','|---|---:|---:|---:|---:|---:|---:|')
    foreach($r in ($annual | Where-Object ID -eq $s.ID)){
        $ins="$(F $r.Capex) / $(F $r.DA) / $(F $r.WCUse) / $(F $r.OtherReinvest)"
        $t+="| $($r.Year) | $(G $r.NA $r.Intl $r.AWS) | $(F $r.EBIT) / $(P $r.Margin) | $(G $r.Interest $r.CashTax $r.NormalizedNI) | $ins | $(G $r.NetInvestment $r.Borrowing $r.OwnerCF) | $(G $r.IC $r.Debt $r.OpEquity) |"
    }
    $t+=''
}
$t+=@('### Revenue check against research','','| ID | P5 model / research / gap | P10 model / research / gap | Final annual growth |','|---|---:|---:|---:|')
foreach($s in ($summary|Where-Object ID -ne J)){
    $gap5=[double]$s.P5/[double]$s.Research5-1
    $gap10=[double]$s.P10/[double]$s.Research10-1
    $t+="| $($s.ID) | $(F $s.P5) / $(F $s.Research5) / $(P $gap5) | $(F $s.P10) / $(F $s.Research10) / $(P $gap10) | $(P $s.LastGrowth) |"
}
$t+=@('','### Terminal and equity bridge','','| ID | Terminal year | Revenue / EBIT / NOPAT | NI / reinvestment / new debt | Owner cash flow / terminal value | PV annual / PV terminal / excess assets | Value per share |','|---|---:|---:|---:|---:|---:|---:|')
foreach($r in $terminal){
    $t+="| $($r.ID) | $($r.Year) | $(G $r.Revenue $r.EBIT $r.NOPAT) | $(G $r.NI $r.Reinvest $r.Borrow) | $(F $r.CF) / $(F $r.TV) | $(G $r.PVPeriods $r.PVTerminal $r.Excess) | $(D $r.Value) |"
}
$t+=@('','### Sensitivities','','| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
foreach($r in $summary){
    $t+="| $($r.ID) | $(D $r.Lower) | $(D $r.Higher) | $(D $r.NoBorrow) | $(D $r.PeakRatios) |"
}
$t+=@('','### Outcome table','','| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
foreach($r in $summary){
    $t+="| $($r.ID) | $($r.Name) | $(P $r.Probability) | $(D $r.Value) |"
}
$expected=($summary|ForEach-Object {[double]$_.Probability*[double]$_.Value}|Measure-Object -Sum).Sum
$t+="| | **Probability-weighted** | **100.00%** | **$(D $expected)** |"
$t|Set-Content (Join-Path $PSScriptRoot $DocumentFile) -Encoding utf8
$t
