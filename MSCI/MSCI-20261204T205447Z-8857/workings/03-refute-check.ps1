$ErrorActionPreference = 'Stop'
$printed = '[{"name":"Benchmark Compounding","probability":0.65,"fair_value":431.33},{"name":"Portfolio Standard","probability":0.15,"fair_value":593.87},{"name":"Benchmark Substitution","probability":0.10,"fair_value":256.40},{"name":"Workflow Unbundling","probability":0.08,"fair_value":352.90},{"name":"Debt Restructuring","probability":0.02,"fair_value":0.00}]'
$generated = Get-Content -Raw '03-refute-validated-outcomes.json' | ConvertFrom-Json
$display = $printed | ConvertFrom-Json
if($display.Count -ne 5 -or $generated.Count -ne 5){throw 'Invalid count'}
$probability=[decimal]0
$weighted=[decimal]0
for($i=0;$i -lt 5;$i++){
    $row=$display[$i]
    $reference=$generated[$i]
    if(($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -cne $reference.name -or [decimal]$row.probability -ne [decimal]$reference.probability -or [decimal]$row.fair_value -ne [decimal]$reference.fair_value){throw 'Schema or value mismatch'}
    $p=[decimal]$row.probability
    if($p % [decimal]0.01 -ne 0 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0)){throw 'Probability increment'}
    $probability+=$p
    $weighted+=$p*[decimal]$row.fair_value
}
if([math]::Abs($probability-1) -gt [decimal]0.000000001 -or [math]::Round($weighted,2) -ne [decimal]423.32){throw 'Totals mismatch'}
foreach($id in 'A','B','C','D'){
    $schedule=@(Import-Csv "03-refute-$id-schedule.csv")
    if($schedule.Count -ne 10){throw 'Period count'}
    foreach($row in $schedule){
        $revenue=[decimal]$row.Index+[decimal]$row.Analytics+[decimal]$row.Sustainability+[decimal]$row.Private
        $income=[decimal]$row.Ebit-[decimal]$row.Interest-[decimal]$row.Tax
        $owner=$income+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WCInv-[decimal]$row.Deal+[decimal]$row.Credit+[decimal]$row.NetBorrow
        $claims=[decimal]$row.OpLiabilities+[decimal]$row.Debt+[decimal]$row.Equity
        $tol=[decimal]0.0000001
        if([math]::Abs($revenue-[decimal]$row.Revenue) -gt $tol -or [math]::Abs($income-[decimal]$row.NI) -gt $tol -or [math]::Abs($owner-[decimal]$row.Owner) -gt $tol -or [math]::Abs($claims-[decimal]$row.Assets) -gt $tol){throw "Identity error in $id P$($row.P)"}
    }
}
'Probabilities {0:F2}, weighted from display {1:F4}, rounded {1:F2}. Checked five JSON rows and forty schedule rows.' -f $probability,$weighted

