
$ErrorActionPreference = 'Stop'
$all = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$start = [datetime]'2027-12-16'
$end = [datetime]'2028-12-16'
$fy28 = [datetime]'2028-06-30'
$knownFiscalSlice = [decimal]($fy28-$start).Days/($end-$start).Days
$covered = ([decimal]2/3)*$knownFiscalSlice
$grossFloor = [decimal]'.80'
if ([decimal]2/(1-$grossFloor) -ne 10) { throw 'Known gross-floor check failed' }
foreach ($case in $all | Where-Object { $_.Year -eq '2' }) {
    $variable = [decimal]$case.DCCost+[decimal]$case.EdgeCost
    $cashProduction = $variable+[decimal]$case.ConsumerCost
    $sharedCost = [decimal]$case.Fixed+[decimal]$case.Dep
    $loaded = $variable+$sharedCost*$variable/$cashProduction
    $protected = $loaded*$covered/(1-$grossFloor)
    $cashFloor = $protected+$variable*(1-$covered)+[decimal]$case.Consumer
    [pscustomobject]@{ID=$case.ID; Period2Revenue=[decimal]$case.Revenue; Period2FY28Share=$knownFiscalSlice;
        CoveredFractionProxy=$covered; LoadedNandCost=$loaded; ProtectedRevenueProxy=$protected;
        BlendedCashFloorProxy=$cashFloor; ResidualAboveProxy=[decimal]$case.Revenue-$cashFloor}
}

