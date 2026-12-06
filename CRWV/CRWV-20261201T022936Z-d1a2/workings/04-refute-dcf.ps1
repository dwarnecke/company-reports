param([switch]$Detail)
$ErrorActionPreference = 'Stop'

# Raw sourced USD billions and Model's expressly stated policies.
$inputs = [ordered]@{
    Treasury=.0493; ERP=.0462; SharesA=.465847732; SharesB=.090277992; Options=.023; RSUs=.030
    Warrants=.004; MinimumCash=1.5; CashAtSep=4.122; Marketable=.062; Restricted=2.282
    GrossNotes47=47.505; BookNotes=46.873; FinanceLease=.649; GAAPEquity=4.025
    OpeningPPE=56.778; OpeningIntangible=.233; Goodwill=1.101; OtherAssets=2.764
    OperatingROU=18.922; OperatingLease=18.697; AR=4.280; Prepaids=.937; AP=2.928
    Accrued=5.641; Deferred=10.002; DeferredLastFY=8.185; CurrentOther=2.015; CurrentCustomerLiabilities=1.915; OtherLong=.319
    DeferredTax=.332; Strategic=.356; StrategicVIE=.098; Land=.133; IndefiniteIntangible=.030; CIP=9.339
    NineMonthAccretion=.204; FedTax=.21; StateTax=.03; CashFloor=.0015
    NOL=4.3; Credits=.0315; ReinvestCap=.85; MinimumReserveRate=.025; LegacyNOLUsability=.50
}
$filed = [ordered]@{
    FY25=@(5131,-46,-1167,2454,10309,630,108,3058,1229,-2749,-784,253,4174,-262)
    FY24=@(1915,324,-863,863,8702,31,0,2749,361,-280,-514,511,2049,-88)
    FY23=@(229,-14,-594,103,2943,15,0,1833,28,-162,-139,27,1986,-9)
    YTD26=@(8314,14,-2075,4429,23558,478,0,5638,2022,-1134,-1053,613,3492,-295)
    YTD25=@(3559,44,-715,1633,6249,473,56,1499,841,-1253,-516,333,1402,-181)
}
$capexManagement = [decimal[]]@(8.2,6.8,9.4,14.5)
$starter = @{ FY2026Sales=13.15; ExitARR=20.5; FYAdjustedEBIT=1.325; YTDAdjustedEBIT=.528
    Q4SBC=.165; Q4Amort=.011; Q4Transactions=.001; Q4Interest=1.10; FYCapex=38
    CIPIncrement=.5; Q4Site=.30; Q4Eng=.075; Q4Selling=.0175; Q4General=.04 }
$bridge = @{ GrossReceivablesPrepaids=.7; Trade=.35; CustomerAdvance=1.8; AddOther=.18; NetDebt=2.8 }
$legacyWeights = [decimal[]]@(.13,.16,.17,.17,.15,.13,.06,.02,.01,0)
$assetWeights = [decimal[]]@(.70,.20,.10)
$depreciationLives = [int[]]@(6,10,4)
$leaseBase = [decimal[]]@(24,31,36,39,41,42,43,44,45,46)
$leaseMultiple = @{ W1=1.10; W2=1.00; W3=.90; W4=.75 }
$otherCurrentRates = [decimal[]]@(.060,.040,.025,.015,.010,.008,.006,.005,.005,.005)
$originalCents = @{ W1=[decimal]218.74; W2=[decimal]11.66; W3=[decimal]-111.28; W4=[decimal]-120.67; W5=[decimal]-36.66 }
$originalSensitivityCents = @{
    W1=[decimal[]]@(287.18,169.88,146.25,100.23)
    W2=[decimal[]]@(28.10,0.06,-24.80,40.13)
    W3=[decimal[]]@(-112.95,-109.17,-119.53,-161.98)
    W4=[decimal[]]@(-122.45,-118.47,-125.02,-205.62)
}
$prob = [ordered]@{ W1=[decimal]0.10; W2=[decimal]0.40; W3=[decimal]0.25; W4=[decimal]0.10; W5=[decimal]0.15 }
$step = [decimal]0.01
$distressHaircuts = [decimal[]]@(.65,.35,.82,.10,.30,.35,.50,.25,.04)
$adobe = @{ EBIT=8.706; FY25Debt=6.210; FY25Equity=11.623; FY24Debt=5.628; FY24Equity=14.105 }
$leaseRejection = [decimal]2.5
$preFade = 5
$modelFile = Join-Path $PSScriptRoot '03-model-dcf.ps1'

# Read the raw assumption table as data. This does not execute the Model script.
$tokens = $null
$parseErrors = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile($modelFile,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Model driver table could not be parsed.' }
$driverStatement = $tree.EndBlock.Statements | Where-Object {
    $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and $_.Left.Extent.Text -eq '$paths'
}
$drivers = $driverStatement.Right.Expression.Child.SafeGetValue()

function Max-D([decimal]$One, [decimal]$Two) {
    if ($One -ge $Two) { return $One }
    return $Two
}
function Min-D([decimal]$One, [decimal]$Two) {
    if ($One -le $Two) { return $One }
    return $Two
}
function Assert-Near([decimal]$A, [decimal]$B, [string]$Label) {
    if ((Max-D ($A-$B) ($B-$A)) -gt [decimal]0.00000001) { throw "$Label : $A vs $B" }
}
function Print-Row($cells) {
    $formatted = foreach ($cell in $cells) {
        if ($cell -is [decimal]) { '{0:F4}' -f $cell } else { [string]$cell }
    }
    ' | ' + ($formatted -join ' | ') + ' |'
}

$discountCheck = [decimal]1
foreach ($n in 1,2) { $discountCheck *= 1 + [decimal]0.10 }
Assert-Near (121/$discountCheck) 100 'Known decimal discount'
$r = [decimal]$inputs.Treasury + [decimal]$inputs.ERP
$taxRate = [decimal]$inputs.FedTax + [decimal]$inputs.StateTax
$shareCount = [decimal]$inputs.SharesA + [decimal]$inputs.SharesB + [decimal]$inputs.Options +
    [decimal]$inputs.RSUs + [decimal]$inputs.Warrants
$netInvestments = [decimal]$inputs.Strategic - [decimal]$inputs.StrategicVIE
$sepCash = [decimal]$inputs.CashAtSep + [decimal]$inputs.Marketable
$minimum = [decimal]$inputs.MinimumCash
$bookFinancing = [decimal]$inputs.BookNotes + [decimal]$inputs.FinanceLease
$investedCapital = $bookFinancing + [decimal]$inputs.GAAPEquity - ($sepCash - $minimum + $netInvestments)
$L = $bookFinancing / $investedCapital
$leaseSpread = [decimal]$inputs.OperatingROU - [decimal]$inputs.OperatingLease
$tradeAtSep = [decimal]$inputs.AP + [decimal]$inputs.Accrued
$sepWC = $minimum + [decimal]$inputs.AR + [decimal]$inputs.Prepaids - (
    $tradeAtSep + [decimal]$inputs.Deferred + [decimal]$inputs.CurrentOther)
$sepOther = [decimal]$inputs.OtherAssets + [decimal]$inputs.Goodwill -
    ($netInvestments + [decimal]$inputs.OtherLong + [decimal]$inputs.DeferredTax)
$openingGrossPlant = [decimal]$inputs.OpeningPPE + [decimal]$inputs.OpeningIntangible
Assert-Near ($sepWC+$sepOther+$openingGrossPlant+[decimal]$inputs.Restricted+$leaseSpread) $investedCapital 'September IC'

$ttm = [decimal[]]@(for ($k=0; $k -lt $filed.FY25.Count; $k++) {
    [decimal]$filed.YTD26[$k] - ([decimal]$filed.YTD25[$k] - [decimal]$filed.FY25[$k])
})
$ttmWc = -($ttm[9]+$ttm[10]+$ttm[11]+$ttm[12])
$ttmYears = [ordered]@{ TTM=$ttm; FY25=$filed.FY25; FY24=$filed.FY24; FY23=$filed.FY23 }
'Decimal discount check passed. USD billions except historical statements in USD millions and per-share amounts.'
foreach ($entry in $ttmYears.GetEnumerator()) {
    $x=$entry.Value
    $otherWc = [decimal]0
    if ($entry.Key -eq 'FY23') { $otherWc = [decimal]-1 }
    $wc = -([decimal]$x[9]+[decimal]$x[10]+[decimal]$x[11]+[decimal]$x[12]+$otherWc)
    Print-Row @('History', $entry.Key, $x[0],$x[1],$x[2],$x[3],$x[4],$wc,$x[5],$x[6],$x[7],([decimal]$x[7]-[decimal]$x[4]),$x[8])
}
Assert-Near ($capexManagement[0]+$capexManagement[1]+$capexManagement[2]+$capexManagement[3]) 38.9 'Trailing management capex'
Assert-Near ([decimal]$prob.W1+$prob.W2+$prob.W3+$prob.W4+$prob.W5) 1 'Probability'

$quarterSales = [decimal]$starter.FY2026Sales - [decimal]$filed.YTD26[0]/1000
$decemberSales = [decimal]$starter.ExitARR/12
$quarterEbit = [decimal]$starter.FYAdjustedEBIT - [decimal]$starter.YTDAdjustedEBIT -
    ([decimal]$starter.Q4SBC + [decimal]$starter.Q4Amort + [decimal]$starter.Q4Transactions)
$q4CashCostRate = [decimal]$starter.Q4Site + [decimal]$starter.Q4Eng + [decimal]$starter.Q4Selling + [decimal]$starter.Q4General
$q4DARate = 1 - $q4CashCostRate - (($quarterEbit+[decimal]$starter.Q4SBC)/$quarterSales)
$decemberNonSite = $decemberSales * ($q4CashCostRate - [decimal]$starter.Q4Site + [decimal]$starter.Q4SBC/$quarterSales)
$decCustomCapex = ([decimal]$starter.FYCapex + [decimal]$starter.CIPIncrement -
    ($capexManagement[1]+$capexManagement[2]+$capexManagement[3]))/3
$octNovSales = $quarterSales-$decemberSales
$octNovDA = $octNovSales*$q4DARate
$octNovNI = $octNovSales*($quarterEbit/$quarterSales-[decimal]$inputs.CashFloor) - [decimal]$starter.Q4Interest*2/3
$octNovWC = [decimal]$bridge.GrossReceivablesPrepaids - [decimal]$bridge.Trade - [decimal]$bridge.CustomerAdvance
$octNovCF = $octNovNI + $octNovDA - 2*$decCustomCapex - $octNovWC - [decimal]$bridge.AddOther + [decimal]$bridge.NetDebt
$openingCash = $sepCash + $octNovCF
$excessAssets = $openingCash - $minimum + $netInvestments*$distressHaircuts[6]
$opening = @{
    Fixed=$openingGrossPlant + 2*$decCustomCapex-$octNovDA
    WC=$sepWC+$octNovWC
    Other=$sepOther + [decimal]$bridge.AddOther
    Debt=[decimal]$inputs.GrossNotes47+[decimal]$inputs.FinanceLease+[decimal]$bridge.NetDebt
    Deposits=[decimal]$inputs.Deferred+[decimal]$bridge.CustomerAdvance
}
$opening.Equity = $opening.Fixed+$opening.WC+$opening.Other+[decimal]$inputs.Restricted+$leaseSpread-$opening.Debt
Assert-Near $opening.Equity ($investedCapital - ([decimal]$inputs.GrossNotes47+[decimal]$inputs.FinanceLease)+$octNovNI-$octNovCF) 'Opening equity roll'
$observedAdvanceAccretion = [decimal]$inputs.NineMonthAccretion /
    ([decimal]0.75 * ([decimal]$inputs.DeferredLastFY+[decimal]$inputs.Deferred)/2)
Print-Row @('Audit constants', $r,$L,$shareCount,$excessAssets,$quarterSales,$decemberSales,$quarterEbit,$octNovCF,$opening.Debt,$observedAdvanceAccretion)
$peerBookCapital=([decimal]$adobe.FY25Debt+[decimal]$adobe.FY25Equity+
    [decimal]$adobe.FY24Debt+[decimal]$adobe.FY24Equity)/2
Print-Row @('Adobe benchmark ROIC', ([decimal]$adobe.EBIT*(1-$taxRate)/$peerBookCapital))

$depByAge = [decimal[]]@(for ($age=0;$age -le 10;$age++) {
    $expense = [decimal]0
    for ($asset=0;$asset -lt $assetWeights.Count;$asset++) {
        $life = $depreciationLives[$asset]
        if ($age -le $life) {
            $weight = [decimal]1
            if ($age -eq 0 -or $age -eq $life) { $weight=[decimal]0.5 }
            $expense += $weight*$assetWeights[$asset]/$life
        }
    }
    $expense
})

function Rebuild-Outcome($id, [decimal]$rate, [string]$variant, [hashtable]$correction) {
    $d = $drivers[$id]
    $g = [decimal]$d.G
    $return = $rate
    if ($id -eq 'W1' -and -not $correction.Moat) { $return = [decimal]0.13 }
    $legacyBase = $opening.Fixed
    if ($correction.Land) { $legacyBase -= [decimal]$inputs.Land+[decimal]$inputs.IndefiniteIntangible }
    $advanceRate = [decimal]0
    if ($correction.Advances) { $advanceRate = $observedAdvanceAccretion }
    $prev = $opening
    $balance = [decimal]$inputs.NOL
    $remainingCredits = [decimal]$inputs.Credits
    $deductionCarry = [decimal]0
    $denominator = [decimal]1
    $explicitPV = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $reinvestRate = $g*(1-$taxRate)/$return
    for ($n=1;$n -le 10;$n++) {
        $i=$n-1
        $compute=[decimal]$d.GW[$i]*[decimal]$d.Price[$i]
        $software=[decimal]$d.Workflow[$i]
        $sales=$compute+$software
        $site=$compute*[decimal]$d.Site[$i]+$software*[decimal]0.16
        $overhead=$sales*([decimal]$d.Eng[$i]+[decimal]$d.Sales[$i]+[decimal]$d.General[$i]+[decimal]$d.Sbc[$i])
        $capex=[decimal]$d.Capex[$i]
        $other=$sales*[decimal]$d.Other[$i]
        if ($n -eq 1) {
            $fraction=[decimal]11/12
            $compute=$compute*$fraction+$decemberSales
            $software *= $fraction
            $sales=$compute+$software
            $site=$site*$fraction+$decemberSales*[decimal]$starter.Q4Site
            $overhead=$overhead*$fraction+$decemberNonSite
            $capex=$capex*$fraction+$decCustomCapex
            $other=$other*$fraction+[decimal]0.09
        }
        $deposits=$sales*[decimal]$d.Deposits[$i]
        $reserve=Max-D $minimum ($sales*[decimal]$inputs.MinimumReserveRate)
        $wc=$reserve+$sales*([decimal]$d.AR[$i]-[decimal]$d.Trade[$i]-$otherCurrentRates[$i])-$deposits
        $daOnPrevious=$legacyBase*$legacyWeights[$i]
        for ($j=0;$j -lt $i;$j++) { $daOnPrevious += $rows[$j].Capex*$depByAge[$i-$j] }
        $ebitda=$sales-$site-$overhead
        if ($variant -eq 'Hold' -and $n -gt $preFade) {
            $anchor=$rows[$preFade-1]
            $scale=$sales/$anchor.Sales
            $wc=$anchor.WC*$scale
            $deposits=$anchor.Deposits*$scale
            $ebitda=$anchor.EBITDA*$scale
            $capex=$anchor.Capex*$scale
            $da=$anchor.DA*$scale
        } else {
            if ($n -eq 10) {
                # Solve in incremental PP&E after D&A, then back out gross capex.
                $legacyWithReplacement=$daOnPrevious/(1-$depByAge[0])
                $changeInPlant=($reinvestRate*($ebitda-$legacyWithReplacement)-($wc-$prev.WC)-$other) /
                    (1+$reinvestRate*$depByAge[0]/(1-$depByAge[0]))
                $capex=($changeInPlant+$daOnPrevious)/(1-$depByAge[0])
            }
            $da=$daOnPrevious+$capex*$depByAge[0]
        }
        $ebit=$ebitda-$da
        $changeWC=$wc-$prev.WC
        $netPlant=$capex-$da
        $netInvestment=$netPlant+$changeWC+$other
        $incremental=$L*$netInvestment
        if ($incremental -gt 0) {
            $maxLenderAmount=Max-D 0 ($netPlant*[decimal]$inputs.ReinvestCap*[decimal]$d.Eligible)
            if ($n -eq 1) { $maxLenderAmount=Min-D $maxLenderAmount ([decimal]$d.FirstCredit) }
            if ($variant -eq 'NoDebt') { $maxLenderAmount=[decimal]0 }
            $incremental=Min-D $incremental $maxLenderAmount
        }
        $netDebtFlow=Max-D ($incremental-[decimal]$d.Retirement[$i]) (-$prev.Debt)
        $cashInterest=$prev.Debt*[decimal]$d.Rate[$i]
        $advanceAccretion=$advanceRate*($deposits+$prev.Deposits)/2
        $deductible=Min-D ($cashInterest+$deductionCarry) ([decimal]0.30*(Max-D 0 $ebitda))
        $deductionCarry += $cashInterest-$deductible
        $taxable=$ebit-$deductible
        $used=Min-D $balance ([decimal]0.80*(Max-D 0 $taxable))
        $balance=$balance-$used+[decimal]$inputs.LegacyNOLUsability*(Max-D 0 (-$taxable))
        $federalCharge=[decimal]$inputs.FedTax*(Max-D 0 ($taxable-$used))
        $creditUsed=Min-D $remainingCredits $federalCharge
        $remainingCredits -= $creditUsed
        $cashTax=Max-D ($sales*[decimal]$inputs.CashFloor) (
            $federalCharge-$creditUsed+[decimal]$inputs.StateTax*(Max-D 0 ($ebit-$cashInterest)))
        $income=$ebit-$cashInterest-$advanceAccretion-$cashTax
        $owner=$income+$da-$capex-$changeWC-$other+$netDebtFlow
        $denominator *= 1+$rate
        $explicitPV += $owner/$denominator
        $fixed=$prev.Fixed+$netPlant
        $bookOther=$prev.Other+$other
        $closeDebt=$prev.Debt+$netDebtFlow
        $closeEquity=$prev.Equity+$income-$owner
        $lease=$leaseBase[$i]*[decimal]$leaseMultiple[$id]
        $rou=$lease+$leaseSpread
        Assert-Near ($fixed+$wc+$bookOther+[decimal]$inputs.Restricted+$rou) ($lease+$closeDebt+$closeEquity) "$id / $variant period $n balance"
        $row=[pscustomobject]@{
            Period=$n; End=([datetime]'2026-11-30').AddYears($n); Sales=$sales; EBITDA=$ebitda; EBIT=$ebit; DA=$da
            Income=$income; Capex=$capex; WC=$wc; Deposits=$deposits; Other=$bookOther; NetInvestment=$netInvestment
            Debt=$closeDebt; Equity=$closeEquity; Fixed=$fixed; Owner=$owner; Discount=$denominator; Accretion=$advanceAccretion
            NetDebtFlow=$netDebtFlow; ChangeWC=$changeWC; Interest=$cashInterest; Tax=$cashTax
        }
        $rows.Add($row)
        $prev=$row
    }
    $nextSales=$prev.Sales*(1+$g)
    $nextEbit=$prev.EBIT*(1+$g)
    $nopat=$nextEbit*(1-$taxRate)
    $nextImputed=$advanceRate*$prev.Deposits*(1+$g/2)
    $nextInterest=$prev.Debt*[decimal]$d.Rate[9]
    $nextTax=Max-D ($nextSales*[decimal]$inputs.CashFloor) ($taxRate*(Max-D 0 ($nextEbit-$nextInterest)))
    $nextIncome=$nextEbit-$nextInterest-$nextTax-$nextImputed
    $nextNI=$g/$return*$nopat
    if ($variant -eq 'Hold' -and -not $correction.Hold) {
        $nextNI=($prev.Capex-$prev.DA+$prev.Other-$rows[8].Other)*(1+$g)+$g*$prev.WC
    } else {
        Assert-Near $nextNI ($reinvestRate*$nextEbit) "$id / $variant P11 net investment"
    }
    $nextBorrow=$L*$nextNI
    if ($variant -eq 'NoDebt') { $nextBorrow=Min-D 0 $nextBorrow }
    $nextOwner=$nextIncome+$nextBorrow-$nextNI
    $tv=$nextOwner/($rate-$g)
    $tvPV=$tv/$denominator
    $raw=($explicitPV+$tvPV+$excessAssets)/$shareCount
    $debtStockGap=$nextBorrow/$g-$prev.Debt
    # Diagnostic only. Exact PV of incremental interest when debt stock follows prescribed net draws.
    $pvCatchUp=$debtStockGap*[decimal]$d.Rate[9]*(1-$taxRate)*(1/($rate-$g)-1/$rate)/$denominator
    return [pscustomobject]@{
        Rows=$rows; Raw=$raw; Floored=(Max-D 0 $raw); PV=$explicitPV; PVTV=$tvPV; TV=$tv
        P11Owner=$nextOwner; NOPAT=$nopat; NI=$nextNI; R=$return; Rate=$rate; AdvanceP11=$nextImputed
        BorrowP11=$nextBorrow; TerminalDebtGap=$debtStockGap; CatchUp=(($pvCatchUp)/$shareCount)
    }
}

function Rebuild-Workout {
    $ppe=( [decimal]$inputs.OpeningPPE-[decimal]$inputs.CIP)*$distressHaircuts[0]
    $work=( [decimal]$inputs.CIP+2*$decCustomCapex-$octNovDA)*$distressHaircuts[1]
    $current=( [decimal]$inputs.AR+[decimal]$bridge.GrossReceivablesPrepaids)*$distressHaircuts[2]+[decimal]$inputs.Prepaids*$distressHaircuts[3]
    $intangibles=[decimal]$inputs.OpeningIntangible*$distressHaircuts[4]
    $misc=( [decimal]$inputs.OtherAssets-$netInvestments+[decimal]$bridge.AddOther)*$distressHaircuts[5]
    $assetPool=$openingCash+[decimal]$inputs.Restricted+$ppe+$work+$current+$intangibles+$misc+$netInvestments*$distressHaircuts[6]
    $customerClaims=[decimal]$inputs.CurrentCustomerLiabilities+$opening.Deposits*$distressHaircuts[7]
    $otherCurrentClaims=[decimal]$inputs.CurrentOther-[decimal]$inputs.CurrentCustomerLiabilities
    $claims=$opening.Debt+$tradeAtSep+[decimal]$bridge.Trade+$customerClaims+$otherCurrentClaims+
        [decimal]$inputs.OtherLong+$leaseRejection+$assetPool*$distressHaircuts[8]
    Print-Row @('Workout',$assetPool,$claims,($assetPool-$claims),$customerClaims,$otherCurrentClaims)
    return [pscustomobject]@{ Raw=($assetPool-$claims)/$shareCount; Floored=(Max-D 0 (($assetPool-$claims)/$shareCount)) }
}

$baseFlags=@{ Moat=$false; Land=$false; Advances=$false; Hold=$false }
$moatFlags=@{ Moat=$true; Land=$false; Advances=$false; Hold=$false }
$landFlags=@{ Moat=$true; Land=$true; Advances=$false; Hold=$false }
$advanceFlags=@{ Moat=$true; Land=$true; Advances=$true; Hold=$false }
$finalFlags=@{ Moat=$true; Land=$true; Advances=$true; Hold=$true }
$stages=[ordered]@{ Original=$baseFlags; R1=$moatFlags; R2=$landFlags; Final=$finalFlags }
$workoutOutput = @(Rebuild-Workout)
$workoutOutput[0]
$workout=$workoutOutput[-1]
Assert-Near ([math]::Round($workout.Raw,2)) $originalCents.W5 'W5 reproduction'
$weighted=[ordered]@{ Original=[decimal]0; R1=[decimal]0; R2=[decimal]0; Final=[decimal]0 }
foreach ($id in 'W1','W2','W3','W4') {
    $cases=[ordered]@{}
    foreach ($stage in $stages.Keys) {
        $result=Rebuild-Outcome $id $r 'Base' $stages[$stage]
        $cases[$stage]=$result
        $weighted[$stage]+=$prob[$id]*$result.Floored
    }
    $orig=$cases.Original
    $final=$cases.Final
    Assert-Near ([math]::Round($orig.Raw,2)) $originalCents[$id] "$id reproduction"
    $lo=Rebuild-Outcome $id ($r-$step) 'Base' $finalFlags
    $hi=Rebuild-Outcome $id ($r+$step) 'Base' $finalFlags
    $nd=Rebuild-Outcome $id $r 'NoDebt' $finalFlags
    $held=Rebuild-Outcome $id $r 'Hold' $finalFlags
    $preTerminalFix=Rebuild-Outcome $id $r 'Hold' $advanceFlags
    $origHeld=Rebuild-Outcome $id $r 'Hold' $baseFlags
    $oldLow=Rebuild-Outcome $id ($r-$step) 'Base' $baseFlags
    $oldHigh=Rebuild-Outcome $id ($r+$step) 'Base' $baseFlags
    $oldNo=Rebuild-Outcome $id $r 'NoDebt' $baseFlags
    $originalStress=@($oldLow.Raw,$oldHigh.Raw,$oldNo.Raw,$origHeld.Raw)
    for ($probe=0;$probe -lt $originalStress.Count;$probe++) {
        Assert-Near ([math]::Round($originalStress[$probe],2)) $originalSensitivityCents[$id][$probe] "$id reproduction stress $probe"
    }
    $rpoWindow=$quarterSales+$final.Rows[0].Sales-$decemberSales+[decimal]10/12*$final.Rows[1].Sales
    $lateMargin=($final.Rows[9].EBIT-$final.Rows[4].EBIT)/($final.Rows[9].Sales-$final.Rows[4].Sales)
    $growthP10=$final.Rows[9].Sales/$final.Rows[8].Sales-1
    Print-Row @($id,'Raw changes',$orig.Raw,$cases.R1.Raw,$cases.R2.Raw,$final.Raw)
    Print-Row @($id,'Floored changes',$orig.Floored,$cases.R1.Floored,$cases.R2.Floored,$final.Floored)
    Print-Row @($id,'P1, RPO window, P10 growth, incremental EBIT margin P5-P10',
        $final.Rows[0].Sales,$rpoWindow,$growthP10,$lateMargin)
    Print-Row @($id,'Recompiled original P11/PV',$orig.P11Owner,$orig.NOPAT,$orig.NI,$orig.R,$orig.PV,$orig.PVTV,$orig.TV)
    Print-Row @($id,'Corrected P11/PV',$final.P11Owner,$final.NOPAT,$final.NI,$final.R,$final.PV,$final.PVTV,$final.TV,$final.AdvanceP11)
    Print-Row @($id,'Recompiled original sensitivities raw',$oldLow.Raw,$oldHigh.Raw,$oldNo.Raw,$origHeld.Raw)
    Print-Row @($id,'Corrected sensitivities floored',$lo.Floored,$hi.Floored,$nd.Floored,$held.Floored)
    Print-Row @($id,'Corrected sensitivities raw',$lo.Raw,$hi.Raw,$nd.Raw,$held.Raw)
    Print-Row @($id,'Held ratio before and after R4, raw per share',$preTerminalFix.Raw,$held.Raw)
    Print-Row @($id,'Held ratio before and after R4, terminal investment',$preTerminalFix.NI,$held.NI,$held.NOPAT)
    Print-Row @($id,'Debt mismatch diagnostic, raw price impact',$final.TerminalDebtGap,$final.CatchUp)
    if ($Detail) {
        foreach ($row in $final.Rows) {
            Print-Row @($id,$row.Period,$row.End.ToString('yyyy-MM-dd'),$row.Sales,$row.EBIT,$row.Income,$row.DA,
                $row.Capex,$row.ChangeWC,$row.NetDebtFlow,$row.Owner,$row.Discount,$row.Fixed,$row.WC,$row.Other,$row.Debt,
                $row.Equity,$row.Accretion)
        }
    }
}
Print-Row @('W5',$workout.Raw,$workout.Floored)
Print-Row @('Weighted original, post-R1, post-R2, corrected',$weighted.Original,$weighted.R1,$weighted.R2,$weighted.Final)
Print-Row @('Signed effects W1 R gate, nondepreciable assets, advance interest',
    ($weighted.R1-$weighted.Original),($weighted.R2-$weighted.R1),($weighted.Final-$weighted.R2))
