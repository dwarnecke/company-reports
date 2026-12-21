param([hashtable]$BaseOverrides = @{}, [string]$OutputTag = 'initial')
$ErrorActionPreference = 'Stop'

$Ranges = @(
    @{Input='OperatingExpenseShift'; Low=-0.025; High=0.035},
    @{Input='PriceShift'; Low=-0.015; High=0.0125},
    @{Input='CommercialGrowthShift'; Low=-0.020; High=0.0225},
    @{Input='Growth'; Low=0.020; High=0.038},
    @{Input='FulfilmentShift'; Low=-0.010; High=0.026},
    @{Input='TerminalReturnScale'; Low=0.50; High=1.30},
    @{Input='DeferredRatioShift'; Low=-0.04; High=0.025},
    @{Input='TaxShift'; Low=-0.015; High=0.020},
    @{Input='CapexShift'; Low=-0.0035; High=0.006},
    @{Input='DepreciationShift'; Low=-0.0015; High=0.0015},
    @{Input='RightsShift'; Low=-0.0010; High=0.0027},
    @{Input='MaturityScale'; Low=0.60; High=1.15},
    @{Input='Cycle'; Low=0.823; High=0.912},
    @{Input='MinCash'; Low=0.85; High=2.20},
    @{Input='Shares'; Low=0.383; High=0.388},
    @{Input='InterestShift'; Low=-0.0075; High=0.0125},
    @{Input='SbcShift'; Low=-0.010; High=0.012},
    @{Input='CycleMarginReserve'; Low=0.002; High=0.008},
    @{Input='DefaultSale'; Low=4.0; High=9.0},
    @{Input='DefaultPeriod'; Low=5; High=10}
)
if ($OutputTag -notmatch '^[a-z0-9-]+$') { throw 'Invalid output tag.' }
$Dcf = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$Rows = foreach ($Range in $Ranges) {
    $LowInputs = $BaseOverrides.Clone()
    $HighInputs = $BaseOverrides.Clone()
    $LowInputs[$Range.Input] = [decimal]$Range.Low
    $HighInputs[$Range.Input] = [decimal]$Range.High
    $Low = (& $Dcf -Overrides $LowInputs -SkipSensitivity).Weighted
    $High = (& $Dcf -Overrides $HighInputs -SkipSensitivity).Weighted
    [pscustomobject]@{Input=$Range.Input; LowInput=[decimal]$Range.Low; HighInput=[decimal]$Range.High;
        LowValue=$Low; HighValue=$High; Spread=[math]::Abs($High-$Low)}
}
$Rows = $Rows | Sort-Object Spread -Descending
$Rows | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-$OutputTag-ranges.csv")
$Rows | Format-Table Input,LowInput,HighInput,@{n='LowValue';e={[decimal]::Round($_.LowValue,2)}},@{n='HighValue';e={[decimal]::Round($_.HighValue,2)}},@{n='Spread';e={[decimal]::Round($_.Spread,2)}}
