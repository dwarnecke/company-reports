param([switch]$Full, [switch]$Tables)
$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
# The scenario inputs are shared with the preceding part. No previous valuation function or schedule is imported.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Limit-Low([decimal]$x,[decimal]$y) { if ($x -lt $y) { return $x }; return $y }
function Limit-High([decimal]$x,[decimal]$y) { if ($x -gt $y) { return $x }; return $y }
function Absolute([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function Present-Factors([decimal]$rate,[int]$length) {
    $factor=[decimal]1
    return @(for ($p=1;$p -le $length;$p++) {
        $factor = $factor / (1 + $rate)
        $factor
    })
}
function Currency([decimal]$x) { return [decimal]::Round($x,2,[MidpointRounding]::AwayFromZero) }
function Record-Check([decimal]$left,[decimal]$right,[string]$context) {
    if ((Absolute ($left-$right)) -gt [decimal]0.000000001) { throw "$context : $left versus $right" }
}

$test = Present-Factors ([decimal]0.10) 2
Record-Check ($test[1]*[decimal]121) 100 'Known two-year present value'
$valuationDate=[datetime]'2026-12-16'
$priorReportingDate=[datetime]'2026-09-30'
$calendarClose=[datetime]'2026-12-31'
$futureCalendarEnd=[datetime]'2027-12-31'
$futureCalendarStart=[datetime]'2026-12-31'
$quarterDays=[decimal]($calendarClose-$priorReportingDate).Days
$unreportedFraction=[decimal]($valuationDate-$priorReportingDate).Days/$quarterDays
$stub26=[decimal]1-$unreportedFraction
$stub27=[decimal]($valuationDate.AddYears(1)-$futureCalendarStart).Days/[decimal]($futureCalendarEnd-$futureCalendarStart).Days

# These balance sheet values are transcribed from 10-Q p.3 and Note 8.
$cashReported=[decimal]156.098+[decimal]318.012+[decimal]140.697
$wcReported=[decimal]7.499+[decimal]24.741-[decimal]12.553-[decimal]46.774
$leaseNetReported=[decimal]212.489-([decimal]20.979+[decimal]135.434)
$capitalReported=[decimal]75+$wcReported+[decimal]13.919+$leaseNetReported+[decimal]2.204+[decimal]15.404
$debtShare=[decimal]73.731/$capitalReported
$shares=([decimal]140358512+6298156+44450+199822+12900+29250)/1000000
$baseRate=[decimal]0.0490+[decimal]0.0462
$g=[decimal]0.025
$taxRate=[decimal]0.25
$debtCost=[decimal]0.10
$cashBeforeWorkingAssets=([decimal]7.8-80-49+2+14-[decimal]2.05+[decimal]5.65-[decimal]1.30)*$unreportedFraction
$cashP0=$cashReported+$cashBeforeWorkingAssets-([decimal]-22-$wcReported)-([decimal]52-$leaseNetReported)-([decimal]2-[decimal]2.204)
$excess=$cashP0-75+[decimal]7.982
Record-Check $shares ([decimal]$Core.Dilution) 'Filed diluted share bridge'
Record-Check $baseRate ($Treasury+$Premium) 'Risk inputs'
Record-Check $cashReported ([decimal]$Initial.CashSept) 'Reported liquid assets'
$probTotal=[decimal]0
foreach ($id in $Prob.Keys) { $probTotal += [decimal]$Prob[$id] }
Record-Check $probTotal 1 'Probability total'

function New-TaxLedger {
    return @{ Federal=[decimal]1400; State=[decimal]800; Credit=[decimal]70 }
}
function Realized-Tax($books,[decimal]$income,[int]$p) {
    if ($p -gt 18) { $books.Credit=[decimal]0 }
    if ($p -gt 20) { $books.State=[decimal]0 }
    if ($income -lt 0) {
        $newNol=-$income*[decimal]0.70
        $books.Federal += $newNol
        $books.State += $newNol
        return [decimal]0
    }
    $fUsed=Limit-Low $books.Federal ($income*[decimal]0.8)
    $sUsed=Limit-Low $books.State ($income*[decimal]0.65)
    $fTax=($income-$fUsed)*[decimal]0.21
    $usedCredit=Limit-Low $books.Credit ($fTax*[decimal]0.70)
    $books.Federal-=$fUsed
    $books.State-=$sUsed
    $books.Credit-=$usedCredit
    return $fTax-$usedCredit+($income-$sUsed)*[decimal]0.04
}

function Get-Vintage([string]$id,[decimal]$discountRate,[int]$stage,[bool]$noNewDebt,[bool]$fixedRatios) {
    $discount=Present-Factors $discountRate 400
    $fundedShare=$debtShare
    if ($noNewDebt -or $id -eq 'D') { $fundedShare=[decimal]0 }
    if ($id -in @('F','H')) {
        $estate=$Recovery[$id]
        $assetPool=$cashP0-[decimal]$estate.Burn+[decimal]$estate.Asset+[decimal]$estate.Restricted
        $liabs=[decimal]75+[decimal]$estate.Fees+[decimal]$estate.Closeout+[decimal]$estate.General+[decimal]$estate.Lease
        $estatePV=($assetPool-$liabs)*$discount[[int]$estate.Year-1]
        return [pscustomobject]@{ id=$id; Value=(Limit-High 0 ($estatePV/$shares)); Raw=$estatePV/$shares
            Schedule=@(); Assets=$assetPool; Claims=$liabs }
    }

    $setup=$Plans[$id]
    $smallFootprint=$id -in @('D','G')
    $debt=[decimal]75
    $premises=[decimal]52
    $security=[decimal]15.404
    $deposit=[decimal]2
    $fixedAssets=[decimal]13.3
    $nwc=[decimal]-22
    $equity=[decimal]75+$premises+$security+$deposit+$fixedAssets+$nwc-$debt
    $tax=New-TaxLedger
    $explicitPV=[decimal]0
    $p6=@{}
    $rows=@(for ($i=0;$i -lt 10;$i++) {
        $period=$i+1
        $weight=[decimal]1
        $stub=[decimal]0
        if ($period -eq 1) { $weight=$stub27; $stub=$stub26 }
        $h=[decimal]0
        $pnh=[decimal]$setup.P[$i]
        $cmh=[decimal]$setup.C[$i]
        $royalty=[decimal]0
        $upfront=[decimal]0
        $priceH=[decimal]$HaePrices[$i]
        if ($setup.H) { $h=[decimal]$HaePrevalent[$i]+[decimal]$HaeNew[$i]*[decimal]0.85 }
        if ($id -eq 'D') {
            $royalty=[decimal]$setup.Partner[$i]*[decimal]0.1625
            if ($period -eq 1) { $h=[decimal]46; $priceH=[decimal]0.65 }
            if ($period -eq 2) { $upfront=[decimal]55 }
        }
        $h *= $weight
        $pnh *= $weight
        $cmh *= $weight
        $hSales=$h*$priceH
        $pnSales=$pnh*[decimal]$PnPrices[$i]
        $cmSales=$cmh*[decimal]$CmPrices[$i]*[decimal]0.44/[decimal]0.475
        $directSales=$hSales+$pnSales+$cmSales+$royalty
        $rd=[decimal]($setup.RDH[$i]+$setup.RDC[$i]+$setup.RDP[$i]+$setup.RDX[$i])*$weight+80*$stub
        $sga=[decimal]$setup.SGA[$i]*$weight+49*$stub
        $preCommercialRD=[decimal]0
        $commercialRD=[decimal]0
        if ($cmh -eq 0) { $preCommercialRD+=[decimal]$setup.RDC[$i]*$weight }
        else { $commercialRD+=[decimal]$setup.RDC[$i]*$weight }
        if ($pnh -eq 0) { $preCommercialRD+=[decimal]$setup.RDP[$i]*$weight }
        else { $commercialRD+=[decimal]$setup.RDP[$i]*$weight }
        $reimb=[decimal]0.18*$preCommercialRD+[decimal]7.8*$stub
        $revenue=$directSales+$reimb+$upfront
        $supplyH=$h*[decimal]$HaeUnitCost[$i]
        if ($h -gt 0) { $supplyH+=8+[decimal]0.047*$hSales }
        $supplyA=($pnh+$cmh)*[decimal]$AttrUnitCost[$i]
        if ($pnh+$cmh -gt 0) {
            $supplyA+= [decimal]0.035*($pnSales+$cmSales)+(Limit-Low 22 (5+[decimal]0.016*($pnSales+$cmSales)))
        }
        $share=[decimal]0.25*(Limit-High 0 ($pnSales+$cmSales-$supplyA-$commercialRD-[decimal]$setup.SX[$i]*$weight))
        $ebit=$revenue-$supplyA-$supplyH-$rd-$sga-$share
        $capex=[decimal]2.5+[decimal]$CapRate[$i]*$directSales+[decimal]1.3*$stub
        $depr=[decimal]0.22*$fixedAssets+[decimal]0.10*$capex
        $workingRate=[decimal]$WCIncomeRatio[$i]
        if ($id -eq 'D') { $workingRate=[decimal]0.10 }
        if ($id -eq 'G') { $workingRate=[decimal]0.12 }
        $endWC=$workingRate*$directSales
        if ($period -eq 1) {
            $endWC-=16
            if ($id -in @('E','G')) { $endWC-=6 }
        }
        if ($period -eq 6) {
            $p6=@{ EBIT=$ebit/$revenue; Capex=$capex/$revenue; DA=$depr/$revenue; WC=$endWC/$revenue }
        }
        if ($fixedRatios -and $period -gt 6) {
            $ebit=$p6.EBIT*$revenue
            $capex=$p6.Capex*$revenue
            $depr=$p6.DA*$revenue
            $endWC=$p6.WC*$revenue
        }

        if ($smallFootprint) {
            $endPremises=[decimal]$LeaseNetLean[$i]
            $endDeposit=[decimal]$DepositLean[$i]
        } else {
            $endPremises=[decimal]$LeaseNet[$i]
            $endDeposit=[decimal]$DepositFull[$i]
        }
        if ($id -eq 'A') { $endDeposit*=[decimal]0.63 }
        $endSecurity=[decimal]15.404
        if ($smallFootprint -and $period -ge 3) { $endSecurity=[decimal]7 }
        $deltaOther=$endPremises+$endDeposit+$endSecurity-$premises-$deposit-$security
        $deltaWC=$endWC-$nwc
        $netReinvestment=$capex-$depr+$deltaWC+$deltaOther
        $borrowing=[decimal]0
        $lenderFees=[decimal]0
        switch ($period) {
            1 {
                if ($setup.H -and -not $noNewDebt) { $borrowing=[decimal]75 }
                $lenderFees=[decimal]0.75
            }
            2 { if ($id -eq 'D') { $borrowing=-$debt; $lenderFees=[decimal]5 } }
            5 { $lenderFees=$debt*[decimal]0.0475 }
        }
        if ($period -gt 5) { $borrowing=Limit-High (-$debt) ($fundedShare*$netReinvestment) }
        $financingExpense=$debt*$debtCost+$lenderFees
        $pretax=$ebit-$financingExpense
        $cashTax=Realized-Tax $tax $pretax $period
        $nii=$pretax-$cashTax
        $ownerCash=$nii+$depr-$capex-$deltaWC-$deltaOther+$borrowing
        $equity+=$nii-$ownerCash
        $fixedAssets+=$capex-$depr
        $debt+=$borrowing
        $nwc=$endWC
        $premises=$endPremises
        $security=$endSecurity
        $deposit=$endDeposit
        $assets=[decimal]75+$fixedAssets+$nwc+$premises+$security+$deposit
        Record-Check $assets ($equity+$debt) "Balance check $id P$period"
        if (-not ($fixedRatios -and $period -gt 6)) { Record-Check ($revenue-$supplyH-$supplyA-$share-$rd-$sga) $ebit "EBIT check $id P$period" }
        $explicitPV+=$discount[$i]*$ownerCash
        [pscustomobject]@{ P=$period; HAE=$hSales; CM=$cmSales; PN=$pnSales; OtherRevenue=$royalty+$reimb+$upfront
        Revenue=$revenue; EBIT=$ebit; Interest=$financingExpense; Tax=$cashTax; NI=$nii; DA=$depr; Capex=$capex
        DeltaWC=$deltaWC; DeltaOther=$deltaOther; Borrow=$borrowing; OCF=$ownerCash
        WC=$nwc; PPE=$fixedAssets; NetLease=$premises; Other=$deposit; Restricted=$security; Debt=$debt; Equity=$equity
        Assets=$assets }
    })
    $last=$rows[-1]
    $returnOnCapital=$discountRate
    if ($stage -lt 1 -and $id -in @('A','C')) { $returnOnCapital=Limit-High $discountRate ([decimal]0.12) }
    $firstEBIT=$last.EBIT*(1+$g)
    $firstNoPat=$firstEBIT*(1-$taxRate)
    $firstInvestment=$g*$firstNoPat/$returnOnCapital
    $firstBorrow=$fundedShare*$firstInvestment
    $firstInterest=$debt*$debtCost
    $firstIncome=($firstEBIT-$firstInterest)*(1-$taxRate)
    $firstCF=$firstIncome-$firstInvestment+$firstBorrow
    $gordon=$firstCF/($discountRate-$g)
    $financingCorrection=[decimal]0
    if ($stage -ge 2) {
        $financingCorrection=-$debtCost*(1-$taxRate)*($firstBorrow-$g*$debt)/($discountRate*($discountRate-$g))
        # Independent geometric check runs the post-P10 debt book and owner cash to P400.
        $tailEBIT=$firstEBIT; $tailDebt=$debt; $tailInv=$firstInvestment; $tailBorrow=$firstBorrow
        $tailPV=[decimal]0
        for ($year=11;$year -le 400;$year++) {
            $tailOwner=($tailEBIT-$debtCost*$tailDebt)*(1-$taxRate)-$tailInv+$tailBorrow
            $tailPV+=$tailOwner*$discount[$year-1]/$discount[9]
            $tailDebt+=$tailBorrow
            $tailEBIT*=1+$g; $tailInv*=1+$g; $tailBorrow*=1+$g
        }
        if ((Absolute ($tailPV-($gordon+$financingCorrection))) -gt [decimal]0.0002) {
            throw "Gordon reconciliation failed for $id"
        }
    }
    $taxPV=[decimal]0
    $taxPretax=$firstEBIT-$firstInterest
    $taxTailEBIT=$firstEBIT; $taxTailDebt=$debt; $taxTailBorrow=$firstBorrow
    for ($year=11;$year -le 80;$year++) {
        if ($stage -ge 2) { $taxPretax=$taxTailEBIT-$debtCost*$taxTailDebt }
        if (($tax.Federal+$tax.State+$tax.Credit) -le 0 -or $taxPretax -le 0) { break }
        $actual=Realized-Tax $tax $taxPretax $year
        $taxPV+=($taxPretax*$taxRate-$actual)*$discount[$year-1]
        $taxPretax*=1+$g
        $taxTailDebt+=$taxTailBorrow
        $taxTailEBIT*=1+$g; $taxTailBorrow*=1+$g
    }
    $termPV=$discount[9]*($gordon+$financingCorrection)
    $net=($explicitPV+$termPV+$excess+$taxPV)/$shares
    return [pscustomobject]@{ id=$id; Value=(Limit-High 0 $net); Raw=$net; Schedule=$rows
       R=$returnOnCapital; Nap=$firstNoPat; Reinvestment=$firstInvestment; P11Borrow=$firstBorrow
       P11Interest=$firstInterest; P11OCF=$firstCF; Gordon=$gordon; TermAdjustment=$financingCorrection
       TermPV=$termPV; TaxPV=$taxPV; FlowPV=$explicitPV }
}

$all=@{}
foreach ($stage in 0,1,2) {
    $outcomes=@{}
    $weighted=[decimal]0
    $printed=[decimal]0
    foreach ($id in $Prob.Keys) {
        $calc=Get-Vintage $id $baseRate $stage $false $false
        $outcomes[$id]=$calc
        $weighted += [decimal]$Prob[$id]*$calc.Value
        $printed += [decimal]$Prob[$id]*(Currency $calc.Value)
    }
    $all[$stage]=@{ Cases=$outcomes; Total=$weighted; Printed=$printed }
}
Record-Check $all[0].Total ([decimal]8.8287570916257818) 'Published model reproduced before adjustments'

$short=@(foreach ($id in $Prob.Keys) {
    $base = $all[2].Cases[$id]
    $lower=Get-Vintage $id ($baseRate-[decimal]0.01) 2 $false $false
    $higher=Get-Vintage $id ($baseRate+[decimal]0.01) 2 $false $false
    $unfunded=Get-Vintage $id $baseRate 2 $true $false
    $constant=Get-Vintage $id $baseRate 2 $false $true
    $originalConstant=Get-Vintage $id $baseRate 0 $false $true
    if ($base.Schedule.Count -gt 0) {
        Record-Check $base.Reinvestment ($g/$base.R*$base.Nap) "Terminal reinvestment $id"
        $terminal=@{ R=$base.R; NOPAT=$base.Nap; Invest=$base.Reinvestment; Borrow=$base.P11Borrow
            Interest=$base.P11Interest; OCF=$base.P11OCF; Gordon=$base.Gordon; Adjustment=$base.TermAdjustment
            TermPV=$base.TermPV; TaxPV=$base.TaxPV; ExplicitPV=$base.FlowPV }
        $p1=$base.Schedule[0]; $p2=$base.Schedule[1]
        $size=@($base.Schedule[4].Revenue,$base.Schedule[9].Revenue)
        $firstTwo=@($p1,$p2) | Select-Object P,Revenue,EBIT,NI,Interest,Tax,OCF
    } else {
        $terminal=@{ Assets=$base.Assets; Claims=$base.Claims }
        $size=@()
        $firstTwo=@()
    }
    [pscustomobject]@{ ID=$id; name=$Names[$id]; probability=[decimal]$Prob[$id]
        Model=$all[0].Cases[$id].Value; AfterF1=$all[1].Cases[$id].Value; fair_value=(Currency $base.Value)
        Final=$base.Value; Unfloored=$base.Raw; Lower=(Currency $lower.Value); Upper=(Currency $higher.Value)
        NoBorrow=(Currency $unfunded.Value); Frozen=(Currency $constant.Value); OriginalFrozen=(Currency $originalConstant.Value)
        Size=$size; Terminal=$terminal; FirstTwo=$firstTwo }
})
$jsonRows=$short | Select-Object name,probability,fair_value
$json=ConvertTo-Json @($jsonRows) -Depth 3
$decoded=ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $Prob.Count) { throw 'JSON count failed' }
$verify=[decimal]0
for ($i=0;$i -lt $decoded.Count;$i++) {
    $row=$decoded[$i]
    if ((@($row.PSObject.Properties.Name) -join ',') -ne 'name,probability,fair_value') { throw 'JSON field check failed' }
    if ($row.name -ne $jsonRows[$i].name) { throw 'JSON name check failed' }
    Record-Check $row.probability $jsonRows[$i].probability 'JSON probability'
    Record-Check $row.fair_value $jsonRows[$i].fair_value 'JSON fair value'
    $verify+=[decimal]$row.probability*[decimal]$row.fair_value
}
Record-Check $verify $all[2].Printed 'Weighted calculation from printed share values'
$summary=[ordered]@{ Rate=$baseRate; g=$g; L=$debtShare; openingCash=$cashP0; Excess=$excess
    Shares=$shares; Stubs=@($stub26,$stub27); Before=$all[0].Total; AfterF1=$all[1].Total
    AfterF2=$all[2].Total; PrintedWeighted=(Currency $verify); Cases=$short }
if ($Full) {
    $summary.Add('Schedules',@{ Original=$all[0].Cases; Corrected=$all[2].Cases })
}
if ($Tables) {
    foreach ($id in $Prob.Keys) {
        if ($all[2].Cases[$id].Schedule.Count -eq 0) { continue }
        "## $id independently recomputed explicit schedule"
        $all[2].Cases[$id].Schedule | ConvertTo-Csv -NoTypeInformation
    }
    return
}
ConvertTo-Json -InputObject $summary -Depth 12
