param([switch]$Annual)
$ErrorActionPreference = 'Stop'

# FY25 Form 10-K and Q3 2026 Form 10-Q. USD millions except share and rate data.
$history = [ordered]@{
    Revenue=@(3,6,2); CostOfRevenue=@(17,21,11); RAndD=@(745,609,551); SGA=@(142,143,103)
    EBIT=@(-901,-767,-663); NetIncome=@(-816,-727,-610); DA=@(30,18,17); Capex=@(31,92,23)
    SBC=@(188,160,140); OtherOperatingAssets=@(-9,-2,-6); OtherOperatingLiabilities=@(67,2,46)
    LeaseMovement=@(-29,-19,-21); CFO=@(-581,-554,-435); TreasuryAndOther=@(56,44,41)
    DerivativeMark=@(29,-4,12); EquityProceeds=@(916,293,896); AwardTaxCash=@(79,67,66)
}
$septemberCash=[decimal]141; $septemberInvestments=[decimal]893; $quarterUse=[decimal]250
$quarterCapex=[decimal]60; $septemberPPE=[decimal]189; $bridgeDA=[decimal]5
$minimumCash=[decimal]100; $earnout=[decimal]23; $restricted=[decimal]17
$operatingLeaseAsset=[decimal]81; $operatingLeaseDebt=[decimal]80
$otherCurrentAssets=[decimal]31; $currentRestricted=[decimal]4; $otherCurrentLiabilities=[decimal]100
$otherLongAssets=[decimal]55; $longRestricted=[decimal]13; $otherLongLiabilities=[decimal]8
$intangible=[decimal]617; $fundedDebt=[decimal]0
$issuedA=[decimal]1730329427; $issuedB=[decimal]290118430
$rsu=[decimal]109; $options=[decimal]77; $strike=[decimal]2.26
$referenceUsedByResearch=[decimal]4.18
$treasuryYield=[decimal]0.0493; $premium=[decimal]0.0462; $longGrowth=[decimal]0.0325; $inflation=[decimal]0.02
$federal=[decimal]0.21; $state=[decimal]0.03; $nolShare=[decimal]0.80; $openingNol=[decimal]2000
$openingCredit=[decimal]100; $minimumResidualRate=[decimal]0.25; $creditThreshold=[decimal]0.025
$revisedAMiles=[decimal]220; $oldAMiles=[decimal]236; $firstFullReduction=8; $preFade=8
$probabilities=[ordered]@{A=[decimal]0.25;B=[decimal]0.35;C=[decimal]0.20;D=[decimal]0.20}
$p5Weigh=@{A=1800;B=700;C=180}; $p10Weigh=@{A=6300;B=2450;C=400}
$distressUses=@(500,210); $distressSales=@(75,25); $distressClaims=@(65,55,50); $distressDate=2
$referenceUnfloored=@{A=[decimal]0.818297008890889;B=[decimal]-1.178859324629783;C=[decimal]-0.196667838995429;D=[decimal]0.033615086096790}

# Only the literal arrays of previously stated driver assumptions are read.
# Neither the original forecast/valuation functions nor schedule output are run.
$driverText=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$literal=[regex]::Match($driverText,'(?ms)^\$cases = @\(.*?^\)\r?$')
if (-not $literal.Success) { throw 'Could not locate the Model input vectors.' }
$profiles=& ([scriptblock]::Create($literal.Value + "`n" + '$cases'))

function Compound([decimal]$Rate,[int]$Years) {
    $result=[decimal]1
    foreach ($year in 1..$Years) { $result *= 1+$Rate }
    $result
}
if ((Compound ([decimal]0.10) 2) -ne [decimal]1.21) { throw 'Compounding check failed.' }

$baseRate=$treasuryYield+$premium
$basic=($issuedA+$issuedB)/1000000
$sharesRaw=$basic+$rsu+$options*(1-$strike/$referenceUsedByResearch)
$shares=[decimal]::Round($sharesRaw,6)
$openingCash=$septemberCash+$septemberInvestments-$quarterUse*2/3
$excess=$openingCash-$minimumCash-$earnout
$openingPPE=$septemberPPE+$quarterCapex*2/3-$bridgeDA
$openingWC=$otherCurrentAssets-$currentRestricted-$otherCurrentLiabilities
$fixedNet=$minimumCash+$restricted+$operatingLeaseAsset-$operatingLeaseDebt+$otherLongAssets-$longRestricted-$otherLongLiabilities
$latestCapital=$septemberPPE+$intangible+$openingWC+$fixedNet
$leverage=$fundedDebt/$latestCapital
$stubDepreciation=[decimal]2.5
$stubStockComp=[decimal]18
$stubResearch=[decimal]49; $stubSelling=[decimal]12; $stubSales=[decimal]1
$stubRecurringEbit=-(($quarterUse-$quarterCapex)/3+$stubDepreciation+$stubStockComp)
$stubDirect=$stubSales-$stubResearch-$stubSelling-$stubStockComp-$stubRecurringEbit

function Make-Projection($profile) {
    $records=@(foreach ($p in 1..10) {
        $i=$p-1
        $inflator=Compound $inflation $p
        $mileageChange=[Math]::Min([decimal]1,[decimal]($p-1)/($firstFullReduction-1))
        $tt=[decimal]$profile.TaaSTrucks[$i]*[decimal]$profile.TaaSMiles[$i]/1000
        $dd=[decimal]$profile.DaaSTrucks[$i]*[decimal]$profile.DaaSMiles[$i]/1000
        $dd *= 1-($oldAMiles-$revisedAMiles)/$oldAMiles*$mileageChange
        $taa=2*$tt*$inflator
        $daa=[decimal]$profile.DaaSPrice[$i]*$dd*$inflator
        $hardware=([decimal]$profile.Hardware[$i]+[decimal]$profile.Support[$i])*$dd
        $direct=($hardware+$tt*[decimal]$profile.TaaSUnitCost[$i]+[decimal]$profile.FixedService[$i])*$inflator
        $research=[decimal]$profile.CashRAndD[$i]*$inflator
        $selling=[decimal]$profile.FixedCashSGA[$i]*$inflator+($taa+$daa)*$profile.VariableSGA
        $sbc=[decimal]$profile.SBC[$i]*$inflator
        $equipmentDA=[decimal]$profile.PPEDA[$i]*$inflator
        $capex=[decimal]$profile.Capex[$i]*$inflator
        if ($p -eq 1) {
            $taa+=$stubSales; $direct+=$stubDirect; $research+=$stubResearch; $selling+=$stubSelling
            $sbc+=$stubStockComp; $equipmentDA+=$stubDepreciation; $capex+=$quarterCapex/3
        }
        $sales=$taa+$daa
        if ($p -ge 7) { $equipmentDA=$sales*$profile.EndingDARatio }
        [pscustomobject]@{Period=$p; Sales=$sales; TaaS=$taa; DaaS=$daa; Direct=$direct; Research=$research; SGandA=$selling; SBC=$sbc
            EBITRecurring=$sales-$direct-$research-$selling-$sbc; Wear=$equipmentDA; Buy=$capex
            OWC=$profile.WorkingCapitalRatio*$sales-[decimal]$profile.HistoricalAccrual[$i]*$inflator; Amort=[decimal]0}
    })
    $lifeSales=[decimal]0
    foreach ($row in $records[0..8]) { $lifeSales+=$row.Sales }
    foreach ($row in $records[0..8]) { $row.Amort=($intangible-[decimal]$profile.Impairment)*$row.Sales/$lifeSales }
    $tail=$records[9]; $nextYearRevenue=$tail.Sales*(1+$longGrowth)
    $nextCapitalRequirement=($longGrowth/$baseRate)*$tail.EBITRecurring*(1+$longGrowth)*(1-$federal-$state)
    $nextChangeWC=($nextYearRevenue-$tail.Sales)*$profile.WorkingCapitalRatio
    $tail.Buy=$tail.Wear+($nextCapitalRequirement-$nextChangeWC)/(1+$longGrowth)
    $records[8].Buy=$records[8].Sales*($tail.Buy/$tail.Sales+$records[7].Buy/$records[7].Sales)/2
    $records
}

function Credit-Cap([decimal]$Tax,[bool]$Correct) {
    if ($Correct) { return $Tax-$minimumResidualRate*[Math]::Max([decimal]0,$Tax-$creditThreshold) }
    $Tax*(1-$minimumResidualRate)
}

function Price-Projection($Path,$Profile,[decimal]$Rate,[bool]$Hold,[bool]$Correct,[decimal]$DebtShare) {
    $carryNol=$openingNol; $carryCredit=$openingCredit; $wc=$openingWC
    $ppe=$openingPPE; $tech=$intangible; $common=$ppe+$tech+$wc+$fixedNet; $borrowed=$fundedDebt
    $discountedFlows=[decimal]0; $reference=$Path[$preFade-1]
    $audit=@(foreach ($row in $Path) {
        $operating=$row.EBITRecurring; $capex=$row.Buy; $wear=$row.Wear; $targetWC=$row.OWC
        if ($Hold -and $row.Period -gt $preFade) {
            $salesScale=$row.Sales/$reference.Sales
            $operating=$reference.EBITRecurring*$salesScale; $capex=$reference.Buy*$salesScale
            $wear=$reference.Wear*$salesScale; $targetWC=$reference.OWC*$salesScale
        }
        $cashTax=[decimal]0
        if ($operating -ge 0) {
            $deduction=[Math]::Min($carryNol,$operating*$nolShare)
            $carryNol-=$deduction
            $regularTax=($operating-$deduction)*$federal
            $creditApplied=[Math]::Min($carryCredit,(Credit-Cap $regularTax $Correct))
            $carryCredit-=$creditApplied
            $cashTax=$regularTax-$creditApplied+$operating*$state
        } else { $carryNol+=[Math]::Abs($operating) }
        $netIncome=$operating-$row.Amort-$cashTax
        $chgWC=$targetWC-$wc
        $investment=$capex-$wear-$row.Amort+$chgWC
        $funding=$DebtShare*$investment
        # Compute owner flow with finite amortization cancelled algebraically.
        $cash=$operating-$cashTax-$capex+$wear-$chgWC+$funding
        $pv=$cash/(Compound $Rate $row.Period)
        $discountedFlows+=$pv
        $writeoff=if ($row.Period -eq 1) {[decimal]$Profile.Impairment} else {[decimal]0}
        $ppe+=$capex-$wear; $tech-=$row.Amort+$writeoff; $wc=$targetWC; $borrowed+=$funding
        $common+=$netIncome-$writeoff-$cash
        $capital=$ppe+$tech+$wc+$fixedNet
        if ([Math]::Abs($capital-$borrowed-$common) -gt [decimal]0.00000001) { throw "Balance sheet fails in $($Profile.ID) P$($row.Period)" }
        if ([Math]::Abs($cash-($netIncome-$investment+$funding)) -gt [decimal]0.00000001) { throw 'Owner cash flow identity fails.' }
        [pscustomobject]@{ID=$Profile.ID; P=$row.Period; Sales=$row.Sales; TaaS=$row.TaaS; DaaS=$row.DaaS
            EBIT=$operating-$row.Amort; CashTax=$cashTax; NetIncome=$netIncome; DA=$wear+$row.Amort
            Capex=$capex; ChangeWC=$chgWC; OwnerCF=$cash; PV=$pv; PPandE=$ppe; Intangibles=$tech
            OWC=$wc; NetOperatingAssets=$capital; Debt=$borrowed; Equity=$common; NOL=$carryNol; Credits=$carryCredit}
    })
    $terminalTaxable=($audit[-1].EBIT+$Path[-1].Amort)*(1+$longGrowth)
    $nopat=$terminalTaxable*(1-$federal-$state)
    $netInvestment=$longGrowth/$Rate*$nopat
    $terminalFlow=$nopat-(1-$DebtShare)*$netInvestment
    $terminalPV=$terminalFlow/($Rate-$longGrowth)/(Compound $Rate 10)
    $taxPV=[decimal]0; $amount=$terminalTaxable
    for ($p=11; $p -le 200 -and $amount -gt 0 -and ($carryNol -gt 0 -or $carryCredit -gt 0); $p++) {
        if ($p -gt 11) { $carryCredit=[decimal]0 }
        $used=[Math]::Min($carryNol,$amount*$nolShare)
        $carryNol-=$used
        $credit=[Math]::Min($carryCredit,(Credit-Cap (($amount-$used)*$federal) $Correct))
        $carryCredit-=$credit
        $taxPV+=($used*$federal+$credit)/(Compound $Rate $p)
        $amount*=1+$longGrowth
    }
    $unfloored=($excess+$discountedFlows+$terminalPV+$taxPV)/$shares
    [pscustomobject]@{Unfloored=$unfloored; Floored=[Math]::Max([decimal]0,$unfloored); Rows=$audit; FlowPV=$discountedFlows
        TerminalPV=$terminalPV; TaxPV=$taxPV; NOPAT=$nopat; NetInvestment=$netInvestment; TerminalCF=$terminalFlow; TerminalEBIT=$terminalTaxable}
}

Write-Output "Rates and opening: r=$baseRate; g=$longGrowth; shares=$shares; basic=$basic; cash=$openingCash; excess=$excess; PP&E=$openingPPE; OWC=$openingWC; fixed=$fixedNet; IC=$latestCapital; L=$leverage"
foreach ($row in $history.GetEnumerator()) {
    $amount=[decimal]$row.Value[0]+[decimal]$row.Value[1]-[decimal]$row.Value[2]
    Write-Output "TTM $($row.Key) $amount"
}
if ((Credit-Cap 1 $true) -ne [decimal]0.75625 -or (Credit-Cap ([decimal]0.01) $true) -ne [decimal]0.01) { throw 'Tax credit limit check failed.' }
Write-Output "R1 tax unit check: model cap on 1m $(Credit-Cap 1 $false); corrected cap $(Credit-Cap 1 $true)"
$oldWeighted=[decimal]0; $newWeighted=[decimal]0; $probabilityTotal=[decimal]0
foreach ($profile in $profiles) {
    $id=$profile.ID; $path=@(Make-Projection $profile)
    $original=Price-Projection $path $profile $baseRate $false $false $leverage
    if ([Math]::Abs($original.Unfloored-$referenceUnfloored[$id]) -gt [decimal]0.00000001) { throw "Reinforce reproduction failed: $id / $($original.Unfloored)" }
    $corrected=Price-Projection $path $profile $baseRate $false $true $leverage
    $lower=Price-Projection $path $profile ($baseRate-[decimal]0.01) $false $true $leverage
    $upper=Price-Projection $path $profile ($baseRate+[decimal]0.01) $false $true $leverage
    $unlevered=Price-Projection $path $profile $baseRate $false $true ([decimal]0)
    $hold=Price-Projection $path $profile $baseRate $true $true $leverage
    $oldWeighted+=$probabilities[$id]*$original.Floored; $newWeighted+=$probabilities[$id]*$corrected.Floored
    $probabilityTotal+=$probabilities[$id]
    Write-Output "CASE $id prior=$($original.Unfloored) corrected=$($corrected.Unfloored) floored=$($corrected.Floored)"
    foreach ($index in 0..9) {
        $taxDifference=$corrected.Rows[$index].CashTax-$original.Rows[$index].CashTax
        if ($taxDifference -ne 0) { Write-Output "Cash tax change P$($index+1): $taxDifference" }
    }
    Write-Output "Finite tax PV change: $($corrected.TaxPV-$original.TaxPV)"
    Write-Output "AnnualPV=$($corrected.FlowPV); recurring terminal PV=$($corrected.TerminalPV); tax PV=$($corrected.TaxPV); terminal EBIT=$($corrected.TerminalEBIT); NOPAT=$($corrected.NOPAT); invest=$($corrected.NetInvestment); terminal CF=$($corrected.TerminalCF)"
    Write-Output "Sensitivities (unfloored): $($lower.Unfloored) / $($upper.Unfloored) / $($unlevered.Unfloored) / $($hold.Unfloored)"
    $last=$corrected.Rows[-1]; $ninth=$corrected.Rows[-2]
    $realP5=$path[4].Sales/(Compound $inflation 5); $realP10=$path[9].Sales/(Compound $inflation 10)
    $grossFunding=[decimal]0
    foreach ($row in $corrected.Rows) { $grossFunding+=[Math]::Max([decimal]0,-$row.OwnerCF) }
    Write-Output "P1: $($path[0].Sales), owner CF=$($corrected.Rows[0].OwnerCF); P5=$realP5, gap=$(100*($realP5/$p5Weigh[$id]-1)); P10=$realP10, gap=$(100*($realP10/$p10Weigh[$id]-1)); P10 growth=$(100*($last.Sales/$ninth.Sales-1)); owner contributions=$grossFunding"
    Write-Output "P10 margin=$(100*$last.EBIT/$last.Sales); capex ratio=$(100*$last.Capex/$last.Sales); IC=$($last.NetOperatingAssets); credits=$($last.Credits)"
    $ref=$path[$preFade-1]; $pre=$corrected.Rows[$preFade-1]
    Write-Output "P8 recurring margin/capex/physical D&A/WC ratios: $(100*$ref.EBITRecurring/$ref.Sales) / $(100*$pre.Capex/$ref.Sales) / $(100*$ref.Wear/$ref.Sales) / $(100*$pre.OWC/$ref.Sales)"
    Write-Output "P8-P10 incremental recurring EBIT margin: $(100*($path[9].EBITRecurring-$ref.EBITRecurring)/($path[9].Sales-$ref.Sales)) percent"
    if ($Annual) { $corrected.Rows | ConvertTo-Csv -NoTypeInformation }
}
$waterfall=$openingCash-$distressUses[0]-$distressUses[1]+$distressSales[0]+$distressSales[1]-$distressClaims[0]-$distressClaims[1]-$distressClaims[2]
$d=$waterfall/(Compound $baseRate $distressDate)/$shares
if ([Math]::Abs($d-$referenceUnfloored.D) -gt [decimal]0.00000001) { throw 'Distress reproduction failed.' }
$oldWeighted+=$probabilities.D*$d; $newWeighted+=$probabilities.D*$d; $probabilityTotal+=$probabilities.D
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
Write-Output "D waterfall=$waterfall; PV/share=$d; minus100=$($waterfall/(Compound ($baseRate-[decimal]0.01) 2)/$shares); plus100=$($waterfall/(Compound ($baseRate+[decimal]0.01) 2)/$shares)"
Write-Output "Original weighted=$oldWeighted; corrected weighted=$newWeighted; effect=$($newWeighted-$oldWeighted)"
