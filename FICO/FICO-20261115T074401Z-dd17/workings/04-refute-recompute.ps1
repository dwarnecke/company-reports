# FICO stage 04 refutation: independent reconstruction and staged corrections.
# Valuation date: 2026-11-15. Units: USD millions except shares, ratios and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic control.
$decimalTest = [decimal]1.10 * [decimal]1.10
if ($decimalTest -ne [decimal]1.21) { throw "Decimal arithmetic test failed: $decimalTest" }

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }

# Rate and valuation constants, independently re-entered from the cited primary data.
$valuationDate = [datetime]'2026-11-15'
$treasury10y = D '.0515'
$erp = D '.0441'
$r = $treasury10y + $erp
$shares = D '21.493929'
$excessAssets = D '154.023'

# FY2026 baseline and recheck against Q3 year-to-date plus Q4.
$fyRevenue = D '2534.873'; $ytdRevenue = D '1877.824'; $q4Revenue = D '657.049'
$fyNetIncome = D '834.967'; $ytdNetIncome = D '660.003'; $q4NetIncome = D '174.964'
$fyDa = D '16.718'; $ytdDa = D '12.123'; $q4Da = D '4.595'
$fyCapex = D '37.690'; $ytdCapex = D '27.846'; $q4Capex = D '9.844'
$fyWcInvestment = D '-51.216'

# Exact September 30 balance-sheet reconstruction.
$assets = D '2075.022'
$cash = D '217.599'; $minimumOperatingCash = D '100.000'; $excessCash = $cash-$minimumOperatingCash
$marketableSecurities = D '51.714'
$equitySaleAssetAfterTax = D '36.424'
$accountsPayable = D '34.672'
$accruedComp = D '122.267'
$otherAccrued = D '203.181'
$deferredRevenue = D '222.074'
$operatingLeaseLiability = D '18.816'
$otherLiabilities = D '88.119'
$interestPayable = D '52.269'
$currentFinanceLease = D '2.485'
$noncurrentFinanceLease = D '.492'
$financeLeaseBook = $currentFinanceLease+$noncurrentFinanceLease
$allSixLiabilityLines = $accountsPayable+$accruedComp+$otherAccrued+$deferredRevenue+$operatingLeaseLiability+$otherLiabilities
$operatingLiabilitiesCorrect = $allSixLiabilityLines-$interestPayable-$financeLeaseBook

# Balance-sheet debt is carrying debt plus reported finance-lease liabilities.
$currentDebtCarrying = D '337.500'
$longDebtCarrying = D '4921.604'
$debtBook = $currentDebtCarrying+$longDebtCarrying+$financeLeaseBook

# Contractual debt used solely for the legal covenant numerator.
$termRevolverNotesPrincipal = D '5285.000'
$covenantDebt = $termRevolverNotesPrincipal+$financeLeaseBook
$unamortizedDebtDifference = $covenantDebt-$debtBook

# Capital bases used to isolate each correction in ledger order.
$icOriginal = $assets-$excessCash-$marketableSecurities-$equitySaleAssetAfterTax-(D '689.929')
$icR1 = $assets-$excessCash-$marketableSecurities-$equitySaleAssetAfterTax-$allSixLiabilityLines
$icR3 = $assets-$excessCash-$equitySaleAssetAfterTax-$operatingLiabilitiesCorrect

# Model operating inputs.
$scores0 = D '1652.222'; $software0 = D '882.651'
$normalizedOperatingIncome0 = D '1357.987'; $da0 = D '16.718'; $currentLeverage = D '3.29'
$knownP1LiabilityPayments = (D '65.000')+(D '22.794')
$normalizedOwnerCash = D '807.581'; $stubDays = D '46'
$stubDebtReduction = $normalizedOwnerCash*$stubDays/(D '365')
$interestRates = @((D '.0564'),(D '.0625'),(D '.0625'),(D '.0625'),(D '.0625'),(D '.0625'),(D '.0625'),(D '.0625'),(D '.0625'),(D '.0625'))

function New-Outcome {
    param([string]$Id,[string]$Name,[decimal]$Probability,[decimal[]]$ScoresGrowth,[decimal[]]$SoftwareGrowth,
          [decimal[]]$Margin,[decimal[]]$Da,[decimal[]]$Capex,[decimal[]]$Wc,[decimal[]]$Other,[decimal]$G)
    [pscustomobject]@{Id=$Id;Name=$Name;Probability=$Probability;ScoresGrowth=$ScoresGrowth;SoftwareGrowth=$SoftwareGrowth;
        Margin=$Margin;Da=$Da;Capex=$Capex;Wc=$Wc;Other=$Other;G=$G}
}

$outcomes = @(
 New-Outcome 'O1' 'Standard renewal' (D '.26') @((D '.09'),(D '.09'),(D '.08'),(D '.08'),(D '.08'),(D '.07'),(D '.06'),(D '.05'),(D '.045'),(D '.045')) @((D '.11'),(D '.11'),(D '.11'),(D '.10'),(D '.10'),(D '.08'),(D '.07'),(D '.06'),(D '.055'),(D '.05')) @((D '.545'),(D '.555'),(D '.565'),(D '.575'),(D '.585'),(D '.59'),(D '.595'),(D '.60'),(D '.60'),(D '.60')) @((D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006')) @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) @((D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) @((D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005')) (D '.035')
 New-Outcome 'O2' 'Dual standard' (D '.47') @((D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.025'),(D '.03'),(D '.03'),(D '.032')) @((D '.10'),(D '.10'),(D '.10'),(D '.10'),(D '.10'),(D '.07'),(D '.06'),(D '.05'),(D '.045'),(D '.04')) @((D '.52'),(D '.52'),(D '.52'),(D '.52'),(D '.52'),(D '.525'),(D '.53'),(D '.535'),(D '.54'),(D '.54')) @((D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.006')) @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) @((D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012')) @((D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005')) (D '.035')
 New-Outcome 'O3' 'Software counterweight' (D '.16') @((D '-.07'),(D '-.07'),(D '-.07'),(D '-.07'),(D '-.07'),(D '0'),(D '.01'),(D '.02'),(D '.025'),(D '.03')) @((D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.14'),(D '.09'),(D '.08'),(D '.07'),(D '.06'),(D '.05')) @((D '.49'),(D '.46'),(D '.43'),(D '.41'),(D '.40'),(D '.41'),(D '.42'),(D '.43'),(D '.44'),(D '.45')) @((D '.008'),(D '.008'),(D '.009'),(D '.009'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) @((D '.018'),(D '.018'),(D '.019'),(D '.019'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) @((D '.013'),(D '.013'),(D '.014'),(D '.014'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) @((D '.006'),(D '.006'),(D '.006'),(D '.006'),(D '.007'),(D '.007'),(D '.007'),(D '.007'),(D '.007'),(D '.007')) (D '.035')
 New-Outcome 'O4' 'Bureau displacement' (D '.10') @((D '-.12'),(D '-.12'),(D '-.12'),(D '-.12'),(D '-.12'),(D '-.02'),(D '-.015'),(D '-.01'),(D '-.005'),(D '0')) @((D '.04'),(D '.04'),(D '.04'),(D '.04'),(D '.04'),(D '.035'),(D '.03'),(D '.025'),(D '.0225'),(D '.02')) @((D '.45'),(D '.39'),(D '.34'),(D '.30'),(D '.28'),(D '.29'),(D '.30'),(D '.31'),(D '.32'),(D '.33')) @((D '.010'),(D '.010'),(D '.011'),(D '.011'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012'),(D '.012')) @((D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) @((D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) @((D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005')) (D '.015')
)

function Get-Scenario {
    param([pscustomobject]$Outcome,[decimal]$DebtAtFye,[decimal]$InvestedCapital,[ValidateSet('GrossWrong','NetCorrect')][string]$CovenantMode,[switch]$HoldPreFade,[switch]$NoBorrow)

    $taxRate=D '.26'; $scores=$scores0; $software=$software0
    $openingDebt=$DebtAtFye-$stubDebtReduction
    $openingCovenantDebt = if ($CovenantMode -eq 'NetCorrect') { $covenantDebt-$stubDebtReduction } else { $openingDebt }
    $openingCapital=$InvestedCapital; $discountFactor=D '1'; $pvFlows=D '0'; $rows=@()
    $financingShare=$DebtAtFye/$InvestedCapital

    $wrongFactor=($DebtAtFye/$currentLeverage)/($normalizedOperatingIncome0+$da0)
    $reportedCovenantEbitda=($covenantDebt-$cash-$marketableSecurities)/$currentLeverage
    $correctFactor=$reportedCovenantEbitda/($normalizedOperatingIncome0+$da0)
    $ebitdaFactor=if($CovenantMode -eq 'NetCorrect'){$correctFactor}else{$wrongFactor}

    for($i=0;$i -lt 10;$i++){
        $period=$i+1
        if($i -eq 0){
            $sFy=$scores0*(1+$Outcome.ScoresGrowth[0]); $scores=(D '10.5')/(D '12')*$sFy+(D '1.5')/(D '12')*$sFy*(1+$Outcome.ScoresGrowth[1])
            $wFy=$software0*(1+$Outcome.SoftwareGrowth[0]); $software=(D '10.5')/(D '12')*$wFy+(D '1.5')/(D '12')*$wFy*(1+$Outcome.SoftwareGrowth[1])
        } else { $scores=$scores*(1+$Outcome.ScoresGrowth[$i]); $software=$software*(1+$Outcome.SoftwareGrowth[$i]) }
        $revenue=$scores+$software
        $j=if($HoldPreFade -and $i -ge 5){4}else{$i}
        $opIncome=$revenue*$Outcome.Margin[$j]
        $interest=$openingDebt*$interestRates[$i]
        $pretax=$opIncome-$interest; $tax=if($pretax -gt 0){$pretax*$taxRate}else{D '0'}; $ni=$pretax-$tax
        $da=$revenue*$Outcome.Da[$j]; $capex=$revenue*$Outcome.Capex[$j]; $wc=$revenue*$Outcome.Wc[$j]
        if($period -eq 1){$wc+=$knownP1LiabilityPayments}
        $other=$revenue*$Outcome.Other[$j]; $netInvestment=$capex-$da+$wc+$other
        $desired=$financingShare*$netInvestment; $ceiling=if($period -eq 1){D '4'}else{D '3.5'}
        $covenantEbitda=($opIncome+$da)*$ebitdaFactor
        if($CovenantMode -eq 'NetCorrect'){
            $capacity=$ceiling*$covenantEbitda+$minimumOperatingCash+$marketableSecurities
            $capacityChange=$capacity-$openingCovenantDebt
        } else {
            $capacity=$ceiling*$covenantEbitda
            $capacityChange=$capacity-$openingDebt
        }
        $netBorrowing=if($NoBorrow){D '0'}elseif($desired -lt $capacityChange){$desired}else{$capacityChange}
        $ownerCash=$ni+$da-$capex-$wc-$other+$netBorrowing
        $endingDebt=$openingDebt+$netBorrowing; $endingCovenantDebt=$openingCovenantDebt+$netBorrowing
        $endingCapital=$openingCapital+$netInvestment
        $openingEquity=$openingCapital-$openingDebt; $endingEquity=$endingCapital-$endingDebt
        $balanceCheck=($endingEquity-$openingEquity)-($ni-$ownerCash)
        $discountFactor=$discountFactor*(1+$r); $pv=$ownerCash/$discountFactor; $pvFlows+=$pv
        $rows += [pscustomobject]@{Period=$period;EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd');Scores=$scores;Software=$software;Revenue=$revenue;Margin=$Outcome.Margin[$j];OperatingIncome=$opIncome;Interest=$interest;Tax=$tax;NetIncome=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;OpeningCapital=$openingCapital;EndingCapital=$endingCapital;OpeningDebt=$openingDebt;EndingDebt=$endingDebt;OpeningEquity=$openingEquity;EndingEquity=$endingEquity;BalanceCheck=$balanceCheck;PV=$pv}
        $openingDebt=$endingDebt; $openingCovenantDebt=$endingCovenantDebt; $openingCapital=$endingCapital
    }

    $j=if($HoldPreFade){4}else{9}; $terminalRevenue=($scores+$software)*(1+$Outcome.G)
    $terminalOpIncome=$terminalRevenue*$Outcome.Margin[$j]; $terminalInterest=$openingDebt*$interestRates[9]
    $terminalPretax=$terminalOpIncome-$terminalInterest; $terminalTax=if($terminalPretax -gt 0){$terminalPretax*$taxRate}else{D '0'}; $terminalNi=$terminalPretax-$terminalTax
    $terminalDa=$terminalRevenue*$Outcome.Da[$j]; $terminalCapex=$terminalRevenue*$Outcome.Capex[$j]; $terminalWc=$terminalRevenue*$Outcome.Wc[$j]; $terminalOther=$terminalRevenue*$Outcome.Other[$j]
    $terminalInvestment=$terminalCapex-$terminalDa+$terminalWc+$terminalOther
    $terminalDesired=$financingShare*$terminalInvestment
    $terminalCovenantEbitda=($terminalOpIncome+$terminalDa)*$ebitdaFactor
    if($CovenantMode -eq 'NetCorrect'){$terminalCapacity=(D '3.5')*$terminalCovenantEbitda+$minimumOperatingCash+$marketableSecurities;$terminalCapacityChange=$terminalCapacity-$openingCovenantDebt}
    else{$terminalCapacity=(D '3.5')*$terminalCovenantEbitda;$terminalCapacityChange=$terminalCapacity-$openingDebt}
    $terminalBorrowing=if($NoBorrow){D '0'}elseif($terminalDesired -lt $terminalCapacityChange){$terminalDesired}else{$terminalCapacityChange}
    $terminalCash=$terminalNi+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalBorrowing
    $terminalValue=$terminalCash/($r-$Outcome.G); $pvTerminal=$terminalValue/$discountFactor
    $equityValue=$pvFlows+$pvTerminal+$excessAssets; $perShare=$equityValue/$shares
    $terminalNopat=$terminalOpIncome*(1-$taxRate); $reinvestmentRate=$terminalInvestment/$terminalNopat; $ronic=$Outcome.G/$reinvestmentRate
    $deltaNopat=$terminalNopat*$Outcome.G; $incrementalRoic=$deltaNopat/$terminalInvestment
    $stockRoic=$terminalNopat/$openingCapital
    [pscustomobject]@{Outcome=$Outcome;Rows=$rows;FinancingShare=$financingShare;CovenantFactor=$ebitdaFactor;PVFlows=$pvFlows;PVTerminal=$pvTerminal;TerminalValue=$terminalValue;EquityValue=$equityValue;PerShare=$perShare;TerminalRevenue=$terminalRevenue;TerminalOpIncome=$terminalOpIncome;TerminalDA=$terminalDa;TerminalCapex=$terminalCapex;TerminalWC=$terminalWc;TerminalOther=$terminalOther;TerminalInvestment=$terminalInvestment;TerminalBorrowing=$terminalBorrowing;TerminalOwnerCash=$terminalCash;TerminalNopat=$terminalNopat;ReinvestmentRate=$reinvestmentRate;Ronic=$ronic;IncrementalRoic=$incrementalRoic;StockRoic=$stockRoic;TerminalOpeningCapital=$openingCapital;TerminalOpeningDebt=$openingDebt}
}

function Get-Set([decimal]$Debt,[decimal]$IC,[string]$Mode,[switch]$HoldPreFade,[switch]$NoBorrow){
    $h=@{}; foreach($o in $outcomes){$h[$o.Id]=Get-Scenario $o $Debt $IC $Mode -HoldPreFade:$HoldPreFade -NoBorrow:$NoBorrow}; $h['O5']=[pscustomobject]@{PerShare=D '0'}; $h
}
function Weighted($set){$v=D '0';foreach($o in $outcomes){$v+=$o.Probability*$set[$o.Id].PerShare};$v}

$original=Get-Set (D '5288.063') $icOriginal 'GrossWrong'
$afterR1=Get-Set (D '5288.063') $icR1 'GrossWrong'
$afterR2=Get-Set $debtBook $icR1 'GrossWrong'
$afterR3=Get-Set $debtBook $icR3 'GrossWrong'
$corrected=Get-Set $debtBook $icR3 'NetCorrect'
$correctedPreFade=Get-Set $debtBook $icR3 'NetCorrect' -HoldPreFade
$correctedNoBorrow=Get-Set $debtBook $icR3 'NetCorrect' -NoBorrow

$probabilitySum=(D '.01');foreach($o in $outcomes){$probabilitySum+=$o.Probability}
if([math]::Abs([double]($probabilitySum-(D '1'))) -gt 1e-9){throw "Probability failure: $probabilitySum"}

Write-Output ("Decimal test {0:N2}; r {1:P4}; probability {2:N9}" -f $decimalTest,$r,$probabilitySum)
Write-Output ("TTM checks: revenue {0:N3} = {1:N3}+{2:N3}; NI {3:N3} = {4:N3}+{5:N3}; D&A {6:N3} = {7:N3}+{8:N3}; capex {9:N3} = {10:N3}+{11:N3}; WC investment {12:N3}" -f $fyRevenue,$ytdRevenue,$q4Revenue,$fyNetIncome,$ytdNetIncome,$q4NetIncome,$fyDa,$ytdDa,$q4Da,$fyCapex,$ytdCapex,$q4Capex,$fyWcInvestment)
Write-Output ("Liability lines {0:N3}; corrected operating liabilities {1:N3}; book debt {2:N3}; covenant debt {3:N3}" -f $allSixLiabilityLines,$operatingLiabilitiesCorrect,$debtBook,$covenantDebt)
Write-Output ("IC original {0:N3}; after typo {1:N3}; corrected classification {2:N3}; L corrected {3:N9}" -f $icOriginal,$icR1,$icR3,($debtBook/$icR3))
Write-Output ("Covenant implied EBITDA {0:N3} = ({1:N3}-{2:N3}-{3:N3})/{4:N2}; correct factor {5:N9}" -f (($covenantDebt-$cash-$marketableSecurities)/$currentLeverage),$covenantDebt,$cash,$marketableSecurities,$currentLeverage,(($covenantDebt-$cash-$marketableSecurities)/$currentLeverage/($normalizedOperatingIncome0+$da0)))

$sets=@([pscustomobject]@{Name='Modeled';Set=$original},[pscustomobject]@{Name='R1';Set=$afterR1},[pscustomobject]@{Name='R2';Set=$afterR2},[pscustomobject]@{Name='R3';Set=$afterR3},[pscustomobject]@{Name='Corrected';Set=$corrected})
foreach($s in $sets){Write-Output ("SET {0} weighted {1:N6}" -f $s.Name,(Weighted $s.Set));foreach($id in @('O1','O2','O3','O4','O5')){Write-Output (" {0} {1:N6}" -f $id,$s.Set[$id].PerShare)}}

Write-Output 'INCREMENTAL EFFECTS'
foreach($pair in @(@('R1',$original,$afterR1),@('R2',$afterR1,$afterR2),@('R3',$afterR2,$afterR3),@('R4',$afterR3,$corrected))){
    Write-Output (" {0} weighted {1:N6}" -f $pair[0],((Weighted $pair[2])-(Weighted $pair[1])))
    foreach($id in @('O1','O2','O3','O4','O5')){Write-Output ("  {0} {1:N6}" -f $id,($pair[2][$id].PerShare-$pair[1][$id].PerShare))}
}

Write-Output 'FINAL SCHEDULES'
foreach($o in $outcomes){
    $x=$corrected[$o.Id]; $maxBalance=D '0'
    Write-Output ("{0}: value {1:N6}; L {2:N9}; PV flows {3:N3}; PV terminal {4:N3}" -f $o.Id,$x.PerShare,$x.FinancingShare,$x.PVFlows,$x.PVTerminal)
    foreach($row in $x.Rows){
        $abs=$row.BalanceCheck;if($abs -lt 0){$abs=-$abs};if($abs -gt $maxBalance){$maxBalance=$abs}
        Write-Output (" {0} Rev {1:N3} OM {2:P2} NI {3:N3} DA {4:N3} Capex {5:N3} WC {6:N3} Other {7:N3} Borrow {8:N3} OCF {9:N3} IC {10:N3} Debt {11:N3} Eq {12:N3} PV {13:N3}" -f $row.EndDate,$row.Revenue,$row.Margin,$row.NetIncome,$row.DA,$row.Capex,$row.WC,$row.Other,$row.NetBorrowing,$row.OwnerCash,$row.EndingCapital,$row.EndingDebt,$row.EndingEquity,$row.PV)
    }
    Write-Output (" terminal Rev {0:N3} NI-derived cash {1:N3} Invest {2:N3} Borrow {3:N3} TV {4:N3}; reinvest {5:P4}; RONIC {6:P4}; incremental-BS RONIC {7:P4}; stock ROIC {8:P4}; max balance error {9:N12}; pre-fade value {10:N6}; no-borrow value {11:N6}" -f $x.TerminalRevenue,$x.TerminalOwnerCash,$x.TerminalInvestment,$x.TerminalBorrowing,$x.TerminalValue,$x.ReinvestmentRate,$x.Ronic,$x.IncrementalRoic,$x.StockRoic,$maxBalance,$correctedPreFade[$o.Id].PerShare,$correctedNoBorrow[$o.Id].PerShare)
}
