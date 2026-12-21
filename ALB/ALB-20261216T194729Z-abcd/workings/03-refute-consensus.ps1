# Consensus inputs are diagnostic only. No input here is read by the valuation.
# MarketScreener ALB finances, December fiscal columns and projected quarterly income statement.
[decimal]$q4_26_sales = 1355d
[decimal]$q4_26_common = 89.1d
[decimal]$fy27sales = 5556d
[decimal]$fy27common = 686d
[decimal]$q4_27_sales = 1519d
[decimal]$fy28sales = 5916d
[decimal]$fy28common = 1106d
[decimal]$shares = 137.815613451d
[decimal]$stub = 15d/92d
[decimal]$newYear27 = 350d/365d
[decimal]$newYear28 = 351d/366d
[decimal]$priorYear27 = 15d/365d
[decimal]$q4_27_common_stub = $fy27common*$priorYear27
$benchmark = @(
    @{Revenue=$q4_26_sales*$stub+$fy27sales-$q4_27_sales*$stub; Income=$q4_26_common*$stub+$fy27common*$newYear27},
    @{Revenue=$q4_27_sales*$stub+$fy28sales*$newYear28; Income=$q4_27_common_stub+$fy28common*$newYear28}
)
$annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$weights = @{}
Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') | ForEach-Object {$weights[$_.ID]=[decimal]$_.Weight}
$comparison=foreach($period in 1..2) {
    $years=$annual | Where-Object {[int]$_.P -eq $period}
    $main=$years | Where-Object ID -eq 'A1'
    [decimal]$weightedRevenue=0
    [decimal]$weightedIncome=0
    foreach($year in $years) {
        $weightedRevenue+=[decimal]$year.Sales*$weights[$year.ID]
        $weightedIncome+=[decimal]$year.Common*$weights[$year.ID]
    }
    $target=$benchmark[$period-1]
    [decimal]$gap=$target.Income-[decimal]$main.Common
    [decimal]$scale=($target.Revenue-[decimal]$main.Sales)*([decimal]$main.Common/[decimal]$main.Sales)
    $caseRows=@(
        @{Name='MarketScreener consensus rebased';Sales=$target.Revenue;Income=$target.Income},
        @{Name='Corrected probability-weighted model';Sales=$weightedRevenue;Income=$weightedIncome},
        @{Name='Corrected A1';Sales=[decimal]$main.Sales;Income=[decimal]$main.Common}
    )
    foreach($line in $caseRows) {
        [pscustomobject]@{Period=$period;Series=$line.Name;Revenue=[math]::Round($line.Sales,2);NetIncome=[math]::Round($line.Income,2)
            EPS=[math]::Round($line.Income/$shares,2); Gap=[math]::Round($gap,2); Scale=[math]::Round($scale,2)
            BasisPlusMargin=[math]::Round($gap,2)-[math]::Round($scale,2)}
    }
}
$comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$comparison | Format-Table -AutoSize

