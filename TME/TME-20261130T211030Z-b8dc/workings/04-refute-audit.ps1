param([switch]$Schedules)
$ErrorActionPreference = 'Stop'

# Independent reconstruction. Source amounts are RMB millions. Driver arrays
# are percentages restated from 03-model.md, with P1, P5 and P10 anchors.
$fx = 6.6527d
$shareMillions = 3159867702d / 2d / 1000000d
$rate = 4.93d / 100d + 4.41d / 100d
$weights = @{ A=0.50d; B=0.15d; C=0.30d; D=0.05d }
$cashFloor = 0.07d
$minority = 0.03d

# FY2025 Form 20-F F-4/F-10, Note 29; Q3 6-K nine-month income, cash and
# non-IFRS adjustment tables. Entries are FY25, 9M25, 9M26, respectively.
$flows = [ordered]@{
    Revenue=32902,24261,25769; Music=26726,19627,21801; Social=6176,4634,3968;
    Membership=17660,13282,14345; Gross=14535,10673,11318; Opex=4857,3610,4038;
    Operating=13364,10524,8402; DepositInterest=1054,796,731; OtherGains=2632,2665,391;
    Pretax=13277,10505,8311; Tax=1924,1438,1402; Net=11353,9067,6909; Common=11056,8853,6716;
    DA=1375,1025,1273; SBC=669,508,552; CFO=10231,7840,10396
}
$baseline = @{}
foreach ($line in $flows.Keys) {
    $v = $flows[$line]
    $baseline[$line] = [decimal]$v[0] - [decimal]$v[1] + [decimal]$v[2]
}
$baseline.Core = $baseline.Operating - $baseline.DepositInterest - $baseline.OtherGains

# Annual Note 29(a) cash effects and June interim cash-flow details, FY23–25.
$annualWCCash = @{
    FY23 = -204d,7d,85d,52d,846d;
    FY24 = -539d,-15d,72d,1845d,193d;
    FY25 = -355d,-17d,-416d,-783d,538d
}
$annualCashCapex = @{ FY23=165d,456d,543d; FY24=319d,713d,0d; FY25=305d,883d,0d }
$juneCapexTTM = (305d+883d) + (193d+239d) - (131d+427d)
$juneOperatingWCUse = 665d+485d # two reported categories, 2026 prospectus liquidity section

# September filing. Rebuild invested capital from sources of funds, then
# reconcile it separately to operating assets less operating liabilities.
$totalAssets = 122357d
$bookEquity = 80581d
$funded = 10034d + 5855d + 5878d + 123d + 206d
$liquid = 22633d + 12719d + 16140d
$financialPortfolio = 18608d + 2759d + 1019d + 55d
$debtLikeCurrent = 410d + 218d + 108d
$debtLikeLong = 230d + 216d
$otherClaims = $debtLikeCurrent + $debtLikeLong
$minimumCashSep = $cashFloor * $baseline.Revenue
$currentAssetsSep = 96d + 3659d + 4132d
$currentLiabsSep = 7098d + 4232d + 869d + 4844d - $debtLikeCurrent
$longAssets = 29773d + 463d + 574d
$longLiabs = 1584d + 480d + 573d - $debtLikeLong
$fixedSep = 1645d + 2236d + 296d + 5550d
$capitalSep = $bookEquity + $funded + $otherClaims - $liquid - $financialPortfolio + $minimumCashSep
$debtFraction = $funded / $capitalSep

$decSales = [decimal[]](4600,2400,880,1280) | ForEach-Object { $_ / 3d }
$decGrossRates = 0.50d,0.26d,0.52d,0.40d
$decExpenseRates = 0.035d,0.070d,0.065d
$decCapexRate = 0.041d
$decDARate = 0.05d
$splitAudio = 0.53d
$ytdAcquired = 407d + 850d
$fy26 = @(14345d - $splitAudio * $ytdAcquired + 4600d; 7456d - (1d-$splitAudio)*$ytdAcquired + 2400d; $ytdAcquired+880d; 3968d+1280d)
$audioComparableYear = 3520d
$yearRates = @{ A=0.02d; B=0.025d; C=0.01d }
$returnOld = @{ A=0.125d; B=0.135d; C=$rate }
$returnRevised = @{ A=0.125d; B=0.125d; C=$rate }

$inputs = @{
    A=@('1.5,1.4,.4','4,3,1.6','4,2.7,1.5','1,1.2,.8','5,3.3,1.3','3,1.9,.9','-8,-3.5,-.7','-3,-1.6,0',
        '50.5,52,51','26,28.3,28.5','51,52.5,52','39.5,37,35.5','3.6,3.8,3.7','6.9,6.8,6.7','6.2,5.7,5.8',
        '22.8,22.7,22.5','-23.8,-23.2,-22','4.1,5.2,0','4.8,3.5,3.2','3.25,3.7,3.8');
    B=@('2,1.8,.6','4.5,3.7,1.9','5.5,3.7,1.9','1.5,1.3,1','12,7.5,2','6.5,4,1.4','-8,-3.5,-.7','-3,-1.6,0',
        '51,53,52','26,29.3,29.5','51.5,56,55','39.5,37,35.5','3.8,3.9,3.7','7.3,7.2,7','6.4,5.7,5.5',
        '23.5,24.3,23.8','-22.8,-21.4,-20.5','4.8,6.5,0','5,4.2,3.6','3.25,3.7,3.8');
    C=@('-1,-3,-.5','1.8,.2,1.3','1,-1.5,1','-2,-1.5,.2','3,.6,1','1,.2,.6','-10,-5,-1','-3,-2,-.4',
        '48.7,44.9,43.3','25,22.5,22.1','49.5,47,45.5','38.5,34.5,33','4.3,6,5.2','7.1,7.3,6.8','6.6,6.7,6.3',
        '23.6,25,24.5','-22.8,-18.3,-17.1','4.2,4.6,0','4.8,3.7,3','3.25,4.4,4.6')
}

function Add-All([decimal[]]$Items) {
    [decimal]$s = 0
    foreach ($item in $Items) { $s = $s + $item }
    return $s
}
function Check-Equal([decimal]$A,[decimal]$B,[string]$Label) {
    if ([math]::Abs($A-$B) -gt 0.00000001d) { throw "$Label mismatch $A vs $B" }
}
function Blend([decimal[]]$Anchors,[int]$P) {
    if ($P -lt 6) { return (($Anchors[0] * (5-$P)) + ($Anchors[1] * ($P-1))) / 4d }
    return (($Anchors[1] * (10-$P)) + ($Anchors[2] * ($P-5))) / 5d
}
function Rates-For([string]$Id,[int]$P) {
    foreach ($inputLine in $inputs[$Id]) {
        [decimal[]]$parts = $inputLine -split ','
        (Blend $parts $P) / 100d
    }
}
function Print-Line([object[]]$Items) {
    ($Items | ForEach-Object { if ($_ -is [decimal]) { $_.ToString('F7',[Globalization.CultureInfo]::InvariantCulture) } else { $_ } }) -join ' | '
}
Check-Equal (2d * 2d + 1d / 4d) 4.25d 'Known arithmetic'
Check-Equal (Add-All @($weights.Values)) 1d 'Probability sum'
Check-Equal ($totalAssets-$bookEquity) 41776d 'Filed liabilities'
Check-Equal ($currentAssetsSep+$minimumCashSep+$fixedSep+$longAssets-$currentLiabsSep-$longLiabs) $capitalSep 'Invested capital from assets'
Check-Equal ($baseline.Gross-$baseline.Opex) $baseline.Core 'Core earnings bridge'
Check-Equal ($baseline.Music+$baseline.Social) $baseline.Revenue 'Filed revenue add-up'

$decTotal = Add-All $decSales
$decGross = 0d
foreach ($j in 0..3) { $decGross += $decSales[$j] * $decGrossRates[$j] }
$decEBIT = $decGross - $decTotal * (Add-All $decExpenseRates)
$valuationTrailingSales = $baseline.Revenue + 2d * ($decTotal - 8641d / 3d)
$scaleNov = $valuationTrailingSales / $baseline.Revenue
$opWCnov = ($currentAssetsSep+$minimumCashSep-$currentLiabsSep) * $scaleNov
$wcMovement = $opWCnov - ($currentAssetsSep+$minimumCashSep-$currentLiabsSep)
$novNetFixed = 2d * $decTotal * ($decCapexRate-$decDARate)
$octNovNetInvestment = $novNetFixed + $wcMovement
$novFunded = $funded + $octNovNetInvestment * $debtFraction
$octNovCommon = (2d*$decEBIT-$funded*0.0325d/6d) * 0.82d * (1d-$minority)
$octNovCF = $octNovCommon - (1d-$debtFraction) * $octNovNetInvestment
$liquidNov = $liquid + $octNovCF + $cashFloor * ($valuationTrailingSales-$baseline.Revenue)
$nonOpValue = ($liquidNov-$cashFloor*$valuationTrailingSales)*0.75d + 18608d*0.9d + 2759d*0.7d + 1074d*0.6d - $otherClaims
$startFixed = $fixedSep + $novNetFixed
$startCapital = $capitalSep + $octNovNetInvestment
$startEquity = $startCapital - $novFunded

function Replay-Case([string]$Id,[int]$Version,[decimal]$Discount,[bool]$ZeroDraw,[bool]$HoldRatios) {
    # 0 replay, 1 fixed P10 fade endpoint, 2 common December cash and costs,
    # 3 equal terminal R for the shared protected franchise in A and B.
    [decimal]$g = $yearRates[$Id]
    [decimal]$baseR = $returnOld[$Id]
    if ($Version -ge 3) { $baseR = $returnRevised[$Id] }
    [decimal]$termR = $baseR
    if ($Id -eq 'C') { $termR = $Discount }
    [decimal]$fraction = $debtFraction
    if ($ZeroDraw) { $fraction = 0d }
    $op = [System.Collections.Generic.List[object]]::new()
    $stream = @(4600d,2400d,880d,1280d)
    for ($t=1; $t -le 10; $t++) {
        $rates = @(Rates-For $Id $t)
        $stream = @(foreach ($j in 0..3) {
            $factor = 1d+$rates[2*$j]+$rates[2*$j+1]+$rates[2*$j]*$rates[2*$j+1]
            if ($t -gt 1) { $stream[$j] * $factor }
            elseif ($j -eq 2) { $decSales[$j]+($audioComparableYear-$decSales[$j])*$factor }
            else { $decSales[$j]+($fy26[$j]-$decSales[$j])*$factor }
        })
        $sales = Add-All $stream
        $gp = Add-All @(foreach ($j in 0..3) { $stream[$j]*$rates[8+$j] })
        $opex = $sales*($rates[12]+$rates[13]+$rates[14])
        $da = $sales*$rates[18]
        $capex = $sales*$rates[17]
        if ($Version -ge 2 -and $t -eq 1) {
            $gp = $decGross + (Add-All @(foreach ($j in 0..3) { ($stream[$j]-$decSales[$j])*$rates[8+$j] }))
            $opex = $decTotal*(Add-All $decExpenseRates) + ($sales-$decTotal)*($rates[12]+$rates[13]+$rates[14])
            $da = $decTotal*$decDARate + ($sales-$decTotal)*$rates[18]
            $capex = $decTotal*$decCapexRate + ($sales-$decTotal)*$rates[17]
        }
        $op.Add([pscustomobject]@{ Sales=$sales; GP=$gp; Opex=$opex; Margin=($gp-$opex)/$sales;
            Noncash=$rates[15]; WC=$rates[16]+$cashFloor; Interest=$rates[19]; Tax=(Blend @(18d,19d,20d) $t)/100d;
            DA=$da/$sales; Capex=$capex/$sales })
    }

    $fixed = $startFixed
    $equity = $startEquity
    $debt = $novFunded
    $priorWC = $opWCnov
    $factorAtT = 1d
    $present = 0d
    $table = [System.Collections.Generic.List[object]]::new()
    for ($t=1; $t -le 10; $t++) {
        $record = $op[$t-1]
        $sales = $record.Sales
        $margin = $record.Margin
        $capexRatio = $record.Capex
        $daRatio = $record.DA
        $wcRatio = $record.WC
        $noncashRatio = $record.Noncash
        if ($t -gt 5) {
            $marginForTarget = $op[9].Margin
            if ($Version -eq 0) { $marginForTarget = $margin }
            $matureCapex = $op[9].DA + $g/$baseR*$marginForTarget*(1d-$op[9].Tax) - ($g/(1d+$g))*$op[9].WC
            $capexRatio = ($op[4].Capex*(10-$t) + $matureCapex*($t-5)) / 5d
        }
        if ($HoldRatios -and $t -gt 5) {
            $frozen = $op[4]
            $margin = $frozen.Margin
            $daRatio = $frozen.DA
            $wcRatio = $frozen.WC
            $noncashRatio = $frozen.Noncash
            $capexRatio = $frozen.Capex
        }
        $ebit = $sales*$margin
        $cashInterest = $record.Interest*$debt
        $tax = ($ebit-$cashInterest)*$record.Tax
        $minorityProfit = ($ebit-$cashInterest-$tax)*$minority
        $common = $ebit-$cashInterest-$tax-$minorityProfit
        $fixed += $sales*($capexRatio-$daRatio)
        $wc = $sales*$wcRatio
        $opLiabs = $longLiabs + $sales*($noncashRatio+$cashFloor-$wcRatio)
        $opAssets = $longAssets + $fixed + $sales*($noncashRatio+$cashFloor)
        $inv = $sales*($capexRatio-$daRatio) + $wc - $priorWC
        $draw = $fraction*$inv
        $debt += $draw
        $ownerCash = $common - $inv + $draw
        $equity += $common - $ownerCash
        Check-Equal $opAssets ($equity+$debt+$opLiabs) "$Id period $t balance sheet"
        Check-Equal $ownerCash ($common + $daRatio*$sales - $capexRatio*$sales - ($wc-$priorWC) + $draw) "$Id period $t owner flow"
        $factorAtT *= 1d+$Discount
        $present += $ownerCash/$factorAtT
        $table.Add([pscustomobject]@{ Period=$t; Revenue=$sales; EBIT=$ebit; NOPAT=$ebit*(1d-$record.Tax); Common=$common;
            Owner=$ownerCash; Invest=$inv; Gross=$record.GP; Opex=$record.Opex; Capex=$capexRatio*$sales; DA=$daRatio*$sales;
            DWC=$wc-$priorWC; Draw=$draw; Assets=$opAssets; Liabs=$opLiabs; Debt=$debt; Equity=$equity })
        $priorWC = $wc
    }

    $terminalRevenue = $sales*(1d+$g)
    $terminalOperating = $terminalRevenue*$margin
    $terminalNOPAT = $terminalOperating*(1d-$record.Tax)
    $terminalNet = ($terminalOperating-$debt*$record.Interest)*(1d-$record.Tax)*(1d-$minority)
    $required = $terminalNOPAT*$g/$termR
    if (!$HoldRatios -and $Discount -eq $rate) {
        Check-Equal $required ($terminalRevenue*($capexRatio-$daRatio)+($terminalRevenue-$sales)*$wcRatio) "$Id terminal increase in operating capital"
    }
    $terminalDraw = $fraction*$required
    $terminalOwner = $terminalNet-$required+$terminalDraw
    $terminalRaw = $terminalOwner/($Discount-$g)
    $pvTerminal = $terminalRaw/$factorAtT
    $raw = ($present+$pvTerminal+$nonOpValue)/$fx/$shareMillions
    $value = [math]::Max(0d,$raw)
    [pscustomobject]@{ Price=$value; Raw=$raw; PV=$present/$fx; PVTerm=$pvTerminal/$fx; TV=$terminalRaw/$fx;
        TermNOPAT=$terminalNOPAT/$fx; TermNI=$terminalNet/$fx; TermInvest=$required/$fx; TermDraw=$terminalDraw/$fx;
        TermOwner=$terminalOwner/$fx; Rows=$table; R=$termR; G=$g }
}

$dRecover = 0.92d*($liquidNov*0.15d + 18608d*0.70d)-$novFunded-$otherClaims
$dFactor = 1d
foreach ($year in 1..3) { $dFactor *= 1d+$rate }
$dUnfloored = $dRecover/$dFactor/$fx/$shareMillions
$dPrice = [math]::Max(0d,$dUnfloored)
foreach ($line in $flows.Keys) { Print-Line @($line,$baseline[$line],($baseline[$line]/$fx)) }
foreach ($year in @('FY23','FY24','FY25')) {
    Print-Line @('WC investment / gross capex USD',$year,(-(Add-All $annualWCCash[$year])/$fx),((Add-All $annualCashCapex[$year])/$fx))
}
Print-Line @('June capex trailing / H1 operating WC use USD',($juneCapexTTM/$fx),($juneOperatingWCUse/$fx))
Print-Line @('Core EBIT',$baseline.Core,($baseline.Core/$fx),'L',$debtFraction,'shares',$shareMillions,'r',$rate)
Print-Line @('Total Q4',($decTotal*3d/$fx),'Q4 gross',($decGross*3d/$fx),'Q4 EBIT',($decEBIT*3d/$fx),'Nov liquid',($liquidNov/$fx),'net excess',($nonOpValue/$fx))
Print-Line @('D raw/price',($dRecover/$fx),$dUnfloored,$dPrice)

$memo = @{}
foreach ($version in 0..3) {
    $memo[$version] = @{}
    $weighted = $weights.D*$dPrice
    foreach ($id in @('A','B','C')) {
        $calc = Replay-Case $id $version $rate $false $false
        $memo[$version][$id] = $calc
        $weighted += $weights[$id]*$calc.Price
        Print-Line @($version,$id,$calc.Price,$calc.PV,$calc.PVTerm,$calc.TermNOPAT,$calc.TermNI,$calc.TermInvest,$calc.TermDraw,$calc.TermOwner)
    }
    $memo[$version].Weighted = $weighted
    $delta = 0d
    if ($version -gt 0) { $delta = $weighted-$memo[$version-1].Weighted }
    Print-Line @('Weighted',$version,$weighted,$delta)
}

foreach ($id in @('A','B','C')) {
    $original = $memo[0][$id]
    $final = $memo[3][$id]
    $low = Replay-Case $id 3 ($rate-0.01d) $false $false
    $high = Replay-Case $id 3 ($rate+0.01d) $false $false
    $unfunded = Replay-Case $id 3 $rate $true $false
    $frozen = Replay-Case $id 3 $rate $false $true
    $originalFrozen = Replay-Case $id 0 $rate $false $true
    Print-Line @('Sensitivities',$id,$final.Price,$low.Price,$high.Price,$unfunded.Price,$frozen.Price,'Original frozen',$originalFrozen.Price)
    $p1 = $final.Rows[0]
    $p5 = $final.Rows[4]
    $p10 = $final.Rows[9]
    Print-Line @('P1',$id,($p1.Revenue/$fx),($p1.EBIT/$fx),($p1.Owner/$fx),'P5 margin',($p5.EBIT/$p5.Revenue),'P10 margin',($p10.EBIT/$p10.Revenue))
    Print-Line @('Incremental P1-P5 / P5-P10 EBIT per dollar revenue',$id,(($p5.EBIT-$p1.EBIT)/($p5.Revenue-$p1.Revenue)),(($p10.EBIT-$p5.EBIT)/($p10.Revenue-$p5.Revenue)))
    Print-Line @('P10 capex share / terminal reinvestment share',$id,($p10.Capex/$p10.Revenue),($final.TermInvest/$final.TermNOPAT))
    if ($Schedules) {
        'P | revenue | EBIT | common earnings | DA | capex | WC change | borrowing | owner CF | assets | liabilities | debt | equity'
        foreach ($row in $final.Rows) {
            Print-Line @($row.Period,($row.Revenue/$fx),($row.EBIT/$fx),($row.Common/$fx),($row.DA/$fx),($row.Capex/$fx),($row.DWC/$fx),($row.Draw/$fx),($row.Owner/$fx),($row.Assets/$fx),($row.Liabs/$fx),($row.Debt/$fx),($row.Equity/$fx))
        }
    }
}


