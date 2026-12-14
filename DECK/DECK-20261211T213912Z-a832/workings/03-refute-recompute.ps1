param([switch]$ExportCalendars)
$ErrorActionPreference = 'Stop'

# Reuse only the stated forward drivers, not the previous model calculation or output schedules.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
. (Join-Path $PSScriptRoot '02-model-revisions.ps1')

# Independently transcribed face values from the FY2026 annual report and September filings.
$tenYear = [decimal]0.0493
$premium = [decimal]0.0462
$publishedBasicShares = [decimal]133.479987
$incrementalAwards = [decimal]0.256
$shares = $publishedBasicShares+$incrementalAwards
$sepCash = [decimal]1209.722
$sepCore = [decimal]675.153+[decimal]860.849+[decimal]68.452+[decimal]81.451-[decimal]647.900-[decimal]62.385-[decimal]162.522-[decimal]26.947
$sepPriorCore = [decimal]538.764+[decimal]835.595+[decimal]48.652+[decimal]125.919-[decimal]590.316-[decimal]65.590-[decimal]151.969-[decimal]19.022
$decPriorCore = [decimal]344.325+[decimal]633.485+[decimal]49.699+[decimal]160.451-[decimal]598.497-[decimal]86.935-[decimal]236.668-[decimal]8.456
$sepIncomeTaxNet = [decimal]88.655-[decimal]15.572
$sepPpe = [decimal]341.986
$sepLeaseAsset = [decimal]502.922
$sepLeaseLiability = [decimal]80.224+[decimal]459.296
$sepOtherNet = [decimal]13.990+[decimal]15.627+[decimal]93.298-[decimal]76.137
$h1BrandSales = [decimal[]]@(1380.742,1064.411,54.932)
$statutoryForecastRate = [decimal]0.23
$cloudBook = [decimal]20.529
$taxFactor = 1-$statutoryForecastRate
$growth = [decimal]0.025
$historical = [ordered]@{
    Revenue=[decimal]5472.296+[decimal]2500.085-[decimal]2395.378
    EBIT=[decimal]1262.903+[decimal]544.757-[decimal]491.808
    NetIncome=[decimal]1024.071+[decimal]443.107-[decimal]407.355
    Capex=[decimal]84.623+[decimal]37.176-[decimal]45.943
    DandA=[decimal]75.773+[decimal]36.036-[decimal]39.171
    SBC=[decimal]44.835+[decimal]21.107-[decimal]19.891
}
$rate = $tenYear+$premium
$firstClose = [datetime]'2027-12-11'
$fraction = [decimal](([datetime]'2026-12-11'-[datetime]'2026-09-30').Days)/[decimal](([datetime]'2026-12-31'-[datetime]'2026-09-30').Days)
$calendarWCChange = ($decPriorCore-$sepPriorCore)*$fraction*[decimal]5712.5/[decimal]5472.296
$openingInventoryCapital = $sepCore+$calendarWCChange
$earnedSales = ([decimal]688+[decimal]1328+[decimal]13)*$fraction
$preCloseIncome = ($earnedSales*[decimal]0.285-[decimal]0.6*$fraction/4)*$taxFactor
$preClosePpeExpense = [decimal]19.4*$fraction
$preClosePpe = ([decimal]125-[decimal]37.176)*[decimal]0.55*$fraction
$preCloseCloud = ([decimal]150-[decimal]125)*[decimal]0.55*$fraction
$cashAtDate = $sepCash+$preCloseIncome+$preClosePpeExpense+$earnedSales*[decimal]0.008-$preClosePpe-$preCloseCloud-$calendarWCChange+(([decimal]87.9-[decimal]46)+([decimal]4.7-[decimal]3))*$taxFactor-$sepIncomeTaxNet-[decimal]15
$excess = $cashAtDate-[decimal]350-[decimal]100
# N.D. Cal. Doc. 417 pp. 13–14, gross taxable costs less Quince's withdrawal (USD m).
$courtCosts = [decimal]0.082550495-[decimal]0.002336675
$annualUnused = [decimal]499.412
$unusedFeeRate = [decimal]0.001
$facilityExpiry = [datetime]'2031-08-27'
$dailyFee = $annualUnused*$unusedFeeRate/[decimal]360
$preCloseFeeCorrection = ([decimal]0.6*$fraction/4-$dailyFee*[decimal]72)*$taxFactor
$startingPpe = $sepPpe+$preClosePpe-$preClosePpeExpense
$startingCloud = $cloudBook+$preCloseCloud
$legacyOperatingNet = $sepOtherNet-$cloudBook
$leaseNet = $sepLeaseAsset-$sepLeaseLiability
$startingCapital = $openingInventoryCapital+[decimal]350+$startingPpe+$startingCloud+$legacyOperatingNet+$leaseNet
$fy27Tail = [decimal]0
$fy28Head = [decimal]0
$revenueStart = [decimal[]]@(0,0,0)
for ($n=0; $n -lt 3; $n++) {
    $past = $h1BrandSales[$n]+$fraction*$estFY27Q3[$n]
    $tail = $annualFY27[$n]-$past
    $head = $past*(1+$FY28Growth[$n])
    $fy27Tail += $tail
    $fy28Head += $head
    $revenueStart[$n]=$head+$tail
}
$startGroupRevenue = $fy27Tail+$fy28Head

function Assert-Near([decimal]$left,[decimal]$right,[decimal]$tolerance,[string]$label) {
    if ([math]::Abs([decimal]($left-$right)) -gt $tolerance) { throw "$label mismatch: $left vs $right" }
}

# Independently grow six unit pools per brand, taking door-based throughput identities in their reduced form.
function Expand-Brand($brand,$path,[decimal]$sales0) {
    $code=$brand.Code
    $unitWh0=$sales0*[decimal]$brand.Wholesale/[decimal]$brand.WPrice
    $unitD0=$sales0*(1-[decimal]$brand.Wholesale)/[decimal]$brand.DPrice
    $baseUnits=$unitWh0+$unitD0
    $retailMix=[decimal]$brand.DtcStore
    $geo=[decimal[]]@((1-[decimal]$brand.International),([decimal]$brand.International))
    $whIndex=[decimal[]]@(1,1)
    $storeIndex=[decimal[]]@(1,1)
    $webIndex=[decimal[]]@(1,1)
    $storeFleet=[decimal[]]@(([decimal]$brand.Stores*$geo[0]),([decimal]$brand.Stores*$geo[1]))
    $priceIndex=[decimal]1
    $listIndex=[decimal]1
    $baseCogs=[decimal]$brand.COGS
    $futureCogs=[decimal]$path[($code+'Cost')]
    for ($p=1; $p -le 10; $p++) {
        $fade=[decimal]($p-1)/9
        $shock=[decimal]0
        if ($p -eq 3) { $shock=$inputs.MarketShock }
        if ($p -eq 4) { $shock=$inputs.MarketShock*[decimal]0.31 }
        $brandShock=$shock
        if ($code -eq 'H') { $brandShock*=[decimal]0.91 }
        if ($code -eq 'O') { $brandShock*=[decimal]1.11 }
        $price=$null
        $penalty=[decimal]0
        $newFleet=[decimal]0
        if ($p -gt 1) {
            $reach=[decimal]$path[($code+'Reach')][$p-2]
            $price=[decimal]0.017
            if ($code -ne 'O') {
                $price=[decimal]$path[($code+'Price')]
                if ($p -le 5) { $penalty=[decimal]$path[($code+'Penalty')] }
                if ($p -eq 5) { $penalty/=2 }
            }
            $priceIndex *= 1+$price-$penalty
            $listIndex *= 1+$price
            foreach ($region in 0,1) {
                $regionReach=([decimal]0.030*$region-[decimal]0.010)*(1-$fade)
                $whIndex[$region] *= 1+$reach+$regionReach-[decimal]0.004-$fade*[decimal]0.002
                $storeIndex[$region] *= 1+$reach+$regionReach+[decimal]0.015*(1-$fade)
                $webIndex[$region] *= 1+$reach+$regionReach+[decimal]0.003*(1-$fade)
                $netStores=$storeFleet[$region]*([decimal]0.65*$reach+$regionReach+[decimal]0.009*(1-$fade))*[decimal]$path.Footprint
                $storeFleet[$region]+=$netStores
                if ($netStores -gt 0) { $newFleet+=$netStores }
            }
        }
        $wQty=$unitWh0*($whIndex[0]*$geo[0]+$whIndex[1]*$geo[1])*(1-$brandShock*[decimal]0.99)
        $sQty=$unitD0*$retailMix*($storeIndex[0]*$geo[0]+$storeIndex[1]*$geo[1])*(1-$brandShock*[decimal]0.71)
        $eQty=$unitD0*(1-$retailMix)*($webIndex[0]*$geo[0]+$webIndex[1]*$geo[1])*(1-$brandShock*[decimal]0.62)
        $totalQty=$wQty+$sQty+$eQty
        $whRevenue=$wQty*[decimal]$brand.WPrice*$priceIndex*(1-$brandShock*[decimal]0.27)
        $sales=$whRevenue+($sQty+$eQty)*[decimal]$brand.DPrice*$priceIndex*(1-$brandShock*[decimal]0.27)
        $cogsShare=$baseCogs*(1-$fade)+$futureCogs*$fade
        if ($path.HPenalty -gt 0 -and $path.UPenalty -gt 0) { $cogsShare += [decimal]0.012*(1-[math]::Abs([decimal]($p-5))/5)*$fade }
        $directCost=$totalQty/$baseUnits*$sales0*$cogsShare*$listIndex*(1+[decimal]0.10*$brandShock)
        $qtyIndex=$totalQty/$baseUnits
        $fleetIndex=$qtyIndex
        if ($brand.Stores) { $fleetIndex=($storeFleet[0]+$storeFleet[1])/[decimal]$brand.Stores }
        $payroll=$sales0*[decimal]$brand.Payroll*$listIndex*([decimal]0.108+[decimal]0.592*$qtyIndex+[decimal]0.30*$fleetIndex)
        $rent=$sales0*[decimal]$brand.Rent*$listIndex*([decimal]0.22+[decimal]0.78*$fleetIndex)
        $marketing=$sales*([decimal]$brand.Marketing+[decimal]0.007*$fade+[decimal]0.25*$penalty)
        $service=$sales*[decimal]$brand.Service+$sales0*[decimal]0.01*$brandShock
        $rd=$sales*[decimal]$brand.RD
        $brandDa=$sales*[decimal]$brand.Dep
        [pscustomobject]@{Revenue=$sales; WH=$whRevenue; COGS=$directCost; BrandEBIT=$sales-$directCost-$payroll-$rent-$marketing-$service-$rd-$brandDa; Dep=$brandDa; Added=$newFleet}
    }
}

function Rebuild-Outcome([string]$id,[bool]$chargeDA,[decimal]$shift,[bool]$hold,[bool]$reserveCourt=$true,[bool]$useContractFee=$true) {
    $story=$paths[$id]
    $brandRows=@()
    for ($n=0; $n -lt 3; $n++) { $brandRows+=,@(Expand-Brand $brands[$n] $story $revenueStart[$n]) }
    $cashPpe=$startingPpe
    $cloudAsset=$startingCloud
    $reserve=[decimal]350
    $wcStock=$openingInventoryCapital
    $growthStock=[decimal]0
    $bookEquity=$startingCapital
    $otherDepAtP1=[decimal]0
    $pv=[decimal]0
    $discountFactor=[decimal]1
    $rows=@()
    $discountRate=$rate+$shift
    $terminalReturn=$discountRate
    $forecastReturn=$rate
    if ($story.Moat) { $terminalReturn=[decimal]0.12; $forecastReturn=$terminalReturn }
    for ($p=1; $p -le 10; $p++) {
        $h=$brandRows[0][$p-1]; $u=$brandRows[1][$p-1]; $o=$brandRows[2][$p-1]
        $sales=$h.Revenue+$u.Revenue+$o.Revenue
        $wh=$h.WH+$u.WH+$o.WH
        $cost=$h.COGS+$u.COGS+$o.COGS
        $gross=$sales-$cost
        $brandDa=$h.Dep+$u.Dep+$o.Dep
        $addDoors=$h.Added+$u.Added+$o.Added
        $salesIndex=$sales/$startGroupRevenue
        $capacity=[decimal]0.44+[decimal]0.56*$salesIndex
        $shock=[decimal]0
        if ($p -eq 3) { $shock=[decimal]0.1138 }
        if ($p -eq 4) { $shock=[decimal]0.1138*[decimal]0.31 }
        $distIndex=$capacity
        if ($id -eq 'E' -and $p -gt 5) { $distIndex*=1-[decimal]0.17*[decimal]($p-5)/5 }
        $dist=$sales*([decimal]0.030+[decimal]0.023*$shock)+[decimal]0.0187*$startGroupRevenue*$distIndex
        $corporate=([decimal]0.046*$startGroupRevenue*$capacity+$sales*([decimal]0.0278+[decimal]0.0025*[decimal]($p-1)/9))*(1+([decimal]$story.Corporate-1)*[decimal]($p-1)/9)
        $sbc=[decimal]0.0083*$sales
        $shared=$dist+$corporate+$sbc
        $cap=$sales*[decimal]0.012+$addDoors*[decimal]0.82+$startGroupRevenue*[decimal]0.0045*$capacity
        $cloud=$sales*[decimal]0.0038
        if ($p -eq 1) { $cap+=24; $cloud+=7 }
        $physicalDep=[decimal]0.166*$cashPpe+[decimal]0.10*$cap
        $cloudDep=[decimal]0.13*$cloudAsset+[decimal]0.06*$cloud
        $da=$physicalDep+$cloudDep
        if ($p -eq 1) { $otherDepAtP1=$da-$brandDa }
        if ($chargeDA) {
            # The prior cost budget was inclusive of D&A at its base. Retain cash cost on its own path.
            $shared += $da-$brandDa-$otherDepAtP1*$capacity
        }
        $ebit=$h.BrandEBIT+$u.BrandEBIT+$o.BrandEBIT-$shared
        $receivables = $wh*([decimal]0.145+[decimal]0.15*$shock)
        $inventory = $cost*([decimal]0.267+[decimal]0.28*$shock)
        $prepaids = $sales*[decimal]0.0328
        $payables = $cost*([decimal]0.235-[decimal]0.11*$shock)
        $accrual = $sales*[decimal]0.0472
        $operatingCash=[decimal]350*$salesIndex
        if ($hold -and $p -gt 5) {
            $anchor=$rows[4]
            $mult=$sales/$anchor.Revenue
            $ebit=$anchor.EBIT*$mult
            $gross=$anchor.Gross*$mult
            $shared=$anchor.Shared*$mult
            $cap=$anchor.Capex*$mult
            $cloud=$anchor.Cloud*$mult
            $physicalDep=$anchor.PhysicalDA*$mult
            $da=$anchor.DA*$mult
            $cloudDep=$da-$physicalDep
            $receivables=$anchor.AR*$mult
            $inventory=$anchor.Inventory*$mult
            $prepaids=$anchor.Prepaid*$mult
            $payables=$anchor.AP*$mult
            $accrual=$anchor.Accrual*$mult
            $operatingCash=$anchor.OperatingCash*$mult
        }
        $newWCStock=$receivables+$inventory+$prepaids-$payables-$accrual
        $wc=$newWCStock+$operatingCash-$wcStock-$reserve
        $wcStock=$newWCStock
        $reserve=$operatingCash
        $topup=[decimal]0
        if ($p -ge 8 -and -not $hold) {
            $target=$growth/$forecastReturn*$ebit*$taxFactor
            $netMature=$cap+$cloud-$da+$growth*($wcStock+$reserve)
            $topup=[math]::Max([decimal]0,[decimal](($target-$netMature)*[decimal]($p-7)/3))
        }
        $cap+=$topup*[decimal]0.60
        $other=$cloud+$topup*[decimal]0.40
        $cashPpe+=$cap-$physicalDep
        $cloudAsset+=$cloud-$cloudDep
        $growthStock+=$topup*[decimal]0.40
        $fee=[decimal]0.6*$salesIndex
        $periodEnd=$firstClose.AddYears($p-1)
        if ($useContractFee -and $p -le 5) {
            $periodStart=$periodEnd.AddYears(-1)
            $coveredUntil=$periodEnd
            if ($facilityExpiry -lt $periodEnd) { $coveredUntil=$facilityExpiry }
            $daysCovered=[decimal]($coveredUntil-$periodStart).Days
            $fee=$daysCovered*$dailyFee+$fee*(1-$daysCovered/[decimal]($periodEnd-$periodStart).Days)
        }
        $tax=($ebit-$fee)*$statutoryForecastRate
        $ni=$ebit-$fee-$tax
        $investment=$cap-$da+$wc+$other
        $owner=$ni-$investment
        $discountFactor/=1+$discountRate
        $flowPV=$owner*$discountFactor
        $pv+=$flowPV
        $bookEquity+=$ni-$owner
        $leaseAssets=$sepLeaseAsset*$capacity
        $leaseLiabilities=$leaseAssets-$leaseNet
        $assets=$receivables+$inventory+$prepaids+$operatingCash+$cashPpe+$cloudAsset+$growthStock+$legacyOperatingNet+$leaseAssets
        $liabilities=$payables+$accrual+$leaseLiabilities
        Assert-Near $assets ($liabilities+$bookEquity) 0.000000001 "$id P$p balance sheet"
        Assert-Near $owner ($ni+$da-$cap-$wc-$other) 0.000000001 "$id P$p cash flow"
        $rows += [pscustomobject]@{
            ID=$id; Period=$p; End=$firstClose.AddYears($p-1).ToString('yyyy-MM-dd'); Revenue=$sales; HOKA=$h.Revenue; UGG=$u.Revenue; OtherBrands=$o.Revenue; Gross=$gross; Shared=$shared; SBC=$sbc
            EBIT=$ebit; Margin=$ebit/$sales; FacilityFee=$fee; Tax=$tax; NI=$ni; DA=$da; PhysicalDA=$physicalDep; Capex=$cap; WC=$wc; Other=$other; Cloud=$cloud; Owner=$owner; PV=$flowPV
            AR=$receivables; Inventory=$inventory; Prepaid=$prepaids; AP=$payables; Accrual=$accrual; OperatingCash=$operatingCash; PPE=$cashPpe; CloudAssets=$cloudAsset; GrowthAssets=$growthStock
            LeaseAssets=$leaseAssets; LeaseLiabilities=$leaseLiabilities; Assets=$assets; Liabilities=$liabilities; Capital=$bookEquity
        }
    }
    $last=$rows[-1]
    $terminalSales=$last.Revenue*(1+$growth)
    $terminalNopat=$last.EBIT*(1+$growth)*$taxFactor
    $terminalNI=$terminalNopat-[decimal]0.6*($terminalSales/$startGroupRevenue)*$taxFactor
    $terminalInvestment=$terminalNopat*$growth/$terminalReturn
    $terminalOwner=$terminalNI-$terminalInvestment
    $terminalPV=$terminalOwner/($discountRate-$growth)*$discountFactor
    $availableExcess=$excess
    if ($reserveCourt) { $availableExcess-=$courtCosts }
    if ($useContractFee) { $availableExcess+=$preCloseFeeCorrection }
    $raw=($pv+$terminalPV+$availableExcess)/$shares
    [pscustomobject]@{ID=$id; Name=$story.Name; Probability=$story.Probability; Value=[math]::Max([decimal]0,[decimal]$raw); Raw=$raw; Rows=$rows; YearsPV=$pv; TerminalPV=$terminalPV; TerminalNopat=$terminalNopat; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment; TerminalOwner=$terminalOwner; TerminalSales=$terminalSales}
}

Assert-Near ([decimal]121/([decimal]1.1*[decimal]1.1)) 100 0 'Known two-year PV'
$probSum=[decimal]0
$legacyWeighted=[decimal]0
$correctWeighted=[decimal]0
$depreciationOnlyWeighted=[decimal]0
$beforeFacilityWeighted=[decimal]0
$roundedWeighted=[decimal]0
$legacyPrintedWeighted=[decimal]0
$corner=[ordered]@{A=121.15;B=139.39;C=74.32;D=77.49;E=34.56}
$final=@()
$ordinary=@()
$sens=@()
foreach ($id in $paths.Keys) {
    $old=Rebuild-Outcome $id $false 0 $false $false $false
    $interim=Rebuild-Outcome $id $true 0 $false $false $false
    $beforeFacility=Rebuild-Outcome $id $true 0 $false $true $false
    $new=Rebuild-Outcome $id $true 0 $false
    Assert-Near $old.Value ([decimal]$corner[$id]) 0.0051 "$id published value"
    $legacyWeighted+=$old.Value*$old.Probability
    $depreciationOnlyWeighted+=$interim.Value*$interim.Probability
    $beforeFacilityWeighted+=$beforeFacility.Value*$beforeFacility.Probability
    $legacyPrintedWeighted+=[decimal]$corner[$id]*$old.Probability
    $correctWeighted+=$new.Value*$new.Probability
    $roundedWeighted+=[decimal]::Round($new.Value,2)*$new.Probability
    $probSum+=$new.Probability
    if ($new.Probability -ge [decimal]0.10 -and ($new.Probability %[decimal]0.05) -ne 0) { throw "$id probability step" }
    if ($new.Probability -lt [decimal]0.10 -and ($new.Probability %[decimal]0.01) -ne 0) { throw "$id probability step" }
    $final+=$new
    $ordinary+=$old
    $sens+=[pscustomobject]@{ID=$id; DepreciationOnly=$interim.Value; BeforeFacility=$beforeFacility.Value; LowerRate=(Rebuild-Outcome $id $true ([decimal]-0.01) $false).Value; HigherRate=(Rebuild-Outcome $id $true ([decimal]0.01) $false).Value; NoNewDebt=$new.Value; HoldRatios=(Rebuild-Outcome $id $true 0 $true).Value; LegacyHold=(Rebuild-Outcome $id $false 0 $true $false $false).Value}
}
Assert-Near $probSum 1 0.000000001 'Probability sum'
Assert-Near ([decimal]::Round($roundedWeighted,2)) ([decimal]::Round($correctWeighted,2)) 0 'Final weighted value from printed cents'
Write-Output ('OPEN r={0:P2}; Shares={1:F6}; legacy cash={2:F6}; revised excess={3:F6}; C/O capital={4:F6}; P1 tail/head={5:F6}/{6:F6}; trailing sales/EBIT/NI/capex={7}/{8}/{9}/{10}' -f $rate,$shares,$cashAtDate,($excess-$courtCosts+$preCloseFeeCorrection),$startingCapital,$fy27Tail,$fy28Head,$historical.Revenue,$historical.EBIT,$historical.NetIncome,$historical.Capex)
for ($i=0; $i -lt $final.Count;$i++) {
    $item=$final[$i]; $old=$ordinary[$i]; $last=$item.Rows[-1]; $tests=$sens[$i]
    Write-Output ('CASE {0} old {1:F6}, revised {2:F6}; P5 {3:F3}; P10 {4:F3}; P10 margin {5:P3}; terminal NOPAT {6:F3}, investment {7:F3}, owner {8:F3}; year PV {9:F3}; terminal PV {10:F3}; sensitivities {11:F5} / {12:F5} / {13:F5} / {14:F5}; initial hold {15:F5}' -f $item.ID,$old.Value,$item.Value,$item.Rows[4].Revenue,$last.Revenue,$last.Margin,$item.TerminalNopat,$item.TerminalInvestment,$item.TerminalOwner,$item.YearsPV,$item.TerminalPV,$tests.LowerRate,$tests.HigherRate,$tests.NoNewDebt,$tests.HoldRatios,$tests.LegacyHold)
}
Write-Output ('WEIGHTED old={0:F7}, corrected={1:F7}, raw change={2:F7}, from printed={3:F7}, printed change={4:F7}; depreciation only={5:F7}; court change={6:F7}; facility change={7:F7}' -f $legacyWeighted,$correctWeighted,($correctWeighted-$legacyWeighted),$roundedWeighted,($roundedWeighted-$legacyPrintedWeighted),$depreciationOnlyWeighted,($beforeFacilityWeighted-$depreciationOnlyWeighted),($correctWeighted-$beforeFacilityWeighted))
if ($ExportCalendars) {
    $final.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-revised-schedules.csv') -NoTypeInformation -Encoding UTF8
    $sens | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation -Encoding UTF8
    $ordinary.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed-original.csv') -NoTypeInformation -Encoding UTF8
    $jsonRows = @($final | ForEach-Object { [ordered]@{name=$_.Name; probability=$_.Probability; fair_value=[decimal]::Round($_.Value,2)} })
    $rendered = ConvertTo-Json -InputObject $jsonRows -Depth 3
    $parsed = ConvertFrom-Json $rendered
    if ($parsed.Count -ne $final.Count) { throw 'JSON array size mismatch' }
    $jsonSum=[decimal]0
    for ($i=0; $i -lt $final.Count;$i++) {
        $keys = @($parsed[$i].PSObject.Properties | ForEach-Object { $_.Name }) -join ','
        if ($keys -cne 'name,probability,fair_value' -or $parsed[$i].name -cne $final[$i].Name -or [decimal]$parsed[$i].probability -ne $final[$i].Probability -or [decimal]$parsed[$i].fair_value -ne [decimal]::Round($final[$i].Value,2)) { throw "JSON row $i mismatch" }
        $jsonSum+=[decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
    }
    Assert-Near $jsonSum $roundedWeighted 0 'JSON weighted sum'
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json') -Value $rendered -Encoding UTF8
}
