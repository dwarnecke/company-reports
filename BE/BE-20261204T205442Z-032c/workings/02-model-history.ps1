# Reported FY24 and FY25 case for a historical benchmark. USD millions.
# Use the complete disclosed lease-financing balances on both annual dates.
$fy24 = @{ Cash=[decimal]802.851; JVTrapped=[decimal]15.767; Sales=[decimal]1473.856; Loan=[decimal]1128.792; Equity=[decimal]585.216; FinObl=[decimal]255.836; TrueLease=[decimal]4.3; EBIT=[decimal]22.909 }
$fy25 = @{ Cash=[decimal]2454.108; JVTrapped=[decimal]25.820; Sales=[decimal]2023.994; Loan=[decimal]2617.879; Equity=[decimal]792.963; FinObl=[decimal]243.768; TrueLease=[decimal]5.218; EBIT=[decimal]72.802 }
$sep26 = @{ Cash=[decimal]2486.702; JVTrapped=[decimal]18.662; Sales=[decimal]4500; Loan=[decimal]2476.449; Equity=[decimal]1963.110; FinObl=[decimal]184.995; TrueLease=[decimal]4.619; EBIT=[decimal]567.405 }
$taxRate = [decimal]0.245
$minimumCashRatio = [decimal]0.04
function Get-Capital {
    param([hashtable]$Record)
    $surplus = $Record.Cash - $Record.JVTrapped - $minimumCashRatio * $Record.Sales
    return $Record.Loan + $Record.FinObl + $Record.TrueLease + $Record.Equity - $surplus
}
if (([decimal]1.25 * [decimal]1.25) -ne [decimal]1.5625) { throw 'Decimal check failed.' }
$capital24 = Get-Capital $fy24
$capital25 = Get-Capital $fy25
$capital26 = Get-Capital $sep26
$fy25R = (1-$taxRate)*$fy25.EBIT/(($capital24+$capital25)/[decimal]2)
$ttmSnapshotR = (1-$taxRate)*$sep26.EBIT/$capital26
Write-Output "Reported-basis operating capital FY24 $capital24, FY25 $capital25, Sep26 $capital26"
Write-Output "FY25 ROIC with two year-end average balances $($fy25R.ToString('P2')); TTM EBIT after statutory tax divided by September ending capital $($ttmSnapshotR.ToString('P2'))"

