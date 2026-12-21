param([ValidateRange(0,3)][int]$Stage=3,[switch]$Export)
$ErrorActionPreference = 'Stop'

# Prior model's judgment inputs only. No prior forecast or valuation code is run.
$model = Get-Content -LiteralPath "$PSScriptRoot/02-model-dcf.ps1" -Raw
$start = $model.IndexOf('$profiles = [ordered]@{')
$end = $model.IndexOf('# Shared, independently testable estimates.')
if ($start -lt 0 -or $end -le $start) { throw 'Cannot locate the input block' }
. ([scriptblock]::Create($model.Substring($start,$end-$start)))

# Filed values in USD billions: Q3 2026 10-Q cover, balance sheet and notes 1,3,6,10,15.
$base9 = [decimal[]](1.83,.52,.18,2.552,1.657,.763,2.854,2.393,1.741,1.025)
if (($base9[0]+$base9[1]+$base9[2]+$base9[3]) -ne [decimal]5.082) { throw 'SMB split must recover filed subtotal' }
$q4 = [decimal[]](.69,.25,.08,.78,.61,.25,1.03,.82,.59,.36)
$quarterPrior = [decimal[]](2.538,.960,.792,.610)
$q4m = [decimal[]](.142,.360,.074,.077,.050)
$q4f = [decimal[]](.225,.080,.050,.181,.060)
$q4Corp = [decimal[]](.021,.041,.311)
if ($Stage -ge 2) {
    # Todd's November 3 management outlook. 7% Merchant is midpoint of 6%â€“8%;
    # Financial organic 2% less 5pp Digital Payments and 4pp Issuing headwinds.
    $merchantMultiplier = $quarterPrior[0] * [decimal]1.07 / [decimal]2.66
    for ($i=0;$i -lt 6;$i++) { $q4[$i] *= $merchantMultiplier }
    $q4[6] = $quarterPrior[1] * [decimal] .97
    $q4[7] = $quarterPrior[2] * [decimal] .98
    $q4[8] = $quarterPrior[3] * [decimal]1.02
    # Estimate divested 9M revenue from full-quarter management effects and the
    # number of 2026 days consolidated before the August 5 and September 2 sales.
    $base9[6] -= $quarterPrior[1] * [decimal] .05 * 216 / 92
    $base9[7] -= $quarterPrior[2] * [decimal] .04 * 244 / 92
}

$rateBase = [decimal] .0498 + [decimal] .0462
$growth = [decimal] .0275
$tax = [decimal] .24
$shares = ([decimal]532.047720 + [decimal]1.1) / 1000
$debtReported = [decimal]1.254 + [decimal]25.809
$localDebt = [decimal] .641
$debt0 = $debtReported-$localDebt
$extra = [decimal]1.122 + [decimal] .109
$equity0 = [decimal]21.084-$extra
$capital0 = $debt0+$equity0
$leverage = $debt0/$capital0
$wc0 = [decimal] .545 + [decimal]3.826 + [decimal]3.030 - [decimal] .350 - [decimal]1.004 + [decimal]1.056 - [decimal]4.435 - [decimal] .751 - [decimal] .263
$advances0 = [decimal] .350 + [decimal]1.004 - $localDebt
$assets0 = [decimal]3.367 + [decimal]4.274 + [decimal]5.190
$other = [decimal]30.953 + [decimal]2.885 - [decimal] .109 - [decimal]1.434 - [decimal]1.218
$oldAmort = [decimal[]](1.12,.96,.78,.61,.43,.27,.15,.08,.03,0)
$taxCredit = [decimal[]](.10,.10,.08,.06,.04,.02,0,0,0,0)
$localRates = [decimal[]](.16548,.15,.14,.13,.12,.12,.12,.12,.12,.12)
$sensitivityYears = @(1,2,3,5,7,10)
$cycleTrend = [decimal]1.04
$cycle = @{
    3 = [decimal] .90/$cycleTrend-1
    4 = [decimal] .97/($cycleTrend*$cycleTrend)-1
}
$exposures = [decimal[]](1,.15,1.1,1,1,1,.45,.35,.12,.1)
$dateShare = [decimal]12 / 92

function Summation($InputValues) {
    $total = [decimal]0
    foreach ($amount in $InputValues) { $total += [decimal]$amount }
    $total
}

function Interpolated($case, [string]$key, [int]$n) {
    $list = $case[$key]
    $upper = 1
    while ($sensitivityYears[$upper] -lt $n) { $upper++ }
    $lower = $upper-1
    $delta = $sensitivityYears[$upper]-$sensitivityYears[$lower]
    $lowWeight = [decimal]($sensitivityYears[$upper]-$n)/$delta
    ([decimal]$list[$lower]*$lowWeight + [decimal]$list[$upper]*(1-$lowWeight))/100
}

function Revenue-Lines($case) {
    $seed = [decimal[]]@(for ($j=0;$j -lt 10;$j++) {$base9[$j]+$q4[$j]})
    $calendar = New-Object 'System.Collections.Generic.List[object]'
    $calendar.Add($seed)
    $quarters = New-Object 'System.Collections.Generic.List[object]'
    $quarters.Add($q4)
    $bankService = $seed[8]*[decimal] .90
    $bankLicense = $seed[8]-$bankService
    $prior = $seed
    $metrics = @(@('GPV','CloverYield'),@('Seats','Attach'),@('Seats'),@('SMB'),@('Enterprise','EnterpriseYield'),@('Wholesale','WholesaleYield'),@('Digital','DigitalFee'),@('Issuer','IssuerFee'))
    for ($n=1;$n -le 10;$n++) {
        $unshocked = [decimal[]]::new(10)
        for ($j=0;$j -lt 8;$j++) {
            $unshocked[$j]=$prior[$j]
            foreach ($driver in $metrics[$j]) { $unshocked[$j] *= 1+(Interpolated $case $driver $n) }
        }
        $bankService *= 1+(Interpolated $case 'Bank' $n)
        $bankService *= 1+(Interpolated $case 'BankPrice' $n)
        $bankLicense *= 1+(Interpolated $case 'Licenses' $n)
        $unshocked[8]=$bankService+$bankLicense
        $unshocked[9]=$prior[9]*[decimal]1.025
        $shock=[decimal]$cycle[$n]
        $actual=[decimal[]]@(for ($j=0;$j -lt 10;$j++) { $unshocked[$j]*(1+$shock*$exposures[$j]) })
        $calendar.Add($actual)
        $quarters.Add([decimal[]]@(for ($j=0;$j -lt 10;$j++) {$q4[$j]*$actual[$j]/$seed[$j]}))
        $prior=$unshocked
    }
    [pscustomobject]@{Calendar=$calendar; Q4=$quarters}
}

function Expense-Rates($case,[int]$year,[int]$anchorYear) {
    if ($year -eq 0) { return [pscustomobject]@{M=$q4m;F=$q4f;C=$q4Corp} }
    $m=[decimal[]]@(foreach ($key in @('MPeople','MDirect','MOther','MAlloc','MDA')) { Interpolated $case $key $anchorYear })
    $f=[decimal[]]@(foreach ($key in @('FPeople','FDirect','FOther','FAlloc','FDA')) { Interpolated $case $key $anchorYear })
    $s=[decimal]$cycle[$year]
    $m[0]-=$s*[decimal] .10
    $m[1]-=$s*[decimal] .06
    $m[3]-=$s*[decimal] .04
    $f[0]-=$s*[decimal] .07
    $f[3]-=$s*[decimal] .05
    [pscustomobject]@{M=$m;F=$f;C=[decimal[]]((Interpolated $case 'Corp' $anchorYear),(Interpolated $case 'CorpDA' $anchorYear),$oldAmort[$year-1])}
}

function Sum-Basket($revenue) {
    [decimal[]]@((Summation $revenue[0..5]),(Summation $revenue[6..8]),$revenue[9],(Summation $revenue))
}

function Run-Case($case,[decimal]$discountRate,[switch]$NoBorrow,[switch]$Freeze) {
    $activity=Revenue-Lines $case
    $rows=New-Object 'System.Collections.Generic.List[object]'
    $debt=$debt0; $wc=$wc0; $advance=$advances0; $productive=$assets0; $equity=$equity0
    $L=$leverage
    if ($NoBorrow) { $L=0 }
    $pv=[decimal]0; $disc=[decimal]1; $discStep=[decimal]1/(1+$discountRate)
    for ($n=1;$n -le 10;$n++) {
        $shift=($n -eq 1 -or $Stage -ge 1)
        $anchor=$n
        if ($Freeze -and $n -gt 7) { $anchor=7 }
        $basket=Sum-Basket $activity.Calendar[$n]
        $currQ=Sum-Basket $activity.Q4[$n]
        $prevQ=Sum-Basket $activity.Q4[$n-1]
        $current=Expense-Rates $case $n $anchor
        $prior=Expense-Rates $case ($n-1) ([math]::Min(($n-1),$anchor))
        $m=$basket[0]; $f=$basket[1]; $corp=$basket[2]
        $mCosts=$m*(Summation $current.M)
        $fCosts=$f*(Summation $current.F)
        $operatingDa=$m*$current.M[4]+$f*$current.F[4]+$basket[3]*$current.C[1]
        $corpOverhead=$basket[3]*$current.C[0]
        $legacy=$current.C[2]
        if ($shift) {
            $m += $dateShare*($prevQ[0]-$currQ[0])
            $f += $dateShare*($prevQ[1]-$currQ[1])
            $corp += $dateShare*($prevQ[2]-$currQ[2])
            if ($Stage -eq 0) {
                # Submitted P1 formula: calendar rates on modeled period less
                # prior stub, then estimated Q4 2026 rates on the prior stub.
                $mCosts=$m*(Summation $current.M)+$dateShare*$prevQ[0]*((Summation $prior.M)-(Summation $current.M))
                $fCosts=$f*(Summation $current.F)+$dateShare*$prevQ[1]*((Summation $prior.F)-(Summation $current.F))
                $operatingDa=$m*$current.M[4]+$f*$current.F[4]+($m+$f+$corp)*$current.C[1]+$dateShare*($prevQ[0]*($prior.M[4]-$current.M[4])+$prevQ[1]*($prior.F[4]-$current.F[4])+$prevQ[3]*($prior.C[1]-$current.C[1]))
                $corpOverhead=($m+$f+$corp)*$current.C[0]+$dateShare*$prevQ[3]*($prior.C[0]-$current.C[0])
                $legacy += $dateShare*($prior.C[2]-$current.C[2]*$prevQ[3]/($m+$f+$corp))
            } else {
                $mCosts += $dateShare*($prevQ[0]*(Summation $prior.M)-$currQ[0]*(Summation $current.M))
                $fCosts += $dateShare*($prevQ[1]*(Summation $prior.F)-$currQ[1]*(Summation $current.F))
                $operatingDa += $dateShare*($prevQ[0]*$prior.M[4]+$prevQ[1]*$prior.F[4]+$prevQ[3]*$prior.C[1]-$currQ[0]*$current.M[4]-$currQ[1]*$current.F[4]-$currQ[3]*$current.C[1])
                $corpOverhead += $dateShare*($prevQ[3]*$prior.C[0]-$currQ[3]*$current.C[0])
                $priorQuarterLegacy=$prior.C[2]
                if ($n -gt 1) { $priorQuarterLegacy *= $prevQ[3]/(Summation $activity.Calendar[$n-1]) }
                $legacy += $dateShare*($priorQuarterLegacy-$current.C[2]*$currQ[3]/$basket[3])
            }
        }
        $sales=$m+$f+$corp
        $localInterest=$advance*$localDebt/$advances0*$localRates[$anchor-1]
        $earnings=$m-$mCosts+$f-$fCosts-$corpOverhead-$operatingDa+$m*$current.M[4]+$f*$current.F[4]-$legacy-$localInterest
        # Segment D&A is already in its expense baskets. Remove only corporate D&A
        # from segment EBIT, using the period-specific segment D&A reconstruction.
        if ($shift) {
            $segmentDaChange=$dateShare*($prevQ[0]*$prior.M[4]+$prevQ[1]*$prior.F[4]-$currQ[0]*$current.M[4]-$currQ[1]*$current.F[4])
            if ($Stage -eq 0) { $segmentDaChange=$dateShare*($prevQ[0]*$prior.M[4]+$prevQ[1]*$prior.F[4]-$prevQ[0]*$current.M[4]-$prevQ[1]*$current.F[4]) }
            else { $segmentDaChange-=(($m-$basket[0])*$current.M[4]+($f-$basket[1])*$current.F[4]) }
            $earnings+=$segmentDaChange
        }
        $da=$operatingDa+$legacy
        if ($Freeze -and $n -gt 7) { $earnings=$rows[6].Margin*$sales; $da=$rows[6].DA/$rows[6].Revenue*$sales }
        $rate=(Interpolated $case 'Rate' $n)+[decimal] .002
        $interest=$debt*$rate
        $cashTax=($earnings-$interest)*$tax-$taxCredit[$n-1]
        $ni=$earnings-$interest-$cashTax-$sales*[decimal] .0004
        $capex=$sales*(Interpolated $case 'Capex' $anchor)
        $endWc=$sales*(Interpolated $case 'WC' $anchor)
        $endAdv=$m*(Interpolated $case 'Advances' $n)
        $deltaWc=$endWc-$wc; $deltaAdv=$endAdv-$advance
        $netUse=$capex-$da+$deltaWc+$deltaAdv
        $borrow=$netUse*$L
        $owner=$ni-$netUse+$borrow
        $equity+=$ni-$owner; $debt+=$borrow; $productive+=$capex-$da
        $wc=$endWc; $advance=$endAdv
        $capital=$productive+$wc+$advance+$other
        if ([math]::Abs($capital-$equity-$debt) -gt [decimal]1e-9) {throw "Balance does not tie in $($case.Name), period $n"}
        $disc*=$discStep; $pv+=$owner*$disc
        $rows.Add([pscustomobject]@{Period=$n;Merchant=$m;Financial=$f;Corporate=$corp;Revenue=$sales;EBIT=$earnings;Margin=$earnings/$sales;Interest=$interest;Tax=$cashTax;NI=$ni;DA=$da;Capex=$capex;WorkingCapitalInvestment=$deltaWc;OtherInvestment=$deltaAdv;Borrow=$borrow;Owner=$owner;Capital=$capital;Debt=$debt;Equity=$equity;WC=$wc;Advances=$advance;Productive=$productive;Other=$other})
    }
    $last=$rows[9]
    $R=$discountRate
    if ($case.Moat) { $R=[decimal] .13 }
    $termEbit=$last.EBIT*(1+$growth)
    $termRevenue=$last.Revenue*(1+$growth)
    $nopat=$termEbit*(1-$tax)
    $netInvest=$growth/$R*$nopat
    $termBorrow=$L*$netInvest
    $termInterest=$debt*((Interpolated $case 'Rate' 10)+[decimal] .002)
    $termNI=$nopat-(1-$tax)*$termInterest-$termRevenue*[decimal] .0004
    $termOwner=$termNI-$netInvest+$termBorrow
    $pvTerm=$termOwner/($discountRate-$growth)*$disc
    $perShare=($pv+$pvTerm+$extra)/$shares
    [pscustomobject]@{Rows=$rows;PV=$pv;PVTerm=$pvTerm;Nopat=$nopat;TermNI=$termNI;TermInvestment=$netInvest;TermBorrow=$termBorrow;TermOwner=$termOwner;Unfloored=$perShare;Value=[math]::Max([decimal]0,$perShare)}
}

function Resolve-Default([decimal]$discountRate) {
    $fcff=20*[decimal] .1625*(1-$tax)-[decimal] .52
    $atResolution=$fcff/$discountRate+[decimal] .85+[decimal] .193-$debt0-[decimal] .65-1
    $step=[decimal]1/(1+$discountRate)
    $atResolution*$step*$step*$step/$shares
}

if ([decimal]121/[decimal]1.10/[decimal]1.10 -ne 100) { throw 'Known discount check failed' }
if ($rateBase -ne [decimal] .096 -or $capital0 -ne [decimal]46.275 -or $capital0 -ne ($wc0+$advances0+$assets0+$other)) {throw "Rate or opening balance check failed: $rateBase, $capital0, $wc0, $advances0, $assets0, $other"}
$probabilities = [ordered]@{A=[decimal] .45;B=[decimal] .20;C=[decimal] .15;D=[decimal] .10;E=[decimal] .08;F=[decimal] .02}
if ($Stage -ge 3) { $probabilities.A=[decimal] .40; $probabilities.C=[decimal] .20 }
if ((Summation $probabilities.Values) -ne 1) { throw 'Probabilities do not sum to one' }
$result=New-Object 'System.Collections.Generic.List[object]'
foreach ($id in $profiles.Keys) {
    $case=$profiles[$id]
    $value=Run-Case $case $rateBase
    $result.Add([pscustomobject]@{ID=$id;Name=$case.Name;Probability=$probabilities[$id];Value=$value.Value;Unfloored=$value.Unfloored;P1Revenue=$value.Rows[0].Revenue;P1NI=$value.Rows[0].NI;P2Revenue=$value.Rows[1].Revenue;P2NI=$value.Rows[1].NI;P5Revenue=$value.Rows[4].Revenue;P10Revenue=$value.Rows[9].Revenue;P10Growth=$value.Rows[9].Revenue/$value.Rows[8].Revenue-1;P10Margin=$value.Rows[9].Margin;TVInvestment=$value.TermInvestment;PV=$value.PV;PVTerm=$value.PVTerm;RateDown=(Run-Case $case ($rateBase-[decimal] .01)).Value;RateUp=(Run-Case $case ($rateBase+[decimal] .01)).Value;BorrowOff=(Run-Case $case $rateBase -NoBorrow).Value;Freeze=(Run-Case $case $rateBase -Freeze).Value})
    if ($Export) { $value.Rows | Export-Csv -LiteralPath "$PSScriptRoot/03-refute-stage$Stage-$id.csv" -NoTypeInformation }
}
$default=Resolve-Default $rateBase
$defaultFloored=[math]::Max([decimal]0,$default)
$result.Add([pscustomobject]@{ID='F';Name='Funding Failure';Probability=$probabilities.F;Value=$defaultFloored;Unfloored=$default;P1Revenue=$null;P1NI=$null;P2Revenue=$null;P2NI=$null;P5Revenue=$null;P10Revenue=$null;P10Growth=$null;P10Margin=$null;TVInvestment=$null;PV=$null;PVTerm=$null;RateDown=[math]::Max([decimal]0,(Resolve-Default ($rateBase-[decimal] .01)));RateUp=[math]::Max([decimal]0,(Resolve-Default ($rateBase+[decimal] .01)));BorrowOff=$defaultFloored;Freeze=$defaultFloored})
$raw=Summation @($result | ForEach-Object {$_.Probability*$_.Value})
$display=Summation @($result | ForEach-Object {$_.Probability*[decimal]::Round($_.Value,2)})
"Stage $Stage, weighted unrounded $raw; from displayed values $display."
$result | ForEach-Object { '{0}: P={1} V={2:N5} P1={3:N4}/{4:N4} P2={5:N4}/{6:N4} P5={7:N4} P10={8:N4} Sens={9:N2}/{10:N2}/{11:N2}/{12:N2}' -f $_.ID,$_.Probability,$_.Value,$_.P1Revenue,$_.P1NI,$_.P2Revenue,$_.P2NI,$_.P5Revenue,$_.P10Revenue,$_.RateDown,$_.RateUp,$_.BorrowOff,$_.Freeze }
if ($Export) { $result | Export-Csv -LiteralPath "$PSScriptRoot/03-refute-stage$Stage-values.csv" -NoTypeInformation }

