param([switch]$Original)
$ErrorActionPreference = 'Stop'

# Initial ranges from the historical research, guidance and stated model mechanics.
$ranges = @(
    @{ Name='Material'; Low=[decimal]-0.006; High=[decimal]0.011; Basis='Retained productivity versus concessions, mix and input cost' },
    @{ Name='Share'; Low=[decimal]0.91; High=[decimal]1.08; Basis='Replacement and conquest dispersion suggested by OEM weighting and recent platforms' },
    @{ Name='Price'; Low=[decimal]0.993; High=[decimal]1.009; Basis='ADNT26 prior-period commercial adjustments about one percent of sales' },
    @{ Name='Refinance'; Low=[decimal]-0.012; High=[decimal]0.018; Basis='Existing notes and spread between secured, unsecured and pressured credit' },
    @{ Name='TaxFloor'; Low=[decimal]0.004; High=[decimal]0.0067; Basis='Historical cash tax 92–127 and geographically uneven positive earnings' },
    @{ Name='TaxIncrement'; Low=[decimal]0.10; High=[decimal]0.20; Basis='Increment above base tax calibrated to FY2027 cash tax and statutory regimes' },
    @{ Name='Capex'; Low=[decimal]-0.0022; High=[decimal]0.0036; Basis='ADNT cycle averages and FY2027 launch/automation range' },
    @{ Name='CoreWC'; Low=[decimal]-0.010; High=[decimal]0.0125; Basis='Factoring, customer/supplier terms and annual working-capital volatility' },
    @{ Name='Launch'; Low=[decimal]-0.006; High=[decimal]0.007; Basis='Swing in reimbursable tooling and engineering balances' },
    @{ Name='AffiliatePayout'; Low=[decimal]-0.15; High=[decimal]0.13; Basis='Observed timing of distributions against reported equity income' },
    @{ Name='AffiliateIncome'; Low=[decimal]0.75; High=[decimal]1.18; Basis='KEIPER and adjacent regional program mix and FY2024–26 equity income' },
    @{ Name='Minority'; Low=[decimal]0.0063; High=[decimal]0.0092; Basis='Three-year minority earnings and changes in Asia versus Americas mix' },
    @{ Name='Depreciation'; Low=[decimal]-0.0018; High=[decimal]0.0025; Basis='Regional PP&E depreciation dispersion and amortization runoff' },
    @{ Name='Corporate'; Low=[decimal]-10; High=[decimal]30; Basis='Three-year corporate range and scaling of overhead' },
    @{ Name='Downturn'; Low=[decimal]0.16; High=[decimal]0.24; Basis='2007 and 2017-to-2020 world drawdowns, plus a correlated regional stress' },
    @{ Name='Restructuring'; Low=[decimal]0.62; High=[decimal]1.45; Basis='Recent plan charges, cash timing and structural facility exits' },
    @{ Name='TerminalGrowth'; Low=[decimal]0.020; High=[decimal]0.030; Basis='Long-run light vehicle growth and nominal vehicle-seat content' },
    @{ Name='CashReserve'; Low=[decimal]50; High=[decimal]220; Basis='Cash pooling/repatriation with unknown restrictions and remittance timing' }
)
$dcf = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$results = foreach ($range in $ranges) {
    $lo = & $dcf -SummaryOnly -Original:$Original -Assumption $range.Name -Level $range.Low
    $hi = & $dcf -SummaryOnly -Original:$Original -Assumption $range.Name -Level $range.High
    [pscustomobject]@{
        Assumption = $range.Name; Low = $range.Low; High = $range.High; WeightedLow = $lo;
        WeightedHigh = $hi; Spread = [math]::Abs($hi - $lo); Basis = $range.Basis
    }
}
$ranked = $results | Sort-Object Spread -Descending
$ranked | Format-Table -AutoSize
$suffix = if ($Original) { 'original' } else { 'final' }
$ranked | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-range-$suffix.csv")
