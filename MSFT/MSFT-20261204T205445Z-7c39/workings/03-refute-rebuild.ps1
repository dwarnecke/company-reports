# Independent audit of the MSFT operating forecast. All money totals are USD billions.
$ErrorActionPreference = 'Stop'
$forecast = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$inputText = (Get-Content -Raw -LiteralPath $forecast) -split '(?m)^function Total', 2
# Load input declarations only. No model functions, valuation outputs or forecast schedules enter the calculation.
. ([scriptblock]::Create($inputText[0]))

$originalAmount = [decimal]2
$listedNoncurrent = [decimal]2.665
$grossBondProceeds = [decimal]24.877
$baseDiscount = [decimal]'0.0508' + [decimal]'0.0462'
$expectedWeights = [decimal]0
foreach ($p in $probabilities.Values) { $expectedWeights += $p }
if ([decimal]::Compare($expectedWeights,[decimal]1) -ne 0) { throw "Probabilities: $expectedWeights" }
if ([decimal]121 / ([decimal]'1.1' * [decimal]'1.1') -ne [decimal]100) { throw 'Known arithmetic failed' }

$periodStart = [datetime]'2026-12-04'
$sepEnd = [datetime]'2026-09-30'
$decEnd = [datetime]'2026-12-31'
$elapsed = [decimal]($periodStart-$sepEnd).Days/($decEnd-$sepEnd).Days
$periodOneProducts = [decimal[]]::new(9)
$periodOneCapex = [decimal]0
$weighting = @((1-$elapsed),1,1,1,$elapsed)
for ($i=0; $i -lt 5; $i++) {
    for ($j=0; $j -lt 9; $j++) {
        $periodOneProducts[$j] += [decimal]$quarters[$i][$j]*[decimal]$weighting[$i]
    }
    $periodOneCapex += [decimal]$quarterCapex[$i]*[decimal]$weighting[$i]
}
# Rebuild the dated asset bridge from the Q1 balance sheet and Notes 1, 4, 9 and 12.
$cashSep = [decimal]64.509
$bondSep = [decimal]35.481
$financeSep = [decimal]70.973
$debtSep = $bondSep+$financeSep
$ppeSep = [decimal]346.844
$goodwillSep = [decimal]119.646
$intangiblesSep = [decimal]17.751
$supplierSep = [decimal]35.7+[decimal]12.6
$otherOperatingSep = [decimal]41.039 - ([decimal]69.011-[decimal]65.968) + ([decimal]30.178-[decimal]27.477)
$tradeAssets = [decimal]62.084+[decimal]1.835+([decimal]57.709-[decimal]35.7)+$openingCashReserve
$tradeLiabilities = [decimal]42.625+[decimal]10.156+([decimal]26.483-[decimal]5.758-[decimal]5.005-[decimal]7.279)+[decimal]69.563
$nwcSep = $tradeAssets-$tradeLiabilities
$capitalSep = $ppeSep+$goodwillSep+$intangiblesSep+$supplierSep+$otherOperatingSep+$nwcSep
$funded = $debtSep/$capitalSep
$toOpenPPE = ([decimal]51-[decimal]13)*$elapsed
$toOpenLease = ([decimal]8-[decimal]1.15)*$elapsed
$prePeriodIncome = ([decimal]45.20+[decimal]0.55-[decimal]1.25)*([decimal]1-[decimal]0.194)*$elapsed
$prePeriodCF = $prePeriodIncome-$toOpenPPE+$toOpenLease-[decimal]7.35
$openingDebt = $debtSep + ([decimal]60.358-$bondSep) + $toOpenLease
$openingPPE = $ppeSep + $toOpenPPE
$openingWC = $nwcSep+[decimal]2
$openingIntangibles = $intangiblesSep+[decimal]0.35
$openingSupplier = $supplierSep+[decimal]5
$openingCash = $cashSep-[decimal]4 + $grossBondProceeds + $prePeriodCF - [decimal]3 - [decimal]7.279
$openingNOA = $openingPPE+$openingWC+$openingIntangibles+$openingSupplier+$goodwillSep+$otherOperatingSep
$excessBeforeQuoted = $openingCash-$openingCashReserve+[decimal]110-[decimal]10
$startRevenue = $periodOneProducts[0]+$periodOneProducts[1]+$periodOneProducts[2]+$periodOneProducts[3]+$periodOneProducts[4]+$periodOneProducts[5]+$periodOneProducts[6]+$periodOneProducts[7]+$periodOneProducts[8]
$seeds = @(100,($periodOneProducts[0]*[decimal]0.0061),100,($periodOneProducts[0]*[decimal]0.0015),
    100,($periodOneProducts[0]*[decimal]0.0024),488,(($periodOneProducts[1]*1000-[decimal]17320)/488),
    52,260,3.8,99,($periodOneProducts[2]*1000/99),100,($periodOneProducts[3]/100),
    100,($periodOneProducts[4]*10),100,($periodOneProducts[5]/100),100,($periodOneProducts[6]/100),
    120,($periodOneProducts[7]*1000/120),227,0.78,48,($periodOneProducts[8]-[decimal]8.49888))

function Rebuild([string]$case, [decimal]$discountRate, [decimal]$quoted, [decimal]$funding, [bool]$flat) {
    if ($case -eq 'E') {
        return [pscustomobject]@{ ID='E'; Fair=[decimal]0; Raw=([decimal]150-185)/$shares; Rows=@() }
    }
    $short = $openingPPE * [decimal]0.39
    $long = $openingPPE - $short
    $oldIntang = $openingIntangibles
    $oldSupplier = $openingSupplier
    $oldWC = $openingWC
    $debt = $openingDebt
    $equity = $openingNOA-$debt
    $priorAzure = [decimal]0
    $priorSales = [decimal]0
    $priorEbit = [decimal]0
    $rOnNew = [decimal]$benchmarkReturn[$case]
    $denom = [decimal]1
    $pvFlow = [decimal]0
    $annual = for ($period=1; $period -le 10; $period++) {
        $x = [decimal[]]::new(27)
        $tenor = [decimal]($period-1)/9
        for ($j=0; $j -lt $x.Count; $j++) {
            $five = [decimal]$drivers5[$case][$j]
            $ten = [decimal]$drivers10[$case][$j]
            if ($period -le 5) {
                $fraction = [decimal]$firstInterval[$period-1]
                $x[$j] = (1-$fraction)*[decimal]$seeds[$j]+$fraction*$five
            } elseif ($period -eq 10) {
                $x[$j] = $ten
            } else {
                $fraction = [decimal]$secondInterval[$period-6]
                $x[$j] = (1-$fraction)*$five+$fraction*$ten/(1+[decimal]$finalDriverGrowth[$j])
            }
        }
        $core = $x[0]*$x[1]
        $training = $x[2]*$x[3]
        $inference = $x[4]*$x[5]
        $azure = $core+$training+$inference
        $workDiscount = 1-[decimal]0.035*$tenor
        $baseSeats = $x[6]*$x[7]*$workDiscount/1000
        $premium = ($x[8]*$x[9]/1000+$x[10])*$workDiscount
        $workplace = $baseSeats+$premium
        $consumer = $x[11]*$x[12]/1000
        $licenses = $x[13]*$x[14]
        $industry = $x[15]*$x[16]/1000
        $support = $x[17]*$x[18]
        $ads = $x[19]*$x[20]
        $games = $x[21]*$x[22]/1000
        $winUnits = if ($period -eq 2) { [decimal]210 } else { $x[23] }
        $windows = $winUnits*$x[24]*$x[25]/1000+$x[26]
        $enterprise = $azure+$workplace+$consumer+$licenses+$industry+$support
        $devices = $windows+$ads+$games
        $sales = $enterprise+$devices

        $shortShare = [decimal]0.73-[decimal]0.16*$tenor
        $shortRate = [decimal]1.45/[decimal]4.7
        $longRate = [decimal]0.061
        $ageDep = $shortRate*$short+$longRate*$long
        $newDep = [decimal]0.16*($shortRate*$shortShare+$longRate*(1-$shortShare))
        $purchases = $sales*[decimal]0.0045
        $amort = $oldIntang*[decimal]0.19
        if ($period -eq 1) {
            $gross = $periodOneCapex
        } else {
            $cloudChange = $azure-$priorAzure
            $newCapital = $cloudChange*[decimal]$incrementalAzureCapital[$case]+[decimal]0.23*($sales-$priorSales-$cloudChange)
            $gross = [math]::Max([decimal](($ageDep+$newCapital)/(1-$newDep)),[decimal]$commitments[$case][$period-1])
            if ($period -gt 7) {
                $terminalStyle = [decimal]0.03/$rOnNew*$priorEbit*$sales/$priorSales*[decimal]0.79
                $mature = ($ageDep+$terminalStyle+$amort-$purchases-$oldWC*($sales/$priorSales-1))/(1-$newDep)
                $fade = [decimal]0.29*($period-7)
                $gross = $mature*$fade+$gross*(1-$fade)
            }
        }
        $equipmentDep = $shortRate*($short+[decimal]0.16*$shortShare*$gross)
        $buildingDep = $longRate*($long+[decimal]0.16*(1-$shortShare)*$gross)
        $da = $equipmentDep+$buildingDep+$amort
        $supplier = [decimal]$supplierBalance[$period-1]+[decimal]0.015*($azure-175)
        $wc = $sales*([decimal]0.175-[decimal]0.02*$tenor+[decimal]0.054-[decimal]0.049-[decimal]0.055)
        $wc += ($games+$windows)*[decimal]0.060 + [decimal]12+[decimal]0.02*($sales-$startRevenue)-[decimal]0.135*$gross
        $wc -= $workplace*[decimal]0.46+$azure*[decimal]0.04+$licenses*[decimal]0.15+$industry*[decimal]0.16
        $c = [decimal[]]::new(8)
        for ($j=0; $j -lt $c.Count; $j++) {
            if ($period -le 5) {
                $t = [decimal]$firstInterval[$period-1]
                $c[$j] = [decimal]$earlyCosts[$j]*(1-$t)+[decimal]$midCosts[$case][$j]*$t
            } else {
                $t = [decimal]($period-5)/5
                $c[$j] = [decimal]$midCosts[$case][$j]*(1-$t)+[decimal]$endCosts[$case][$j]*$t
            }
        }
        $opCosts = $core*$c[0]+$training*$c[1]+$inference*$c[2]+$baseSeats*$c[3]+$premium*$c[4]
        $opCosts += $consumer*[decimal]0.145+$licenses*[decimal]0.105+$industry*[decimal]0.241+$support*[decimal]0.552
        $opCosts += $windows*[decimal]0.411+$ads*[decimal]0.333+$games*[decimal]0.427
        $opex = ($c[5]+$c[6]+$c[7])*$enterprise+([decimal]0.247-[decimal]0.022*$tenor)*$devices
        $ebit = $sales-$opCosts-$opex-$da
        if ($flat -and $period -gt 7) {
            $gross = $locked[0]*$sales
            $da = $locked[1]*$sales
            $wc = $locked[2]*$sales
            $ebit = $locked[3]*$sales
            $equipmentDep = ($da-$amort)*$shortShare
            $buildingDep = $da-$amort-$equipmentDep
        }
        if ($period -eq 7) { $locked = @(($gross/$sales),($da/$sales),($wc/$sales),($ebit/$sales)) }

        $interestRate = [math]::Min([decimal]0.052, [decimal]0.046+[decimal]0.0012*($period-1))
        $interest = $debt*$interestRate
        $taxRate = if ($period -le 3) { [decimal]0.194+[decimal]0.002*($period-1) } else {
            [decimal]0.198+[decimal]0.012*($period-3)/7
        }
        $income = ($ebit-$interest)*(1-$taxRate)+[decimal]$usableTaxCarryforward[$period-1]
        $netInvestment = ($gross-$da)+($wc-$oldWC)+($purchases+$supplier-$oldSupplier)
        $newDebt = $funding*$netInvestment
        $flow = $income+($da-$gross)-($wc-$oldWC)-($purchases+$supplier-$oldSupplier)+$newDebt
        $short = $short+$shortShare*$gross-$equipmentDep
        $long = $long+(1-$shortShare)*$gross-$buildingDep
        $oldIntang = $oldIntang+$purchases-$amort
        $debt += $newDebt
        $equity += $income-$flow
        $balance = $short+$long+$oldIntang+$supplier+$wc+$goodwillSep+$otherOperatingSep
        $gap = $balance-$debt-$equity
        if ([math]::Abs($gap) -gt [decimal]0.000000001) { throw "Balance check $case $period $gap" }
        $denom = $denom*(1+$discountRate)
        $pvFlow += $flow/$denom
        [pscustomobject]@{
            ID=$case; Period=$period; Revenue=$sales; Azure=$azure; Workplace=$workplace; EBIT=$ebit
            NI=$income; TaxRate=$taxRate; DA=$da; Capex=$gross; WC=$wc; Interest=$interest
            Other=$purchases+$supplier-$oldSupplier; Borrow=$newDebt; CF=$flow; Discount=$denom
            NOA=$balance; Debt=$debt; Equity=$equity; Gap=$gap; NetInvestment=$netInvestment
        }
        $oldWC=$wc; $oldSupplier=$supplier
        $priorAzure=$azure; $priorSales=$sales; $priorEbit=$ebit
    }
    $last = $annual[-1]
    $taxFactor = 1-$last.TaxRate
    $termEBIT = $last.EBIT*[decimal]1.03
    $termNOPAT = $termEBIT*$taxFactor
    $required = $termNOPAT*[decimal]0.03/$rOnNew
    $termNI = ($termEBIT-$debt*[decimal]0.052)*$taxFactor
    $termCF = $termNI-(1-$funding)*$required
    $valueTerminal = $termCF/($discountRate-[decimal]0.03)
    $fair = ($pvFlow+$valueTerminal/$denom+$excessBeforeQuoted+$quoted)/$shares
    [pscustomobject]@{ ID=$case; Fair=$fair; Raw=$fair; Rows=$annual; PV=$pvFlow; TermNOPAT=$termNOPAT
        TermInvestment=$required; TermNI=$termNI; TermCF=$termCF; TermValue=$valueTerminal; TermPV=$valueTerminal/$denom }
}

$original = foreach ($case in $probabilities.Keys) { Rebuild $case $baseDiscount $originalAmount $funded $false }
$quotedOnly = foreach ($case in $probabilities.Keys) { Rebuild $case $baseDiscount $listedNoncurrent $funded $false }

# Correct FY27 Q2 product mix on the Sep. 2 Form 8-K comparatives and Oct. 28 guidance.
# Azure and Windows use the guidance midpoints. Xbox combined uses 6% given
# mid-to-high single-digit content/services growth and declining hardware.
$recastAzure = [decimal]24.129
$recastWindows = [decimal]4.481
$recastXbox = [decimal]5.958
$q2Azure = $recastAzure * [decimal]1.495
$q2Workplace = [decimal]36.7+[decimal]26.1-$q2Azure
$q2Windows = $recastWindows * [decimal]0.65
$q2Xbox = $recastXbox * [decimal]1.06
$q2Ads = [decimal]16.15-$q2Windows-$q2Xbox
$quarterRebase = @{0=$q2Azure; 1=$q2Workplace; 6=$q2Ads; 7=$q2Xbox; 8=$q2Windows}

foreach ($product in 0,1,6,7,8) {
    $periodOneProducts[$product] += ($quarterRebase[$product]-[decimal]$quarters[0][$product])*(1-$elapsed)
}
$seeds[1] = $periodOneProducts[0]*[decimal]0.0061
$seeds[3] = $periodOneProducts[0]*[decimal]0.0015
$seeds[5] = $periodOneProducts[0]*[decimal]0.0024
$seeds[7] = ($periodOneProducts[1]*1000-[decimal]17320)/488
$seeds[20] = $periodOneProducts[6]/100
$seeds[22] = $periodOneProducts[7]*1000/120
$seeds[26] = $periodOneProducts[8]-[decimal]8.49888
$corrected = foreach ($case in $probabilities.Keys) { Rebuild $case $baseDiscount $listedNoncurrent $funded $false }
# Published schedules enter here only as a comparison against the independent reconstruction.
$priorTotals = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$priorRows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$maxMatch = [decimal]0
$maxBalance = [decimal]0
foreach ($row in $original.Rows) {
    if ($null -eq $row) { continue }
    $reported = $priorRows | Where-Object { $_.ID -eq $row.ID -and $_.Year -eq $row.Period }
    foreach ($pair in @('Revenue,Sales','Azure,Azure','Workplace,Workplace','NI,NI','DA,DA','Capex,Capex','Interest,Interest','Other,Other','Borrow,Borrow','CF,OwnerCF','Discount,Discount','NOA,NetOperatingAssets','Debt,Debt','Equity,Equity')) {
        $keys = $pair.Split(',')
        $adjusted = [math]::Abs([decimal]$row.($keys[0])-[decimal]$reported.($keys[1]))
        $maxMatch = [math]::Max($maxMatch,$adjusted)
    }
    $maxBalance = [math]::Max($maxBalance,[math]::Abs([decimal]$row.Gap))
}
$effects = foreach ($item in $corrected) {
    $old = $original | Where-Object ID -eq $item.ID
    $published = $priorTotals | Where-Object ID -eq $item.ID
    [pscustomobject]@{ID=$item.ID; Probability=$probabilities[$item.ID]; Published=$published.Value; Independent=$old.Fair; AfterPortfolio=($quotedOnly | Where-Object ID -eq $item.ID).Fair
        Final=$item.Fair; ExplicitPV=$item.PV; TerminalPV=$item.TermPV; TerminalNOPAT=$item.TermNOPAT
        TerminalInvestment=$item.TermInvestment; TerminalOwnerCF=$item.TermCF
        Minus100=(Rebuild $item.ID ($baseDiscount-[decimal]0.01) $listedNoncurrent $funded $false).Fair
        Plus100=(Rebuild $item.ID ($baseDiscount+[decimal]0.01) $listedNoncurrent $funded $false).Fair
        NoBorrow=(Rebuild $item.ID $baseDiscount $listedNoncurrent 0 $false).Fair
        Frozen=(Rebuild $item.ID $baseDiscount $listedNoncurrent $funded $true).Fair }
}
$weighted = [decimal]0
$weightedPrinted = [decimal]0
foreach ($row in $effects) {
    $weighted += [decimal]$row.Probability*[decimal]$row.Final
    $weightedPrinted += [decimal]$row.Probability*[decimal]::Round([decimal]$row.Final,2)
}
# The published result is rounded from the sum of the values displayed to the cent.
if ($maxMatch -gt [decimal]0.00000001) { throw "Model reconstruction discrepancy $maxMatch" }
$priorWeighted = [decimal]0
$quotedWeighted = [decimal]0
foreach ($row in $effects) {
    $priorWeighted += $row.Probability*$row.Independent
    $quotedWeighted += $row.Probability*$row.AfterPortfolio
}
'Findings before rounding: portfolio {0:F6}; guidance mix {1:F6}. Q2 revised mix Azure/workplace/ads/Xbox/Windows {2:F6}/{3:F6}/{4:F6}/{5:F6}/{6:F6}.' -f ($quotedWeighted-$priorWeighted),($weighted-$quotedWeighted),$q2Azure,$q2Workplace,$q2Ads,$q2Xbox,$q2Windows
$effects | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
$corrected.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-schedules.csv')
'Checks: economic data max variance {0}; operating balances max variance {1}; probabilities {2}; final value {3:F4}; using printed values {4:F4}.' -f $maxMatch,$maxBalance,$expectedWeights,$weighted,$weightedPrinted
'Opening: P1 sales {0:F6}, capital September {1:F6}, debt September {2:F6}, debt December {3:F6}, net excess {4:F6}' -f $startRevenue,$capitalSep,$debtSep,$openingDebt,($excessBeforeQuoted+$listedNoncurrent)
$effects | ForEach-Object { '{0}: prior {1:F4}, audit {2:F4}, corrected {3:F4}; sensitivities {4:F2} / {5:F2} / {6:F2} / {7:F2}' -f $_.ID,[decimal]$_.Published,$_.Independent,$_.Final,$_.Minus100,$_.Plus100,$_.NoBorrow,$_.Frozen }



