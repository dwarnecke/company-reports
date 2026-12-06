param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'

$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$discountRate = $treasury + $erp
$shares = [decimal]206.3
$gBase = [decimal]0.0325
$moatReturn = [decimal]0.14
$q4Revenue = [decimal]1015
$q4Other = [decimal]51
$priorQ4Revenue = [decimal]725.607
$q4UsAdShare = [decimal]0.78
$q4AdjEbitda = [decimal]495
$q4Sbc = [decimal]146
$q4SbcTax = [decimal]6
$q4Da = [decimal]4.4
$q4Tax = [decimal]10
$q4TreasuryIncome = [decimal]27
$q4Capex = [decimal]3
$q4Withholding = [decimal]20
$q4Repurchase = [decimal]100
$q4ArChange = [decimal]115
$q4OtherAssetsChange = [decimal]8
$q4PayablesChange = [decimal]12
$q4AccrualChange = [decimal]22
$q4Days = [decimal]92
$priorDays = [decimal]65
$fy27Q4ShareAds = [decimal]0.29
$fy27Q4ShareOther = [decimal]0.25
$q3CashSecurities = [decimal]3033.432
$q3Ar = [decimal]730.083
$q3OtherOperatingAssets = [decimal]106.735
$q3Ap = [decimal]110.246
$q3Accrual = [decimal]238.666
$q3Ppe = [decimal]11.489
$q3Intangible = [decimal]10.086
$q3LeaseAsset = [decimal]28.030
$q3LeaseLiability = [decimal]31.409
$q3Goodwill = [decimal]42.174
$openingDebt = [decimal]0
$startingCashFloor = [decimal]150
$foreignReserve = [decimal]90
$icoFine = [decimal]14.47 * [decimal]1.0801 / [decimal]0.83413
$cashDays = [decimal]25
$adCrisisDecline = [decimal]1 - [decimal]6010 / [decimal]8087
$ordinaryTaxRate = [decimal]0.25
$fedNol = [decimal]1125
$stateNol = [decimal]575
$fedCredit = [decimal]110
$stateCredit = [decimal]35
$distressYear = 6
$distressAssets = [decimal]525
$distressClaims = [decimal]1000

# Driver points P1 through P10, followed by B extension assumptions.
# Mix is modeled direct/app share. Fill and CPM are weighted across all formats.
$paths = [ordered]@{
    A = @{
        Name='Direct Habit'; Prob=[decimal]0.50; Years=10; Freeze=7
        Us=49,48,50,53,56,58,59.5,61,62,63; Int=72,73,75,77,79,84,89,94,98,102
        UsMix=.55,.57,.61,.64,.67,.69,.72,.74,.76,.78; IntMix=.40,.42,.45,.48,.52,.54,.56,.58,.59,.60
        UsCpm=15.1,15.4,15.6,15.8,15.3,15.8,16.1,16.3,16.5,16.6
        IntCpm=6.0,6.4,6.9,7.3,7.4,8.1,8.6,9.0,9.35,9.55
        UsFill=.90; IntFill=.82; Other=150,155,164,172,180,195,208,222,236,250
        Rnd=.215,.217,.217,.211,.204,.199,.195,.199,.203,.205
        Sell=.194,.197,.199,.194,.188,.184,.180,.184,.190,.195
        Admin=.065,.069,.071,.065,.061,.058,.056,.058,.060,.062
        Sbc=.124,.124,.118,.113,.109,.103,.098,.097,.096,.095
        Capex=.0032,.0032,.0033,.0035,.0037,.0040,.0043,.0044,.0044,.0044
        ArDays=73,79,76,74,73,72,71,71,71,71; Hosting=1.90; OtherCost=.10
    }
    B = @{
        Name='Local Networks'; Prob=[decimal]0.20; Years=20; Freeze=15
        Us=51,51,55,61,67,71,74,77,79,80; Int=78,89,106,125,148,165,182,200,218,235
        UsMix=.56,.58,.62,.66,.70,.73,.76,.78,.80,.82; IntMix=.42,.45,.49,.53,.57,.60,.63,.66,.69,.72
        UsCpm=15.2,15.6,16.0,16.5,16.9,17.4,17.8,18.3,18.6,19.0
        IntCpm=6.1,6.5,6.9,7.25,7.6,8.1,8.65,9.15,9.65,10.15
        UsFill=.92; IntFill=.85; Other=155,165,178,190,205,233,266,306,350,400
        Rnd=.222,.228,.230,.226,.218,.208,.200,.192,.188,.184
        Sell=.203,.211,.218,.216,.207,.197,.190,.182,.177,.173
        Admin=.066,.070,.071,.067,.061,.057,.054,.052,.050,.049
        Sbc=.126,.126,.123,.117,.111,.106,.101,.097,.094,.091
        Capex=.0033,.0035,.0038,.0040,.0043,.0046,.0049,.0051,.0052,.0053
        ArDays=74,80,78,77,76,75,74,73,72,72; Hosting=1.93; OtherCost=.10
        GrowthUs=.031,.028,.025,.023,.021,.020,.019,.018,.016,.015
        GrowthInt=.071,.064,.056,.050,.044,.039,.033,.028,.022,.017
        GrowthCpm=.043,.039,.036,.033,.031,.029,.027,.025,.023,.022
        GrowthOther=.105,.095,.085,.075,.065,.059,.053,.049,.045,.042
    }
    C = @{
        Name='Community Erosion'; Prob=[decimal]0.25; Years=10; Freeze=7
        Us=47,45,44,43.5,43,41,39,37,37.4,38; Int=66,61,56,50,45,42,39,36.1,36.5,37
        UsMix=.52,.53,.54,.55,.56,.56,.56,.56,.57,.57; IntMix=.37,.37,.38,.39,.40,.40,.40,.40,.40,.40
        UsCpm=14.5,14.4,14.5,14.55,14.6,14.5,14.4,14.35,14.4,14.55
        IntCpm=5.9,6.15,6.4,6.7,7.0,7.15,7.25,7.35,7.45,7.5
        UsFill=.87; IntFill=.74; Other=142,131,125,122,120,115,110,104,102,100
        Rnd=.230,.240,.254,.252,.250,.251,.252,.256,.261,.265
        Sell=.203,.222,.231,.230,.230,.231,.233,.236,.238,.240
        Admin=.072,.084,.097,.101,.104,.107,.110,.112,.114,.115
        Sbc=.125,.123,.120,.116,.113,.109,.105,.101,.098,.095
        Capex=.0030,.0029,.0028,.0028,.0027,.0027,.0027,.0028,.0029,.0030
        ArDays=76,83,82,80,78,77,76,76,76,76; Hosting=2.09; OtherCost=.14
    }
    D = @{
        Name='Paid Syndication'; Prob=[decimal]0.04; Years=10; Freeze=7
        Us=48,47,49,51,53,54,55,56,56.6,57; Int=70,69,70,71,72,77,82,87,90,93
        UsMix=.53,.55,.58,.61,.64,.67,.70,.72,.74,.76; IntMix=.40,.41,.44,.48,.52,.54,.57,.59,.61,.62
        UsCpm=15.0,15.2,15.4,15.5,15.65,15.85,16.0,16.15,16.3,16.45
        IntCpm=6.0,6.4,6.75,7.15,7.6,8.15,8.65,9.0,9.3,9.45
        UsFill=.89; IntFill=.82; Other=178,235,320,425,550,760,990,1190,1325,1400
        Rnd=.219,.221,.220,.217,.212,.204,.196,.197,.198,.200
        Sell=.191,.192,.190,.185,.179,.172,.167,.172,.175,.178
        Admin=.069,.074,.077,.077,.075,.073,.070,.071,.072,.073
        Sbc=.125,.123,.119,.114,.110,.105,.100,.098,.097,.096
        Capex=.0035,.0038,.0041,.0044,.0048,.0052,.0055,.0058,.0060,.0060
        ArDays=74,79,77,76,75,75,74,74,74,74; Hosting=1.93; OtherCost=.21
    }
}


function Discount([decimal]$rate, [int]$years) {
    $product = 1d
    for ($n = 0; $n -lt $years; $n++) {
        $product *= 1d / (1d + $rate)
    }
    $product
}
if ((Discount .25d 2) -ne .64d) { throw 'Known discount check failed' }
function Advertising([decimal]$users, [decimal]$direct, [decimal]$price, [decimal]$fill, [decimal]$slots, [decimal]$referrals) {
    ($users * $direct * $slots + $users * (1d - $direct) * $referrals) * $price * $fill * .365d
}
if ((Advertising 100d 1d 10d 1d 10d 0d) -ne 3650d) { throw 'Known ad units check failed' }

$elapsed = 65d / 92d
$remaining = 27d / 92d
$q4Income = $q4AdjEbitda - $q4Sbc - $q4SbcTax - $q4Da - $q4Tax
$inQuarterWc = $q4ArChange + $q4OtherAssetsChange - $q4PayablesChange - $q4AccrualChange
$q4CashFlow = $q4Income + $q4Sbc + $q4Da + $q4TreasuryIncome - $q4Capex - $inQuarterWc - $q4Withholding - $q4Repurchase
$usdFine = 14.47d / .83413d * 1.0801d
$exactUsdFine = 14.4725d / .83413d * 1.0801d
$fineDifference = $exactUsdFine - $usdFine
$netExcess = $q3CashSecurities + $elapsed * $q4CashFlow - $startingCashFloor - $foreignReserve - $usdFine
$unusedCommitment = 494.3d
$lettersOfCredit = 5.7d
$commitmentFeeRate = .0015d
$participationFeeRate = .0125d
$frontingFeeRate = .00125d
$facilityFee = $unusedCommitment * $commitmentFeeRate + $lettersOfCredit * ($participationFeeRate + $frontingFeeRate)
$feeEnd = [datetime]::new(2030, 7, 1)
$valuationDate = [datetime]::new(2026, 12, 4)
$beginWc = $q3Ar + $q3OtherOperatingAssets + $startingCashFloor - $q3Ap - $q3Accrual + $elapsed * $inQuarterWc
$beginFixed = $q3Ppe + $elapsed * ($q4Capex - 1.6d)
$beginIntangible = $q3Intangible - $elapsed * ($q4Da - 1.6d)
$constantNetAssets = $q3Goodwill + $q3LeaseAsset - $q3LeaseLiability
$beginCapital = $beginWc + $beginFixed + $beginIntangible + $constantNetAssets

function Calculate([string]$id, [decimal]$rate, [bool]$hold, [bool]$noBorrow, [int]$fix) {
    $case = $paths[$id]
    if ($id -eq 'E') {
        $claims = 1000d
        if ($noBorrow) { $claims -= 250d }
        $recovery = (525d - $claims) * (Discount $rate 6) / $shares
        return [pscustomobject]@{ ID = $id; Probability = .01d; Raw = $recovery; Value = [math]::Max(0d, $recovery) }
    }
    $rows = [System.Collections.Generic.List[object]]::new()
    $ar = $q3Ar + $q4ArChange * $elapsed
    $oa = $q3OtherOperatingAssets + $q4OtherAssetsChange * $elapsed
    $ap = $q3Ap + $q4PayablesChange * $elapsed
    $accrual = $q3Accrual + $q4AccrualChange * $elapsed
    $working = $beginWc
    $fixed = $beginFixed
    $intang = $beginIntangible
    $retained = $beginCapital
    $nolsF = $fedNol
    $nolsS = $stateNol
    $creditsF = $fedCredit
    $creditsS = $stateCredit
    $pv = 0d
    $prevSales = 2363.273d + $q4Revenue * $elapsed + $priorQ4Revenue * $remaining
    $us = $intl = $shareUs = $shareInt = $usRate = $intRate = $other = 0d
    $receivableDays = 0d
    for ($p = 1; $p -le $case.Years; $p++) {
        $i = $p - 1
        if ($p -le 10) {
            $us = [decimal]$case.Us[$i]
            $intl = [decimal]$case.Int[$i]
            $shareUs = [decimal]$case.UsMix[$i]
            $shareInt = [decimal]$case.IntMix[$i]
            $usRate = [decimal]$case.UsCpm[$i]
            $intRate = [decimal]$case.IntCpm[$i]
            $other = [decimal]$case.Other[$i]
            $costRates = @($case.Rnd[$i], $case.Sell[$i], $case.Admin[$i], $case.Sbc[$i], $case.Capex[$i])
            $receivableDays = [decimal]$case.ArDays[$i]
        } else {
            $j = $p - 11
            $us += $us * [decimal]$case.GrowthUs[$j]
            $intl += $intl * [decimal]$case.GrowthInt[$j]
            $shareUs += .002d
            $shareInt += .003d
            $usRate += $usRate * [decimal]$case.GrowthCpm[$j]
            $intRate += $intRate * [decimal]$case.GrowthCpm[$j]
            $other += $other * [decimal]$case.GrowthOther[$j]
            $fade = [decimal]([math]::Max(15, $p) - 15) / 5d
            $costRates = @(.184d + .013d*$fade; .173d + .018d*$fade; .049d + .008d*$fade; .091d + .002d*$fade; .0053d + .0012d*$fade)
        }
        $ramp = [decimal][math]::Min($i, 9) / 9d
        $intCpm = $intRate
        if ($id -ne 'C') { $intCpm = $intRate * (1d - .04d * $ramp) }
        $adsUs = Advertising $us $shareUs $usRate ([decimal]$case.UsFill) 16.8d 3d
        $adsInt = Advertising $intl $shareInt $intCpm ([decimal]$case.IntFill) 14.4d 2.8d
        $calendarP1Us = $adsUs
        $calendarP1Int = $adsInt
        $periodOther = $other
        $unshocked = $adsUs + $adsInt
        $fixedPressure = 0d
        switch ($p) {
            1 {
                $stubAds = ($q4Revenue - $q4Other) * $remaining
                $adsUs = $adsUs * (1d - .29d*$remaining) + .78d*$stubAds
                $adsInt = $adsInt * (1d - .29d*$remaining) + .22d*$stubAds
                $periodOther = $other * (1d - .25d*$remaining) + $q4Other*$remaining
            }
            2 {
                $cycleAds = $rows[0].Ads * 6010d / 8087d
                $adsUs *= $cycleAds / $unshocked
                $adsInt *= $cycleAds / $unshocked
                $fixedPressure = .65d * ($unshocked - $cycleAds)
            }
            3 {
                $adsUs *= .91d
                $adsInt *= .91d
                $fixedPressure = .036d * $unshocked
            }
        }
        $ads = $adsUs + $adsInt
        $revenue = $ads + $periodOther
        $costBase = $revenue + $fixedPressure
        $delivery = ((1.25d*$us + .75d*$intl)*[decimal]$case.Hosting + .017d*$ads + [decimal]$case.OtherCost*$periodOther) * (1d - .10d*$ramp)
        $rd = $costBase * [decimal]$costRates[0]
        $sales = $costBase * [decimal]$costRates[1]
        $admin = $costBase * [decimal]$costRates[2]
        $sbc = $costBase * [decimal]$costRates[3]
        $capex = $revenue * [decimal]$costRates[4]
        $depreciation = .22d * $fixed
        $amortization = [math]::Min(5.5d, $intang)
        if ($p -eq 1) {
            $stubRevenue = $q4Revenue * $remaining
            $nonStubWeight = ($revenue - $stubRevenue) / $revenue
            $delivery = $delivery*$nonStubWeight + 91d*$remaining
            $rd = $rd*$nonStubWeight + 190d*$remaining
            $sales = $sales*$nonStubWeight + 180d*$remaining
            $admin = $admin*$nonStubWeight + 65d*$remaining
            $sbc = $sbc*$nonStubWeight + $q4Sbc*$remaining
            $capex = $capex*$nonStubWeight + $q4Capex*$remaining
        }
        $da = $depreciation + $amortization
        $cashMin = ($delivery + $rd + $sales + $admin) * 25d / 365d
        $ar = $revenue * 1.12d * $receivableDays / 365d
        $oa = $revenue * .032d
        $ap = $revenue * .037d
        $accrual = $revenue * .075d
        if ($id -eq 'D') { $accrual += $periodOther*.055d }
        $op = $revenue - $delivery - $rd - $sales - $admin - $sbc - $da
        if ($hold -and $p -gt $case.Freeze) {
            $frozen = $rows[$case.Freeze - 1]
            $ratio = $revenue / $frozen.Revenue
            $op = $frozen.EBIT * $ratio
            $capex = $frozen.Capex * $ratio
            $da = $frozen.DA * $ratio
            $depreciation = $da
            $amortization = 0d
            $ar = $frozen.AR * $ratio
            $oa = $frozen.OA * $ratio
            $ap = $frozen.AP * $ratio
            $accrual = $frozen.Accrual * $ratio
            $cashMin = $frozen.CashMin * $ratio
        }
        $finance = 0d
        if ($fix -ge 2) {
            $from = $valuationDate.AddYears($p - 1)
            $to = $valuationDate.AddYears($p)
            if ($from -lt $feeEnd) {
                $feeThrough = $to
                if ($feeEnd -lt $to) { $feeThrough = $feeEnd }
                $finance = $facilityFee * ($feeThrough - $from).Days / 360d
            }
        }
        $pretax = $op - $finance
        $domestic = [math]::Max(0d, $pretax) * .88d
        $fDeduct = [math]::Min($nolsF, $domestic*.80d)
        $sDeduct = [math]::Min($nolsS, $domestic*.65d)
        $taxF = ($domestic - $fDeduct)*.21d
        $taxS = ($domestic - $sDeduct)*.04d
        $creditF = [math]::Min($creditsF, $taxF*.75d)
        $creditS = [math]::Min($creditsS, $taxS*.70d)
        $cashTax = [math]::Max(0d, $pretax*.02d)
        $cashTax = [math]::Max($cashTax, $taxF + $taxS - $creditF - $creditS + [math]::Max(0d, $pretax)*.03d)
        $nolsF += [math]::Max(0d, -$pretax) * .88d - $fDeduct
        $nolsS += [math]::Max(0d, -$pretax) * .65d - $sDeduct
        $creditsF -= $creditF
        $creditsS -= $creditS
        $ni = $pretax - $cashTax
        $nextWorking = $ar + $oa + $cashMin - $ap - $accrual
        $wcSpend = $nextWorking - $working
        $netInvestment = $capex - $da + $wcSpend
        $owner = $ni - $netInvestment
        $fixed += $capex - $depreciation
        $intang -= $amortization
        $asset = $ar + $oa + $cashMin + $fixed + $intang + $q3Goodwill + $q3LeaseAsset
        $liability = $ap + $accrual + $q3LeaseLiability
        $retained += $ni - $owner
        if ([math]::Abs($asset - $liability - $retained) -gt .000000001d) { throw "Operating balance failure: $id P$p" }
        $yearPv = $owner * (Discount $rate $p)
        $pv += $yearPv
        $rows.Add([pscustomobject]@{
            ID=$id; Period=$p; Revenue=$revenue; Growth=$revenue/$prevSales-1d
            Ads=$ads; AdsUS=$adsUs; AdsIntl=$adsInt; Other=$periodOther; UnshockedAds=$unshocked
            CalendarRevenue=$calendarP1Us+$calendarP1Int+$other
            Delivery=$delivery; RD=$rd; Sales=$sales; Admin=$admin; SBC=$sbc; DA=$da; EBIT=$op; Margin=$op/$revenue
            FacilityFee=$finance; Tax=$cashTax; Income=$ni; Capex=$capex; WCSpend=$wcSpend; NetInvestment=$netInvestment; OwnerCash=$owner; PV=$yearPv
            AR=$ar; OA=$oa; CashMin=$cashMin; AP=$ap; Accrual=$accrual; PPE=$fixed; Intangibles=$intang
            Assets=$asset; Liabilities=$liability; Equity=$retained; TaxNOLFederal=$nolsF; TaxNOLState=$nolsS
            FederalCredit=$creditsF; StateCredit=$creditsS
        })
        $working = $nextWorking
        $prevSales = $revenue
    }
    $last = $rows[$rows.Count - 1]
    $terminalR = $moatReturn
    if ($id -eq 'C') { $terminalR = $rate }
    $terminalRev = $last.Revenue * (1d + $gBase)
    $terminalEbit = $last.Margin * $terminalRev
    $terminalNopat = (1d - $ordinaryTaxRate) * $terminalEbit
    $terminalInvestment = $gBase * $terminalNopat / $terminalR
    $terminalCash = $terminalNopat - $terminalInvestment
    $terminal = $terminalCash / ($rate - $gBase)
    $terminalPv = $terminal * (Discount $rate $case.Years)
    $excessAssets = $netExcess
    if ($fix -ge 1) { $excessAssets += $foreignReserve }
    if ($fix -ge 3) { $excessAssets -= $fineDifference }
    $raw = ($pv + $terminalPv + $excessAssets) / $shares
    [pscustomobject]@{
        ID=$id; Probability=$case.Prob; Raw=$raw; Value=[math]::Max($raw,0d); CashPV=$pv; TerminalPV=$terminalPv
        R=$terminalR; TerminalRevenue=$terminalRev; TerminalEBIT=$terminalEbit; TerminalNOPAT=$terminalNopat
        TerminalInvestment=$terminalInvestment; TerminalCash=$terminalCash; TerminalValue=$terminal; Rows=$rows
    }
}

$ids = @('A','B','C','D','E')
$original = @(foreach ($id in $ids) { Calculate $id $discountRate $false $false 0 })
$cashOnly = @(foreach ($id in $ids) { Calculate $id $discountRate $false $false 1 })
$withFees = @(foreach ($id in $ids) { Calculate $id $discountRate $false $false 2 })
$results = @(foreach ($id in $ids) { Calculate $id $discountRate $false $false 3 })
$former = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$formerById = @{}
foreach ($row in $former) { $formerById[$row.ID] = $row }
foreach ($result in $original) {
    $previous = $formerById[$result.ID]
    if ([math]::Abs($result.Raw - [decimal]$previous.Raw) -gt .000000001d) {
        throw "Independent valuation does not match prior operands: $($result.ID)"
    }
}
$checkProbability = 0d
$weighted = 0d
foreach ($result in $results) {
    $checkProbability += $result.Probability
    $weighted += $result.Probability * [math]::Round($result.Value, 2)
}
if ([math]::Abs(1d - $checkProbability) -gt .000000001d) { throw 'Probability sum failed' }
$original | Select-Object ID,Probability,Raw,Value,CashPV,TerminalPV,R,TerminalNOPAT,TerminalInvestment,TerminalCash | Format-Table
$stages = for ($index = 0; $index -lt $ids.Count; $index++) {
    [pscustomobject]@{ ID=$ids[$index]; Original=$original[$index].Value; CashOnly=$cashOnly[$index].Value
        Fees=$withFees[$index].Value; Final=$results[$index].Value }
}
$stages | Format-Table
"r=$discountRate; g=$gBase; shares=$shares; prior cash=$($elapsed*$q4CashFlow); original excess=$netExcess; final excess=$($netExcess+$foreignReserve-$fineDifference); opening operating capital=$beginCapital; weighted from rounded rows=$weighted"
$allRows = @($results | ForEach-Object Rows | Where-Object { $_ })
$allRows | Where-Object { $_.Period -in @(1,2,3,5,10,20) } | Select-Object ID,Period,CalendarRevenue,Revenue,Delivery,EBIT,Margin,Income,OwnerCash,PPE | Format-Table
$changedRows = foreach ($result in $results | Where-Object ID -ne 'E') {
    $previous = ($original | Where-Object ID -eq $result.ID).Rows
    foreach ($row in $result.Rows) {
        if ([math]::Abs($row.OwnerCash - $previous[$row.Period - 1].OwnerCash) -gt .000000001d) { $row }
    }
}
$changedRows | Select-Object ID,Period,FacilityFee,Tax,Income,OwnerCash,PV | Format-Table
$sensitivity = foreach ($id in $ids) {
    $freeze = Calculate $id $discountRate $true $false 3
    $minPpe = $null
    if ($id -ne 'E') { $minPpe = ($freeze.Rows | Measure-Object -Property PPE -Minimum).Minimum }
    [pscustomobject]@{
        ID=$id; Minus=(Calculate $id ($discountRate-.01d) $false $false 3).Value
        Plus=(Calculate $id ($discountRate+.01d) $false $false 3).Value
        NoBorrow=(Calculate $id $discountRate $false $true 3).Value
        Freeze=$freeze.Value; MinimumFrozenPPE=$minPpe
    }
}
$sensitivity | Format-Table
if ($WriteFiles) {
    $allRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-recomputed.csv') -NoTypeInformation
    $results | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $sensitivity | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $stages | Export-Csv (Join-Path $PSScriptRoot '03-refute-staged.csv') -NoTypeInformation
    $changedRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-changed-periods.csv') -NoTypeInformation
    $original | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-original.csv') -NoTypeInformation
}

