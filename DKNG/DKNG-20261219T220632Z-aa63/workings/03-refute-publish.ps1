param([ValidateSet('schedules','checks','all')][string]$Section='all',[switch]$Publish)
$ErrorActionPreference='Stop'
$doc=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.json') -Raw | ConvertFrom-Json
$forecastInputs=Import-PowerShellDataFile -LiteralPath (Join-Path $PSScriptRoot '03-refute-driver-inputs.psd1')
$schedule=[System.Collections.Generic.List[string]]::new()
$jsonRows=[System.Collections.Generic.List[string]]::new()
$pTotal=0d
$publishedValue=0d
foreach($c in $doc.Final.Rows){
    $rounded=[math]::Round([decimal]$c.Price,2)
    $p=[decimal]$c.P
    if($p -ge .10d -and $p%.05d -ne 0d){throw 'Probability does not use the required interval.'}
    if($p%.01d -ne 0d){throw 'Probability has excess precision.'}
    $pTotal+=$p
    $publishedValue+=$p*$rounded
    $encodedName=ConvertTo-Json -InputObject ([string]$c.Name) -Compress
    $format=[System.Globalization.CultureInfo]::InvariantCulture
    $jsonRows.Add('  {"name": '+$encodedName+', "probability": '+$p.ToString('F2',$format)+', "fair_value": '+$rounded.ToString('F2',$format)+'}')
    if($c.ID -eq 'F'){continue}
    $schedule.Add(('### {0}. {1}' -f $c.ID,$c.Name))
    $schedule.Add('')
    $schedule.Add('| P | Sports / casino / exchange / other revenue | Gaming tax / direct cost / marketing / tech / G&A / SBC | Revenue / EBIT / NI | Interest / cash tax | D&A / capex / WC / other / net borrowing | FCFE / PV | Assets / op liabilities / debt / equity |')
    $schedule.Add('|---:|---|---|---|---|---|---|---|')
    foreach($y in $c.Rows){
        if([math]::Abs([decimal]$y.Assets-[decimal]$y.OpLiabilities-[decimal]$y.Debt-[decimal]$y.Equity) -gt .000000001d){throw 'Published balance sheet does not balance.'}
        if([math]::Abs([decimal]$y.NI+[decimal]$y.DA-[decimal]$y.Capex-[decimal]$y.WC-[decimal]$y.OtherInvestment+[decimal]$y.Borrow-[decimal]$y.FCFE) -gt .000000001d){throw 'Published FCFE does not tie.'}
        if([math]::Abs([decimal]$y.Sports+[decimal]$y.Casino+[decimal]$y.Events+[decimal]$y.Other-[decimal]$y.Sales) -gt .000000001d){throw 'Product totals do not tie.'}
        $operatingCosts=[decimal]$y.GamingTax+[decimal]$y.Direct+[decimal]$y.Marketing+[decimal]$y.Tech+[decimal]$y.GA+[decimal]$y.DA+[decimal]$y.SBC
        if([math]::Abs([decimal]$y.Sales-$operatingCosts-[decimal]$y.EBIT) -gt .000000001d){throw 'Operating costs do not tie.'}
        $products='{0:F0} / {1:F0} / {2:F0} / {3:F0}' -f $y.Sports,$y.Casino,$y.Events,$y.Other
        $costs='{0:F0} / {1:F0} / {2:F0} / {3:F0} / {4:F0} / {5:F0}' -f $y.GamingTax,$y.Direct,$y.Marketing,$y.Tech,$y.GA,$y.SBC
        $schedule.Add(('| {0} | {1} | {2} | {3:F0} / {4:F0} / {5:F0} | {6:F0} / {7:F0} | {8:F0} / {9:F0} / {10:F0} / {11:F0} / {12:F0} | {13:F0} / {14:F0} | {15:F0} / {16:F0} / {17:F0} / {18:F0} |' -f $y.Year,$products,$costs,$y.Sales,$y.EBIT,$y.NI,$y.Interest,$y.Tax,$y.DA,$y.Capex,$y.WC,$y.OtherInvestment,$y.Borrow,$y.FCFE,$y.PV,$y.Assets,$y.OpLiabilities,$y.Debt,$y.Equity))
    }
    $schedule.Add('')
    $expect=$forecastInputs[$c.ID]
    $gap5=[decimal]$c.Rows[4].Sales/[decimal]$expect.Research5-1d
    $gap10=[decimal]$c.Rows[9].Sales/[decimal]$expect.Research10-1d
    $growth=[decimal]$c.Rows[9].Sales/[decimal]$c.Rows[8].Sales-1d
    if([math]::Abs($gap5) -gt .25d -or [math]::Abs($gap10) -gt .25d){throw 'Revenue exceeds the research review threshold.'}
    if([math]::Abs([decimal]$c.P11NetI-.0275d/[decimal]$c.R*[decimal]$c.P11NOPAT) -gt .000000001d){throw 'Terminal net investment does not tie.'}
    $schedule.Add(('P5 deviation {0:P2}; P10 deviation {1:P2}; P10 growth {2:P2}. P11 NOPAT {3:F0}, NI {4:F0}, net investment {5:F0}, borrowing {6:F0}, FCFE {7:F0}, terminal value {8:F0}.' -f $gap5,$gap10,$growth,$c.P11NOPAT,$c.P11NI,$c.P11NetI,$c.P11Borrow,$c.P11FCFE,$c.TV))
    $schedule.Add('')
}
if([math]::Abs($pTotal-1d) -gt .000000001d){throw 'Published probabilities do not sum to 1.'}
$json="[`n"+($jsonRows -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $json
if($parsed.Count -ne $doc.Final.Rows.Count){throw 'The output array does not parse to the expected number of outcomes.'}
for($index=0;$index -lt $parsed.Count;$index++){
    $row=$parsed[$index]
    $expected=$doc.Final.Rows[$index]
    if(($row.PSObject.Properties.Name -join ' ') -cne 'name probability fair_value' -or $row.name -cne $expected.Name -or [decimal]$row.probability -ne [decimal]$expected.P -or [decimal]$row.fair_value -ne [math]::Round([decimal]$expected.Price,2)){throw 'Output JSON shape or value mismatch.'}
}
if([math]::Round($publishedValue,2) -ne [decimal]$doc.Final.PrintedWeighted){throw 'Printed portfolio value mismatch.'}
if($Section -in 'schedules','all'){$schedule}
if($Section -in 'checks','all'){
    'Printed probability sum {0:F2}, unrounded sum of printed rows {1:F4}, published weighted value {2:F2}.' -f $pTotal,$publishedValue,([math]::Round($publishedValue,2))
    $json
}
if($Publish){
    $schedule | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-verified.json') -Encoding UTF8
}
