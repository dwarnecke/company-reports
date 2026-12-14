$ErrorActionPreference = 'Stop'

# Birkenstock 2026 and 2025 20-F balances, in EUR millions. Currency cancels in every reported ratio.
$birks = @{
    EBIT=[decimal]573.044; Pretax=[decimal]464.905; Taxes=[decimal]138.384; Sales=[decimal]2350.044; Capex=[decimal]113.4
    CurrentEquity=[decimal]2464.364; PriorEquity=[decimal]2722.726
    CurrentDebt=[decimal]1599.954+[decimal]19.294; PriorDebt=[decimal]1128.010+[decimal]17.133
    CurrentCash=[decimal]311.692; PriorCash=[decimal]329.067
}
# Deckers FY2026 10-K, Note 5 and statements, in USD millions.
$deckPretax = [decimal[]]@(1326.356,1243.299,978.941)
$deckTax = [decimal[]]@(302.285,277.208,219.378)
$deckCashTax = [decimal[]]@(234.314,345.397,234.062)
$deckHistoricalR = [decimal]975.079/[decimal]664.372

if (([decimal]8/[decimal]40) -ne [decimal]0.2) { throw 'Ratio check failed.' }
$currentIC = $birks.CurrentEquity+$birks.CurrentDebt-$birks.CurrentCash
$priorIC = $birks.PriorEquity+$birks.PriorDebt-$birks.PriorCash
$birksNOPAT = $birks.EBIT*(1-$birks.Taxes/$birks.Pretax)
$birkReturn = $birksNOPAT/(($currentIC+$priorIC)/2)
Write-Output ('Birkenstock FY26 operating margin {0:P2}, effective tax rate {1:P2}, trailing book return {2:P2}, physical capex/sales {3:P2}' -f ($birks.EBIT/$birks.Sales),($birks.Taxes/$birks.Pretax),$birkReturn,($birks.Capex/$birks.Sales))
$pretaxSum = [decimal]0
$cashTaxSum = [decimal]0
for ($i=0; $i -lt $deckPretax.Count; $i++) {
    $pretaxSum += $deckPretax[$i]
    $cashTaxSum += $deckCashTax[$i]
    Write-Output ('Deckers FY{0} effective tax {1:P2}, cash tax/pretax {2:P2}' -f (26-$i),($deckTax[$i]/$deckPretax[$i]),($deckCashTax[$i]/$deckPretax[$i]))
}
Write-Output ('Deckers cash tax/pretax for FY24-FY26 {0:P2}, historical operating book capital return {1:P2}' -f ($cashTaxSum/$pretaxSum),$deckHistoricalR)
