param([switch]$Schedules, [switch]$OriginalOnly)
$ErrorActionPreference = 'Stop'

# Load only the prior input declarations. No forecast functions or schedules are reused.
$model = Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$start = $model.IndexOf('# Inputs.')
$stop = $model.IndexOf('$septWc =')
if ($start -lt 0 -or $stop -le $start) { throw 'Cannot find the model input block.' }
. ([scriptblock]::Create($model.Substring($start, $stop-$start)))

# Independently keyed from the September 10-Q, Q3 exhibit and convertible pricing.
$checkedShares = 10.813138306d+.132d
$bank = 55.783d+58.443d
$debtSeptember = 173.125d+6.827d+.380d+14.495d+9.300d+.426d
$reportedRate = .0508d+.0462d
$workingSeptember = 42.632d+(98.242d-.363d)-158.715d-21.708d-6.5d
$workingSeptember -= 77.559d-6.827d-.380d-14.093d-1.866d-.426d
$capitalSeptember = 508.862d+20d+23.743d+22.5d+$workingSeptember
$fundingRatio = $debtSeptember/$capitalSeptember
$elapsed = 65d/92d
$remaining = 27d/92d
$cashStub = (31d-2.2d-2.5d+16d+6d-52d+17.5d-6.5d)*$elapsed
$excessCash = $bank+12.960d-1.385d+$cashStub-20d-3d
$debtStart = $debtSeptember+13d
$wcStart = $workingSeptember-17.5d*$elapsed
$storeStart = 195.853d+(13d-5.5d)*$elapsed
$awsStart = 313.009d+(39d-10.5d)*$elapsed
$contentStart = 22.5d+.5d*$elapsed
$taxStart = 4d*$elapsed
$capitalStart = 20d+23.743d+$wcStart+$storeStart+$awsStart+$contentStart-$taxStart
$anchor = [decimal[]]@(311.945d,196.350d,81.689d,56.163d,7.119d,134.303d,40d)
$holiday = [decimal[]]@(91.5d,61.5d,25d,15d,2d,33.5d,15d)
$orderQ4Proxy = ($holiday[0]+$holiday[1])/($anchor[0]+$anchor[1])
$retailAnchor = 653.266d
$salesAnchor = 827.569d
$growth = .0375d
$changes = [ordered]@{
    F1='Period-one depreciation'
    F2='Fulfillment order period'
    F3='Investment borrowing base'
    F4='Listed equity additional to the cash table'
    F5='Anthropic rollover principal after IPO conversion'
}
$rateAdjustment = 0d
$listedEquityAddition = (6.700d-.023d)*.76d
$principalAfterConversion = 6.203d-.6127d

if (110d/1.10d -ne 100d -or 100d*1.10d*1.10d -ne 121d) { throw 'Decimal check failed.' }
if ($checkedShares -ne $shares -or $debtSeptember -ne 204.553d -or $capitalSeptember -ne 474.726d) { throw 'Opening reconciliation failed.' }

function Get-Subtotal {
    param([decimal[]]$Amounts)
    $sum = 0d
    foreach ($amount in $Amounts) { $sum += $amount }
    return $sum
}

function Get-AuditAssets {
    param([int]$Stage)
    $stockGross = 1.936452353d*120.42d*.86d
    $stockNet = $stockGross-($stockGross-12d)*.24d
    $assetRate = $reportedRate
    if ($Stage -ge 4) { $assetRate += $rateAdjustment }
    $fiveYears = 1d
    for ($i=1; $i -le 5; $i++) { $fiveYears *= 1d+$assetRate }
    $incremental = (3.484128662d-1.936452353d)*120.42d*.86d
    $principal = 6.2d
    if ($Stage -ge 5) { $principal = $principalAfterConversion }
    $noteNet = (.30d*$incremental*.76d+.70d*$principal/$fiveYears)/$fiveYears
    $assets = $excessCash+$stockNet+$noteNet+50d
    if ($Stage -ge 4) { $assets += $listedEquityAddition }
    return $assets
}

function Invoke-AuditCase {
    param([string]$Key,[int]$Stage,[decimal]$Rate,[switch]$NoBorrow,[switch]$Freeze)
    if ($Key -eq 'F') {
        $proceeds = Get-Subtotal @(45d,260d,70d,45d,15d)
        $claims = Get-Subtotal @(315d,143d,54d,26d,12d)
        if ($NoBorrow) { $claims -= 315d-$debtStart }
        $disk = (1d+$Rate)*(1d+$Rate)*(1d+$Rate)
        $raw = ($proceeds-$claims)/$disk/$checkedShares
        return [pscustomobject]@{ Raw=$raw; Value=[math]::Max(0d,$raw); Rows=@() }
    }
    $sc = $scenarios[$Key]
    $financing = $fundingRatio
    if ($NoBorrow) { $financing = 0d }
    $orders=1d; $basket=1d; $aiUnits=1d; $aiPriceIndex=1d; $replaceIndex=1d
    $core=$anchor[5]; $priorAi=$anchor[6]; $priorFiscal=$anchor.Clone(); $priorOrders=1d
    $priorRetail=$retailAnchor; $priorRevenue=$salesAnchor; $intlShare=174.594d/$retailAnchor
    $awsPpe=$awsStart; $storePpe=$storeStart; $content=$contentStart; $acquired=0d
    $taxLiab=$taxStart; $wc=$wcStart; $debt=$debtStart; $equity=$capitalStart-$debtStart
    $discountFactor=1d; $pv=0d; $maxBalance=0d
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($n=0; $n -lt 10; $n++) {
        $p=$n+1
        $lost=$sc.Web[$n]
        $demand=1d; $retailStress=0d; $coreStress=0d; $loadStress=0d
        if ($p -eq 3) { $demand=.942d; $retailStress=.034d; $coreStress=-.105d; $loadStress=-.055d }
        if ($p -eq 4) { $demand=.973d; $retailStress=.014d; $coreStress=-.030d; $loadStress=-.015d }
        if ($p -eq 5) { $demand=.991d; $retailStress=.004d }
        $storeShift=$sc.RetailAdjust
        if ($p -ge 9) { $storeShift *= .45d }
        $orders*=1d+$retailBase[$n]+$storeShift
        $orderLevel=$orders*$demand*(1d-.65d*$lost)
        $shipments=$orderLevel
        if ($Stage -ge 2) { $shipments=$orderLevel+$remaining*$orderQ4Proxy*($priorOrders-$orderLevel) }
        $priorOrders=$orderLevel
        $basket*=1d+$retailPrice[$n]
        $grossSpend=$orders*$demand*$basket
        $intlShare+=.0025d*(1d-$lost)
        $sellerMix=1d+.014d*[math]::Min($p,6)
        $adMix=1d+.061d*[math]::Min($p,7)+.018d*[math]::Max(0,$p-7)
        $memberMix=1d+.013d*[math]::Min($p,5)
        $core*=(1d+$sc.Core[$n]+$coreStress)*(1d+$corePrice[$n])
        $aiUnits*=1d+$sc.AI[$n]
        $competition=0d
        if ($Key -eq 'C') { $competition=-.025d }
        $aiPriceIndex*=1d+$aiPrice[$n]+$competition
        $replaceIndex*=1d+$aiPrice[$n]
        $load=$utilBase[$n]+$sc.Util+$loadStress
        $aiCapacity=$anchor[6]*$aiUnits*$replaceIndex
        $fiscal=[decimal[]]@(
            ($anchor[0]*$grossSpend*(1d-.52d*$lost)),($anchor[1]*$grossSpend*$sellerMix*(1d-1.28d*$lost)),
            ($anchor[2]*$grossSpend*$adMix*(1d-1.44d*$lost)),($anchor[3]*$orders*$basket*$memberMix*(1d-.60d*$lost)),
            ($anchor[4]*$grossSpend*(1d-.30d*$lost)),$core,($anchor[6]*$aiUnits*$aiPriceIndex*$load/.74d)
        )
        $sold=[decimal[]]::new(7)
        for ($j=0; $j -lt $sold.Length; $j++) {
            $weight=$remaining*$holiday[$j]/$anchor[$j]
            $sold[$j]=$fiscal[$j]+$weight*($priorFiscal[$j]-$fiscal[$j])
        }
        $retail=Get-Subtotal $sold[0..4]
        $cloud=$sold[5]+$sold[6]
        $sales=$retail+$cloud
        $intl=$retail*$intlShare
        $na=$retail-$intl
        $contentDep=.395d*$sold[3]
        $contentAdd=.420d*$sold[3]
        $refresh=$awsPpe*.153d
        $warehouseDep=$storePpe*.073d
        $cloudCapex=$refresh+.90d*[math]::Max(0d,$core-$priorFiscal[5])+1.58d*[math]::Max(0d,$aiCapacity-$priorAi)+$frontInfrastructure[$n]*$sc.ExtraBuild
        $storeCapex=$warehouseDep+(.25d-.12d*$lost)*[math]::Max(0d,$retail-$priorRetail)+.009d*$retail+[math]::Max(0,16-3*$p)
        $unsplicedAws=$cloudCapex
        $unsplicedStore=$storeCapex
        if ($p -eq 1) {
            $cloudCapex+=(39d-$cloudCapex/4d)*$remaining
            $storeCapex+=(13d-$storeCapex/4d)*$remaining
        }
        if ($Stage -ge 1) {
            $cloudDep=$refresh+.037d*$cloudCapex
            $storeDep=$warehouseDep+.025d*$storeCapex
        } else {
            $cloudDep=$refresh+.037d*$unsplicedAws
            $storeDep=$warehouseDep+.025d*$unsplicedStore
        }

        $aiCost=.46d+$sc.Merit+.012d*$retailStress/.034d+(.80d-$load)*.15d
        $cloudCosts=$sold[5]*(.377d-.0022d*$p)+$sold[6]*(.15d+($aiCost-.15d)*$replaceIndex/$aiPriceIndex)+$cloud*(.029d-.25d*$loadStress)+$cloudDep
        $storeCosts=$sold[0]*.77d+(151.5d*$shipments+45d*$retail/$retailAnchor)*(1d+.017d*$p)*.98d
        $storeCosts+=$retail*$retailStress+$storeDep+.225d*$sold[1]+.21d*$sold[2]+.08d*$sold[3]+$contentDep+.61d*$sold[4]
        $storeCosts+=$retail*(.065d-.0012d*$p+.0185d+.013d*$lost)
        $ebit=$sales-$storeCosts-$cloudCosts
        if ($p -eq 1) { $ebit+=$remaining*(31d-$ebit*243.5d/$salesAnchor) }
        $requiredWc=(-.159d+.125d*$lost)*$retail+(.022d-.005d*$sc.Util/.035d)*$cloud
        $requiredWc+=$cycleInventoryUses[$n]+[math]::Max(0,10-2*$p)
        $legal=0d; $support=0d; $acquisition=0d
        if ($Key -eq 'D' -and $p -le 4) { $legal=$storeRemedyCash[$n] }
        if ($p -le 4) {
            $supportRate=.35d
            if ($Key -eq 'B') { $supportRate=.20d }
            if ($Key -eq 'C') { $supportRate=.65d }
            $support=$futurePartnerGross[$n]*$supportRate
        }
        if ($p -eq 1) { $acquisition=10.9d }
        $capex=$cloudCapex+$storeCapex
        $da=$cloudDep+$storeDep+$contentDep
        if ($Freeze -and $p -gt 5) {
            $ratio=$sales/$rows[4].Revenue
            $ebit=$rows[4].Ebit*$ratio
            $requiredWc=$rows[4].Trade*$ratio
            $cloudCapex=$cloudCapex/$capex*$rows[4].Capex*$ratio
            $capex=$rows[4].Capex*$ratio
            $storeCapex=$capex-$cloudCapex
            $cloudDep=$cloudDep/$da*$rows[4].Da*$ratio
            $storeDep=$storeDep/$da*$rows[4].Da*$ratio
            $da=$rows[4].Da*$ratio
            $contentDep=$da-$cloudDep-$storeDep
        }
        $interest=$debt*$sc.Credit
        $tax=[math]::Max(0d,.22d*($ebit-$interest)-$taxCredits[$n])
        $cashTax=[math]::Max(0d,$tax-$taxDeferral[$n])
        $net=$ebit-$interest-$tax
        $taxFloat=$tax-$cashTax
        $workingUse=$requiredWc-$wc
        $otherCapital=$contentAdd+$acquisition-$taxFloat
        $nonCapital=$support+$legal
        $investment=$capex-$da+$workingUse+$otherCapital
        $borrowable=$investment
        if ($Stage -lt 3) { $borrowable+=$nonCapital }
        $borrow=$borrowable*$financing
        $owner=$net-$investment-$nonCapital+$borrow
        $discountFactor*=1d+$Rate
        $pv+=$owner/$discountFactor
        $awsPpe+=$cloudCapex-$cloudDep
        $storePpe+=$storeCapex-$storeDep
        $content+=$contentAdd-$contentDep
        $acquired+=$acquisition
        $wc=$requiredWc
        $taxLiab+=$taxFloat
        $debt+=$borrow
        $equity+=$net-$owner-$nonCapital
        $capital=Get-Subtotal @(20d,23.743d,$awsPpe,$storePpe,$content,$acquired,$wc,(-$taxLiab))
        $difference=[math]::Abs($capital-$debt-$equity)
        $maxBalance=[math]::Max($maxBalance,$difference)
        if ($difference -gt .000000001d) { throw "$Key period $p does not balance." }
        $rows.Add([pscustomobject]@{
            P=$p; Na=$na; Intl=$intl; AWS=$cloud; Revenue=$sales; Growth=$sales/$priorRevenue-1d; Ebit=$ebit; Margin=$ebit/$sales
            Interest=$interest; Tax=$tax; CashTax=$cashTax; Net=$net; Capex=$capex; Da=$da; WCUse=$workingUse; Trade=$wc
            Other=$otherCapital+$nonCapital; Borrow=$borrow; Owner=$owner; PV=$owner/$discountFactor
            Capital=$capital; Debt=$debt; Equity=$equity; NetInvestment=$investment
        })
        $priorFiscal=$fiscal; $priorRetail=$retail; $priorRevenue=$sales; $priorAi=$aiCapacity
    }
    $last=$rows[9]
    $nextEbit=$last.Ebit*(1d+$growth)
    $nopat=.78d*$nextEbit
    $return=$Rate+$sc.RPremium
    $netInvestment=$nopat*$growth/$return
    $nextNet=.78d*($nextEbit-$last.Debt*$sc.Credit)
    $nextOwner=$nextNet-$netInvestment*(1d-$financing)
    $pvTerminal=$nextOwner/($Rate-$growth)/$discountFactor
    $raw=($pv+$pvTerminal+(Get-AuditAssets $Stage))/$checkedShares
    return [pscustomobject]@{ Raw=$raw; Value=[math]::Max(0d,$raw); Rows=$rows; PV=$pv; TerminalPV=$pvTerminal; Nopat=$nopat; R=$return; P11Investment=$netInvestment; P11Net=$nextNet; P11Owner=$nextOwner; MaxBalance=$maxBalance }
}

function Invoke-AuditStage {
    param([int]$Stage,[decimal]$Rate)
    $all = [ordered]@{}
    foreach ($key in @('A','B','C','D','E','F')) { $all[$key] = Invoke-AuditCase $key $Stage $Rate }
    return $all
}

function Get-PrintedWeighted {
    param($Outcomes)
    $amount = 0d
    foreach ($key in $scenarios.Keys) { $amount += $scenarios[$key].P*[math]::Round([decimal]$Outcomes[$key].Value,2) }
    $amount += .01d*[math]::Round([decimal]$Outcomes.F.Value,2)
    return [math]::Round($amount,2)
}

$probability = .01d
foreach ($case in $scenarios.Values) { $probability += $case.P }
if ($probability -ne 1d) { throw 'Probability total differs from one.' }
$baseline = Invoke-AuditStage 0 $reportedRate
$printed = [ordered]@{ A=245.51d; B=417.93d; C=165.02d; D=163.30d; E=175.79d; F=0d }
'| ID | Modeled | Recomputed | Raw | Baseline terminal investment | Largest balance error |'
'|---|---:|---:|---:|---:|---:|'
foreach ($key in $printed.Keys) {
    if ([math]::Round([decimal]$baseline[$key].Value,2) -ne $printed[$key]) { throw "Independent baseline differs for ${key}: $($baseline[$key].Value)." }
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F3} | {5} |' -f $key,$printed[$key],$baseline[$key].Value,$baseline[$key].Raw,$baseline[$key].P11Investment,$baseline[$key].MaxBalance
}
'Original weighted from printed values: {0:F2}; opening excess assets: {1:F3}; September debt: {2:F3}; operating capital: {3:F3}; L: {4:P7}; diluted shares: {5:F9}' -f (Get-PrintedWeighted $baseline),(Get-AuditAssets 0),$debtSeptember,$capitalSeptember,$fundingRatio,$checkedShares
if ($OriginalOnly) { return }

$stageCount = $changes.Count
$rate = $reportedRate+$rateAdjustment
$previous = $baseline
'| Finding | ID | Probability | Value before | Value after |'
'|---|---|---:|---:|---:|'
for ($stage=1; $stage -le $stageCount; $stage++) {
    $stepRate = $reportedRate
    if ($stage -ge 4) { $stepRate = $rate }
    $next = Invoke-AuditStage $stage $stepRate
    foreach ($key in $scenarios.Keys) {
        if ([math]::Round([decimal]$previous[$key].Value,2) -ne [math]::Round([decimal]$next[$key].Value,2)) {
            '| F{0} | {1} | {2:F2} | {3:F2} | {4:F2} |' -f $stage,$key,$scenarios[$key].P,$previous[$key].Value,$next[$key].Value
        }
    }
    $priorWeight = Get-PrintedWeighted $previous
    $nextWeight = Get-PrintedWeighted $next
    'F{0} weighted: {1:F2} -> {2:F2} ({3:+0.00;-0.00;0.00})' -f $stage,$priorWeight,$nextWeight,($nextWeight-$priorWeight)
    $previous = $next
}
$corrected = $previous
$weighted = Get-PrintedWeighted $corrected
'Final weighted from displayed values: {0:F2}; final excess assets: {1:F3}' -f $weighted,(Get-AuditAssets $stageCount)
'| ID | Value | -100 bp | +100 bp | No new borrowing | Pre-fade hold |'
'|---|---:|---:|---:|---:|---:|'
foreach ($key in $scenarios.Keys) {
    $less = (Invoke-AuditCase $key $stageCount ($rate-.01d)).Value
    $more = (Invoke-AuditCase $key $stageCount ($rate+.01d)).Value
    $none = (Invoke-AuditCase $key $stageCount $rate -NoBorrow).Value
    $hold = (Invoke-AuditCase $key $stageCount $rate -Freeze).Value
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} |' -f $key,$corrected[$key].Value,$less,$more,$none,$hold
}

'| P | Series | Revenue | Net income | EPS |'
'|---|---|---:|---:|---:|'
for ($period=1; $period -le 2; $period++) {
    $revenue = 0d; $net = 0d
    foreach ($key in $scenarios.Keys) {
        $row = $corrected[$key].Rows[$period-1]
        $revenue += $row.Revenue*$scenarios[$key].P
        $net += $row.Net*$scenarios[$key].P
    }
    '| {0} | Weighted | {1:F3} | {2:F3} | {3:F3} |' -f $period,$revenue,$net,($net/$checkedShares)
    $a = $corrected.A.Rows[$period-1]
    '| {0} | A | {1:F3} | {2:F3} | {3:F3} |' -f $period,$a.Revenue,$a.Net,($a.Net/$checkedShares)
}

if ($Schedules) {
    '| ID/P | Revenue | EBIT | Interest | Net income | D&A | Capex | WC use | Other cash | Borrow | Owner cash | Capital | Debt | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($key in $scenarios.Keys) {
        foreach ($row in $corrected[$key].Rows) {
            '| {0}{1} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2} |' -f $key,$row.P,$row.Revenue,$row.Ebit,$row.Interest,$row.Net,$row.Da,$row.Capex,$row.WCUse,$row.Other,$row.Borrow,$row.Owner,$row.Capital,$row.Debt,$row.Equity
        }
    }
}
'| ID | P5 sales | P10 sales | P10 growth | P10 margin | P10 net investment | P11 net investment | P11 net income | P11 owner cash | PV periods | PV terminal |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($key in $scenarios.Keys) {
    $case = $corrected[$key]
    $p5 = $case.Rows[4]
    $p10 = $case.Rows[9]
    if ([math]::Abs($p5.Revenue/$scenarios[$key].Size5-1d) -gt .25d -or [math]::Abs($p10.Revenue/$scenarios[$key].Size10-1d) -gt .25d) { throw "$key falls outside the sizing guardrail." }
    '| {0} | {1:F2} | {2:F2} | {3:P2} | {4:P2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} |' -f $key,$p5.Revenue,$p10.Revenue,$p10.Growth,$p10.Margin,$p10.NetInvestment,$case.P11Investment,$case.P11Net,$case.P11Owner,$case.PV,$case.TerminalPV
}

$ids = @('A','B','C','D','E','F')
$names = @($scenarios.Values | ForEach-Object { $_.Name })+@('Liquidity Restructuring')
$probabilities = @($scenarios.Values | ForEach-Object { $_.P })+@(.01d)
$jsonItems = for ($i=0; $i -lt $ids.Length; $i++) {
    $probabilityText = $probabilities[$i].ToString('0.00',[cultureinfo]::InvariantCulture)
    $fairValueText = $corrected[$ids[$i]].Value.ToString('0.00',[cultureinfo]::InvariantCulture)
    '  {"name": "'+$names[$i]+'", "probability": '+$probabilityText+', "fair_value": '+$fairValueText+'}'
}
$newline = [Environment]::NewLine
$json = '['+$newline+($jsonItems -join (','+$newline))+$newline+']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne 6) { throw 'Wrong JSON outcome count.' }
$verified = 0d; $verifiedProbability = 0d
for ($i=0; $i -lt $parsed.Count; $i++) {
    $entry = $parsed[$i]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Wrong JSON shape.' }
    if ($entry.name -ne $names[$i] -or [decimal]$entry.probability -ne $probabilities[$i] -or [decimal]$entry.fair_value -ne [math]::Round([decimal]$corrected[$ids[$i]].Value,2)) { throw 'JSON differs from the outcome values.' }
    $verifiedProbability += [decimal]$entry.probability
    $verified += [decimal]$entry.probability*[decimal]$entry.fair_value
}
if ([math]::Abs($verifiedProbability-1d) -gt .000000001d -or [math]::Round($verified,2) -ne $weighted) { throw 'JSON aggregate differs from the printed table.' }
$json
