$ErrorActionPreference = 'Stop'

# Refute-stage independent recomputation. Monetary inputs are USD billions except
# shares (millions) and per-share values. Forecast driver arrays are loaded from
# 03-model-dcf.ps1, but no modeled schedule, cash flow, discount factor, terminal
# value or valuation result is reused.

$known = [decimal]1.10 * [decimal]1.10
if ($known -ne [decimal]1.21) { throw 'Decimal arithmetic test failed' }

# Reported baseline inputs (USD millions): FY2025 + 9M26 - 9M25.
$baseline = [ordered]@{
    Revenue = @([decimal]1944,[decimal]1847,[decimal]1266)
    NetIncome = @([decimal]-2822,[decimal]-1963,[decimal]-1996)
    DA = @([decimal]215,[decimal]190,[decimal]148)
    Capex = @([decimal]192,[decimal]146,[decimal]153)
    WorkingCapitalInvestment = @([decimal]-233,[decimal]1279,[decimal]1326)
}

$ValuationDateAudit = [datetime]'2026-11-09'
$Treasury10YAudit = [decimal]0.0488
$PreviousMonthERP = [decimal]0.0420
$LatestERP = [decimal]0.0441
$OriginalRate = $Treasury10YAudit + $PreviousMonthERP
$CorrectedRate = $Treasury10YAudit + $LatestERP
$OriginalShares = [decimal]442.620975
$CorrectedShares = [decimal]428.620975 # cover shares + Q3 incremental equity awards; notes refinanced
$ExcessAssetsAudit = [decimal]5.976
$DebtAudit = [decimal]3.549
$BookEquityAudit = [decimal]6.837
$InvestedCapitalAudit = $DebtAudit + $BookEquityAudit - $ExcessAssetsAudit
$BorrowShareAudit = $DebtAudit / $InvestedCapitalAudit
$OperatingCashAudit = [decimal]2.000
$NWC0Audit = [decimal]0.145
$FixedAssets0Audit = $InvestedCapitalAudit - $OperatingCashAudit - $NWC0Audit
$TermDebt0Audit = [decimal]0.591
$Convert0Audit = [decimal]2.958
$ConvertPrincipalAudit = [decimal]3.000
$DebtRateAudit = [decimal]0.0923
$TaxRateAudit = [decimal]0.21
$ForeignTaxFloorAudit = [decimal]0.005
$FederalNOL0Audit = [decimal]4.100
$ConvertMaturity = [datetime]'2032-03-01'
$Period6End = $ValuationDateAudit.AddYears(6)
$PostMaturityFractionP6 = [decimal](($Period6End-$ConvertMaturity).Days) / [decimal]365

# Reuse only the declared commercial and operating driver arrays.
$priorOutput = . "$PSScriptRoot\03-model-dcf.ps1"
$DriverInputs = @($Outcomes)
Remove-Variable priorOutput

function Invoke-AuditOutcome {
    param(
        [pscustomobject]$InputOutcome,
        [decimal]$Rate,
        [decimal]$Shares,
        [bool]$RefinanceConvertible,
        [bool]$CashSettleConvertible,
        [bool]$FadeCapex,
        [bool]$HoldP6Ratios = $false,
        [decimal]$SensitivityBaseRate = [decimal]0
    )

    $rows = [System.Collections.Generic.List[object]]::new()
    $nwcPrev = $NWC0Audit
    $fixedPrev = $FixedAssets0Audit
    $termDebt = $TermDebt0Audit
    $convert = $Convert0Audit
    $nol = $FederalNOL0Audit
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $positiveStreak = 0

    # Required P10 reinvestment consistent with terminal g/RONIC, used to fade
    # capex during P7-P10 rather than introducing a discontinuity after P10.
    $revenue9 = $InputOutcome.Covid[8]+$InputOutcome.RSV[8]+$InputOutcome.Flu[8]+$InputOutcome.Intismeran[8]+$InputOutcome.Alternative[8]+$InputOutcome.Other[8]
    $revenue10 = $InputOutcome.Covid[9]+$InputOutcome.RSV[9]+$InputOutcome.Flu[9]+$InputOutcome.Intismeran[9]+$InputOutcome.Alternative[9]+$InputOutcome.Other[9]
    $ebit10 = $revenue10*([decimal]1-$InputOutcome.CostRatio[9])-$InputOutcome.RD[9]-$InputOutcome.SGA[9]
    $nopat10 = $ebit10*([decimal]1-$TaxRateAudit)
    $capitalRate = if ($SensitivityBaseRate -ne 0) { $SensitivityBaseRate } else { $Rate }
    $requiredNetInvestment10 = if ($InputOutcome.TerminalGrowth -eq 0) {[decimal]0} else {$nopat10*$InputOutcome.TerminalGrowth/$capitalRate}
    $wcInvestment10 = $InputOutcome.NWCRatio*($revenue10-$revenue9)
    $targetCapex10 = $InputOutcome.DA[9]+$requiredNetInvestment10-$wcInvestment10
    if ($targetCapex10 -lt 0) { $targetCapex10=[decimal]0 }

    for ($i=0; $i -lt 10; $i++) {
        $p=$i+1
        if ($InputOutcome.DistressPeriod -gt 0 -and $p -gt $InputOutcome.DistressPeriod) {
            $discountFactor *= ([decimal]1+$Rate)
            $rows.Add([pscustomobject]@{P=$p; Revenue=0; EBIT=0; Interest=0; Tax=0; NetIncome=0; DA=0; Capex=0; WCInv=0; OtherReinv=0; NetInvestment=0; NetBorrowing=0; OwnerCash=0; PV=0; NWC=0; FixedAssets=0; InvestedCapital=0; Debt=0; TwoYearPositive=0; AssignmentPass=1})
            continue
        }

        $revenue=$InputOutcome.Covid[$i]+$InputOutcome.RSV[$i]+$InputOutcome.Flu[$i]+$InputOutcome.Intismeran[$i]+$InputOutcome.Alternative[$i]+$InputOutcome.Other[$i]
        $costRatio=$InputOutcome.CostRatio[$i]
        $rd=$InputOutcome.RD[$i]
        $sga=$InputOutcome.SGA[$i]
        $da=$InputOutcome.DA[$i]
        $capex=$InputOutcome.Capex[$i]
        $otherReinv=$InputOutcome.OtherReinvestment[$i]
        if($HoldP6Ratios -and $i -ge 6 -and $InputOutcome.DistressPeriod -eq 0){
            $revenue6=$InputOutcome.Covid[5]+$InputOutcome.RSV[5]+$InputOutcome.Flu[5]+$InputOutcome.Intismeran[5]+$InputOutcome.Alternative[5]+$InputOutcome.Other[5]
            $costRatio=$InputOutcome.CostRatio[5]
            $rd=$revenue*($InputOutcome.RD[5]/$revenue6)
            $sga=$revenue*($InputOutcome.SGA[5]/$revenue6)
            $da=$revenue*($InputOutcome.DA[5]/$revenue6)
            $capex=$revenue*($InputOutcome.Capex[5]/$revenue6)
            $otherReinv=$revenue*($InputOutcome.OtherReinvestment[5]/$revenue6)
        }
        $ebit=$revenue*([decimal]1-$costRatio)-$rd-$sga
        if ($FadeCapex -and $InputOutcome.DistressPeriod -eq 0 -and $p -ge 7) {
            $fadeStep=[decimal]($p-6)/[decimal]4
            $capex=$InputOutcome.Capex[5]+$fadeStep*($targetCapex10-$InputOutcome.Capex[5])
        }
        $interest=$termDebt*$DebtRateAudit
        if ($RefinanceConvertible) {
            if ($p -eq 6) { $interest += $convert*$DebtRateAudit*$PostMaturityFractionP6 }
            elseif ($p -gt 6) { $interest += $convert*$DebtRateAudit }
        }
        $pretax=$ebit-$interest
        $foreignTax=$revenue*$ForeignTaxFloorAudit
        $federalTax=[decimal]0
        if ($pretax -gt 0) {
            $maxUse=$pretax*[decimal]0.80
            $use=if($nol -lt $maxUse){$nol}else{$maxUse}
            $federalTax=($pretax-$use)*$TaxRateAudit
            $nol-=$use
        } else {
            $nol+=-$pretax
        }
        $tax=$foreignTax+$federalTax
        $netIncome=$pretax-$tax
        $nwc=$revenue*$InputOutcome.NWCRatio
        $wcInvestment=$nwc-$nwcPrev
        $netInvestment=$capex-$da+$wcInvestment+$otherReinv
        $operatingNetBorrowing=$BorrowShareAudit*$netInvestment
        if (($termDebt+$operatingNetBorrowing) -lt 0) { $operatingNetBorrowing=-$termDebt }
        $netBorrowing=$operatingNetBorrowing
        if ($CashSettleConvertible -and $p -eq 6) {
            $netBorrowing-=$ConvertPrincipalAudit
        }
        $ownerCash=$netIncome+$da-$capex-$wcInvestment-$otherReinv+$netBorrowing

        $fixed=$fixedPrev+$capex-$da+$otherReinv
        $investedCapital=$OperatingCashAudit+$nwc+$fixed
        $termDebtEnd=$termDebt+$operatingNetBorrowing
        if ((-not $RefinanceConvertible) -and $p -eq 6) { $convert=[decimal]0 }
        $debtEnd=$termDebtEnd+$convert
        $discountFactor*=([decimal]1+$Rate)
        $presentValue=$ownerCash/$discountFactor
        $pvExplicit+=$presentValue
        if($ownerCash -gt 0){$positiveStreak++}else{$positiveStreak=0}
        $twoYearPositive=if($positiveStreak -ge 2){1}else{0}
        $assignmentPass=switch($InputOutcome.Id){
            'O1' {if($InputOutcome.Melanoma[$i] -eq 1 -and $InputOutcome.SecondTumor[$i] -eq 1){1}else{0}}
            'O2' {if($p -ge 8 -and $InputOutcome.Melanoma[$i] -eq 1 -and $InputOutcome.SecondTumor[$i] -eq 0){1}else{0}}
            'O3' {if($p -ge 8 -and $InputOutcome.AltApproval[$i] -eq 1 -and $InputOutcome.AltRecurring[$i] -eq 1){1}else{0}}
            'O4' {if($p -ge 8 -and $twoYearPositive -eq 1 -and $InputOutcome.VaccineFranchises[$i] -ge 3 -and $InputOutcome.ExternalFunding[$i] -eq 0){1}else{0}}
            'O5' {if($p -ge 8){1}else{0}}
            'O6' {if($p -ge $InputOutcome.DistressPeriod){1}else{0}}
        }
        $rows.Add([pscustomobject]@{P=$p; Revenue=$revenue; EBIT=$ebit; Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; WCInv=$wcInvestment; OtherReinv=$otherReinv; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; PV=$presentValue; NWC=$nwc; FixedAssets=$fixed; InvestedCapital=$investedCapital; Debt=$debtEnd; TwoYearPositive=$twoYearPositive; AssignmentPass=$assignmentPass})
        $nwcPrev=$nwc
        $fixedPrev=$fixed
        $termDebt=$termDebtEnd
        if($InputOutcome.DistressPeriod -gt 0 -and $p -eq $InputOutcome.DistressPeriod){$termDebt=0;$convert=0}
    }

    $terminal=$null
    $pvTerminal=[decimal]0
    if($InputOutcome.DistressPeriod -eq 0){
        $last=$rows[9]
        $g=$InputOutcome.TerminalGrowth
        $revenue11=$last.Revenue*([decimal]1+$g)
        $margin10=$last.EBIT/$last.Revenue
        $ebit11=$revenue11*$margin10
        $nopat10Terminal=$last.EBIT*([decimal]1-$TaxRateAudit)
        $netInvestment11=if($g -eq 0){[decimal]0}else{$nopat10Terminal*$g/$capitalRate}
        $wcInvestment11=$InputOutcome.NWCRatio*($revenue11-$last.Revenue)
        $da11=$last.DA*([decimal]1+$g)
        $capex11=$da11+$netInvestment11-$wcInvestment11
        $otherReinv11=[decimal]0
        if($capex11 -lt 0){$capex11=0;$otherReinv11=$netInvestment11-$wcInvestment11+$da11}
        $netBorrowing11=$BorrowShareAudit*$netInvestment11
        $interest11=$termDebt*$DebtRateAudit
        if($RefinanceConvertible){$interest11+=$convert*$DebtRateAudit}
        $netIncome11=($ebit11-$interest11)*([decimal]1-$TaxRateAudit)
        $ownerCash11=$netIncome11+$da11-$capex11-$wcInvestment11-$otherReinv11+$netBorrowing11
        $terminalValue=$ownerCash11/($Rate-$g)
        $pvTerminal=$terminalValue/$discountFactor
        $terminal=[pscustomobject]@{Revenue=$revenue11; EBITMargin=$margin10; NOPAT10=$nopat10Terminal; NetInvestment=$netInvestment11; DA=$da11; Capex=$capex11; WCInv=$wcInvestment11; Interest=$interest11; OwnerCash=$ownerCash11; TerminalValue=$terminalValue; PV=$pvTerminal; RONIC=if($netInvestment11 -ne 0){$g/($netInvestment11/$nopat10Terminal)}else{0}}
    }
    $pvOperating=$pvExplicit+$pvTerminal
    $unfloored=$pvOperating+$ExcessAssetsAudit
    $equity=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    $perShare=$equity*[decimal]1000/$Shares
    [pscustomobject]@{Id=$InputOutcome.Id; Probability=$InputOutcome.Probability; Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; PVOperating=$pvOperating; Unfloored=$unfloored; PerShare=$perShare; TargetCapex10=$targetCapex10}
}

function Invoke-Case {
    param([string]$Name,[decimal]$Rate,[decimal]$Shares,[bool]$RefinanceConvertible,[bool]$CashSettleConvertible,[bool]$FadeCapex,[bool]$HoldP6Ratios=$false,[decimal]$SensitivityBaseRate=[decimal]0)
    $case=[ordered]@{}
    [decimal]$weighted=0
    foreach($input in $DriverInputs){
        $result=Invoke-AuditOutcome -InputOutcome $input -Rate $Rate -Shares $Shares -RefinanceConvertible $RefinanceConvertible -CashSettleConvertible $CashSettleConvertible -FadeCapex $FadeCapex -HoldP6Ratios $HoldP6Ratios -SensitivityBaseRate $SensitivityBaseRate
        $case[$input.Id]=$result
        $weighted+=$input.Probability*$result.PerShare
    }
    [pscustomobject]@{Name=$Name; Results=$case; Weighted=$weighted}
}

$modeled=Invoke-Case -Name 'Modeled independently' -Rate $OriginalRate -Shares $OriginalShares -RefinanceConvertible $false -CashSettleConvertible $false -FadeCapex $false
$rateCorrected=Invoke-Case -Name 'Rate corrected' -Rate $CorrectedRate -Shares $OriginalShares -RefinanceConvertible $false -CashSettleConvertible $false -FadeCapex $false
$fadeCorrected=Invoke-Case -Name 'Rate and fade corrected' -Rate $CorrectedRate -Shares $OriginalShares -RefinanceConvertible $false -CashSettleConvertible $false -FadeCapex $true
$fullyCorrected=Invoke-Case -Name 'Fully corrected' -Rate $CorrectedRate -Shares $CorrectedShares -RefinanceConvertible $false -CashSettleConvertible $true -FadeCapex $true
$preFadeAudit=Invoke-Case -Name 'P6 ratios held' -Rate $OriginalRate -Shares $OriginalShares -RefinanceConvertible $false -CashSettleConvertible $false -FadeCapex $false -HoldP6Ratios $true

# Correct rate sensitivities hold terminal economics (reinvestment/RONIC) at the
# corrected base-rate assumption; only the discount rate changes.
$sensitivityLow=Invoke-Case -Name 'r minus 100bp' -Rate ($CorrectedRate-[decimal]0.01) -Shares $CorrectedShares -RefinanceConvertible $false -CashSettleConvertible $true -FadeCapex $true -SensitivityBaseRate $CorrectedRate
$sensitivityHigh=Invoke-Case -Name 'r plus 100bp' -Rate ($CorrectedRate+[decimal]0.01) -Shares $CorrectedShares -RefinanceConvertible $false -CashSettleConvertible $true -FadeCapex $true -SensitivityBaseRate $CorrectedRate
$flawedSensitivityLow=Invoke-Case -Name 'flawed r minus 100bp' -Rate ($CorrectedRate-[decimal]0.01) -Shares $CorrectedShares -RefinanceConvertible $false -CashSettleConvertible $true -FadeCapex $true
$flawedSensitivityHigh=Invoke-Case -Name 'flawed r plus 100bp' -Rate ($CorrectedRate+[decimal]0.01) -Shares $CorrectedShares -RefinanceConvertible $false -CashSettleConvertible $true -FadeCapex $true

$probabilitySum=[decimal]0
$validationCount=0
$reportedPreFadeById=@{}
foreach($summaryRow in $Summary){$reportedPreFadeById[$summaryRow.ID]=[decimal]$summaryRow.PreFadeRatios}
foreach($input in $DriverInputs){
    $probabilitySum+=$input.Probability
    $oldDifference=$modeled.Results[$input.Id].PerShare-$Results[$input.Id].PerShare
    if($oldDifference -lt 0){$oldDifference=-$oldDifference}
    if($oldDifference -gt [decimal]0.000000000001){throw "Independent recomputation mismatch $($input.Id): $oldDifference"}
    $reportedPreFade=$reportedPreFadeById[$input.Id]
    $preFadeDifference=$preFadeAudit.Results[$input.Id].PerShare-$reportedPreFade
    if($preFadeDifference -lt 0){$preFadeDifference=-$preFadeDifference}
    if($preFadeDifference -gt [decimal]0.000000000001){throw "Pre-fade mismatch $($input.Id): $preFadeDifference"}
    foreach($row in $fullyCorrected.Results[$input.Id].Rows){
        $bridge=$row.NetIncome+$row.DA-$row.Capex-$row.WCInv-$row.OtherReinv+$row.NetBorrowing
        $difference=$bridge-$row.OwnerCash;if($difference -lt 0){$difference=-$difference}
        if($difference -gt [decimal]0.000000000001){throw "Bridge mismatch $($input.Id) P$($row.P)"}
        $balance=$OperatingCashAudit+$row.NWC+$row.FixedAssets
        if($row.InvestedCapital -ne 0){$difference=$balance-$row.InvestedCapital;if($difference -lt 0){$difference=-$difference};if($difference -gt [decimal]0.000000000001){throw "Balance mismatch $($input.Id) P$($row.P)"}}
        $validationCount++
    }
}
if($probabilitySum -ne [decimal]1){throw "Probability sum $probabilitySum"}

"DECIMAL_TEST=$known"
"RATE original=$OriginalRate corrected=$CorrectedRate latestERP=$LatestERP"
"SHARES original=$OriginalShares corrected=$CorrectedShares"
"IC=$InvestedCapitalAudit L=$BorrowShareAudit P6_REFI_FRACTION=$PostMaturityFractionP6"
"VALIDATION independent_model_match=PASS owner_cash_and_balance_rows=$validationCount probability_sum=$probabilitySum"
"BASELINE"
foreach($key in $baseline.Keys){$x=$baseline[$key];$ttm=$x[0]+$x[1]-$x[2];"$key FY25=$($x[0]) 9M26=$($x[1]) 9M25=$($x[2]) TTM=$ttm"}
$mechanicalTTMOwnerCash=[decimal]-2789+[decimal]257-[decimal]185-([decimal]-280)+[decimal]3600
"TTM_OWNER_CASH mechanical=$mechanicalTTMOwnerCash = -2789 + 257 - 185 - (-280) + 3600"
"CASES"
foreach($id in @('O1','O2','O3','O4','O5','O6')){
    [pscustomobject]@{
        ID=$id
        Modeled=$modeled.Results[$id].PerShare
        RateCorrected=$rateCorrected.Results[$id].PerShare
        FadeCorrected=$fadeCorrected.Results[$id].PerShare
        FullyCorrected=$fullyCorrected.Results[$id].PerShare
        RateEffect=$rateCorrected.Results[$id].PerShare-$modeled.Results[$id].PerShare
        FadeEffect=$fadeCorrected.Results[$id].PerShare-$rateCorrected.Results[$id].PerShare
        ConvertShareEffect=$fullyCorrected.Results[$id].PerShare-$fadeCorrected.Results[$id].PerShare
        SensMinus100=$sensitivityLow.Results[$id].PerShare
        SensPlus100=$sensitivityHigh.Results[$id].PerShare
    } | ConvertTo-Csv -NoTypeInformation | Select-Object -Skip 1
}
"WEIGHTED modeled=$($modeled.Weighted) rate=$($rateCorrected.Weighted) fade=$($fadeCorrected.Weighted) full=$($fullyCorrected.Weighted) rateEffect=$($rateCorrected.Weighted-$modeled.Weighted) fadeEffect=$($fadeCorrected.Weighted-$rateCorrected.Weighted) convertShareEffect=$($fullyCorrected.Weighted-$fadeCorrected.Weighted)"
"CORRECTED_SUMMARY"
foreach($id in @('O1','O2','O3','O4','O5','O6')){
    $x=$fullyCorrected.Results[$id]
    $last=$x.Rows[9]
    [pscustomobject]@{ID=$id;PVExplicit=$x.PVExplicit;PVTerminal=$x.PVTerminal;Unfloored=$x.Unfloored;PerShare=$x.PerShare;P10OwnerCash=$last.OwnerCash;P10Capex=$last.Capex;TargetCapex10=$x.TargetCapex10;P8Pass=$x.Rows[7].AssignmentPass;P10Pass=$x.Rows[9].AssignmentPass;TerminalOwnerCash=if($null -eq $x.Terminal){0}else{$x.Terminal.OwnerCash};TerminalRONIC=if($null -eq $x.Terminal){0}else{$x.Terminal.RONIC}} | ConvertTo-Csv -NoTypeInformation | Select-Object -Skip 1
}
"CORRECTED_OWNER_CASH"
foreach($id in @('O1','O2','O3','O4','O5','O6')){"$id="+(($fullyCorrected.Results[$id].Rows | ForEach-Object {$_.OwnerCash.ToString('0.000000')}) -join ',')}
"CORRECTED_P10_BRIDGE"
foreach($id in @('O1','O2','O3','O4','O5')){
    $x=$fullyCorrected.Results[$id].Rows[9]
    $zeroBorrowOwnerCash=$x.NetIncome+$x.DA-$x.Capex-$x.WCInv-$x.OtherReinv
    [pscustomobject]@{ID=$id;NetIncome=$x.NetIncome;DA=$x.DA;Capex=$x.Capex;WCInv=$x.WCInv;OtherReinv=$x.OtherReinv;NetBorrowing=$x.NetBorrowing;OwnerCash=$x.OwnerCash;ZeroBorrowOwnerCash=$zeroBorrowOwnerCash;ZeroBorrowMargin=$zeroBorrowOwnerCash/$x.Revenue} | ConvertTo-Csv -NoTypeInformation | Select-Object -Skip 1
}
"SENSITIVITY_FORMULA_EFFECT"
foreach($id in @('O1','O2','O3','O4','O5','O6')){
    [pscustomobject]@{ID=$id;CorrectMinus100=$sensitivityLow.Results[$id].PerShare;FlawedMinus100=$flawedSensitivityLow.Results[$id].PerShare;CorrectionMinus100=$sensitivityLow.Results[$id].PerShare-$flawedSensitivityLow.Results[$id].PerShare;CorrectPlus100=$sensitivityHigh.Results[$id].PerShare;FlawedPlus100=$flawedSensitivityHigh.Results[$id].PerShare;CorrectionPlus100=$sensitivityHigh.Results[$id].PerShare-$flawedSensitivityHigh.Results[$id].PerShare} | ConvertTo-Csv -NoTypeInformation | Select-Object -Skip 1
}
function Get-WeightedValue($caseObject){
    [decimal]$total=0
    foreach($driver in $DriverInputs){$total+=$driver.Probability*$caseObject.Results[$driver.Id].PerShare}
    return $total
}
$correctLowWeighted=Get-WeightedValue $sensitivityLow
$flawedLowWeighted=Get-WeightedValue $flawedSensitivityLow
$correctHighWeighted=Get-WeightedValue $sensitivityHigh
$flawedHighWeighted=Get-WeightedValue $flawedSensitivityHigh
"SENSITIVITY_WEIGHTED correctMinus=$correctLowWeighted flawedMinus=$flawedLowWeighted correctionMinus=$($correctLowWeighted-$flawedLowWeighted) correctPlus=$correctHighWeighted flawedPlus=$flawedHighWeighted correctionPlus=$($correctHighWeighted-$flawedHighWeighted)"
"P6_RATIO_SENSITIVITY"
foreach($id in @('O1','O2','O3','O4','O5','O6')){"$id=$($preFadeAudit.Results[$id].PerShare)"}
"CORRECTED_TERMINAL"
foreach($id in @('O1','O2','O3','O4','O5')){
    $x=$fullyCorrected.Results[$id].Terminal
    [pscustomobject]@{ID=$id;Revenue=$x.Revenue;EBITMargin=$x.EBITMargin;DA=$x.DA;Capex=$x.Capex;WCInv=$x.WCInv;NetInvestment=$x.NetInvestment;Interest=$x.Interest;OwnerCash=$x.OwnerCash;PVTerminal=$x.PV;RONIC=$x.RONIC} | ConvertTo-Csv -NoTypeInformation | Select-Object -Skip 1
}
"CAPEX_FADE_P7_P10"
foreach($id in @('O1','O2','O3','O4','O5')){"$id="+(($fullyCorrected.Results[$id].Rows[6..9] | ForEach-Object {$_.Capex.ToString('0.000000')}) -join ',')}
