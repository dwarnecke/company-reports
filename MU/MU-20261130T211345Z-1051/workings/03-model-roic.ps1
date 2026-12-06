$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

# Micron FY2023, FY2024, FY2025 and FY2026 Forms 10-K, Statements of Operations, Balance Sheets, Cash Flows,
# and the nonmarketable investments and tax notes. USD billions.
$history = @(
    @{Year = 2022; Revenue = [decimal]30.758; Equity = [decimal]49.907; Debt = [decimal]6.906; Liquids = [decimal]10.978; Restricted = [decimal]0.077; Private = [decimal]0.222},
    @{Year = 2023; Revenue = [decimal]15.540; Equity = [decimal]44.120; Debt = [decimal]13.330; Liquids = [decimal]10.438; Restricted = [decimal]0.079; Private = [decimal]0.218; EBIT = [decimal]-5.745; Adjustment = [decimal]0.987; Tax = [decimal]0},
    @{Year = 2024; Revenue = [decimal]25.111; Equity = [decimal]45.131; Debt = [decimal]13.397; Liquids = [decimal]9.152; Restricted = [decimal]0.011; Private = [decimal]0.190; EBIT = [decimal]1.304; Adjustment = [decimal]-1.187; Tax = [decimal]0.364},
    @{Year = 2025; Revenue = [decimal]37.378; Equity = [decimal]54.165; Debt = [decimal]14.577; Liquids = [decimal]11.936; Restricted = [decimal]0.004; Private = [decimal]0.194; EBIT = [decimal]9.770; Adjustment = [decimal]0.057; Tax = [decimal]0.116},
    @{Year = 2026; Revenue = $filedRevenue; Equity = $filedEquity; Debt = $filedDebt; Liquids = $filedCashAndMarketable; Restricted = $filedRestrictedCash; Private = $privateInvestments; EBIT = [decimal]99.340; Adjustment = [decimal]0.500; Tax = [decimal]0.148}
)
$previousCapital = $null
foreach ($record in $history) {
    $capital = $record.Equity + $record.Debt - $record.Liquids - $record.Restricted - $record.Private + $capitalCashFloor * $record.Revenue
    if ($null -eq $previousCapital) {
        "FY$($record.Year) closing invested capital $capital"
    }
    else {
        $averageCapital = ($previousCapital + $capital) / 2
        $sourcedNopat = $record.EBIT * (1 - $record.Tax)
        $normalizedNopat = ($record.EBIT + $record.Adjustment) * (1 - $record.Tax)
        [pscustomobject]@{
            FiscalYear = $record.Year
            ClosingInvestedCapital = $capital
            AverageInvestedCapital = $averageCapital
            EBIT = $record.EBIT
            Normalization = $record.Adjustment
            Tax = $record.Tax
            ReportedEBITROIC = $sourcedNopat / $averageCapital
            AdjustedEBITROIC = $normalizedNopat / $averageCapital
        } | Format-List
    }
    $previousCapital = $capital
}
