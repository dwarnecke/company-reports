$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1') # Driver assumptions only. Never imports the model engine or its schedules.
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture
$commitment = 1.8
$q4Weight = 15./98
$fy27Weight = 350./364
$elapsed = 83./98
$loanFraction = $q3.DebtBook/($q3.DebtBook+$q3.Equity)
$baseWC = $minCash + 102.575 - 11.379 + 6.565 + 77.552 + 93.333 - 22.787 - 141.497 - 92.176
$wcToSales = .012+$minCash/2170.
$openingPPE = 881.879 + $elapsed*(33-28)
$openingOperatingCapital = $q3.DebtBook+$q3.Equity-($q3.Cash-$minCash)+$elapsed*(33-28+8+6-12)
$q4CashBeforeDebt = $q3.Cash + $elapsed*(65-33-8-6.5) - $q4.Dividend
$forecastWages = @(.029,.026,.024,.024,.029,.025,.022,.023,.023,.023)
$franchiseRatesC = @(.0018,.0019,.0015,.0012,.0012,.001,.0007,.0006,.0005,.0004)
$probability = [ordered]@{ A=.45d; B=.20d; C=.15d; D=.05d; E=.10d; F=.05d }
$researchTargets = @{ A=@(2400,2950); B=@(2650,3550); C=@(1950,2100); D=@(2500,3150) }

function Get-Stub {
    $advertUS = 2650*.0385
    $advertInt = 560*.018
    $us = 235 + 2650*.0392 + 20 + $advertUS
    $intl = 7 + 560*.037 + 2.5 + $advertInt
    $real = 57 + 1.2
    $usCost = 235*(.320+.330+.244)+4.5+23+$advertUS+24
    $intCost = 7.6+8.5+$advertInt
    $realCost = 30+13.5+4.5-6.5-3.7
    [ordered]@{ US=$us; Intl=$intl; RE=$real; USRetail=2885; IntlRetail=567; USCost=$usCost; IntlCost=$intCost; RECost=$realCost; HQ=41.; SBC=4.5; DAPPE=28.; DAOther=12.; Capex=33.; Other=14. }
}

function New-OperatingForecast([string]$Id) {
    $c=$cases[$Id]
    $stub=Get-Stub
    $uFrAuv=$baseAuFr; $uOwnAuv=$baseAuOwn; $estAuv=$baseIntLegacyAuv; $newAuv=$baseIntGrowthAuv; $ukAuv=$baseIntOwnAuv
    $uRetailPrevious=$baseAuFr*$baseUsUnits+$baseAuOwn*$baseUsOwnUnits
    $wage=1.
    foreach ($i in 0..9) {
        $uFrAuv *= (1+$c.Traffic[$i])*(1+$price[$i])
        $uOwnAuv *= (1+.82*$c.Traffic[$i])*(1+$price[$i])
        $frStores=$c.Fr[$i]; $ownStores=$c.Own[$i]
        if ($i -eq 4) {
            $cycleFactor = .892*$uRetailPrevious/($uFrAuv*$frStores+$uOwnAuv*$ownStores)
            $uFrAuv *= $cycleFactor
            $uOwnAuv *= $cycleFactor
        }
        $frRetail=$uFrAuv*$frStores; $ownRetail=$uOwnAuv*$ownStores
        $uRetail=$frRetail+$ownRetail
        $uRetailPrevious=$uRetail
        $estAuv *= 1+$c.IntComp[$i]
        $newAuv *= 1+.8*$c.IntComp[$i]
        $ukAuv *= 1+$c.IntComp[$i]
        $intFr = $estAuv*$c.IntLegacy[$i]+$newAuv*$c.IntGrowth[$i]
        $uk = $ukAuv*$baseIntOwnUnits
        $iRetail = $intFr+$uk
        $newOpenings = if ($i -eq 0) {$c.IntGrowth[0]-$baseIntGrowth} else {$c.IntGrowth[$i]-$c.IntGrowth[$i-1]}
        $royalty = if ($Id -eq 'C') {.0392-$franchiseRatesC[$i]} else {.0392}
        $usAd = if ($i -eq 0) {.0385*$frRetail} else {.0344*$frRetail}
        $intAd = .018*$intFr
        $us = $ownRetail + $frRetail*$royalty + ($frRetail*.00835+3.5)*$cycleFees[$i] + $usAd
        $intl = $uk + $intFr*(.037+.0055) + .030*$newOpenings + $intAd

        $footprint = $c.Property[$i]
        $rentIndex = [math]::Pow(1.018,$i)
        $collection = 1.-$cycleRent[$i]
        $real = ((59+110)*$rentIndex*$footprint + 66*(.93*$uRetail/10250+.07*$iRetail/2100))*$collection+3.5*$footprint*$rentIndex
        $wage *= 1+$forecastWages[$i]
        $labor = $ownStores*.37*$wage + .149*$ownRetail + .41*[math]::Max(0.,$ownRetail-$baseAuOwn*$ownStores*$wage)
        if ($Id -eq 'B') { $labor -= $ownRetail*[math]::Min($i+1,4)*.0011 }
        $occupancy = $ownStores*.318*[math]::Pow(1.019,$i+1) + .076*$ownRetail + (53./3)*$rentIndex*($ownStores/$baseUsOwnUnits)
        $franchiseField = 73*[math]::Pow(1.021,$i)+.00125*$uRetail
        if ($Id -eq 'C') { $franchiseField *= .91 }
        $franchiseField += .0014*[math]::Max(0.,$uRetail-10250)
        $usCost = $usAd + $ownRetail*($c.Food[$i]+$cycleFood[$i])+$labor+$occupancy+$franchiseField+[math]::Max($c.Support[$i],.0075*$uRetail)+$cycleSupport[$i]
        $intCost = $intAd+1.055*$uk+23*[math]::Pow(1.023,$i)+.007*$iRetail+.029*$newOpenings+.014*[math]::Max(0.,$iRetail-2100)
        $minFootprint = if ($Id -eq 'C') {.86-.018*$i} else {.94}
        $realCost = 173*$rentIndex*[math]::Max($minFootprint,$footprint)+16*[math]::Pow(1.022,$i)+$c.Claims[$i]-26.5*$footprint*$rentIndex*$collection-14.8*[math]::Pow(1.02,$i)
        $hq = $c.Corp[$i]+5+$cycleMarketing[$i]
        if ($Id -eq 'B' -and $i -eq 4) {$hq+=18}
        $line=[ordered]@{
            US=$us; Intl=$intl; RE=$real; USRetail=$uRetail; IntlRetail=$iRetail
            USCost=$usCost+$terminalCycleCost[$i]*$us; IntlCost=$intCost+$terminalCycleCost[$i]*$intl; RECost=$realCost+$terminalCycleCost[$i]*$real
            HQ=$hq; SBC=18*[math]::Pow(1.025,$i)
            DAPPE=92*[math]::Pow(.965,$i)+.26*$c.Capex[$i]; DAOther=[math]::Max(20,35-2*$i)+.72*$c.Cloud[$i]
            Capex=$c.Capex[$i]; Other=$c.Cloud[$i]+$c.Fund[$i]+$c.Transfers[$i]+8*[math]::Max(0.,$footprint-1)
        }
        if ($i -eq 0) {
            foreach ($key in @($line.Keys)) { $line[$key]=$line[$key]*$fy27Weight+$stub[$key]*$q4Weight }
            $line.Other += $c.Meritage
        }
        [pscustomobject]$line
    }
}

function Measure-Case {
    param([string]$Id,$Operations,[double]$Discount,[int]$Stage=4,[switch]$NoNew,$Peak)
    $case=$cases[$Id]
    $paymentShare = if ($Stage -ge 2) {1.} else {$elapsed}
    $balance = @($tranches | ForEach-Object {$_.Principal-$paymentShare*.25*$_.Installment})
    $coupon = @($tranches | ForEach-Object {$_.Coupon})
    $principalDue = @($tranches | ForEach-Object {$_.Installment})
    $growthBalance=0.
    $openDebt=($balance | Measure-Object -Sum).Sum
    $equity=$openingOperatingCapital-$openDebt
    $cash=$q4CashBeforeDebt-$paymentShare*$q4.ScheduledDebt
    $distributable = $cash-$minCash
    $wc=$baseWC; $ppe=$openingPPE; $otherCapital=$openingOperatingCapital-$baseWC-$openingPPE
    $credit=$taxCarry
    $pv=0.; $retained=$distributable; $minRetained=$retained
    $rows=foreach ($i in 0..9) {
        $year=$i+1
        $op=$Operations[$i]
        $interest=$commitment+$growthBalance*$case.RefiRate
        $pay=0.; $dueRefi=0.; $refinancingFees=0.
        $refinancingNotes=@()
        for ($j=0;$j -lt $balance.Count;$j++) {
            $interest += $coupon[$j]*$balance[$j]
            $scheduled=[math]::Min($balance[$j],$principalDue[$j])
            $balance[$j]-=$scheduled
            $pay+=$scheduled
            if ($tranches[$j].ARD -eq $year) {
                $dueRefi+=$balance[$j]
                $refinancingNotes+=$j
            }
        }
        if ($dueRefi -gt 0) {
            $netRefi=$dueRefi-$case.RefiPay[$i]
            $refinancingFees=.015*$netRefi
            foreach ($j in $refinancingNotes) {
                $balance[$j] *= $netRefi/$dueRefi
                $coupon[$j]=$case.RefiRate
                $principalDue[$j]=.01*$balance[$j]
            }
        }
        $sales=$op.US+$op.Intl+$op.RE
        $depreciation=$op.DAPPE+$op.DAOther
        $ebit=$sales-$op.USCost-$op.IntlCost-$op.RECost-$op.HQ-$op.SBC-$depreciation
        $capex=$op.Capex
        $closingWC=$sales*$wcToSales+$case.WCAdjust[$i]
        if ($null -ne $Peak -and $year -ge $Peak.Year) {
            $ebit=$sales*$Peak.Margin
            $capex=$sales*($Peak.Capex/$Peak.Revenue)
            $depreciation=$sales*($Peak.DA/$Peak.Revenue)
            $closingWC=$sales*($Peak.WC/$Peak.Revenue)
        }
        $taxable=$ebit-$interest-$refinancingFees
        $beforeCredit=[math]::Max(0.,$taxable*$taxRate)
        $creditUsed=[math]::Min($beforeCredit,[math]::Min($credit,$case.TaxCarryUse[$i]))
        if ($Stage -eq 0) {
            $beforeCredit=[math]::Max(0,$taxable*$taxRate)
            $creditUsed=[math]::Min($beforeCredit,[math]::Min($credit,$case.TaxCarryUse[$i]))
        }
        $credit-=$creditUsed
        $tax=$beforeCredit-$creditUsed
        $netIncome=$taxable-$tax
        $deltaWC=$closingWC-$wc
        $investment=$capex-$depreciation+$deltaWC+$op.Other
        $loan=if ($NoNew) {0.} else {[math]::Min($case.GrowthLend[$i],[math]::Max(0.,$loanFraction*$investment))}
        $growthBalance+=$loan
        $netBorrow=$loan-$pay-$case.RefiPay[$i]
        $owner=$netIncome-$investment+$netBorrow
        $pvCash=$owner/[math]::Pow(1+$Discount,$year)
        $pv+=$pvCash
        $retained+=$owner
        $minRetained=[math]::Min($minRetained,$retained)
        $closeDebt=$openDebt+$netBorrow
        $wc=$closingWC
        $daPhysical=$depreciation*$op.DAPPE/($op.DAPPE+$op.DAOther)
        $ppe+=$capex-$daPhysical
        $otherCapital+=$op.Other-($depreciation-$daPhysical)
        $equity+=$netIncome-$owner
        if ([math]::Abs($wc+$ppe+$otherCapital-$closeDebt-$equity) -gt .00001) {throw "Balance $Id $year"}
        if ([math]::Abs(($balance | Measure-Object -Sum).Sum+$growthBalance-$closeDebt) -gt .00001) {throw "Debt $Id $year"}
        [pscustomobject]@{
            Year=$year; US=$op.US; Intl=$op.Intl; RE=$op.RE; Revenue=$sales; USRetail=$op.USRetail; IntlRetail=$op.IntlRetail
            USCost=$op.USCost; IntlCost=$op.IntlCost; RECost=$op.RECost; HQ=$op.HQ; SBC=$op.SBC; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; Fees=$refinancingFees; Tax=$tax; NetIncome=$netIncome; Capex=$capex; DA=$depreciation; DeltaWC=$deltaWC; Other=$op.Other
            Invest=$investment; GrowthBorrowing=$loan; Borrow=$netBorrow; Owner=$owner; PV=$pvCash; WC=$wc; PPE=$ppe; OtherCapital=$otherCapital; OpenDebt=$openDebt; EndDebt=$closeDebt; Equity=$equity
        }
        $openDebt=$closeDebt
    }

    $last=$rows[-1]
    $terminalEbit=$last.EBIT*(1+$g)
    $terminalNopat=$terminalEbit*(1-$taxRate)
    $terminalInvest=$g/$Discount*$terminalNopat
    $terminalBorrow=if ($NoNew -or ($Stage -ge 4 -and $Id -eq 'C')) {0.} else {$loanFraction*$terminalInvest}
    $terminalInterest=$case.TerminalCoupon*$last.EndDebt+$commitment
    $terminalPretax=$terminalEbit-$terminalInterest
    $terminalTax=if ($Stage -eq 0) {[math]::Max(0,$terminalPretax*$taxRate)} else {[math]::Max(0.,$terminalPretax*$taxRate)}
    $terminalNI=$terminalPretax-$terminalTax
    $terminalOwner=$terminalNI-$terminalInvest+$terminalBorrow
    $gordon=$terminalOwner/($Discount-$g)
    $debtBridge=0.
    if ($Stage -ge 3) {
        if ($terminalEbit -le $terminalInterest -or $terminalEbit -le $case.TerminalCoupon*($terminalBorrow/$g)) {throw 'Terminal tax continuity needs an explicit forecast.'}
        # D(t) = (B/g)*(1+g)^(t-1) + (D10-B/g). The second component has flat interest.
        $legacyInterest = $case.TerminalCoupon*($last.EndDebt-$terminalBorrow/$g)+$commitment
        $debtBridge=(1-$taxRate)*$legacyInterest*(1/($Discount-$g)-1/$Discount)
    }
    $terminalValue=$gordon+$debtBridge
    if ($Stage -ge 3) {
        # Cross-check the closed form with cash interest on the year-by-year debt roll.
        $roll=$last.EndDebt
        $sum=0.
        for ($t=1;$t -le 500;$t++) {
            $scale=[math]::Pow(1+$g,$t-1)
            $profit=$terminalEbit*$scale-$case.TerminalCoupon*$roll-$commitment
            $yearlyBorrow=$terminalBorrow*$scale
            $cashFlow=$profit-[math]::Max(0.,$profit*$taxRate)-$terminalInvest*$scale+$yearlyBorrow
            $sum+=$cashFlow/[math]::Pow(1+$Discount,$t)
            $roll+=$yearlyBorrow
        }
        if ([math]::Abs($sum-$terminalValue) -gt .00001) {throw "Terminal debt interest check, $Id."}
    }
    $pvTerminal=$terminalValue/[math]::Pow(1+$Discount,10)
    [pscustomobject]@{
        Rows=@($rows); PerShare=($pv+$pvTerminal+$distributable)/$shares; PV=$pv; TerminalPV=$pvTerminal; Excess=$distributable; Debt10=$last.EndDebt
        TerminalSales=$last.Revenue*(1+$g); TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalNI=$terminalNI; TerminalInterest=$terminalInterest
        TerminalInvest=$terminalInvest; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; Gordon=$gordon; DebtBridge=$debtBridge; TV=$terminalValue
        CashCushion=$minRetained; OpeningDebt=($tranches.Principal | Measure-Object -Sum).Sum-$paymentShare*7.4375
    }
}

function Get-Transaction([double]$Discount) {
    $proceeds = 8.25/[math]::Pow(1+$Discount,1.25)
    for ($i=1;$i -le 4;$i++) {$proceeds+=.07/[math]::Pow(1+$Discount,$i/4.)}
    $proceeds
}

function Get-Distress([double]$Discount) {
    $residual=310.*7+125-125-2650-110
    $raw=$residual/[math]::Pow(1+$Discount,3)/$shares
    [pscustomobject]@{ Residual=$residual; Raw=$raw; Price=[math]::Max(0.,$raw) }
}

$independent=[ordered]@{}
$audit=[ordered]@{}
$sens=@{}
$detail=[Collections.Generic.List[string]]::new()
foreach ($id in $cases.Keys) {
    $ops=@(New-OperatingForecast $id)
    $chain=@(foreach ($stage in 0..4) {Measure-Case $id $ops $r $stage})
    $audit[$id]=$chain
    $revised=$chain[4]
    $independent[$id]=$revised.PerShare
    $peak=$revised.Rows | Sort-Object -Property @{Expression={$_.Margin};Descending=$true},Year | Select-Object -First 1
    $sens[$id]=@((Measure-Case $id $ops ($r-.01)).PerShare,(Measure-Case $id $ops ($r+.01)).PerShare,(Measure-Case $id $ops $r -NoNew).PerShare,(Measure-Case $id $ops $r -Peak $peak).PerShare)
    $revised.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-annual.csv")
    $detail.Add("### $id $($cases[$id].Name)")
    $detail.Add('')
    $detail.Add('| P | Revenue | EBIT | Interest/fees | Tax | Net income | Net investment | Net borrowing | Owner cash | PV | End debt |')
    $detail.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($x in $revised.Rows) {
        $detail.Add(('| {0} | {1:F2} | {2:F2} | {3:F2}/{4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f $x.Year,$x.Revenue,$x.EBIT,$x.Interest,$x.Fees,$x.Tax,$x.NetIncome,$x.Invest,$x.Borrow,$x.Owner,$x.PV,$x.EndDebt))
    }
    $detail.Add('')
    $detail.Add(('{0} baseline / F1 / F2 / F3 / F4 {1:F6}/{2:F6}/{3:F6}/{4:F6}/{5:F6}. P5/P10 revenue vs size {6:P2}/{7:P2}. P1/P2 earnings {8:F3}/{9:F3}. Retained cash cushion {10:F3}. Peak period {11}.' -f $id,$chain[0].PerShare,$chain[1].PerShare,$chain[2].PerShare,$chain[3].PerShare,$chain[4].PerShare,($revised.Rows[4].Revenue/$researchTargets[$id][0]-1),($revised.Rows[9].Revenue/$researchTargets[$id][1]-1),$revised.Rows[0].NetIncome,$revised.Rows[1].NetIncome,$revised.CashCushion,$peak.Year))
    $detail.Add(('P11 EBIT/NOPAT/interest/NI/invest/borrow/owner {0:F2}/{1:F2}/{2:F2}/{3:F2}/{4:F2}/{5:F2}/{6:F2}. Gordon/debt bridge/TV/PV terminal/PV explicit/excess {7:F2}/{8:F2}/{9:F2}/{10:F2}/{11:F2}/{12:F3}. Opening debt {13:F3}.' -f $revised.TerminalEbit,$revised.TerminalNopat,$revised.TerminalInterest,$revised.TerminalNI,$revised.TerminalInvest,$revised.TerminalBorrow,$revised.TerminalOwner,$revised.Gordon,$revised.DebtBridge,$revised.TV,$revised.TerminalPV,$revised.PV,$revised.Excess,$revised.OpeningDebt))
    $detail.Add('')
}
$independent.E=Get-Transaction $r
$independent.F=(Get-Distress $r).Price
$sens.E=@((Get-Transaction ($r-.01)),(Get-Transaction ($r+.01)),$independent.E,$independent.E)
$sens.F=@(0.,0.,0.,0.)
$values=[ordered]@{}
foreach ($id in $probability.Keys) {$values[$id]=[decimal]([math]::Round($independent[$id],2,[MidpointRounding]::AwayFromZero))}
$oldPrinted=[ordered]@{A=10.20d;B=15.58d;C=2.42d;D=10.34d;E=7.62d;F=0.00d}
function Sum-Weighted($x) {
    $total=0d
    foreach ($id in $probability.Keys) {$total+=$probability[$id]*[decimal]$x[$id]}
    $total
}
$weighted = Sum-Weighted $values
if (($probability.Values | Measure-Object -Sum).Sum -ne 1.) {throw 'Probability sum.'}
$stageWeight=foreach ($i in 0..4) {
    $v=[ordered]@{E=$values.E;F=$values.F}
    foreach ($id in $audit.Keys) { $v[$id]=[decimal]([math]::Round($audit[$id][$i].PerShare,2,[MidpointRounding]::AwayFromZero)) }
    Sum-Weighted $v
}
if ($stageWeight[0] -ne (Sum-Weighted $oldPrinted)) {throw 'Independent baseline and published outcome table differ.'}
$detail.Add(('Rebuilt stage weights from printed outcomes {0:F6}/{1:F6}/{2:F6}/{3:F6}/{4:F6}. Final unrounded {5:F6}.' -f $stageWeight[0],$stageWeight[1],$stageWeight[2],$stageWeight[3],$weighted,(Sum-Weighted $independent)))
$detail.Add(('E {0:F6}. F residual and raw per share {1:F2}/{2:F6}.' -f $independent.E,(Get-Distress $r).Residual,(Get-Distress $r).Raw))
$detail.Add('')
$detail.Add('| ID | Base | Minus 100 bp | Plus 100 bp | Without new borrowing | Peak |')
$detail.Add('|---|---:|---:|---:|---:|---:|')
foreach ($id in $probability.Keys) {$detail.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} |' -f $id,$values[$id],$sens[$id][0],$sens[$id][1],$sens[$id][2],$sens[$id][3]))}
$detail.Add('')
$detail.Add(('Raw effects for F1/F2/F3/F4 using printed-outcome weights {0:+0.000000;-0.000000;0.000000}/{1:+0.000000;-0.000000;0.000000}/{2:+0.000000;-0.000000;0.000000}/{3:+0.000000;-0.000000;0.000000}.' -f ($stageWeight[1]-$stageWeight[0]),($stageWeight[2]-$stageWeight[1]),($stageWeight[3]-$stageWeight[2]),($stageWeight[4]-$stageWeight[3])))
$names=[ordered]@{A=$cases.A.Name;B=$cases.B.Name;C=$cases.C.Name;D=$cases.D.Name;E='Negotiated Takeover';F='Parent Debt Restructuring'}
$jsonRows=foreach ($id in $probability.Keys) { '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $names[$id],$probability[$id],$values[$id] }
$json='['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')
$check = ConvertFrom-Json $json
$jsonWeight=0d
foreach ($x in $check) {$jsonWeight+=[decimal]$x.probability*[decimal]$x.fair_value}
if ($jsonWeight -ne $weighted) {throw 'Printed weighted value and json differ.'}
$detail | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')
$detail
$json
