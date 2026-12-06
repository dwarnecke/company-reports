$ErrorActionPreference = 'Stop'
# Filing source amounts, USD millions. 2025 10-K F-5/F-7 and 2026 third-quarter 10-Q pp. 2/5.
# Each row is FY2025, 9M2026, 9M2025. Cash statement changes retain their filed sign.
$reported = [ordered]@{
    Revenue=@(54774d,42045d,41173d)
    EBIT=@(12908d,2745d,9647d)
    NetIncome=@(5766d,188d,4220d)
    ParentNetIncome=@(4987d,58d,3655d)
    DA=@(8711d,7029d,6517d)
    SBC=@(673d,518d,530d)
    ReportedCapex=@(11659d,8753d,8324d)
    AccruedCapexChange=@(586d,-488d,239d)
    ReceivablesCashEffect=@(-416d,-216d,-334d)
    PrepaidsCashEffect=@(-517d,-284d,-355d)
    PayablesCashEffect=@(280d,706d,446d)
    CFO=@(16077d,12256d,12316d)
    AcquisitionNet=@(0d,4158d,0d)
    OtherInvestingNet=@(547d,312d,497d)
    FranchiseCharge=@(0d,6326d,0d)
    OtherOperatingExpense=@(416d,411d,323d)
}
# Combined, Q4 2025 and Q1–Q3 2026. Charter 3Q26 Trending Schedule, pp. 4–8.
$combined = [ordered]@{
    Revenue=@(16744d,16669d,16546d,16505d)
    EBITDA=@(6989d,7021d,6702d,6587d)
    DA=@(3027d,2989d,2975d,3044d)
    SBC=@(143d,203d,138d,177d)
    Capex=@(3854d,3318d,3371d,3235d)
    OperatingTransition=@(15d,24d,65d,76d)
}
[decimal]$test = 1
for ($i=0; $i -lt 2; $i++) { $test *= 1.10d }
if (121d/$test -ne 100d) { throw 'Known present value failed.' }
$trailing = [ordered]@{}
foreach ($key in $reported.Keys) {
    $row = $reported[$key]
    $trailing[$key] = $row[0]+$row[1]-$row[2]
}
$trailing.WorkingCapitalInvestment = -($trailing.ReceivablesCashEffect+$trailing.PrepaidsCashEffect+$trailing.PayablesCashEffect)
$trailing.CashCapex = $trailing.ReportedCapex-$trailing.AccruedCapexChange
$trailing.EBITBeforeFranchiseCharge = $trailing.EBIT+$trailing.FranchiseCharge
$trailing.CharterFCF = $trailing.CFO-$trailing.CashCapex
$proForma = [ordered]@{}
foreach ($key in $combined.Keys) {
    [decimal]$sum = 0
    foreach ($q in $combined[$key]) { $sum += $q }
    $proForma[$key] = $sum
}
$proForma.EBITDAExcludingTransition = $proForma.EBITDA+$proForma.OperatingTransition
$proForma.EBITProxy = $proForma.EBITDA-$proForma.DA-$proForma.SBC
$trailing
$proForma

# Rates, stock denominator and capital recast from the original source schedules.
[decimal]$parYield = 0.0493
[decimal]$premium = 0.0441
[decimal]$fullClassA = 177.382160
[decimal]$coxPreferredAsShares = 12.567840
[decimal]$financingBook = 107052d+1180d+717d+387d+159d
[decimal]$capital = $financingBook+29820d+1455d-94d-23d
[decimal]$normalizedTaxRate = 0.235
[decimal]$averageLegacyCapital = ((93933d+19707d-459d-142d)+(94756d+20519d-477d-94d))/2d
[pscustomobject]@{
    KnownPV=121d/$test; Rate=$parYield+$premium; CommonEquivalentShares=$fullClassA-$coxPreferredAsShares
    FinancingBook=$financingBook; OperatingCapital=$capital; L=$financingBook/$capital
    FY25ROIC=12908d*(1d-$normalizedTaxRate)/$averageLegacyCapital
    CombinedROIC=$proForma.EBITProxy*(1d-$normalizedTaxRate)/$capital
    Q4Capex=13000d-(9924d-70d)+80d
} | Format-List
