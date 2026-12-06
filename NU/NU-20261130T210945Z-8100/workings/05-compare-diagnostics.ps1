
# Nu Holdings Compare, 2026-11-30. USD bn except per-share output.
$ErrorActionPreference = 'Stop'
$tax2027Continuing = [decimal]0.23
$tax2027Retrenchment = [decimal]0.25
$marketRevenue = [decimal[]](22.439,27.417,32.460)
$marketIncome = [decimal[]](4.177,5.113,6.697)
$marketEPS = [decimal[]](0.8545,1.050,1.351)
$marketPretax = [decimal[]](5.098,6.258,8.254)
$pretax9m = [decimal]3.540912
$revenue9m = [decimal]16.301539
$common9m = [decimal]3.023091
$xpDiscount = [decimal]0.15
$blogDiscount = [decimal]0.125
$blogHorizon = 9
$blogShares = [decimal]4.899
$blogStableGrowth = [decimal]0.045
$blogStableROE = [decimal]0.25

# Reuse the checked Refute driver and cash-flow functions; splice in the guidance rule on book tax.
$refuteSource = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '04-refute-rebuild.ps1')
$refuteBodyStart = $refuteSource.IndexOf('$distressResidual =')
if ($refuteBodyStart -lt 0) { throw 'Refute runner anchor missing.' }
$definitions = $refuteSource.Substring(0,$refuteBodyStart)
$taxAnchor = '        $creditUsed ='
if ($definitions.IndexOf($taxAnchor) -lt 0 -or $definitions.IndexOf($taxAnchor) -ne $definitions.LastIndexOf($taxAnchor)) { throw 'Expected one Refute tax anchor.' }
$applyTax = @'
        if ($useTaxOutlook) {
            $year2027 = $tax2027Continuing
            if ($id -eq 'T') { $year2027 = $tax2027Retrenchment }
            if ($period -eq 1) {
                $bookTax = [math]::Max([decimal]0,($pretax-$start.Pretax/3)*$year2027+$start.Tax/3)
            }
            if ($period -eq 2) {
                $bookTax = [math]::Max([decimal]0,$pretax*($year2027+$taxRate*11)/12)
            }
        }
'@
$definitions = $definitions.Replace($taxAnchor,$applyTax+[Environment]::NewLine+$taxAnchor)
. ([scriptblock]::Create($definitions)) | Out-Null

function MonthFactor ([decimal]$annual) {
    $lower = [decimal]1
    $upper = $annual
    for ($j=0;$j -lt 56;$j++) {
        $middle = ($lower+$upper)/2
        $test = [decimal]1
        for ($m=0;$m -lt 12;$m++) { $test *= $middle }
        if ($test -lt $annual) { $lower = $middle } else { $upper = $middle }
    }
    ($lower+$upper)/2
}
$weightsDcf = @{}
foreach ($id in $cases.Keys) { $weightsDcf[$id] = $cases[$id].P }
$weightsDcf['D']=$distressP
Check (Total $weightsDcf.Values) 1 'Probability sum'
if ((MonthFactor ([decimal]1.12)) -le [decimal]1) { throw 'Month root sanity check.' }

$useTaxOutlook=$false
$original=@{}
$originalWeighted=[decimal]0
foreach ($id in $cases.Keys) {
    $original[$id]=Recompute $id 4 $rate
    $originalWeighted += $weightsDcf[$id]*$original[$id].Value
}
Check ([math]::Round($originalWeighted,6)) ([decimal]14.685099) 'Refute published total'

$useTaxOutlook=$true
$updated=@{}
$updatedWeighted=[decimal]0
foreach ($id in $cases.Keys) {
    $updated[$id]=Recompute $id 4 $rate
    $updatedWeighted += $weightsDcf[$id]*$updated[$id].Value
    $lower=Recompute $id 4 ($rate-[decimal]0.01)
    $higher=Recompute $id 4 ($rate+[decimal]0.01)
    $noBorrow=Recompute $id 4 $rate $true
    $held=Recompute $id 4 $rate $false $true
    "VALUE|$id|$(Fmt @($original[$id].Value,$updated[$id].Value,($updated[$id].Value-$original[$id].Value),$lower.Value,$higher.Value,$noBorrow.Value,$held.Value))"
    $oldOne=$original[$id].Rows[0]; $newOne=$updated[$id].Rows[0]
    $oldTwo=$original[$id].Rows[1]; $newTwo=$updated[$id].Rows[1]
    "TAX|$id|$(Fmt @($oldOne.BookTax,$newOne.BookTax,$oldTwo.BookTax,$newTwo.BookTax,$oldOne.Common,$newOne.Common,$oldTwo.Common,$newTwo.Common))"
}
"TOTAL|$(Fmt @($originalWeighted,$updatedWeighted,($updatedWeighted-$originalWeighted)))"

function Windows ($fiscal,[decimal]$first9m) {
    [decimal[]]@((($fiscal[0]-$first9m)/3+$fiscal[1]*11/12),($fiscal[1]/12+$fiscal[2]*11/12))
}
$csRevenue=Windows $marketRevenue $revenue9m
$csIncome=Windows $marketIncome $common9m
$csPretax=Windows $marketPretax $pretax9m
$q42026Rev=$marketRevenue[0]-$revenue9m
$q42026Ni=$marketIncome[0]-$common9m
"CALENDAR|$(Fmt @($q42026Rev,$q42026Ni,($marketIncome[0]/$marketEPS[0]),($marketIncome[1]/$marketEPS[1]),($marketIncome[2]/$marketEPS[2])))"
for ($i=0;$i -lt 2;$i++) {
    $p=$i+1
    "CONS|$p|$(Fmt @($csRevenue[$i],$csIncome[$i],($csIncome[$i]/$shares),$csPretax[$i],(1-$csIncome[$i]/$csPretax[$i])))"
    foreach ($label in 'refute','revised') {
        $models=$original
        if ($label -eq 'revised') { $models=$updated }
        $wRev=[decimal]0; $wNi=[decimal]0
        foreach ($id in $cases.Keys) {
            $wRev += $weightsDcf[$id]*$models[$id].Rows[$i].Revenue
            $wNi += $weightsDcf[$id]*$models[$id].Rows[$i].Common
        }
        $b=$models['B'].Rows[$i]
        "SERIES|$label|$p|$(Fmt @($wRev,$wNi,($wNi/$shares),$b.Revenue,$b.Common,($b.Common/$shares)))"
        $gap=$csIncome[$i]-$b.Common
        $margin=$b.Common/$b.Revenue
        $scale=($csRevenue[$i]-$b.Revenue)*$margin
        $netAfterScale=$gap-$scale
        # Investment-income normalization is evidenced on the DCF side only.
        $etr=$b.BookTax/($b.OI-$b.Assoc-$b.Interest)
        $floatNormal=$excess*$excessYield*(1-$etr)*(1-$minority)
        Check ($scale+$netAfterScale) $gap 'Net income gap decomposition'
        "GAP|$label|$p|$(Fmt @($gap,$scale,$netAfterScale,$floatNormal,$etr))"
    }
}

# These are comparisons of conventions only, starting from the Refute forecasts in each series.
# Retain original economic returns for a rate-only change, even in cases where the base model uses R=r.
function WeightedBridge ([decimal]$discount,[int]$horizon=10,[decimal]$shareBasis=$shares,[string]$convention='Owner',[bool]$forceStableR=$false,[decimal]$growthOverride=0,[bool]$rollDate=$false) {
    $answer=[decimal]0
    foreach ($id in $cases.Keys) {
        $old=$original[$id]
        $policy=$cases[$id]
        $end=$old.Rows[$horizon-1]
        $g=$policy.G
        if ($growthOverride -gt 0) { $g=$growthOverride }
        $returnOnCapital=$rate
        if ($null -ne $policy.R) { $returnOnCapital=$policy.R }
        if ($forceStableR) { $returnOnCapital=$discount }
        $debtFraction=$borrowRatio
        if ($id -eq 'T') { $debtFraction=[decimal]0 }
        $balance=$excess
        $factor=[decimal]1; $pv=[decimal]0
        for ($i=0;$i -lt $horizon;$i++) {
            $yr=$old.Rows[$i]
            $factor *= 1+$discount
            $cf=$yr.Owner
            if ($convention -eq 'Firm') {
                $cashRate=$yr.BookTax/($yr.OI-$yr.Assoc-$yr.Interest)
                $cf=$cf-$yr.Borrow+$yr.Interest*(1-$cashRate)*(1-$minority)
            }
            $pv += $cf/$factor
        }
        $operatingProfit=($end.OI-$end.Assoc)*(1+$g)
        $nopat=$operatingProfit*(1-$end.Tax)
        $common=($operatingProfit-$end.Debt*$end.Rate)*(1-$end.Tax)*(1-$minority)
        $investment=$g/$returnOnCapital*$nopat
        $terminal=$common-$investment*(1-$debtFraction)
        if ($convention -eq 'Firm') {
            $terminal=$nopat*(1-$minority)-$investment
            $balance-=$sources.Bills
        }
        if ($convention -eq 'ROE') {
            $terminal=$common*(1-$g/$blogStableROE)
        }
        $value=($pv+$terminal/($discount-$g)/$factor+$balance)/$shareBasis
        if ($rollDate) {
            $month=MonthFactor (1+$discount)
            $value=($value*(1+$discount)-$old.Rows[0].Owner/$shareBasis)*$month
        }
        $answer += $weightsDcf[$id]*[math]::Max([decimal]0,$value)
    }
    $answer
}
Check (WeightedBridge $rate) $originalWeighted 'Diagnostic bridge base'
$morning=WeightedBridge $rate 10 $shares 'Owner' $true
$xp=WeightedBridge $xpDiscount
$xpDate=WeightedBridge $xpDiscount 10 $shares 'Owner' $false 0 $true
$fpi=WeightedBridge $rate 10 $shares 'Firm'
$blogRateValue=WeightedBridge $blogDiscount
$blogHorizonValue=WeightedBridge $blogDiscount $blogHorizon
$blogSharesValue=WeightedBridge $blogDiscount $blogHorizon $blogShares
$blogGrowthValue=WeightedBridge $blogDiscount $blogHorizon $blogShares 'Owner' $false $blogStableGrowth
$blogTerminalValue=WeightedBridge $blogDiscount $blogHorizon $blogShares 'ROE' $false $blogStableGrowth
"BRIDGE|Morningstar|$(Fmt @($morning,($morning-$originalWeighted)))"
"BRIDGE|XP|$(Fmt @($xp,($xp-$originalWeighted),$xpDate,($xpDate-$xp)))"
"BRIDGE|FPI|$(Fmt @($fpi,($fpi-$originalWeighted)))"
"BRIDGE|Blog|$(Fmt @($blogRateValue,($blogRateValue-$originalWeighted),$blogHorizonValue,($blogHorizonValue-$blogRateValue),$blogSharesValue,($blogSharesValue-$blogHorizonValue),$blogGrowthValue,($blogGrowthValue-$blogSharesValue),$blogTerminalValue,($blogTerminalValue-$blogGrowthValue)))"
"FPIHISTORY|$(Fmt @(($ttm.CashFromOps-$ttmCapex)))"

