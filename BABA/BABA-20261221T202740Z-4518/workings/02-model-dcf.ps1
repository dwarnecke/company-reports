param([decimal]$Treasury = 0.0498, [decimal]$EquityPremium = 0.0462)
$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Model in USD billions, with filed opening balances and quarter revenues in RMB billions.
$valuationDate = [datetime]'2026-12-21'
$g = .03
$r = [double]($Treasury + $EquityPremium)
$fx = 7.1782 / 1.0707
$ads = (19.367598362 + (19.916161114-19.901959514) + .119 + .532)/8
$segments = @('Marketplace','Direct','Quick','International','Wholesale','Cloud','Labs','Other')
$segIndex = 0..($segments.Count-1)
# External cloud uses the RMB 47bn September 2026 quarter disclosed on the earnings call.
# The rest of the consolidated elimination, net of corporate revenue, is assigned to Other.
$sepQuarter = @(75.033, 23.464, 58.757, 25.723, 14.260, 60.973, 4.435, 27.714)
$sepCloudExternal = 47.000 / 60.973
$sepQuarter[5] *= $sepCloudExternal
$sepQuarter[7] += .542 - 19.382 + 60.973 - $sepQuarter[5]
# Growth versus Sep 2026 actual or the indicated previous quarterly base, by segment.
$dec26Factor = @(1.24,1.19,1.04,1.14,1.08,1.14,1.20,1.16)
$mar27FromSep = @(1.01,1.03,1.10,1.09,1.06,1.24,1.26,.99)
$jun27FromSep = @(1.13,1.12,1.17,1.13,1.14,1.35,1.37,1.05)
$sep27YoY = @(1.045,1.015,1.22,1.08,1.09,1.45,1.47,1.055)
$dec27YoY = @(1.06,1.03,1.22,1.095,1.095,1.42,1.50,1.065)
# FY27 December through P1 quarter-specific capex, initial quarterly costs anchored to September.
$p1QuarterCapexRmb = @(56,61,65,68,71)
$p1Variable = @(.273,.735,.805,.700,.515,.350,1.02,.731)
$p1DirectOpex = @(.204,.195,.255,.295,.251,.228,1.32,.287)
$p1Research = @(.042,.019,.025,.025,.029,.091,.36,.038)
$sbc = @(.014,.014,.014)
$corporate = @(.010,.009,.008)
$cycleVolume = @(.92,.96,.95,.96,.96,.96,.96,.96)
$cycleEbit = .043
$cycleStart = 3
$minCash = 8.0
$trappedCash = 20.0
$workingAssetSep = (350.307)/$fx
$bankSupplierFinance = 2.991/$fx
$opLiabilitySep = (412.610+90.805+.231+17.738)/$fx+$bankSupplierFinance
$otherNoncurrentAssets = 125.900/$fx
$otherNoncurrentLiability = (69.242+11.033+29.502)/$fx
$investmentDtl = 38.0/$fx
$ppeSep = 338.907/$fx
$intangibleSep = 15.873/$fx
$goodwill = 242.415/$fx
$unrestrictedTreasury = 487.929/$fx
$debtFile = (23.250+66.241+114.577+54.298+8.843)/$fx
$convertedDebt = 54.298/$fx
$mezzanine = 7.643/$fx
$listed = (170.246-1.146)/$fx
$unlisted = 154.667/$fx
$investmentDebt = 11.444/$fx
$equityMethod = 192.558/$fx
$portfolioRealization = @(.85,.50,.65,.65)
$ninetyDayWorkingBuild = 1.1
$ninetyDayRoutineOther = .18
$dec26CfoRmb = 23.0
$knownPostSepExtraPayments = 0.0
$openingAssetShares = @(.47,.33,.20)
$openingLives = @(4.0,15.0,7.0,4.5)
$newLives = @(4.0,18.0,7.0,5.0)
$cloudEquipmentShare = .72
$workingAssetStartRatio = .32
$workingAssetMatureRatio = .25
$workingLiabilityMatureRatio = .37
$otherInvestStart = .006
$otherInvestMature = .004
$taxBenefitPool = 1.2
$taxBenefitMaximum = .22
$taxBenefitEnd = 7
$normalTax = .25
$nciRate = .035
$rightsResetYear = 3
$rightsRemaining = .30
$rightsPortfolioFraction = .55
$rightsCashFraction = .35
$recoveryYear = 4
$recoveryCashFraction = .23
$recoveryPortfolioFractions = @(.45,.15,.30,.25)
$recoveryOperatingEbit = 7.0
$recoveryEbitMultiple = 5.0
$recoveryOtherRealEstate = 5.0
$recoveryDebt = 53.0
$recoveryPriority = 14.0
$recoveryNetTrade = 17.0
$recoveryCosts = 4.5
$recoveryMinority = 3.5

# Volume multiples relative to P1, before cyclical haircuts. Price changes are annual, P2-5 and P6-10.
# Unit measures by column: transaction value with an effective take rate, merchandise units,
# orders, parcels/GMV, subscribers, billable compute equivalent, paid users/requests and baskets/services.
# Contribution = 1 less variable cost, direct opex and expensed research. All arrays use segment order above.
$cases = [ordered]@{
 A1 = @{Name='Hybrid Cloud Adoption'; P=.35; N=20; R=.12; Size=@(225,320); V5=@(1.22,1.07,1.38,1.24,1.24,1.77,1.85,1.18); V10=@(1.53,1.12,1.65,1.60,1.59,3.43,3.15,1.43); Price5=@(.009,.010,.012,.010,.010,-.035,-.014,.008); Price10=@(.007,.010,.010,.010,.008,-.028,-.008,.008); C5=@(.53,.10,.066,.075,.25,.47,-.20,.055); C10=@(.54,.11,.080,.095,.26,.48,.14,.075); CEnd=@(.52,.105,.078,.09,.24,.45,.13,.07); CloudCap=@(.88,.51,.35,.29); DebtRate=.044; InternationalProfit=.6}
 A2 = @{Name='Managed Agent Adoption'; P=.20; N=20; R=.14; Size=@(285,455); V5=@(1.29,1.12,1.52,1.39,1.34,2.71,3.80,1.22); V10=@(1.64,1.17,1.93,1.88,1.77,5.57,8.20,1.49); Price5=@(.011,.010,.012,.012,.010,-.015,-.020,.009); Price10=@(.008,.010,.009,.009,.008,-.018,-.012,.008); C5=@(.55,.11,.085,.088,.27,.52,.015,.062); C10=@(.56,.11,.105,.105,.28,.53,.21,.078); CEnd=@(.54,.105,.095,.10,.26,.505,.19,.075); CloudCap=@(1.04,.59,.39,.33); DebtRate=.044; InternationalProfit=1.0}
 A3 = @{Name='Compute Supply Bottleneck'; P=.15; N=10; R=.11; Size=@(191,246); V5=@(1.17,1.03,1.29,1.15,1.16,1.01,1.45,1.09); V10=@(1.41,1.05,1.55,1.36,1.35,1.37,1.92,1.24); Price5=@(.003,.008,.008,.005,.008,.012,-.009,.005); Price10=@(.003,.008,.007,.006,.006,-.013,-.008,.006); C5=@(.515,.086,.037,.038,.23,.34,-.43,.047); C10=@(.52,.09,.062,.068,.245,.39,.075,.06); CEnd=@(.52,.09,.062,.068,.245,.39,.075,.06); CloudCap=@(.59,.40,.31,.31); DebtRate=.049; InternationalProfit=.2}
 A4 = @{Name='Shopping Channel Migration'; P=.15; N=10; R=.105; Size=@(190,249); V5=@(.87,.92,1.13,1.17,1.17,1.76,1.70,1.12); V10=@(.78,.89,1.28,1.49,1.43,3.29,2.75,1.36); Price5=@(-.024,.007,.005,.009,.009,-.035,-.014,.008); Price10=@(-.014,.009,.008,.009,.007,-.028,-.008,.008); C5=@(.40,.075,.028,.051,.235,.46,-.24,.048); C10=@(.39,.077,.050,.078,.24,.455,.10,.063); CEnd=@(.39,.077,.050,.078,.24,.455,.10,.063); CloudCap=@(.81,.51,.35,.35); DebtRate=.048; InternationalProfit=.35}
 A5 = @{Name='Portable Cloud Workloads'; P=.10; N=10; R=.11; Size=@(204,273); V5=@(1.22,1.07,1.36,1.22,1.23,1.53,1.45,1.16); V10=@(1.52,1.11,1.65,1.55,1.56,2.35,2.33,1.41); Price5=@(.008,.010,.010,.009,.009,-.070,-.025,.008); Price10=@(.007,.010,.009,.009,.008,-.039,-.015,.008); C5=@(.525,.098,.062,.068,.254,.34,-.28,.051); C10=@(.53,.102,.077,.088,.258,.36,.105,.072); CEnd=@(.53,.102,.077,.088,.258,.36,.105,.072); CloudCap=@(.71,.43,.33,.33); DebtRate=.047; InternationalProfit=.55}
 A6 = @{Name='Offshore Rights Reset'; P=.04; N=20; R=$r; Size=@(225,320)}
 A7 = @{Name='Funding Restructuring'; P=.01}
}
$capOtherSegmentStart = @(.035,.025,.093,.038,.025,0,.090,.072)
$capOtherSegmentEnd = @(.028,.023,.057,.032,.024,0,.068,.053)
$matureGrowth = @(.034,.026,.039,.041,.036,.045,.043,.035)
$cases.A1.PostGrowthPremium=@(.011,.004,.011,.009,.009,.032,.040,.009)
$cases.A2.PostGrowthPremium=@(.018,.006,.017,.016,.016,.056,.062,.015)
$cases.A2.NearCloudVolume=@(1,1.45,1.97,2.36,2.71)
$establishedVarShift = @(.57,.75,.83,.81,.64,.70,.74,.82)
$matureResearch = @(.035,.016,.024,.022,.028,.07,.26,.027)
$workingAssetAllocation = @(.16,.53,.43,.40,.16,.21,.16,.53)
$workingLiabilityAllocation = @(.59,.58,.51,.46,.43,.27,.15,.52)
# FY2023-26, dated March 31. Historical operating ROIC proxy with goodwill, OCI and associate proceeds stripped from earnings.
$historicalEquity = @(1113.063,1101.871,1078.393,1118.425)
$historicalMezz = @(9.858,10.728,11.713,7.845)
$historicalDebt = @((7.466+4.800+52.023+97.065),(12.749+16.252+55.686+86.089),(22.562+49.909+122.398+35.834),(28.224+47.450+117.485+55.861+10.976-10.934))
$historicalNonOperating = @((193.086+326.492+4.892+245.737+207.380),(248.125+262.955+59.949+220.942+203.131),(145.487+228.826+53.780+356.818+210.169),(131.530+155.310+30.054+449.942+206.803))
$historicalEscrow = @(36.424,38.299,43.781,42.038)
$historicalInvestmentDtl = @(34.824,30.666,34.773,33.386)
$historicalEbit = @(113.350,140.905,50.150)
$reportedPretax = @(101.596,155.455,129.387,122.878)
$reportedTax = @(22.529,35.445,30.045,49.924)
$annualCashTax = @(32.486,33.409,34.013)
$awsEbit2025 = 45.606
$awsAssets2024 = 155.953
$awsAssets2025 = 252.588

function Blend($start,$end,$weight) { $start + ($end-$start)*$weight }
function Sum-Numbers($values) { ($values | Measure-Object -Sum).Sum }
function Add-Vintage($list,[int]$year,[double]$amount,[double]$life) {
    $list.Add([pscustomobject]@{Birth=$year; Amount=$amount; Life=$life; Remaining=$amount})
}
function Get-StraightLine($list,[int]$year) {
    $total=0.0
    foreach($asset in $list) {
        $fraction=1.0
        if($asset.Birth -eq $year) { $fraction=.5 }
        $charge=[Math]::Min($asset.Remaining,$asset.Amount/$asset.Life*$fraction)
        $asset.Remaining-=$charge
        $total+=$charge
    }
    return $total
}
function Get-VolumeIndex($yr,$index,$case,$maturePrice) {
    if($yr -le 5 -and $index -eq 5 -and $case.ContainsKey('NearCloudVolume')){ return $case.NearCloudVolume[$yr-1] }
    if($yr -le 5) { return [Math]::Pow($case.V5[$index],($yr-1)/4.0) }
    $premium=0.0
    if($case.ContainsKey('PostGrowthPremium')){ $premium=$case.PostGrowthPremium[$index] }
    if($yr -le 10) {
        $progress=$yr-5
        $average=[Math]::Log($case.V10[$index]/$case.V5[$index])/5
        $last=[Math]::Log((1+$matureGrowth[$index]+$premium)/(1+$case.Price10[$index]))
        $first=2*$average-$last
        return $case.V5[$index]*[Math]::Exp($progress*$first+($last-$first)*$progress*($progress-1)/8)
    }
    $volume=$case.V10[$index]
    for($extension=11;$extension -le $yr;$extension++){
        $fade=[Math]::Max(0.0,(19-$extension)/8.0)
        $volume*=(1+$matureGrowth[$index]+$premium*$fade)/(1+$maturePrice)
    }
    return $volume
}

$quarterLengths = @(92,90,91,92,92)
$openingDays = ($valuationDate-[datetime]'2026-09-30').Days
$lastDays = ($valuationDate.AddYears(1)-[datetime]'2027-09-30').Days
$quarterWeight = @((1-$openingDays/$quarterLengths[0]),1,1,1,($lastDays/$quarterLengths[4]))
$quarterRevenues = foreach($i in $segIndex) {
    ,@(($sepQuarter[$i]*$dec26Factor[$i]),($sepQuarter[$i]*$mar27FromSep[$i]),($sepQuarter[$i]*$jun27FromSep[$i]),($sepQuarter[$i]*$sep27YoY[$i]),($sepQuarter[$i]*$dec26Factor[$i]*$dec27YoY[$i]))
}
$p1Revenue = foreach($i in $segIndex) {
    $amount=0.0
    for($q=0;$q -lt 5;$q++){ $amount+=$quarterRevenues[$i][$q]*$quarterWeight[$q] }
    $amount/$fx
}
$p1Capex=0.0
for($q=0;$q -lt 5;$q++){ $p1Capex+=$p1QuarterCapexRmb[$q]*$quarterWeight[$q]/$fx }
$fullQuarterRevenue=for($q=0;$q -lt 5;$q++){ Sum-Numbers ($segIndex | ForEach-Object {$quarterRevenues[$_][$q]}) }
$p1QuarterPieces=for($q=0;$q -lt 5;$q++){ $fullQuarterRevenue[$q]*$quarterWeight[$q]/$fx }
$priorStubCapex=$p1QuarterCapexRmb[0]*$openingDays/$quarterLengths[0]/$fx
$postSepCashMove=($dec26CfoRmb-$p1QuarterCapexRmb[0])*$openingDays/$quarterLengths[0]/$fx-$knownPostSepExtraPayments
$openTreasury=$unrestrictedTreasury+$postSepCashMove
$excessCash=[Math]::Max(0.0,$openTreasury-$minCash-$trappedCash)
$realizedPortfolio=$listed*$portfolioRealization[0]+$unlisted*$portfolioRealization[1]+$investmentDebt*$portfolioRealization[2]+$equityMethod*$portfolioRealization[3]
$excessAssets=$excessCash+$realizedPortfolio-$mezzanine
$resetExcess=$excessCash*$rightsCashFraction+$realizedPortfolio*$rightsPortfolioFraction-$mezzanine
$opAssetsSep=$minCash+$workingAssetSep+$otherNoncurrentAssets+$ppeSep+$intangibleSep+$goodwill
$opFundSep=$opLiabilitySep+$otherNoncurrentLiability-$investmentDtl
$investedCapital=$opAssetsSep-$opFundSep
$financingDebt=$debtFile-$bankSupplierFinance
$L=$financingDebt/$investedCapital
$openDebt=$financingDebt-$convertedDebt
$stubDa=2.45
$openPpe=$ppeSep+$priorStubCapex-$stubDa
$openIntang=$intangibleSep+$ninetyDayRoutineOther
$openWorking=$workingAssetSep-$opLiabilitySep+$ninetyDayWorkingBuild
$otherOperatingNet=$otherNoncurrentAssets-$otherNoncurrentLiability+$investmentDtl
$openCommon=$minCash+$openPpe+$openIntang+$goodwill+$openWorking+$otherOperatingNet-$openDebt

function Invoke-Model([string]$id,[double]$discount,[bool]$noBorrow=$false,[bool]$peak=$false) {
    $meta=$cases[$id]
    $case=$meta
    if($id -eq 'A6') { $case=$cases.A1 }
    $terminalR=$meta.R
    if($terminalR -le $r+.000001) { $terminalR=$discount }
    $loanShare=$L
    if($noBorrow){ $loanShare=0.0 }
    $debt=$openDebt
    $equity=$openCommon
    $cash=$minCash
    $netWorking=$openWorking
    $ppe=$openPpe
    $intang=$openIntang
    $taxPool=$taxBenefitPool
    $vintages=@(
        [Collections.Generic.List[object]]::new(),[Collections.Generic.List[object]]::new(),
        [Collections.Generic.List[object]]::new(),[Collections.Generic.List[object]]::new()
    )
    for($a=0;$a -lt 3;$a++){ Add-Vintage $vintages[$a] 0 ($openPpe*$openingAssetShares[$a]) $openingLives[$a] }
    Add-Vintage $vintages[3] 0 $openIntang $openingLives[3]
    $rows=[Collections.Generic.List[object]]::new()
    $segRows=[Collections.Generic.List[object]]::new()
    $peakRow=$null
    if($peak){
        $base=Invoke-Model $id $discount $noBorrow $false
        $peakRow=$base.Rows | Sort-Object -Property @{Expression='Margin';Descending=$true},@{Expression='Year';Descending=$false} | Select-Object -First 1
    }
    $previous=0.0
    for($yr=1;$yr -le $meta.N;$yr++){
        $revenueBySegment=foreach($i in $segIndex){
            if($yr -eq 1){$p1Revenue[$i];continue}
            $p5=[Math]::Pow((1+$case.Price5[$i]),[Math]::Min(4,$yr-1))
            $p10=[Math]::Pow((1+$case.Price10[$i]),[Math]::Max(0,[Math]::Min(5,$yr-5)))
            $pEnd=[Math]::Pow((1+$case.Price10[$i]),[Math]::Max(0,$yr-10))
            $volume=Get-VolumeIndex $yr $i $case $case.Price10[$i]
            $cycle=1.0
            if($yr -eq $cycleStart){$cycle=$cycleVolume[$i]}
            if($yr -eq $cycleStart+1){$cycle=(1+$cycleVolume[$i])/2}
            $p1Revenue[$i]*$volume*$p5*$p10*$pEnd*$cycle
        }
        $rev=Sum-Numbers $revenueBySegment
        $openYearDebt=$debt
        $p1Contribution=for($i=0;$i -lt $segments.Count;$i++){1-$p1Variable[$i]-$p1DirectOpex[$i]-$p1Research[$i]}
        $contribution=0.0
        $variableTotal=0.0
        $directTotal=0.0
        $research=0.0
        $nonCloudCapex=0.0
        $segmentCost=@()
        $maturityWeight=[Math]::Min(1.0,($yr-1)/9.0)
        foreach($i in $segIndex){
            $cashMargin=$p1Contribution[$i]
            if($yr -le 5){$cashMargin=Blend $p1Contribution[$i] $case.C5[$i] (($yr-1)/4.0)}
            elseif($yr -le 10){$cashMargin=Blend $case.C5[$i] $case.C10[$i] (($yr-5)/5.0)}
            else{$cashMargin=Blend $case.C10[$i] $case.CEnd[$i] (($yr-10)/($meta.N-10.0))}
            $rdRatio=Blend $p1Research[$i] $matureResearch[$i] $maturityWeight
            if($i -eq 6 -and $id -eq 'A2'){$rdRatio+=.04*$maturityWeight}
            $variableRatio=$p1Variable[$i]-($cashMargin-$p1Contribution[$i])*$establishedVarShift[$i]
            $directRatio=1-$cashMargin-$rdRatio-$variableRatio
            $variableTotal+=$revenueBySegment[$i]*$variableRatio
            $directTotal+=$revenueBySegment[$i]*$directRatio
            $research+=$revenueBySegment[$i]*$rdRatio
            $contribution+=$revenueBySegment[$i]*$cashMargin
            $segmentCost+=[pscustomobject]@{Segment=$segments[$i];Revenue=$revenueBySegment[$i];Variable=$revenueBySegment[$i]*$variableRatio;Direct=$revenueBySegment[$i]*$directRatio;RD=$revenueBySegment[$i]*$rdRatio;Contribution=$revenueBySegment[$i]*$cashMargin}
            $nonCloudCapex+=$revenueBySegment[$i]*(Blend $capOtherSegmentStart[$i] $capOtherSegmentEnd[$i] $maturityWeight)
        }
        $sbcCost=$rev*(Blend $sbc[0] $sbc[2] $maturityWeight)
        $overhead=$rev*(Blend $corporate[0] $corporate[2] $maturityWeight)
        $cycleCost=0.0
        if($yr -eq $cycleStart){$cycleCost=$rev*$cycleEbit}
        if($yr -eq $cycleStart+1){$cycleCost=$rev*$cycleEbit/2}
        $otherInvestment=$rev*(Blend $otherInvestStart $otherInvestMature $maturityWeight)
        $cloudCapRatio=$case.CloudCap[0]
        if($yr -le 5){$cloudCapRatio=Blend $case.CloudCap[0] $case.CloudCap[1] (($yr-1)/4.0)}
        elseif($yr -le 10){$cloudCapRatio=Blend $case.CloudCap[1] $case.CloudCap[2] (($yr-5)/5.0)}
        else{$cloudCapRatio=Blend $case.CloudCap[2] $case.CloudCap[3] (($yr-10)/($meta.N-10.0))}
        $cloudCapex=$revenueBySegment[5]*$cloudCapRatio
        if($yr -eq 1){$cloudCapex=$p1Capex-$nonCloudCapex}
        $capex=$cloudCapex+$nonCloudCapex
        $assetRatio=Blend $workingAssetStartRatio $workingAssetMatureRatio $maturityWeight
        $liabilityRatio=Blend (($opLiabilitySep)/($workingAssetSep/$workingAssetStartRatio)) $workingLiabilityMatureRatio $maturityWeight
        $workingAssets=0.0
        $workingLiabilities=0.0
        foreach($i in $segIndex){
            $workingAssets+=$revenueBySegment[$i]*$workingAssetAllocation[$i]*$assetRatio/$baseAssetIntensity
            $workingLiabilities+=$revenueBySegment[$i]*$workingLiabilityAllocation[$i]*$liabilityRatio/$baseLiabilityIntensity
        }
        $beforeStressWorkAssets=$workingAssets
        $beforeStressWorkLiabilities=$workingLiabilities
        if($yr -eq $cycleStart){$workingAssets+=$rev*.006}
        if($peak -and $yr -gt $peakRow.Year){
            $capex=$rev*$peakRow.Capex/$peakRow.Revenue
            $workingAssets=$rev*$peakRow.WorkAssets/$peakRow.Revenue
            $workingLiabilities=$rev*$peakRow.WorkLiab/$peakRow.Revenue
        }
        $newWorking=$workingAssets-$workingLiabilities
        $newCash=$minCash*(Blend 1 ($rev/$p1Total) .35)
        if($peak -and $yr -gt $peakRow.Year){$newCash=$rev*$peakRow.Cash/$peakRow.Revenue}
        $workingInvestment=$newWorking-$netWorking+$newCash-$cash
        $netWorking=$newWorking
        $cash=$newCash
        $taxLeakage=[Math]::Max(0.0,-$segmentCost[6].Contribution)*.11
        $preDepreciationProfit=$contribution-$sbcCost-$overhead-$cycleCost
        $existingDa=0.0
        for($a=0;$a -lt $vintages.Count;$a++){ $existingDa+=Get-StraightLine $vintages[$a] $yr }
        # Fade to maintenance plus sustainable growth investment during the final three years.
        # Solve for capex accounting for the first half-year depreciation of new assets.
        if($yr -gt $meta.N-3 -and (!$peak -or $yr -le $peakRow.Year)){
            $cloudShare=$cloudCapex/($cloudCapex+$nonCloudCapex)
            $kinetic=($cloudShare*$cloudEquipmentShare/$newLives[0]+$cloudShare*(1-$cloudEquipmentShare)/$newLives[1]+(1-$cloudShare)/$newLives[2])/2
            $fixedDa=$existingDa+$otherInvestment/$newLives[3]/2
            $targetRate=$g/$meta.R
            $targetCapex=($fixedDa-$workingInvestment-$otherInvestment+$targetRate*(($preDepreciationProfit-$fixedDa)*(1-$normalTax)-$taxLeakage))/(1-$kinetic+$targetRate*$kinetic*(1-$normalTax))
            $capex=Blend $capex $targetCapex (($yr-($meta.N-3))/3.0)
            $cloudCapex=$capex*$cloudShare
            $nonCloudCapex=$capex-$cloudCapex
        }
        if($peak -and $yr -gt $peakRow.Year){
            $cloudShare=$cloudCapex/($cloudCapex+$nonCloudCapex)
            $cloudCapex=$capex*$cloudShare
            $nonCloudCapex=$capex-$cloudCapex
        }
        $oldIntangibleRemaining=Sum-Numbers $vintages[3].Remaining
        Add-Vintage $vintages[0] $yr ($cloudCapex*$cloudEquipmentShare) $newLives[0]
        Add-Vintage $vintages[1] $yr ($cloudCapex*(1-$cloudEquipmentShare)) $newLives[1]
        Add-Vintage $vintages[2] $yr $nonCloudCapex $newLives[2]
        Add-Vintage $vintages[3] $yr $otherInvestment $newLives[3]
        for($a=0;$a -lt $vintages.Count;$a++){
            $newAsset=$vintages[$a][$vintages[$a].Count-1]
            $newAsset.Remaining-=$newAsset.Amount/$newAsset.Life/2
        }
        $amortization=$intang-$oldIntangibleRemaining+$otherInvestment/$newLives[3]/2
        $depreciation=$existingDa-($intang-$oldIntangibleRemaining)+($cloudCapex*$cloudEquipmentShare/$newLives[0]+$cloudCapex*(1-$cloudEquipmentShare)/$newLives[1]+$nonCloudCapex/$newLives[2])/2
        $da=$depreciation+$amortization
        if($peak -and $yr -gt $peakRow.Year){$da=$rev*$peakRow.DA/$peakRow.Revenue;$depreciation=$da-$amortization}
        $ppe+=$capex-$depreciation
        $intang+=$otherInvestment-$amortization
        $ebit=$contribution-$sbcCost-$overhead-$cycleCost-$da
        if($peak -and $yr -gt $peakRow.Year){$ebit=$rev*$peakRow.Margin}
        $interest=$openYearDebt*$case.DebtRate
        $preTax=$ebit-$interest
        $taxBenefit=0.0
        if($yr -le $taxBenefitEnd){
            $usable=[Math]::Max(0.0,($case.InternationalProfit+.22*($yr-1))*$normalTax)
            $taxBenefit=[Math]::Min($taxPool,[Math]::Min($usable,$taxBenefitMaximum))
            $taxPool-=$taxBenefit
        }
        # Loss-making subsidiaries generally cannot shield the full earnings of profitable group companies.
        $tax=[Math]::Max(0.0,$preTax*$normalTax+$taxLeakage-$taxBenefit)
        $nopat=$ebit-[Math]::Max(0.0,$ebit*$normalTax+$taxLeakage)
        $nci=[Math]::Max(0.0,($preTax-$tax)*$nciRate)
        $income=$preTax-$tax-$nci
        $invest=$capex-$da+$workingInvestment+$otherInvestment
        $borrowing=[Math]::Max(-$openYearDebt,$loanShare*$invest)
        $debt+=$borrowing
        $underlyingCf=$income-$invest+$borrowing
        $rights=1.0
        if($id -eq 'A6' -and $yr -ge $rightsResetYear){$rights=$rightsRemaining}
        $cashFlow=$underlyingCf*$rights
        $equity+=$income-$underlyingCf
        $assets=$cash+$workingAssets+$ppe+$intang+$goodwill+$otherNoncurrentAssets
        $liabilities=$workingLiabilities+$otherNoncurrentLiability-$investmentDtl
        if([Math]::Abs($assets-$liabilities-$debt-$equity) -gt .00001){throw "Balance sheet fails for $id period $yr"}
        $growth=0.0
        if($previous -gt 0){$growth=$rev/$previous-1}
        $previous=$rev
        $rows.Add([pscustomobject]@{ID=$id;Year=$yr;Revenue=$rev;Growth=$growth;Variable=$variableTotal;DirectOpex=$directTotal;RD=$research;SBC=$sbcCost;Corporate=$overhead;CycleCost=$cycleCost;EBIT=$ebit;Margin=$ebit/$rev;Interest=$interest;Pretax=$preTax;Tax=$tax;TaxCredit=$taxBenefit;TaxLeakage=$taxLeakage;NCI=$nci;NI=$income;NOPAT=$nopat;Capex=$capex;DA=$da;WC=$workingInvestment;Other=$otherInvestment;Investment=$invest;Borrow=$borrowing;Debt=$debt;BeginningDebt=$openYearDebt;Cash=$cash;WorkAssets=$workingAssets;WorkLiab=$workingLiabilities;PPE=$ppe;Intangibles=$intang;Goodwill=$goodwill;OtherAssets=$otherNoncurrentAssets;OtherLiabilities=($otherNoncurrentLiability-$investmentDtl);Assets=$assets;OpLiab=$liabilities;BookEquity=$equity;UnderlyingCF=$underlyingCf;Rights=$rights;FCFE=$cashFlow;PV=$cashFlow/[Math]::Pow(1+$discount,$yr)})
        $nonCloudCapexBeforeScale=0.0
        foreach($i in $segIndex){$nonCloudCapexBeforeScale+=$revenueBySegment[$i]*(Blend $capOtherSegmentStart[$i] $capOtherSegmentEnd[$i] $maturityWeight)}
        foreach($i in $segIndex){
            $entry=$segmentCost[$i]
            $allocatedCapex=$nonCloudCapex*$revenueBySegment[$i]*(Blend $capOtherSegmentStart[$i] $capOtherSegmentEnd[$i] $maturityWeight)/$nonCloudCapexBeforeScale
            if($i -eq 5){$allocatedCapex=$cloudCapex}
            $allocatedWorks=$revenueBySegment[$i]*$workingAssetAllocation[$i]*$assetRatio/$baseAssetIntensity*$workingAssets/$beforeStressWorkAssets
            $allocatedLiabs=$revenueBySegment[$i]*$workingLiabilityAllocation[$i]*$liabilityRatio/$baseLiabilityIntensity*$workingLiabilities/$beforeStressWorkLiabilities
            $segRows.Add([pscustomobject]@{ID=$id;Year=$yr;Segment=$entry.Segment;Revenue=$entry.Revenue;Variable=$entry.Variable;Direct=$entry.Direct;RD=$entry.RD;Contribution=$entry.Contribution;Capex=$allocatedCapex;WorkingAssets=$allocatedWorks;WorkingLiabilities=$allocatedLiabs})
        }
    }
    $last=$rows[$rows.Count-1]
    $terminalEbit=$last.EBIT*(1+$g)
    $terminalInterest=$last.Debt*$case.DebtRate
    $terminalTaxLeakage=$last.TaxLeakage*(1+$g)
    $terminalTax=[Math]::Max(0.0,($terminalEbit-$terminalInterest)*$normalTax+$terminalTaxLeakage)
    $terminalIncome=$terminalEbit-$terminalInterest-$terminalTax
    $terminalIncome-=[Math]::Max(0.0,$terminalIncome*$nciRate)
    $terminalNopat=$terminalEbit-($terminalEbit*$normalTax+$terminalTaxLeakage)
    $terminalInvest=$g/$terminalR*$terminalNopat
    $terminalBorrow=$loanShare*$terminalInvest
    $terminalCf=($terminalIncome-$terminalInvest+$terminalBorrow)*$last.Rights
    $terminalWC=($last.Cash+$last.WorkAssets-$last.WorkLiab)*$g
    $terminalOther=$last.Other*(1+$g)
    $terminalDA=$last.DA*(1+$g)
    $terminalCapex=$terminalInvest+$terminalDA-$terminalWC-$terminalOther
    $terminalAssets=$last.Assets+($last.Cash+$last.WorkAssets)*$g+$terminalCapex-$terminalDA+$terminalOther
    $terminalOpLiab=$last.OpLiab+$last.WorkLiab*$g
    $terminalDebt=$last.Debt+$terminalBorrow
    $terminalEquity=$last.BookEquity+$terminalInvest-$terminalBorrow
    if([Math]::Abs($terminalAssets-$terminalOpLiab-$terminalDebt-$terminalEquity) -gt .00001){throw "Terminal balance sheet fails for $id"}
    $terminalValue=$terminalCf/($discount-$g)
    $terminalPv=$terminalValue/[Math]::Pow(1+$discount,$meta.N)
    $pv=Sum-Numbers $rows.PV
    $assetValue=$excessAssets
    if($id -eq 'A6'){$assetValue=$resetExcess}
    $raw=($pv+$terminalPv+$assetValue)/$ads
    return [pscustomobject]@{ID=$id;Rows=$rows;Segments=$segRows;ExplicitPV=$pv;TerminalPV=$terminalPv;TerminalValue=$terminalValue;Assets=$assetValue;Raw=$raw;Value=[Math]::Max(0.0,$raw);TerminalRevenue=($last.Revenue*(1+$g));TerminalEbit=$terminalEbit;TerminalTax=$terminalTax;TerminalInterest=$terminalInterest;TerminalNI=$terminalIncome;TerminalNOPAT=$terminalNopat;TerminalInvest=$terminalInvest;TerminalBorrow=$terminalBorrow;TerminalCF=$terminalCf;TerminalR=$terminalR;ReinvestRate=$g/$terminalR;TerminalCapex=$terminalCapex;TerminalDA=$terminalDA;TerminalWC=$terminalWC;TerminalOther=$terminalOther;TerminalAssets=$terminalAssets;TerminalOpLiab=$terminalOpLiab;TerminalDebt=$terminalDebt;TerminalEquity=$terminalEquity;PeakYear=($rows | Sort-Object -Property @{Expression='Margin';Descending=$true},@{Expression='Year';Descending=$false} | Select-Object -First 1).Year}
}

$p1Total=Sum-Numbers $p1Revenue
$baseAssetIntensity=(Sum-Numbers ($segIndex | ForEach-Object {$p1Revenue[$_]*$workingAssetAllocation[$_]}))/$p1Total
$baseLiabilityIntensity=(Sum-Numbers ($segIndex | ForEach-Object {$p1Revenue[$_]*$workingLiabilityAllocation[$_]}))/$p1Total
$resAll=[ordered]@{}
$sensitivityRows=@()
foreach($id in $cases.Keys){
    if($id -eq 'A7'){continue}
    $base=Invoke-Model $id $r
    $resAll[$id]=$base
    $sensitivityRows+=[pscustomobject]@{ID=$id;Minus=(Invoke-Model $id ($r-.01)).Value;Plus=(Invoke-Model $id ($r+.01)).Value;NoBorrow=(Invoke-Model $id $r $true).Value;Peak=(Invoke-Model $id $r $false $true).Value}
}
$recoveryCash=$openTreasury*$recoveryCashFraction
$recoveryPortfolio=$listed*$recoveryPortfolioFractions[0]+$unlisted*$recoveryPortfolioFractions[1]+$investmentDebt*$recoveryPortfolioFractions[2]+$equityMethod*$recoveryPortfolioFractions[3]
$recoveryGross=$recoveryCash+$recoveryPortfolio+$recoveryOperatingEbit*$recoveryEbitMultiple+$recoveryOtherRealEstate
$recoveryClaims=$recoveryDebt+$recoveryPriority+$recoveryNetTrade+$recoveryCosts+$recoveryMinority
$recoveryRaw=$recoveryGross-$recoveryClaims
$recoveryValue=[Math]::Max(0.0,$recoveryRaw)/[Math]::Pow(1+$r,$recoveryYear)/$ads
$sensitivityRows+=[pscustomobject]@{ID='A7';Minus=$recoveryValue;Plus=$recoveryValue;NoBorrow=$recoveryValue;Peak=$recoveryValue}

function Write-ModelOutput($relative,$content) { $content | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot $relative) }
function Number($n){ '{0:0.00}' -f $n }
function Percent($n){ '{0:0.0}%' -f (100*$n) }
function MarkdownRow($values){ '| '+(($values | ForEach-Object { [string]$_ }) -join ' | ')+' |' }

$paths=@()
$schedules=@()
$allYears=@()
$allSegments=@()
$valuation=@()
$terminalRows=@()
$weighted=0.0
$probability=[decimal]0
foreach($id in $cases.Keys){
    $meta=$cases[$id]
    $probability+=[decimal]$meta.P
    if($id -eq 'A7'){
        $valuation+=[pscustomobject]@{ID=$id;Name=$meta.Name;P=$meta.P;Raw=($recoveryRaw/[Math]::Pow(1+$r,$recoveryYear)/$ads);Value=$recoveryValue;PV=0;TerminalPV=0;Excess=0}
        continue
    }
    $result=$resAll[$id]
    $valuation+=[pscustomobject]@{ID=$id;Name=$meta.Name;P=$meta.P;Raw=$result.Raw;Value=$result.Value;PV=$result.ExplicitPV;TerminalPV=$result.TerminalPV;Excess=$result.Assets}
    $weighted+=$result.Value*$meta.P
    $last=$result.Rows[$result.Rows.Count-1]
    $terminalRows+=[pscustomobject]@{ID=$id;Year=$meta.N+1;Revenue=$result.TerminalRevenue;EBIT=$result.TerminalEbit;Tax=$result.TerminalTax;Interest=$result.TerminalInterest;NOPAT=$result.TerminalNOPAT;NI=$result.TerminalNI;Capex=$result.TerminalCapex;DA=$result.TerminalDA;WC=$result.TerminalWC;Other=$result.TerminalOther;Investment=$result.TerminalInvest;Borrow=$result.TerminalBorrow;FCFE=$result.TerminalCF;TV=$result.TerminalValue;PV=$result.TerminalPV;Assets=$result.TerminalAssets;OperatingLiabilities=$result.TerminalOpLiab;Debt=$result.TerminalDebt;BookEquity=$result.TerminalEquity}
    $paths+=[pscustomobject]@{ID=$id;P1=$result.Rows[0].Revenue;P5=$result.Rows[4].Revenue;P10=$result.Rows[9].Revenue;Size5=$meta.Size[0];Size10=$meta.Size[1];Last=$meta.N;LastRevenue=$last.Revenue;LastGrowth=$last.Growth;LastEBIT=$last.EBIT;Margin=$last.Margin;LastDA=$last.DA;LastCapex=$last.Capex;LastRD=$last.RD;LastWC=$last.WC;LastNetInvestment=$last.Investment;TerminalR=$result.TerminalR;ReinvestRate=$result.ReinvestRate;TerminalNOPAT=$result.TerminalNOPAT;TerminalNI=$result.TerminalNI;TerminalInvestment=$result.TerminalInvest;TerminalBorrowing=$result.TerminalBorrow;TerminalFCFE=$result.TerminalCF;PeakYear=$result.PeakYear}
    if([Math]::Abs($result.Rows[4].Revenue/$meta.Size[0]-1) -gt .25 -or [Math]::Abs($result.Rows[9].Revenue/$meta.Size[1]-1) -gt .25){throw "Research size discrepancy >25% in $id"}
    if([Math]::Abs($last.Growth-$g) -gt .021){throw "Terminal transition growth out of bounds in $id"}
    $allYears+=$result.Rows.ToArray()
    $allSegments+=$result.Segments.ToArray()
    $schedules+=@("### $id $($meta.Name)",'','| Year | Sales | EBIT | Tax | NI to common | Capex | D&A | WC | Other | Net debt raised | Owner cash flow | Closing debt |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($line in $result.Rows){
        $schedules+=MarkdownRow @($line.Year,(Number $line.Revenue),(Number $line.EBIT),(Number $line.Tax),(Number $line.NI),(Number $line.Capex),(Number $line.DA),(Number $line.WC),(Number $line.Other),(Number $line.Borrow),(Number $line.FCFE),(Number $line.Debt))
    }
    $schedules+=''
}
if($probability -ne 1){throw 'Probabilities do not sum to one.'}
$allYears | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$allSegments | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv')
$paths | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-persistence.csv')
$terminalRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
$valuation | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$sensitivityRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
Write-ModelOutput '02-model-schedules.md' $schedules
$historicalIc=for($i=0;$i -lt 4;$i++){
    ($historicalEquity[$i]+$historicalMezz[$i]+$historicalDebt[$i]-$historicalNonOperating[$i]-$historicalEscrow[$i]+$historicalInvestmentDtl[$i])/$fx+$minCash
}
$historicalRoic=for($i=0;$i -lt 3;$i++){
    $historicalEbit[$i]/$fx*(1-$normalTax)/(($historicalIc[$i]+$historicalIc[$i+1])/2)
}
$effectiveTax=for($i=0;$i -lt 4;$i++){ $reportedTax[$i]/$reportedPretax[$i] }
$cashTax=for($i=0;$i -lt 3;$i++){ $annualCashTax[$i]/$reportedPretax[$i] }
$awsAfterTaxReturn=$awsEbit2025*(1-$normalTax)/(($awsAssets2024+$awsAssets2025)/2)
$constants=@(
    ('r={0:0.0000}; g={1:0.0000}; shares={2:0.000000}; L={3:0.000000}; IC={4:0.00}; debt as filed={5:0.00}; opening debt={6:0.00}' -f $r,$g,$ads,$L,$investedCapital,$debtFile,$openDebt),
    ('Cash before cutoff={0:0.00}; cash movement={1:0.00}; accessible excess cash={2:0.00}; investment value={3:0.00}; excess assets={4:0.00}; A6 assets={5:0.00}' -f $unrestrictedTreasury,$postSepCashMove,$excessCash,$realizedPortfolio,$excessAssets,$resetExcess),
    ('Opening cash={0:0.00}; PP&E={1:0.00}; intangibles={2:0.00}; goodwill={3:0.00}; NWC={4:0.00}; net other operating={5:0.00}; opening equity={6:0.00}' -f $minCash,$openPpe,$openIntang,$goodwill,$openWorking,$otherOperatingNet,$openCommon),
    ('P1 sales by segment: '+ (($p1Revenue | ForEach-Object {Number $_}) -join ', ')),
    ('P1 full quarter revenue in RMB bn: '+ (($fullQuarterRevenue | ForEach-Object {Number $_}) -join ', ')),
    ('P1 quarter contributions in USD bn: '+ (($p1QuarterPieces | ForEach-Object {Number $_}) -join ', ')),
    ('P1 revenue and capex: {0:0.00}, {1:0.00}; FY27 Q3 estimated revenue RMB {2:0.00}' -f $p1Total,$p1Capex,(Sum-Numbers (0..7 | ForEach-Object {$quarterRevenues[$_][0]}))),
    ('A7 gross={0:0.00}; claims={1:0.00}; unfloored={2:0.00}; cash={3:0.00}; portfolio={4:0.00}; unfloored PV/ADS={5:0.00}' -f $recoveryGross,$recoveryClaims,$recoveryRaw,$recoveryCash,$recoveryPortfolio,($recoveryRaw/[Math]::Pow(1+$r,$recoveryYear)/$ads)),
    ('FY23-26 operating IC: '+(($historicalIc | ForEach-Object {Number $_}) -join ', ')),
    ('FY24-26 operating ROIC: '+(($historicalRoic | ForEach-Object {Percent $_}) -join ', ')),
    ('FY24-26 and H1 effective tax: '+(($effectiveTax | ForEach-Object {Percent $_}) -join ', ')),
    ('FY24-26 cash tax/PBT: '+(($cashTax | ForEach-Object {Percent $_}) -join ', ')),
    ('AWS after-tax EBIT/average segment assets: '+(Percent $awsAfterTaxReturn)),
    ('Probability weighted, USD per ADS={0:0.00}' -f $weighted)
)
Write-ModelOutput '02-model-constants.txt' $constants
$constants
$paths | Format-Table ID,P1,P5,P10,Last,LastGrowth,Margin,TerminalR,PeakYear
$valuation | Format-Table
$sensitivityRows | Format-Table
