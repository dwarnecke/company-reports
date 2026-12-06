# USD millions, shares in millions and lithium volume in kt LCE.
$ErrorActionPreference = 'Stop'
[decimal]$siteCash2035 = 26.1
[decimal]$siteTaxes2035 = 9.5
[decimal]$checkTolerance = 0.000000001
[decimal]$reviewTreasury = 0.0493
[decimal]$reviewPremium = 0.0441
[decimal]$reviewShares = [decimal]118.009849 + [decimal]0.536 + [decimal]2.299769 * [decimal]7.618
[decimal]$quarterTwoMonths = 2/[decimal]3

# Load the previous stage's inputs. The operating, financing and DCF
# calculations below do not use its schedules or Value-Case function.
. (Join-Path $PSScriptRoot '04-refute-dcf.ps1') | Out-Null

$reviewSite = $chileTail.Clone()
$reviewSite[2035] = [decimal[]]($b.Chile[8],$b.ChileOp[8],$b.ChileRoyalty[8],$b.ChileSustaining[8],$siteTaxes2035,$siteCash2035)
$reviewRate = $reviewTreasury+$reviewPremium
$reviewDebt = [decimal]1887.933
$reviewSeptemberExcess = [decimal]1845.999+[decimal]26.773-[decimal]400
$reviewPrepaid = [decimal]350-[decimal]65.6
$reviewNetCurrent = [decimal]400+[decimal]751.440+[decimal]1392.595+[decimal]242.729-[decimal]1014.156-
    ([decimal]530.903+[decimal]124.260-[decimal]24.257-[decimal]87.5-[decimal]6.581)-$reviewPrepaid
$reviewCapital = $reviewNetCurrent+$septPpe+$septAffiliateBook+$opLongAssets-$opLongLiabilities
$reviewL = $reviewDebt/$reviewCapital
$projectBuild = $paths.B.Capex[0]*[decimal]11/12
foreach ($amount in $paths.B.Capex[1..7]) { $projectBuild += $amount }
$projectRatio = [decimal]3100/$projectBuild

function Review-Assert([decimal]$actual,[decimal]$expected,[string]$label,[decimal]$tolerance=$checkTolerance) {
    if ([math]::Abs($actual-$expected) -gt $tolerance) {
        throw "$label failed. Actual $actual, expected $expected."
    }
}

function Review-Disc([decimal]$rate,[int]$period) {
    [decimal]$factor = 1
    $onePeriod = [decimal]1/(1+$rate)
    for ($counter=0; $counter -lt $period; $counter++) { $factor *= $onePeriod }
    $factor
}

function Floor-AtZero([decimal]$value) { [math]::Max([decimal]0,$value) }

function Driver($case,[string]$field,[int]$index) {
    if ($case.ContainsKey($field)) { return $case[$field][$index] }
    [decimal]0
}

function November-Period([decimal]$currentYear,[decimal]$lastYear) {
    $currentYear+($lastYear-$currentYear)/12
}

function Debt-CouponReduction([decimal]$marketCost,[int]$period) {
    [decimal]$discountToMarket = 0
    foreach ($note in $fixedNotes) {
        $coverage = [math]::Min([decimal]1,(Floor-AtZero ($note.Life-$period+1)))
        $discountToMarket += ($marketCost-$note.Coupon)*$note.Face*$coverage
    }
    [decimal]$weightedFreeBalance = 300
    if ($period -gt 0) { $weightedFreeBalance = Floor-AtZero (305-60*$period) }
    $discountToMarket+$marketCost*$weightedFreeBalance
}

function Forecast-Working([decimal]$sales,[decimal]$production,[decimal]$prepayment) {
    $currentAssets = $sales*($c.MinimumCash+$c.AR+$c.OtherCurrent)+$production*$c.Inventory
    $currentClaims = $sales*$c.Accrued+$production*$c.AP+$prepayment
    $currentAssets-$currentClaims
}

$stub = @{}
$stub.Li = $q.Vol*$q.Price
$stub.Sales = $stub.Li+$q.Special+$q.PCS
$stub.Production = $q.Vol*$q.EnergyUnit+$q.EnergyFixed+$q.Special*$q.SpecialCost+$q.PCS*$q.PcsCost
$stub.EBIT = $stub.Sales-$stub.Production-$q.SG-$q.RD-$stub.Sales*$c.SBC-$q.DA-$q.Closure
$stub.Working = Forecast-Working (4*$stub.Sales) (4*$stub.Production) ($reviewPrepaid-$c.PrepaidUse/4)
$stub.AffiliateRetention = $q.JV*(1-$b.JvPayout[0])
$stub.NciRetention = $q.NCI*(1-$c.NciPayout)
$stub.NetInvestment = $q.Capex-$q.DA+$stub.Working-$reviewNetCurrent+$stub.AffiliateRetention-$stub.NciRetention
$stub.UnadjustedInterest = $reviewDebt*$c.Funding/4
$stub.PretaxToParent = $stub.EBIT+$q.JV-$q.NCI

function Review-Site([string]$id,[int]$year,$last) {
    [decimal]$cash = 0
    if ($reviewSite.ContainsKey($year)) {
        $row = $reviewSite[$year]
        $cash = $row[5]
        $filedVolume = $row[0]
        if ($filedVolume -gt 0) {
            $sold = $filedVolume
            [decimal]$avoidableCosts = 0
            [decimal]$capitalSavings = 0
            if ($id -eq 'C') {
                $sold = Floor-AtZero ($filedVolume+$paths.C.Vol[9])
                $avoidableCosts = $row[1]*$c.ChileVariableFraction*($filedVolume-$sold)/$filedVolume
                $capitalSavings = -$paths.C.Capex[9]*$row[3]/$reviewSite[2036][3]
            }
            $feeVolume = Floor-AtZero ($filedVolume-$c.ChileExemptKt)
            $royaltyAtPrice = Floor-AtZero ($row[2]+$c.ChileRoyaltyMarginal*($last.Price-$c.ChileRoyaltyReference)*$feeVolume)
            if ($feeVolume -gt 0) {
                $royaltyAtPrice *= (Floor-AtZero ($sold-$c.ChileExemptKt))/$feeVolume
            }
            $profitChange = $sold*$last.Price-$filedVolume*$c.ChileRoyaltyReference+$row[2]-$royaltyAtPrice+$avoidableCosts
            $taxAtPrice = Floor-AtZero ($row[4]+$profitChange*$c.ChileTax)
            $cash += $profitChange+$row[4]-$taxAtPrice+$capitalSavings
        }
    }
    if ($id -eq 'B' -and $year -le 2043) {
        $royalty = Floor-AtZero ($c.DleRoyalty+($last.Price-$c.ChileRoyaltyReference)*$c.ChileRoyaltyMarginal)
        $commercialAndSbc = $last.Price*($c.EnergySG+$c.EnergyRD+$c.SBC)
        $projectProfit = $paths.B.Vol[9]*($last.Price-$c.DleUnit*$last.Inflation-$royalty-$commercialAndSbc)
        $projectCashTax = (Floor-AtZero ($projectProfit-$last.DLEDepreciation))*$c.ChileTax
        $cash += $projectProfit-$projectCashTax-$paths.B.Capex[9]
    }
    $cash
}

function Review-Case([string]$id,[int]$phase,[decimal]$r,[bool]$noBorrow=$false,[bool]$freeze=$false) {
    $case = $paths[$id]
    $marketCost = $c.Funding+$case.Spread
    $stubInterest = $stub.UnadjustedInterest
    if ($phase -ge 4) { $stubInterest -= (Debt-CouponReduction $c.Funding 0)/4 }
    $stubParentIncome = $stub.PretaxToParent-$stubInterest-$q.Tax
    $excessAtNov = $reviewSeptemberExcess-$dividendPayable+$quarterTwoMonths*($stubParentIncome-$stub.NetInvestment)
    $working = $reviewNetCurrent+$quarterTwoMonths*($stub.Working-$reviewNetCurrent)
    $fixed = $septPpe+$quarterTwoMonths*($q.Capex-$q.DA)
    $affiliateBook = $septAffiliateBook+$quarterTwoMonths*$stub.AffiliateRetention
    $minorityBook = $septMinority+$quarterTwoMonths*$stub.NciRetention
    $parentBook = $commonAndMinorityBook-$septMinority+$quarterTwoMonths*$stubParentIncome-$excessAtNov
    $debt = $reviewDebt
    $advance = $reviewPrepaid-$quarterTwoMonths*$c.PrepaidUse/4
    $specialVolumePriceBase = $c.SpecialOpening
    $retainedPcs = $c.PcsOpening
    [decimal]$inflation = 1
    Review-Assert ($working+$fixed+$affiliateBook+$opLongAssets-$opLongLiabilities) ($debt+$minorityBook+$parentBook) "$id opening balance sheet"

    $rows = foreach ($i in 0..9) {
        $p = $i+1
        $specialVolumePriceBase *= (1+$b.SpecialVol[$i])*(1+$b.SpecialPrice[$i])
        $retainedPcs *= (1+$c.PcsVol)*(1+$c.PcsPrice)
        $special = $specialVolumePriceBase*(1+(Driver $case SpecialVol $i))*(1+(Driver $case SpecialPrice $i))
        $pcs = $retainedPcs
        $brine = $b.Chile[$i]
        $siteProductionCost = $b.ChileOp[$i]
        $siteRoyalty = $b.ChileRoyalty[$i]
        $groupCapex = $b.Capex[$i]
        if ($phase -ge 1 -and $i -gt 0) {
            $brine = November-Period $brine $b.Chile[$i-1]
            $siteProductionCost = November-Period $siteProductionCost $b.ChileOp[$i-1]
            $siteRoyalty = November-Period $siteRoyalty $b.ChileRoyalty[$i-1]
            $groupCapex += (November-Period $b.ChileSustaining[$i] $b.ChileSustaining[$i-1])-$b.ChileSustaining[$i]
        }
        $volumeChange = Driver $case Vol $i
        $brineSold = $brine
        $nonChile = $b.ExChile[$i]
        [decimal]$dle = 0
        switch ($id) {
            'B' { $dle = $volumeChange }
            'C' { $brineSold += $volumeChange }
            default { $nonChile += $volumeChange }
        }
        $volume = $nonChile+$brineSold+$dle
        $price = $b.Price[$i]+(Driver $case Price $i)
        $energy = $volume*$price
        $spodumene = $b.Unit[$i]+$c.PriceCost*(Floor-AtZero ($price-$c.PriceRef))
        $royaltyDelta = ($price-$c.ChileRoyaltyReference)*$c.ChileRoyaltyMarginal
        $brineUnitRoyalty = Floor-AtZero ($siteRoyalty/($brine-$c.ChileExemptKt)+$royaltyDelta)
        $brineVariableSavings = $siteProductionCost*$c.ChileVariableFraction*($brine-$brineSold)/$brine
        $lithiumCost = $nonChile*$spodumene+$c.EnergyFixed*$inflation+$siteProductionCost-$brineVariableSavings+
            (Floor-AtZero ($brineSold-$c.ChileExemptKt))*$brineUnitRoyalty+
            $dle*($c.DleUnit*$inflation+(Floor-AtZero ($c.DleRoyalty+$royaltyDelta)))+$volume*(Driver $case Unit $i)
        $production = $lithiumCost+$special*($c.SpecialVar+(Driver $case SpecialCost $i))+$c.SpecialFixed*$inflation+$pcs*$c.PcsVar
        $sga = ($c.EnergySgFixed+$c.Corporate)*$inflation+$c.EnergySG*$energy+$c.SpecialSG*$special+$c.PcsSG*$pcs
        $rd = $c.EnergyRD*$energy+$c.SpecialRD*$special+$c.PcsRD*$pcs+(Driver $case MoreRD $i)
        $moduleCapex = Driver $case Capex $i
        $addedDepreciation = Driver $case DA $i
        if ($phase -ge 2 -and $id -eq 'B') {
            if ($p -le 8) { $moduleCapex *= $projectRatio }
            $addedDepreciation *= $projectRatio
        }
        $capex = $groupCapex+$moduleCapex
        $da = $b.DA[$i]+$addedDepreciation
        $closure = $b.Closure[$i]+(Driver $case Closure $i)
        if ($p -eq 2) { $closure += $b.Closure[0]/12 }
        $affiliateIncome = (Floor-AtZero ($c.AffiliateBase+$c.AffiliateSlope*($price-$c.PriceRef)))*$b.Mine[$i]
        $minorityIncome = $special*$c.NciIncome
        [decimal]$preferredCash = 0
        if ($p -eq 1) {
            $energy = November-Period $energy (4*$stub.Li)
            $special = November-Period $special (4*$q.Special)
            $pcs = November-Period $pcs (4*$q.PCS)
            $volume = November-Period $volume (4*$q.Vol)
            $production = November-Period $production (4*$stub.Production)
            $sga = November-Period $sga (4*$q.SG)
            $rd = November-Period $rd (4*$q.RD)
            $capex = November-Period $capex (4*$q.Capex)
            $da = November-Period $da (4*$q.DA)
            $closure = November-Period $closure (4*$q.Closure)
            $affiliateIncome = November-Period $affiliateIncome (4*$q.JV)
            $minorityIncome = November-Period $minorityIncome (4*$q.NCI)
            $preferredCash = 2*[decimal]2.299769*[decimal]18.125
        }
        $sales = $energy+$special+$pcs
        if ($p -eq $c.PreFade) {
            $anchor = @{Cost=$production/$sales; Sga=$sga/$sales; Rd=$rd/$sales
                Capital=$capex/$sales; DA=$da/$sales; Closure=$closure/$sales}
        }
        if ($freeze -and $p -gt $c.PreFade) {
            $production=$anchor.Cost*$sales; $sga=$anchor.Sga*$sales; $rd=$anchor.Rd*$sales
            $capex=$anchor.Capital*$sales; $da=$anchor.DA*$sales; $closure=$anchor.Closure*$sales
        }
        $ebit = $sales*(1-$c.SBC)-$production-$sga-$rd-$da-$closure
        $marketInterest = $debt*$marketCost
        $interest = $marketInterest
        if ($phase -ge 4) { $interest -= Debt-CouponReduction $marketCost $p }
        $taxFloor = $c.TaxMin*$sales/$c.TaxSalesRef
        $taxBase = $ebit-$interest
        [decimal]$decemberTax = 0
        [decimal]$decemberInterest = 0
        if ($p -eq 1) {
            $decemberInterest = $interest/12
            if ($phase -ge 6) { $decemberInterest = ($marketInterest-(Debt-CouponReduction $marketCost 0))/12 }
            $taxBase = $ebit-$stub.EBIT/3-($interest-$decemberInterest)
            $taxFloor -= $c.TaxMin*$stub.Sales/(3*$c.TaxSalesRef)
            $decemberTax = $q.Tax/3
        }
        $tax = [math]::Max($taxFloor,$taxBase*$case.Tax)+$decemberTax
        $common = $ebit-$interest-$tax+$affiliateIncome-$minorityIncome-$preferredCash
        $advance = Floor-AtZero ($advance-$c.PrepaidUse)
        $closeWC = Forecast-Working $sales $production $advance
        $affiliateRetention = $affiliateIncome*(1-$b.JvPayout[$i])
        $minorityRetention = $minorityIncome*(1-$c.NciPayout)
        $netInvestment = $capex-$da+$closeWC-$working+$affiliateRetention-$minorityRetention
        $debtFlow = $reviewL*$netInvestment
        if ($noBorrow) { $debtFlow = [math]::Min([decimal]0,$debtFlow) }
        $debtFlow = [math]::Max(-$debt,$debtFlow)
        $owner = $common-$netInvestment+$debtFlow

        $fixed += $capex-$da
        $affiliateBook += $affiliateRetention
        $minorityBook += $minorityRetention
        $parentBook += $common-$owner
        $debt += $debtFlow
        $working = $closeWC
        $assetsNetOfOperatingLiabilities = $fixed+$working+$affiliateBook+$opLongAssets-$opLongLiabilities
        Review-Assert $assetsNetOfOperatingLiabilities ($debt+$minorityBook+$parentBook) "$id period $p balance sheet"
        [pscustomobject]@{ Period=$p; Price=$energy/$volume; Revenue=$sales; EBIT=$ebit; Interest=$interest
            DecemberInterest=$decemberInterest; Tax=$tax; Common=$common; Owner=$owner; Debt=$debt
            Affiliate=$affiliateIncome; Minority=$minorityIncome; Inflation=$inflation; DLEDepreciation=$addedDepreciation }
        $inflation *= 1+$c.Inflation
    }

    [decimal]$explicit = 0
    foreach ($row in $rows) { $explicit += $row.Owner*(Review-Disc $r $row.Period) }
    $p10 = $rows[9]
    $g = $case.G
    $returnOnInvestment = $r
    if ($case.Moat) { $returnOnInvestment += [decimal]0.0099 }
    $financialClaims = ($p10.Affiliate-$p10.Minority)*(1+$g)
    $ebit11 = $p10.EBIT*(1+$g)
    $interest11 = $p10.Debt*$marketCost
    $taxFloor11 = $c.TaxMin*$p10.Revenue*(1+$g)/$c.TaxSalesRef
    $nopat11 = $ebit11-[math]::Max($taxFloor11,$ebit11*$case.Tax)+$financialClaims
    $common11 = $ebit11-$interest11-[math]::Max($taxFloor11,($ebit11-$interest11)*$case.Tax)+$financialClaims
    $investment11 = $nopat11*$g/$returnOnInvestment
    [decimal]$borrow11 = $investment11*$reviewL
    if ($noBorrow) { $borrow11 = [math]::Min([decimal]0,$borrow11) }
    $fcfe11 = $common11-$investment11+$borrow11
    $gordonPV = $fcfe11/($r-$g)*(Review-Disc $r 10)

    [decimal]$siteFin = 0
    [decimal]$siteEmbedded = 0
    [decimal]$siteP10Proxy = 0
    if ($phase -ge 3) {
        $previousCalendar = Review-Site $id 2036 $p10
        $siteP10Proxy = $previousCalendar
        if ($phase -ge 5) { $siteP10Proxy = November-Period $previousCalendar (Review-Site $id 2035 $p10) }
        $siteEmbedded = $siteP10Proxy*(1+$g)/($r-$g)*(Review-Disc $r 10)
        [decimal]$escalator = 1
        foreach ($year in 2037..2045) {
            $thisCalendar = Review-Site $id $year $p10
            $escalator *= 1+$g
            $siteFin += (November-Period $thisCalendar $previousCalendar)*$escalator*(Review-Disc $r ($year-2026))
            $previousCalendar = $thisCalendar
        }
    }
    [decimal]$couponTail = 0
    if ($phase -ge 4) {
        foreach ($p in 11..26) {
            $couponTail += (Debt-CouponReduction $marketCost $p)*(1-$case.Tax)*(Review-Disc $r $p)
        }
    }
    $equityPv = $explicit+$gordonPV+$siteFin-$siteEmbedded+$couponTail+$excessAtNov
    [pscustomobject]@{ ID=$id; Probability=$case.P; Value=(Floor-AtZero ($equityPv/$reviewShares))
        NetIncome1=$rows[0].Common; Interest1=$rows[0].Interest; DecemberInterest=$rows[0].DecemberInterest; Tax1=$rows[0].Tax; Owner1=$rows[0].Owner
        ExplicitPV=$explicit; GordonPV=$gordonPV; SiteProxy=$siteP10Proxy; EmbeddedPV=$siteEmbedded; FinitePV=$siteFin
        CouponPV=$couponTail; Excess=$excessAtNov; Investment11=$investment11; FCFE11=$fcfe11 }
}

$culture = [System.Globalization.CultureInfo]::InvariantCulture
function Cents([decimal]$amount) { [decimal]::Round($amount,2,[MidpointRounding]::AwayFromZero) }
function As-Decimal([string]$amount) { [decimal]::Parse($amount,$culture) }

function Read-PrintedOutcomes([string]$fileName) {
    $path = Join-Path (Split-Path -Parent $PSScriptRoot) $fileName
    $entries = @{}
    foreach ($line in Get-Content -Encoding utf8 $path) {
        if ($line -match '^\|\s*([A-G])\s*\|\s*([^|]+?)\s*\|\s*(0\.[0-9]+)\s*\|\s*\$([0-9.]+)\s*\|') {
            $entries[$Matches[1]] = [pscustomobject]@{ Name=$Matches[2]; Probability=(As-Decimal $Matches[3]); Value=(As-Decimal $Matches[4]) }
        }
    }
    if ($entries.Count -ne 7) { throw "Expected seven outcome rows in $fileName" }
    $entries
}

Review-Assert (100*(Review-Disc 0.1 2)) ([decimal]100/[decimal]1.21) 'Known two-year discount factor'
Review-Assert $reviewRate $discount 'Discount rate'
Review-Assert $reviewShares $shares 'Diluted shares'
Review-Assert $reviewCapital 11297.324 'Filed opening capital'
Review-Assert (November-Period 42.7 76.3) 45.5 'November 2030 Chile shipments'
Review-Assert ($projectRatio*$projectBuild) 3100 'TED construction allocation'
Review-Assert ($reviewSite[2044][5]+$reviewSite[2044][3]) 49.3 '2044 working-capital release'

# Historical baseline was unaffected by R1-R4. Check the filed trailing
# revenue, EBIT and common income while tracing the opening model balances.
foreach ($item in @(@('Sales',[decimal]6153.172),@('EBIT',[decimal]617.224),@('Common',[decimal]514.881))) {
    $fiscal = $history[$item[0]]
    Review-Assert ($fiscal[1]+($fiscal[0]-$fiscal[2])) $item[1] "Trailing $($item[0])"
}

$priorRefute = Read-PrintedOutcomes '04-refute.md'
$priorCompare = Read-PrintedOutcomes '05-compare.md'
$phaseSum = [decimal[]]@(0,0,0,0,0,0,0)
$labels = 'Recomputed','FollowingR1','FollowingR2','FollowingR3','Corrected'
$valuesByCase = @{}
$allValues = foreach ($id in $paths.Keys) {
    $previousCalculations = $report | Where-Object { $_.ID -eq $id }
    $values = foreach ($phase in 0..6) {
        $caseValue = Review-Case $id $phase $reviewRate
        $phaseSum[$phase] += $caseValue.Probability*$caseValue.Value
        if ($phase -le 4) {
            Review-Assert $caseValue.Value $previousCalculations.($labels[$phase]) "$id refute phase $phase"
        }
        $caseValue
    }
    $valuesByCase[$id] = $values
    $previous = $values[4]
    $siteFix = $values[5]
    $final = $values[6]
    foreach ($previousTable in @($priorRefute,$priorCompare)) {
        if ($previousTable[$id].Name -cne $paths[$id].Name) { throw "$id name differs from the antecedent table" }
        Review-Assert $final.Probability $previousTable[$id].Probability "$id previous probability"
        Review-Assert (Cents $previous.Value) $previousTable[$id].Value "$id previous published value"
    }
    [pscustomobject]@{ ID=$id; Original=(Cents $previous.Value); AfterV1=(Cents $siteFix.Value); Final=(Cents $final.Value)
        V1Delta=($siteFix.Value-$previous.Value); V2Delta=($final.Value-$siteFix.Value)
        Less=(Cents (Review-Case $id 6 ($reviewRate-[decimal]0.01)).Value)
        More=(Cents (Review-Case $id 6 ($reviewRate+[decimal]0.01)).Value)
        NoNewDebt=(Cents (Review-Case $id 6 $reviewRate $true).Value)
        Frozen=(Cents (Review-Case $id 6 $reviewRate $false $true).Value)
        OriginalSiteProxy=$previous.SiteProxy; FinalSiteProxy=$final.SiteProxy
        OriginalEmbeddedPV=$previous.EmbeddedPV; FinalEmbeddedPV=$final.EmbeddedPV; FinitePV=$final.FinitePV
        OriginalDecemberInterest=$previous.DecemberInterest; FinalDecemberInterest=$final.DecemberInterest
        OriginalTax1=$previous.Tax1; FinalTax1=$final.Tax1; FinalCommon1=$final.NetIncome1
        OriginalCF1=$previous.Owner1; FinalCF1=$final.Owner1; ExplicitPV=$final.ExplicitPV
        GordonPV=$final.GordonPV; CouponPV=$final.CouponPV; Excess=$final.Excess; FCFE11=$final.FCFE11; Investment11=$final.Investment11 }
}

[decimal]$rawG = ((Total $distress.Assets)-(Total $distress.Claims))*(Review-Disc $reviewRate $distress.Year)/$reviewShares
$gValue = Floor-AtZero $rawG
Review-Assert $gValue $priorRefute.G.Value 'G previous Refute recovery'
Review-Assert $gValue $priorCompare.G.Value 'G previous Compare recovery'
if ($priorRefute.G.Name -cne $priorCompare.G.Name -or [string]::IsNullOrWhiteSpace($priorRefute.G.Name)) { throw 'G name mismatch' }
Review-Assert $distress.P $priorRefute.G.Probability 'G previous probability'
Review-Assert $distress.P $priorCompare.G.Probability 'G Compare probability'
foreach ($phase in 0..6) { $phaseSum[$phase] += $gValue*$distress.P }

$fileR = Join-Path (Split-Path -Parent $PSScriptRoot) '04-refute.md'
$fileC = Join-Path (Split-Path -Parent $PSScriptRoot) '05-compare.md'
$loggedRefute = @{}
foreach ($line in Get-Content -Encoding utf8 $fileR) {
    if ($line -match '^\|\s*R([1-4])\s*\|\s*([A-F])\s*\|\s*([0-9.]+)\s*(?:\u2192|->)\s*([0-9.]+)\s*\|\s*\$([0-9.]+)\s*(?:\u2192|->)\s*\$([0-9.]+)\s*\|') {
        $p = [int]$Matches[1]
        $id = $Matches[2]
        $historyOfCase = $valuesByCase[$id]
        Review-Assert (As-Decimal $Matches[3]) $paths[$id].P "$id R$p prior probability"
        Review-Assert (As-Decimal $Matches[4]) $paths[$id].P "$id R$p corrected probability"
        Review-Assert (As-Decimal $Matches[5]) (Cents $historyOfCase[$p-1].Value) "$id R$p prior price"
        Review-Assert (As-Decimal $Matches[6]) (Cents $historyOfCase[$p].Value) "$id R$p corrected price"
        $loggedRefute["$p/$id"] = $true
    }
}
foreach ($id in $paths.Keys) {
    foreach ($p in 1..4) {
        $historyOfCase = $valuesByCase[$id]
        if ([math]::Abs($historyOfCase[$p].Value-$historyOfCase[$p-1].Value) -gt $checkTolerance -and
            -not $loggedRefute.ContainsKey("$p/$id")) { throw "Missing R$p/$id in prior change log" }
    }
}
$loggedCompare = @{}
foreach ($line in Get-Content -Encoding utf8 $fileC) {
    if ($line -match '^\|\s*C6\s*\|\s*([AB])\s*\|\s*([0-9.]+)\s*(?:\u2192|->)\s*([0-9.]+)\s*\|\s*\$([0-9.]+)\s*(?:\u2192|->)\s*\$([0-9.]+)\s*\|') {
        $id = $Matches[1]
        Review-Assert (As-Decimal $Matches[2]) $priorRefute[$id].Probability "$id C6 prior probability"
        Review-Assert (As-Decimal $Matches[3]) $priorCompare[$id].Probability "$id C6 corrected probability"
        Review-Assert (As-Decimal $Matches[4]) $priorRefute[$id].Value "$id C6 prior price"
        Review-Assert (As-Decimal $Matches[5]) $priorCompare[$id].Value "$id C6 corrected price"
        $loggedCompare[$id] = $true
    }
}
if ($loggedCompare.Count -ne 2) { throw 'Missing C6 log entries' }

$table = @($allValues | ForEach-Object {
    [pscustomobject]@{ ID=$_.ID; Name=$paths[$_.ID].Name; Probability=$paths[$_.ID].P; Value=(Cents $_.Final) }
})
$table += [pscustomobject]@{ ID='G'; Name=$priorRefute.G.Name; Probability=$distress.P; Value=(Cents $gValue) }
$totalProbability = [decimal]0
$printedWeighted = [decimal]0
$usedIds = @{}
foreach ($row in $table) {
    if ($usedIds.ContainsKey($row.ID) -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Duplicate ID or blank outcome name' }
    if ($row.Probability -lt 0 -or $row.Probability -gt 1 -or $row.Probability%[decimal]0.01 -ne 0) { throw "$($row.ID) invalid probability" }
    if ($row.Probability -ge [decimal]0.1 -and $row.Probability%[decimal]0.05 -ne 0) { throw "$($row.ID) invalid probability step" }
    $totalProbability += $row.Probability
    $printedWeighted += $row.Probability*$row.Value
    $usedIds[$row.ID] = $true
}
Review-Assert $totalProbability 1 'Printed probabilities'
Review-Assert (Cents $printedWeighted) (Cents $phaseSum[6]) 'Printed weighted result to cent'

$serializedRows = foreach ($row in $table) {
    $literalName = ConvertTo-Json -Compress -InputObject $row.Name
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $literalName,$row.Probability.ToString('0.00',$culture),$row.Value.ToString('0.00',$culture)
}
$json = "[`n" + ($serializedRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $table.Count) { throw 'JSON length mismatch' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $row = $parsed[$i]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $row.name -cne $table[$i].Name) {
        throw 'JSON schema or name mismatch'
    }
    Review-Assert ([decimal]$row.probability) $table[$i].Probability 'JSON probability'
    Review-Assert ([decimal]$row.fair_value) $table[$i].Value 'JSON per-share value'
}

'Schedules and sensitivity checks'
$allValues | ConvertTo-Csv -NoTypeInformation
"Opening capital=$reviewCapital L=$reviewL corrected excess=$($valuesByCase.A[6].Excess) shares=$reviewShares discount=$reviewRate"
"G before floor=$rawG"
"Previous printed weighted=$($phaseSum[4]) corrected raw weighted=$($phaseSum[6]) corrected weighted from printed table=$printedWeighted rounded=$(Cents $printedWeighted) probability=$totalProbability"
$effectNames = @('R1','R2','R3','R4','V1','V2')
foreach ($p in 1..6) { "$($effectNames[$p-1]) weighted effect $($phaseSum[$p]-$phaseSum[$p-1])" }
'Validated final JSON'
$json
