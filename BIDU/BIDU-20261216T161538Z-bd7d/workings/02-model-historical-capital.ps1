$ErrorActionPreference = 'Stop'
$fx = [decimal]6.7061
$operatingCash = [decimal]12
$normalizedTax = [decimal]0.20
# RMB billions, including CY current and noncurrent balances.
$history = @(
    @{Date='2023-12-31'; Equity=253.143; Redeemable=9.465; Debt=@(10.257,.002,2.802,6.029,14.223,34.990,8.144); FinanceLease=0; Liquid=@(25.231,12.343,168.670,24.666); Investments=@(47.957,13.198); EBIT=21.856; CashTax=3.666; EBT=25.198; AccrualTax=3.649}
    @{Date='2024-12-31'; Equity=273.742; Redeemable=9.870; Debt=@(10.669,.168,.242,8.026,15.596,27.996,8.351); FinanceLease=0; Liquid=@(24.832,11.757,102.608,98.535); Investments=@(41.721,13.547,3.814); EBIT=21.270; CashTax=3.684; EBT=28.622; AccrualTax=4.447}
    @{Date='2025-12-31'; Equity=276.560; Redeemable=13.166; Debt=@(7.626,14.765,1.459,4.560,3.369,51.021,6.712); FinanceLease=.822; Liquid=@(24.606,.225,90.661,123.862); Investments=@(44.918,4.474); EBIT=11.075; CashTax=3.254; EBT=6.716; AccrualTax=1.259}
    @{Date='2026-09-30'; Equity=282.710; Redeemable=12.699; Debt=@(23.222,2.164,.001,6.031,25.560,41.586,6.585); FinanceLease=2.239; Liquid=@(31.013,.199,155.331,47.357); Investments=@(43.127,4.26910326); EBIT=9.034; CashTax=$null; EBT=$null; AccrualTax=$null}
)

function DecimalSum($Numbers) {
    $total = [decimal]0
    foreach ($number in $Numbers) { $total += [decimal]$number }
    $total
}

foreach ($period in $history) {
    $debt = (DecimalSum $period.Debt) + [decimal]$period.FinanceLease
    $invested = $debt + [decimal]$period.Equity + [decimal]$period.Redeemable + $operatingCash -
        (DecimalSum $period.Liquid) - (DecimalSum $period.Investments)
    $nopat = [decimal]$period.EBIT * (1 - $normalizedTax)
    $averageRoic = $null
    if ($null -ne $previous) { $averageRoic = $nopat / (($invested + $previous) / 2) }
    $cashTax = $null
    $accrualTax = $null
    if ($null -ne $period.EBT) {
        $cashTax = [decimal]$period.CashTax / [decimal]$period.EBT
        $accrualTax = [decimal]$period.AccrualTax / [decimal]$period.EBT
    }
    '{0} | Debt {1:F3} | IC {2:F3} | EBIT {3:F3} | NOPAT {4:F3} | ROIC end {5:P2} | ROIC average or stub proxy {6:P2} | Cash tax {7:P2} | Accrual tax {8:P2}' -f $period.Date,($debt/$fx),($invested/$fx),([decimal]$period.EBIT/$fx),($nopat/$fx),($nopat/$invested),$averageRoic,$cashTax,$accrualTax
    $previous = $invested
}
