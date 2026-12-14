$ErrorActionPreference='Stop'
$source = Join-Path $PSScriptRoot '02-model-annual-schedules.csv'
$rows = Import-Csv -LiteralPath $source
if ($rows.Count -ne 30) { throw 'Expected 30 annual schedules.' }
$blocks = [ordered]@{
    Revenue=@('ID','P','Equip','CAD','EDS','Implants','Aligners','Well','Revenue','Growth')
    Operating=@('ID','P','Product','Selling','Admin','Research','Corporate','Transition','Amort','EBIT','Margin','Interest','Tax','NetIncome')
    Owner=@('ID','P','NetIncome','DA','Capex','WCI','Other','Borrowing','OCF','PV')
    Balance=@('ID','P','Cash','NWC','PPE','Identifiable','Goodwill','OtherNet','OpCapital','Debt','Equity','BalanceCheck')
}
$headers = @{
    P='Period'; Equip='Equipment'; CAD='CAD/CAM'; Well='Wellspect'; Other='Other reinv.'
    Admin='G&A'; Research='R&D'; Transition='Transition'; Amort='Legacy amort.'
    NetIncome='NI common'; WCI='ΔWC'; OCF='Owner CF'; PV='PV'; DA='D&A'
    PPE='PP&E'; OtherNet='Other op. net'; OpCapital='Op. capital'; BalanceCheck='Check'
}
$body = foreach ($block in $blocks.Keys) {
    $fields = $blocks[$block]
    "### $block"
    ''
    '| ' + (($fields | ForEach-Object { if ($headers.ContainsKey($_)) { $headers[$_] } else { $_ } }) -join ' | ') + ' |'
    '| ' + (('---','---:' + (1..($fields.Count-2) | ForEach-Object { '---:' })) -join ' | ') + ' |'
    foreach ($row in $rows) {
        $values = foreach ($field in $fields) {
            if ($field -in 'ID','P') { $row.$field }
            elseif ($field -in 'Growth','Margin') { '{0:P1}' -f [decimal]$row.$field }
            else { '{0:N0}' -f [decimal]$row.$field }
        }
        '| ' + ($values -join ' | ') + ' |'
    }
    ''
}
$body | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$body
'Basic crosschecks'
foreach ($id in 'A','B','C') {
    $caseRows = @($rows | Where-Object ID -eq $id)
    $p2=$caseRows[1]
    $p3=$caseRows[2]
    $p5=$caseRows[4]
    $p10=$caseRows[9]
    $dentalFall=([decimal]$p3.Revenue-[decimal]$p3.Well)/([decimal]$p2.Revenue-[decimal]$p2.Well)-1d
    $p1Revenue=[decimal]$caseRows[0].Revenue
    $p10Capex=[decimal]$p10.Capex/[decimal]$p10.Revenue
    $p10Depr=[decimal]$p10.DA/[decimal]$p10.Revenue
    $p10NWC=[decimal]$p10.NWC/[decimal]$p10.Revenue
    $check = $caseRows | Where-Object {[decimal]$_.BalanceCheck -gt 0.00000001d -or [decimal]$_.BalanceCheck -lt -0.00000001d}
    if ($check) {throw 'Balance check failed.'}
    '{0}: P1 sales {1:N2}, P3 dental decline {2:P2}, 5/10 sales {3:N2}/{4:N2}, P10 cap/depr/NWC {5:P2}/{6:P2}/{7:P2}, P3 leverage {8:N2}/{9:N2}, P10 leverage {10:N2}/{11:N2}' -f $id,$p1Revenue,$dentalFall,
     [decimal]$p5.Revenue,[decimal]$p10.Revenue,$p10Capex,$p10Depr,$p10NWC,
     [decimal]$p3.DebtEbitda,[decimal]$p3.SeniorEbitda,[decimal]$p10.DebtEbitda,[decimal]$p10.SeniorEbitda
}
