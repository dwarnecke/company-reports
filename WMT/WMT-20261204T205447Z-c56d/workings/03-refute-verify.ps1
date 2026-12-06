# Post-correction verification, historical reconciliation and report inputs.
$ErrorActionPreference='Stop'
$source=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-model-schedules.csv')
$check=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv')
$values=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$modelValues=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-model-outcomes.csv')
$earlier=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
[decimal]$n=7.939469898d
[decimal]$tolerance=.000000001d
if($source.Count -ne 40 -or $check.Count -ne 40 -or $values.Count -ne 5){throw 'Wrong number of rows'}
$mapping=[ordered]@{Revenue='Sales';US='US';Intl='International';Sam='Sam';EBIT='EBIT';NetIncome='NI';
    DA='DA';Capex='Capex';NWC='WC';WCInvestment='WCSpend';OtherInvestment='Other';Borrowing='Borrow';
    OwnerCF='Owner';PV='PV';DebtClosing='Debt';TotalAssets='Assets';SBC='SBC';Interest='Interest';
    MinorityIncome='MinorityIncome';Tax='Tax';Discount='Discount'}
[decimal]$max=0d
foreach($i in 0..39){
    $a=$source[$i]; $b=$check[$i]
    if($a.ID -ne $b.ID -or $a.P -ne $b.P){throw 'The schedules are misaligned'}
    foreach($v in $mapping.GetEnumerator()){
        [decimal]$err=[math]::Abs([decimal]$a.($v.Key)-[decimal]$b.($v.Value))
        if($err -gt $tolerance){throw "Fields differ in $($a.ID)/$($a.P)/$($v.Key) by $err"}
        $max=[math]::Max($err,$max)
    }
    [decimal]$balance=[decimal]$b.Assets-[decimal]$b.Liabilities-[decimal]$b.Equity
    if([math]::Abs($balance) -gt $tolerance){throw 'An annual balance sheet does not balance'}
}
$display=@()
$names=@{A='Store Network';B='Commerce Platform';C='Delivery Parity';D='Supplier Terms Reset';E='Liquidity Restructuring'}
[decimal]$printedWeighted=0d
[decimal]$basePrintedWeighted=0d
[decimal]$probTotal=0d
for($i=0;$i -lt 5;$i++){
    $a=$values[$i];$b=$modelValues[$i]
    foreach($v in @{Corrected='PerShare';Raw='Unfloored';Minus100='LowerRate';Plus100='HigherRate';NoBorrow='NoNewDebt';Hold='PreFade'}.GetEnumerator()){
        if([math]::Abs([decimal]$a.($v.Key)-[decimal]$b.($v.Value)) -gt $tolerance){throw "Value or sensitivity differs in $($a.ID)"}
    }
    [decimal]$p=$a.Probability
    [decimal]$displayed=[math]::Round([decimal]$a.Corrected,2,[MidpointRounding]::AwayFromZero)
    [decimal]$before=[math]::Round([decimal]$a.Original,2,[MidpointRounding]::AwayFromZero)
    if($p -ge .10d -and $p% .05d -ne 0d){throw 'Probability step error'}
    if($p -lt .10d -and $p % .01d -ne 0d){throw 'Probability step error'}
    $probTotal+=$p
    $printedWeighted+=$p*$displayed
    $basePrintedWeighted+=$p*$before
    $display+=[pscustomobject]@{name=$names[$a.ID];probability=$p;fair_value=$displayed}
}
if([math]::Abs($probTotal-1d) -gt $tolerance){throw 'Probabilities do not sum to one'}
# Same gross book funding basis as model's Walmart ratio, using Costco 10-K Notes 4 and 5.
[decimal]$costcoFY25IC=29.164d+5.788d+1.479d
[decimal]$costcoFY26IC=35.803d+6.162d+1.413d
[decimal]$costcoFY25NOPAT=10.383d*(1-.251d)
[decimal]$costcoFY26NOPAT=11.685d*(1-.247d)
[decimal]$costcoDeltaReturn=($costcoFY26NOPAT-$costcoFY25NOPAT)/($costcoFY26IC-$costcoFY25IC)
[decimal]$costcoROIC=$costcoFY26NOPAT/(($costcoFY25IC+$costcoFY26IC)/2)
# Figures re-entered from Walmart annual statements and latest quarterly statements (FY26 + FY27 YTD - FY26 YTD).
$historic=@{
    Revenue=713.163d+554.523d-522.507d
    EBIT=29.825d+24.646d-21.117d
    NetIncome=21.893d+16.641d-17.656d
    DA=14.203d+11.763d-10.462d
    Capex=26.642d+22.621d-18.627d
}
$printJsonLines=@(
    '['
    foreach($i in 0..4){
        $record=$display[$i]
        $sep=','
        if($i -eq 4){$sep=''}
        '  {"name": "'+$record.name+'", "probability": '+$record.probability.ToString('0.00',[cultureinfo]::InvariantCulture)+', "fair_value": '+$record.fair_value.ToString('0.00',[cultureinfo]::InvariantCulture)+'}'+$sep
    }
    ']'
)
$parsed=($printJsonLines -join [Environment]::NewLine)|ConvertFrom-Json
if($parsed.Count -ne 5){throw 'JSON shape is wrong'}
for($i=0;$i -lt 5;$i++){
    $x=$parsed[$i];$y=$display[$i]
    if(($x.psobject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $x.name -cne $y.name -or [decimal]$x.probability -ne $y.probability -or [decimal]$x.fair_value -ne $y.fair_value){throw 'JSON/table mismatch'}
}
$printJsonLines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json') -Encoding utf8
[pscustomobject]@{VerifiedRows=$source.Count;LargestIndependentDifference=$max;ProbabilitySum=$probTotal;
    WeightedFromPrinted=$printedWeighted;PreviousFromPrinted=$basePrintedWeighted;CostcoIncrementalGrossBookROIC=$costcoDeltaReturn;
    CostcoFY26GrossBookROIC=$costcoROIC;TtmRevenue=$historic.Revenue;TtmEBIT=$historic.EBIT;TtmNetIncome=$historic.NetIncome;
    TtmDA=$historic.DA;TtmCapex=$historic.Capex}
$source | Where-Object P -eq 1 | Select-Object ID,Revenue,USOperatingIncome,IntlOperatingIncome,SamOperatingIncome,CorpOperatingIncome,EBIT,Margin,Interest,Tax,MinorityIncome,NetIncome,DA,Capex,WCInvestment,OtherInvestment,Borrowing,OwnerCF,TotalAssets,CommonEquity

