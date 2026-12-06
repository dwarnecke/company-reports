# USD millions unless explicitly a ratio. Read the 2026 Q3 sources identified in the research notes.
$nuCards = @([decimal]'21751.226',[decimal]'27176.528')
$nuLoans = @([decimal]'10915.453',[decimal]'14411.849')
$nuCreditInterest = @([decimal]'5267.222',[decimal]'5108.290')
$nuProvisionAfterRecoveries = @([decimal]'2709.818',[decimal]'2023.525')
$nuProvisionBeforeRecoveries = @([decimal]'3074.964',[decimal]'2346.262')
$dLocal = @{ TPV=[decimal]18345; Revenue=[decimal]'398.049'; Cost=[decimal]'266.036' }
# PagBank local-currency figures used only in same-currency ratios.
$pagBank = @{ TPV=[decimal]131400; PayRevenueExInterchange=[decimal]2533; TransactionCost=[decimal]1663; PaymentsGrossMargin=[decimal]'.54' }
$dhl = @{ Revenue=[decimal]6884; EBIT=[decimal]379; OneOff=[decimal]129 }

$decCheck = [decimal]1
foreach ($year in 1..2) { $decCheck *= [decimal]'1.10' }
if ($decCheck -ne [decimal]'1.21') { throw 'Decimal check failed.' }
$avgGross = ($nuCards[0]+$nuCards[1]+$nuLoans[0]+$nuLoans[1]) / [decimal]2
$yearBasis = [decimal]'.75'
'Nu annualized credit interest / average gross balance: {0:P2}' -f (($nuCreditInterest[0]+$nuCreditInterest[1])/$yearBasis/$avgGross)
'Nu provision after recoveries / average gross balance: {0:P2}' -f (($nuProvisionAfterRecoveries[0]+$nuProvisionAfterRecoveries[1])/$yearBasis/$avgGross)
'Nu provision before recoveries / average gross balance: {0:P2}' -f (($nuProvisionBeforeRecoveries[0]+$nuProvisionBeforeRecoveries[1])/$yearBasis/$avgGross)
'dLocal gross revenue / TPV: {0:P2}; processing cost / TPV: {1:P2}; gross profit / TPV: {2:P2}' -f ($dLocal.Revenue/$dLocal.TPV),($dLocal.Cost/$dLocal.TPV),(($dLocal.Revenue-$dLocal.Cost)/$dLocal.TPV)
'PagBank transactions cost / TPV: {0:P2}; Payments gross profit / TPV: {1:P2}' -f ($pagBank.TransactionCost/$pagBank.TPV),($pagBank.PayRevenueExInterchange*$pagBank.PaymentsGrossMargin/$pagBank.TPV)
'DHL eCommerce EBIT margin after the disclosed net one-off: {0:P2}' -f (($dhl.EBIT-$dhl.OneOff)/$dhl.Revenue)
