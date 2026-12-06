$ErrorActionPreference = 'Stop'
# USD millions unless index or unit shipments are stated.
$ciscoSales = [decimal[]]@(22293,18915,18878)
$ciscoEBIT = [decimal[]]@(-2004,2919,4882)
$commOutput = [decimal[]]@(102395.029,51162.282)
$commRealProduction = [decimal[]]@(37.9005,22.4675)
$commUtilization = [decimal[]]@(92.1932,40.4479)
$ciscoCapex = [decimal[]]@(2271,2641,717)
$pcShipmentsMillions = [decimal[]]@(339.8,241.8)
$nvidiaSales = [decimal[]]@(26914,26974)
$nvidiaEBIT = [decimal[]]@(10041,4224)
$nvidiaGamingSales = [decimal[]]@(12462,9067,10447,11350,16042)
$nvidiaCapex = [decimal[]]@(976,1833)
$googleSales = [decimal[]]@(10604.917,90272)
function Get-Change([decimal]$start, [decimal]$end) { $end / $start - 1 }
if ((Get-Change 100 75) -ne [decimal]-0.25) { throw 'Change self-check failed' }
$ciscoMargins = @(0..2 | ForEach-Object { $ciscoEBIT[$_] / $ciscoSales[$_] })
$nvidiaMargins = @(0..1 | ForEach-Object { $nvidiaEBIT[$_] / $nvidiaSales[$_] })
[pscustomobject]@{
    TelecomOutputChange = Get-Change $commOutput[0] $commOutput[1]
    TelecomRealProductionChange = Get-Change $commRealProduction[0] $commRealProduction[1]
    TelecomUtilizationPointChange = $commUtilization[1] - $commUtilization[0]
    CiscoSalesChange = Get-Change $ciscoSales[0] $ciscoSales[2]
    CiscoCapexChangeFromItsPeak = Get-Change $ciscoCapex[1] $ciscoCapex[2]
    CiscoEBITMarginPeak = $ciscoMargins[0]
    CiscoEBITMarginTrough = $ciscoMargins[2]
    CiscoEBITMarginAveragePeakToTrough = ($ciscoMargins[0] + $ciscoMargins[1] + $ciscoMargins[2]) / [decimal]3
    PCShipmentsChange = Get-Change $pcShipmentsMillions[0] $pcShipmentsMillions[1]
    NvidiaGamingSalesChange = Get-Change $nvidiaGamingSales[0] $nvidiaGamingSales[1]
    NvidiaCapexChange = Get-Change $nvidiaCapex[0] $nvidiaCapex[1]
    NvidiaEBITMarginPeak = $nvidiaMargins[0]
    NvidiaEBITMarginTrough = $nvidiaMargins[1]
    NvidiaEBITMarginAveragePeakToTrough = ($nvidiaMargins[0] + $nvidiaMargins[1]) / [decimal]2
    GoogleDecadeSalesMultiple = $googleSales[1] / $googleSales[0]
} | Format-List
