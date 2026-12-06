param([switch]$Detail)

$ErrorActionPreference = 'Stop'
$cad = 1.4275d
$rate = .0493d + .0441d
$ret = .1038d
$tax = .267d
$tu = 1615d
$ids = @('W1','W2','W3','W4','W5','W6')
$odds = @(0.35d,0.20d,0.20d,0.15d,0.05d,0.05d)
$trend = @(0.019d,0.020d,0.013d,0.020d,0.017d)

function Money([decimal]$c) { $c / $cad }
function Total($a) {
    $sum = 0d
    foreach ($x in $a) { $sum += [decimal]$x }
    $sum
}
function Discount([decimal]$amount, [decimal]$r, [int]$t) {
    for ($n=0; $n -lt $t; $n++) { $amount /= (1 + $r) }
    $amount
}
function P($knots,[int]$t) {
    $dates = @(1,3,5,10)
    for ($j=1; $j -lt $dates.Length; $j++) {
        if ($t -le $dates[$j]) {
            $left = [decimal]$knots[$j-1]
            $right = [decimal]$knots[$j]
            return ($left * ($dates[$j]-$t) + $right * ($t-$dates[$j-1])) / ($dates[$j]-$dates[$j-1])
        }
    }
    throw "Unsupported period $t"
}
if ((Discount 121 .10 2) -ne 100 -or (Total $odds) -ne 1) { throw 'Known-answer or probability check failed' }

# Filing operands, in CAD millions. FY2025, nine months 2026, nine months 2025.
$reported = [ordered]@{
    Revenue=@(20346,14929,15116); Service=@(18012,13407,13441)
    EBIT=@(2363,-1286,1669); NetIncome=@(777,-2346,487); CommonIncome=@(1113,-2371,821)
    DA=@(4059,3010,3007); CashCapex=@(2515,1950,1886); CapexAdds=@(2566,2030,1917)
    WorkingInv=@(105,-507,-68); SBC=@(176,138,144); Spectrum=@(0,373,0); Acquisitions=@(531,0,464)
    AmortizableAdds=@(1025,775,705); SoftwarePlaced=@(850,552,504); ContractAdd=@(560,409,393)
    ContractAmort=@(444,461,321); OCF=@(4866,3877,3736); Impairment=@(500,2935,500)
    Restructuring=@(432,715,339); AdjEBITDA=@(7354,5374,5515)
}
$q3Sales = @(5273,1423,3536,473,382,272,1586,1984)
$decAnchor = @(1790,590,1195,155,118,105,550,650)
$salesYear = for ($i=0; $i -lt 8; $i++) { Money ($q3Sales[$i]+$decAnchor[$i]) }
$sepCash = Money 1308
$reserve = Money (650+100)
$workingAssets = Money (3569+280+458+441+330+512+267+571+401+55+13)
$workingPayables = Money (3903+117+951+455-187+22+920)
$longOper = Money (1486+82+152-538+52-1025+98-4416)
$goodwill = Money 8097
$spectrumDebt = Money 469
$purchased = (Money (18115-3027+19799)) - $spectrumDebt
$funding = (Money (31360-3238-920)) - $spectrumDebt
$minorities = Money 808
$financialClaim = Money 239
$financialAssets = Money (100+673+253+201+153-13+31-98)
$sepCapital = $reserve + $workingAssets - $workingPayables + $longOper + $goodwill + $purchased
$share = $funding / $sepCapital

$estimateEbit = Money (1745-185-15-184-900)
$estimateDa = Money 900
$estimateCapex = Money 600
$estimateTax = Money 40
$estimateWorking = Money 75
$estimateInterest = $funding*.051d/4
$yearlyAmort = Money 53
$estimateOwner = $estimateEbit-$estimateInterest-$estimateTax-(Money 6)+$estimateDa-$estimateCapex-$estimateWorking-$yearlyAmort/4
$octNov = 2d/3
$cash = $sepCash + $octNov*$estimateOwner - (Money 270)
$surplus = $cash - $reserve + $financialAssets - $financialClaim
$startAsset = $workingAssets + $octNov*$estimateWorking
$startProductive = $purchased + $octNov*($estimateCapex-$estimateDa+$yearlyAmort/4)
$waRate = $workingAssets/(Total $salesYear)
$wlRate = $workingPayables/(Total $salesYear)

# Forecast knots transcribed from the Model document. Each colon pair in a
# compound stream gives the volume and price/mix growth rates for that knot.
$salesKnots = @{
 W1=@('2:-.8 2.1:.5 1.8:.7 1.4:.6','0 1 1 1.3','2:-.3 2.7:.5 2.2:.5 1.8:.7','-6 -5 -4 -3','-2 0 1 1.5','4 5 4 3','2.5:2 2.8:1.7 2.6:1.4 1.6:1.1','-4 1 2 1.5')
 W2=@('2:-.8 2:.5 1.8:.7 1.4:.6','0 1 1 1.3','2:-.3 2.5:.5 2.2:.5 1.8:.7','-6 -5 -4 -3','-2 0 1 1.5','4 6 5 3','3:2 3.5:2.5 3:2 2:1.1','-4 1.5 2.5 1.7')
 W3=@('1.9:-1.2 1.8:-.6 1.7:-.2 1.4:.4','-.5 0 .5 1','1.6:-1.1 1.4:-2.4 1.3:-1.3 1.4:-.2','-6.5 -6 -5 -4','-2.5 -1 0 1','4 5 4 3','2.5:2 3:2 2.5:1.5 1.6:1.1','-4.5 .5 1.5 1.2')
 W4=@('1.9:-.8 2:.3 1.9:.6 1.4:.6','0 1 1 1.3','2:-.6 2.2:.4 2.1:.4 1.7:.7','-6 -5 -4 -3','-2 0 1 1.5','4 5 4 3','2.5:2 3:2 2.8:1.7 1.9:1.1','-4 1 2 1.5')
 W5=@('2:-.8 2:.4 1.8:.7 1.4:.6','0 1 1 1.3','2:-.3 2.5:.5 2.2:.5 1.7:.7','-6 -5 -4 -3','-2 0 1 1.5','4 5 4 3','2:1.5 -1.3:-.7 0:-.5 1.1:.5','-4 1 2 1.5')
}
# Gross contribution TTech/Health/Digital, cash overhead, D&A, capex,
# recurring other capex, NWC multiplier, and financing interest.
$unitCosts = @{
 W1=@('69 69.8 70 69.6','53.7 54.5 55 54.5','36 36.5 37.5 37','33.5 31.8 31.6 32','17.7 16.4 15.3 12.8','13 12.8 13 13.9','.65 .85 .95 1.1','1 1 1 1','5.10 5.06 5.05 5.05')
 W2=@('69 69.6 70 69.6','53.7 55 56 55.5','36 37 38 37.5','33.5 32 31.5 31.7','17.7 16.6 15.5 13','13.1 13 13.2 14.5','.65 .9 1 1.1','1 1 1 1','5.10 5.15 5.18 5.15')
 W3=@('68.5 67.4 66.3 66','53.7 54.5 55 54.5','35.5 36 36.5 36.5','33.7 32.7 31.9 31.7','18 17 16 13.5','13.1 13 13.2 13.8','.7 .9 1 1.05','1 1.03 1.06 1.06','5.20 5.40 5.55 5.55')
 W4=@('69 69.1 69.7 69.4','53.7 54.5 55.5 55','36 36.5 37.5 37','33.6 32.3 31.9 32','17.7 16.6 15.5 13','13.1 13 13.2 15.6','.65 .9 1 1.1','1 1 1 1','5.10 5.17 5.20 5.20')
 W5=@('69 69.6 70 69.6','53 49.5 47 47.5','36 36.5 37.5 37','33.7 32.4 31.9 32','17.75 16.7 15.6 13','13.3 13.3 13.4 14.05','.7 .9 1 1.05','1 1.03 1.07 1.07','5.15 5.23 5.28 5.28')
}
$buyerSales = @(1930,1285,745,208,610,235,790,-115)
$buyerTtmSales = Money (4290.1+1546.3)
$buyerTtmEbitda = Money (1910.7+610.4)
$buyerRates = @('6.5 5 3.8 2.6','3 2.8 2.6 2.3','-1.4 -1.7 -1.8 -1','-9 -8 -6 -4','1.5 2 1.5 1.5','6 4 3 2','1.5 1 1 1.2','2 2 2 1.5')
$buyerAsset = Money (1088.1+92.5+380.6+195.3)
$buyerLiab = Money (1150.1+376.5+63.2)
$buyerOwned = Money (3219.2+3666+30-80)
$buyerOther = Money (51.1+778-911.5-384)
$buyerReserve = Money 125
$buyerGoodwill = Money 2891.9
$buyerDebt = Money (645.8+204.9+5703.3-300-80)
$buyerNci = Money 242.1
$buyerSurplus = Money (135.3-125)
$bidCash = Money 6.35
$bidShares = .17d
$combinedShares = 229.4d + $bidShares*$tu
$operSynergies = @(0,0,0,30,60,80,80,80,80,80,80)
$capexSynergies = @(0,0,0,35,75,117.5,117.5,117.5,117.5,117.5,117.5)
$combineCosts = @(0,0,0,95,55,25,0,0,0,0,0)
$separationCosts = @(0,0,55,35,20,10,0,0,0,0,0)
$cashRelief = @(0,90,50,20,0,0,0,0,0,0,0)
$spotLeverageLimit = 4.25d
$reportedPairDebt = Money (25981+6781.4)
$reportedPairEbitda = Money (7213+2521.1)

function RevenueFactor($stream,[int]$t) {
    $quarters = $stream.Split(' ')
    $v = foreach ($knot in $quarters) { $knot.Split(':')[0] }
    $z = foreach ($knot in $quarters) {
        $k = $knot.Split(':')
        if ($k.Count -gt 1) { $k[1] } else { 0 }
    }
    (1+(P $v $t)/100)*(1+(P $z $t)/100)
}

function Simulate([int]$which,[decimal]$r,[int]$corrections=0,[switch]$NoDraw,[switch]$Freeze,[switch]$BenchmarkFloor) {
    $id=$ids[$which]
    if ($id -eq 'W6') {
        $annual = Money (2500*(1-$tax)+3000-2850-250)
        $estate = $annual/$r + (Money 1350)
        $shortfall = $estate-$funding-$minorities-$financialClaim-$spectrumDebt-(Money 450)
        $price = (Discount $shortfall $r 3)/$tu
        return @{ Price=[math]::Max(0d,$price); Raw=$price; Estate=$estate; Rows=@() }
    }
    $g=$trend[$which]
    $startRun=$salesYear.Clone()
    $buyerRun=@($buyerSales | ForEach-Object { Money $_ })
    $buyerBase=Total $buyerRun
    $A=$startAsset
    $B=$workingPayables
    $PP=$startProductive
    $GW=$goodwill
    $cashRequired=$reserve
    $otherCapital=$longOper
    $debt=$funding
    $minority=$minorities
    $equity=$cashRequired+$A-$B+$PP+$GW+$otherCapital-$debt-$minority
    $spectrum=$spectrumDebt-$yearlyAmort/6
    $cashDebt=$bidCash*$tu
    if ($NoDraw) { $cashDebt=0d }
    $payoff=$bidCash
    if ($NoDraw) { $payoff*=(229.4d/$combinedShares) }
    $ledger=[System.Collections.Generic.List[object]]::new()
    $terminalRate=$ret
    if ($BenchmarkFloor) { $terminalRate=$rate }
    for ($t=1; $t -le 10; $t++) {
        for ($i=0; $i -lt 8; $i++) {
            $startRun[$i] *= RevenueFactor $salesKnots[$id][$i] $t
            $buyerRun[$i] *= RevenueFactor $buyerRates[$i] $t
        }
        $knots = foreach ($curve in $unitCosts[$id]) { P ($curve.Split(' ')) $t }
        $core=Total $startRun[0..5]
        $health=$startRun[6]
        $digital=$startRun[7]
        $standalone=$core+$health+$digital
        $gross=($core*$knots[0]+$health*$knots[1]+$digital*$knots[2])/100
        $oh=$standalone*$knots[3]/100
        $sbc=$standalone*.0085d
        $da=$standalone*$knots[4]/100
        $capex=$standalone*$knots[5]/100
        if ($id -eq 'W1' -and $t -ge 2) {
            $sold=.45d*$health
            $health-=$sold
            $standalone-=$sold
            $gross-=$sold*$knots[1]/100
            $oh+= (Money $separationCosts[$t])-.29d*$sold
            $sbc-=.0085d*$sold
            $da-=$sold*100/980
            $capex-=$sold*60/980
        }
        $other=$standalone*$knots[6]/100
        $buyers=0d
        $buyerOpAsset=0d
        $buyerOpLiab=0d
        $parentRate=$knots[8]/100
        $interest=$debt*$parentRate
        $nciProfit=Money 24
        if ($id -eq 'W4' -and $t -ge 3) {
            $buyers=(Total $buyerRun)-(Money 100)*(1+$g*($t-3))
            $gross+=.60d*$buyers
            $oh+=($buyers*((P @(16.4,16,15.8,16.5) $t)/100+.025d))+(Money ($combineCosts[$t]-$operSynergies[$t]))
            $sbc+=.004d*$buyers
            $da+=$buyers*(P @(12.8,12.6,12.3,11.7) $t)/100
            $capex+=$buyers*(P @(12.5,12.4,12.6,12.65) $t)/100-(Money $capexSynergies[$t])
            $other+=.008d*$buyers
            $buyerOpAsset=$buyerAsset*$buyers/$buyerBase
            $buyerOpLiab=$buyerLiab*$buyers/$buyerBase
            $interest+=$buyerDebt*(.045d-$parentRate)+$cashDebt*(.065d-$parentRate)
            $nciProfit+=Money 15
        }
        $nciProfit*=1+$g*($t-1)
        $revenue=$standalone+$buyers
        $op=$gross-$oh-$sbc-$da
        $levy=Money $cashRelief[$t]
        if ($id -eq 'W5') { $levy*=.75d }
        if ($id -eq 'W1' -and $t -ge 2) { $levy*=.85d }
        $taxStub=0d
        if ($t -eq 1) {
            $revenue=($revenue*11+(Money (Total $decAnchor))*4)/12
            $op=($op*11+$estimateEbit*4)/12
            $da=($da*11+$estimateDa*4)/12
            $capex=($capex*11+$estimateCapex*4)/12
            $other*=11d/12
            $taxStub=($estimateTax-($estimateEbit-$estimateInterest)*$tax)/3
            if ($corrections -ge 1) { $interest=($interest*11+$estimateInterest*4)/12 }
        }
        $spectrumStep=[math]::Min($spectrum,$yearlyAmort)
        $spectrum-=$spectrumStep
        $other+=$spectrumStep
        $nextA=$standalone*($waRate+($knots[7]-1)*($waRate-$wlRate))+$buyerOpAsset
        $nextB=$standalone*$wlRate+$buyerOpLiab
        if ($Freeze -and $t -gt 5) {
            $ref=$ledger[4]
            $mult=$revenue/$ref.Sales
            $op=$ref.Ebit*$mult
            $da=$ref.Da*$mult
            $capex=$ref.Capex*$mult
            $nextA=$ref.WorkAssets*$mult
            $nextB=$ref.WorkLiab*$mult
        }
        $beforeTax=$op-$interest
        $cashTax=[math]::Max(0d,[math]::Max(0d,$beforeTax*$tax)-$levy+$taxStub)
        $ni=$beforeTax-$cashTax-$nciProfit
        $wc=($nextA-$nextB)-($A-$B)
        $net=$capex+$other+$wc-$da
        $credit=$share*$net
        if ($NoDraw -and $credit -gt 0) { $credit=0d }
        $fcfe=$ni+$da-$capex-$wc-$other+$credit
        $A=$nextA
        $B=$nextB
        $PP+=$capex+$other-$da
        $debt+=$credit
        $equity+=$ni-$fcfe
        if ($id -eq 'W1' -and $t -eq 1) {
            $PP-=Money 700
            $GW-=Money 470
            $debt-=Money 1080
            $equity+=Money (1080-1170)
            if ($corrections -ge 2) {
                $goneA=.45d*$startRun[6]*$waRate
                $goneB=.45d*$startRun[6]*$wlRate
                $A-=$goneA
                $B-=$goneB
                $equity-=$goneA-$goneB
            }
        }
        if ($id -eq 'W4' -and $t -eq 2) {
            $buyerScale=(Total $buyerRun)/$buyerBase
            $incrementAsset=$buyerAsset*$buyerScale
            $incrementLiab=$buyerLiab*$buyerScale
            $purchasedPp=$buyerOwned
            if ($corrections -ge 2) {
                $remedyPortion=(Money 100)/$buyerBase
                $incrementAsset-=$buyerAsset*$remedyPortion
                $incrementLiab-=$buyerLiab*$remedyPortion
                $purchasedPp+=($buyerAsset-$buyerLiab)*$remedyPortion
            }
            $A+=$incrementAsset
            $B+=$incrementLiab
            $PP+=$purchasedPp
            $GW+=$buyerGoodwill
            $cashRequired+=$buyerReserve
            $otherCapital+=$buyerOther
            $debt+=$buyerDebt+$cashDebt
            $minority+=$buyerNci
            $equity+=$incrementAsset-$incrementLiab+$purchasedPp+$buyerGoodwill+$buyerReserve+$buyerOther-$buyerDebt-$cashDebt-$buyerNci
        }
        $capital=$cashRequired+$A-$B+$PP+$GW+$otherCapital
        $tie=$capital-$debt-$minority-$equity
        if ($tie -lt -.000000001d -or $tie -gt .000000001d) { throw "Operating balance failed for $id period $t" }
        $ledger.Add([pscustomobject]@{ Period=$t; Sales=$revenue; Ebit=$op; Da=$da; Capex=$capex; Wc=$wc; Other=$other; Borrow=$credit; Ni=$ni; Cash=$fcfe; Interest=$interest; Tax=$cashTax; Nci=$nciProfit; WorkAssets=$A; WorkLiab=$B; Prod=$PP; Capital=$capital; Debt=$debt; Equity=$equity; Tie=$tie; NetInvestment=$net })
    }
    $last=$ledger[9]
    $op11=$last.Ebit*(1+$g)
    $interest11=$debt*$parentRate
    if ($id -eq 'W4') { $interest11+=$buyerDebt*(.045d-$parentRate)+$cashDebt*(.065d-$parentRate) }
    $earn11=($op11-$interest11)*(1-$tax)-$last.Nci*(1+$g)
    $nopat=$op11*(1-$tax)
    $investment=$nopat*$g/$terminalRate
    $terminalDraw=$share*$investment
    if ($NoDraw) { $terminalDraw=0d }
    $cash11=$earn11-$investment+$terminalDraw
    $tv=$cash11/($r-$g)
    $oldCash=0d
    $newCash=0d
    foreach ($row in $ledger) {
        if ($id -ne 'W4' -or $row.Period -le 2) {
            $oldCash+=Discount $row.Cash $r $row.Period
        } else {
            $newCash+=Discount $row.Cash $r ($row.Period-2)
        }
    }
    $pvTv=Discount $tv $r 10
    if ($id -eq 'W4') {
        $buyerShare=($newCash+(Discount $tv $r 8)+$buyerSurplus)/$combinedShares
        $price=($oldCash+$surplus)/$tu+(Discount ($payoff+$bidShares*$buyerShare) $r 2)
    } else { $price=($oldCash+$surplus+$pvTv)/$tu }
    @{ Price=[math]::Max(0d,$price); Raw=$price; Rows=$ledger; Nopat=$nopat; Reinvestment=$investment; TerminalCash=$cash11; Terminal=$tv; PvTerminal=$pvTv; PvTelus=$oldCash; PvBuyer=$newCash }
}

function Display($x) { ([decimal]$x).ToString('0.000000', [cultureinfo]::InvariantCulture) }
'Known answer $121 discounted twice at 10% = $100. Probability sum = 1.'
"r=$rate FX=$cad L=$share Opening cash=$(Display $cash) surplus=$(Display $surplus)"
foreach ($item in $reported.Keys) {
    $fy,$newNine,$oldNine=$reported[$item]
    $trailing=$fy+$newNine-$oldNine
    "TTM $item CAD=$trailing USD=$(Display (Money $trailing))"
}
"W4 filed buyer TTM sales=$(Display $buyerTtmSales) adjusted EBITDA=$(Display $buyerTtmEbitda) model sales base=$(Display (Money (Total $buyerSales)))"
$weighted=@(0d,0d,0d)
for ($i=0; $i -lt $ids.Count; $i++) {
    $id=$ids[$i]
    $sets=for ($level=0; $level -le 2; $level++) { Simulate $i $rate $level }
    for ($level=0; $level -le 2; $level++) { $weighted[$level]+=$sets[$level].Price*$odds[$i] }
    $corrected=$sets[2]
    "$id orig=$(Display $sets[0].Price) R1=$(Display $sets[1].Price) R2=$(Display $corrected.Price) raw=$(Display $corrected.Raw)"
    $minus=Simulate $i ($rate-.01d) 2
    $plus=Simulate $i ($rate+.01d) 2
    $nd=Simulate $i $rate 2 -NoDraw
    $frozen=Simulate $i $rate 2 -Freeze
    "$id sensitivity $(Display $minus.Price) $(Display $plus.Price) $(Display $nd.Price) $(Display $frozen.Price)"
    if ($id -eq 'W6') { "W6 gross estate=$(Display $corrected.Estate)"; continue }
    $floor=Simulate $i $rate 2 -BenchmarkFloor
    "$id NOPAT11=$(Display $corrected.Nopat) reinvest11=$(Display $corrected.Reinvestment) FCFE11=$(Display $corrected.TerminalCash) TV=$(Display $corrected.Terminal) PVTV=$(Display $corrected.PvTerminal) PVold=$(Display $corrected.PvTelus) PVbuyer=$(Display $corrected.PvBuyer) at-R=r=$(Display $floor.Price)"
    $one=$corrected.Rows[0]
    $five=$corrected.Rows[4]
    $ten=$corrected.Rows[9]
    "$id P1 sales=$(Display $one.Sales) EBIT=$(Display $one.Ebit) NI=$(Display $one.Ni) Capex=$(Display $one.Capex) Interest=$(Display $one.Interest) cash=$(Display $one.Cash) P5margin=$(Display (100*$five.Ebit/$five.Sales)) P10margin=$(Display (100*$ten.Ebit/$ten.Sales)) Incremental EBIT margin P1-5=$(Display (100*($five.Ebit-$one.Ebit)/($five.Sales-$one.Sales))) P5-10=$(Display (100*($ten.Ebit-$five.Ebit)/($ten.Sales-$five.Sales)))"
    $firstComparable=$one
    if ($id -eq 'W1') { $firstComparable=$corrected.Rows[1] }
    if ($id -eq 'W4') { $firstComparable=$corrected.Rows[2] }
    $ebitdaSlope=100*($five.Ebit+$five.Da-$firstComparable.Ebit-$firstComparable.Da)/($five.Sales-$firstComparable.Sales)
    $lateSlope=100*($ten.Ebit+$ten.Da-$five.Ebit-$five.Da)/($ten.Sales-$five.Sales)
    $debtGrowth=100*$share*$corrected.Reinvestment/$ten.Debt
    "$id cash operating margin added-revenue early=$(Display $ebitdaSlope) late=$(Display $lateSlope) P10 net inv=$(Display $ten.NetInvestment) implied terminal year debt growth=$(Display $debtGrowth)"
    "$id total cash periods $(($corrected.Rows | ForEach-Object { Display $_.Cash }) -join ', ')"
    "$id FY2027 cash capex CAD=$(Display (($one.Capex-$estimateCapex/3)*12/11*$cad))"
    if ($id -eq 'W1') {
        $saleDateBefore=$sets[1].Rows[0]
        $saleNetWorking=($saleDateBefore.WorkAssets-$saleDateBefore.WorkLiab)-($one.WorkAssets-$one.WorkLiab)
        "W1 working capital moved at closing=$(Display $saleNetWorking) next year's WC before=$(Display $sets[1].Rows[1].Wc) after=$(Display $corrected.Rows[1].Wc)"
    }
    if ($id -eq 'W4') {
        $newDebt=$bidCash*$tu
        $spotGap=$reportedPairDebt+$newDebt-$spotLeverageLimit*$reportedPairEbitda
        $scheduledPaydown=-($one.Borrow+$corrected.Rows[1].Borrow)+(Money 380)
        $additionalEbitda=($spotGap-$scheduledPaydown)/$spotLeverageLimit
        $buyerWorkingRemoved=($buyerAsset-$buyerLiab)*100/(Total $buyerSales)
        "W4 September headroom shortage=$(Display $spotGap) planned paydown=$(Display $scheduledPaydown) needed EBITDA increment=$(Display $additionalEbitda) remedy net WC=$(Display $buyerWorkingRemoved)"
    }
    if ($Detail) {
        foreach ($period in $corrected.Rows) {
            "$id $($period.Period) " + ((@($period.Ebit,$period.Interest,$period.Tax,$period.Ni,$period.Da,$period.Capex,$period.Wc,$period.Other,$period.Borrow,$period.Cash,$period.Capital,$period.Debt,$period.Equity,$period.Tie) | ForEach-Object { Display $_ }) -join ' ')
        }
    }
}
"Weighted orig=$(Display $weighted[0]); R1=$(Display $weighted[1]); R2=$(Display $weighted[2]); effects $(Display ($weighted[1]-$weighted[0])) and $(Display ($weighted[2]-$weighted[1]))"
