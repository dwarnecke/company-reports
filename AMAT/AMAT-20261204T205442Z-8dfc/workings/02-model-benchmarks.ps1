# KLA FY2026 Form 10-K, pp. 49-50, and Applied Materials FY2025/FY2026 statements.
# Millions of USD. Use the same normalized tax rate in both peer years.
$KLA = @{
    OldRevenue=12156.162; NewRevenue=13579.476
    OldCOGS=4751.867; NewCOGS=5255.060
    OldRD=1360.334; NewRD=1532.118
    OldSGA=1029.734; NewSGA=1131.518
    OldEquity=4692.453; NewEquity=6349.820
    OldDebt=5884.257; NewDebt=5887.415
    OldCash=4494.623; NewCash=4902.408
    Tax=0.15
}
$Pretax = [decimal[]]@(7716,8152,9271,11537)
$AccrualTax = [decimal[]]@(860,975,2273,1449)
$PaidTax = [decimal[]]@(1006,957,1504)
$Refunds = [decimal[]]@(53,15,90)
$AMATRevenue = [decimal[]]@(26517,27176,28368,34446)
$AMATCapex = [decimal[]]@(1106,1190,2260,2672)
$AMATDandA = [decimal[]]@(515,392,435,571)
[decimal]$HistoricalNopat = 9645.8
[decimal]$AverageResearchCapital = 20848
[decimal]$QuarterlyGuidance = 11.1
[decimal]$QuarterlyRevenue = 10.409
[decimal]$OldSystemSales = 26.142
[decimal]$OldAvailableMarket = [decimal]143.9+6.7

[decimal]$Known = [decimal]100/([decimal]1.1*[decimal]1.1)
if ([math]::Round($Known,4) -ne [decimal]82.6446) { throw 'Decimal check failed.' }
[decimal]$OldProfit = [decimal]$KLA.OldRevenue-[decimal]$KLA.OldCOGS-[decimal]$KLA.OldRD-[decimal]$KLA.OldSGA
[decimal]$NewProfit = [decimal]$KLA.NewRevenue-[decimal]$KLA.NewCOGS-[decimal]$KLA.NewRD-[decimal]$KLA.NewSGA
[decimal]$OldCapital = [decimal]$KLA.OldEquity+[decimal]$KLA.OldDebt-[decimal]$KLA.OldCash
[decimal]$NewCapital = [decimal]$KLA.NewEquity+[decimal]$KLA.NewDebt-[decimal]$KLA.NewCash
"KLA average book capital {0:N3}; FY26 normalized EBIT {1:N3}; FY25 normalized EBIT {2:N3}" -f (($OldCapital+$NewCapital)/2),$NewProfit,$OldProfit
"KLA current ROIC {0:P2}; incremental ROIC {1:P2}" -f ($NewProfit*(1-[decimal]$KLA.Tax)/(($OldCapital+$NewCapital)/2)),(($NewProfit-$OldProfit)*(1-[decimal]$KLA.Tax)/($NewCapital-$OldCapital))
"Applied historical ROIC {0:P2}; quarterly guide over reported quarter {1:P2}; reported Systems proxy market share {2:P2}" -f ($HistoricalNopat/$AverageResearchCapital),($QuarterlyGuidance/$QuarterlyRevenue-1),($OldSystemSales/$OldAvailableMarket)
for ($i=0; $i -lt $Pretax.Count; $i++) {
    $cashRate = 'unavailable'
    if ($i -lt $PaidTax.Count) { $cashRate = '{0:P2}' -f (($PaidTax[$i]-$Refunds[$i])/$Pretax[$i]) }
    "FY{0}: effective tax {1:P2}; cash tax {2}; capex {3:P2}; D&A {4:P2}" -f (2023+$i),($AccrualTax[$i]/$Pretax[$i]),$cashRate,($AMATCapex[$i]/$AMATRevenue[$i]),($AMATDandA[$i]/$AMATRevenue[$i])
}
