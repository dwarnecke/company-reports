$ErrorActionPreference = 'Stop'
$layout = @(
    @{Title='Revenue'; Headers=@('P','Home internet','Mobile service','Video/voice','SMB','Enterprise','Ads/devices/other','Revenue');
        Fields=@('Period','Internet','Mobile','Video+Voice','Small','Enterprise','Advertising+Devices+OtherRevenue','Revenue')},
    @{Title='Annual income and owner cash'; Headers=@('P','EBIT','Margin','Interest','Tax expense','Cash tax','Common NI','D&A','Capex','Change WC','Other inv.','Net borrowing','Owner CF');
        Fields=@('Period','EBIT','Margin','Interest','BookTax','CashTax','CommonNI','DA','Capex','DeltaWC','OtherInv','NewBorrow','OwnerCF')},
    @{Title='Operating balance sheet'; Headers=@('P','Net PPE','Customer assets','Net WC','Other net op. less DTL','Net op. capital','Financial debt','Other financing and prefs','Common book');
        Fields=@('Period','PPE','Intang','OperatingWC','OtherNetOp-DeferredTaxLiability','InvestedCapital','Debt','OtherFinancing+Preferred','CommonBook')}
)
$lines = New-Object System.Collections.Generic.List[string]
foreach ($id in 'A','B','C') {
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv"))
    if ($rows.Count -ne 10) { throw "Expected ten rows: $id" }
    $lines.Add("## $id")
    $lines.Add('')
    foreach ($table in $layout) {
        $lines.Add("### $($table.Title)")
        $lines.Add('')
        $lines.Add('| '+($table.Headers -join ' | ')+' |')
        $lines.Add('|---|'+((':---:|' * ($table.Headers.Count-1))))
        foreach ($row in $rows) {
            $values = foreach ($field in $table.Fields) {
                if ($field -eq 'Period') { $row.Period; continue }
                if ($field -eq 'Margin') { '{0:P1}' -f [decimal]$row.Margin; continue }
                $number = [decimal]0
                $sign = [decimal]1
                foreach ($fieldPart in [regex]::Split($field,'([+\-])')) {
                    if ($fieldPart -eq '-') { $sign = [decimal]-1; continue }
                    if ($fieldPart -eq '+') { $sign = [decimal]1; continue }
                    if ($null -eq $row.$fieldPart) { throw "Missing field $fieldPart" }
                    $number += $sign*[decimal]$row.$fieldPart
                }
                '{0:N2}' -f $number
            }
            $lines.Add('| '+($values -join ' | ')+' |')
        }
        $lines.Add('')
    }
}
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
$lines
