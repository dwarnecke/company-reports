$ErrorActionPreference='Stop'
$rows=Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$prior=Import-Csv (Join-Path $PSScriptRoot '02-model-revised-schedules.csv')
$values=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') | Where-Object ID -ne F
$fmt=[Globalization.CultureInfo]::InvariantCulture
function Format-N([decimal]$x,[string]$f='0.00'){return $x.ToString($f,$fmt)}
$header='| ID / P | Sales | EBIT | DD&A | Net capex | WC use | Common income | Borrowing | Owner CF | Net PP&E | Net WC | Debt | Common equity | Invested capital |'
$lines=@($header,'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach($z in $rows){
    $display=@(foreach($col in 'Revenue','EBIT','DA','Capex','WCInvestment','NetIncome','Borrow','OwnerCF','PPE','NWC','Debt','Equity','InvestedCapital'){Format-N ([decimal]$z.$col)})
    $lines+="| $($z.ID) $($z.P) | "+($display -join ' | ')+' |'
}
$lines+=''; $lines+='| ID | NOPAT | Net investment | Interest | Common income | Owner CF | Terminal value | PV of terminal | PV of annual owner CF |'
$lines+='|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach($z in $values){
    $display=@(foreach($col in 'TerminalNOPAT','TerminalInvestment','TerminalInterest','TerminalNetIncome','TerminalCF','TerminalValue','PVTerminal','PV'){Format-N ([decimal]$z.$col)})
    $lines+="| $($z.ID) | "+($display -join ' | ')+' |'
}
$lines | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-tables.md')
$target=@{A=@(357,385);B=@(415,473);C=@(298,253);D=@(349,374);E=@(349,372)}
$sizing=foreach($id in 'A','B','C','D','E'){
    $year5=$rows | Where-Object { $_.ID -eq $id -and $_.P -eq '5'}
    $year7=$rows | Where-Object { $_.ID -eq $id -and $_.P -eq '7'}
    $year10=$rows | Where-Object { $_.ID -eq $id -and $_.P -eq '10'}
    $r5=[decimal]$year5.Revenue; $r10=[decimal]$year10.Revenue
    $e5=[decimal]$year5.EBIT; $e10=[decimal]$year10.EBIT
    [pscustomobject][ordered]@{ID=$id; R5=(Format-N $r5); Gap5=(Format-N (100*($r5/$target[$id][0]-1)));
        R10=(Format-N $r10); Gap10=(Format-N (100*($r10/$target[$id][1]-1)));
        OpMargin7=(Format-N (100*[decimal]$year7.Margin)); OpMargin10=(Format-N (100*[decimal]$year10.Margin));
        EBIT5=(Format-N $e5); EBIT10=(Format-N $e10); Incremental=(Format-N (100*($e10-$e5)/($r10-$r5)));
        ProductEBIT=(Format-N ([decimal]$year10.FuelEBIT+[decimal]$year10.ChemEBIT));
        FuelEBIT=(Format-N ([decimal]$year10.FuelEBIT)); ChemEBIT=(Format-N ([decimal]$year10.ChemEBIT));
        CapexMargin=(Format-N (100*[decimal]$year10.Capex/$r10)); DAMargin=(Format-N (100*[decimal]$year10.DA/$r10));
        NetInvestment=(Format-N ([decimal]$year10.NetInvestment));
        RatioWC=(Format-N (100*[decimal]$year10.NWC/$r10))}
}
$sizing | Format-Table -AutoSize
$rows | Where-Object {$_.ID-eq 'C'-and $_.P-eq '2'} | Select-Object ID,P,OwnerCF,NetIncome


