param([switch]$Original)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# Independent rebuild. The legacy/product input arrays below are transcribed from the model's assumptions.
# Opening balances and dates were reconstructed from the SEC balance sheet and dated bridge.
[decimal]$hurdle = [decimal]'0.0508'+[decimal]'0.0462'
[decimal]$g = .027
[decimal]$runShares = 406.316147
[decimal]$operatingCash = 450
[decimal]$otherOperatingNet = (269-238)+(398-(217-5))+(608-104-201-295)
[decimal]$otherWCReported = 532-899-300-(113-50-1)
[decimal]$reportedWorkingCapital = $operatingCash+1692+2536-419+$otherWCReported
[decimal]$capitalReported = $reportedWorkingCapital + 3782 + (2888+850) + $otherOperatingNet
[decimal]$bookDebt = 750+8299+6
[decimal]$faceDebt = 9150+6
[decimal]$L = $bookDebt/$capitalReported
[decimal]$remaining = [decimal]27/92
[decimal]$elapsed = 1-$remaining
[decimal]$nextFiscalSlice = 1-[decimal]0.24*$remaining
[decimal]$buyback = ([decimal]407.487227-$runShares)*[decimal]74.77
[decimal]$excessAssets = 1333+200-2-$operatingCash-80 + (445+120-185+135)*$elapsed-$runShares*[decimal]0.53-$buyback
[decimal]$openingWC = $reportedWorkingCapital-135*$elapsed
[decimal]$openingPlant = 3782+(185-120+28)*$elapsed
[decimal]$openingIP = (2888+850)-28*$elapsed
[decimal]$openingCapital = $openingWC+$openingPlant+$openingIP+$otherOperatingNet
[decimal]$taxRate = .2125
[decimal]$terminalMoatR = .12
[decimal[]]$openingRatios = .180,.920,.155,-.079
[decimal[]]$penaltyLoss = 0,1,1,.86,.32,.07,0,0,0,0
[decimal[]]$penaltyPain = 0,1,1,.85,.60,.40,.30,.20,.10,0

# Five U.S. pet categories, U.S. farm, five international pet categories, international farm and other.
# Pet category order: parasite, derm, OA, diagnostics, other. Estimates calibrated to reported geographic/species totals.
[decimal[]]$FY26 = 1270,1000,207,280,940,955,620,540,336,225,818,1971,108
[decimal[]]$FY26Q4 = 280,197,45,62,224,242,141,136,86,56,217,436,27
[decimal[]]$FY27Volume = -.030,-.045,-.070,.070,.010,.030,.080,-.045,.110,.090,.033,.036,.015
[decimal[]]$FY27Price = -.015,-.020,0,.020,.012,.024,.024,-.012,.025,.024,.018,.023,.018
[decimal[]]$normalVolume = .025,.014,.018,.053,.018,.022,.055,.035,.050,.065,.027,.035,.010
[decimal[]]$normalPrice = .017,.012,.018,.018,.015,.020,.020,.016,.018,.020,.019,.019,.015
[decimal[]]$openingRefinancePath = .031,.034,.041,.047,.049,.050,.051,.052,.053,.054
[decimal[]]$netAcquiredAmortRatios = .0125,.0122,.0119,.0118,.0116,.0114,.0112,.0110,.0108,.0106
# U.S./international production, shared production, geography selling, corporate overhead, research, routine costs.
[decimal[]]$cost2027 = .182,.300,.044,.173,.151,.090,.075,.004
[decimal[]]$q4Cost = .184,.305,.066,.173,.151,.125,.087,.005
# Endpoint cost and capital ratios by path. Early/late transition weights below make the changes explicit.
# WC intensity inputs are AR / sales, inventory / COGS, AP / COGS, other net operating WC / sales.
$cases = [ordered]@{
 A = @{
  Probability=[decimal]0.25; GrowthWeight=[decimal]1.0
  Launch=[decimal[]](40,200,350,455,495,485,395,300,190,95); LaunchUS=[decimal]0.54
  Vol=[decimal[]](.019,.025,.026,.026,.012,.008,.012,.014,.025,.019,.014,.008,0)
  Price=[decimal[]](.003,.004,0,0,0,0,.003,.004,0,0,0,0,0)
  EndCost=[decimal[]](.177,.291,.040,.163,.146,.077,.076,.003)
  Transition=[decimal[]](0,.05,.18,.31,.49,.65,.84,.89,.95,1)
  CostShock=[decimal[]](0,.008,.009,.006,.004,.002,0,0,0,0)
  Capex=[decimal[]](.058,.064,.067,.066,.062,.061,.058,.056,.054,.053)
  DA=[decimal[]](.051,.051,.052,.053,.054,.055,.056,.055,.054,.053)
  OtherInvestment=[decimal[]](20,30,45,45,45,38,36,30,25,20)
  EndWC=[decimal[]](.171,.850,.155,-.077); Credit=[decimal]0; Moat=$true
 }
 B = @{
  Probability=[decimal]0.40; GrowthWeight=[decimal]0
  Launch=[decimal[]](40,35,45,50,55,55,45,33,21,10); LaunchUS=[decimal]0.55
  Vol=[decimal[]](0,0,0,0,0,0,0,0,0,0,0,0,0)
  Price=[decimal[]](0,0,0,0,0,0,0,0,0,0,0,0,0)
  EndCost=[decimal[]](.181,.297,.044,.167,.145,.082,.073,.004)
  Transition=[decimal[]](0,.05,.24,.41,.55,.70,.90,.93,.97,1)
  CostShock=[decimal[]](0,.007,.004,.002,0,0,0,0,0,0)
  Capex=[decimal[]](.054,.055,.056,.057,.056,.054,.052,.051,.050,.050)
  DA=[decimal[]](.051,.051,.051,.052,.053,.053,.052,.051,.050,.050)
  OtherInvestment=[decimal[]](20,23,25,25,25,25,23,21,20,20)
  EndWC=[decimal[]](.169,.830,.155,-.075); Credit=[decimal]0; Moat=$true
 }
 C = @{
  Probability=[decimal]0.20; GrowthWeight=[decimal](-1)
  Launch=[decimal[]](40,20,20,20,20,20,17,14,10,5); LaunchUS=[decimal]0.50
  Vol=[decimal[]](-.070,-.085,-.040,-.012,-.009,0,-.044,-.070,-.025,-.010,-.008,0,0)
  Price=[decimal[]](-.035,-.043,-.015,-.006,-.006,0,-.020,-.032,-.007,-.005,-.006,0,0)
  EndCost=[decimal[]](.214,.319,.054,.179,.153,.087,.073,.005)
  Transition=[decimal[]](0,.38,.72,.98,1.12,1.13,1.10,1.07,1.03,1)
  CostShock=[decimal[]](0,.012,.012,.010,.005,.003,0,0,0,0)
  Capex=[decimal[]](.052,.048,.043,.046,.047,.048,.047,.046,.046,.046)
  DA=[decimal[]](.051,.051,.051,.050,.049,.048,.047,.046,.046,.046)
  OtherInvestment=[decimal[]](20,9,7,7,9,12,12,13,14,15)
  EndWC=[decimal[]](.186,.920,.145,-.072); Credit=[decimal]0.006; Moat=$false
 }
 D = @{
  Probability=[decimal]0.09; GrowthWeight=[decimal](-1)
  Launch=[decimal[]](40,60,220,405,540,550,480,400,245,110); LaunchUS=[decimal]0.48
  Vol=[decimal[]](-.065,-.080,-.032,-.009,-.006,0,-.040,-.059,-.016,-.002,-.005,0,0)
  Price=[decimal[]](-.031,-.039,-.010,-.004,-.004,0,-.018,-.028,-.006,-.004,-.004,0,0)
  EndCost=[decimal[]](.194,.305,.046,.170,.151,.081,.077,.004)
  Transition=[decimal[]](0,.25,.50,.78,.92,1.06,1.06,1.04,1.02,1)
  CostShock=[decimal[]](0,.020,.022,.019,.014,.008,.004,0,0,0)
  Capex=[decimal[]](.057,.059,.064,.068,.069,.066,.061,.057,.055,.054)
  DA=[decimal[]](.051,.051,.052,.054,.055,.055,.055,.054,.054,.054)
  OtherInvestment=[decimal[]](20,23,40,45,45,40,35,30,25,22)
  EndWC=[decimal[]](.180,.880,.150,-.073); Credit=[decimal]0.003; Moat=$true
 }
 F = @{
  Probability=[decimal]0.05; GrowthWeight=[decimal]0
  Launch=[decimal[]](40,30,35,40,45,40,31,25,15,7); LaunchUS=[decimal]0.51
  Vol=[decimal[]](-.004,-.006,-.020,-.003,-.002,0,-.006,-.007,-.021,-.003,-.002,0,0)
  Price=[decimal[]](0,-.003,-.010,0,0,0,0,-.003,-.008,0,0,0,0)
  EndCost=[decimal[]](.193,.308,.050,.175,.150,.085,.074,.005)
  Transition=[decimal[]](0,.48,.78,.94,1.03,1.07,1.08,1.05,1.02,1)
  CostShock=[decimal[]](0,.017,.012,.007,.003,0,0,0,0,0)
  Capex=[decimal[]](.054,.050,.048,.049,.050,.050,.049,.049,.049,.049)
  DA=[decimal[]](.051,.051,.050,.049,.049,.049,.049,.049,.049,.049)
  OtherInvestment=[decimal[]](20,15,14,15,18,19,20,20,20,20)
  EndWC=[decimal[]](.176,.890,.152,-.074); Credit=[decimal]0.002; Moat=$true
 }
}
[decimal]$defaultProbability = .01
[decimal]$distressProb = .01
$baseline = @{A=[decimal]134.70;B=[decimal]104.03;C=[decimal]77.09;D=[decimal]102.97;E=[decimal]0;F=[decimal]91.64}
$research5 = @{A=13200;B=11500;C=9600;D=11000;F=10800}
$research10 = @{A=18000;B=14000;C=11600;D=15000;F=13000}
$caseNames = @{A='Franchise Renewal';B='Core Retention';C='Channel Displacement';D='Portfolio Rotation';E='Financial Restructuring';F='Pain Restriction'}

function Measure-Costs {
    param([decimal[]]$Sales,[decimal[]]$CostDrivers,[decimal]$AmortizationRate,[decimal]$TemporaryPressure)
    [decimal]$total=$Sales[0]+$Sales[1]+$Sales[2]
    $directProduction=$Sales[0]*$CostDrivers[0]+$Sales[1]*$CostDrivers[1]+$Sales[2]*[decimal]0.65
    $directSelling=$Sales[0]*$CostDrivers[3]+$Sales[1]*$CostDrivers[4]
    return [decimal[]]@(
        ($directProduction+$total*($CostDrivers[2]+[decimal]0.62*$TemporaryPressure))
        ($directSelling+$total*($CostDrivers[5]+[decimal]0.38*$TemporaryPressure))
        ($total*$CostDrivers[6])
        ($total*$AmortizationRate)
        ($total*$CostDrivers[7])
    )
}

function Measure-Path {
    param(
        [string]$ID,[decimal]$discount,[bool]$originalTerminal,
        [bool]$flatDebt=$false,[bool]$freeze=$false
    )
    $facts=$cases[$ID]
    [decimal[]]$fullFiscal=$FY26.Clone()
    [decimal]$lastLaunch=0
    [decimal]$debt=$faceDebt
    [decimal]$working=$openingWC
    [decimal]$plant=$openingPlant
    [decimal]$ip=$openingIP
    [decimal]$equity=$openingCapital-$faceDebt
    [decimal]$factor=1
    [decimal]$present=0
    [decimal]$lastSale=0
    [decimal]$drawFraction=$L
    if ($flatDebt) {$drawFraction=0}
    $trajectory=@()
    $frozen=$null
    for ($i=0;$i -lt 10;$i++) {
        [decimal]$maturity=0
        if ($i -gt 6) { $maturity=[decimal]0.3*($i-6) }
        [decimal]$pressure=1
        if ($ID -in 'C','D') {$pressure=$penaltyLoss[$i]}
        if ($ID -eq 'F') {$pressure=$penaltyPain[$i]}
        [decimal[]]$sales=@(0,0,0)
        [decimal]$pet=0
        for ($j=0;$j -lt $fullFiscal.Length;$j++) {
            [decimal]$priorFiscal=$fullFiscal[$j]
            if ($i -eq 0) {
                $price=$FY27Price[$j]
                $volume=$FY27Volume[$j]
                $stub=$FY26Q4[$j]*$remaining
                $fullFiscal[$j]=$priorFiscal*(1+$price)*(1+$volume)
            } else {
                $price=$normalPrice[$j]+$pressure*$facts.Price[$j]
                $volume=$normalVolume[$j]+$pressure*$facts.Vol[$j]
                if ($ID -eq 'F' -and $i -eq 1 -and $j -eq 2) {$priorFiscal*= [decimal]0.42}
                if ($ID -eq 'F' -and $i -eq 1 -and $j -eq 8) {$priorFiscal*= [decimal]0.652}
                $rate=(((1+$price)*(1+$volume))-1)*(1-$maturity)+[decimal]0.032*$maturity
                $stub=$priorFiscal*[decimal]0.24*$remaining
                $fullFiscal[$j]=$priorFiscal*(1+$rate)
            }
            $income=$stub+$nextFiscalSlice*$fullFiscal[$j]
            if ($j -lt 6) {$sales[0]+=$income}
            elseif ($j -lt 12) {$sales[1]+=$income}
            else {$sales[2]+=$income}
            if ($j -notin 5,11,12) {$pet+=$income}
        }
        $launch=$lastLaunch*[decimal]1.032+$facts.Launch[$i]
        $lastLaunch=$launch
        $sales[0]+=$launch*$facts.LaunchUS
        $sales[1]+=$launch*(1-$facts.LaunchUS)
        $pet+=$launch
        $revenue=$sales[0]+$sales[1]+$sales[2]
        [decimal[]]$rateList=for ($j=0;$j -lt 8;$j++) {
            (1-$facts.Transition[$i])*$cost2027[$j]+$facts.Transition[$i]*$facts.EndCost[$j]
        }
        [decimal[]]$expense=Measure-Costs $sales $rateList $netAcquiredAmortRatios[$i] $facts.CostShock[$i]
        $capex=$revenue*$facts.Capex[$i]
        $da=$revenue*$facts.DA[$i]
        if ($i -eq 0) {
            [decimal[]]$stubSales=@((1050*$remaining),(1072*$remaining),(27*$remaining))
            [decimal[]]$nextSales=@(($sales[0]-$stubSales[0]),($sales[1]-$stubSales[1]),($sales[2]-$stubSales[2]))
            $stubCost=Measure-Costs $stubSales $q4Cost .013 0
            $nextCost=Measure-Costs $nextSales $rateList $netAcquiredAmortRatios[0] 0
            $expense=for ($j=0;$j -lt 5;$j++) {$stubCost[$j]+$nextCost[$j]}
            $capex=185*$remaining+($nextSales[0]+$nextSales[1]+$nextSales[2])*$facts.Capex[0]
            $da=120*$remaining+($nextSales[0]+$nextSales[1]+$nextSales[2])*$facts.DA[0]
        }
        [decimal[]]$intensity=for ($j=0;$j -lt 4;$j++) {
            ($openingRatios[$j]*(9-$i)+$facts.EndWC[$j]*$i)/[decimal]9
        }
        if ($i -eq 6) {
            $frozen=@{
                AllCosts=@($expense | ForEach-Object {$_/$revenue})
                WC=$intensity.Clone()
                DA=$da/$revenue
                Capex=$capex/$revenue
            }
        } elseif ($i -gt 6 -and $freeze) {
            $expense=@($frozen.AllCosts | ForEach-Object {$_*$revenue})
            $intensity=$frozen.WC
            $da=$frozen.DA*$revenue
            $capex=$frozen.Capex*$revenue
        }
        $interestRate=$openingRefinancePath[$i]+$facts.Credit*$i/[decimal]9
        $ebit=$revenue
        foreach ($component in $expense) {$ebit-=$component}
        $ar=$revenue*$intensity[0]
        $inv=$expense[0]*$intensity[1]
        $ap=$expense[0]*$intensity[2]
        $otherWC=$revenue*$intensity[3]
        $wcNext=$operatingCash+$ar+$inv-$ap+$otherWC
        $wcDelta=$wcNext-$working
        $interest=$interestRate*$debt
        $cashTax=$taxRate
        if ($i -eq 0) {$cashTax-=[decimal]0.005}
        if ($i -eq 1) {$cashTax-=[decimal]0.0025}
        $taxBill=($ebit-$interest)*$cashTax
        $netIncome=$ebit-$interest-$taxBill
        $otherInv=$facts.OtherInvestment[$i]
        $netInv=($capex-$da)+$wcDelta+$otherInv
        $borrowing=$netInv*$drawFraction
        $owners=$netIncome+$da-$capex-$wcDelta-$otherInv+$borrowing
        $factor*=1+$discount
        $present+=$owners/$factor
        $plant+=$capex-$da+$expense[3]
        $ip+=$otherInv-$expense[3]
        $working=$wcNext
        $debt+=$borrowing
        $equity+=$netIncome-$owners
        $capital=$working+$plant+$ip+$otherOperatingNet
        if ([math]::Abs($capital-$debt-$equity) -gt [decimal]0.00000001) {throw "Failed operating balance: $ID $i"}
        $growth=$null
        if ($i -gt 0) {$growth=$revenue/$lastSale-1}
        $lastSale=$revenue
        $trajectory+=[pscustomobject]@{
            Year=$i+1; Revenue=$revenue; US=$sales[0]; Intl=$sales[1]; Other=$sales[2]; Pet=$pet; Growth=$growth
            EBIT=$ebit; Margin=$ebit/$revenue; DA=$da; Capex=$capex; WCDelta=$wcDelta; OtherInv=$otherInv
            Interest=$interest; Tax=$taxBill; NI=$netIncome; Borrow=$borrowing; Owners=$owners; DF=$factor
            AR=$ar; Inventory=$inv; AP=$ap; Working=$working; PPandE=$plant; IP=$ip; Capital=$capital; Debt=$debt; Equity=$equity
        }
    }
    $last=$trajectory[-1]
    [decimal]$R=$discount
    if ($facts.Moat) {$R=$terminalMoatR}
    $steadySales=$last.Revenue*(1+$g)
    $steadyEbit=$last.EBIT*(1+$g)
    $steadyNI=($steadyEbit-$debt*$interestRate)*(1-$taxRate)
    $steadyNOPAT=$steadyEbit*(1-$taxRate)
    $steadyReinvestment=$g/$R*$steadyNOPAT
    $requested=$drawFraction*$steadyReinvestment
    $growthFunding=$requested
    if (!$originalTerminal -and !$flatDebt) {
        # Sustainable funding keeps the closing debt-to-revenue ratio and opening interest proportionate.
        $growthFunding=[math]::Min($requested,$g*$debt)
    }
    $steadyCF=$steadyNI-$steadyReinvestment+$growthFunding
    $tv=$steadyCF/($discount-$g)
    if ($flatDebt -and !$originalTerminal) {
        # With zero net borrowing, interest is a level cash flow and must use r.
        $tv += $debt*$interestRate*(1-$taxRate)*(1/($discount-$g)-1/$discount)
    }
    $pvTV=$tv/$factor
    $forward=$tv
    for ($j=9;$j -ge 3;$j--) {$forward=($forward+$trajectory[$j].Owners)/(1+$discount)}
    $conv=[decimal]0
    if ($forward/$runShares -gt [decimal]211.715) {
        $conv=($forward/$runShares-[decimal]211.715)*[decimal]13.4952/$trajectory[2].DF
    }
    $raw=($present+$pvTV+$excessAssets-$conv)/$runShares
    $oldLimitDebt=$requested/$g
    $impliedLeverage=($oldLimitDebt-$operatingCash)/($last.EBIT+$last.DA)
    [pscustomobject]@{
        ID=$ID; Rows=$trajectory; R=$R; Sales=$steadySales; EBIT=$steadyEbit; NOPAT=$steadyNOPAT; NI=$steadyNI; ClosingDebt=$debt
        I=$steadyReinvestment; Requested=$requested; Draw=$growthFunding; CF=$steadyCF; TV=$tv; PVE=$present; PVTV=$pvTV
        Value=[math]::Max([decimal]0,$raw); Unfloored=$raw; ImpliedLeverage=$impliedLeverage; Rate=$interestRate
    }
}

if (([decimal]1.10*[decimal]1.10) -ne [decimal]1.21) {throw 'Known decimal multiplication failed.'}
$sums=[decimal]0
foreach ($key in $cases.Keys) {$sums+=$cases[$key].Probability}
$sums+=$distressProb
if ([math]::Abs($sums-1) -gt [decimal]0.000000001) {throw 'Probabilities do not sum to 1.'}
foreach ($weight in @($cases.Values.Probability)+$distressProb) {
    if (($weight -ge [decimal]0.10 -and $weight % [decimal]0.05) -or $weight % [decimal]0.01) {throw "Probability increment for $weight"}
}
$r3=[decimal]1
for ($i=1;$i -le 3;$i++) {$r3*=1+$hurdle}
$recoveryRaw=([decimal]8500-550-9156)/$r3/$runShares
$rowsBefore=@{}
$finalPaths=@{}
$records=@()
[decimal]$weightedBefore=0
[decimal]$weightedRolled=0
[decimal]$weightedAfter=0
foreach ($id in 'A','B','C','D','E','F') {
    if ($id -eq 'E') {
        $records+=[pscustomobject]@{ID='E'; Name=$caseNames.E; Probability=$distressProb; Old=[decimal]0; Check=[decimal]0; InterestRoll=[decimal]0; Fair=[decimal]0; NoBorrow=[decimal]0; Freeze=[decimal]0; Minus=[decimal]0; Plus=[decimal]0}
        continue
    }
    $before=Measure-Path $id $hurdle $true
    $after=Measure-Path $id $hurdle ([bool]$Original)
    $p=$cases[$id].Probability
    $roundedBefore=[decimal]::Round($before.Value,2)
    $roundedAfter=[decimal]::Round($after.Value,2)
    if ($roundedBefore -ne $baseline[$id]) {throw "$id does not reproduce published value."}
    if ([math]::Abs($before.Rows[4].Revenue/$research5[$id]-1) -gt [decimal]0.25 -or [math]::Abs($before.Rows[9].Revenue/$research10[$id]-1) -gt [decimal]0.25) {throw "Research size requires a finding for $id."}
    $weightedBefore+=$roundedBefore*$p
    # With the original borrowing path, correct the excess interest in years after the first terminal cash flow.
    $interestDriftPV=($before.Requested/$g-$before.ClosingDebt)*$before.Rate*(1-$taxRate)*(1/($hurdle-$g)-1/$hurdle)/$before.Rows[9].DF
    $rolledValue=[decimal]::Round([math]::Max([decimal]0,($before.Unfloored-$interestDriftPV/$runShares)),2)
    $weightedRolled+=$roundedBefore*$p
    if (!$Original) {$weightedRolled+=($rolledValue-$roundedBefore)*$p}
    $weightedAfter+=$roundedAfter*$p
    $rowsBefore[$id]=$before
    $finalPaths[$id]=$after
    $records+=[pscustomobject]@{
        ID=$id;Name=$caseNames[$id];Probability=$p;Old=$baseline[$id];Check=$roundedBefore; InterestRoll=$rolledValue;Fair=$roundedAfter
        Minus=(Measure-Path $id ($hurdle-[decimal]0.01) ([bool]$Original)).Value
        Plus=(Measure-Path $id ($hurdle+[decimal]0.01) ([bool]$Original)).Value
        NoBorrow=(Measure-Path $id $hurdle ([bool]$Original) $true).Value
        Freeze=(Measure-Path $id $hurdle ([bool]$Original) $false $true).Value
    }
}
'Opening: r={0:P2}, L={1:F10}, excess={2:F4}, WC={3:F3}, PP&E={4:F3}, IP={5:F3}, net other={6}, face debt={7:N0}' -f $hurdle,$L,$excessAssets,$openingWC,$openingPlant,$openingIP,$otherOperatingNet,$faceDebt
'| ID | Modeled | Recomputed | Corrected | -100bp | +100bp | No new debt | Frozen ratios |'
'|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($o in $records) {'| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} |' -f $o.ID,$o.Old,$o.Check,$o.Fair,$o.Minus,$o.Plus,$o.NoBorrow,$o.Freeze}
'Weighted before {0:F6}; interest-only correction {1:F6}; final {2:F6}; E unfloored {3:F2}' -f $weightedBefore,$weightedRolled,$weightedAfter,$recoveryRaw
'| ID | Revenue P1 / P5 / P10 | P11 revenue | P11 EBIT | NOPAT | P11 NI | Investment | P10 closing debt | Old funding | New funding | New owner CF | New TV | PV terminal | Full old funding net leverage¹ |'
'|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in 'A','B','C','D','F') {
    $v=$finalPaths[$id]
    $old=$rowsBefore[$id]
    '| {0} | {1:F0} / {2:F0} / {3:F0} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} | {13:F0} | {14:F0} | {15:F2}x |' -f $id,$v.Rows[0].Revenue,$v.Rows[4].Revenue,$v.Rows[9].Revenue,$v.Sales,$v.EBIT,$v.NOPAT,$v.NI,$v.I,$v.ClosingDebt,$v.Requested,$v.Draw,$v.CF,$v.TV,$v.PVTV,$old.ImpliedLeverage
}
'¹ Implied steady-state debt under old flow divided by the growing EBITDA proxy. Ratio is an economic proxy for the covenant.'
'| Period | Model | Revenue | Net income | EPS | Other model details |'
foreach ($i in 0,1) {
    [decimal]$rev=0
    [decimal]$ni=0
    foreach ($id in 'A','B','C','D','F') {
        $rev += $finalPaths[$id].Rows[$i].Revenue*$cases[$id].Probability
        $ni += $finalPaths[$id].Rows[$i].NI*$cases[$id].Probability
    }
    $b=$finalPaths.B.Rows[$i]
    $rev /= (1-$distressProb)
    $ni /= (1-$distressProb)
    '| {0} | Weighted | {1:F3} | {2:F3} | {3:F6} | conditional on the 0.99 probability with operating forecasts |' -f ($i+1),$rev,$ni,($ni/$runShares)
    '| {0} | B | {1:F3} | {2:F3} | {3:F6} | Interest {4:F3}; tax {5:F3}; EBIT {6:F3} |' -f ($i+1),$b.Revenue,$b.NI,($b.NI/$runShares),$b.Interest,$b.Tax,$b.EBIT
}
'Change log with all original and corrected values from this script:'
foreach ($o in $records) {
    if (!$Original -and $o.Check -ne $o.InterestRoll) {'| F2 | {0} | {1:F2} → {1:F2} | {2:F2} → {3:F2} |' -f $o.ID,$o.Probability,$o.Check,$o.InterestRoll}
    if (!$Original -and $o.InterestRoll -ne $o.Fair) {'| F3 | {0} | {1:F2} → {1:F2} | {2:F2} → {3:F2} |' -f $o.ID,$o.Probability,$o.InterestRoll,$o.Fair}
}
$jsonRows=@()
foreach ($o in $records) {
    $jsonRows+='  {"name": "'+$o.Name+'", "probability": '+$o.Probability.ToString('F2',[cultureinfo]::InvariantCulture)+', "fair_value": '+$o.Fair.ToString('F2',[cultureinfo]::InvariantCulture)+'}'
}
$jsonText='['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$jsonValidation=ConvertFrom-Json -InputObject $jsonText
if ($jsonValidation.Count -ne 6) {throw 'Outcome JSON row count.'}
for ($i=0;$i -lt $jsonValidation.Count;$i++) {
    $rec=$records[$i]
    $jr=$jsonValidation[$i]
    if (@($jr.PSObject.Properties).Count -ne 3 -or $jr.name -ne $rec.Name -or [decimal]$jr.probability -ne $rec.Probability -or [decimal]$jr.fair_value -ne $rec.Fair) {
        throw 'Outcome JSON mismatch.'
    }
}
$jsonText




