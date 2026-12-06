$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$rate = $treasuryYield+$equityPremium
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$schedules = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')

foreach ($item in $values) {
    if ($item.Id -eq 'F') {
        if ([decimal]$item.Unfloored -ge 0 -or [decimal]$item.Value -ne 0) { throw 'Recovery floor failed.' }
        continue
    }
    $rows = @($schedules | Where-Object ID -EQ $item.Id)
    [decimal]$discount = 1
    [decimal]$presentValue = 0
    foreach ($row in $rows) {
        $cashFlow = [decimal]$row.NetIncome+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WCInvestment-[decimal]$row.Other+[decimal]$row.Borrowing
        if ([Math]::Abs($cashFlow-[decimal]$row.OwnerCF) -gt [decimal]0.00000001) { throw 'Owner cash flow did not reconcile.' }
        $balance = [decimal]$row.OperatingAssets-[decimal]$row.OperatingLiabilities-[decimal]$row.Debt-[decimal]$row.Equity
        if ([Math]::Abs($balance) -gt [decimal]0.00000001) { throw 'Operating balance sheet did not reconcile.' }
        $discount *= 1+$rate
        $presentValue += $cashFlow/$discount
    }
    $last = $rows[-1]
    $terminalNopat = (1+$drivers.G)*[decimal]$last.EBIT*(1-$drivers.Tax)
    $terminalInvestment = $drivers.G*$terminalNopat/[decimal]$item.R
    $terminalInterest = [decimal]$last.Debt*($drivers.DebtRate+$paths[$item.Id].Premium)
    $terminalCash = $terminalNopat-$terminalInterest*(1-$drivers.Tax)-$terminalInvestment*(1-[decimal]$item.L)
    $perShare = ($presentValue+$terminalCash/($rate-$drivers.G)/$discount+[decimal]$item.Excess)/$shares
    if ([Math]::Abs($perShare-[decimal]$item.Value) -gt [decimal]0.00000001) { throw "Corrected equity value mismatch for $($item.Id)." }
    '{0} {1:F6}' -f $item.Id,$perShare
}
