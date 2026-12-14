param([switch]$ExportTables)
$ErrorActionPreference = 'Stop'

# MarketScreener, December 11, 2026. USD millions by fiscal quarter and year.
# https://www.marketscreener.com/quote/stock/DECKERS-OUTDOOR-CORPORATI-16402770/finances/#projected-income-statement
$sales27 = [decimal[]]@(2008,1192) # Q3, Q4
$net27 = [decimal[]]@(480.4,135)
$ebit27 = [decimal[]]@(608.3,159.3)
$pretax27 = [decimal[]]@(621.5,177)
$sales28 = [decimal[]]@(1076,1557,2104,1257)
$net28 = [decimal[]]@(129.7,281.8,466.1,136.4)
$ebit28 = [decimal[]]@(155.4,353,593.1,162.3)
$pretax28 = [decimal[]]@(169.8,364.2,605.5,175.1)
$earlySales29 = [decimal[]]@(1208,1706) # Q1, Q2
$sales29 = [decimal]6420
$net29 = [decimal]1094
$ebit29 = [decimal]1365
$pretax29 = [decimal]1406

# Deckers September 2026 10-Q, Note 7. Received by October 8, before time zero.
$refund = [decimal]87.9-[decimal]46
$refundInterest = [decimal]4.7-[decimal]3
$taxRate = [decimal]0.23
$shares = [decimal]133.735987
$weights = @{A=[decimal]0.40;B=[decimal]0.20;C=[decimal]0.20;D=[decimal]0.15;E=[decimal]0.05}

$head = [decimal]72/[decimal]92
$tail = 1-$head
$refundAfterTax = ($refund+$refundInterest)*(1-$taxRate)
$nonOp28 = [decimal[]]@(0,0,0,0)
for ($i=0; $i -lt 4; $i++) { $nonOp28[$i]=$pretax28[$i]-$ebit28[$i] }

function Get-FiscalHead([decimal[]]$quarter) {
    $quarter[0]+$quarter[1]+$head*$quarter[2]
}

function Get-FiscalTail([decimal[]]$quarter) {
    $tail*$quarter[2]+$quarter[3]
}

function Get-FiscalTotal([decimal[]]$quarter) {
    $quarter[0]+$quarter[1]+$quarter[2]+$quarter[3]
}

$estimatedSales29Q3 = ($sales29-$earlySales29[0]-$earlySales29[1])*$sales28[2]/($sales28[2]+$sales28[3])
$consensus = [ordered]@{
    '1' = [pscustomobject]@{
        Sales = $tail*$sales27[0]+$sales27[1]+(Get-FiscalHead $sales28)
        NI = $tail*($net27[0]-$refundAfterTax)+$net27[1]+(Get-FiscalHead $net28)
        NonOp = $tail*($pretax27[0]-$ebit27[0]-$refundInterest)+$pretax27[1]-$ebit27[1]+(Get-FiscalHead $nonOp28)
    }
    '2' = [pscustomobject]@{
        Sales = (Get-FiscalTail $sales28)+$earlySales29[0]+$earlySales29[1]+$head*$estimatedSales29Q3
        NI = (Get-FiscalTail $net28)+$net29*(Get-FiscalHead $net28)/(Get-FiscalTotal $net28)
        NonOp = (Get-FiscalTail $nonOp28)+($pretax29-$ebit29)*(Get-FiscalHead $nonOp28)/(Get-FiscalTotal $nonOp28)
    }
}

$forecast = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-revised-schedules.csv')
$gapRows=@()
$seriesRows=@()
foreach ($p in $consensus.Keys) {
    $modeled = @($forecast | Where-Object Period -eq $p)
    if ($modeled.Count -ne 5) { throw "Expected five outcomes in period $p." }
    $core = $modeled | Where-Object ID -eq 'A'
    $sumSales = [decimal]0
    $sumNI = [decimal]0
    foreach ($case in $modeled) {
        $sumSales += $weights[$case.ID]*[decimal]$case.Revenue
        $sumNI += $weights[$case.ID]*[decimal]$case.NI
    }
    $published = $consensus[$p]
    $seriesRows += [pscustomobject]@{Period=$p; Series='Rebased consensus'; Revenue=$published.Sales; NI=$published.NI; EPS=$published.NI/$shares}
    $seriesRows += [pscustomobject]@{Period=$p; Series='Probability-weighted model'; Revenue=$sumSales; NI=$sumNI; EPS=$sumNI/$shares}
    $seriesRows += [pscustomobject]@{Period=$p; Series='A Core franchises'; Revenue=[decimal]$core.Revenue; NI=[decimal]$core.NI; EPS=[decimal]$core.NI/$shares}

    $delta = $published.NI-[decimal]$core.NI
    $coreNonOp = -[decimal]$core.FacilityFee
    $basis = ($published.NonOp-$coreNonOp)*(1-$taxRate)
    $scale = ($published.Sales-[decimal]$core.Revenue)*([decimal]$core.NI/[decimal]$core.Revenue)
    $margin = $delta-$basis-$scale
    if ([math]::Abs([decimal]($basis+$scale+$margin-$delta)) -gt [decimal]0.00000001) { throw "Gap failed to sum for period $p." }
    $gapRows += [pscustomobject]@{Period=$p; Gap=$delta; Basis=$basis; Scale=$scale; Margin=$margin; VendorNonOp=$published.NonOp; ModelNonOp=$coreNonOp}
}

'October refund and refund interest excluded before stub allocation: {0:F4} after tax. Potential uniform-allocation leakage: {1:F4}.' -f $refundAfterTax,($refundAfterTax*$tail)
'FY29 reconstructed Q3 revenue: {0:F5}; FY29 NI and net non-operating head fractions: {1:P5} and {2:P5}.' -f $estimatedSales29Q3,((Get-FiscalHead $net28)/(Get-FiscalTotal $net28)),((Get-FiscalHead $nonOp28)/(Get-FiscalTotal $nonOp28))
foreach ($row in $seriesRows) {
    '| {0} | {1} | {2:F2} | {3:F2} | {4:F2} |' -f $row.Period,$row.Series,$row.Revenue,$row.NI,$row.EPS
}
foreach ($row in $gapRows) {
    '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} |' -f $row.Period,$row.Gap,$row.Basis,$row.Scale,$row.Margin
    'P{0} consensus and A pretax net non-operating: {1:F4}, {2:F4}.' -f $row.Period,$row.VendorNonOp,$row.ModelNonOp
}
if ($ExportTables) {
    $seriesRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8
    $gapRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -NoTypeInformation -Encoding UTF8
}
