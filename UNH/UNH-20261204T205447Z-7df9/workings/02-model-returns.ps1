$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Financing capital includes redeemable and nonredeemable NCI and debt.
# UNH FY2024 and FY2025 10-K balance sheets; September 2026 10-Q balance sheet.
$capital2023 = [decimal]62.537 + [decimal]94.421 + [decimal]4.498
$capital2024 = [decimal]76.904 + [decimal]98.268 + [decimal]4.323
$capital2025 = [decimal]78.389 + [decimal]100.090 + [decimal]1.608
$annualAmounts = @(
    @{Year='2024'; Reported=32.287; Adjusted=34.4; Opening=$capital2023; Closing=$capital2024},
    @{Year='2025'; Reported=18.964; Adjusted=21.7; Opening=$capital2024; Closing=$capital2025},
    @{Year='Sep26 TTM proxy'; Reported=23.924; Adjusted=26.324; Opening=$capital2025; Closing=$SeptemberCapital}
)
if (([decimal]12 / (([decimal]40 + [decimal]60) / 2)) -ne [decimal]0.24) {
    throw 'ROIC arithmetic test failed.'
}
foreach ($period in $annualAmounts) {
    $average = ([decimal]$period.Opening + [decimal]$period.Closing) / 2
    [pscustomobject]@{
        Period=$period.Year; AverageCapital=$average
        ReportedROIC=[decimal]$period.Reported*(1-$TaxRate)/$average
        AdjustedROIC=[decimal]$period.Adjusted*(1-$TaxRate)/$average
    }
}

