$ErrorActionPreference = 'Stop'
# Filed FY26, nine months FY27, and nine months FY26. USD millions.
$historical = [ordered]@{
    Revenue = [decimal[]]@(3195.311,2764.347,2359.360)
    EBIT = [decimal[]]@(916.369,850.254,670.493)
    NetIncome = [decimal[]]@(908.906,838.874,664.702)
    DA = [decimal[]]@(37.972,33.580,29.654)
    Capex = [decimal[]]@(29.131,14.015,22.102)
    SBC = [decimal[]]@(472.703,384.913,354.444)
    CFO = [decimal[]]@(1415.225,1602.565,1308.378)
}
$targets = [ordered]@{A=@(6500,10000);B=@(5600,8100);C=@(7700,14200);D=@(4600,5000)}
foreach ($line in $historical.Keys) {
    $history = $historical[$line]
    '{0}: TTM {1:F3}' -f $line,($history[0]+$history[1]-$history[2])
}
foreach ($id in $targets.Keys) {
    $annual = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-check.csv"))
    $p5 = [decimal]$annual[4].Revenue / [decimal]$targets[$id][0] - 1
    $p10 = [decimal]$annual[9].Revenue / [decimal]$targets[$id][1] - 1
    if ([math]::Abs($p5) -gt [decimal]0.25 -or [math]::Abs($p10) -gt [decimal]0.25) { throw 'Research size exception' }
    $base = $annual[0]
    $next = $annual[1]
    $last = $annual[-1]
    $earlyIncremental = ([decimal]$next.EBIT-[decimal]$base.EBIT)/([decimal]$next.Revenue-[decimal]$base.Revenue)
    '0: P5 {1:P2}, P10 {2:P2}, P2 incremental EBIT {3:P2}, final explicit net investment {4:F2}' -f $id,$p5,$p10,$earlyIncremental,
        ([decimal]$last.Capex-[decimal]$last.DA+[decimal]$last.WC+[decimal]$last.Other)
}
foreach($pair in @(@('FY25',691.435,5,2746.619,429.334,0,2363.673),@('FY26',916.369,30.627,3195.311,691.435,5,2746.619))) {
    '{0}: incremental normalized EBIT {1:P2}' -f $pair[0],(([decimal]$pair[1]+[decimal]$pair[2]-[decimal]$pair[4]-[decimal]$pair[5])/([decimal]$pair[3]-[decimal]$pair[6]))
}


