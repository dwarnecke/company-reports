$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$years = @(
    @{Year=2024; Revenue=748.024d; Equity=824.550d; Cash=785.791d; Investments=190.146d;
        DTA=.675d; TaxAR=.027d; TaxAP=6.591d; DTL=.291d; EBIT=62.595d; RD=235.298d}
    @{Year=2025; Revenue=1037.589d; Equity=1347.006d; Cash=1036.389d; Investments=239.176d;
        DTA=227.339d; TaxAR=14.067d; TaxAP=1.257d; DTL=.249d; EBIT=135.570d; RD=306.323d}
)
$rd2023 = 194.352d
$cashRate = .05d
$lifetime = 3d
$rd2025 = $years[1].RD
$rd2024 = $years[0].RD

if ((12d - 12d / 3d) / 20d -ne .4d) { throw 'Known return calculation failed.' }
$rows = foreach ($year in $years) {
    $netTaxAsset = $year.DTA + $year.TaxAR - $year.TaxAP - $year.DTL
    $gaapIC = $year.Equity - ($year.Cash + $year.Investments - $cashRate * $year.Revenue) - $netTaxAsset
    $rdStock = $rd2024 + 2d * $rd2023 / $lifetime + $rAndD2022 / $lifetime
    if ($year.Year -eq 2025) { $rdStock = $rd2025 + 2d * $rd2024 / $lifetime + $rd2023 / $lifetime }
    [pscustomobject]@{ Year=$year.Year; GAAPOperatingIC=$gaapIC; RDAsset=$rdStock; EconomicIC=$gaapIC + $rdStock }
}
$averageGAAP = ($rows[0].GAAPOperatingIC + $rows[1].GAAPOperatingIC) / 2d
$averageEconomic = ($rows[0].EconomicIC + $rows[1].EconomicIC) / 2d
$normalNOPAT = $years[1].EBIT * (1d - $historicalTaxRate)
$rdAmort = ($rd2024 + $rd2023 + $rAndD2022) / $lifetime
$adjustedNOPAT = ($years[1].EBIT + $rd2025 - $rdAmort) * (1d - $historicalTaxRate)
$rows | Format-Table -AutoSize
[pscustomobject]@{
    AVG_GAAP_IC=$averageGAAP; NOPAT=$normalNOPAT; GAAP_ROIC=$normalNOPAT / $averageGAAP
    AVG_Economic_IC=$averageEconomic; Adjusted_NOPAT=$adjustedNOPAT; Adjusted_ROIC=$adjustedNOPAT / $averageEconomic
} | Format-List
