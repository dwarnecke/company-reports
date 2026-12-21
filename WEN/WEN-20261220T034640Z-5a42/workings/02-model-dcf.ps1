$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

$elapsed = $q4.DaysElapsed / ($q4.Weeks*7)
$stub = $q4.DaysRemaining / ($q4.Weeks*7)
$fy27 = $q4.NextFiscalElapsed / $q4.NextFiscalDays
$q4CashDiff = $q4.CFO - $q4.Capex - $q4.Fund - $q4.LeasePrincipal - $q4.ScheduledDebt
$asOfCash = $q3.Cash + $q4CashDiff*$elapsed - $q4.Dividend
$excessCash = [math]::Max(0., $asOfCash - $minCash)
$grossDebt = ($tranches.Principal | Measure-Object -Sum).Sum
$openingDebt = $grossDebt - $q4.ScheduledDebt*$elapsed
$L = $q3.DebtBook / ($q3.DebtBook + $q3.Equity)
$opWC0 = $minCash + $q3.Ar - $q3.LessorCurrent + $q3.Inventory + $q3.Prepaids + $q3.AdAssets - $q3.AP - $q3.Accrued - $q3.AdLiabilities
$opProperty0 = $q3.Properties + $elapsed*($q4.Capex-$q4.CapexDa)
$opOther0 = $q3.DebtBook + $q3.Equity - ($q3.Cash - $minCash) - $opWC0 - $q3.Properties + $elapsed*($q4.Fund+$q4.Cloud-$q4.OtherDA)
$startCapital = $opWC0 + $opProperty0 + $opOther0
$feeCommitment = 1.8

function New-IncomeLine {
    param($Sales, $UsRetail, $IntRetail, $Us, $Int, $Real, $UsCost, $IntCost, $RealCost, $Corp, $Sbc, $CapexDA, $OtherDA, $Capex, $Other, $Fr, $Own, $Legacy, $Growth, $Ad, $UsCashRoyalty, $Rent)
    [pscustomobject]@{
        Sales=$Sales; UsRetail=$UsRetail; IntRetail=$IntRetail; Us=$Us; Int=$Int; Real=$Real
        UsCost=$UsCost; IntCost=$IntCost; RealCost=$RealCost; Corp=$Corp; Sbc=$Sbc
        CapexDA=$CapexDA; OtherDA=$OtherDA; Capex=$Capex; Other=$Other
        Fr=$Fr; Own=$Own; Legacy=$Legacy; Growth=$Growth; Ad=$Ad; UsCashRoyalty=$UsCashRoyalty; Rent=$Rent
    }
}

function Get-Q4Line {
    $usAds = $q4.UsAd*$q4.UsFr
    $intAds = $q4.IntAd*$q4.IntFr
    $usRoy = $q4.UsRoyalty*$q4.UsFr
    $usSales = $q4.UsOwn + $usRoy + $q4.UsFees + $usAds
    $intSales = $q4.IntOwn + $q4.IntRoyalty*$q4.IntFr + $q4.IntFees + $intAds
    $realSales = $q4.Rent+$q4.RealFees
    $usCost = $q4.UsOwn*($q4.UsFood+$q4.UsLabor+$q4.UsOccupancy)+.25*$q4.LeaseCash+$q4.UsGA+$usAds+$q4.Support
    $intCost = $q4.IntCost+$q4.IntGA+$intAds
    $realCost = $q4.HeadRent+.75*$q4.LeaseCash+$q4.RealGA-$q4.LessorYield-$q4.JVCash
    $corp = $q4.CorpGA+$q4.AdDeficit+$q4.OtherCosts
    New-IncomeLine ($usSales+$intSales+$realSales) ($q4.UsOwn+$q4.UsFr) ($q4.IntOwn+$q4.IntFr) $usSales $intSales $realSales $usCost $intCost $realCost $corp $q4.SBC $q4.CapexDa $q4.OtherDA $q4.Capex ($q4.Cloud+$q4.Fund) $baseUsUnits $baseUsOwnUnits $baseIntLegacy $baseIntGrowth ($usAds+$intAds) $usRoy $q4.Rent
}

function Get-Operations {
    param([string]$Id)
    $c = $cases[$Id]
    $q = Get-Q4Line
    $auvFr = $baseAuFr
    $auvOwn = $baseAuOwn
    $legacyAuv = $baseIntLegacyAuv
    $growthAuv = $baseIntGrowthAuv
    $intOwnAuv = $baseIntOwnAuv
    $wageIndex = 1.
    $occupancyIndex = 1.
    $priorRetail = $baseAuFr*$baseUsUnits+$baseAuOwn*$baseUsOwnUnits
    for ($i=0; $i -lt 10; $i++) {
        $y=$i+1
        $auvFr *= (1+$price[$i])*(1+$c.Traffic[$i])
        $auvOwn *= (1+$price[$i])*(1+.82*$c.Traffic[$i])
        if ($y -eq $cycleYear) {
            $factor = (1-$cycleDrawdown)*$priorRetail/($auvFr*$c.Fr[$i]+$auvOwn*$c.Own[$i])
            $auvFr *= $factor
            $auvOwn *= $factor
        }
        $usFr = $auvFr*$c.Fr[$i]
        $usOwn = $auvOwn*$c.Own[$i]
        $usRetail = $usFr+$usOwn
        $priorRetail = $usRetail
        $legacyAuv *= 1+$c.IntComp[$i]
        $growthAuv *= 1+.8*$c.IntComp[$i]
        $intOwnAuv *= 1+$c.IntComp[$i]
        $intFr = ($c.IntLegacy[$i]*$legacyAuv+$c.IntGrowth[$i]*$growthAuv)*$fx
        $intOwn = $baseIntOwnUnits*$intOwnAuv*$fx
        $intRetail = $intFr+$intOwn
        $usAdRate = if ($y -eq 1) {.0385} else {.0344}
        $usAds = $usFr*$usAdRate
        $intAds = $intFr*$intlAd
        $usEffectiveRoy = $usRoyalties
        if ($Id -eq 'C') { $usEffectiveRoy -= @(0.0018,0.0019,0.0015,0.0012,0.0012,0.001,0.0007,0.0006,0.0005,0.0004)[$i] }
        $usRoy = $usFr*$usEffectiveRoy
        $usFee = ($usFr*.00835 + 3.5)*$cycleFees[$i]
        $intFee = $intFr*.0055 + .030*($c.IntGrowth[$i]-$(if ($i -eq 0) {$baseIntGrowth} else {$c.IntGrowth[$i-1]}))
        $us = $usOwn + $usRoy + $usFee + $usAds
        $int = $intOwn + $intFr*$intlRoyalty + $intFee + $intAds
        $rentEsc = [math]::Pow(1.018,$i)
        $prop = $c.Property[$i]
        $collected = 1-$cycleRent[$i]
        $rent = (($fixedRentOwned+$fixedRentSubleased)*$rentEsc*$prop + 66*(.93*$usRetail/$baseUsFrSales+.07*$intRetail/2100))*$collected
        $real = $rent + 3.5*$prop*$rentEsc
        $wageIndex *= (1 + @(0.029,0.026,0.024,0.024,0.029,0.025,0.022,0.023,0.023,0.023)[$i])
        $occupancyIndex *= 1.019
        $labor = .37*$wageIndex*$c.Own[$i] + .149*$usOwn
        $labor += [math]::Max(0.,$usOwn-$baseAuOwn*$c.Own[$i]*$wageIndex)*$trafficLaborFlex
        if ($Id -eq 'B') { $labor -= $usOwn*([math]::Min($y,4)*.0011) }
        $occupancy = (.318*$occupancyIndex*$c.Own[$i] + .076*$usOwn + .25*$financeRentProperty/.75*$rentEsc*($c.Own[$i]/$baseUsOwnUnits))
        $storeCost = ($c.Food[$i]+$cycleFood[$i])*$usOwn + $labor + $occupancy
        $usGA = (73*[math]::Pow(1.021,$i) + .00125*$usRetail)*$(if ($Id -eq 'C') {.91} else {1.0})
        $usGA += $domesticVariableGA*[math]::Max(0.,$usRetail-$baseUsFrSales)
        $usCost = $storeCost+$usAds+[math]::Max($c.Support[$i],$unitGrowthSupport*$usRetail)+$cycleSupport[$i]+$usGA
        $intCost = $intOwn*1.055 + $intAds + 23*[math]::Pow(1.023,$i) + .007*$intRetail + .029*($c.IntGrowth[$i]-$(if ($i -eq 0) {$baseIntGrowth} else {$c.IntGrowth[$i-1]}))
        $intCost += $intlVariableSupport*[math]::Max(0.,$intRetail-2100.)
        $strandedFloor = if ($Id -eq 'C') {.86-.018*$i} else {.94}
        $rentCost = ($fixedHeadRent+$financeRentProperty)*$rentEsc*[math]::Max($strandedFloor,$prop)
        $realCost = $rentCost + 16*[math]::Pow(1.022,$i) + $c.Claims[$i] - $leaseYield*$prop*$rentEsc*$collected - $jvDistribution*[math]::Pow(1.02,$i)
        $corp = $c.Corp[$i] + 5 + $cycleMarketing[$i]
        if ($Id -eq 'B' -and $y -eq $cycleYear) { $corp += $trafficDefenseInTrough }
        $usCost += $terminalCycleCost[$i]*$us
        $intCost += $terminalCycleCost[$i]*$int
        $realCost += $terminalCycleCost[$i]*$real
        $sbc = 18*[math]::Pow(1.025,$i)
        $capexDA = 92*[math]::Pow(.965,$i) + .26*$c.Capex[$i]
        $otherDA = [math]::Max(20,35-2*$i) + .72*$c.Cloud[$i]
        $other = $c.Cloud[$i]+$c.Fund[$i]+$c.Transfers[$i]+$([math]::Max(0.,$prop-1)*8)
        $op = New-IncomeLine ($us+$int+$real) $usRetail $intRetail $us $int $real $usCost $intCost $realCost $corp $sbc $capexDA $otherDA $c.Capex[$i] $other $c.Fr[$i] $c.Own[$i] $c.IntLegacy[$i] $c.IntGrowth[$i] ($usAds+$intAds) $usRoy $rent
        if ($y -eq 1) {
            $countFields=@('Fr','Own','Legacy','Growth')
            foreach ($field in $op.PSObject.Properties.Name) {
                if ($field -notin $countFields) { $op.$field = $op.$field*$fy27+$q.$field*$stub }
            }
            $op.Other += $c.Meritage
        }
        $op
    }
}

function Get-Valuation {
    param([string]$Id,[double]$Discount,[bool]$NoNew=$false,$Peak=$null)
    $c = $cases[$Id]
    $ops = @(Get-Operations $Id)
    $notes = foreach ($n in $tranches) {
        [pscustomobject]@{ Principal=$n.Principal-$elapsed*.25*$n.Installment; Coupon=$n.Coupon; ARD=$n.ARD; Installment=$n.Installment }
    }
    $debt = $openingDebt
    $extraDebt = 0.
    $pool = $taxCarry
    $working = $opWC0
    $physical = $opProperty0
    $otherCapital = $opOther0
    $equity = $startCapital-$openingDebt
    $priorSales=$q4.UsOwn+$q4.UsFr*$q4.UsRoyalty+$q4.UsFr*$q4.UsAd+$q4.UsFees+$q4.IntOwn+$q4.IntFr*($q4.IntRoyalty+$q4.IntAd)+$q4.IntFees+$q4.Rent+$q4.RealFees
    $priorSales *= 364/($q4.Weeks*7)
    $rows = for ($i=0;$i -lt 10;$i++) {
        $y=$i+1
        $op=$ops[$i]
        $interest = $feeCommitment + $extraDebt*$c.RefiRate
        $scheduled = 0.
        $replacementFees = 0.
        $refiAmount = 0.
        foreach ($n in $notes) {
            $interest += $n.Principal*$n.Coupon
            $pay = [math]::Min($n.Principal,$n.Installment)
            $n.Principal -= $pay
            $scheduled += $pay
            if ($n.ARD -eq $y) { $refiAmount += $n.Principal }
        }
        if ($refiAmount -gt 0) {
            $replacementFraction = 1-$c.RefiPay[$i]/$refiAmount
            foreach ($n in $notes) {
                if ($n.ARD -eq $y) {
                    $n.Principal *= $replacementFraction
                    $n.Coupon = $c.RefiRate
                    $n.Installment = .01*$n.Principal
                }
            }
            $replacementFees = ($refiAmount-$c.RefiPay[$i])*$refiFees
        }
        $cost = $op.UsCost+$op.IntCost+$op.RealCost+$op.Corp+$op.Sbc
        $endWC = (0.012+($minCash/2170.0))*$op.Sales + $c.WCAdjust[$i]
        $wcChange = $endWC-$working
        $da = $op.CapexDA+$op.OtherDA
        $capex = $op.Capex
        $ebit = $op.Sales-$cost-$da
        if ($null -ne $Peak -and $y -ge $Peak.Year) {
            $capex = $op.Sales*$Peak.CapexRatio
            $da = $op.Sales*$Peak.DaRatio
            $endWC = $op.Sales*$Peak.WcRatio
            $wcChange = $endWC-$working
            $ebit = $op.Sales*$Peak.Margin
        }
        $niBeforeTax = $ebit-$interest-$replacementFees
        $cashTaxBeforeCredit = [math]::Max(0,$niBeforeTax*$taxRate)
        $credit = [math]::Min($cashTaxBeforeCredit,[math]::Min($pool,$c.TaxCarryUse[$i]))
        $pool -= $credit
        $cashTax = $cashTaxBeforeCredit-$credit
        $netIncome = $niBeforeTax-$cashTax
        $netInv = $capex-$da+$wcChange+$op.Other
        $newDebt = if ($NoNew) {0.} else { [math]::Min($c.GrowthLend[$i],[math]::Max(0.,$L*$netInv)) }
        $extraDebt += $newDebt
        $netBorrow = $newDebt-$scheduled-$c.RefiPay[$i]
        $ownerCash = $netIncome-$netInv+$netBorrow
        $opening = $debt
        $debt += $netBorrow
        $working = $endWC
        $physical += $capex-$da*($op.CapexDA/($op.CapexDA+$op.OtherDA))
        $otherCapital += $op.Other-$da*($op.OtherDA/($op.CapexDA+$op.OtherDA))
        $equity += $netIncome-$ownerCash
        $invested = $working+$physical+$otherCapital
        $balance = $invested-$debt-$equity
        if ([math]::Abs($balance) -gt .000001) { throw "Operating balance sheet does not balance for $Id period $y ($balance)." }
        if ([math]::Abs(($notes.Principal | Measure-Object -Sum).Sum+$extraDebt-$debt) -gt .000001) { throw "Debt roll does not agree for $Id period $y." }
        [pscustomobject]@{
           Year=$y; Sales=$op.Sales; Growth=$op.Sales/$priorSales-1.; Us=$op.Us; Int=$op.Int; Real=$op.Real; UsRetail=$op.UsRetail; IntRetail=$op.IntRetail
           UsCost=$op.UsCost; IntCost=$op.IntCost; RealCost=$op.RealCost; Corp=$op.Corp; Sbc=$op.Sbc; Ad=$op.Ad; UsRoyalty=$op.UsCashRoyalty; Rent=$op.Rent
           Fr=$op.Fr; Own=$op.Own; IntLegacy=$op.Legacy; IntGrowth=$op.Growth; EBIT=$ebit; Margin=$ebit/$op.Sales; Interest=$interest; Fees=$replacementFees; Tax=$cashTax; TaxCredit=$credit; NI=$netIncome
           Capex=$capex; DA=$da; WCChange=$wcChange; Other=$op.Other; NetInv=$netInv; OpenDebt=$opening; NewDebt=$newDebt; Amort=$scheduled; RefiPay=$c.RefiPay[$i]; Refi=$refiAmount; Borrow=$netBorrow
           CashFlow=$ownerCash; PV=$ownerCash/[math]::Pow(1+$Discount,$y); WC=$working; Property=$physical; OtherCap=$otherCapital; IC=$invested; Debt=$debt; Eq=$equity; Check=$balance
           CapexRatio=$capex/$op.Sales; DaRatio=$da/$op.Sales; WcRatio=$working/$op.Sales
        }
        $priorSales=$op.Sales
    }
    $base=$rows[-1]
    $tSales=$base.Sales*(1+$g)
    $tEbit=$tSales*$base.Margin
    $tNopat=$tEbit*(1-$taxRate)
    $tInt=$base.Debt*$c.TerminalCoupon+$feeCommitment
    $tPreTax=$tEbit-$tInt
    $tTax=[math]::Max(0,$tPreTax*$taxRate)
    $tNi=$tPreTax-$tTax
    $R=$Discount
    $tNetInv=($g/$R)*$tNopat
    $tDa=$base.DaRatio*$tSales
    $tOther=$base.Other*(1+$g)
    $tWC=$base.WC*$g
    $tCapex=$tNetInv+$tDa-$tOther-$tWC
    $tBorrow=if ($NoNew) {0.} else {$L*$tNetInv}
    $tCash=$tNi-$tNetInv+$tBorrow
    $tValue=$tCash/($Discount-$g)
    $tPV=$tValue/[math]::Pow(1+$Discount,10)
    $pv=($rows.PV | Measure-Object -Sum).Sum
    [pscustomobject]@{
       Id=$Id; Name=$c.Name; Rows=$rows; TS=$tSales; TEBIT=$tEbit; TNOPAT=$tNopat; TInterest=$tInt; TTax=$tTax; TNI=$tNi
       TNetInv=$tNetInv; TBorrow=$tBorrow; TCash=$tCash; TV=$tValue; TPV=$tPV; PV=$pv; Excess=$excessCash; Price=($pv+$tPV+$excessCash)/$shares; R=$R
       TCapex=$tCapex; TDA=$tDa; TWC=$tWC; TOther=$tOther
    }
}

function Get-DealValue {
    param([double]$Discount)
    $result = $deal.Price/[math]::Pow(1+$Discount,$deal.Time)
    foreach ($time in $deal.PaymentTimes) { $result += $deal.Dividend/[math]::Pow(1+$Discount,$time) }
    $result
}

function Get-Recovery {
    param([double]$Discount)
    $ev=$distress.Ebitda*$distress.Multiple
    $residual=$ev+$distress.Cash-$distress.Costs-$distress.Senior-$distress.OtherClaims
    [pscustomobject]@{ EV=$ev; Residual=$residual; RawPV=$residual/[math]::Pow(1+$Discount,$distress.Time); Price=[math]::Max(0,$residual)/[math]::Pow(1+$Discount,$distress.Time)/$shares }
}

$baseValues=[ordered]@{}
$sensitivities = foreach ($id in $cases.Keys) {
    $base=Get-Valuation $id $r
    $baseValues[$id]=$base
    $peak=$base.Rows | Sort-Object -Property @{Expression={$_.Margin};Descending=$true}, Year | Select-Object -First 1
    [pscustomobject]@{ Id=$id; Base=$base.Price; Low=(Get-Valuation $id ($r-.01)).Price; High=(Get-Valuation $id ($r+.01)).Price; NoNew=(Get-Valuation $id $r $true).Price; Peak=(Get-Valuation $id $r $false $peak).Price; PeakYear=$peak.Year }
}
$baseValues['E']=Get-DealValue $r
$baseValues['F']=Get-Recovery $r
$weighted=0.
foreach ($id in $prob.Keys) {
    $p = if ($id -eq 'E') {$baseValues[$id]} else {$baseValues[$id].Price}
    $weighted += [double]$prob[$id]*$p
}
if (($prob.Values | Measure-Object -Sum).Sum -ne 1) {throw 'Probabilities must sum to one.'}

# Build reproducible schedules, with an unrounded row export for each standalone outcome.
$schedule = [System.Collections.Generic.List[string]]::new()
$null=$schedule.Add(('r {0:P2}; g {1:P2}; L {2:P3}; shares {3:N6}; cash {4:N3}; excess {5:N3}; start debt {6:N3}; WC / property / other / IC / book equity {7:N2} / {8:N2} / {9:N2} / {10:N2} / {11:N2}' -f $r,$g,$L,$shares,$asOfCash,$excessCash,$openingDebt,$opWC0,$opProperty0,$opOther0,$startCapital,($startCapital-$openingDebt)))
$q4Line = Get-Q4Line
$q4Ebit=$q4Line.Sales-$q4Line.UsCost-$q4Line.IntCost-$q4Line.RealCost-$q4Line.Corp-$q4Line.Sbc-$q4Line.CapexDA-$q4Line.OtherDA
$null=$schedule.Add(('Q4 forecast sales / EBIT: {0:N2} / {1:N2}; stub sales / EBIT: {2:N2} / {3:N2}; before-date delta cash after dividend: {4:N2}' -f $q4Line.Sales,$q4Ebit,($q4Line.Sales*$stub),($q4Ebit*$stub),($asOfCash-$q3.Cash)))
foreach ($id in $cases.Keys) {
   $v=$baseValues[$id]
   $v.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-annual.csv")
   $null=$schedule.Add(('### {0} {1}' -f $id,$v.Name))
   $null=$schedule.Add('| P | U.S./Intl/RE revenue | GAAP rev | U.S./Intl retail | U.S./Intl/RE net costs | HQ/SBC | EBIT (%) | Interest+fee/tax/NI | Capex/D&A/WC/other | Net invest/borrow | OCF/PV | WC/PP&E/other | Debt/equity |')
   $null=$schedule.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
   foreach ($x in $v.Rows) {
       $null=$schedule.Add(('| {0} | {1:F0}/{2:F0}/{3:F0} | {4:F0} | {5:F0}/{6:F0} | {7:F0}/{8:F0}/{9:F0} | {10:F0}/{11:F0} | {12:F0} ({13:P1}) | {14:F0}/{15:F0}/{16:F0} | {17:F0}/{18:F0}/{19:F0}/{20:F0} | {21:F0}/{22:F0} | {23:F0}/{24:F0} | {25:F0}/{26:F0}/{27:F0} | {28:F0}/{29:F0} |' -f $x.Year,$x.Us,$x.Int,$x.Real,$x.Sales,$x.UsRetail,$x.IntRetail,$x.UsCost,$x.IntCost,$x.RealCost,$x.Corp,$x.Sbc,$x.EBIT,$x.Margin,($x.Interest+$x.Fees),$x.Tax,$x.NI,$x.Capex,$x.DA,$x.WCChange,$x.Other,$x.NetInv,$x.Borrow,$x.CashFlow,$x.PV,$x.WC,$x.Property,$x.OtherCap,$x.Debt,$x.Eq))
   }
   $null=$schedule.Add(('P5/P10 gap {0:P1} / {1:P1}; P10 growth {2:P1}; P4-P5 US retail change {3:P1}, margin change {4:P1}; P11 sales / EBIT / NOPAT / interest / tax / NI / investment / borrow / OCF / TV / PV TV / PV 1-10 / price {5:F2} / {6:F2} / {7:F2} / {8:F2} / {9:F2} / {10:F2} / {11:F2} / {12:F2} / {13:F2} / {14:F2} / {15:F2} / {16:F2} / {17:F4}' -f ($v.Rows[4].Sales/$target5[$id]-1),($v.Rows[9].Sales/$target10[$id]-1),$v.Rows[9].Growth,($v.Rows[4].UsRetail/$v.Rows[3].UsRetail-1),($v.Rows[4].Margin-$v.Rows[3].Margin),$v.TS,$v.TEBIT,$v.TNOPAT,$v.TInterest,$v.TTax,$v.TNI,$v.TNetInv,$v.TBorrow,$v.TCash,$v.TV,$v.TPV,$v.PV,$v.Price))
   $null=$schedule.Add(('P11 investment bridge capex / D&A / dWC / other: {0:F2}/{1:F2}/{2:F2}/{3:F2}' -f $v.TCapex,$v.TDA,$v.TWC,$v.TOther))
   $prefix=0.; $lowCash=0.
   foreach ($point in $v.Rows) { $prefix += $point.CashFlow; $lowCash=[math]::Min($lowCash,$prefix) }
   $null=$schedule.Add(('Lowest cumulative cash flow {0:F2}; cash above minimum if retained through that point {1:F2}; last gross debt/(EBIT+D&A) {2:F2}' -f $lowCash,($excessCash+$lowCash),($v.Rows[-1].Debt/($v.Rows[-1].EBIT+$v.Rows[-1].DA))))
}
$null=$schedule.Add(('E: {0:F4}; F: EV {1:F0}, residual {2:F0}, PV of residual {3:F2}, per share {4:F4}; weighted {5:F4}' -f $baseValues.E,$baseValues.F.EV,$baseValues.F.Residual,$baseValues.F.RawPV,$baseValues.F.Price,$weighted))
$null=$schedule.Add('| ID | Base | -100 bp | +100 bp | No new borrowing | Peak ratios | Peak period |')
$null=$schedule.Add('|---|---:|---:|---:|---:|---:|---:|')
foreach ($v in $sensitivities) { $null=$schedule.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6} |' -f $v.Id,$v.Base,$v.Low,$v.High,$v.NoNew,$v.Peak,$v.PeakYear)) }
$null=$schedule.Add(('| E | {0:F2} | {1:F2} | {2:F2} | {0:F2} | {0:F2} | - |' -f $baseValues.E,(Get-DealValue ($r-.01)),(Get-DealValue ($r+.01))))
$null=$schedule.Add('| F | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | - |')
$schedule | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
$schedule
