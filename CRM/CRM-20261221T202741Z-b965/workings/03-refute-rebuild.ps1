[CmdletBinding()]
param([switch]$Diagnostics)

$ErrorActionPreference = 'Stop'
# Load declared driver and cost inputs, never the original projections or formulas.
$sourceModel = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$first = $sourceModel.IndexOf('$valuationDate =')
$lastInput = $sourceModel.IndexOf('$fy27NineRevenue =')
if ($first -lt 0 -or $lastInput -le $first) { throw 'Input boundaries missing.' }
. ([scriptblock]::Create($sourceModel.Substring($first,$lastInput-$first)))

# Quarter/fiscal cutoffs and guidance independently tied to the earnings release and 10-Q.
$q4Sales = 46.325 - 34.108
$q4Ebit = 46.325*.20 - 7.335
$q4Cfo = 14.996*1.045 - 9.604
$filedQ3Revenue = 11.630
$frac = 41/92
$lastSales = 46.325-$frac*($q4Sales-11.201)
$grossOct = 39.295+.560
$startDebt = 39.50+.560-.030
$lend = $grossOct/($grossOct+40.963-6.624-.702-12.226+2.500)
$startCash = 6.624+.702+.28*$q4Cfo-1.900-.150-.030-(.44*.796)
$nonOp = $startCash-2.500+.8*5.100+.65*(12.226-5.100)
# Rune Form S-8 and Exhibit 107. Apply the existing economic-share method and vesting proxy.
$runeOptions = 66994
$runeRsus = 34762
$runeExercise = 16.80
$awardReference = 227.75
$rsuVesting = 34.0/40.0
$runeEquivalentShares = $runeOptions*(1-$runeExercise/$awardReference)+$runeRsus*$rsuVesting
$openingShares = $shares
$dilutedShares = $openingShares+$runeEquivalentShares/1e9
$reported = [ordered]@{ A=@(212.28,.50,'Paid Attach'); B=@(363.76,.25,'Workflow Expansion')
    C=@(83.31,.15,'Portable Workflows'); D=@(120.34,.04,'Trust Failure'); E=@(0.00,.01,'Liquidity Restructuring')
    F=@(206.06,.05,'Braze Blocked') }

function Element {
    param([double[]]$Array,[int]$Index)
    if ($Index -lt $Array.Count) { return $Array[$Index] }
    return 0.0
}
function CostAt {
    param([hashtable]$Paths,[int]$Year)
    $grid = @(1,2,5,10,20)
    $a = 0
    while ($Year -gt $grid[$a+1]) { $a++ }
    $mix = ($Year-$grid[$a])/($grid[$a+1]-$grid[$a])
    $c = @{}
    foreach ($key in $Paths.Keys) { $c[$key] = $Paths[$key][$a]+$mix*($Paths[$key][$a+1]-$Paths[$key][$a]) }
    return $c
}
function Rebuild {
    param([string]$Id,[switch]$FreezeDebt,$Peak,$Base)
    $h = $cases[$Id]
    $gross = New-Object 'System.Collections.Generic.List[object]'
    $purchases = New-Object 'System.Collections.Generic.List[object]'
    $prev = @((21.519+.635*$q4Sales),(10.994+.322*$q4Sales),(1.595+.043*$q4Sales))
    $season = @((.635*$q4Sales/$prev[0]),(.322*$q4Sales/$prev[1]),(.043*$q4Sales/$prev[2]))
    $fund = if ($FreezeDebt) {0.0} else {$lend}
    $ri = if ($h.Return -eq 0) {$r} else {$h.Return}
    $cashWc = $minimumCash+$openAr+$openPrepaids-$openApExFinance-$openDeferred
    $rr = $operatingRou+$otherOperatingAssets-$operatingLeaseLiability-$otherOperatingLiabilities
    $fixed=$openPpe; $int=$openFinite; $good=$openGoodwill; $comm=$openCommission; $borrowed=$startDebt
    $capital=$cashWc+$rr+$fixed+$int+$good+$comm-$borrowed
    $line=0.0
    for ($j=0;$j -lt $h.Periods;$j++) {
        $p=$j+1
        $cyc=Element $revenueCycle $j
        $appGrowth=.01*($h.Seats[$j]+$h.Price[$j]+$h.Agents[$j])-$cyc
        $dataGrowth=.01*($h.DataBase[$j]+$h.DataUse[$j])-.80*$cyc
        $svcGrowth=[math]::Min(.055,[math]::Max(-.08,.01+.35*$appGrowth))
        $appMna=Element @(.29,.09) $j
        if ($h.Deals[0] -gt 0) { $appMna+=Element @(.78,.32) $j }
        $dataMna=Element @(.12,.04) $j
        $fiscal=@(($prev[0]*(1+$appGrowth)+$appMna),($prev[1]*(1+$dataGrowth)+$dataMna),($prev[2]*(1+$svcGrowth)))
        $a=$fiscal[0]-$frac*$season[0]*($fiscal[0]-$prev[0])
        $d=$fiscal[1]-$frac*$season[1]*($fiscal[1]-$prev[1])
        $s=$fiscal[2]-$frac*$season[2]*($fiscal[2]-$prev[2])
        $prev=$fiscal
        $v=$a+$d+$s
        $x=CostAt $costInputs[$h.Costs] $p
        $signed=0.0; $fee=0.0
        if ($p -eq 1) {$signed=$h.Deals[0]+$h.Deals[1];$fee=$h.Fee}
        $cx=$x.Capex*$v
        $dep=$fixed/$equipmentLife+.10*$cx
        $amort=(Element $legacyAmortFiscal $p)*(1-$stubFiscalTail)
        if ($p -eq 1) {$amort+=$frac*$legacyAmortFiscal[0]}
        else {$amort+=(Element $legacyAmortFiscal $j)*$stubFiscalTail}
        if ($p -le $listenLife) {$amort+=$listenFinite/$listenLife}
        $amort+=.5*$signed*$acquiredAssetFiniteShare/$newIntangibleLife
        foreach ($lot in $purchases) {
            $take=[math]::Min($lot.Left,$lot.Flow)
            $amort+=$take
            $lot.Left-=$take
        }
        $amort=[math]::Min($int,$amort)
        $addedComm=$x.AddComm*$v
        $usedComm=($comm+.5*$addedComm)/$commissionLife
        $incident=Element $costCycle $j
        $recurring=$matureCycleAllowance*[math]::Max(0.0,[math]::Min(1.0,($p-6)/4))
        # All functional SBC allocations sum to one. Total cost therefore deducts SBC once.
        $operatingCosts=$a*$x.Apps+$d*$x.Data+$s*$x.Services+$v*($x.Rd+$x.Sales+$x.Ga+$x.Resize+$x.ExtraWork+$x.Sbc+$incident+$recurring)+$dep+$amort+$usedComm
        $profit=$v-$operatingCosts
        if ($p -eq 1) {$profit=$profit*(1-$frac*$q4Sales/$v)+$frac*$q4Ebit}
        $bcyc=Element $balanceCycle $j
        $arr=$x.Ar+.4*$bcyc; $pr=$x.Prepaid; $apr=$x.Ap; $def=$x.Deferred-.6*$bcyc
        $rights=$x.Bought*$v
        if ($Peak) {
            $dep=$v*$Peak.Dep; $amort=$v*$Peak.Amort; $cx=$v*$Peak.Cx
            $arr=$Peak.Ar; $pr=$Peak.Pre; $apr=$Peak.Ap; $def=$Peak.Def
            $profit=$Peak.Margin*$v
            $rights=$Base[$j].Rights
        }
        $nw=$v*($arr+$pr-$apr-$def+$minimumCash/$lastSales)
        $deltaW=$nw-$cashWc
        $interest=$borrowed*$x.Interest
        $tax=[math]::Max(0.0,($profit-$interest)*$cashTaxRate-(Element $carryoverTaxBenefit $j))
        $ni=$profit-$interest-$tax-$fee
        $commNet=$addedComm-$usedComm
        $withoutRights=$cx-$dep-$amort+$deltaW+$commNet+$signed
        if (-not $Peak -and $p -gt $h.Periods-3) {
            $weight=($p-$h.Periods+3)/3
            $rights=[math]::Max(0.0,(1-$weight)*$rights+$weight*($h.G/$ri*$profit*(1-$cashTaxRate)-$withoutRights))
        }
        $investment=$withoutRights+$rights
        $newDebt=$fund*$investment
        if ($Id -eq 'D' -and $p -le 3) {
            if ($newDebt -gt 0) {
                $limit=if ($p -lt 3) {[math]::Max(0.0,5.0-$line)} else {0.0}
                $newDebt=[math]::Min($limit,$newDebt)
            }
            $line=[math]::Max(0.0,$line+$newDebt)
        }
        $cash=$ni-$investment+$newDebt
        $newFinite=$acquiredAssetFiniteShare*($signed+$rights)
        $purchases.Add(@{Left=$newFinite-.5*$signed*$acquiredAssetFiniteShare/$newIntangibleLife; Flow=$newFinite/$newIntangibleLife})
        $fixed+=$cx-$dep
        $int+=$newFinite-$amort
        $good+=$signed+$rights-$newFinite
        $comm+=$commNet
        $borrowed+=$newDebt
        $capital+=$ni-$cash
        $cashWc=$nw
        if ([math]::Abs($fixed+$int+$good+$comm+$cashWc+$rr-$borrowed-$capital) -gt 1e-7) {throw "Unbalanced $Id $p"}
        $gross.Add([pscustomobject]@{P=$p; Revenue=$v; Ebit=$profit; Ni=$ni; Margin=$profit/$v; Debt=$borrowed; Cf=$cash
            Dep=$dep/$v; Amort=$amort/$v; Cx=$cx/$v; Ar=$arr; Pre=$pr; Ap=$apr; Def=$def; Rights=$rights })
    }
    return ,$gross
}

function ValueStream {
    param([string]$Id,$Rows,[double]$Rate,[switch]$FreezeDebt)
    $h=$cases[$Id]; $z=$Rows[$Rows.Count-1]; $g=$h.G
    $coupon=(CostAt $costInputs[$h.Costs] $h.Periods).Interest
    $ret=if ($h.Return -eq 0) {$Rate} else {$h.Return}
    $lending=if ($FreezeDebt) {0.0} else {$lend}
    $ebit=$z.Ebit*(1+$g); $nopat=$ebit*(1-$cashTaxRate)
    $i=$nopat*$g/$ret
    $b=$i*$lending
    $int1=$coupon*$z.Debt
    $ni1=($ebit-$int1)*(1-$cashTaxRate)
    $c1=$ni1-$i+$b
    $baseTv=$c1/($Rate-$g)
    $adjustment=(1-$cashTaxRate)*$coupon*($b-$g*$z.Debt)/($Rate*($Rate-$g))
    $tv=$baseTv-$adjustment
    $check=0.0; $k=1.0; $disc=1+$Rate; $futureDebt=$z.Debt
    for ($p=1;$p -le 700;$p++) {
        $check+=(($ebit*$k-$coupon*$futureDebt)*(1-$cashTaxRate)-($i-$b)*$k)/$disc
        $futureDebt+=$b*$k; $k*=1+$g; $disc*=1+$Rate
    }
    if ([math]::Abs($tv-$check) -gt 0.000001) {throw "Direct terminal sum failed for $Id"}
    $pv=0.0
    foreach ($z1 in $Rows) {$pv+=$z1.Cf/[math]::Pow(1+$Rate,$z1.P)}
    $futureFactor=[math]::Pow(1+$Rate,$h.Periods)
    $equityValue=$pv+$tv/$futureFactor+$nonOp
    return [pscustomobject]@{ Prior=($pv+$baseTv/$futureFactor+$nonOp)/$openingShares
        AfterInterest=$equityValue/$openingShares; After=$equityValue/$dilutedShares
        ExplicitPv=$pv; TerminalPv=$tv/$futureFactor; OpeningDebt=$z.Debt; Nopat=$nopat; Invest=$i; Borrow=$b
        Interest=$int1; Income=$ni1; Cf=$c1; EquivalentCf=$tv*($Rate-$g); PriorTv=$baseTv; Adjustment=-$adjustment; Tv=$tv }
}

function ToCents {
    param([double]$Number)
    return [decimal][math]::Round($Number,2,[MidpointRounding]::AwayFromZero)
}
$results=[ordered]@{}
$sum=@(0.0,0.0,0.0,0.0)
$rawRecovery=$exitRevenue*$exitCashEbitdaMargin*$exitMultiple+$exitAssetProceeds-$startDebt-$exitAdministrationAndOtherClaims
foreach ($id in $reported.Keys) {
    if ($id -eq 'E') {
        $e=[math]::Max(0.0,$rawRecovery)/[math]::Pow(1+$r,$exitYears)/$dilutedShares
        $results[$id]=@{Prior=$e;AfterInterest=$e;After=$e;Low=$e;High=$e;Freeze=$e;Peak=$e}
        continue
    }
    $y=Rebuild $id
    $val=ValueStream $id $y $r
    if ((ToCents $val.Prior) -ne $reported[$id][0]) {throw ('Rebuilt {0} at {1}, expected {2}' -f $id,$val.Prior,$reported[$id][0])}
    $maximum=$y | Sort-Object @{Expression='Margin';Descending=$true},P | Select-Object -First 1
    $peakY=Rebuild $id -Peak $maximum -Base $y
    $noBorrowY=Rebuild $id -FreezeDebt
    $results[$id]=@{Rows=$y; Terminal=$val; Prior=$val.Prior; AfterInterest=$val.AfterInterest; After=$val.After; PeakPeriod=$maximum.P
        Low=(ValueStream $id $y ($r-.01)).After;High=(ValueStream $id $y ($r+.01)).After
        Freeze=(ValueStream $id $noBorrowY $r -FreezeDebt).After; Peak=(ValueStream $id $peakY $r).After }
    $prob=$reported[$id][1]
    $sum[0]+=$prob*$y[0].Revenue;$sum[1]+=$prob*$y[0].Ni;$sum[2]+=$prob*$y[1].Revenue;$sum[3]+=$prob*$y[1].Ni
}
'Q4 revenue/EBIT/CFO: {0:N3}/{1:N3}/{2:N3}B. Q3 annualized: {3:N3}B. Excess: {4:N3}B. L: {5:P4}. E residual: {6:N3}B.' -f $q4Sales,$q4Ebit,$q4Cfo,($filedQ3Revenue*4),$nonOp,$lend,$rawRecovery
'| ID | P1 sales | P1 NI | P2 sales | P2 NI | P5 sales | P10 sales | P5 deviation | P10 deviation |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $cases.Keys) {
    $row=$results[$id].Rows
    $size=$cases[$id].Size
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:P2} | {8:P2} |' -f $id,$row[0].Revenue,$row[0].Ni,$row[1].Revenue,$row[1].Ni,$row[4].Revenue,$row[9].Revenue,($row[4].Revenue/$size[0]-1),($row[9].Revenue/$size[1]-1)
}
'| Weighted | {0:N3} | {1:N3} | {2:N3} | {3:N3} | | | | |' -f $sum[0],$sum[1],$sum[2],$sum[3]
'Rune economic share equivalents {0:N0}; updated economic diluted shares {1:N6}M.' -f $runeEquivalentShares,($dilutedShares*1000)
'Weighted P1/P2 EPS {0:N2}/{1:N2}. A EPS {2:N2}/{3:N2}.' -f ($sum[1]/$dilutedShares),($sum[3]/$dilutedShares),($results.A.Rows[0].Ni/$dilutedShares),($results.A.Rows[1].Ni/$dilutedShares)
''
'| ID | Terminal opening debt | NOPAT | Net income | Investment | Borrow | Interest | First FCFE | Gordon-equivalent FCFE | Prior TV | Interest adjustment | Revised TV | PV term | PV explicit |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $cases.Keys) {
    $t=$results[$id].Terminal
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N3} | {9:N3} | {10:N3} | {11:N3} | {12:N3} | {13:N3} |' -f $id,$t.OpeningDebt,$t.Nopat,$t.Income,$t.Invest,$t.Borrow,$t.Interest,$t.Cf,$t.EquivalentCf,$t.PriorTv,$t.Adjustment,$t.Tv,$t.TerminalPv,$t.ExplicitPv
}
''
'| ID | Modeled | Rebuilt original | After interest | Final | -100bp | +100bp | No borrowing | Peak ratios | Peak period |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$priorTotal=[decimal]0;$interestTotal=[decimal]0;$total=[decimal]0;$ps=[decimal]0
$lines=New-Object 'System.Collections.Generic.List[string]'
foreach ($id in $reported.Keys) {
    $a=[decimal]$reported[$id][0];$b=[decimal]$reported[$id][1];$name=$reported[$id][2]
    $new=ToCents $results[$id].After
    $v=$results[$id]
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9} |' -f $id,$a,$v.Prior,$v.AfterInterest,$new,$v.Low,$v.High,$v.Freeze,$v.Peak,$v.PeakPeriod
    $priorTotal+=$a*$b;$interestTotal+=(ToCents $v.AfterInterest)*$b;$total+=$new*$b;$ps+=$b
    $culture = [cultureinfo]::InvariantCulture
    $lines.Add('  {"name": "'+$name+'", "probability": '+$b.ToString('F2',$culture)+', "fair_value": '+$new.ToString('F2',$culture)+'}')
}
$json='['+[environment]::NewLine+($lines -join (','+[environment]::NewLine))+[environment]::NewLine+']'
$probability=[decimal]0;$recheck=[decimal]0
foreach ($entry in ($json | ConvertFrom-Json)) {
    $probability+=[decimal]$entry.probability
    $recheck+=[decimal]$entry.probability*[decimal]$entry.fair_value
}
if ($ps -ne 1 -or $probability -ne 1 -or $recheck -ne $total) {throw 'Printed probability or fair value differs from JSON.'}
'Weighted original {0:F4}, after interest {1:F4}, final {2:F4}, printed cents {3:F2}, probability {4:F2}.' -f $priorTotal,$interestTotal,$total,$total,$ps
'Weighted effects from printed rows: interest {0:+0.0000;-0.0000}, Rune share equivalents {1:+0.0000;-0.0000}.' -f ($interestTotal-$priorTotal),($total-$interestTotal)
$json
