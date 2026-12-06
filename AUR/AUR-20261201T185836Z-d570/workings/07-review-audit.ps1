$ErrorActionPreference='Stop'

# Source balances and recorded model conventions, USD millions.
$opening = @{
    Cash=141d; Investments=893d; Restricted=17d; CurrentRestricted=4d
    OtherCurrentAssets=31d; OtherAssets=55d; Property=189d; AcquiredTech=617d
    CurrentOperatingLiabilities=100d; OtherLiabilities=8d; LeaseAsset=81d; LeaseLiabilities=80d
    FundedDebt=0d; OperatingCash=100d
}
$q4 = @{
    Use=250d; Sales=3d; Direct=12d; Research=205d; Admin=50d; StockComp=57d
    Capex=58d; Depreciation=7d; OtherIncome=10d
    Days=92d; PastDays=61d; FutureDays=31d; NextYearDays=334d; DaysIn2027=365d
}
$history = @{
    Annual=@{Sales=3d; EBIT=-901d; NI=-816d; DA=30d; Capex=31d; SBC=188d; CFO=-581d; AssetMove=-9d; LiabilityMove=67d}
    Nine26=@{Sales=6d; EBIT=-767d; NI=-727d; DA=18d; Capex=92d; SBC=160d; CFO=-554d; AssetMove=-2d; LiabilityMove=2d}
    Nine25=@{Sales=2d; EBIT=-663d; NI=-610d; DA=17d; Capex=23d; SBC=140d; CFO=-435d; AssetMove=-6d; LiabilityMove=46d}
}
$federal = @{
    Rate=.21d; MaxNolFraction=.80d; State=.04d; MinimumRate=.15d; MinimumThreshold=1000d
    CreditFloor=.25d; CreditExempt=.025d; LegacyNol=2688d; LegacyCredit=248d
    LegacyUsable=.50d; CurrentUsable=.75d; Pretax2023=-796d; Pretax2024=-748d; Pretax2025=-816d
}
$texas = @{Rate=.0075d; RevenueCap=.70d; StandardDeduction=1d; EstimatedCompensationShare=.50d}
$equityInputs = @{
    Treasury=.0493d; Premium=.0462d; ClassA=1730.329427d; ClassB=290.118430d
    RSUs=109d; Options=77d; Strike=2.26d; ResearchPriceReference=4.16d
}
$revisedBillable = @{
    A=@(.840d,.856d,.862d,.868d,.874d,.880d,.880d,.880d,.880d,.880d)
    B=@(.820d,.836d,.842d,.848d,.854d,.860d,.860d,.860d,.860d,.860d)
}
$names=[ordered]@{A='Preferred Platform';B='Competitive DaaS';C='Regional Carrier';D='Distressed Exit'}

# Extract only the stated driver inputs and distress waterfall. The valuation,
# timing, taxes and operating balances below are independent of 03, 05 and 06.
$source=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$drivers=[regex]::Match($source,'(?ms)^\$cases = \[ordered\]@\{.*?^\}\r?\n\$distress = @\{[^\r\n]+\}')
if (!$drivers.Success) { throw 'Driver inputs could not be read.' }
. ([scriptblock]::Create($drivers.Value))

function Max0([decimal]$x) { if ($x -gt 0d) {$x} else {0d} }
function Min([decimal]$a,[decimal]$b) { if ($a -lt $b) {$a} else {$b} }
function FormatNumber([decimal]$x,[int]$digits=4) {
    ([decimal]::Round($x,$digits,[MidpointRounding]::ToEven)).ToString("F$digits",[Globalization.CultureInfo]::InvariantCulture)
}
if (121d/(1.1d*1.1d) -ne 100d -or (.2d+.1d) -ne .3d) { throw 'Decimal checks failed.' }

$ttm=[ordered]@{}
foreach ($metric in $history.Annual.Keys) { $ttm[$metric]=$history.Annual[$metric]+$history.Nine26[$metric]-$history.Nine25[$metric] }
$ttm.WorkingCapitalInvestment=-($ttm.AssetMove+$ttm.LiabilityMove)
$rate=$equityInputs.Treasury+$equityInputs.Premium
$basic=$equityInputs.ClassA+$equityInputs.ClassB
$shareCount=$basic+$equityInputs.RSUs+$equityInputs.Options*($equityInputs.ResearchPriceReference-$equityInputs.Strike)/$equityInputs.ResearchPriceReference
$past=$q4.PastDays/$q4.Days
$stub=$q4.FutureDays/$q4.Days
$firstYearFraction=$q4.NextYearDays/$q4.DaysIn2027
if ($past+$stub -ne 1d -or $q4.FutureDays+$q4.NextYearDays -ne $q4.DaysIn2027) { throw 'Valuation bridge does not span the calendar.' }
$cashAtValuation=$opening.Cash+$opening.Investments-$past*$q4.Use
$excess=$cashAtValuation-$opening.OperatingCash
$yearZeroWC=$opening.OperatingCash+$opening.OtherCurrentAssets-$opening.CurrentRestricted-$opening.CurrentOperatingLiabilities
$yearZeroPPE=$opening.Property+($q4.Capex-$q4.Depreciation)*$past
$otherOperatingAssets=$opening.OtherAssets-($opening.Restricted-$opening.CurrentRestricted)
$openingLeaseNet=$opening.LeaseAsset-$opening.LeaseLiabilities
$yearZeroEquity=$yearZeroWC+$yearZeroPPE+$opening.AcquiredTech+$otherOperatingAssets+$openingLeaseNet-$opening.OtherLiabilities-$opening.FundedDebt
$investedAtFiling=$yearZeroEquity-($yearZeroPPE-$opening.Property)+$opening.FundedDebt
$leverage=$opening.FundedDebt/$investedAtFiling
if ($leverage -ne 0d) { throw 'This audit is for the filed zero-funded-debt cases.' }
$valuationYearLoss=-$history.Nine26.NI+$past*($q4.Direct+$q4.Research+$q4.Admin-$q4.Sales-$q4.OtherIncome)

function GetTexasTax([decimal]$sales,[decimal]$gross,[decimal]$rd,[decimal]$admin,[decimal]$sbc,[bool]$revised) {
    [decimal]$measure=$gross
    if ($revised) {
        $deduction=$texas.EstimatedCompensationShare*($rd+$admin-$sbc)
        if ($deduction -lt $texas.StandardDeduction) { $deduction=$texas.StandardDeduction }
        $measure=$sales-$deduction
    }
    $texas.Rate*(Max0 (Min ($texas.RevenueCap*$sales) $measure))
}

function Rebuild([string]$id,[decimal]$discount,[bool]$newBilling,[bool]$gateR,[bool]$allowTaxTail,[bool]$newTexas,[bool]$freeze) {
    $c=$cases[$id]
    $taxOld=$federal.LegacyNol*$federal.LegacyUsable
    $taxNew=$valuationYearLoss*$federal.CurrentUsable
    $credits=$federal.LegacyCredit*$federal.LegacyUsable
    $afsLoss=$valuationYearLoss-$federal.Pretax2023-$federal.Pretax2024-$federal.Pretax2025
    $pastAfs=@($federal.Pretax2024,$federal.Pretax2025,-$valuationYearLoss)
    $subjectToCAMT=$false
    $minimumCredit=0d
    $property=$yearZeroPPE
    $technology=$opening.AcquiredTech
    $openingWC=$yearZeroWC
    $equity=$yearZeroEquity
    $df=1d
    $annualPV=0d
    $terminalPV=0d
    $taxPV=0d
    $maxBalanceGap=0d
    $rows=[Collections.Generic.List[object]]::new()
    [decimal]$g=$c.G
    [decimal]$returnOnNewCapital=$discount
    if (!$gateR -and $c.MoatR -gt 0) { $returnOnNewCapital=[decimal]$c.MoatR }
    for ($period=1; $period -le 200; $period++) {
        $i=$period-1
        $df/=1d+$discount
        $techAmort=0d
        $impairment=0d
        if ($period -le 10) {
            $annual=1d
            $quarter=0d
            if ($period -eq 1) {
                $annual=$firstYearFraction
                $quarter=$stub
                $impairment=[decimal]$c.Impairment
            }
            $tMiles=[decimal]$c.TTrucks[$i]*[decimal]$c.TMiles[$i]/1000d*$annual
            $dMiles=[decimal]$c.DTrucks[$i]*[decimal]$c.DMiles[$i]/1000d*$annual
            [decimal]$billable=$c.DBilled[$i]
            if ($newBilling -and $revisedBillable.ContainsKey($id)) { $billable=$revisedBillable[$id][$i] }
            $sales=$tMiles*[decimal]$c.TBilled[$i]*[decimal]$c.TPrice[$i]+$dMiles*$billable*[decimal]$c.DPrice[$i]+$quarter*$q4.Sales
            [decimal]$techAmort=$c.TechAmort[$i]
            $direct=$tMiles*[decimal]$c.RoadCost[$i]+$dMiles*[decimal]$c.KitCost[$i]+[decimal]$c.FixedCost[$i]*$annual+$techAmort+$quarter*$q4.Direct
            $rd=[decimal]$c.RD[$i]*$annual+$quarter*$q4.Research
            $admin=[decimal]$c.SGA[$i]*$annual+$quarter*$q4.Admin
            $sbc=[decimal]$c.SBC[$i]*$annual+$quarter*$q4.StockComp
            $capex=[decimal]$c.Capex[$i]*$annual+$quarter*$q4.Capex
            $amortization=[decimal]$c.PropertyDA[$i]*$annual+$quarter*$q4.Depreciation+$techAmort
            $receivables=[decimal]$c.Prepayments[$i]+[decimal]$c.AssetRatio*$sales
            $payables=[decimal]$c.PayrollAccrual[$i]+[decimal]$c.LiabilityRatio*$sales
            [decimal]$minCash=$c.Reserve[$i]
            if ($freeze -and $period -gt 8) {
                $eighth=$rows[7]
                $scale=$sales/$eighth.Sales
                $direct=$eighth.Direct*$scale
                $rd=$eighth.RD*$scale
                $admin=$eighth.Admin*$scale
                $sbc=$eighth.SBC*$scale
                $capex=$eighth.Capex*$scale
                $amortization=$eighth.DA*$scale
                $receivables=$eighth.WorkingCapital*$scale-$minCash+$payables
            }
            $gross=$sales-$direct
            $ebit=$gross-$rd-$admin
            $stateTax=$federal.State*(Max0 ($ebit+$techAmort))
            if ($id -eq 'C') { $stateTax=GetTexasTax $sales $gross $rd $admin $sbc $newTexas }
        } else {
            if ($period -eq 11) {
                $terminalEBIT=$ebit*(1d+$g)
                $terminalState=$stateTax*(1d+$g)
                $terminalNOPAT=$terminalEBIT-$terminalState-$federal.Rate*(Max0 ($terminalEBIT-$terminalState))
                $terminalInvestment=$terminalNOPAT*$g/$returnOnNewCapital
                $terminalCash=$terminalNOPAT-$terminalInvestment
                $terminalValue=$terminalCash/($discount-$g)
                $terminalPV=$terminalValue*$df*(1d+$discount)
                $ebit=$terminalEBIT
                $stateTax=$terminalState
            } else {
                $ebit*=(1d+$g)
                $stateTax*=(1d+$g)
                $credits=0d
            }
            if (!$allowTaxTail -or $terminalEBIT -le 0d -or ($taxOld+$taxNew+$credits+$minimumCredit) -le .000001d) { break }
        }

        $afs=$ebit-$stateTax-$impairment
        if (($pastAfs[0]+$pastAfs[1]+$pastAfs[2])/3d -gt $federal.MinimumThreshold) { $subjectToCAMT=$true }
        $pastAfs=@($pastAfs[1],$pastAfs[2],$afs)
        $afsDeduction=Min $afsLoss ($federal.MaxNolFraction*(Max0 $afs))
        $afsLoss+= (Max0 (-$afs))-$afsDeduction
        $minimum=0d
        if ($subjectToCAMT) { $minimum=$federal.MinimumRate*(Max0 ($afs-$afsDeduction)) }
        if ($period -eq 10) { $taxOld=0d }
        $base=$ebit+$techAmort-$stateTax
        $used=Min ($taxOld+$taxNew) ($federal.MaxNolFraction*(Max0 $base))
        $usedOld=Min $taxOld $used
        $taxOld-=$usedOld
        $taxNew+=(Max0 (-$base))-($used-$usedOld)
        $regular=$federal.Rate*(Max0 ($base-$used))
        $normalCreditFloor=$federal.CreditFloor*(Max0 ($regular-$federal.CreditExempt))
        $claimed=Min $credits (Min (Max0 ($regular-$normalCreditFloor)) (Max0 ($regular-$minimum)))
        $credits-=$claimed
        $regular-=$claimed
        $minimumExcess=Max0 ($minimum-$regular)
        $recoverMinimum=Min $minimumCredit (Max0 ($regular-$minimum))
        $minimumCredit+=$minimumExcess-$recoverMinimum
        $federalCash=$regular+$minimumExcess-$recoverMinimum
        if ($period -gt 10) {
            $normalFederal=$federal.Rate*(Max0 ($ebit-$stateTax))
            $taxPV+=($normalFederal-$federalCash)*$df
            continue
        }

        $afterTax=$ebit-$federalCash-$stateTax
        $workingCapital=$minCash+$receivables-$payables
        $investment=$capex-$amortization+($workingCapital-$openingWC)
        $flow=$afterTax-$investment
        $annualPV+=$flow*$df
        $openingWC=$workingCapital
        $property+=$capex-($amortization-$techAmort)
        $technology-=$techAmort+$impairment
        $equity+=$afterTax-$flow-$impairment
        $netAssets=$property+$technology+$workingCapital+$otherOperatingAssets+$openingLeaseNet-$opening.OtherLiabilities
        $balanceGap=[math]::Abs([decimal]($equity-$netAssets))
        if ($balanceGap -gt $maxBalanceGap) { $maxBalanceGap=$balanceGap }
        if ($balanceGap -gt .000001d -or $property -lt 0d -or $technology -lt 0d) { throw "Balance sheet fails for $id period $period." }
        $rows.Add([pscustomobject]@{
            Sales=$sales; Direct=$direct; RD=$rd; Admin=$admin; SBC=$sbc; Capex=$capex; DA=$amortization
            WorkingCapital=$workingCapital; NI=$afterTax; EBIT=$ebit; StateTax=$stateTax; Owner=$flow
        })
    }
    $raw=$annualPV+$terminalPV+$taxPV+$excess
    [pscustomobject]@{
        Raw=$raw/$shareCount; PerShare=(Max0 $raw)/$shareCount; P1=$rows[0]; P10=$rows[9]
        P11NOPAT=$terminalNOPAT; P11Investment=$terminalInvestment; P11Owner=$terminalCash; R=$returnOnNewCapital
        Terminal=$terminalValue; TerminalPV=$terminalPV; AnnualPV=$annualPV; TaxPV=$taxPV; BalanceGap=$maxBalanceGap
    }
}

function RebuildStage([bool]$billing,[bool]$gate,[bool]$tail,[bool]$tx) {
    $detail=[ordered]@{}
    foreach ($id in $cases.Keys) { $detail[$id]=Rebuild $id $rate $billing $gate $tail $tx $false }
    $available=$cashAtValuation-$distress.RunwayCashUse+$distress.RestrictedRecovery+$distress.OtherAssetRecovery+$distress.PPERecovery+$distress.IPRecovery
    $priority=[decimal]$distress.OperatingClaims+$distress.LeaseExit+$distress.PurchaseExit+$distress.WindDown
    $discountFactor=1d
    for ($period=1; $period -le $distress.DistributionYear; $period++) { $discountFactor/=1d+$rate }
    $recover=($available-$priority)*$discountFactor
    $detail.D=[pscustomobject]@{ Raw=$recover/$shareCount; PerShare=(Max0 $recover)/$shareCount; Available=$available; Priority=$priority }
    return $detail
}

$weights=[ordered]@{}
foreach ($id in $cases.Keys) { $weights[$id]=[decimal]$cases[$id].Probability }
$weights.D=[decimal]$distress.Probability
function Weighted($stage) {
    $w=0d
    foreach ($id in $stage.Keys) { $w+=$weights[$id]*$stage[$id].PerShare }
    return $w
}
$stages=[ordered]@{
    Model=(RebuildStage $false $false $false $false)
    Reinforce=(RebuildStage $true $false $false $false)
    R1=(RebuildStage $true $true $false $false)
    R2=(RebuildStage $true $true $true $false)
    Compare=(RebuildStage $true $true $true $true)
}

Write-Output ('TTM ' + (($ttm.GetEnumerator() | Sort-Object Name | ForEach-Object {"$($_.Name)=$($_.Value)"}) -join ' '))
Write-Output "cash at valuation=$(FormatNumber $cashAtValuation) excess=$(FormatNumber $excess) opening WC=$yearZeroWC PPE=$(FormatNumber $yearZeroPPE) opening equity=$(FormatNumber $yearZeroEquity) debt share=$leverage rate=$rate basic=$basic diluted=$shareCount"
$prev=$null
foreach ($key in $stages.Keys) {
    $value=Weighted $stages[$key]
    $effect=0d
    if ($null -ne $prev) { $effect=$value-$prev }
    Write-Output "$key weighted $(FormatNumber $value 6) incremental $(FormatNumber $effect 6)"
    $caseValues=foreach ($id in $names.Keys) {
        "$id=$(FormatNumber $stages[$key][$id].PerShare) ($(FormatNumber $stages[$key][$id].Raw) raw)"
    }
    Write-Output ($caseValues -join ' | ')
    $prev=$value
}
foreach ($id in @('A','B','C')) {
    $item=$stages.Compare[$id]
    Write-Output "$id P1 sales $(FormatNumber $item.P1.Sales) owner $(FormatNumber $item.P1.Owner) | P11 NOPAT $(FormatNumber $item.P11NOPAT) investment $(FormatNumber $item.P11Investment) owner $(FormatNumber $item.P11Owner) | PV flows $(FormatNumber $item.AnnualPV) terminal $(FormatNumber $item.Terminal) PV terminal $(FormatNumber $item.TerminalPV) tax PV $(FormatNumber $item.TaxPV) raw $(FormatNumber $item.Raw) floored $(FormatNumber $item.PerShare)"
    $lower=Rebuild $id ($rate-.01d) $true $true $true $true $false
    $higher=Rebuild $id ($rate+.01d) $true $true $true $true $false
    $held=Rebuild $id $rate $true $true $true $true $true
    Write-Output "$id sensitivity raw $(FormatNumber $lower.Raw) / $(FormatNumber $higher.Raw) / $(FormatNumber $item.Raw) / $(FormatNumber $held.Raw)"
}
Write-Output "D available $(FormatNumber $stages.Compare.D.Available) priority $(FormatNumber $stages.Compare.D.Priority) raw $(FormatNumber $stages.Compare.D.Raw)"

$display=[Collections.Generic.List[object]]::new()
$probSum=0d
$displayWeighted=0d
foreach ($id in $names.Keys) {
    [decimal]$p=$weights[$id]
    if ($p -le 0d -or $p -gt 1d -or $p%.01d -ne 0d -or ($p -ge .10d -and $p%.05d -ne 0d)) {
        throw "$id probability violates Weigh's steps."
    }
    $probSum+=$p
    $amount=[decimal]::Round($stages.Compare[$id].PerShare,2,[MidpointRounding]::ToEven)
    $displayWeighted+=$p*$amount
    $display.Add([pscustomobject]@{id=$id; name=$names[$id]; probability=$p; fair_value=$amount})
}
if ([math]::Abs([decimal]($probSum-1d)) -gt .000000001d) { throw 'Probabilities do not total one.' }
if ((FormatNumber $displayWeighted 2) -ne (FormatNumber (Weighted $stages.Compare) 2)) { throw 'Printed values fail to reconcile to the cent.' }

function ReadStageSection([string]$file,[string]$heading) {
    $workspace=Split-Path $PSScriptRoot -Parent
    $document=Get-Content -Encoding UTF8 -Raw -LiteralPath (Join-Path $workspace $file)
    $pattern='(?ms)^## '+[regex]::Escape($heading)+'\r?\n(.*?)(?=^## |\z)'
    $section=[regex]::Match($document,$pattern)
    if (!$section.Success) { throw "$heading missing in $file." }
    return $section.Groups[1].Value
}
function TestOutcomeTable([string]$file,$actual) {
    $table=ReadStageSection $file 'Outcome table'
    $entry='(?m)^\| ([ABCD]) \| ([^|]+?) \| (\d+\.\d+) \| \$(\d+\.\d+) \|'
    $recorded=[regex]::Matches($table,$entry)
    if ($recorded.Count -ne $names.Count) { throw "$file has the wrong outcome count." }
    $seen=@{}
    foreach ($record in $recorded) {
        $id=$record.Groups[1].Value
        $name=$record.Groups[2].Value
        $prob=[decimal]::Parse($record.Groups[3].Value,[Globalization.CultureInfo]::InvariantCulture)
        $price=$record.Groups[4].Value
        $places=$price.Length-$price.IndexOf('.')-1
        if ($seen.ContainsKey($id) -or $name -cne $names[$id] -or $prob -ne $weights[$id] -or $price -ne (FormatNumber $actual[$id].PerShare $places)) {
            throw "$file disagrees with rebuild for $id."
        }
        $seen[$id]=$true
    }
}
function TestChange([string]$file,[string]$finding,[string]$id,$before,$after) {
    $log=ReadStageSection $file 'Change log'
    $line=[regex]::Match($log,'(?m)^\| '+$finding+' \| '+$id+' \| ([^|]+) \| ([^|]+) \|')
    if (!$line.Success) { throw "$finding / $id missing from $file." }
    $arrow='\s*\u2192\s*'
    $p=[regex]::Match($line.Groups[1].Value,'(\d+\.\d+)'+$arrow+'(\d+\.\d+)')
    $v=[regex]::Match($line.Groups[2].Value,'\$(\d+\.\d+)'+$arrow+'\$(\d+\.\d+)')
    if (!$p.Success -or !$v.Success) { throw "$finding / $id change line is incomplete." }
    $p1=[decimal]::Parse($p.Groups[1].Value,[Globalization.CultureInfo]::InvariantCulture)
    $p2=[decimal]::Parse($p.Groups[2].Value,[Globalization.CultureInfo]::InvariantCulture)
    $b=$v.Groups[1].Value
    $a=$v.Groups[2].Value
    if ($p1 -ne $weights[$id] -or $p2 -ne $weights[$id] -or
        $b -ne (FormatNumber $before[$id].PerShare ($b.Length-$b.IndexOf('.')-1)) -or
        $a -ne (FormatNumber $after[$id].PerShare ($a.Length-$a.IndexOf('.')-1))) {
        throw "$finding / $id has a mismatched before or after in $file."
    }
}
TestOutcomeTable '04-reinforce.md' $stages.Reinforce
TestOutcomeTable '05-refute.md' $stages.Compare
TestOutcomeTable '06-compare.md' $stages.Compare
foreach ($id in @('A','B')) { TestChange '04-reinforce.md' N4 $id $stages.Model $stages.Reinforce }
TestChange '05-refute.md' R1 A $stages.Reinforce $stages.R1
foreach ($id in @('A','B','C')) { TestChange '05-refute.md' R2 $id $stages.R1 $stages.R2 }
TestChange '05-refute.md' R3 C $stages.R2 $stages.Compare
TestChange '06-compare.md' C9 C $stages.Compare $stages.Compare
Write-Output 'All saved outcomes and eight applicable before/after rows checked.'

Write-Output "Printed-weighted check: exact $displayWeighted -> $(FormatNumber $displayWeighted 2) using decimal midpoint-to-even."
foreach ($row in $display) {
    Write-Output ('| {0} | {1} | {2} | ${3} |' -f $row.id,$row.name,(FormatNumber $row.probability 2),(FormatNumber $row.fair_value 2))
}
$jsonRows=foreach ($row in $display) {
    $quotedName=ConvertTo-Json -InputObject $row.name -Compress
    '  {"name": '+$quotedName+', "probability": '+(FormatNumber $row.probability 2)+', "fair_value": '+(FormatNumber $row.fair_value 2)+'}'
}
$json="[`n"+($jsonRows -join ",`n")+"`n]"
$decoded=ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $display.Count) { throw 'Incorrect JSON count.' }
for ($i=0; $i -lt $decoded.Count; $i++) {
    $row=$decoded[$i]
    if ((($row.PSObject.Properties.Name | Sort-Object) -join ',') -cne 'fair_value,name,probability' -or
        $row.name -cne $display[$i].name -or [decimal]$row.probability -ne $display[$i].probability -or
        [decimal]$row.fair_value -ne $display[$i].fair_value) { throw "JSON row $i disagrees with table." }
}
Write-Output $json
