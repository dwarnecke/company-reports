
# Nu Holdings Review. USD billions and share billions except per-share amounts.
$ErrorActionPreference = 'Stop'
$expected = [ordered]@{
    B=[decimal[]](17.251130,17.245767,17.249553,17.084312,17.084338,17.148553)
    R=[decimal[]](19.229796,19.223662,19.226591,18.729797,18.729823,18.788036)
    G=[decimal[]](19.731091,19.725876,19.729762,19.558940,19.558966,19.621827)
    C=[decimal[]](9.114062,9.115716,9.120562,9.015417,9.015443,9.069852)
    T=[decimal[]](4.866031,4.869695,4.876623,4.848366,4.848392,4.866373)
}
$compareSensitivity = @{
    B=[decimal[]](20.753782,14.598089,16.537693,16.567338)
    R=[decimal[]](23.145646,15.768360,18.015698,17.713122)
    G=[decimal[]](24.291940,16.427107,18.758521,18.021895)
    C=[decimal[]](10.343689,8.069274,8.711246,9.204195)
    T=[decimal[]](5.585124,4.289596,4.866373,3.947827)
}
$compareCents = [ordered]@{
    B=@('Brazil Deepening',[decimal]0.40,[decimal]17.15)
    R=@('Regional Replication',[decimal]0.25,[decimal]18.79)
    G=@('Cross-Border Scale',[decimal]0.05,[decimal]19.62)
    C=@('Competitive Convergence',[decimal]0.20,[decimal]9.07)
    T=@('Capital Retrenchment',[decimal]0.08,[decimal]4.87)
    D=@('Distressed Resolution',[decimal]0.02,[decimal]0.00)
}
$appliedIds = 'Model','R1','R2','R3','R4','C1'
$publishedEffects = [decimal[]](0,-0.003316,0.003965,-0.222126,0.000026,0.055703)
$calendarTax = [decimal]0.23
$taxStressPremium = [decimal]0.02

# Load stated formula inputs only. The Review forecast below has its own calculation engine.
$refuteInputText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '04-refute-rebuild.ps1') -Raw
$firstFunction = $refuteInputText.IndexOf('function Dec ')
if ($firstFunction -lt 0) { throw 'Refute input boundary unavailable.' }
. ([scriptblock]::Create($refuteInputText.Substring(0,$firstFunction)))

function SumD ($items) {
    $total = [decimal]0
    foreach ($item in $items) { $total += [decimal]$item }
    $total
}
function TestD ([decimal]$actual,[decimal]$target,[decimal]$tolerance,[string]$message) {
    if ([math]::Abs($actual-$target) -gt $tolerance) { throw "$message ($actual, expected $target)." }
}
function EndValue ([decimal]$start,[decimal]$finish,[int]$year) {
    ($start*(10-$year)+$finish*$year)/10
}
function DisplayD ($xs,[string]$pattern='0.000000') {
    ($xs | ForEach-Object { ([decimal]$_).ToString($pattern,[cultureinfo]::InvariantCulture) }) -join '|'
}

$factor=[decimal]1
for ($j=0;$j -lt 2;$j++) { $factor *= [decimal]1.1 }
TestD ([decimal]121/$factor) 100 0 'Known discounting example'
TestD $rate ([decimal]0.0934) 0 'Treasury and ERP'
$reviewShares=$sources.SeptemberShares+$sources.Dilution
$liquidTotal=$sources.Cash+$sources.Securities+$sources.Reserves
$creditNet=$sources.NetCards+$sources.NetLoans
$securedBase=$sources.Repos+$sources.SecuredMargin
$otherPayable=$sources.Liabilities-$sources.Bills-$sources.Network-$sources.Deposits-$securedBase
$productiveBase=$sources.PPE+$sources.Intangibles+$sources.LeaseAsset-$sources.Acquired
$otherAssetBase=$sources.Assets-$liquidTotal-$creditNet-$productiveBase-$sources.Acquired
$parentExcess=$sources.ParentLiquid-$holdcoReserve
$invested=$sources.Equity+$sources.Bills-$parentExcess
$debtFraction=$sources.Bills/$invested
$opWorkingBase=$invested-$productiveBase-$sources.Acquired
$geoReported=[decimal[]]($sources.BrazilCustomer,$sources.MexicoCustomer,$sources.OtherCustomer)
$sumGeo=SumD $geoReported
$portion=[decimal[]]@($geoReported | ForEach-Object { $_/$sumGeo })
$creditIncome=$sources.CardIncome+$sources.LoanIncome
$fees=$sumGeo-$creditIncome
$legacyLower=$sources.Legacy9-($sources.EclOther9-$sources.EclOther3)
$ttmReview=@{}
foreach ($entry in $baseHistory.GetEnumerator()) {
    $ttmReview[$entry.Key]=[decimal]$entry.Value[0]+[decimal]$entry.Value[1]-[decimal]$entry.Value[2]
}
$ttmOpIncome=$ttmReview.GrossProfit-$ttmReview.Opex
$ttmReinvestment=$ttmReview.PPE+$ttmReview.IntangibleCapex
$ttmHistorical=$ttmReview.Acquisitions+$ttmReview.Associates
$ttmChanges=- (SumD ($ttmReview.GetEnumerator() | Where-Object { $_.Key -like '*Movement' } | ForEach-Object { $_.Value }))
$historicalEarnings=($ttmReview.Pretax+$nuTtmBills+$sources.Legacy9-$parentExcess*$excessYield)*(1-$nuNormalizedTax)
$capitalSep25=$nuEquitySep25+$nuBillsSep25-$nuCashSep25+$holdcoReserve
$historicalRoic=2*$historicalEarnings/($capitalSep25+$invested)
$actualQ3Bills=$sources.BillAccrual9-$sources.BillAccrual6
$normalizedQ3Margin=([decimal]2.436898-[decimal]1.078264+$actualQ3Bills+$legacyLower-$parentExcess*$excessYield/4)/($sources.Revenue-$parentExcess*$excessYield/4)
"BASE|$(DisplayD @($reviewShares,$parentExcess,$invested,$debtFraction,$ttmReview.Revenue,$ttmOpIncome,$ttmReview.NetCommon,$ttmReview.DA,$ttmReinvestment,$ttmReview.StockComp,$ttmHistorical,$ttmChanges,$ttmReview.ExpectedCreditLoss,$actualQ3Bills,$capitalSep25,$historicalRoic,$normalizedQ3Margin))"

function BuildQuarter ([int]$version) {
    $cardGross=$sources.NetCards+$sources.CardEcl
    $june=[decimal]39.4
    if ($version -ge 1) { $cardGross=$sources.GrossCards; $june=$sources.JuneGross }
    $gross=$cardGross+$sources.GrossLoans
    $cov=1-$creditNet/$gross
    $legacy=[decimal]0.110
    if ($version -ge 4) { $legacy=$legacyLower }
    $annualYield=8*$creditIncome/($june+$gross)
    $annualLoss=8*($sources.Ecl-$legacy)/($june+$gross)
    $credit=$gross*(1+$q4.BookGrowth/2)*$annualYield/4
    $creditLoss=$gross*(1+$q4.BookGrowth/2)*$annualLoss/4
    $fee=$fees*$q4.Fees
    $float=($sources.Revenue-$sumGeo)*$q4.Float-$parentExcess*$excessYield/4
    $revenue=$credit+$fee+$float+$q4.Global
    $opex=$q4.Guidance*($q4.NineMonthNetRev+$q4.ManagerialNet)-$q4.NineMonthOpEx+$q4.Bridge
    $billInterest=$sources.Bills*$q4.BillRate/4
    $pretax=$revenue*(1-$q4.Transaction)-$q4.DepInterest-$q4.SecInterest-$q4.OtherInterest-$creditLoss-$opex-$billInterest-$q4.Associate
    $tax=$pretax*$q4.Tax
    $net=($pretax-$tax)*(1-$minority)
    $capex=$q4.CashCapex+$leaseCapex/4
    $stocks=@{}
    foreach ($month in 2,3) {
        $fraction=[decimal]$month/3
        $book=$gross*(1+$q4.BookGrowth*$fraction)
        $depositsAtDate=$sources.Deposits*(1+$q4.Deposits*$fraction)
        $collateral=$securedBase*$depositsAtDate/$sources.Deposits
        $networkAtDate=$sources.Network*$book/$gross
        $working=$opWorkingBase+($net-$capex+$q4.DA-$q4.OtherInv)*$fraction
        $plant=$productiveBase+($capex-$q4.DA)*$fraction
        $mna=$sources.Acquired+$q4.OtherInv*$fraction
        $equityAtDate=$sources.Equity-$parentExcess+$net*$fraction
        $liquidity=$working-(1-$cov)*$book-$otherAssetBase+$otherPayable+$networkAtDate+$collateral+$depositsAtDate
        $countryBook=[decimal[]]@($portion | ForEach-Object { $_*$book })
        $feeStock=[decimal[]]@(for ($k=0;$k -lt 3;$k++) { 4*$fees*$portion[$k]*(1+$q4.Active[$k]*$fraction) })
        TestD ($working+$plant+$mna) ($equityAtDate+$sources.Bills) 0.00000001 'Opening balance at stub date'
        $stocks[$month]=@{
            Loans=$countryBook;Fees=$feeStock;Deposits=$depositsAtDate;Secured=$collateral;Liquid=$liquidity
            Restricted=[decimal]0;WC=$working;Plant=$plant;Mna=$mna;Debt=$sources.Bills;Equity=$equityAtDate
        }
    }
    @{
        Gross=$gross;Cards=$cardGross;Coverage=$cov;Yield=$annualYield;LossRate=$annualLoss
        Q4Credit=$credit;Q4Fee=$fee;Q4Float=$float;Q4Revenue=$revenue;Q4Loss=$creditLoss
        Q4Opex=$opex;Q4NI=$net;Q4Capex=$capex;Q4Pretax=$pretax;Q4Tax=$tax;Q4Interest=$billInterest
        Nov=$stocks[2];Dec=$stocks[3]
    }
}

function ValueReview ([string]$id,[int]$version,[decimal]$discount,[switch]$NoBorrow,[switch]$HoldRatios) {
    $policy=$cases[$id]
    $start=BuildQuarter $version
    $prev=$start.Nov
    $termFactor=[decimal]1
    $presentCash=[decimal]0
    $creditTaxBalance=$rollTaxAsset
    $leverage=$debtFraction
    if ($id -eq 'T' -or $NoBorrow) { $leverage=[decimal]0 }
    $history=[System.Collections.Generic.List[object]]::new()
    $geoIds='BR','MX','CO'
    for ($p=1;$p -le 10;$p++) {
        $n=$p-1
        $openingRun=$prev
        $duration=[decimal]1
        $decSlice=[decimal]0
        if ($p -eq 1) {
            $duration=[decimal]11/12
            $decSlice=[decimal]1/3
            if ($version -ge 2) { $openingRun=$start.Dec }
        }
        $bk=[decimal[]]::new(3)
        $fr=[decimal[]]::new(3)
        $sales=[decimal]0
        for ($j=0;$j -lt 3;$j++) {
            $active=(100+[decimal]$policy[$geoIds[$j]][$n])/100
            $loanPerActive=[decimal]$policy.Intensity[$n]
            if ($j -gt 0) { $loanPerActive += [decimal]$policy.RegionalIntensity*(10-$p)/10 }
            $bk[$j]=$prev.Loans[$j]*$active*(1+$loanPerActive/100)
            $fr[$j]=$prev.Fees[$j]*$active*(1+[decimal]$policy.FeeActive[$n]/100)
            $sales+=($openingRun.Loans[$j]+$bk[$j])*[decimal]$policy.Yield[$n]/200+($openingRun.Fees[$j]+$fr[$j])/2
        }
        $gross=SumD $bk
        $sales=$sales*$duration+($start.Q4Credit+$start.Q4Fee)*$decSlice
        $globalDirect=[decimal]0.75
        $globalOperating=[decimal]0.07
        if ($id -eq 'G') {
            $global=[decimal]$policy.CrossVolume[$n]*[decimal]$policy.CrossYield[$n]/100
            $globalDirect=[decimal]$policy.CrossDirect[$n]/100
            $globalOperating=[decimal]$policy.CrossOpex[$n]
        } else { $global=[decimal]$policy.Global[$n] }
        $global=$global*$duration+$q4.Global*$decSlice
        $restricted=[decimal]0
        if ($id -eq 'T') { $restricted=$retainedStressCash[$n] }
        $deposit=$gross*[decimal]$policy.Dep[$n]/100
        $securedNow=$deposit*$securedBase/$sources.Deposits
        if ($id -eq 'T') { $securedNow *= [decimal]0.85 }
        $cardShare=EndValue ($start.Cards/$start.Gross) $policy.CardEnd $p
        $netAssets=$gross*(1-(EndValue $start.Coverage $policy.AllowEnd $p))
        $network=$gross*$cardShare*$sources.Network/$start.Cards
        if ($version -ge 3) {
            $mixDenominator=$portion[0]+$regionalSettlement*($portion[1]+$portion[2])
            $network=($bk[0]+$regionalSettlement*($bk[1]+$bk[2]))*$cardShare*$sources.Network/($start.Cards*$mixDenominator)
        }
        $fixedCurrent=$sources.Goodwill+$sources.Dta
        $nonCreditScale=(SumD $fr)/(4*$fees)
        $otherAssets=$fixedCurrent+($otherAssetBase-$fixedCurrent)*$nonCreditScale-$rollTaxAsset+$creditTaxBalance
        $otherDebts=$otherPayable*$nonCreditScale
        $netFinance=$gross*[decimal]$policy.WC[$n]/100+$restricted
        $wc=$netFinance+$otherAssets-$otherDebts+[decimal]0.1*$global
        $liquidityOutsideWc=$deposit+$securedNow+$network+$otherDebts-$netAssets-$otherAssets
        $liquidityYield=EndValue 0.116 $policy.FloatEnd $p
        if ($HoldRatios -and $p -gt 5) {
            $fifth=$history[4]
            $wcRatio=$fifth.WC/$fifth.Revenue
            $revenueBeforeWc=$sales+$global+($prev.Liquid-$prev.Restricted+$liquidityOutsideWc-$restricted)*$liquidityYield/2
            $wc=$wcRatio*$revenueBeforeWc/(1-$wcRatio*$liquidityYield/2)
        }
        $liquidity=$liquidityOutsideWc+$wc
        $float=($openingRun.Liquid-$openingRun.Restricted+$liquidity-$restricted)*$liquidityYield*$duration/2+$start.Q4Float*$decSlice
        $bank=$sales+$float
        $revenue=$bank+$global
        $runBank=$bank
        $runGlobal=$global
        $ratiosDuration=$duration
        if ($p -eq 1 -and $version -ge 2) {
            $runBank-=($start.Q4Credit+$start.Q4Fee+$start.Q4Float)*$decSlice
            $runGlobal-=$q4.Global*$decSlice
            $ratiosDuration=[decimal]1
        }
        $runRevenue=$runBank+$runGlobal
        $depRate=EndValue 0.109 $policy.DepEnd $p
        $secRate=EndValue 0.096 0.076 $p
        $billRate=EndValue $q4.BillRate 0.104 $p
        if ($id -eq 'C') { $billRate+=[decimal]0.005*$p/10 }
        if ($id -eq 'T') {
            $secRate+=[decimal]0.028*(10-$p)/10
            $billRate+=[decimal]0.018*(10-$p)/10+[decimal]0.008
        }
        $depExpense=($openingRun.Deposits+$deposit)*$depRate*$duration/2+$q4.DepInterest*$decSlice
        $secExpense=($openingRun.Secured+$securedNow)*$secRate*$duration/2+$q4.SecInterest*$decSlice
        $charge=($gross+(SumD $openingRun.Loans))*[decimal]$policy.ECL[$n]*$duration/200+$start.Q4Loss*$decSlice
        $financeExpense=$runBank*(EndValue 0.021 0.015 $p)*$ratiosDuration+$q4.OtherInterest*$decSlice
        $transaction=$runBank*(EndValue $q4.Transaction 0.0225 $p)+$runGlobal*$globalDirect
        if ($version -ge 2) { $transaction+=$start.Q4Revenue*$q4.Transaction*$decSlice }
        $daRate=[decimal]$policy.DA[$n]/100
        $cxRate=[decimal]$policy.Capex[$n]/100
        $da=$runRevenue*$daRate*$ratiosDuration+$q4.DA*$decSlice
        $capex=$runRevenue*$cxRate*$ratiosDuration+$leaseCapex*$duration+$start.Q4Capex*$decSlice
        $opEx=$runBank*([decimal]$policy.Ops[$n]/100+[decimal]0.0265)*$ratiosDuration+$globalOperating*$duration
        $opEx+=$runRevenue*($daRate+(EndValue 0.020 0.014 $p))*$ratiosDuration+$start.Q4Opex*$decSlice
        $op=$revenue-$depExpense-$secExpense-$charge-$financeExpense-$transaction-$opEx
        $associate=[decimal]0.0013*$runRevenue
        $otherInvestment=$runBank*$policy.Other
        if ($version -ge 2) {
            $associate+=$q4.Associate*$decSlice
            $otherInvestment+=$q4.OtherInv*$decSlice
        }
        if ($HoldRatios -and $p -gt 5) {
            $op=$revenue*$fifth.Op/$fifth.Revenue
            $da=$revenue*$fifth.DA/$fifth.Revenue
            $capex=$revenue*$fifth.Capex/$fifth.Revenue
        }
        $interest=$prev.Debt*$billRate*$duration+$start.Q4Interest*$decSlice
        $pretax=$op-$interest-$associate
        $normalTax=[decimal]$policy.Tax[$n]/100
        $bookTax=[math]::Max([decimal]0,$pretax*$normalTax)
        if ($version -ge 2 -and $p -eq 1) {
            $bookTax=[math]::Max([decimal]0,($pretax-$start.Q4Pretax*$decSlice)*$normalTax+$start.Q4Tax*$decSlice)
        }
        if ($version -eq 5) {
            $fy27=$calendarTax
            if ($id -eq 'T') { $fy27+=$taxStressPremium }
            if ($p -eq 1) { $bookTax=[math]::Max([decimal]0,($pretax-$start.Q4Pretax/3)*$fy27+$start.Q4Tax/3) }
            if ($p -eq 2) { $bookTax=[math]::Max([decimal]0,$pretax*($normalTax+($fy27-$normalTax)/12)) }
        }
        $taxRelease=[math]::Min($creditTaxBalance,[math]::Min($taxUse[$n],$bookTax*[decimal]0.30))
        $creditTaxBalance-=$taxRelease
        $otherAssets-=$taxRelease
        $wc-=$taxRelease
        $ni=$pretax-$bookTax
        $common=$ni-[math]::Max([decimal]0,$minority*$ni)
        $netInvest=$capex-$da+$otherInvestment+$wc-$prev.WC
        $financing=[math]::Max(-$prev.Debt,$netInvest*$leverage)
        $owner=$common-$netInvest+$financing
        $plant=$prev.Plant+$capex-$da
        $mna=$prev.Mna+$otherInvestment
        $debt=$prev.Debt+$financing
        $equity=$prev.Equity+$common-$owner
        $opLiab=$deposit+$securedNow+$otherDebts+$network
        $assets=$otherAssets+$plant+$mna+$netAssets+$liquidity
        TestD $assets ($opLiab+$debt+$equity) 0.00000001 "$id/$version/P$p balance"
        if ($HoldRatios -and $p -gt 5) {
            TestD ($wc/$revenue) ($fifth.WC/$fifth.Revenue) 0.00000001 "$id held working capital"
        }
        $termFactor*=1+$discount
        $presentCash+=$owner/$termFactor
        $prev=@{
            Loans=$bk;Fees=$fr;Deposits=$deposit;Secured=$securedNow;Liquid=$liquidity;Restricted=$restricted
            WC=$wc;Plant=$plant;Mna=$mna;Debt=$debt;Equity=$equity;Revenue=$revenue;Op=$op
            DA=$da;Capex=$capex;Owner=$owner;Tax=$bookTax;Common=$common;Associate=$associate;Rate=$billRate;NormalTax=$normalTax
        }
        $history.Add($prev)
    }
    $longR=$discount
    if ($null -ne $policy.R) { $longR=$policy.R }
    $g=$policy.G
    $terminalOp=($prev.Op-$prev.Associate)*(1+$g)
    $nopat=$terminalOp*(1-$prev.NormalTax)
    $ni11=($terminalOp-$prev.Rate*$prev.Debt)*(1-$prev.NormalTax)*(1-$minority)
    $reinvest=$nopat*$g/$longR
    $cash11=$ni11-(1-$leverage)*$reinvest
    $terminal=$cash11/($discount-$g)
    $raw=($presentCash+$terminal/$termFactor+$parentExcess)/$reviewShares
    @{
        Value=[math]::Max([decimal]0,$raw);P1=$history[0];P2=$history[1];PVOwner=$presentCash
        NOPAT11=$nopat;Investment11=$reinvest;Terminal=$terminal;PVTerm=$terminal/$termFactor;Factor=$termFactor
    }
}


$weighted=[decimal]0
$distressedShortfall=$sources.Equity-$creditNet*$distressAssetsHaircut-($liquidTotal-$sources.ParentLiquid)*$distressLiquidityHaircut-$distressResolutionCosts
$parentSalvage=[math]::Max([decimal]0,$sources.ParentLiquid-$parentCashDeployedInResolution)
$recovery=$parentSalvage+[math]::Max([decimal]0,$distressedShortfall-$parentSalvage)
$distressedFair=$recovery/((1+$rate)*$reviewShares)
TestD $distressedFair 0 0 'Distressed recovery'
"DISTRESS|$(DisplayD @($distressedShortfall,($distressedShortfall/(1+$rate)/$reviewShares),$distressedFair))"
$finalValues=@{}
for ($version=0;$version -lt $appliedIds.Count;$version++) {
    $now=$distressedFair*$distressP
    $basis=BuildQuarter $version
    "BASE|$($appliedIds[$version])|$(DisplayD @($basis.Gross,$basis.Yield,$basis.LossRate,$basis.Q4Revenue,$basis.Q4NI,(SumD $basis.Nov.Loans),(SumD $basis.Dec.Loans),$basis.Dec.Deposits,$basis.Nov.WC))"
    foreach ($id in $cases.Keys) {
        $v=ValueReview $id $version $rate
        TestD $v.Value $expected[$id][$version] 0.00000051 "$($appliedIds[$version]) $id per-share reproduction"
        $now+=$cases[$id].P*$v.Value
        "VALUE|$($appliedIds[$version])|$id|$(DisplayD @($v.Value,$v.P1.Revenue,$v.P1.Common,$v.P1.Owner,$v.P1.Tax,$v.P2.Common,$v.P2.Tax,$v.PVOwner,$v.NOPAT11,$v.Investment11,$v.Terminal,$v.PVTerm,$v.Factor))"
        if ($version -eq 5) {
            $finalValues[$id]=$v.Value
            $bounds=@(
                (ValueReview $id 5 ($rate-[decimal]0.01)).Value
                (ValueReview $id 5 ($rate+[decimal]0.01)).Value
                (ValueReview $id 5 $rate -NoBorrow).Value
                (ValueReview $id 5 $rate -HoldRatios).Value
            )
            for ($k=0;$k -lt 4;$k++) {
                TestD $bounds[$k] $compareSensitivity[$id][$k] 0.00000051 "$id sensitivity $k"
            }
            "SENS|$id|$(DisplayD $bounds)"
        }
    }
    $delta=$now-$weighted
    if ($version -gt 0) {
        TestD $delta $publishedEffects[$version] 0.00000051 "$($appliedIds[$version]) weighted effect"
    }
    "WEIGHTED|$($appliedIds[$version])|$(DisplayD @($now,$delta))"
    $weighted=$now
}
$finalValues['D']=$distressedFair

# Read the published outcomes and change-log rows and verify the exact presentation.
$compareMd = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
$refuteMd = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$changePattern = '(?m)^\| (R[1-4]|C1) \| ([BRGCT]) \| ([0-9.]+) \u2192 ([0-9.]+) \| \$([0-9.]+) \u2192 \$([0-9.]+)'
$changeRows = [regex]::Matches($refuteMd+$compareMd,$changePattern)
if ($changeRows.Count -ne 25) { throw 'Unexpected number of applied value changes in published logs.' }
$changesSeen=@{}
foreach ($line in $changeRows) {
    $finding=$line.Groups[1].Value
    $id=$line.Groups[2].Value
    $changeKey=$finding+$id
    if ($changesSeen.ContainsKey($changeKey)) { throw "Duplicate change $changeKey." }
    $changesSeen[$changeKey]=$true
    $n=[array]::IndexOf($appliedIds,$finding)
    TestD ([decimal]$line.Groups[3].Value) $cases[$id].P 0 "$changeKey previous probability"
    TestD ([decimal]$line.Groups[4].Value) $cases[$id].P 0 "$changeKey revised probability"
    TestD ([decimal]$line.Groups[5].Value) $expected[$id][$n-1] 0 "$changeKey previous value"
    TestD ([decimal]$line.Groups[6].Value) $expected[$id][$n] 0 "$changeKey revised value"
}
$begin=$compareMd.IndexOf('## Outcome table')
$end=$compareMd.IndexOf('## Change log',$begin)
$published = $compareMd.Substring($begin,$end-$begin)
$matchPattern = '(?m)^\| ([BRGCTD]) \| ([^|]+) \| ([0-9.]+) \| \$([0-9.]+) \|'
$publishedRows=[regex]::Matches($published,$matchPattern)
if ($publishedRows.Count -ne $compareCents.Count) { throw 'Outcome table row count.' }
$sumP=[decimal]0
$sumRounded=[decimal]0
$jsonItems=@()
$seen=@{}
$culture=[cultureinfo]::InvariantCulture
foreach ($row in $publishedRows) {
    $id=$row.Groups[1].Value
    $name=$row.Groups[2].Value
    $p=[decimal]$row.Groups[3].Value
    $fv=[decimal]$row.Groups[4].Value
    if ($seen.ContainsKey($id) -or [string]::IsNullOrWhiteSpace($name)) { throw 'Missing name or duplicate ID.' }
    $seen[$id]=$true
    if ($name -cne $compareCents[$id][0]) { throw "$id name mismatch." }
    if ($id -ne 'D') {
        if ($name -cne $cases[$id].Name) { throw "$id name differs from the outcome definition." }
        TestD $p $cases[$id].P 0 "$id probability changed"
    } else { TestD $p $distressP 0 'D probability changed' }
    TestD $p $compareCents[$id][1] 0 "$id probability mismatch"
    $step=[decimal]0.05
    if ($p -lt [decimal]0.10) { $step=[decimal]0.01 }
    TestD ($p%$step) 0 0 "$id probability step"
    TestD $fv $compareCents[$id][2] 0 "$id printed value mismatch"
    TestD $fv ([math]::Round($finalValues[$id],2,[MidpointRounding]::AwayFromZero)) 0 "$id incorrect final rounded value"
    $sumP+=$p
    $sumRounded+=$p*$fv
    $encodedName=ConvertTo-Json -InputObject $name -Compress
    $jsonItems+=('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $encodedName,$p.ToString('0.00',$culture),$fv.ToString('0.00',$culture))
}
TestD $sumP 1 0.000000001 'Printed probability total'
TestD ([math]::Round($sumRounded,2)) ([math]::Round($weighted,2)) 0 'Use printed outcomes for whole-cent fair value'
$json="["+[Environment]::NewLine+($jsonItems -join (','+[Environment]::NewLine))+[Environment]::NewLine+"]"
$parsed=ConvertFrom-Json -InputObject $json
if ($json[0] -ne '[' -or $json[-1] -ne ']' -or $parsed.Count -ne $publishedRows.Count) { throw 'JSON shape.' }
for ($k=0;$k -lt $parsed.Count;$k++) {
    $item=$parsed[$k]
    $properties=@($item.PSObject.Properties.Name)
    if (($properties -join ',') -cne 'name,probability,fair_value') { throw 'Unexpected JSON fields.' }
    if ($item.name -cne $publishedRows[$k].Groups[2].Value -or $item.probability -is [string] -or $item.fair_value -is [string]) { throw 'JSON type or name mismatch.' }
    TestD ([decimal]$item.probability) ([decimal]$publishedRows[$k].Groups[3].Value) 0 'JSON probability'
    TestD ([decimal]$item.fair_value) ([decimal]$publishedRows[$k].Groups[4].Value) 0 'JSON per-share value'
}
"CHECK|$(DisplayD @($sumP,$sumRounded,$weighted,([math]::Round($sumRounded,2))))|$($changeRows.Count) change-log entries"
$json

