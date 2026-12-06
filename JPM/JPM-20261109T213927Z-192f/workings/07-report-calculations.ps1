$ErrorActionPreference = 'Stop'

# Inputs copied from the reviewed JPM valuation records. USD millions except per-share.
[decimal]$r = 0.0929
[decimal]$shares = 2660.009509
[decimal]$officialClose = 342.08

$outcomes = @(
    [pscustomobject]@{ Name='Investment flywheel'; Probability=[decimal]0.30; Value=[decimal]350.92; P1Rev=[decimal]218582.5; P1OC=[decimal]42607.1; P5Rev=[decimal]269798.8; P5OC=[decimal]63097.7; P10Rev=[decimal]316057.6; P10OC=[decimal]81181.2; TRev=[decimal]325539.4; TOC=[decimal]83637.8; PVTerminal=[decimal]546950.0 },
    [pscustomobject]@{ Name='Franchise compounding'; Probability=[decimal]0.47; Value=[decimal]294.77; P1Rev=[decimal]213695.1; P1OC=[decimal]46861.4; P5Rev=[decimal]246313.8; P5OC=[decimal]55558.9; P10Rev=[decimal]279694.4; P10OC=[decimal]66464.8; TRev=[decimal]287525.8; TOC=[decimal]68345.3; PVTerminal=[decimal]433171.2 },
    [pscustomobject]@{ Name='Moat erosion'; Probability=[decimal]0.12; Value=[decimal]149.97; P1Rev=[decimal]201803.5; P1OC=[decimal]46264.9; P5Rev=[decimal]184670.8; P5OC=[decimal]42838.5; P10Rev=[decimal]174568.4; P10OC=[decimal]28317.0; TRev=[decimal]176314.1; TOC=[decimal]28582.8; PVTerminal=[decimal]141822.9 },
    [pscustomobject]@{ Name='Capital reset'; Probability=[decimal]0.10; Value=[decimal]170.81; P1Rev=[decimal]190890.4; P1OC=[decimal]-35474.4; P5Rev=[decimal]202881.5; P5OC=[decimal]33252.9; P10Rev=[decimal]230474.9; P10OC=[decimal]54625.2; TRev=[decimal]235084.4; TOC=[decimal]55684.1; PVTerminal=[decimal]314195.3 },
    [pscustomobject]@{ Name='Resolution event'; Probability=[decimal]0.01; Value=[decimal]0.00; P1Rev=[decimal]181451.0612; P1OC=[decimal]-106012.4507; P5Rev=[decimal]0; P5OC=[decimal]0; P10Rev=[decimal]0; P10OC=[decimal]0; TRev=[decimal]0; TOC=[decimal]0; PVTerminal=[decimal]0 }
)

# Known decimal check before report calculations.
[decimal]$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
if ([math]::Abs([double]($known - [decimal]'90.909090909090909090909090909')) -gt 0.000000001) {
    throw 'Decimal arithmetic check failed.'
}

function Get-DiscountFactor([int]$period) {
    [decimal]$factor = 1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $r) }
    return $factor
}

[decimal]$df1 = Get-DiscountFactor 1
[decimal]$df5 = Get-DiscountFactor 5
[decimal]$df10 = Get-DiscountFactor 10

"KNOWN|100/1.10={0:N12}" -f $known
"DISCOUNT|P1={0:N12}|P5={1:N12}|P10={2:N12}" -f $df1,$df5,$df10

foreach ($o in $outcomes) {
    $p1Margin = if ($o.P1Rev -ne 0) { $o.P1OC / $o.P1Rev } else { $null }
    $p5Margin = if ($o.P5Rev -ne 0) { $o.P5OC / $o.P5Rev } else { $null }
    $p10Margin = if ($o.P10Rev -ne 0) { $o.P10OC / $o.P10Rev } else { $null }
    $tMargin = if ($o.TRev -ne 0) { $o.TOC / $o.TRev } else { $null }
    $p1PV = $o.P1OC / $df1
    $p5PV = $o.P5OC / $df5
    $p10PV = $o.P10OC / $df10
    "KEY|{0}|margin P1={1:P4}|P5={2}|P10={3}|T={4}|PV P1={5:N4}|P5={6:N4}|P10={7:N4}|PVTV={8:N4}" -f $o.Name,$p1Margin,($(if($null -eq $p5Margin){'n.m.'}else{$p5Margin.ToString('P4')})),($(if($null -eq $p10Margin){'n.m.'}else{$p10Margin.ToString('P4')})),($(if($null -eq $tMargin){'n.m.'}else{$tMargin.ToString('P4')})),$p1PV,$p5PV,$p10PV,$o.PVTerminal
}

[decimal]$weighted = 0
foreach ($o in $outcomes) { $weighted += $o.Probability * $o.Value }
[decimal]$roundedWeighted = [math]::Round($weighted,2,[MidpointRounding]::AwayFromZero)
[decimal]$probabilityTotal = ($outcomes | ForEach-Object Probability | Measure-Object -Sum).Sum
"WEIGHTED_FROM_TABLE={0:N8}|ROUNDED={1:N2}|PROBABILITY={2:N10}" -f $weighted,$roundedWeighted,$probabilityTotal
"QUOTE_COMPARISON|close={0:N2}|minus weighted={1:N8}|minus highest probability={2:N8}|range low={3:N2}|range high={4:N2}" -f $officialClose,($officialClose-$weighted),($officialClose-[decimal]294.77),[decimal]0,[decimal]350.92
