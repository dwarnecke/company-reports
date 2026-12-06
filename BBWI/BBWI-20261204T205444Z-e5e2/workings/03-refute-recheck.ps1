$ErrorActionPreference = 'Stop'
$shareCount = [decimal]198.824759
$gOverR = [decimal]0.025/[decimal]0.097
$directory = $PSScriptRoot
$culture = [Globalization.CultureInfo]::InvariantCulture
$newline = [Environment]::NewLine
$comparison = Import-Csv (Join-Path $directory '03-refute-comparison.csv')
$before = Import-Csv (Join-Path $directory '03-refute-reconstructed.csv')
$after = Import-Csv (Join-Path $directory '03-refute-corrected.csv')
$printed = foreach($entry in $comparison){
    [pscustomobject]@{
        ID=$entry.ID; Name=$entry.Name; Probability=[decimal]$entry.Probability
        FairValue=[decimal]::Round([decimal]$entry.New,2,[MidpointRounding]::AwayFromZero)
    }
}
if(($printed.ID -join ',') -ne 'A,B,C,D'){throw 'Outcome IDs missing or out of order.'}
$probability=[decimal]0
$weighted=[decimal]0
$lines=foreach($p in $printed){
    if($p.Probability -ge [decimal]0.10 -and $p.Probability%[decimal]0.05 -ne 0){throw 'Probability step.'}
    if($p.Probability%[decimal]0.01 -ne 0){throw 'Probability precision.'}
    $probability+=$p.Probability
    $weighted+=$p.Probability*$p.FairValue
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json $p.Name -Compress),
        $p.Probability.ToString('0.00',$culture),$p.FairValue.ToString('0.00',$culture)
}
if([math]::Abs($probability-1) -gt [decimal]0.000000001){throw 'Probability sum.'}
$json = '[' + $newline + ($lines -join (','+$newline)) + $newline + ']'
$parsed=ConvertFrom-Json -InputObject $json
if($parsed.Count -ne $printed.Count){throw 'JSON row count.'}
foreach($i in 0..($printed.Count-1)){
    $parsedKeys=$parsed[$i].PSObject.Properties.Name
    if(($parsedKeys -join ',') -cne 'name,probability,fair_value'){throw 'JSON keys.'}
    if($parsed[$i].name -cne $printed[$i].Name -or [decimal]$parsed[$i].probability -ne $printed[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $printed[$i].FairValue){throw 'JSON values.'}
}
$json | Set-Content -Encoding UTF8 (Join-Path $directory '03-refute-outcomes-verified.json')
$json
'Weighted from printed prices: {0:F4}, printed {1:F2}' -f $weighted,[decimal]::Round($weighted,2,[MidpointRounding]::AwayFromZero)
foreach($entry in $comparison|Where-Object ID -ne 'D'){
    if([math]::Abs([decimal]$entry.TermInvestment-([decimal]$entry.TermNOPAT*$gOverR)) -gt [decimal]0.000000001){throw 'Terminal investment.'}
    'Terminal {0}: EBIT {1:F4} NOPAT {2:F4} investment {3:F4} debt {4:F4} FCFE {5:F4}, PV interim {6:F4} PV terminal {7:F4}; sensitivities {8:F4} {9:F4} {10:F4} {11:F4}' -f $entry.ID,
       [decimal]$entry.TermEBIT,[decimal]$entry.TermNOPAT,[decimal]$entry.TermInvestment,[decimal]$entry.TermBorrow,[decimal]$entry.TermFCFE,
       [decimal]$entry.InterimPV,[decimal]$entry.TermPV,[decimal]$entry.Minus100,[decimal]$entry.Plus100,[decimal]$entry.NoNew,[decimal]$entry.Frozen
    $older=@($before|Where-Object ID -eq $entry.ID)
    $newer=@($after|Where-Object ID -eq $entry.ID)
    $incrementalMargin=([decimal]$newer[9].EBIT-[decimal]$newer[4].EBIT)/([decimal]$newer[9].Sales-[decimal]$newer[4].Sales)
    'P5-P10 incremental EBIT / sales {0:P2}; P10 growth {1:P2}' -f $incrementalMargin,[decimal]$newer[9].Growth
    foreach($i in 0..9){
        $revised=New-Object System.Collections.Generic.List[string]
        foreach($field in @('DA','Capex','NetInvest','Borrow','Interest','Tax','NI','FCFE','PV','PP','Debt','Equity')){
            $old=[decimal]$older[$i].$field
            $new=[decimal]$newer[$i].$field
            if([decimal]::Round($old,0) -ne [decimal]::Round($new,0)){ $revised.Add(('{0} {1:F0} -> {2:F0}' -f $field,$old,$new)) }
        }
        if($revised.Count -gt 0){'{0} P{1} at whole millions: {2}' -f $entry.ID,($i+1),($revised -join ', ')}
        if($i -eq 0){
            'P1 delta {0}: D&A {1:F4}, capex {2:F4}, borrowing {3:F4}, FCFE {4:F4}' -f $entry.ID,
              ([decimal]$newer[$i].DA-[decimal]$older[$i].DA),([decimal]$newer[$i].Capex-[decimal]$older[$i].Capex),
              ([decimal]$newer[$i].Borrow-[decimal]$older[$i].Borrow),([decimal]$newer[$i].FCFE-[decimal]$older[$i].FCFE)
        }
    }
}
foreach($p in 1..2){
    $weightRevenue=[decimal]0
    $weightNI=[decimal]0
    $mass=[decimal]0
    foreach($s in $after|Where-Object P -eq $p){
        $forecast=@($printed|Where-Object ID -eq $s.ID)[0]
        $weightRevenue += $forecast.Probability*[decimal]$s.Sales
        $weightNI += $forecast.Probability*[decimal]$s.NI
        $mass += $forecast.Probability
        if($s.ID -eq 'A'){'MLO {0} {1:F4} {2:F4} {3:F4}' -f $p,[decimal]$s.Sales,[decimal]$s.NI,([decimal]$s.NI/$shareCount)}
    }
    'Conditional weighted {0} {1:F4} {2:F4} {3:F4}' -f $p,($weightRevenue/$mass),($weightNI/$mass),($weightNI/$mass/$shareCount)
}

