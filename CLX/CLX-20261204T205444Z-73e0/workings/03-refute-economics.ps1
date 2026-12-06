$ErrorActionPreference = 'Stop'

# Research's stated sizes in USD millions and the filed trailing bridge.
$sizes = @{
    A = @(8560, 9790); B = @(9160, 11260); C = @(7780, 8620)
    D = @(8110, 9050); E = @(7040, 7430)
}
$fy26 = [decimal[]]@(6720, 587)
$sep25 = [decimal[]]@(1429, 80)
$sep26 = [decimal[]]@(1905, 170)

$corrected = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$unchangedCostLines = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$economics = foreach ($id in @('A','B','C','D','E')) {
    $series = @($corrected | Where-Object ID -eq $id)
    $initial = $series[0]
    $middle = $series[4]
    $last = $series[9]
    $costs = $unchangedCostLines | Where-Object { $_.ID -eq $id -and [int]$_.Year -eq 10 }
    [pscustomobject]@{
        ID = $id
        P5Deviation = [decimal]$middle.Sales / [decimal]$sizes[$id][0] - 1
        P10Deviation = [decimal]$last.Sales / [decimal]$sizes[$id][1] - 1
        P5EBITPerDeltaSales = ([decimal]$middle.EBIT - [decimal]$initial.EBIT) / ([decimal]$middle.Sales - [decimal]$initial.Sales)
        P10EBITPerDeltaSales = ([decimal]$last.EBIT - [decimal]$middle.EBIT) / ([decimal]$last.Sales - [decimal]$middle.Sales)
        P5InterestCoverage = ([decimal]$middle.EBIT + [decimal]$middle.DA) / [decimal]$middle.Interest
        P10GrossMargin = [decimal]$costs.GrossRate
        P10AdvertisingAndRD = ([decimal]$costs.Advertising + [decimal]$costs.RD) / [decimal]$last.Sales
        P10CapexRatio = [decimal]$last.Capex / [decimal]$last.Sales
        P10DARatio = [decimal]$last.DA / [decimal]$last.Sales
        P10WCRatio = [decimal]$last.TradeWC / [decimal]$last.Sales
    }
}
$economics | ConvertTo-Json
'Latest TTM revenue: ' + ($fy26[0] - $sep25[0] + $sep26[0])
'Latest TTM common income: ' + ($fy26[1] - $sep25[1] + $sep26[1])
