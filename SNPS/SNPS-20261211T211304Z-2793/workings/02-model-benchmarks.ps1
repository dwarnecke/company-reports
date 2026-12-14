# 02-model-benchmarks.ps1. USD billions. Same book operating capital convention as the DCF.
$snps = @(
    @{ Year=2023; Revenue=5.318014d; Cash=1.585605d; Debt=.018078d; Equity=6.153258d; Redeemable=.030d }
    @{ Year=2024; Revenue=6.127436d; Cash=4.050401d; Debt=.015601d; Equity=8.993206d; Redeemable=.030d; EBIT=1.355711d; Acquired=.124234d; Restructuring=0d }
    @{ Year=2025; Revenue=7.054178d; Cash=2.960959d; Debt=13.484515d; Equity=28.327015d; Redeemable=0d; EBIT=.914927d; Acquired=.504383d; Restructuring=0d }
    @{ Year=2026; Revenue=9.773958d; Cash=3.599212d; Debt=10.029093d; Equity=30.609207d; Redeemable=0d; EBIT=1.027275d; Acquired=1.612453d; Restructuring=.3856d }
)
$ansys = @(
    @{ Revenue=2.269949d; Cash=.860390d; Debt=.753891d; Equity=5.390364d }
    @{ Revenue=2.544809d; Cash=1.497517d; Debt=.754208d; Equity=6.086440d; EBIT=.717888d; Acquired=.112308d }
)
$maintCash=.06d
$regionalCash=.15d
$normalizedTax=.215d
$tsmcManufactured24=11878d
$tsmcManufactured25=12682d
$altairBilled23=.631795d
$altairBilled24=.667876d
$cadenceEbit26=1.310360d
$cadenceEbit25=1.028707d
$cadenceSales26=4.691982d
$cadenceSales25=3.856645d
$cadenceAgency25=.128545d
$cadenceAcq26=.210741d
$cadenceAcq25=.075103d
if ((12d / 10d - 1d) -ne .2d) { throw 'Decimal growth check failed.' }

function Calc-Capital([hashtable]$B,[decimal]$Reserve) {
    $B.Debt+$B.Equity+[decimal]$B.Redeemable-($B.Cash-$B.Revenue*$maintCash-$Reserve)
}
for ($i=1; $i -lt $snps.Count; $i++) {
    $f=$snps[$i]
    $close=Calc-Capital $f $regionalCash
    $average=($close+(Calc-Capital $snps[$i-1] $regionalCash))/2d
    [pscustomobject]@{
        Year=$f.Year; ClosingCapital=$close; AverageCapital=$average
        ReportedROICPct=[decimal]::Round(100d*$f.EBIT*(1d-$normalizedTax)/$average,2)
        ROICBeforePPAandRestruct=[decimal]::Round(100d*($f.EBIT+$f.Acquired+$f.Restructuring)*(1d-$normalizedTax)/$average,2)
    }
}
$ansysAverage=((Calc-Capital $ansys[0] 0d)+(Calc-Capital $ansys[1] 0d))/2d
[pscustomobject]@{
    AnsysBookROIC=[decimal]::Round(100d*$ansys[1].EBIT*(1d-$normalizedTax)/$ansysAverage,2)
    AnsysROICBeforeAcquiredAmort=[decimal]::Round(100d*($ansys[1].EBIT+$ansys[1].Acquired)*(1d-$normalizedTax)/$ansysAverage,2)
    TSMCProductsManufacturedGrowth=[decimal]::Round(100d*($tsmcManufactured25/$tsmcManufactured24-1d),2)
    AltairBillingGrowthPct=[decimal]::Round(100d*($altairBilled24/$altairBilled23-1d),2)
    CadenceMargin2026BeforeAcquiredAmort=[decimal]::Round(100d*($cadenceEbit26+$cadenceAcq26)/$cadenceSales26,2)
    CadenceMargin2025BeforeAcquiredAmortAndContingentCharge=[decimal]::Round(100d*($cadenceEbit25+$cadenceAcq25+$cadenceAgency25)/$cadenceSales25,2)
} | Format-List
