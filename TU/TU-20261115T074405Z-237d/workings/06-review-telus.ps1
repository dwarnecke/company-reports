$ErrorActionPreference = 'Stop'

# TELUS Corporation Stage: Review.
# CAD millions except per-share amounts and ratios. Valuation date 2026-11-15.
# The model file is loaded only to obtain the outcome driver arrays; all
# cash-flow, balance-sheet, terminal-value and per-share arithmetic is
# implemented again below with [decimal] arithmetic.

if (([decimal]7 / [decimal]2) -ne [decimal]3.5) { throw 'Decimal arithmetic check failed.' }
$null = . "$PSScriptRoot\03-model-telus-dcf.ps1"

function Review-Sum($values) {
    [decimal]$total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}

function Review-DF([decimal]$rate, [int]$period) {
    [decimal]$factor = [decimal]1
    for ($i = 1; $i -le $period; $i++) { $factor *= ([decimal]1 + $rate) }
    return [decimal]1 / $factor
}

[decimal]$reviewRate = [decimal]'0.0956'
[decimal]$reviewGrowth = [decimal]'0.025'
[decimal]$reviewTax = [decimal]'0.257'
[decimal]$reviewNciRatio = [decimal]'0.0010'
[decimal]$reviewExcessAssets = [decimal]1331
[decimal]$reviewMinimumCash = [decimal]750
[decimal]$reviewSecuritization = [decimal]920
[decimal]$reviewReportedDebt = [decimal]31360
[decimal]$reviewReportedIC = [decimal]42959
[decimal]$reviewCorrectedDebt = $reviewReportedDebt - $reviewSecuritization
[decimal]$reviewCorrectedIC = $reviewReportedIC - $reviewSecuritization
[decimal]$reviewReportedL = $reviewReportedDebt / $reviewReportedIC
[decimal]$reviewCorrectedL = $reviewCorrectedDebt / $reviewCorrectedIC
[decimal]$reviewReportedShares = [decimal]'1612.920326'
[decimal]$reviewCorrectedShares = [decimal]1592 + [decimal]23
[decimal]$reviewOpeningNWC = [decimal]164 - $reviewSecuritization
[decimal]$reviewOpeningLongLived = [decimal]42045
[decimal]$reviewStubFraction = [decimal]46 / [decimal]365
[decimal]$reviewNextFraction = [decimal]319 / [decimal]365
[decimal]$reviewStubRestructuring = [decimal]105
[decimal]$reviewP1Restructuring = [decimal]105
$reviewSegmentBase = [ordered]@{
    TTech=[decimal]15436; Health=[decimal]2120; Digital=[decimal]2948; Eliminations=[decimal]-400
}

function Review-Stub(
    [hashtable]$outcome,
    [decimal]$debtStart,
    [decimal]$financingShare,
    [bool]$reclassify
) {
    [decimal]$revenue = Review-Sum $reviewSegmentBase.Values
    [decimal]$fundingCost = if ($reclassify) { $reviewSecuritization * $outcome.InterestRate[0] } else { [decimal]0 }
    [decimal]$ebitda = $reviewSegmentBase.TTech*$outcome.TTechMargin[0] +
        $reviewSegmentBase.Health*$outcome.HealthMargin[0] +
        $reviewSegmentBase.Digital*$outcome.DigitalMargin[0] + $outcome.Unallocated[0] - $fundingCost
    [decimal]$da = $revenue*$outcome.DARatio[0]
    [decimal]$capex = $revenue*$outcome.CapexRatio[0]
    [decimal]$wc = $revenue*$outcome.WCRatio[0]
    [decimal]$other = $revenue*$outcome.OtherRatio[0]
    [decimal]$annualInvestment = $capex-$da+$wc+$other
    [decimal]$investment = $annualInvestment*$reviewStubFraction+$reviewStubRestructuring
    [decimal]$borrowing = $financingShare*$investment
    [decimal]$interest = $debtStart*$outcome.InterestRate[0]
    [decimal]$pretax = $ebitda-$da-$interest
    [decimal]$tax = if ($pretax -gt 0) { $pretax*$reviewTax } else { [decimal]0 }
    [decimal]$nci = if (($pretax-$tax) -gt 0) { $revenue*$reviewNciRatio } else { [decimal]0 }
    [decimal]$ni = $pretax-$tax-$nci
    [decimal]$ownerCash = ($ni+$da-$capex-$wc-$other)*$reviewStubFraction-$reviewStubRestructuring+$borrowing
    return [pscustomobject]@{
        Investment=$investment
        Borrowing=$borrowing
        OwnerCash=$ownerCash
        WCInvestment=$wc*$reviewStubFraction
        LongLivedInvestment=($annualInvestment-$wc)*$reviewStubFraction+$reviewStubRestructuring
    }
}

function Review-OperatingOutcome(
    [hashtable]$outcome,
    [decimal]$debtStart,
    [decimal]$investedCapitalStart,
    [decimal]$financingShare,
    [decimal]$shares,
    [bool]$reclassify,
    [bool]$exactTerminal
) {
    $stub = Review-Stub $outcome $debtStart $financingShare $reclassify
    [decimal]$debt = $debtStart+$stub.Borrowing
    if ($stub.OwnerCash -gt 0) { $debt -= $stub.OwnerCash }
    [decimal]$openingNWC = if ($reclassify) { $reviewOpeningNWC } else { [decimal]164 }
    [decimal]$nwc = $openingNWC+$stub.WCInvestment
    [decimal]$longLived = $reviewOpeningLongLived+$stub.LongLivedInvestment
    [decimal]$ic = $reviewMinimumCash+$nwc+$longLived
    if ([math]::Abs([double](($investedCapitalStart+$stub.Investment)-$ic)) -gt 0.000001) {
        throw "Opening balance sheet failed for $($outcome.ID)."
    }

    [decimal]$ttech=$reviewSegmentBase.TTech
    [decimal]$health=$reviewSegmentBase.Health
    [decimal]$digital=$reviewSegmentBase.Digital
    [decimal]$eliminations=$reviewSegmentBase.Eliminations
    [decimal]$pvCash=0
    $rows=@()

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$nextTTech=$ttech*([decimal]1+$outcome.TTechGrowth[$i])
        [decimal]$nextHealth=if (($outcome.SalePeriod -gt 0) -and (($i+1) -gt $outcome.SalePeriod)) {
            [decimal]0
        } else {
            $health*([decimal]1+$outcome.HealthGrowth[$i])
        }
        [decimal]$nextDigital=$digital*([decimal]1+$outcome.DigitalGrowth[$i])
        [decimal]$nextEliminations=$eliminations*([decimal]1+$outcome.ElimGrowth[$i])

        if ($i -eq 0) {
            [decimal]$periodTTech=$ttech*$reviewStubFraction+$nextTTech*$reviewNextFraction
            [decimal]$periodHealth=$health*$reviewStubFraction+$nextHealth*$reviewNextFraction
            [decimal]$periodDigital=$digital*$reviewStubFraction+$nextDigital*$reviewNextFraction
            [decimal]$periodEliminations=$eliminations*$reviewStubFraction+$nextEliminations*$reviewNextFraction
        } else {
            [decimal]$periodTTech=$nextTTech
            [decimal]$periodHealth=$nextHealth
            [decimal]$periodDigital=$nextDigital
            [decimal]$periodEliminations=$nextEliminations
        }
        $ttech=$nextTTech; $health=$nextHealth; $digital=$nextDigital; $eliminations=$nextEliminations

        [decimal]$revenue=$periodTTech+$periodHealth+$periodDigital+$periodEliminations
        [decimal]$fundingCost=if ($reclassify) { $reviewSecuritization*$outcome.InterestRate[$i] } else { [decimal]0 }
        [decimal]$ebitda=$periodTTech*$outcome.TTechMargin[$i]+$periodHealth*$outcome.HealthMargin[$i]+
            $periodDigital*$outcome.DigitalMargin[$i]+$outcome.Unallocated[$i]-$fundingCost
        [decimal]$da=$revenue*$outcome.DARatio[$i]
        [decimal]$interest=$debt*$outcome.InterestRate[$i]
        [decimal]$pretax=$ebitda-$da-$interest
        [decimal]$tax=if ($pretax -gt 0) { $pretax*$reviewTax } else { [decimal]0 }
        [decimal]$nci=if (($pretax-$tax) -gt 0) { $revenue*$reviewNciRatio } else { [decimal]0 }
        [decimal]$ni=$pretax-$tax-$nci
        [decimal]$capex=$revenue*$outcome.CapexRatio[$i]
        [decimal]$wc=$revenue*$outcome.WCRatio[$i]
        [decimal]$normalOther=$revenue*$outcome.OtherRatio[$i]
        if ($i -eq 0) { $normalOther += $reviewP1Restructuring }
        [decimal]$sale=if (($outcome.SalePeriod -gt 0) -and (($i+1) -eq $outcome.SalePeriod)) { $outcome.SaleProceeds } else { [decimal]0 }
        [decimal]$other=$normalOther-$sale
        [decimal]$organicInvestment=$capex-$da+$wc+$normalOther
        [decimal]$netInvestment=$organicInvestment-$sale
        [decimal]$borrowing=$financingShare*$organicInvestment-$sale
        [decimal]$ownerCash=$ni+$da-$capex-$wc-$other+$borrowing
        [decimal]$icOpen=$ic
        $debt += $borrowing
        $nwc += $wc
        $longLived += ($capex-$da+$other)
        $ic=$reviewMinimumCash+$nwc+$longLived
        if ([math]::Abs([double](($icOpen+$netInvestment)-$ic)) -gt 0.000001) {
            throw "Balance sheet failed for $($outcome.ID), period $($i+1)."
        }
        [decimal]$pv=$ownerCash*(Review-DF $reviewRate ($i+1))
        $pvCash += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; EBITDA=$ebitda; DA=$da; Interest=$interest; NI=$ni
            Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment; Borrowing=$borrowing
            OwnerCash=$ownerCash; DebtClose=$debt; ICClose=$ic; PV=$pv
        }
    }

    $last=$rows[-1]
    [decimal]$terminalRevenue=$last.Revenue*([decimal]1+$reviewGrowth)
    [decimal]$terminalMargin=$last.EBITDA/$last.Revenue
    [decimal]$terminalEBITDA=$terminalRevenue*$terminalMargin
    [decimal]$terminalDA=$terminalRevenue*$outcome.DARatio[9]
    [decimal]$terminalEBIT=$terminalEBITDA-$terminalDA
    [decimal]$terminalDebtRate=$outcome.InterestRate[9]
    [decimal]$terminalInterest=$last.DebtClose*$terminalDebtRate
    [decimal]$terminalPretax=$terminalEBIT-$terminalInterest
    [decimal]$terminalTax=if ($terminalPretax -gt 0) { $terminalPretax*$reviewTax } else { [decimal]0 }
    [decimal]$terminalNCI=if (($terminalPretax-$terminalTax) -gt 0) { $terminalRevenue*$reviewNciRatio } else { [decimal]0 }
    [decimal]$terminalNI=$terminalPretax-$terminalTax-$terminalNCI
    [decimal]$terminalCapex=$terminalRevenue*$outcome.CapexRatio[9]
    [decimal]$terminalWC=$terminalRevenue*$outcome.WCRatio[9]
    [decimal]$terminalOther=$terminalRevenue*$outcome.OtherRatio[9]
    [decimal]$terminalInvestment=$terminalCapex-$terminalDA+$terminalWC+$terminalOther
    [decimal]$terminalBorrowing=$financingShare*$terminalInvestment
    [decimal]$terminalOwnerCash=$terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrowing
    [decimal]$gordonTV=$terminalOwnerCash/($reviewRate-$reviewGrowth)

    # Exact continuation: growing operations and net investment are separated
    # from the level interest component caused by period-10 debt.
    [decimal]$cashBeforeAfterTaxInterest=$terminalEBIT*([decimal]1-$reviewTax)-$terminalNCI-
        ([decimal]1-$financingShare)*$terminalInvestment
    [decimal]$growingComponent=$cashBeforeAfterTaxInterest-$terminalDebtRate*([decimal]1-$reviewTax)*
        $financingShare*$terminalInvestment/$reviewGrowth
    [decimal]$levelComponent=-$terminalDebtRate*([decimal]1-$reviewTax)*
        ($last.DebtClose-$financingShare*$terminalInvestment/$reviewGrowth)
    [decimal]$continuedTV=$growingComponent/($reviewRate-$reviewGrowth)+$levelComponent/$reviewRate
    if ([math]::Abs([double](($growingComponent+$levelComponent)-$terminalOwnerCash)) -gt 0.000001) {
        throw "Terminal decomposition failed for $($outcome.ID)."
    }
    [decimal]$terminalValue=if ($exactTerminal) { $continuedTV } else { $gordonTV }
    [decimal]$pvTerminal=$terminalValue*(Review-DF $reviewRate 10)
    [decimal]$equity=$pvCash+$pvTerminal+$reviewExcessAssets
    [decimal]$perShare=if ($equity -gt 0) { $equity/$shares } else { [decimal]0 }
    return [pscustomobject]@{
        ID=$outcome.ID; Rows=$rows; PVCash=$pvCash; PVTerminal=$pvTerminal; Equity=$equity
        PerShare=$perShare; TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue
        P10Debt=$last.DebtClose; P10IC=$last.ICClose; TerminalInvestment=$terminalInvestment
    }
}

function Review-Restructuring([decimal]$shares, [decimal]$debtStart, [bool]$reclassify) {
    $growthT=@([decimal]-0.03,[decimal]-0.06,[decimal]-0.10)
    $growthH=@([decimal]-0.05,[decimal]-0.08,[decimal]-0.15)
    $growthD=@([decimal]-0.12,[decimal]-0.15,[decimal]-0.20)
    $marginT=@([decimal]0.35,[decimal]0.30,[decimal]0.22)
    $marginH=@([decimal]0.10,[decimal]0.05,[decimal]0.00)
    $marginD=@([decimal]0.00,[decimal]-0.05,[decimal]-0.10)
    $daRatio=@([decimal]0.18,[decimal]0.16,[decimal]0.14)
    $capexRatio=@([decimal]0.10,[decimal]0.08,[decimal]0.06)
    $interestRate=@([decimal]0.07,[decimal]0.09,[decimal]0.12)
    $maturities=@([decimal]3854,[decimal]2422,[decimal]1795)
    [decimal]$ttech=$reviewSegmentBase.TTech; [decimal]$health=$reviewSegmentBase.Health
    [decimal]$digital=$reviewSegmentBase.Digital; [decimal]$eliminations=$reviewSegmentBase.Eliminations
    [decimal]$debt=$debtStart; [decimal]$pv=0
    $rows=@()
    for ($i=0; $i -lt 3; $i++) {
        $ttech*=([decimal]1+$growthT[$i]); $health*=([decimal]1+$growthH[$i])
        $digital*=([decimal]1+$growthD[$i]); $eliminations*=[decimal]0.97
        [decimal]$revenue=$ttech+$health+$digital+$eliminations
        [decimal]$fundingCost=if ($reclassify) { $reviewSecuritization*$interestRate[$i] } else { [decimal]0 }
        [decimal]$ebitda=$ttech*$marginT[$i]+$health*$marginH[$i]+$digital*$marginD[$i]-([decimal]200+[decimal]50*$i)-$fundingCost
        [decimal]$da=$revenue*$daRatio[$i]
        [decimal]$interest=$debt*$interestRate[$i]
        [decimal]$ni=$ebitda-$da-$interest
        [decimal]$capex=$revenue*$capexRatio[$i]
        [decimal]$wc=$revenue*[decimal]0.01
        [decimal]$other=$revenue*[decimal]0.005
        if ($i -eq 0) { $other += $reviewP1Restructuring }
        [decimal]$ownerCash=$ni+$da-$capex-$wc-$other-$maturities[$i]
        [decimal]$periodPV=$ownerCash*(Review-DF $reviewRate ($i+1))
        $pv += $periodPV
        $debt -= $maturities[$i]
        $rows += [pscustomobject]@{Period=$i+1; Revenue=$revenue; NI=$ni; OwnerCash=$ownerCash; PV=$periodPV; DebtClose=$debt}
    }
    [decimal]$unfloored=$pv+$reviewExcessAssets
    return [pscustomobject]@{
        ID='O5'; Rows=$rows; PVCash=$pv; PVTerminal=[decimal]0; Equity=$unfloored
        PerShare=if ($unfloored -gt 0) { $unfloored/$shares } else { [decimal]0 }
    }
}

$reviewSets=[ordered]@{Reported=@(); Reclassified=@(); Exact=@(); Corrected=@()}
foreach ($outcome in $outcomes) {
    $reviewSets.Reported += Review-OperatingOutcome $outcome $reviewReportedDebt $reviewReportedIC $reviewReportedL $reviewReportedShares $false $false
    $reviewSets.Reclassified += Review-OperatingOutcome $outcome $reviewCorrectedDebt $reviewCorrectedIC $reviewCorrectedL $reviewReportedShares $true $false
    $reviewSets.Exact += Review-OperatingOutcome $outcome $reviewCorrectedDebt $reviewCorrectedIC $reviewCorrectedL $reviewReportedShares $true $true
    $reviewSets.Corrected += Review-OperatingOutcome $outcome $reviewCorrectedDebt $reviewCorrectedIC $reviewCorrectedL $reviewCorrectedShares $true $true
}
$reviewSets.Reported += Review-Restructuring $reviewReportedShares $reviewReportedDebt $false
$reviewSets.Reclassified += Review-Restructuring $reviewReportedShares $reviewCorrectedDebt $true
$reviewSets.Exact += Review-Restructuring $reviewReportedShares $reviewCorrectedDebt $true
$reviewSets.Corrected += Review-Restructuring $reviewCorrectedShares $reviewCorrectedDebt $true

$probabilities=[ordered]@{O1=[decimal]0.36; O2=[decimal]0.32; O3=[decimal]0.11; O4=[decimal]0.18; O5=[decimal]0.03}
$names=[ordered]@{
    O1='Asset-led refocus'; O2='Cost-led repair'; O3='AI infrastructure scale'
    O4='Competitive erosion'; O5='Funding restructuring'
}
$earlierValues=[ordered]@{
    O1=[decimal]'22.240746'; O2=[decimal]'22.810150'; O3=[decimal]'24.467697'
    O4=[decimal]'12.908448'; O5=[decimal]'0.000000'
}

function Review-Weighted($set) {
    [decimal]$weighted=0
    foreach ($item in $set) { $weighted += $probabilities[$item.ID]*$item.PerShare }
    return $weighted
}

[decimal]$probabilityTotal=Review-Sum $probabilities.Values
if ([math]::Abs([double]($probabilityTotal-[decimal]1)) -gt 0.000000001) { throw 'Probability total failed.' }

$changedSchedules=@()
foreach ($item in $reviewSets.Corrected) {
    if ([math]::Abs([double]($item.PerShare-$earlierValues[$item.ID])) -gt 0.000001) { $changedSchedules += $item.ID }
}

[decimal]$weightedExact=Review-Weighted $reviewSets.Corrected
[decimal]$weightedRounded=[decimal]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero)

$jsonRows=@()
foreach ($item in $reviewSets.Corrected) {
    $jsonRows += [pscustomobject][ordered]@{
        name=$names[$item.ID]
        probability=[decimal]$probabilities[$item.ID]
        fair_value=[decimal]::Round($item.PerShare,2,[MidpointRounding]::AwayFromZero)
    }
}
$jsonText=$jsonRows | ConvertTo-Json -Depth 3
$parsedJson=$jsonText | ConvertFrom-Json
if ($parsedJson.Count -ne 5) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt 5; $i++) {
    $propertyNames=@($parsedJson[$i].PSObject.Properties.Name)
    if (($propertyNames -join '|') -ne 'name|probability|fair_value') { throw "JSON fields failed at index $i." }
    $item=$reviewSets.Corrected[$i]
    if ($parsedJson[$i].name -ne $names[$item.ID] -or
        [decimal]$parsedJson[$i].probability -ne $probabilities[$item.ID] -or
        [decimal]$parsedJson[$i].fair_value -ne [decimal]::Round($item.PerShare,2,[MidpointRounding]::AwayFromZero)) {
        throw "JSON/table match failed at index $i."
    }
}

Write-Output 'KNOWN DECIMAL CHECK|7 / 2 = 3.5'
'BASELINE TOUCHED|Reported debt {0:N3}|Corrected debt {1:N3}|Reported IC {2:N3}|Corrected IC {3:N3}|Corrected L {4:P6}|Shares {5:N3}' -f $reviewReportedDebt,$reviewCorrectedDebt,$reviewReportedIC,$reviewCorrectedIC,$reviewCorrectedL,$reviewCorrectedShares
'PROBABILITY TOTAL|{0}' -f $probabilityTotal
Write-Output 'INDEPENDENT RECOMPUTATION'
Write-Output 'ID|PV periods 1-10|PV terminal|Excess assets|Equity|Earlier per share|Review per share|Difference'
foreach ($item in $reviewSets.Corrected) {
    [decimal]$difference=$item.PerShare-$earlierValues[$item.ID]
    '{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N9}' -f $item.ID,$item.PVCash,$item.PVTerminal,$reviewExcessAssets,$item.Equity,$earlierValues[$item.ID],$item.PerShare,$difference
}
Write-Output 'APPLIED-FINDING EFFECT REPRODUCTION'
Write-Output 'ID|R1 reclassification|R2 terminal continuation|R3 share count|Combined'
for ($i=0; $i -lt 5; $i++) {
    [decimal]$r1=$reviewSets.Reclassified[$i].PerShare-$reviewSets.Reported[$i].PerShare
    [decimal]$r2=$reviewSets.Exact[$i].PerShare-$reviewSets.Reclassified[$i].PerShare
    [decimal]$r3=$reviewSets.Corrected[$i].PerShare-$reviewSets.Exact[$i].PerShare
    [decimal]$combined=$reviewSets.Corrected[$i].PerShare-$reviewSets.Reported[$i].PerShare
    '{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}' -f $reviewSets.Corrected[$i].ID,$r1,$r2,$r3,$combined
}
'Weighted|{0:N6}|{1:N6}|{2:N6}|{3:N6}' -f ((Review-Weighted $reviewSets.Reclassified)-(Review-Weighted $reviewSets.Reported)),((Review-Weighted $reviewSets.Exact)-(Review-Weighted $reviewSets.Reclassified)),((Review-Weighted $reviewSets.Corrected)-(Review-Weighted $reviewSets.Exact)),((Review-Weighted $reviewSets.Corrected)-(Review-Weighted $reviewSets.Reported))
'WEIGHTED EXACT|{0:N9}' -f $weightedExact
'WEIGHTED ROUNDED|{0:N2}' -f $weightedRounded
$changedScheduleLabel=if ($changedSchedules.Count -eq 0) { 'None' } else { $changedSchedules -join ',' }
'CHANGED SCHEDULES|{0}' -f $changedScheduleLabel
Write-Output 'JSON PARSE|Pass; 5 rows; exact fields and table match'
Write-Output 'JSON'
$jsonText
