$ErrorActionPreference='Stop'
# Krause Fund, April 23, 2026, Appendix DCF and NOPLAT/IC schedules, pp. 39-42 and 47-49.
# Fiscal years 2026-2036, USD bn; last year uses their continuing-year pro forma.
$fcff=@(44.51,60.00,52.37,53.61,53.03,50.83,52.52,52.73,53.16,53.60,54.85)
$noplat=@(53.11,57.69,57.15,55.12,54.72,55.16,55.77,56.13,56.71,57.31,57.32)
$leaseAddback=@(0.36,0.37,0.37,0.38,0.38,0.38,0.38,0.39,0.39,0.39,0.40)
$leaseTax=[decimal]0.2636
$opening=[decimal]32.485443
$cash=[decimal]((Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') | Where-Object ID -eq A).Excess)
$shares=[decimal]4.10145
$g=[decimal]0.020; $discountRate=[decimal]0.097
$L=[decimal]34.250/[decimal]300.617
$cut=[datetime]'2026-12-04'
$terminalReturns=@([decimal]0.1454,[decimal]0.113)
foreach($R in $terminalReturns){
    $discount=[decimal]1; $flows=[decimal]0; $debt=$opening
    for($i=1;$i-le 10;$i++){
        $current=$cut.AddYears($i)
        $yearEnd=[datetime]::new($current.Year,12,31)
        $days=($yearEnd-[datetime]::new($current.Year-1,12,31)).Days
        $share=[decimal]27/[decimal]$days
        $p=[decimal]$noplat[$i-1]*$share+[decimal]$noplat[$i]*(1-$share)
        $f=[decimal]$fcff[$i-1]*$share+[decimal]$fcff[$i]*(1-$share)
        $lease=([decimal]$leaseAddback[$i-1]*$share+[decimal]$leaseAddback[$i]*(1-$share))*(1-$leaseTax)
        $invest=$p-$f
        $borrowing=$L*$invest
        $equityCF=$f-$lease-$debt*[decimal]0.048*[decimal]0.77+$borrowing
        $debt+=$borrowing
        $discount/=(1+$discountRate)
        $flows+=$equityCF*$discount
    }
    $terminalProfit=($p-$lease)*(1+$g)
    $terminalCash=$terminalProfit*(1-($g/$R)*(1-$L))-$debt*[decimal]0.048*[decimal]0.77
    $value=($flows+$discount*$terminalCash/($discountRate-$g)+$cash)/$shares
    "Return $R  annual PV $flows  terminal FCFE $terminalCash  diagnostic equity/share $value"
}


