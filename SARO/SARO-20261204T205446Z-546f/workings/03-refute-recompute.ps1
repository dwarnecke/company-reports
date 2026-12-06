param([switch]$Save)
$ErrorActionPreference = 'Stop'

# Use the prior part's physical and cost driver inputs only. This script does not import
# its cash flow formulas, schedules, sensitivity results or outcome valuations.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Re-enter reported inputs independently in USD millions.
$q3 = @{
    Cash=[decimal]'191.329'; Equity=[decimal]'2801.163'; BookDebt=[decimal]'2470.833'
    Term=[decimal]'2210.625'; Revolver=[decimal]270; Lease=[decimal]'17.640'; OtherDebt=[decimal]'.968'
    Assets=[decimal]'7061.108'; Liabilities=[decimal]'4259.945'
    GrossOpCurrent=[decimal]'912.770'+[decimal]'1335.587'+[decimal]'752.715'+[decimal]'34.251'
    GrossOpCurrentLiabs=[decimal]'802.342'+[decimal]'97.470'+[decimal]'90.511'+[decimal]'375.485'
    Physical=[decimal]'604.920'; Intangibles=[decimal]'862.900'+[decimal]'386.621'
    CoverShares=[decimal]'328.231433'; IncrementalDilution=[decimal]'6.091'; LegacyIncluded=[decimal]'5.823554'
}
$actual9m = @{
    Engine=[decimal]'4220.985'; Components=[decimal]'563.014'
    EngineAdjusted=[decimal]'587.909'; ComponentsAdjusted=[decimal]'152.238'; CompanyAdjusted=[decimal]'657.977'
}
$mid2026 = @{
    Engine=([decimal]5770+[decimal]5870)/[decimal]2
    Components=([decimal]755+[decimal]775)/[decimal]2
    EngineAdjusted=([decimal]810+[decimal]820)/[decimal]2
    ComponentsAdjusted=([decimal]205+[decimal]210)/[decimal]2
    CompanyAdjusted=([decimal]905+[decimal]920)/[decimal]2
}
$incrementalLoan=[decimal]600
$asrPayment=[decimal]350
$postQuarterOtherBuybacks=[decimal]10
$asrInitial=[decimal]::Round($asrPayment*[decimal]1000000*[decimal]'.80'/[decimal]'27.73')/[decimal]1000000
$shares=$q3.CoverShares-$asrInitial+$q3.IncrementalDilution-$q3.LegacyIncluded
$grossReported=$q3.Term+$q3.Revolver+$q3.Lease+$q3.OtherDebt
$claimedDebtCosts=$grossReported-$q3.BookDebt
$priorNetWC=$q3.GrossOpCurrent-$q3.GrossOpCurrentLiabs
$fixedAssets=$q3.Assets-$q3.Cash-$q3.GrossOpCurrent-$q3.Physical-$q3.Intangibles
$fixedLiabs=$q3.Liabilities-$q3.BookDebt-$q3.GrossOpCurrentLiabs
$openingDebt=$grossReported+$incrementalLoan-$q3.Revolver
$cashBridge=$q3.Cash+$incrementalLoan-$q3.Revolver-$asrPayment-$postQuarterOtherBuybacks
$reserve=[decimal]150
$excessCash=$cashBridge-$reserve
$openingEquity=$q3.Equity-$asrPayment-$postQuarterOtherBuybacks-$excessCash
$funding=$grossReported/($grossReported+$q3.Equity-($q3.Cash-$reserve))
$pureRate=[decimal]'.0508'+[decimal]'.0462'
$q4Forecast=@{}
foreach($k in $mid2026.Keys) { $q4Forecast[$k]=$mid2026[$k]-$actual9m[$k] }
$q4Consolidated=$q4Forecast.Engine+$q4Forecast.Components
$q4Overhead=$q4Forecast.EngineAdjusted+$q4Forecast.ComponentsAdjusted-$q4Forecast.CompanyAdjusted
$firstAnniversary=[datetime]'2027-12-04'
$lawYearEnd=[datetime]'2026-12-31'
$remainingDays=[decimal]($lawYearEnd-$valuationDate).Days
$stubFraction=$remainingDays/[decimal]92
$nextFraction=([decimal]($firstAnniversary-$valuationDate).Days-$remainingDays)/[decimal]365
$preRefiDays=[decimal]([datetime]'2031-10-31'-[datetime]'2030-12-04').Days
$refiDays=[decimal]([datetime]'2031-12-04'-[datetime]'2031-10-31').Days

if (([decimal]'1.10'*[decimal]'1.10') -ne [decimal]'1.21' -or
    [decimal]121/([decimal]'1.10'*[decimal]'1.10') -ne [decimal]100) { throw 'Decimal check failed.' }
$prob=[ordered]@{ A=[decimal]'.55'; B=[decimal]'.20'; C=[decimal]'.20'; D=[decimal]'.05' }
$names=@{ A='Licensed transition'; B='Direct service expansion'; C='Captive network shift'; D='Financial restructuring' }
$pt=[decimal]0
foreach($p in $prob.Values){$pt+=$p}
if ($pt -ne 1) { throw 'Probabilities must sum to one.' }

function Get-DriverOperating($Case, [int]$Y, [decimal]$Wage) {
    $code=$Case
    if ($Y -eq 1) { $code='X' }
    $v=$volumePlan | Where-Object { $_.Id -eq $code -and [int]$_.Year -eq $Y }
    $b=$costPlan | Where-Object { $_.Id -eq $code -and [int]$_.Year -eq $Y }
    $vis=[decimal]1
    $scope=[decimal]1
    if ($Y -eq 3) { $vis=[decimal]'.75'; $scope=[decimal]'.90' }
    if ($Y -eq 4) { $vis=[decimal]'.875' }
    if ($Y -eq 5) { $vis=[decimal]'.93' }
    $leapShift=[decimal]1-[decimal]'.04'*$leapDelayShape[$Y-1]
    $totalES=[decimal]$v.Field
    $costMat=$totalES*([decimal]'.507'+[decimal]$b.MaterialShift)
    $costWork=$totalES*[decimal]'.16'
    $volColumns=@('C','L','O','B','M','ShopOther')
    $priceColumns=@('CP','LP','OP','BP','MP','OtherP')
    for ($j=0; $j -lt $volColumns.Count; $j++) {
        $number=[decimal]($v.($volColumns[$j]))
        $price=[decimal]($v.($priceColumns[$j]))
        $materialRatio=$engineMaterials[$j]+[decimal]$b.MaterialShift
        $hours=$engineHours[$j]*[decimal]$b.HoursFactor
        if ($j -lt 3) {
            $number*=$vis
            $price*=$scope
            if ($j -eq 1) { $number*=$leapShift }
            if ($Y -eq 3) {
                $materialRatio-=[decimal]'.01'
                $hours*=[decimal]'.95'
            }
        }
        $revenue=$number*$price
        $totalES+=$revenue
        $costMat+=$revenue*$materialRatio
        $costWork+=$number*$hours*$Wage/[decimal]1000000
    }
    $parts=[decimal]$v.Parts*[decimal]$v.PartP
    $partMaterial=$parts*[decimal]'.352'
    $partLabor=[decimal]$v.Parts*[decimal]'7.45'*$Wage*[decimal]$b.HoursFactor/[decimal]1000000
    $engMarginDollars=$totalES-$costMat-$costWork-[decimal]$b.EngineSites-$totalES*[decimal]'.023'
    $componentMarginDollars=$parts-$partMaterial-$partLabor-[decimal]$b.ComponentSites-$parts*[decimal]'.022'
    $sales=$totalES+$parts
    $overhead=$sales*[decimal]$b.CorporateRate
    $sbc=$sales*[decimal]'.0035'
    $recurring=$sales*[decimal]'.0040'
    $da=$sales*[decimal]$b.DA
    $capex=$sales*[decimal]$b.Capex
    $license=$sales*[decimal]$b.Lic
    $allMaterial=$costMat+$partMaterial
    $allLabor=$costWork+$partLabor
    if ($Y -eq 1) {
        $wholeYearRevenue=$sales
        $allMaterial=($costMat*$nextFraction+$costMat/$totalES*$q4Forecast.Engine*$stubFraction)+
            ($partMaterial*$nextFraction+$partMaterial/$parts*$q4Forecast.Components*$stubFraction)
        $allLabor=($costWork*$nextFraction+$costWork/$totalES*$q4Forecast.Engine*$stubFraction)+
            ($partLabor*$nextFraction+$partLabor/$parts*$q4Forecast.Components*$stubFraction)
        $totalES=$totalES*$nextFraction+$q4Forecast.Engine*$stubFraction
        $parts=$parts*$nextFraction+$q4Forecast.Components*$stubFraction
        $engMarginDollars=$engMarginDollars*$nextFraction+$q4Forecast.EngineAdjusted*$stubFraction
        $componentMarginDollars=$componentMarginDollars*$nextFraction+$q4Forecast.ComponentsAdjusted*$stubFraction
        $sales=$totalES+$parts
        $overhead=$overhead*$nextFraction+$q4Overhead*$stubFraction
        $sbc=$sbc*$nextFraction+[decimal]'5.6'*$stubFraction
        $recurring=$recurring*$nextFraction+[decimal]4*$stubFraction
        $da=$da*$nextFraction+[decimal]'50.5'*$stubFraction
        $capex=$capex*$nextFraction+[decimal]29*$stubFraction
        $license=$license*$nextFraction+[decimal]8*$stubFraction
    }
    [pscustomobject]@{
        Sales=$sales; Engine=$totalES; Components=$parts; Materials=$allMaterial; Labor=$allLabor
        OperatingProfit=$engMarginDollars+$componentMarginDollars-$overhead-$sbc-$recurring-$da
        DA=$da; Capex=$capex; License=$license; WCRatio=[decimal]$b.WC
        EngineContribution=$engMarginDollars; ComponentContribution=$componentMarginDollars
        SBC=$sbc; FY2027=$wholeYearRevenue
    }
}

function Invoke-CheckValuation($Case, [decimal]$Discount, [bool]$UseActualTiming, [bool]$ResetReturn, [bool]$NoBorrow, [bool]$FreezeFade) {
    if ($Case -eq 'D') {
        $d=[decimal]1
        for($i=1;$i -le 4;$i++){ $d/=[decimal]1+$Discount }
        $estate=[decimal]2450-$openingDebt-[decimal]300-[decimal]300
        return [pscustomobject]@{ Id=$Case; Value=[decimal]0; Raw=$estate*$d/$shares; Residual=$estate }
    }
    $share=$funding
    if ($NoBorrow) { $share=[decimal]0 }
    $debt=$openingDebt
    $currentWC=$priorNetWC
    $cash=$reserve
    $netPPE=$q3.Physical
    $netIntang=$q3.Intangibles
    $equity=$openingEquity
    $refi=[decimal]'.065'
    if($Case -eq 'B'){$refi=[decimal]'.0625'}
    if($Case -eq 'C'){$refi=[decimal]'.0725'}
    $discountFactor=[decimal]1
    $pv=[decimal]0
    $unitWage=[decimal]82
    $periods=@(
        for($yr=1;$yr -le 10;$yr++){
            $op=Get-DriverOperating $Case $yr $unitWage
            $sales=$op.Sales
            $ebit=$op.OperatingProfit
            $da=$op.DA
            $capex=$op.Capex
            $wcRatio=$op.WCRatio
            if ($yr -eq 1){$firstSales=$sales}
            if ($yr -eq 6){
                $p6Margin=$ebit/$sales; $p6DA=$da/$sales; $p6Capex=$capex/$sales; $p6WC=$wcRatio
            }
            if ($FreezeFade -and $yr -gt 6){
                $ebit=$p6Margin*$sales; $da=$p6DA*$sales; $capex=$p6Capex*$sales; $wcRatio=$p6WC
            }
            $reserveAtEnd=$reserve+($sales/$firstSales-[decimal]1)*$reserve*[decimal]'.45'
            $wcAtEnd=$wcRatio*$sales
            $changeWorkingCapital=$wcAtEnd+$reserveAtEnd-$currentWC-$cash
            $coupon=[decimal]'.062'
            if($yr -ge 5){$coupon=$refi}
            if($yr -eq 5 -and $UseActualTiming){$coupon=([decimal]'.062'*$preRefiDays+$refi*$refiDays)/($preRefiDays+$refiDays)}
            $interest=$coupon*$debt
            $pretax=$ebit-$interest
            $taxRate=[decimal]'.25'
            if($yr -le 2){$taxRate=[decimal]'.234'}
            $tax=[math]::Max([decimal]0,$pretax*$taxRate)
            $ni=$pretax-$tax
            $invest=$capex-$da+$changeWorkingCapital+$op.License
            $newBorrowing=$invest*$share
            $owner=$ni+$da-$capex-$changeWorkingCapital-$op.License+$newBorrowing
            $discountFactor/=[decimal]1+$Discount
            $pv+=$owner*$discountFactor

            $debt+=$newBorrowing
            $netPPE+=$capex-$da*[decimal]'.36'
            $netIntang+=$op.License-$da*[decimal]'.64'
            $equity+=$ni-$owner
            $cash=$reserveAtEnd
            $currentWC=$wcAtEnd
            $advanceRatio=[decimal]'.059'
            $invRatio=[decimal]'.178'
            $arRatio=[decimal]'.130'
            if($yr -eq 3){$advanceRatio=[decimal]'.053';$invRatio=[decimal]'.192';$arRatio=[decimal]'.142'}
            $supplierAndPayroll=$op.Materials*[decimal]'.205'+$op.Labor*[decimal]'.095'
            $customerAdvances=$sales*$advanceRatio
            $receivables=$sales*$arRatio
            $inventory=$op.Materials*$invRatio
            $prepayments=$sales*[decimal]'.006'
            $unbilled=$wcAtEnd+$supplierAndPayroll+$customerAdvances-$receivables-$inventory-$prepayments
            $balanceAssets=$cash+$receivables+$inventory+$prepayments+$unbilled+$netPPE+$netIntang+$fixedAssets
            $balanceLiabs=$supplierAndPayroll+$customerAdvances+$fixedLiabs+$debt-$claimedDebtCosts
            $check=$balanceAssets-$balanceLiabs-$equity
            if([math]::Abs($check) -gt [decimal]'.000001'){throw "Audit balance failed: $Case P$yr."}
            [pscustomobject]@{
                Year=$yr; Revenue=$sales; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; NI=$ni
                DA=$da; Capex=$capex; WCUse=$changeWorkingCapital; License=$op.License; Reinvestment=$invest
                NetBorrowing=$newBorrowing; Owner=$owner; PV=$owner*$discountFactor; Debt=$debt; Assets=$balanceAssets
                Liabilities=$balanceLiabs; Equity=$equity; FY2027=$op.FY2027; WC=$currentWC; SBC=$op.SBC
            }
            $unitWage*=[decimal]'1.03'
        }
    )
    $return=$Discount
    if($Case -eq 'B' -and -not $ResetReturn){$return=[decimal]'.115'}
    $g=[decimal]'.025'
    $final=$periods[-1]
    $terminalEBIT=$final.EBIT*([decimal]1+$g)
    $terminalInterest=$refi*$debt
    $terminalTax=[math]::Max([decimal]0,($terminalEBIT-$terminalInterest)*[decimal]'.25')
    $terminalNI=$terminalEBIT-$terminalInterest-$terminalTax
    $nopat=$terminalEBIT*[decimal]'.75'
    $terminalInvest=$g/$return*$nopat
    $terminalBorrowing=$terminalInvest*$share
    $terminalOwner=$terminalNI-$terminalInvest+$terminalBorrowing
    $terminalValue=$terminalOwner/($Discount-$g)
    $pvTerminal=$terminalValue*$discountFactor
    $raw=($pv+$pvTerminal+$excessCash)/$shares
    [pscustomobject]@{
        Id=$Case; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Periods=$periods; R=$return; PVOperating=$pv
        PVTerminal=$pvTerminal; TerminalValue=$terminalValue; TerminalNI=$terminalNI; TerminalNOPAT=$nopat
        TerminalInvest=$terminalInvest; TerminalBorrowing=$terminalBorrowing; TerminalOwner=$terminalOwner
    }
}

function Get-BasedStage([bool]$Timing,[bool]$RChange) {
    $star=[ordered]@{}
    foreach($id in $prob.Keys) { $star[$id]=Invoke-CheckValuation $id $pureRate $Timing $RChange $false $false }
    return $star
}
function Get-PrintedWeight($stage) {
    $result=[decimal]0
    foreach($id in $prob.Keys){$result+=$prob[$id]*[decimal]::Round([decimal]$stage[$id].Value,2)}
    return [decimal]::Round($result,2)
}

$base=Get-BasedStage $false $false
$timing=Get-BasedStage $true $false
$corrected=Get-BasedStage $true $true
$previousQuoted=@{A=[decimal]'22.57';B=[decimal]'33.51';C=[decimal]'12.49';D=[decimal]0}
$priorSens=@{A=@(26.01,19.87,20.01,24.70); B=@(39.77,28.82,29.76,34.75); C=@(14.15,11.19,11.29,11.88); D=@(0,0,0,0)}
$outcomes=foreach($id in $prob.Keys){
    if([decimal]::Round($base[$id].Value,2) -ne $previousQuoted[$id]){throw "Base result mismatch for $id."}
    $oldChecks=@(
        (Invoke-CheckValuation $id ($pureRate-[decimal]'.01') $false $false $false $false).Value
        (Invoke-CheckValuation $id ($pureRate+[decimal]'.01') $false $false $false $false).Value
        (Invoke-CheckValuation $id $pureRate $false $false $true $false).Value
        (Invoke-CheckValuation $id $pureRate $false $false $false $true).Value
    )
    for($s=0;$s -lt 4;$s++){
        if([decimal]::Round($oldChecks[$s],2) -ne [decimal]$priorSens[$id][$s]){throw "Prior sensitivity mismatch for $id."}
    }
    [pscustomobject][ordered]@{
        Id=$id; Name=$names[$id]; Prob=$prob[$id]; Published=$previousQuoted[$id]; Independent=$base[$id].Value
        Timing=$timing[$id].Value; Final=$corrected[$id].Value; Unfloored=$corrected[$id].Raw
        DownRate=(Invoke-CheckValuation $id ($pureRate-[decimal]'.01') $true $true $false $false).Value
        UpRate=(Invoke-CheckValuation $id ($pureRate+[decimal]'.01') $true $true $false $false).Value
        NoBorrow=(Invoke-CheckValuation $id $pureRate $true $true $true $false).Value
        FlatFade=(Invoke-CheckValuation $id $pureRate $true $true $false $true).Value
    }
}
$printed=@(
    foreach($row in $outcomes){
        [pscustomobject][ordered]@{name=$row.Name; probability=$row.Prob; fair_value=[decimal]::Round($row.Final,2)}
    }
)
$json=ConvertTo-Json -InputObject $printed -Depth 4
$roundTrip=ConvertFrom-Json -InputObject $json
$jsonP=[decimal]0
$jsonW=[decimal]0
for($n=0;$n -lt $printed.Count;$n++) {
    $entry=$roundTrip[$n]
    if(($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
       $entry.name -ne $printed[$n].name -or [decimal]$entry.probability -ne $printed[$n].probability -or
       [decimal]$entry.fair_value -ne $printed[$n].fair_value){ throw 'Final JSON does not match the printed outcome.' }
    $jsonP+=[decimal]$entry.probability
    $jsonW+=[decimal]$entry.probability*[decimal]$entry.fair_value
}
if($jsonP -ne 1 -or [decimal]::Round($jsonW,2) -ne (Get-PrintedWeight $corrected)){throw 'Printed weight mismatch.'}
$weights=[ordered]@{Original=Get-PrintedWeight $base; Timing=Get-PrintedWeight $timing; Final=Get-PrintedWeight $corrected; WeightedFromCents=$jsonW}
$summary=[ordered]@{
    Rate=$pureRate; Shares=$shares; L=$funding; Excess=$excessCash; Cash=$cashBridge; OpeningDebt=$openingDebt
    WC=$priorNetWC; Q4Revenue=$q4Consolidated; Q4AdjustedEBITDA=$q4Forecast.CompanyAdjusted
    ExistingDaysP5=$preRefiDays; RefinanceDaysP5=$refiDays; Weights=$weights
}
$summary | ConvertTo-Json -Depth 4
$outcomes | Format-Table -AutoSize | Out-String -Width 240
foreach($id in 'A','B','C'){
    $start=$corrected[$id].Periods[0]
    $p2=$corrected[$id].Periods[1]
    $p5=$corrected[$id].Periods[4]
    $p10=$corrected[$id].Periods[9]
    $changeInvest=($p10.Debt-$start.Debt)/$funding
    [pscustomobject][ordered]@{
        Id=$id; P1Revenue=$start.Revenue; FY2027=$start.FY2027; P1NI=$start.NI; P2Revenue=$p2.Revenue; P2NI=$p2.NI
        P5Revenue=$p5.Revenue; P10Revenue=$p10.Revenue; P10IncrementalNI=$p10.NI-$start.NI
        NetInvestAfterP1=$changeInvest; NOPATChangeAfterP1=($p10.EBIT-$start.EBIT)*[decimal]'.75'
        InvestmentP10=$p10.Reinvestment; TerminalInvestmentBefore=$base[$id].TerminalInvest
        TerminalInvestmentAfter=$corrected[$id].TerminalInvest; NOPATTerminal=$corrected[$id].TerminalNOPAT
        TerminalNIBefore=$base[$id].TerminalNI; TerminalNIAfter=$corrected[$id].TerminalNI
        TerminalBorrowAfter=$corrected[$id].TerminalBorrowing; TerminalOwnerAfter=$corrected[$id].TerminalOwner
        TerminalValueAfter=$corrected[$id].TerminalValue; PVForecastAfter=$corrected[$id].PVOperating
        PVTerminalAfter=$corrected[$id].PVTerminal; P5InterestBefore=$base[$id].Periods[4].Interest; P5InterestAfter=$p5.Interest
        P5TaxAfter=$p5.Tax; P5NIAfter=$p5.NI; P5OwnerAfter=$p5.Owner; P5PVAfter=$p5.PV
    } | Format-List | Out-String -Width 160
}
$json
if($Save){
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Encoding UTF8
    $outcomes | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv')
    $schedule=foreach($id in 'A','B','C'){
        foreach($entry in $corrected[$id].Periods){$entry | Select-Object @{Name='Id';Expression={$id}},*}
    }
    $schedule | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-schedules.csv')
}

