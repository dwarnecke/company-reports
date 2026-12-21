# Peer FY2026 reported book inputs, USD billions.
# PTC Form 10-K pp. F-3 to F-4. Autodesk Form 10-K consolidated balance sheet and results.
$Peers = @(
    @{Name='PTC FY26'; Ebit=[decimal]0.896062; OpeningEquity=3.826229; ClosingEquity=3.412182;
        OpeningDebt=1.197434; ClosingDebt=1.609763; OpeningLiquid=0.184415; ClosingLiquid=0.232852},
    @{Name='Autodesk FY26'; Ebit=[decimal]1.578; OpeningEquity=2.621; ClosingEquity=3.045;
        OpeningDebt=2.287; ClosingDebt=2.483; OpeningLiquid=2.153; ClosingLiquid=2.973}
)
$Tax = [decimal]0.21
$MinimumOpCash = [decimal]1.500
$HistoricalRevenue = [decimal]26.642
$HistoricalEbit = [decimal]9.428
$HistoricalSbc = [decimal]2.102
$HistoricalDa = [decimal]0.810
$GapDays = [decimal]22
$AnnualCfoGuide = [decimal]11.0
$CashCapexGuideProxy = [decimal]0.27
$FY27Days = [decimal]371
$FiscalCashTax = [decimal]2.219
$FiscalPretax = [decimal]8.734
$YtdCashTax = [decimal]1.529
$YtdPretax = [decimal]7.017
foreach ($Peer in $Peers) {
    $Opening = [decimal]$Peer.OpeningEquity + [decimal]$Peer.OpeningDebt - [decimal]$Peer.OpeningLiquid
    $Closing = [decimal]$Peer.ClosingEquity + [decimal]$Peer.ClosingDebt - [decimal]$Peer.ClosingLiquid
    [pscustomobject]@{Peer=$Peer.Name; Opening=$Opening; Closing=$Closing; Nopat=$Peer.Ebit*(1-$Tax);
        AfterTaxBookReturn=($Peer.Ebit*(1-$Tax))/(($Opening+$Closing)/2)}
}
[pscustomobject]@{MinimumCashWeeks=$MinimumOpCash/($HistoricalRevenue-$HistoricalEbit-$HistoricalSbc-$HistoricalDa)*52;
    GrossStubOperatingCashAfterCapex=($AnnualCfoGuide-$CashCapexGuideProxy)*$GapDays/$FY27Days;
    FY25CashTaxRatio=$FiscalCashTax/$FiscalPretax; FY26NineMonthCashTaxRatio=$YtdCashTax/$YtdPretax}
