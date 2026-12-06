param([switch]$Write)
$ErrorActionPreference = 'Stop'

# MarketScreener current-perimeter projection, December 4, 2026. USD millions.
$sales = [decimal[]](7419,7631)
$earnings = [decimal[]](467.5,566.9)
$q426Sales = [decimal]2000
$q426Earnings = [decimal]23.3
$firstThreeSales = [decimal[]](1879,1862,1661)
$firstThreeEarnings = [decimal[]](225.2,148.7,43.86)
$shares = [decimal]668.523
$stub = [decimal]27/92
$r = [decimal]0.097
$g = [decimal]0.024
$leverage = [decimal]1004/13445
$excess = [decimal]390.1099342391304347826086956
$tolerance = [decimal]0.000000001
$priorRounded = [decimal[]](14.42,18.76,7.45,10.97,20.93,0,12.43)
$anchorP5 = [decimal[]](8700,9600,7100,8300,20300,8000)
$anchorP10 = [decimal[]](10500,13400,7500,9800,24600,9800)

function Total($terms) {
    $sum = [decimal]0
    foreach ($x in $terms) { $sum += [decimal]$x }
    $sum
}

function Equal-Within([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([math]::Abs($actual - $expected) -gt $tolerance) { throw "Recheck failed for $label" }
}

$check = [decimal]100
foreach ($i in 1..2) { $check *= [decimal]1.10 }
Equal-Within $check 121 'test compounding'
$schedules = Import-Csv -LiteralPath '03-refute-schedules.csv'
$values = Import-Csv -LiteralPath '03-refute-values.csv'
$terms = Import-Csv -LiteralPath '03-refute-terminal.csv'
$ledger = Import-Csv -LiteralPath '03-refute-ledger.csv'

$probTotal = Total ($values.Probability)
Equal-Within $probTotal 1 'probability total'
foreach ($v in $values) {
    $p = [decimal]$v.Probability
    if ($p -ge [decimal]0.1) { Equal-Within ($p % [decimal]0.05) 0 "probability grid $($v.Id)" }
    else { Equal-Within ($p % [decimal]0.01) 0 "probability grid $($v.Id)" }
    if (!$v.Id -or !$v.Name -or !$v.Value) { throw 'Outcome missing a field' }
    $matching = @($ledger | Where-Object { $_.Id -eq $v.Id })
    Equal-Within ([decimal]$matching[-1].Value) ([decimal]$v.Value) "change log $($v.Id)"
}

$size = for ($i=0; $i -lt $terms.Count; $i++) {
    $t = $terms[$i]
    $lines = @($schedules | Where-Object Id -eq $t.Id)
    if ($lines.Count -ne 10) { throw "Missing periods for $($t.Id)" }
    $df = [decimal]1
    $dollars = [decimal]0
    foreach ($line in $lines) {
        $df *= 1+$r
        $owner = [decimal]$line.Common + [decimal]$line.DA - [decimal]$line.Capex -
            [decimal]$line.WC - [decimal]$line.Other + [decimal]$line.Borrow - [decimal]$line.Claims
        Equal-Within $owner ([decimal]$line.Owner) "owner cash $($line.Id) P$($line.P)"
        Equal-Within ($owner/$df) ([decimal]$line.PV) "period-end discount $($line.Id) P$($line.P)"
        Equal-Within ([decimal]$line.Assets) ([decimal]$line.Liab+[decimal]$line.Equity) "balance $($line.Id) P$($line.P)"
        Equal-Within ([decimal]$line.Revenue) ([decimal]$line.Crop+[decimal]$line.Seed) "segment totals $($line.Id) P$($line.P)"
        $dollars+=$owner/$df
    }
    $invest = $g/[decimal]$t.R*[decimal]$t.NOPAT
    $terminalCash = [decimal]$t.P11NI-$invest*(1-$leverage)
    $terminalValue = $terminalCash/($r-$g)
    Equal-Within $invest ([decimal]$t.Investment) "terminal net investment $($t.Id)"
    Equal-Within $terminalCash ([decimal]$t.TerminalCash) "terminal cash $($t.Id)"
    Equal-Within $terminalValue ([decimal]$t.Exit) "terminal value $($t.Id)"
    Equal-Within (($dollars+($terminalValue-[decimal]$t.Tail)/$df+$excess)/$shares) ([decimal]$t.PerShare) "equity $($t.Id)"
    [pscustomobject]@{
        Id=$t.Id; P1=[decimal]$lines[0].Revenue; P2=[decimal]$lines[1].Revenue
        P5=[decimal]$lines[4].Revenue; P5Relative=([decimal]$lines[4].Revenue/$anchorP5[$i]-1)
        P10=[decimal]$lines[9].Revenue; P10Relative=([decimal]$lines[9].Revenue/$anchorP10[$i]-1)
        P7Margin=[decimal]$lines[6].Margin; P10Margin=[decimal]$lines[9].Margin
        IncrementalEBIT=(([decimal]$lines[9].EBIT-[decimal]$lines[6].EBIT)/([decimal]$lines[9].Revenue-[decimal]$lines[6].Revenue))
    }
}

$q427Sales = $sales[0] - (Total $firstThreeSales)
$q427Earnings = $earnings[0] - (Total $firstThreeEarnings)
# The FY28 quarterly panel is unavailable. Preserve prior fiscal Q4 shares.
$q428Sales = $sales[1]*$q427Sales/$sales[0]
$q428Earnings = $earnings[1]*$q427Earnings/$earnings[0]
$revenues = [decimal[]](($sales[0]+$stub*($q426Sales-$q427Sales)),($sales[1]+$stub*($q427Sales-$q428Sales)))
$profits = [decimal[]](($earnings[0]+$stub*($q426Earnings-$q427Earnings)),($earnings[1]+$stub*($q427Earnings-$q428Earnings)))
$consensus=for ($p=1; $p -le 2; $p++) {
    $annual=@($schedules | Where-Object P -eq $p)
    $a=$annual | Where-Object Id -eq A
    $weightedRev = [decimal]0
    $weightedNI = [decimal]0
    $activeWeight = [decimal]0
    foreach ($line in $annual) {
        $prob = [decimal]($values | Where-Object Id -eq $line.Id).Probability
        $activeWeight += $prob
        $weightedRev += $prob*[decimal]$line.Revenue
        $weightedNI += $prob*[decimal]$line.Common
    }
    $earningsGap=$profits[$p-1]-[decimal]$a.Common
    $scale=($revenues[$p-1]-[decimal]$a.Revenue)*[decimal]$a.Common/[decimal]$a.Revenue
    [pscustomobject]@{
        P=$p; ConsensusRevenue=$revenues[$p-1]; ConsensusIncome=$profits[$p-1]; ConsensusEPS=$profits[$p-1]/$shares
        ModelRevenue=$weightedRev/$activeWeight; ModelIncome=$weightedNI/$activeWeight; ModelEPS=$weightedNI/$activeWeight/$shares
        WeightedRevenueContribution=$weightedRev; WeightedIncomeContribution=$weightedNI; WeightedEPSContribution=$weightedNI/$shares
        ARevenue=[decimal]$a.Revenue; AIncome=[decimal]$a.Common; AEPS=[decimal]$a.Common/$shares
        NetIncomeGap=$earningsGap; ScaleGap=$scale; UnallocatedBasisAndMargin=$earningsGap-$scale
    }
}

$invCulture = [CultureInfo]::InvariantCulture
$formattedRows = foreach ($v in $values) {
    $p = ([decimal]$v.Probability).ToString('0.00',$invCulture)
    $fair = ([math]::Round([decimal]$v.Value,2)).ToString('0.00',$invCulture)
    $name = ConvertTo-Json -InputObject $v.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,$p,$fair
}
$nl = [Environment]::NewLine
$json = '['+$nl+($formattedRows -join (','+$nl))+$nl+']'
$checked = ConvertFrom-Json -InputObject $json
if ($checked.Count -ne $values.Count) { throw 'JSON outcome count' }
$rawWeight = [decimal]0
$roundWeight = [decimal]0
$oldPrint = [decimal]0
for ($i=0; $i -lt $values.Count; $i++) {
    $v = $values[$i]
    $j = $checked[$i]
    if (($j.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON shape' }
    if ($j.name -ne $v.Name) { throw 'JSON outcome name' }
    Equal-Within ([decimal]$j.probability) ([decimal]$v.Probability) 'JSON probability'
    Equal-Within ([decimal]$j.fair_value) ([math]::Round([decimal]$v.Value,2)) 'JSON fair value'
    $rawWeight += [decimal]$v.Probability*[decimal]$v.Value
    $roundWeight += [decimal]$j.probability*[decimal]$j.fair_value
    $oldPrint += [decimal]$v.Probability*$priorRounded[$i]
}
Equal-Within ([math]::Round($rawWeight,2)) ([math]::Round($roundWeight,2)) 'common weighted cent'
'Original as printed={0}; Corrected exact={1}; Corrected as printed={2}; P={3}' -f $oldPrint,$rawWeight,$roundWeight,$probTotal
'Rebased Q4 FY27 sales/income={0}/{1}; Q4 FY28 shares proxy sales/income={2}/{3}' -f $q427Sales,$q427Earnings,$q428Sales,$q428Earnings
$size|Format-Table -AutoSize|Out-String -Width 250
$consensus|Format-List|Out-String
$json
if ($Write) {
    $size|Export-Csv -NoTypeInformation -LiteralPath '04-refute-size-check.csv'
    $consensus|Export-Csv -NoTypeInformation -LiteralPath '04-refute-consensus.csv'
    Set-Content -Encoding UTF8 -LiteralPath '04-refute-validated-outcomes.json' -Value $json
}
