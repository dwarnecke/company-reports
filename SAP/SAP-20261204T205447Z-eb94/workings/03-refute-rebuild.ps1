param([switch]$Schedules, [decimal]$Treasury = .0508d)

# Monetary figures are USD billions except the filed EUR inputs. Base is a fresh reconstruction.
$fx = 1.0801d
$erp = .0462d
$g = .035d
$r = $Treasury + $erp
$issued = 1228504232d
$treasuryShares = 60900000d
$repurchases = 27920628d
$reissued = 3000000d
$awardDilution = 7000000d
$ads = ($issued - $treasuryShares - $repurchases + $reissued + $awardDilution) / 1000000000d
$nominalEur = 8.550d
$equityEur = 46.461d
$liquidEur = 2.213d + $nominalEur
$minCash = 1.60d
$customerCash = .15d
$ventureEur = 6.716d
$ventureRealization = .75d
$techWolf = .20d
$q4BeforeDate = .45d * (10.0d - 7.968d)
$postSeptemberTrades = .53139966131d
$reserve = ($liquidEur + $q4BeforeDate - $postSeptemberTrades + $ventureEur * $ventureRealization) * $fx - $minCash - $customerCash - $techWolf
$debtOpen = $nominalEur * $fx
$bookCapital = ($equityEur + $nominalEur - $liquidEur - $ventureEur)*$fx + $minCash + $customerCash
$lendShare = $debtOpen / $bookCapital
$nonControlBook = .513d * $fx
$openingPpe = (4.549d - 1.735d) * $fx
$openingIntangibles = (31.216d + 2.796d)*$fx + $techWolf
$openingCommissions = 5.25d*$fx
$openingWorking = $bookCapital + $techWolf - $openingPpe - $openingIntangibles - $openingCommissions
$residualWorking = $openingWorking - $minCash - (7.139d - 3.003d - 8.371d)*$fx

# Dollar-denominated FY26 opening streams inferred from filed 9M EUR and the recorded Q4 estimate.
# Stream order is private, public, adjacent cloud, data, license, support, and total service.
$filedYtd = @(10.950d,4.490d,2.249d,1.222d,.395d,7.342d,3.055d)
$forecastQ4 = @(4.480d,1.160d,.800d,.440d,.500d,2.400d,1.180d)
$annivRemainder = 27d/92d
$start = for ($i=0; $i -lt 7; $i++) { ($filedYtd[$i]+$forecastQ4[$i])*$fx }
$fy26 = 0d
foreach ($piece in $start) { $fy26 += $piece }

# Transcribed phase inputs from the model driver block, in periods 1, 5 and 10.
# No model valuation function, forecast row or printed result is used to produce the estimates.
$assumptions = [ordered]@{
  A=@{P=.55d; Target=@(68d,95d); Moat=$true; Mig=@(.18d,.18d,.10d); Lost=@(.035d,.035d,.04d); Pvt=@(.055d,.048d,.037d); Pub=@(.09d,.085d,.045d); Price=@(.035d,.036d,.015d); Attach=@(.02d,.02d,0d); Data=@(.15d,.105d,.045d); Staff=@(.012d,.02d,.012d); Util=@(.735d,.76d,.76d); Lic=@(-.12d,-.09d,-.04d); Cloud=@(.256d,.248d,.235d); Legacy=@(.114d,.12d,.13d); Service=@(.772d,.745d,.73d); RD=@(.18d,.168d,.165d); Selling=@(.224d,.198d,.188d); HQ=@(.043d,.041d,.04d); Capex=@(.022d,.023d,.024d); DA=@(.025d,.026d,.026d); MA=@(.015d,.011d,.009d); Contract=.188d; Bill=.235d; AR=.151d; Spread=0d}
  B=@{P=.20d; Target=@(78d,124d); Moat=$true; Mig=@(.19d,.20d,.09d); Lost=@(.030d,.03d,.04d); Pvt=@(.064d,.07d,.024d); Pub=@(.10d,.10d,.042d); Price=@(.04d,.04d,.014d); Attach=@(.023d,.028d,.005d); Data=@(.16d,.12d,.043d); Staff=@(.024d,.034d,.015d); Util=@(.735d,.773d,.776d); Lic=@(-.135d,-.105d,-.05d); Cloud=@(.26d,.26d,.26d); Legacy=@(.116d,.125d,.135d); Service=@(.78d,.75d,.728d); RD=@(.186d,.183d,.1775d); Selling=@(.225d,.203d,.195d); HQ=@(.045d,.042d,.04d); Capex=@(.025d,.032d,.03d); DA=@(.026d,.028d,.031d); MA=@(.026d,.027d,.014d); Contract=.191d; Bill=.221d; AR=.160d; Spread=0d}
  C=@{P=.15d; Target=@(49d,51d); Moat=$false; Mig=@(.157d,.098d,.042d); Lost=@(.05d,.10d,.09d); Pvt=@(.039d,-.026d,.012d); Pub=@(.075d,.025d,.035d); Price=@(.024d,.002d,.015d); Attach=@(.005d,-.035d,0d); Data=@(.105d,.015d,.038d); Staff=@(.004d,-.026d,.006d); Util=@(.72d,.685d,.713d); Lic=@(-.15d,-.14d,-.085d); Cloud=@(.26d,.286d,.276d); Legacy=@(.12d,.148d,.155d); Service=@(.785d,.822d,.797d); RD=@(.182d,.192d,.173d); Selling=@(.229d,.246d,.224d); HQ=@(.045d,.053d,.047d); Capex=@(.021d,.021d,.021d); DA=@(.025d,.026d,.025d); MA=@(.016d,.011d,.007d); Contract=.175d; Bill=.178d; AR=.175d; Spread=.0125d}
  D=@{P=.09d; Target=@(55d,69d); Moat=$true; Mig=@(.125d,.097d,.067d); Lost=@(.064d,.098d,.075d); Pvt=@(.038d,.024d,.026d); Pub=@(.073d,.065d,.043d); Price=@(.028d,.020d,.018d); Attach=@(.01d,0d,.005d); Data=@(.12d,.065d,.045d); Staff=@(.004d,.006d,.009d); Util=@(.72d,.718d,.735d); Lic=@(-.107d,-.10d,-.065d); Cloud=@(.259d,.270d,.251d); Legacy=@(.117d,.15d,.147d); Service=@(.777d,.794d,.759d); RD=@(.179d,.18d,.17d); Selling=@(.225d,.22d,.205d); HQ=@(.044d,.047d,.042d); Capex=@(.022d,.023d,.023d); DA=@(.025d,.025d,.025d); MA=@(.013d,.009d,.008d); Contract=.18d; Bill=.212d; AR=.16d; Spread=.005d}
}

function Interpolate($path, [int]$t) {
    if ($t -lt 6) {
        [decimal]$part = ($t-1)/4d
        return $path[0]*(1d-$part)+$path[1]*$part
    }
    [decimal]$part = ($t-5)/5d
    return $path[1]*(1d-$part)+$path[2]*$part
}

function Rebuild([string]$id, [decimal]$discount, [bool]$newBorrowing, [bool]$freeze) {
    $c = $assumptions[$id]
    $prevAccounting = $start
    $prevGroup = $fy26
    $private = 16d; $public = 42d; $legacy = 25d; $fte = 16.5d
    $privatePrice = $start[0]/$private
    $publicPrice = $start[1]/$public
    $legacyPrice = $start[5]/$legacy
    $serviceRate = $start[6]/($fte*.74d)
    $attachment = $start[2]/($start[0]+$start[1])
    $baseData = $start[3]
    $wc = $openingWorking; $contract = $openingCommissions
    $ppe = $openingPpe; $intang = $openingIntangibles
    $debt = $debtOpen; $common = $bookCapital+$techWolf-$debt-$nonControlBook
    $invested = $ppe+$intang+$contract+$wc
    $discountDivisor = 1d
    $pv = 0d
    $maxError = 0d
    $leverage = if ($newBorrowing) { $lendShare } else { 0d }
    $rows = for ($t=1; $t -le 10; $t++) {
        $fade = ($t-1)/9d
        $moved = $legacy*(Interpolate $c.Mig $t)
        $private += $private*(Interpolate $c.Pvt $t)+$moved*.73d
        $public += $public*(Interpolate $c.Pub $t)+$moved*.27d
        $legacy = $legacy*(1d-(Interpolate $c.Lost $t))-$moved
        $price = Interpolate $c.Price $t
        $privatePrice += $privatePrice*$price
        $publicPrice += $publicPrice*$price*.85d
        $legacyPrice *= 1.02d
        $fte *= 1d+(Interpolate $c.Staff $t)
        $serviceRate *= 1.025d
        $attachment *= 1d+(Interpolate $c.Attach $t)
        $baseData *= 1d+(Interpolate $c.Data $t)
        $additionalData = 0d
        if ($id -eq 'B') {
            $additionalData = (Interpolate @(.9d,17d,36d) $t)*(Interpolate @(.20d,.25d,.29d) $t)
        }
        $pr = $private*$privatePrice
        $pu = $public*$publicPrice
        $accounting = @($pr,$pu,(($pr+$pu)*$attachment),($baseData+$additionalData),($prevAccounting[4]*(1d+(Interpolate $c.Lic $t))),($legacy*$legacyPrice),($fte*$serviceRate*(Interpolate $c.Util $t)))
        $recognized = for ($j=0; $j -lt 7; $j++) {
            $q4Fraction = $forecastQ4[$j]/($filedYtd[$j]+$forecastQ4[$j])
            $accounting[$j] + ($prevAccounting[$j]-$accounting[$j])*$q4Fraction*$annivRemainder
        }
        $prevAccounting = $accounting
        $cloud = $recognized[0]+$recognized[1]+$recognized[2]+$recognized[3]
        $support = $recognized[4]+$recognized[5]
        $services = $recognized[6]
        $sales = $cloud+$support+$services
        $productCosts = $cloud*(Interpolate $c.Cloud $t)+$support*(Interpolate $c.Legacy $t)+$services*(Interpolate $c.Service $t)
        $totalOpex = $sales*((Interpolate $c.RD $t)+(Interpolate $c.Selling $t)+(Interpolate $c.HQ $t))
        $ebit = $sales-$productCosts-$totalOpex
        $capex = $sales*(Interpolate $c.Capex $t)
        $da = $sales*(Interpolate $c.DA $t)
        $endWC = ($minCash+$residualWorking)*$sales/$fy26 + $sales*(.158d+($c.AR-.158d)*$fade) - $productCosts*.277d - ($cloud*(.234d+($c.Bill-.234d)*$fade)+$support*.20d)
        if ($t -eq 5) { $hold = @{EBIT=$ebit/$sales; Capex=$capex/$sales; DA=$da/$sales; WC=$endWC/$sales} }
        if ($freeze -and $t -gt 5) {
            $ebit = $sales*$hold.EBIT; $capex = $sales*$hold.Capex; $da = $sales*$hold.DA; $endWC=$sales*$hold.WC
        }
        $endContract = $cloud*(.199d+($c.Contract-.199d)*$fade)
        $acquisitions = $sales*(Interpolate $c.MA $t)
        $endPpe = $ppe+.88d*$capex-.58d*$da
        $endIntang = $intang+.12d*$capex-.42d*$da+$acquisitions
        $endCapital = $endWC+$endContract+$endPpe+$endIntang
        $netInvestment = $endCapital-$invested
        $cashInvestment = $capex-$da+($endWC-$wc)+($endContract-$contract)+$acquisitions
        $error = [math]::Abs($netInvestment-$cashInvestment)
        if ($error -gt $maxError) { $maxError=$error }
        $interestRate = .0425d+$fade*$c.Spread
        $tax = Interpolate @(.287d,.276d,.270d) $t
        $interest = $debt*$interestRate
        $ni = ($ebit-$interest)*(1d-$tax)*.99d
        $borrow = $leverage*$netInvestment
        $ownerCash = $ni-$netInvestment+$borrow
        $debt += $borrow
        $common += $ni-$ownerCash
        $balance = [math]::Abs($endCapital-$debt-$common-$nonControlBook)
        if ($balance -gt $maxError) { $maxError=$balance }
        $discountDivisor *= 1d+$discount
        $pv += $ownerCash/$discountDivisor
        [pscustomobject]@{T=$t; Rev=$sales; Growth=$sales/$prevGroup-1d; EBIT=$ebit; NI=$ni; WC=$endWC; Investment=$netInvestment; Owner=$ownerCash; Capital=$endCapital; Debt=$debt; Common=$common; Rate=$interestRate; Tax=$tax; FY=$accounting}
        $prevGroup = $sales
        $wc=$endWC; $contract=$endContract; $ppe=$endPpe; $intang=$endIntang; $invested=$endCapital
    }
    $last = $rows[9]
    $marginal = if ($c.Moat) { .14d } else { $discount }
    $nopat = $last.EBIT*(1d+$g)*(1d-$last.Tax)
    $terminalInvestment = $nopat*$g/$marginal
    $netTerminal = ($nopat-$last.Debt*$last.Rate*(1d-$last.Tax))*.99d
    $terminalOwner = $netTerminal-$terminalInvestment*(1d-$leverage)
    $terminalValue = $terminalOwner/($discount-$g)
    $unfloored = ($pv+$terminalValue/$discountDivisor+$reserve)/$ads
    if ($maxError -gt .000000001d) { throw "Investment or balance check failed: $id $maxError" }
    return [pscustomobject]@{Fair=[math]::Max(0d,$unfloored); Raw=$unfloored; Rows=$rows; Nopat=$nopat; TermInv=$terminalInvestment; TermOwner=$terminalOwner; TV=$terminalValue; TVPV=$terminalValue/$discountDivisor; PV=$pv; Balance=$maxError; Discount=1d/$discountDivisor; TerminalR=$marginal}
}

if (121d / (1.1d*1.1d) -ne 100d -or 100d*$fx -ne 108.01d) { throw 'Known arithmetic check failed' }
$failGross = (.25d*$liquidEur + .42d*7.139d + .45d*$ventureEur + .35d*(4.549d-1.735d) + .35d*2.796d)*$fx+1.5d
$failClaims = (8.550d+1.735d+3.003d+.737d+2.152d)*$fx+2d
$failDivisor=1d
for ($t=1; $t -le 5; $t++) { $failDivisor*=1d+$r }
$failRaw=($failGross-$failClaims)/$failDivisor/$ads
$failFair=[math]::Max($failRaw,0d)
'Base Treasury {0:P2}; rates {1:P2}; shares {2:N9}; excess {3:N6}; invested capital {4:N6}; debt share {5:P6}; FY26 {6:N5}' -f $Treasury,$r,$ads,$reserve,$bookCapital,$lendShare,$fy26
'TTM revenue {0:N6}; consolidated income {1:N6}; parent income {2:N6}' -f ((36.800d+29.703d-27.116d)*$fx),((7.326d+6.424d-5.596d)*$fx),((7.161d+6.360d-5.481d)*$fx)
$results = [ordered]@{}
$weighted=0d; $weightedPrinted=0d; $totalProbability=.01d
$wRev1=0d; $wRev2=0d; $wNi1=0d; $wNi2=0d
foreach ($id in $assumptions.Keys) {
    $x=Rebuild $id $r $true $false
    $minus=Rebuild $id ($r-.01d) $true $false
    $plus=Rebuild $id ($r+.01d) $true $false
    $noDebt=Rebuild $id $r $false $false
    $noFade=Rebuild $id $r $true $true
    $rows=$x.Rows
    $p=$assumptions[$id].P
    $two = [math]::Round($x.Fair,2,[MidpointRounding]::AwayFromZero)
    $weighted += $p*$x.Fair
    $weightedPrinted += $p*$two
    $totalProbability += $p
    $wRev1 += $p*$rows[0].Rev; $wRev2 += $p*$rows[1].Rev
    $wNi1 += $p*$rows[0].NI; $wNi2 += $p*$rows[1].NI
    $results[$id]=$x
    '{0}: value {1:N6}; P1 Rev/NI {2:N5}/{3:N5}; P2 Rev/NI {4:N5}/{5:N5}; P5 Rev {6:N5}; P10 Rev {7:N5}; P10 growth {8:P4}; balance {9:E2}' -f $id,$x.Fair,$rows[0].Rev,$rows[0].NI,$rows[1].Rev,$rows[1].NI,$rows[4].Rev,$rows[9].Rev,$rows[9].Growth,$x.Balance
    '   PV explicit {0:N6}; NOPAT {1:N6}; Term investment {2:N6}; Term owner {3:N6}; TV {4:N6}; PVTV {5:N6}; DF {6:N8}; sensitivities {7:N2} / {8:N2} / {9:N2} / {10:N2}' -f $x.PV,$x.Nopat,$x.TermInv,$x.TermOwner,$x.TV,$x.TVPV,$x.Discount,$minus.Fair,$plus.Fair,$noDebt.Fair,$noFade.Fair
    if ($Schedules) {
        foreach ($row in $rows) {
            '| {0} | {1} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} |' -f $id,$row.T,$row.Rev,$row.EBIT,$row.NI,$row.Owner,$row.Capital,$row.Debt,$row.Common
        }
    }
}
if ($totalProbability -ne 1d) { throw 'Probability check failed' }
'E: proceeds {0:N6}; senior {1:N6}; unfloored {2:N6}; common recovery {3:N2}' -f $failGross,$failClaims,$failRaw,$failFair
'Weighted P1 Rev/NI {0:N6}/{1:N6}; P2 Rev/NI {2:N6}/{3:N6} (E assigned no operating forecast)' -f $wRev1,$wNi1,$wRev2,$wNi2
'Weighted {0:N7}; weighted using printed values {1:N7}; probability {2:N2}' -f ($weighted+.01d*$failFair),($weightedPrinted+.01d*[math]::Round($failFair,2)),$totalProbability
