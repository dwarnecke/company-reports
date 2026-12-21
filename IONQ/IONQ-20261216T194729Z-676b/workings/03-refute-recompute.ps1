param(
    [decimal]$Shares = 523,
    [decimal]$Treasury = 0.0484,
    [decimal]$ERP = 0.0462,
    [decimal]$P1SbcFloor = 0,
    [switch]$Export
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1') # Driver inputs only.
$start = $inputData
$R0 = $Treasury + $ERP
function Sum-Amount([decimal[]]$Numbers) {
    $total = [decimal]0
    foreach ($amount in $Numbers) { $total += $amount }
    return $total
}
function Power([decimal]$Base,[int]$N) {
    $answer = [decimal]1
    for ($k=0; $k -lt $N; $k++) { $answer *= $Base }
    return $answer
}
function Between([System.Collections.Specialized.OrderedDictionary]$Points,[int]$T) {
    $index = [int[]]($Points.Keys | ForEach-Object { [int]$_ })
    if ($Points.Contains([string]$T)) { return ,([decimal[]]$Points[[string]$T]) }
    for ($k=1; $k -lt $index.Length; $k++) {
        if ($T -lt $index[$k]) {
            $low = $index[$k-1]
            $high = $index[$k]
            $values = for ($j=0; $j -lt $Points[[string]$low].Count; $j++) {
                (([decimal]$Points[[string]$low][$j] * ($high-$T)) + ([decimal]$Points[[string]$high][$j] * ($T-$low))) / ($high-$low)
            }
            return ,([decimal[]]$values)
        }
    }
    throw "No anchor covers year $T"
}
function Square-Root([decimal]$X) {
    $estimate = [decimal]1
    for ($j=0; $j -lt 18; $j++) { $estimate = ($estimate + $X/$estimate)/2 }
    return $estimate
}
function E-Power([decimal]$X) {
    $power = [decimal]1
    $factorial = [decimal]1
    $sum = [decimal]1
    for ($j=1; $j -le 16; $j++) {
        $power *= $X
        $factorial *= $j
        $sum += $power/$factorial
    }
    return $sum
}
function Warrant([decimal]$Share,[decimal]$Strike,[decimal]$Life,[decimal]$Vol) {
    if ($Share -le 0) { return [decimal]0 }
    $steps=24
    $dt=$Life/$steps
    $up=E-Power ($Vol*(Square-Root $dt))
    $down=1/$up
    $forward=E-Power ($Treasury*$dt)
    $p=($forward-$down)/($up-$down)
    $prob=Power (1-$p) $steps
    $terminal=$Share*(Power $down $steps)
    $expectation=[decimal]0
    for ($k=0; $k -le $steps; $k++) {
        if ($terminal -gt $Strike) { $expectation += ($terminal-$Strike)*$prob }
        $prob=$prob*([decimal]($steps-$k)/($k+1))*($p/(1-$p))
        $terminal*=$up/$down
    }
    return $expectation/(Power $forward $steps)
}
function Tax-Year([decimal]$Taxable,[decimal]$Losses,[decimal]$Credits,[bool]$AddLoss) {
    if ($Taxable -le 0) {
        if ($AddLoss) { $Losses -= $Taxable*[decimal]$start.NewTaxLossFraction }
        return [decimal[]]@(0,$Losses,$Credits)
    }
    $lossDeduction=[math]::Min($Taxable*[decimal]$start.NOLAnnualCap,$Losses)
    $fed=($Taxable-$lossDeduction)*[decimal]$start.Federal
    $creditUsed=[math]::Min($fed*[decimal]$start.CreditAnnualLimit,$Credits)
    return [decimal[]]@(($fed-$creditUsed+$Taxable*[decimal]$start.StateAndForeign),($Losses-$lossDeduction),($Credits-$creditUsed))
}

$securities = [decimal]209.454 + 788.458 + 664.482
$portfolio = [decimal]71.598 * .85 + [decimal]178.134 * .40
$debt0 = [decimal]67.114 + 28.392 + 7.269
$netOperatingAssets = ([decimal]7852.952 - $securities - [decimal]249.732 - 14.126 - 7.554 + 150) -
    ([decimal]2828.513 - 65.610 - 28.392 - 7.269 - 2124.224 - 3.984)
$excess = $securities + [decimal]1990 - 210 - 150 + $portfolio + 14.126 - 3.984
$lev = $debt0/$netOperatingAssets
$recentQ4=[decimal]510-318.549
if ($recentQ4 -ne (Sum-Amount $start.Q4Mix)) { throw 'Guidance and the Q4 build differ.' }
if ((Power 1.1 2) -ne [decimal]1.21) { throw 'Decimal test failed.'}
if ((Sum-Amount (@($cases.Values.P) + $distressProbability)) -ne 1) { throw 'Invalid probability sum.'}
if ($Shares -le 0 -or $R0 -le [decimal]$start.Growth) { throw 'Invalid valuation constants.' }

function Value-Branch([string]$Id,[decimal]$Rate,[string]$Run) {
    if ($Id -eq 'E') {
        $raw=((Sum-Amount $start.DistressAssets)-(Sum-Amount $start.DistressClaims)) / (Power (1+$Rate) $start.DistressYear) / $Shares
        return [pscustomobject]@{ ID=$Id; P=$distressProbability; Value=([math]::Max([decimal]0,$raw)); Raw=$raw; Rows=@() }
    }
    $c = $cases[$Id]
    $loan = $lev
    if ($Run -eq 'no borrowing') { $loan=[decimal]0 }
    $debt = $debt0
    $g = [decimal]$start.Growth
    $taxRate=[decimal]$start.Federal+[decimal]$start.StateAndForeign
    $lossBank=[decimal]$start.OpeningNOL
    $credits=[decimal]$start.Credit
    $cashReserve=[decimal]150
    $ppaBook=[decimal]1145.061+180-30
    $plant=[decimal]859.423+18-75
    $operatingCurrentAssets=[decimal]454.501+55
    $wcDebt=[decimal]467.178+20
    $nwc=$operatingCurrentAssets-$wcDebt
    $otherNetAssets=[decimal]238.058
    $otherOperatingDebt=[decimal]131.856
    $goodwill=[decimal]4182.103
    $minorityBook=[decimal]34.066
    $priorBook=$cashReserve+$goodwill+$plant+$ppaBook+$operatingCurrentAssets+$otherNetAssets-$wcDebt-$otherOperatingDebt-$debt-$minorityBook
    $ownerPvs=[decimal]0
    $previousWafer=[decimal]0
    $previousSales=[decimal]0
    $rows = @(for ($p=1; $p -le $c.Years; $p++) {
        $v=Between $c.Sales $p
        $x=Between $c.Costs $p
        $ramp=[math]::Min([decimal]1,([decimal]$p-1)/4)
        $hours=[decimal]$v[2]*(1-([decimal]1-[decimal]$start.Overrides.PaidHours)*$ramp)
        $rev=[decimal[]]@(($v[0]*$v[1]),($hours*$v[3]),($v[4]*$v[5]),($v[6]*$v[7]*$v[8]),($v[9]*$v[10]),($v[11]*$v[12]),($v[13]*$v[14]),($v[15]*$v[16]))
        $idle=[decimal]0
        if ($stressYears -contains $p) {
            $idle=[decimal]$start.CycleFall
            $rev[3]=[math]::Min($previousWafer,$rev[3])*(1-$idle)
        } elseif ($stressYears -contains ($p-1)) {
            $idle=[decimal]$start.CycleSmoothing
            $rev[3]*=1-$idle
        }
        $variable=[decimal]0
        $fab=$x[7]*(1+$idle)
        for ($j=0; $j -lt 8; $j++) { $variable += $rev[$j] * $x[[math]::Min($j,6)] }
        $direct=$variable+$fab
        $rd=$x[8]
        $sg=$x[9]
        $sbc=$x[10]
        $sales=Sum-Amount $rev
        $capex=$sales*$x[11]
        $physicalDa=$sales*$x[12]
        $otherInv=$sales*$x[13]
        $ppa=[decimal]0
        if ($p -le $ppaAmortization.Count -and ($p -le 8 -or $c.Years -eq 20)) { $ppa=[decimal]$ppaAmortization[$p-1] }
        if ($p -eq 1) {
            $s=[decimal]15/92
            $f=[decimal]350/365
            for ($j=0; $j -lt 8; $j++) { $rev[$j]=$rev[$j]*$f+[decimal]$start.Q4Mix[$j]*$s }
            $direct=$direct*$f+([decimal]42+84+17*$x[6])*$s
            $rd=$rd*$f+100*$s; $sg=$sg*$f+75*$s; $sbc=$sbc*$f+130*$s
            $physicalDa=$physicalDa*$f+78*$s; $ppa=$ppa*$f+47*$s
            $capex=$capex*$f+18*$s; $otherInv=$otherInv*$f+3*$s
            $sales=Sum-Amount $rev
        }
        if ($p -eq 1) { $sbc=[math]::Max($sbc,$P1SbcFloor) }
        $foundry=$rev[3]+$rev[4]+$rev[5]
        $platform=$sales-$foundry
        $currentAssetRatio=$x[14]
        $currentLiabRatio=$x[15]
        $expense=$direct+$rd+$sg+$sbc
        if ($p -eq $c.Fade) {
            $freeze=@(($expense/$sales),($capex/$sales),(($physicalDa+$ppa)/$sales),$currentAssetRatio,$currentLiabRatio)
        }
        if ($Run -eq 'pre-fade' -and $p -gt $c.Fade) {
            $expense=$sales*$freeze[0]
            $capex=$sales*$freeze[1]
            $physicalDa=$sales*$freeze[2]-$ppa
            $currentAssetRatio=$freeze[3]
            $currentLiabRatio=$freeze[4]
        }
        $da=$physicalDa+$ppa
        $ebit=$sales-$expense-$da
        $interest=$debt*[decimal]$start.RateDebt
        $taxSplit=Tax-Year ($ebit-$interest) $lossBank $credits $true
        $tax=$taxSplit[0]; $lossBank=$taxSplit[1]; $credits=$taxSplit[2]
        $nci=[decimal]3+($foundry-540)*[decimal]0.003
        $earnings=$ebit-$interest-$tax-$nci
        $operatingCurrentAssets=$sales*$currentAssetRatio
        $wcDebt=$sales*$currentLiabRatio
        $newNwc=$operatingCurrentAssets-$wcDebt
        $workingCapital=$newNwc-$nwc
        $nwc=$newNwc
        $newInvestment=$capex+$workingCapital+$otherInv-$da
        $newDebt=$loan*$newInvestment
        $ocf=$earnings+$da-$capex-$workingCapital-$otherInv+$newDebt
        $debt+=$newDebt
        $plant+=$capex-$physicalDa
        $ppaBook-=$ppa
        $otherNetAssets+=$otherInv
        $assetBalance=$cashReserve+$goodwill+$plant+$ppaBook+$operatingCurrentAssets+$otherNetAssets
        $operatingLiability=$wcDebt+$otherOperatingDebt
        $priorBook+=$earnings-$ocf
        if ([math]::Abs($assetBalance-$operatingLiability-$debt-$minorityBook-$priorBook) -gt [decimal]0.00001) {
            throw "Balance check failed for $Id/$p."
        }
        $ownerPvs+=$ocf/(Power (1+$Rate) $p)
        $growth=[decimal]0
        if ($p -gt 1) { $growth=$sales/$previousSales-1 }
        $previousSales=$sales
        $previousWafer=$rev[3]
        [pscustomobject]@{
            ID=$Id; P=$p; Revenue=$sales; Growth=$growth; Platform=$platform; Foundry=$foundry; Wafer=$rev[3]; Hours=$hours;
            Direct=$direct; RD=$rd; SGA=$sg; SBC=$sbc; DA=$da; EBIT=$ebit; Margin=($ebit/$sales);
            Interest=$interest; Tax=$tax; NCI=$nci; NI=$earnings; Capex=$capex; WCI=$workingCapital; Other=$otherInv;
            NetDebt=$newDebt; OCF=$ocf; Assets=$assetBalance; OpLiabilities=$operatingLiability; Debt=$debt; CommonBook=$priorBook;
            NOL=$lossBank; Credits=$credits
        }
    })
    $last=$rows[-1]
    $tEbit=$last.EBIT*(1+$g)
    $tInterest=$last.Debt*[decimal]$start.RateDebt
    $tNI=($tEbit-$tInterest)*(1-$taxRate)-$last.NCI*(1+$g)
    $nopat=$tEbit*(1-$taxRate)
    $tInvest=$g/$Rate*$nopat
    $tBorrow=$loan*$tInvest
    $tCash=$tNI-$tInvest+$tBorrow
    $termPv=$tCash/($Rate-$g)/(Power (1+$Rate) $c.Years)
    $tail=[decimal]0
    for ($k=1; $k -le 35 -and ($lossBank -gt [decimal]0.001 -or $credits -gt [decimal]0.001); $k++) {
        $taxable=($tEbit-$tInterest)*(Power (1+$g) ($k-1))
        if ($taxable -le 0) { break }
        $f=Tax-Year $taxable $lossBank $credits $false
        $tail+=($taxable*$taxRate-$f[0])/(Power (1+$Rate) ($c.Years+$k))
        $lossBank=$f[1]; $credits=$f[2]
    }
    $gross=$ownerPvs+$termPv+$tail+$excess
    $shareBase=$Shares
    $warrantCost=[decimal]0
    foreach ($w in $start.Warrants) {
        $warrantCost += [decimal]$w[0]*$shareBase/($shareBase+[decimal]$w[0]) * (Warrant ($gross/$shareBase) $w[1] $w[2] $start.WarrantVolatility)
    }
    $earnout=[decimal]$start.EarnoutShares['ABCD'.IndexOf($Id)]
    $raw=($gross-$warrantCost)/($shareBase+$earnout)
    return [pscustomobject]@{
        ID=$Id; P=[decimal]$c.P; Value=([math]::Max([decimal]0,$raw)); Raw=$raw; Rows=$rows;
        Excess=$excess; PVExplicit=$ownerPvs; PVTerminal=$termPv; TailTax=$tail; NOPAT=$nopat; TermNI=$tNI; TermInvest=$tInvest; TermBorrow=$tBorrow; TermOCF=$tCash;
        P1=$rows[0].Revenue; P2=$rows[1].Revenue; P5=$rows[4].Revenue; P10=$rows[9].Revenue;
        P1NI=$rows[0].NI; P2NI=$rows[1].NI; EndMargin=$last.Margin; EndGrowth=$last.Growth
    }
}
$results=@(foreach ($id in 'A','B','C','D','E') { Value-Branch $id $R0 'base' })
$sensitivity=@(foreach ($id in 'A','B','C','D','E') {
    [pscustomobject]@{ID=$id; Minus=(Value-Branch $id ($R0-[decimal]0.01) 'base').Value;
        Plus=(Value-Branch $id ($R0+[decimal]0.01) 'base').Value;
        NoBorrow=(Value-Branch $id $R0 'no borrowing').Value;
        Frozen=(Value-Branch $id $R0 'pre-fade').Value}
})
$weighted = [decimal]0
foreach ($v in $results) { $weighted += $v.P*$v.Value }
'Rates {0}, debt {1}, invested capital {2}, excess {3:N6}, pooled value {4:N8}' -f $R0,$debt0,$netOperatingAssets,$excess,$weighted
$results | Select-Object -Property ID,P,@{N='PerShare';E={$_.Value.ToString('N8')}},P1,P2,P5,P10 | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
if ($Export) {
    $results | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed-values.csv')
    $results | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed-schedules.csv')
    $sensitivity | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed-sensitivities.csv')
}


