# Rerun from the recorded inputs, not any prior valuation or forecast row.
$ErrorActionPreference = 'Stop'
$refuteScript = Get-Content (Join-Path $PSScriptRoot '04-refute-rebuild.ps1') -Raw
$inputEnd = $refuteScript.IndexOf('function Total(')
if ($inputEnd -lt 0) { throw 'Could not locate the recorded driver declarations.' }
. ([scriptblock]::Create($refuteScript.Substring(0,$inputEnd)))

$sourceFolder = Split-Path -Parent $PSScriptRoot
$r = $rf+$erp
$shares = $basic+$options-$optionsRepurchased
$rounding = [MidpointRounding]::AwayFromZero
$names = [ordered]@{A='Protected Renewal'; B='Device Displacement'; C='Drug Displacement';
    D='Dual Displacement'; E='Parent Restructuring'}
$recovery = [decimal]0
$probabilityTolerance = [decimal]'0.000000001'
$reportedFindingEffects = [decimal[]]@(.0054,.1505,.3905,.1340,-.3134)

function Sum-Decimal($values) {
    $result = [decimal]0
    foreach ($value in $values) { $result += $value }
    return $result
}

function Assert-Decimal([decimal]$actual,[decimal]$expected,[string]$label,[decimal]$tolerance=0) {
    if ([math]::Abs($actual-$expected) -gt $tolerance) { throw "$label ($actual versus $expected)" }
}

function Get-FiscalEnd([int]$fiscalYear) {
    $end = [datetime]::new($fiscalYear,12,31)
    $dayOfWeek = [int]$end.DayOfWeek
    if ($dayOfWeek -le 3) { return $end.AddDays(-$dayOfWeek) }
    return $end.AddDays(7-$dayOfWeek)
}

function Measure-Overlap([datetime]$start,[datetime]$end,[datetime]$from,[datetime]$to) {
    if ($from -gt $start) { $start = $from }
    if ($to -lt $end) { $end = $to }
    return [decimal][math]::Max(0,($end-$start).Days)
}

function Get-Anchor($values,[int]$index) {
    if ($index -le 2) { return $values[0]+($values[1]-$values[0])*$index/[decimal]2 }
    return $values[1]+($values[2]-$values[1])*($index-2)/[decimal]7
}

function Get-Outcomes([string]$file) {
    $rows = [ordered]@{}
    foreach ($line in (Get-Content (Join-Path $sourceFolder $file) -Encoding UTF8)) {
        if ($line -match '^\| ([A-E]) \| ([^|]+?) \| (0\.\d+) \| \$([\d.]+) \|$') {
            $rows[$Matches[1]] = @{Name=$Matches[2]; Probability=[decimal]$Matches[3]; Value=[decimal]$Matches[4]}
        }
    }
    if ($rows.Count -ne $names.Count) { throw "Invalid outcome table in $file" }
    return $rows
}

function Test-Sensitivities([string]$file,$values) {
    $seen=@{}
    foreach ($line in (Get-Content (Join-Path $sourceFolder $file) -Encoding UTF8)) {
        if ($line -match '^\| ([A-D]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|$') {
            $id=$Matches[1]
            $seen[$id]=$true
            foreach ($i in 0..3) {
                $expected=[decimal]::Round($values[$id].Sensitivities[$i],2,$rounding)
                Assert-Decimal ([decimal]$Matches[$i+2]) $expected "Sensitivity $file $id $i"
            }
        }
    }
    if ($seen.Count -ne $values.Count) { throw "Missing sensitivities in $file" }
}

Assert-Decimal ([decimal]::Round(([decimal]100/[decimal]'1.1'/[decimal]'1.1'),4,$rounding)) ([decimal]'82.6446') 'Known discount check'
$closing = Get-FiscalEnd 2026
$quarterDays = [decimal]($closing-$quarterEnd).Days
$pastDays = [decimal]($valuation-$quarterEnd).Days
$futureDays = $quarterDays-$pastDays
$past = $pastDays/$quarterDays
$stubSales = $salesGuide-$drugNineTotal-$deviceNineTotal
$q4Device = $stubSales-$q4Drug
$drugQ4Margin = $q4GrossDrug-$q4SellDrug-$q4RDD
$deviceQ4Margin = $q4GrossDevice-$q4SellDevice-$q4RDDevice
$fullStubEBIT = $q4Drug*$drugQ4Margin+$q4Device*$deviceQ4Margin-$stubSales*$q4Corp-$q4Cost
$q4GrossInterest = $bankDebt*$q4DebtRate*$quarterDays/[decimal]365
$cutoffSbc = $stubSales*$sbcRate*$past
$cutoffCashInterest = ($q4GrossInterest-($netInterestGuidanceMid-$nineMonthNetInterest))*(1-$q4Tax)*$past
$cutoffCash = (($fullStubEBIT-$q4GrossInterest)*(1-$q4Tax)+$q4PpeDep+$q4Amort-$q4Capex-$q4WC-$q4License)*$past

$nineProducts[4] = $drugNineTotal-(Sum-Decimal $nineProducts[0..3])
$nineProducts[6] = $deviceNineTotal-$nineProducts[5]-$nineProducts[7]
$fourthProducts[4] = $q4Drug-(Sum-Decimal $fourthProducts[0..3])
$fourthProducts[6] = $q4Device-$fourthProducts[5]-$fourthProducts[7]

function Get-ReviewRevenue([string]$id) {
    $pharma = $displacedGrowth
    $ep = $epLost
    if ($id -in @('A','B')) { $pharma = $renewalGrowth }
    if ($id -in @('A','C')) { $ep = $epRetained }
    $growth = @($pharma[0],$pharma[1],$stelara,$pharma[2],$pharma[3],$ep,$otherDevices,$orthopaedics)
    $normalWeekSales = [decimal[]]@(foreach ($product in 0..7) { ($nineProducts[$product]+$fourthProducts[$product])/[decimal]53 })
    $weekly = @{}
    foreach ($year in 2027..2036) {
        foreach ($product in 0..7) { $normalWeekSales[$product] *= 1+$growth[$product][$year-2027] }
        $weekly[$year] = $normalWeekSales.Clone()
    }
    foreach ($n in 1..10) {
        $start=$valuation.AddYears($n-1)
        $end=$valuation.AddYears($n)
        $stub = (Measure-Overlap $start $end $quarterEnd $closing)/$quarterDays
        $drug=$q4Drug*$stub
        $division=$q4Device*$stub
        $orth=$fourthProducts[7]*$stub
        $dePuy=[decimal]0
        $dePuyRunRate=[decimal]0
        $firefly=[decimal]0
        $span=$stub*$quarterDays
        foreach ($year in 2027..2036) {
            $from=Get-FiscalEnd ($year-1)
            $to=Get-FiscalEnd $year
            $days=Measure-Overlap $start $end $from $to
            if ($days -eq 0) { continue }
            $span += $days
            $rates=$weekly[$year]
            $preSpin=Measure-Overlap $start $end $from ([datetime]([math]::Min($spin.Ticks,$to.Ticks)))
            $pharmaRate=Sum-Decimal $rates[0..4]
            $orth += $rates[7]*$preSpin/7
            $drug += $pharmaRate*$days/7
            $division += (($rates[5]+$rates[6])*$days+$rates[7]*$preSpin)/7
            $dePuy += $rates[7]*($days-$preSpin)/7
            $dePuyRunRate=$rates[7]*52
            if ($year -eq 2027) { $firefly=$firefly27AfterTaxEPS*$shares*$days/($to-$from).Days }
        }
        Assert-Decimal $span ([decimal]($end-$start).Days) "Period coverage $id $n" $probabilityTolerance
        [pscustomobject]@{Drug=$drug; Device=$division; OrthAtParent=$orth; Spin=$dePuy;
            SpinRunRate=$dePuyRunRate; Stub=$stub; Firefly=$firefly; End=$end}
    }
}

function Get-ReviewedValue([string]$id,$revenue,[int]$revision,[decimal]$discountRate,[string]$mode) {
    $s=$phases[$id]
    $dCost=$drugLostCosts
    $mCost=$deviceLostCosts
    if ($id -in @('A','B')) { $dCost=$drugRenewalCosts }
    if ($id -in @('A','C')) { $mCost=$deviceRetainCosts }
    $extra=[decimal]0
    if ($revision -ge 3) { $extra=$quotedEquities }
    $septExcess=$cashFiled+$currentSecurities-$regCash+$extra
    $capital=$bookEquity+$bankDebt-$septExcess+$totalLegacy
    $borrowing=$bankDebt/$capital
    if ($mode -eq 'ZeroBorrow') { $borrowing=[decimal]0 }
    $excess=$septExcess+$cutoffCash-$repurchases-$basic*$dividend
    if ($revision -ge 2) { $excess+=$cutoffSbc+$cutoffCashInterest }
    $wc=$grossWorkingAssets+$regCash-($currentLiabs-[decimal]'8.852'-$currentLegacy)+$past*$q4WC
    $pp=$fixedAssets+($q4Capex-$q4PpeDep)*$past
    $intangible=$paidIntangibles+($q4License-$q4Amort)*$past
    $otherOperating=$deferredTaxAssets+$otherAssets-$extra-($bookTotalAssets-$bookEquity-$currentLiabs-[decimal]'35.799'-($totalLegacy-$currentLegacy))
    $debt=$bankDebt
    $opEquity=$wc+$pp+$intangible+$otherOperating-$debt
    $dePuyDebt=$sepDebt
    $dePuyWC=$sepAssets[0]
    $discountFactor=[decimal]1
    $presentCash=[decimal]0
    $pvClaims=[decimal]0
    $pvSpin=[decimal]0
    $periods=@(foreach ($i in 0..9) {
        $row=$revenue[$i]
        $q=$row.Stub
        $sales=$row.Drug+$row.Device
        $stubEBIT=$q*$fullStubEBIT
        if ($revision -eq 0) { $stubEBIT+=$q*$stubSales*($q4Corp-$corp[$i]) }
        $mainSales=$sales-$q*$stubSales
        $ebit=($row.Drug-$q*$q4Drug)*($dCost[0][$i]-$dCost[1][$i]-$dCost[2][$i])+
            ($row.Device-$q*$q4Device)*($mCost[0][$i]-$mCost[1][$i]-$mCost[2][$i])-
            $corp[$i]*$mainSales-$separationCosts[$i]+$stubEBIT
        $capex=$mainSales*(Get-Anchor $s.capex $i)+$q*$q4Capex
        $depreciation=$mainSales*$ppeFraction+$q*$q4PpeDep
        $da=$mainSales*(Get-Anchor $s.da $i)+$q*($q4PpeDep+$q4Amort)
        $external=$mainSales*(Get-Anchor $s.external $i)+$q*$q4License
        $wcRatio=Get-Anchor $s.wc $i
        $transferred=[decimal[]]@(0,0,0,0)
        $transferLoan=[decimal]0
        $spinYearFraction=[decimal]1
        $coupon=$s.debt[0]+($s.debt[1]-$s.debt[0])*$i/[decimal]9
        $interest=$debt*$coupon*(1-$q*$quarterDays/[decimal]365)+$q*$q4GrossInterest
        if ($i -eq 0) {
            $transferred=$sepAssets
            $transferLoan=$sepDebt
            $spinYearFraction=[decimal]($row.End-$spin).Days/[decimal]365
            $interest-=$sepDebt*$coupon*$spinYearFraction
            $dealInvestment=$sailExact+$ollin
            if ($revision -lt 4) { $dealInvestment=$sailBefore+$ollin+$beforeFireflyResidual }
            $external+=$dealInvestment
        }
        if ($revision -ge 4) { $ebit-=$row.Firefly/(1-$taxes[$i]) }
        if ($i -eq 2) { $freeze=[decimal[]]@(($ebit/$sales),($capex/$sales),($depreciation/$sales),($da/$sales),$wcRatio) }
        if ($mode -eq 'Freeze' -and $i -gt 2) {
            $ebit=$sales*$freeze[0]
            $capex=$sales*$freeze[1]
            $depreciation=$sales*$freeze[2]
            $da=$sales*$freeze[3]
            $wcRatio=$freeze[4]
        }
        $ni=($ebit-$interest)*(1-$taxes[$i])
        if ($revision -gt 0) { $ni+=($stubEBIT-$q*$q4GrossInterest)*($taxes[$i]-$q4Tax) }
        $wcClose=($sales-$row.OrthAtParent)*$wcRatio
        $investment=$capex-$da+$wcClose-$wc+$transferred[0]+$external
        $newDebt=$investment*$borrowing
        $ownerCash=$ni-$investment+$newDebt
        $debt+=$newDebt-$transferLoan
        $opEquity+=$ni-$ownerCash-(Sum-Decimal $transferred)+$transferLoan
        $wc=$wcClose
        $pp+=$capex-$depreciation-$transferred[1]
        $intangible+=$external-$da+$depreciation-$transferred[2]
        $otherOperating-=$transferred[3]
        Assert-Decimal ($wc+$pp+$intangible+$otherOperating) ($debt+$opEquity) "Balance $id/$i/$revision/$mode" $probabilityTolerance
        $nextDePuyWC=$row.SpinRunRate*$spinWCfraction
        $dePuyInvest=$row.Spin*($spinCapex-$spinDA+$spinExternal)+$nextDePuyWC-$dePuyWC
        $dePuyCash=($row.Spin*$spinMargin-$dePuyDebt*$spinCoupon*$spinYearFraction)*(1-$spinTax)-$dePuyInvest*(1-$borrowing)
        $dePuyDebt+=$dePuyInvest*$borrowing
        $dePuyWC=$nextDePuyWC
        $discountFactor*=([decimal]1/(1+$discountRate))
        $presentCash+=$ownerCash*$discountFactor
        $pvClaims+=$claims[$i]*$discountFactor
        $pvSpin+=$dePuyCash*$discountFactor
        [pscustomobject]@{Sales=$sales; EBIT=$ebit; NI=$ni; OwnerCash=$ownerCash; End=$row.End; DF=$discountFactor}
    })
    $return=$s.target
    if ($revision -ge 5 -and $id -eq 'A') { $return=$phases.C.target }
    if ($return -eq 0) { $return=$discountRate }
    $lastEbit=$periods[-1].EBIT*(1+$s.g)
    $nopat=$lastEbit*(1-$taxes[-1])
    $p11Invest=$nopat*$s.g/$return
    $p11Cash=$nopat-$debt*$s.debt[1]*(1-$taxes[-1])-$p11Invest*(1-$borrowing)
    $terminal=$p11Cash/($discountRate-$s.g)
    $p11SpinNopat=$revenue[-1].Spin*(1+$spinG)*$spinMargin*(1-$spinTax)
    $p11SpinCash=$p11SpinNopat-$dePuyDebt*$spinCoupon*(1-$spinTax)-($p11SpinNopat*$spinG/$discountRate)*(1-$borrowing)
    $pvSpin+=$discountFactor*$p11SpinCash/($discountRate-$spinG)
    $rawValue=($presentCash+$terminal*$discountFactor+$excess+$pvSpin-$pvClaims)/$shares
    [pscustomobject]@{Raw=$rawValue; Value=[math]::Max([decimal]0,$rawValue); Capital=$capital;
        L=$borrowing; Excess=$excess; PVExplicit=$presentCash; Nopat11=$nopat; Invest11=$p11Invest;
        Terminal=$terminal; PVTerminal=$terminal*$discountFactor; Claims=$pvClaims; Spin=$pvSpin; Rows=$periods}
}

$refTable=Get-Outcomes '04-refute.md'
$compareTable=Get-Outcomes '05-compare.md'
$originalTable=Get-Outcomes '03-model.md'
$stages=@(foreach ($i in 0..5) { [ordered]@{E=$recovery} })
$results=[ordered]@{}
foreach ($id in $phases.Keys) {
    $driverRevenue=@(Get-ReviewRevenue $id)
    foreach ($i in 0..5) { $stages[$i][$id]=(Get-ReviewedValue $id $driverRevenue $i $r 'Base').Value }
    $final=Get-ReviewedValue $id $driverRevenue 5 $r 'Base'
    $low=Get-ReviewedValue $id $driverRevenue 5 ($r-[decimal]'.01') 'Base'
    $high=Get-ReviewedValue $id $driverRevenue 5 ($r+[decimal]'.01') 'Base'
    $zero=Get-ReviewedValue $id $driverRevenue 5 $r 'ZeroBorrow'
    $frozen=Get-ReviewedValue $id $driverRevenue 5 $r 'Freeze'
    $results[$id]=[pscustomobject]@{Value=$final.Value;Capital=$final.Capital;L=$final.L;Excess=$final.Excess;
        P1Revenue=$final.Rows[0].Sales;P1OwnerCash=$final.Rows[0].OwnerCash;NOPAT11=$final.Nopat11;Investment11=$final.Invest11;
        PVExplicit=$final.PVExplicit;Terminal=$final.Terminal;PVTerminal=$final.PVTerminal;PVSpin=$final.Spin;PVClaims=$final.Claims;
        EOY=@($final.Rows[0].End,$final.Rows[-1].End);DF10=$final.Rows[-1].DF;
        Sensitivities=@($low.Value,$high.Value,$zero.Value,$frozen.Value)}
}
Test-Sensitivities '04-refute.md' $results
Test-Sensitivities '05-compare.md' $results

$changeRows=@{}
foreach ($line in (Get-Content (Join-Path $sourceFolder '04-refute.md') -Encoding UTF8)) {
    if ($line -match '^\| R([1-5]) \| ([A-D]) \| ([\d.]+) \D+ ([\d.]+) \| \$([\d.]+) \D+ \$([\d.]+) \|$') {
        $rev=[int]$Matches[1]
        $id=$Matches[2]
        $changeRows["$rev$id"]=$true
        Assert-Decimal ([decimal]$Matches[3]) $prob[$id] 'Before probability'
        Assert-Decimal ([decimal]$Matches[4]) $prob[$id] 'After probability'
        Assert-Decimal ([decimal]$Matches[5]) ([decimal]::Round($stages[$rev-1][$id],2,$rounding)) "Before value R$rev $id"
        Assert-Decimal ([decimal]$Matches[6]) ([decimal]::Round($stages[$rev][$id],2,$rounding)) "After value R$rev $id"
    }
}

$effects=@(foreach ($i in 1..5) {
    $change=[decimal]0
    foreach ($id in $names.Keys) {
        $delta=$stages[$i][$id]-$stages[$i-1][$id]
        if ([math]::Abs($delta) -gt $probabilityTolerance -and !$changeRows.ContainsKey("$i$id")) { throw "Missing change-log row R$i $id" }
        $change+=$prob[$id]*$delta
    }
    Assert-Decimal ([decimal]::Round($change,4,$rounding)) $reportedFindingEffects[$i-1] "Published effect R$i"
    $change
})

Assert-Decimal (Sum-Decimal $prob.Values) 1 'Outcome probabilities' $probabilityTolerance
$publishedTotal=[decimal]0
$fullTotal=[decimal]0
$outcomes=@(foreach ($id in $names.Keys) {
    if ($prob[$id] -lt [decimal]'.01' -or ($prob[$id] -lt [decimal]'.10' -and $prob[$id]%[decimal]'.01' -ne 0) -or
        ($prob[$id] -ge [decimal]'.10' -and $prob[$id]%[decimal]'.05' -ne 0)) { throw "Probability increment $id" }
    $value=[decimal]::Round($stages[5][$id],2,$rounding)
    foreach ($table in @($refTable,$compareTable)) {
        if ($table[$id].Name -cne $names[$id]) { throw "Outcome name $id" }
        Assert-Decimal $table[$id].Probability $prob[$id] "Published probability $id"
        Assert-Decimal $table[$id].Value $value "Published corrected value $id"
    }
    Assert-Decimal $originalTable[$id].Value ([decimal]::Round($stages[0][$id],2,$rounding)) "Original value $id"
    $publishedTotal+=$prob[$id]*$value
    $fullTotal+=$prob[$id]*$stages[5][$id]
    [pscustomobject]@{name=$names[$id];probability=$prob[$id];fair_value=$value}
})
$publishValue=[decimal]::Round($publishedTotal,2,$rounding)
Assert-Decimal ([decimal]::Round($fullTotal,2,$rounding)) $publishValue 'Value from printed outcomes'

$outcomeJson=ConvertTo-Json -InputObject $outcomes -Depth 2
$parsed=$outcomeJson | ConvertFrom-Json
if ($parsed -isnot [array]) { throw 'Expected an unwrapped JSON array' }
Assert-Decimal $parsed.Count $outcomes.Count 'JSON count'
foreach ($i in 0..($parsed.Count-1)) {
    if ((@($parsed[$i].PSObject.Properties.Name) -join ',') -cne 'name,probability,fair_value' -or
        $parsed[$i].name -cne $outcomes[$i].name) { throw "JSON fields at $i" }
    Assert-Decimal ([decimal]$parsed[$i].probability) $outcomes[$i].probability "JSON probability $i"
    Assert-Decimal ([decimal]$parsed[$i].fair_value) $outcomes[$i].fair_value "JSON value $i"
}

$trailing=[ordered]@{}
foreach ($key in @('Sales','ProductCost','Selling','RD','Impairments','Restructuring','Pretax','NIContinued','DA','Capex','SBC','ARuse','InvUse','PayableSource','Acquisitions','PurchasedRDCash','OtherInvestment')) {
    $v=$reported[$key]
    $trailing[$key]=$v[0]+$v[3]-$v[4]
}
$trailing['OperatingIncome']=$trailing.Sales-$trailing.ProductCost-$trailing.Selling-$trailing.RD-$trailing.Impairments-$trailing.Restructuring
$trailing['CoreWorkingCapitalUse']=$trailing.ARuse+$trailing.InvUse-$trailing.PayableSource
[pscustomobject]@{Rate=$r;Shares=$shares;QuarterDays=$quarterDays;CutoffDays=$pastDays;StubDays=$futureDays;
    FY27DaysInP1=($valuation.AddYears(1)-$closing).Days;CutoffSbc=$cutoffSbc;CutoffInterest=$cutoffCashInterest;
    TrailingUSDMillions=$trailing;Stages=$stages;WeightedEffects=$effects;OutcomeChecks=$results;
    WeightedFromPrinted=$publishedTotal;WeightedFull=$fullTotal;WeightedToCent=$publishValue} | ConvertTo-Json -Depth 6
$outcomeJson
