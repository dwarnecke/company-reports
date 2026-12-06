$ErrorActionPreference = 'Stop'

# Review-stage independent rebuild. The model file supplies only the disclosed driver
# registry; this script does not read prior forecast rows or valuation outputs.
$driverNoise = . .\model_calc.ps1

$reviewRate = [decimal]0.0918
$reviewShares = [decimal]2504.111018375
$reviewNetAssets = [decimal]620297
$reviewFx = [decimal]6.6702
$reviewInterest = [decimal]9408
$reviewMinority = [decimal]0.01
$reviewDates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')
$reviewOpening = @{Ecom=[decimal]823448;Cloud=[decimal]193748;Labs=[decimal]13352;Other=[decimal]115212}
$reviewProbability = @{O1=[decimal]0.30;O2=[decimal]0.34;O3=[decimal]0.20;O4=[decimal]0.11;O5=[decimal]0.04;O6=[decimal]0.01}

# Known arithmetic test required by the calculation policy.
$known = [decimal]7/[decimal]4
Write-Output ('KNOWN|7/4={0}' -f $known)

# Latest-quarter consolidation mapping retained by Refute.
$reviewGrossQuarter = [decimal]205862+[decimal]48437+[decimal]3338+[decimal]28803
$reviewRevenueFactor = [decimal]268953/$reviewGrossQuarter
$reviewEbitAdjustment = ([decimal]-163-[decimal]681)/$reviewGrossQuarter
$reviewExternalCloudAiShare = ([decimal]48437+[decimal]3338-[decimal]18270)/([decimal]48437+[decimal]3338)

function Rebuild-OperatingPath([hashtable]$case) {
    $segment = @{
        Ecom=$reviewOpening.Ecom; Cloud=$reviewOpening.Cloud
        Labs=$reviewOpening.Labs; Other=$reviewOpening.Other
    }
    $rows = @()
    $pvCash = [decimal]0
    $discountFactor = [decimal]1
    $netLongLived = [decimal]329197
    $workingCapital = [decimal]-205071
    $operatingCash = [decimal]100000
    $goodwill = [decimal]242456
    $equityRoll = $operatingCash+$workingCapital+$netLongLived+$goodwill

    for ($year=0; $year -lt 10; $year++) {
        foreach ($business in @('Ecom','Cloud','Labs','Other')) {
            $rate = $case.Growth[$business][$year]
            if ($case.Id -eq 'O1' -and ($business -eq 'Cloud' -or $business -eq 'Labs')) {
                if ($year -lt 5) { $rate=[decimal]38 }
                else { $rate=@([decimal]18,[decimal]14,[decimal]10,[decimal]7,[decimal]4)[$year-5] }
            }
            $segment[$business] = $segment[$business] * ([decimal]1+$rate/[decimal]100)
        }

        $grossRevenue = $segment.Ecom+$segment.Cloud+$segment.Labs+$segment.Other
        $revenue = $grossRevenue*$reviewRevenueFactor
        $adjustedEbita = $grossRevenue*$reviewEbitAdjustment
        foreach ($business in @('Ecom','Cloud','Labs','Other')) {
            $adjustedEbita += $segment[$business]*$case.SegMargin[$business][$year]/[decimal]100
        }
        $sbc = $revenue*$case.SBC[$year]/[decimal]100
        $otherGap = $revenue*$case.OtherGap[$year]/[decimal]100
        $operatingIncome = $adjustedEbita-$sbc-$otherGap
        $pretax = $operatingIncome-$reviewInterest
        if ($pretax -gt 0) { $tax=$pretax*$case.Tax[$year]/[decimal]100 } else { $tax=[decimal]0 }
        $commonIncome = ($pretax-$tax)*([decimal]1-$reviewMinority)
        $da = $revenue*$case.DA[$year]/[decimal]100
        $capex = $revenue*$case.Capex[$year]/[decimal]100
        $wcInvestment = $revenue*$case.WC[$year]/[decimal]100
        $otherInvestment = $revenue*$case.OtherReinvest[$year]/[decimal]100
        $ownerCash = $commonIncome+$da-$capex-$wcInvestment-$otherInvestment

        $netLongLived += $capex-$da
        $workingCapital += $wcInvestment
        $investedCapital = $operatingCash+$workingCapital+$netLongLived+$goodwill
        $equityRoll += $commonIncome-$ownerCash
        $balanceDifference = $investedCapital-$equityRoll

        $discountFactor *= ([decimal]1+$reviewRate)
        $discountedCash = $ownerCash/$discountFactor
        $pvCash += $discountedCash
        $externalCloudAi = $segment.Cloud+$segment.Labs
        if ($case.Id -eq 'O1') { $externalCloudAi *= $reviewExternalCloudAiShare }

        $rows += [pscustomobject]@{
            T=$year+1; Date=$reviewDates[$year]; Revenue=$revenue; OperatingIncome=$operatingIncome
            CommonIncome=$commonIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment
            OtherInvestment=$otherInvestment; OwnerCash=$ownerCash; DiscountFactor=$discountFactor
            DiscountedCash=$discountedCash; InvestedCapital=$investedCapital; EquityRoll=$equityRoll
            BalanceDifference=$balanceDifference; ExternalCloudAiUsdBn=$externalCloudAi/$reviewFx/[decimal]1000
            CloudMargin=$case.SegMargin.Cloud[$year]; OwnerMargin=$ownerCash/$revenue
            CMR=$case.CMR[$year]; Activity=$case.Activity[$year]; CapexPct=$case.Capex[$year]
        }
    }

    $terminalCash = $rows[9].OwnerCash*([decimal]1+$case.G)
    $terminalValue = $terminalCash/($reviewRate-$case.G)
    $presentTerminal = $terminalValue/$discountFactor
    $unfloored = $pvCash+$presentTerminal+$reviewNetAssets
    if ($unfloored -gt 0) { $equity=$unfloored } else { $equity=[decimal]0 }
    return @{Case=$case;Rows=$rows;PV=$pvCash;Terminal=$terminalValue;PVTerminal=$presentTerminal
        Unfloored=$unfloored;Equity=$equity;PerAds=$equity/$reviewShares;UsdPerAds=$equity/$reviewShares/$reviewFx}
}

$reviewPaths=@{}
foreach ($case in $scenarios) { $reviewPaths[$case.Id]=Rebuild-OperatingPath $case }

function Rebuild-EventPath([string]$sourceId) {
    $factor=[decimal]1
    $receipts=[decimal]0
    $eventRows=@()
    for ($year=0; $year -lt 2; $year++) {
        $factor *= ([decimal]1+$reviewRate)
        $cash=$reviewPaths[$sourceId].Rows[$year].OwnerCash
        $pv=$cash/$factor
        $receipts += $pv
        $eventRows += [pscustomobject]@{T=$year+1;Date=$reviewDates[$year];OwnerCash=$cash;DiscountFactor=$factor;PV=$pv}
    }
    $unfloored=$receipts
    if($unfloored -gt 0){$equity=$unfloored}else{$equity=[decimal]0}
    return @{Rows=$eventRows;Unfloored=$unfloored;Equity=$equity;PerAds=$equity/$reviewShares;UsdPerAds=$equity/$reviewShares/$reviewFx}
}

$reviewO5=Rebuild-EventPath 'O2'
$reviewO6=Rebuild-EventPath 'O3'
$reviewValues=@{
    O1=$reviewPaths.O1.PerAds;O2=$reviewPaths.O2.PerAds;O3=$reviewPaths.O3.PerAds;O4=$reviewPaths.O4.PerAds
    O5=$reviewO5.PerAds;O6=$reviewO6.PerAds
}
$compareValues=@{O1=[decimal]1791.46;O2=[decimal]1121.89;O3=[decimal]677.61;O4=[decimal]397.13;O5=[decimal]29.64;O6=[decimal]0}
$modelValues=@{O1=[decimal]1554.35;O2=[decimal]1151.14;O3=[decimal]702.15;O4=[decimal]430.24;O5=[decimal]28.23;O6=[decimal]0}

$probabilityTotal=[decimal]0
$weightedRmb=[decimal]0
$weightedUsd=[decimal]0
foreach($id in @('O1','O2','O3','O4','O5','O6')) {
    $probabilityTotal += $reviewProbability[$id]
    $weightedRmb += $reviewProbability[$id]*$reviewValues[$id]
    $weightedUsd += $reviewProbability[$id]*$reviewValues[$id]/$reviewFx
    Write-Output ('VALUE|{0}|model={1:N2}|compare={2:N2}|review={3:N8}|reviewUSD={4:N8}|roundedDifference={5:N2}' -f $id,$modelValues[$id],$compareValues[$id],$reviewValues[$id],($reviewValues[$id]/$reviewFx),([decimal]::Round($reviewValues[$id],2)-$compareValues[$id]))
}
Write-Output ('TOTAL|probability={0:N12}|weightedRMB={1:N8}|weightedUSD={2:N8}' -f $probabilityTotal,$weightedRmb,$weightedUsd)

# Recheck the touched TTM bridge and hurdle from the three reported components.
$ttmRevenue=[decimal]1023670+[decimal]268953-[decimal]247652
$ttmIncome=[decimal]105904+[decimal]10537-[decimal]43116
$ttmDa=[decimal]47118+[decimal]12479-[decimal]7698
$ttmCapex=[decimal]126937+[decimal]67678-[decimal]38676
$ttmWc=[decimal]14272+[decimal]-8734-[decimal]-10237
$ttmOwner=$ttmIncome+$ttmDa-$ttmCapex-$ttmWc
$recheckedRate=[decimal]0.0498+[decimal]0.0420
Write-Output ('BASELINE|Revenue={0}|Income={1}|DA={2}|Capex={3}|WC={4}|Owner={5}|Rate={6}' -f $ttmRevenue,$ttmIncome,$ttmDa,$ttmCapex,$ttmWc,$ttmOwner,$recheckedRate)

# Verify the two unapplied legs and their joint weighted sensitivity.
$investmentEffect=-[decimal]457417/$reviewShares
function Review-TerminalRonicEffect([hashtable]$path) {
    $row=$path.Rows[9]
    $case=$path.Case
    $nopat=$row.OperatingIncome*([decimal]1-$case.Tax[9]/[decimal]100)
    $currentReinvestment=$row.Capex-$row.DA+$row.WCInvestment+$row.OtherInvestment
    if($currentReinvestment -eq 0){return [decimal]0}
    $ronic=$nopat*$case.G/$currentReinvestment
    if($ronic -le $reviewRate){return [decimal]0}
    $required=$nopat*$case.G/$reviewRate
    $extra=$required-$currentReinvestment
    $oldTerminal=$row.OwnerCash*([decimal]1+$case.G)/($reviewRate-$case.G)
    $newOwner=$row.OwnerCash-$extra
    $newTerminal=$newOwner*([decimal]1+$case.G)/($reviewRate-$case.G)
    return ((-$extra)+($newTerminal-$oldTerminal))/$row.DiscountFactor/$reviewShares
}
$weightedInvestment=[decimal]0
$weightedRonic=[decimal]0
foreach($id in @('O1','O2','O3','O4')) {
    $ronicEffect=Review-TerminalRonicEffect $reviewPaths[$id]
    $weightedInvestment += $reviewProbability[$id]*$investmentEffect
    $weightedRonic += $reviewProbability[$id]*$ronicEffect
    Write-Output ('UNAPPLIED|{0}|investment={1:N8}|ronic={2:N8}' -f $id,$investmentEffect,$ronicEffect)
}
Write-Output ('UNAPPLIED_WEIGHTED|investmentRMB={0:N8}|ronicRMB={1:N8}|jointRMB={2:N8}|jointUSD={3:N8}' -f $weightedInvestment,$weightedRonic,($weightedInvestment+$weightedRonic),(($weightedInvestment+$weightedRonic)/$reviewFx))

# Partition tests and zero balance-sheet difference checks.
foreach($id in @('O1','O2','O3','O4')) {
    $p=$reviewPaths[$id]
    $maxDifference=[decimal]0
    foreach($row in $p.Rows){$v=$row.BalanceDifference;if($v -lt 0){$v=-$v};if($v -gt $maxDifference){$maxDifference=$v}}
    Write-Output ('CHECK|{0}|maxBalance={1}|P5external={2:N6}|P5CloudMargin={3:N2}|P5OwnerMargin={4:P4}|P8OwnerMargin={5:P4}|P8Capex={6:N2}|P9OwnerMargin={7:P4}|P9Capex={8:N2}' -f $id,$maxDifference,$p.Rows[4].ExternalCloudAiUsdBn,$p.Rows[4].CloudMargin,$p.Rows[4].OwnerMargin,$p.Rows[7].OwnerMargin,$p.Rows[7].CapexPct,$p.Rows[8].OwnerMargin,$p.Rows[8].CapexPct)
}

foreach($id in @('O1','O2','O3','O4')) {
    foreach($row in $reviewPaths[$id].Rows) {
        Write-Output ('SCHEDULE|{0}|{1}|{2}|Revenue={3:N0}|Op={4:N0}|NI={5:N0}|DA={6:N0}|Capex={7:N0}|WC={8:N0}|Owner={9:N0}|DF={10:N8}|PV={11:N0}' -f $id,$row.T,$row.Date,$row.Revenue,$row.OperatingIncome,$row.CommonIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OwnerCash,$row.DiscountFactor,$row.DiscountedCash)
    }
    $path=$reviewPaths[$id]
    Write-Output ('VALUATION|{0}|PV={1:N8}|TV={2:N8}|PVTV={3:N8}|NetAssets={4:N2}|Unfloored={5:N8}|PerADS={6:N8}|USD={7:N8}' -f $id,$path.PV,$path.Terminal,$path.PVTerminal,$reviewNetAssets,$path.Unfloored,$path.PerAds,$path.UsdPerAds)
}
foreach($event in @(@{Id='O5';Path=$reviewO5},@{Id='O6';Path=$reviewO6})) {
    foreach($row in $event.Path.Rows){Write-Output ('EVENT|{0}|{1}|{2}|Owner={3:N8}|DF={4:N8}|PV={5:N8}' -f $event.Id,$row.T,$row.Date,$row.OwnerCash,$row.DiscountFactor,$row.PV)}
    Write-Output ('EVENT_VALUE|{0}|Unfloored={1:N8}|Equity={2:N8}|PerADS={3:N8}|USD={4:N8}' -f $event.Id,$event.Path.Unfloored,$event.Path.Equity,$event.Path.PerAds,$event.Path.UsdPerAds)
}
