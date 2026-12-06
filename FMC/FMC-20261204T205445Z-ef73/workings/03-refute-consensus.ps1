$ErrorActionPreference = 'Stop'
# MarketScreener projected income statements, snapshot retrieved 2026-12-04, USD millions.
$shares = 155.558399d
$fy26Q4 = @{ Revenue=1040d; NI=78.32d }
$fy27 = @{ Revenue=3438d; NI=103.8d }
$fy27Q4 = @{ Revenue=1093d; NI=107d }
$fy28 = @{ Revenue=3597d; NI=172.5d }
$fy28FirstThree = @(766.5d,908.3d,880.5d)
$imputedFY28Q4EarningsShare = 0.32d
$daysOutOfQuarter = 27d/92d
$modelFiscalQuarterShare = 0.32d
$quarterlyFY27NI = @(-12d,24d,68d,107d)
$quarter4Guide = @{ Revenue=1090d; EBITDA=220d }

$consensus = @{}
$consensus[1] = @{
    Revenue = $fy27.Revenue + $daysOutOfQuarter*($fy26Q4.Revenue-$fy27Q4.Revenue)
    NI = $fy27.NI + $daysOutOfQuarter*($fy26Q4.NI-$fy27Q4.NI)
}
[decimal]$salesFirstThree = 0d
foreach($amount in $fy28FirstThree){$salesFirstThree+=$amount}
$q4FY28Revenue = $fy28.Revenue-$salesFirstThree
$q4FY28Income = $fy28.NI*$imputedFY28Q4EarningsShare
$consensus[2] = @{
    Revenue = $fy28.Revenue + $daysOutOfQuarter*($fy27Q4.Revenue-$q4FY28Revenue)
    NI = $fy28.NI + $daysOutOfQuarter*($fy27Q4.NI-$q4FY28Income)
}
[decimal]$quarterSum = 0d
foreach($amount in $quarterlyFY27NI){$quarterSum+=$amount}
'Forecast quarter sum {0:N2}; annual {1:N2}; difference {2:N2}' -f $quarterSum,$fy27.NI,($quarterSum-$fy27.NI)
'Forecast Q4 2028 residual revenue {0:N2} and imputed net income {1:N2}' -f $q4FY28Revenue,$q4FY28Income

$rows = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-recompute.txt')
$operating = @{}
$rebuildValues = @{}
foreach($line in $rows){
    if($line -match '^[A-D]\|\d{1,2}\|'){
        $c = $line -split '\|'
        $operating[$c[0]+$c[1]] = @{ Revenue=[decimal]$c[2]; EBIT=[decimal]$c[3]; NI=[decimal]$c[8]; DA=[decimal]$c[4] }
    } elseif($line -match '^[A-E]\|[\d.]+\|'){
        $c = $line -split '\|'
        $rebuildValues[$c[0]] = [decimal]$c[3]
    }
}
$projectByYear = @(117d,45d)
$blend = 1d-$daysOutOfQuarter*$modelFiscalQuarterShare
foreach($case in 'A','B','C','D'){
    $p1 = $operating[$case+'1']; $p7 = $operating[$case+'7']; $p10 = $operating[$case+'10']
    $incremental = ($p10.EBIT-$p1.EBIT)/($p10.Revenue-$p1.Revenue)
    $lateIncremental = ($p10.EBIT-$p7.EBIT)/($p10.Revenue-$p7.Revenue)
    $fiscal1 = ($p1.EBIT+$p1.DA+$projectByYear[0]-$quarter4Guide.EBITDA*$daysOutOfQuarter)/$blend
    'Check {0}|P1->10 incremental EBIT margin {1:P2}|P7->10 {2:P2}|Implied FY27 EBITDA {3:N2}' -f $case,$incremental,$lateIncremental,$fiscal1
}

'Period|Series|Sales|NetIncome|RunEPS'
$p = @{A=0.25d;B=0.10d;C=0.25d;D=0.25d}
for($year=1;$year -le 2;$year++){
    $street = $consensus[$year]
    '{0}|Consensus|{1:N4}|{2:N4}|{3:N5}' -f $year,$street.Revenue,$street.NI,($street.NI/$shares)
    [decimal]$sales = 0d; [decimal]$income = 0d
    foreach($case in 'A','B','C','D'){
        $op = $operating[$case+$year]
        $sales += $op.Revenue*$p[$case]; $income += $op.NI*$p[$case]
        '{0}|{1}|{2:N4}|{3:N4}|{4:N5}' -f $year,$case,$op.Revenue,$op.NI,($op.NI/$shares)
    }
    '{0}|WeightedContribution|{1:N4}|{2:N4}|{3:N5}' -f $year,$sales,$income,($income/$shares)
    '{0}|WeightedConditional|{1:N4}|{2:N4}|{3:N5}' -f $year,($sales/0.85d),($income/0.85d),($income/(0.85d*$shares))
}
'Period|Outcome|StreetLessModel|Scale|CombinedUnexplained'
for($y=1;$y -le 2;$y++){
    foreach($case in 'A','C','D'){
        $op=$operating[$case+$y]; $street=$consensus[$y]
        $gap = $street.NI-$op.NI
        $scale = ($street.Revenue-$op.Revenue)*$op.NI/$op.Revenue
        '{0}|{1}|{2:N4}|{3:N4}|{4:N4}' -f $y,$case,$gap,$scale,($gap-$scale)
    }
}

$final = @'
[
  {"name": "Portfolio Renewal", "probability": 0.25, "fair_value": 33.34},
  {"name": "Launch Replacement", "probability": 0.10, "fair_value": 14.80},
  {"name": "Formulation Defense", "probability": 0.25, "fair_value": 12.45},
  {"name": "Off Patent", "probability": 0.25, "fair_value": 0.00},
  {"name": "Creditor Restructuring", "probability": 0.15, "fair_value": 0.00}
]
'@
$parsed = ConvertFrom-Json -InputObject $final
$ids = @('A','B','C','D','E')
$names = @('Portfolio Renewal','Launch Replacement','Formulation Defense','Off Patent','Creditor Restructuring')
[decimal]$probability = 0d; [decimal]$fairValue = 0d
if($parsed.Count -ne $ids.Count){throw 'Outcome count changed'}
for($i=0;$i -lt $ids.Count;$i++){
    $row=$parsed[$i]; $keys=@($row.PSObject.Properties.Name)
    if(($keys -join '|') -ne 'name|probability|fair_value' -or $row.name -cne $names[$i]){throw 'Outcome JSON schema'}
    [decimal]$chance=$row.probability; [decimal]$price=$row.fair_value
    if($chance -lt 0d -or ($chance -ge 0.10d -and $chance%0.05d -ne 0d) -or $chance%0.01d -ne 0d){throw 'Probability steps'}
    if($price -ne [decimal]::Round($rebuildValues[$ids[$i]],2)){throw 'Outcome value copying error'}
    $probability+=$chance; $fairValue+=$chance*$price
}
if($probability -ne 1d -or [decimal]::Round($fairValue,2) -ne 12.93d){throw 'Weighted outcome check'}
'Validated JSON and printed outcome weighting {0:N4} -> {1:N2}' -f $fairValue,[decimal]::Round($fairValue,2)
$final
