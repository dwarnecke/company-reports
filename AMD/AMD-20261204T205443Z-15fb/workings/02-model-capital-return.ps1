# Cash-tax normalized book-capital returns, USD billions.
$Amd24 = @{Equity='57.568';Debt='1.721';Cash='5.132'; EBIT='1.900';TaxCash='1.386';Pretax='2.022'}
$Amd25 = @{Equity='62.999';Debt='3.222';Cash='10.552';EBIT='3.694';TaxCash='.884';Pretax='4.166'}
$Amd26 = @{Capital='63.044';EBIT='8.050'}
$Broadcom24 = @{Equity='67.678';Debt='67.566';Cash='9.348'}
$Broadcom25 = @{Equity='81.292';Debt='65.136';Cash='16.178';EBIT='25.484'}
$CashFloor = [decimal]'2.400'
$NormalizedTax = [decimal]'.18'

$amd24Capital = [decimal]$Amd24.Equity + [decimal]$Amd24.Debt - [decimal]$Amd24.Cash + $CashFloor
$amd25Capital = [decimal]$Amd25.Equity + [decimal]$Amd25.Debt - [decimal]$Amd25.Cash + $CashFloor
$broadcom24Capital = [decimal]$Broadcom24.Equity + [decimal]$Broadcom24.Debt - [decimal]$Broadcom24.Cash
$broadcom25Capital = [decimal]$Broadcom25.Equity + [decimal]$Broadcom25.Debt - [decimal]$Broadcom25.Cash
Write-Output ("AMD FY24 capital {0:F3}, end-capital ROIC {1:P2}, cash tax / pretax {2:P2}." -f $amd24Capital,([decimal]$Amd24.EBIT*(1-$NormalizedTax)/$amd24Capital),([decimal]$Amd24.TaxCash/[decimal]$Amd24.Pretax))
Write-Output ("AMD FY25 capital {0:F3}, end-capital ROIC {1:P2}, average-capital ROIC {2:P2}, cash tax / pretax {3:P2}." -f $amd25Capital,([decimal]$Amd25.EBIT*(1-$NormalizedTax)/$amd25Capital),([decimal]$Amd25.EBIT*(1-$NormalizedTax)/(($amd24Capital+$amd25Capital)/2)),([decimal]$Amd25.TaxCash/[decimal]$Amd25.Pretax))
Write-Output ("AMD TTM end-capital ROIC {0:P2}; Broadcom FY25 average-capital ROIC {1:P2}." -f ([decimal]$Amd26.EBIT*(1-$NormalizedTax)/[decimal]$Amd26.Capital),([decimal]$Broadcom25.EBIT*(1-$NormalizedTax)/(($broadcom24Capital+$broadcom25Capital)/2)))

