$ErrorActionPreference = 'Stop'
$ordinaryReturn = [decimal]0.097
$blendedReturn = [decimal]0.14
$softwarePeerReturn = [decimal]8.706*[decimal]0.79/(([decimal]6.210+[decimal]11.623+[decimal]5.628+[decimal]14.105)/2)
$requiredShare = (1/$ordinaryReturn-1/$blendedReturn)/(1/$ordinaryReturn-1/$softwarePeerReturn)
'Protected NOPAT share needed at benchmark: {0:P2}; peer proxy: {1:P2}' -f $requiredShare,$softwarePeerReturn

foreach ($id in 'A','B','C','D') {
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
    if ($rows.Count -ne 10) { throw "Schedule length in $id" }
    foreach ($row in $rows) {
        if ([math]::Abs([decimal]$row.IC-[decimal]$row.Debt-[decimal]$row.Equity) -gt [decimal]0.000000001) { throw "Balance in $id" }
    }
    if ($id -eq 'D') { continue }
    # Allocate visible direct costs, variable corporate costs and shared fixed
    # costs to exposed software revenues. Include native database only in A.
    $last = $rows[-1]
    $protectedSales = [decimal]$last.SaaS+[decimal]$last.Support
    $protectedEbit = [decimal]$last.SaaS*[decimal]0.597+[decimal]$last.Support*[decimal]0.707
    if ($id -eq 'A') {
        $database = [decimal]$last.EnterpriseDb
        $protectedSales += $database
        $allocatedOciCost = ([decimal]$last.DeliveryCost+[decimal]$last.Rent+[decimal]$last.DA)/[decimal]$last.OCI
        $protectedEbit += $database*(1-[decimal]0.088-$allocatedOciCost)
    }
    $fixed = if ($id -eq 'C') { [decimal]10.65 } else { [decimal]11.20 }
    $protectedEbit -= $fixed*$protectedSales/[decimal]$last.Sales
    'Case {0} protected P10 EBIT {1:N2}B; share {2:P1}' -f $id,$protectedEbit,($protectedEbit/[decimal]$last.Ebit)
}
