param([decimal]$TreasuryOverride=0,[decimal]$FY27Capex=24,[switch]$NoCorrections,[switch]$SummaryOnly,[switch]$WriteOutcomes)
$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
# This file reads only the stated driver inputs. No 02-model output or functions are imported.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$historicalEPS = [decimal]0.25
$initialStubShares = [decimal]5.3
# Q3 FY26 CFO prepared remarks, pp. 6–7: Q4 guide and segment direction.
$guidedStubShares = [decimal]5.44
$reportedQ3DCAI = [decimal]7.320
$q4DCAIGrowthMidpoint = [decimal]0.15
# Q3 FY26 10-Q, financing and investing capex outflows; CFO, prepared remarks p. 7 and Dec 1 UBS.
$reported9mCashCapex = [decimal]10.216 + [decimal]1.618
$guidedFY26GrossCapex = [decimal]20
$judgedFY27GrossCapex = $FY27Capex
$periodOneQ4Start = [datetime]'2026-09-26'
$periodOneFiscalEnd = [datetime]'2026-12-26'
$periodTwoFiscalEnd = [datetime]'2027-12-25'
$fiscal2028End = [datetime]'2028-12-30'
$fiscal2029End = [datetime]'2029-12-29'
$firstAnniversary = $ValuationDate.AddYears(1)
$secondAnniversary = $ValuationDate.AddYears(2)
$thirdAnniversary = $ValuationDate.AddYears(3)
$q4Days = ($periodOneFiscalEnd - $periodOneQ4Start).Days
$pastDays = ($ValuationDate - $periodOneQ4Start).Days
$fiscalDays = ($periodTwoFiscalEnd - $periodOneFiscalEnd).Days
$q4Portion = [decimal]($q4Days - $pastDays)/$q4Days
$fyPortion = [decimal]($firstAnniversary - $periodOneFiscalEnd).Days/$fiscalDays
$oldPortion = [decimal]$pastDays/$q4Days
$oldCashMove = $oldPortion * ($historicalEPS*$initialStubShares + $StubDA - $StubGrossCapex + $StubGrant - $StubWCInvestment - $StubOtherInvestment)
$stubShareCashCorrection = $oldPortion*$historicalEPS*($guidedStubShares-$initialStubShares)
$guidedQ4GrossCapex = $guidedFY26GrossCapex - $reported9mCashCapex
$capexPaidBeforeValuation = ($guidedQ4GrossCapex-$StubGrossCapex)*$oldPortion
$guidedP1GrossCapex = $guidedQ4GrossCapex*$q4Portion+$judgedFY27GrossCapex*$fyPortion
$fy27P2Portion = 1-$fyPortion
# Intel Q3 FY26 CFO prepared remarks, p. 7, in USD bn.
$guidedQ4Minority = [decimal]0.250
$guidedFY27Minority = [decimal]1.100
$guidedFY28Minority = [decimal]1.100
$fy28Days = ($fiscal2028End - $periodTwoFiscalEnd).Days
$fy29Days = ($fiscal2029End - $fiscal2028End).Days
$minorityP1 = $q4Portion*$guidedQ4Minority + $fyPortion*$guidedFY27Minority
$minorityP2 = $guidedFY27Minority*[decimal]($periodTwoFiscalEnd-$firstAnniversary).Days/$fiscalDays +
    $guidedFY28Minority*[decimal]($secondAnniversary-$periodTwoFiscalEnd).Days/$fy28Days
$remainingGuidedMinority = $guidedFY28Minority*[decimal]($fiscal2028End-$secondAnniversary).Days/$fy28Days
$fy29P3Portion = [decimal]($thirdAnniversary-$fiscal2028End).Days/$fy29Days
$debtStart = $DebtReported + $FinanceLeaseProxy
$grossLiabilities = $ReportedAssets - $ReportedBookEquity
$tradeCapital = $TradeReceivables + $Inventory - ($Payables + $CompensationAccrual + $CustomerDeposits)
$cashReserve = $OperatingCash + $RingFencedCash
$grossExcessCash = $CashAndShortInvestments - $cashReserve
$operatingAssets = $ReportedAssets - $grossExcessCash - $TaxClaimsBook - $EquityInvestmentsBook - $SLPReceivable
$operatingLiab = $grossLiabilities - ($debtStart + $EscrowLiability + $SLPExpenseDue + $LegalAccrual)
$latestCapital = $operatingAssets - $operatingLiab
$leverage = $debtStart/$latestCapital
$plantStart = $DepreciableAndAmortizableAssets + ($StubGrossCapex - $StubGrant - $StubDA) * $oldPortion
$workingStart = $tradeCapital + $StubWCInvestment * $oldPortion
$otherAssetStart = $latestCapital-$cashReserve-$tradeCapital-$DepreciableAndAmortizableAssets+$StubOtherInvestment*$oldPortion
$equityStart = $cashReserve + $plantStart + $workingStart + $otherAssetStart - $debtStart
# Intel FY25 10-K and Q3 FY26 10-Q, USD bn, FY25 + 9M26 - 9M25.
$filingInputs = [ordered]@{
    Revenue=@(52.853,46.218,39.179)
    OperatingIncome=@(-2.214,1.182,-2.794)
    CommonNetIncome=@(-.267,-11.441,.324)
    CashFlowDepreciationAndAmortization=@(11.706,9.592,8.679)
    CashCapexIncludingVendorFinance=@(17.672,11.834,13.651)
}
$publishedSizes = @{A=@(78.8,110.8);B=@(61.2,73.0);C=@(57.6,68.2);D=@(34.9,24.3);E=@(47.3,56.0)}

function D([decimal]$Rate,[int]$Years) {
    $factor=[decimal]1
    for($k=1;$k -le $Years;$k++){ $factor /= 1+$Rate }
    $factor
}
if ([math]::Abs((D 0.1 2)*[decimal]121-100) -gt [decimal]0.0000000001) { throw 'Discount arithmetic failed.' }

function Blend([decimal[]]$A,[decimal[]]$B,[decimal]$Fraction) {
    for($j=0;$j -lt $A.Length;$j++){ (1-$Fraction)*$A[$j]+$Fraction*$B[$j] }
}

# Reconstruct P1 from Q4 segment sales and FY27 physical inputs.
function Get-FirstPeriod([decimal[]]$q4Revenue){
    [decimal[]]$fiscalUnits = $FY27
    $q4ClientAdj=[decimal]0.92
    $q4ServerAdj=[decimal]1.15
    $q4ClientPrice=[decimal]151
    $q4ServerPrice=[decimal]1580
    $clientPlatformCash = ($q4Revenue[0]-$q4ClientAdj)*$q4Portion + $fiscalUnits[0]*$fiscalUnits[1]/1000*$fyPortion
    $serverPlatformCash = ($q4Revenue[1]-$q4ServerAdj)*$q4Portion + $fiscalUnits[3]*$fiscalUnits[4]/1000*$fyPortion
    $firstClientUnits = $fiscalUnits[0]*$fyPortion+($q4Revenue[0]-$q4ClientAdj)*1000/$q4ClientPrice*$q4Portion
    $firstServerUnits = $fiscalUnits[3]*$fyPortion+($q4Revenue[1]-$q4ServerAdj)*1000/$q4ServerPrice*$q4Portion
    $firstClientUnits,($clientPlatformCash*1000/$firstClientUnits),($q4Portion*$q4ClientAdj+$fyPortion*$fiscalUnits[2]),
    $firstServerUnits,($serverPlatformCash*1000/$firstServerUnits),($q4Portion*$q4ServerAdj+$fyPortion*$fiscalUnits[5]),
    0,0,($q4Portion*$q4Revenue[2]+$fyPortion*$fiscalUnits[8]),($q4Portion*$q4Revenue[3]+$fyPortion*$fiscalUnits[9])
}
[decimal[]]$originalFirstPeriod = Get-FirstPeriod $Q4Sales
$guidedQ4Server = $reportedQ3DCAI * (1+$q4DCAIGrowthMidpoint)
$guidedQ4Client = [decimal]15.5-$guidedQ4Server-[decimal]$Q4Sales[2]-[decimal]$Q4Sales[3]
[decimal[]]$guidedFirstPeriod = Get-FirstPeriod @($guidedQ4Client,$guidedQ4Server,$Q4Sales[2],$Q4Sales[3])

function Audit([decimal]$Rate,[switch]$NoBorrow,[switch]$Freeze,[bool]$Correct,[switch]$UseMinorityGuidance,[switch]$UseQ4Guidance,[switch]$UseCapexGuidance) {
    $excess = $grossExcessCash+$oldCashMove+$InvestmentRecovery+$SLPReceivable-$SLPExpenseDue-$LegalAccrual
    $firstPeriod=$originalFirstPeriod
    if($UseQ4Guidance){
        $firstPeriod=$guidedFirstPeriod
        $excess+=$stubShareCashCorrection
    }
    if($UseCapexGuidance){$excess-=$capexPaidBeforeValuation}
    for($k=0;$k -lt 3;$k++){ $excess += ([decimal]$TaxClaimCollections[$k]+[decimal]$EscrowCash[$k])*(D $Rate ($k+1)) }
    $useLeverage=$leverage
    if($NoBorrow){$useLeverage=0}
    $caseResults = [ordered]@{}
    foreach($id in $Profiles.Keys){
        $driver=$Profiles[$id]
        $debt=$debtStart
        $eq=$equityStart
        $plant=$plantStart
        $referencePlant=$plantStart
        if($UseCapexGuidance){
            $plant+=$capexPaidBeforeValuation
            $eq+=$capexPaidBeforeValuation
        }
        $wc=$workingStart
        $fixedOp=$otherAssetStart
        $taxBank=$TaxShield
        $run=@()
        $cashPV=[decimal]0
        $targetReturn=$Rate
        if($null -ne $driver.Return){$targetReturn=[decimal]$driver.Return}
        for($n=1;$n -le 10;$n++){
            $index=$n-1
            [decimal[]]$u = switch($n){
                1 { $firstPeriod }
                2 { $driver.P2 }
                3 { $driver.P3 }
                4 { $driver.P3 }
                5 { $driver.P5 }
                6 { Blend $driver.P5 $driver.P8 ([decimal]1/3) }
                7 { Blend $driver.P5 $driver.P8 ([decimal]2/3) }
                8 { $driver.P8 }
                9 { $driver.P10 }
                10 { $driver.P10 }
            }
            $u=[decimal[]]@($u | ForEach-Object {[decimal]$_})
            $time=$n
            if($n -eq 4){$time=3}
            $socketScale=1+([decimal]$Assumptions.ServerUnitFactor.Base-1)*([decimal]($time-1)/9)
            $u[3]*=$socketScale
            $volumeScale=[decimal]1
            if($n -eq 4){$volumeScale=1-$CycleDepth}
            if($n -eq 9){$volumeScale=1/(1+$driver.Growth10)}
            $clientChip = $u[0]*$u[1]/1000*$volumeScale
            $serverChip = $u[3]*$u[4]/1000*$volumeScale
            $waferSales = $u[6]*$u[7]/1000*$volumeScale
            $clientOther=$u[2]*$volumeScale
            $serverOther=$u[5]*$volumeScale
            $fabOther=$u[8]*$volumeScale
            $allOther=$u[9]*$volumeScale
            $sales=$clientChip+$serverChip+$waferSales+$clientOther+$serverOther+$fabOther+$allOther
            [decimal[]]$c = if($time -le 5){Blend $CommonCostStart $driver.Cost5 ([decimal]($time-1)/4)}
               elseif($time -le 8){Blend $driver.Cost5 $driver.Cost8 ([decimal]($time-5)/3)}
               else{Blend $driver.Cost8 $driver.Cost10 ([decimal]($time-8)/2)}
            if($n -eq 4){
                $c[0]+=5
                $c[1]+=40
                $c[2]+=450
                $idleSpike=[decimal]1.4
                if($id -in @('C','D')){$idleSpike*=[decimal]0.35}
                $c[5]+=$idleSpike
            }
            $expense = ($u[0]*$c[0]+$u[3]*$c[1]+$u[6]*$c[2])/1000*$volumeScale
            $expense += $clientOther*$ClientOtherCost + $serverOther*$ServerOtherCost + $fabOther*$FoundryOtherCost +
                $allOther*(1-$OtherOperatingMargin) + $c[3]+$c[4]+$c[5]+$c[6]
            $grossBudget=[decimal]$driver.Gross[$index]
            $credit=[decimal]$driver.Incentives[$index]
            $capitalOutlay=$grossBudget-$credit
            $wear=[decimal]$driver.Dep[$index]
            $dep=$plant*$wear
            $referenceDA=$referencePlant*$wear
            $referencePlant+=$capitalOutlay-$referenceDA
            if($UseCapexGuidance){
                switch($n){
                    1 {$grossBudget=$guidedP1GrossCapex}
                    2 {
                        $originalFY27Gross = ([decimal]$driver.Gross[0]-$StubGrossCapex*$q4Portion)/$fyPortion
                        $grossBudget+=($judgedFY27GrossCapex-$originalFY27Gross)*$fy27P2Portion
                    }
                }
                $capitalOutlay=$grossBudget-$credit
            }
            $earnings=$sales-$expense-($dep-$referenceDA)
            $wcShare=[decimal]$driver.Nwc[$index]
            if($Freeze -and $n -gt 8){
                $earnings=$sales*$run[7].OperatingMargin
                $capitalOutlay=$sales*$run[7].CapexShare
                $dep=$sales*$run[7].DepShare
                $wcShare=$run[7].WCShare
            }
            $endWC=$sales*$wcShare
            if($n -eq 4){$endWC+=$CycleWCBuild}
            $wcUse=$endWC-$wc
            $additional=[decimal]$driver.Other[$index]
            if($n -eq 1){$additional+=$ClassiqCash}
            if(-not $Freeze -and $n -gt 8){
                $operatingTax=[math]::Max($earnings*$CashTaxRate,$sales*$ForeignCashTaxFloor)
                $economicNet=$Growth/$targetReturn*[math]::Max([decimal]0,$earnings-$operatingTax)
                $steadyOutlay=$dep+$economicNet-$wcUse-$additional
                $fade=[decimal]($n-8)/2
                $capitalOutlay=(1-$fade)*$capitalOutlay+$fade*$steadyOutlay
            }
            $netInvest=$capitalOutlay-$dep+$wcUse+$additional
            $newDebt=$netInvest*$useLeverage
            $interest = $debt * ([decimal]0.051+([decimal]$driver.Rate-[decimal]0.051)*([decimal]($n-1)/9))
            $taxBeforeCredit=[math]::Max(($earnings-$interest)*$CashTaxRate,$sales*$ForeignCashTaxFloor)
            $useCredit=[math]::Min($taxBank,($taxBeforeCredit-$sales*$ForeignCashTaxFloor)*$TaxShieldUse)
            $taxBank-=$useCredit
            $cashTax=$taxBeforeCredit-$useCredit
            $nci=[decimal]$driver.Minority[$index]
            if($UseMinorityGuidance){
                switch($n){
                    1 {$nci=$minorityP1}
                    2 {$nci=$minorityP2}
                    3 {$nci=$remainingGuidedMinority+$fy29P3Portion*$nci}
                }
            }
            $commonNI=$earnings-$interest-$cashTax-$nci
            $cashToOwner=$commonNI+$dep-$capitalOutlay-$wcUse-$additional+$newDebt
            $plant+=$capitalOutlay-$dep
            $wc=$endWC
            $fixedOp+=$additional
            $debt+=$newDebt
            $eq+=$commonNI-$cashToOwner
            $capital=$cashReserve+$plant+$wc+$fixedOp
            $error=$capital-$debt-$eq
            if([math]::Abs($error) -gt [decimal]0.000000001){throw "Balance failed for $id year $n."}
            $cashPV += $cashToOwner*(D $Rate $n)
            $run += [pscustomobject]@{
                Period=$n; Client=$clientChip+$clientOther; Server=$serverChip+$serverOther; Foundry=$waferSales+$fabOther; Other=$allOther
                Revenue=$sales; EBIT=$earnings; OperatingMargin=$earnings/$sales; Interest=$interest; Tax=$cashTax; NCI=$nci; Income=$commonNI
                WCUse=$wcUse; Additional=$additional; GrossCapex=$grossBudget; NetCapex=$capitalOutlay; DA=$dep; Owner=$cashToOwner; Borrow=$newDebt
                CapexShare=$capitalOutlay/$sales; DepShare=$dep/$sales; WCShare=$wcShare
                Plant=$plant; WC=$wc; OtherAssets=$fixedOp; Debt=$debt; Equity=$eq; Capital=$capital; BalanceError=$error; TaxBank=$taxBank
            }
        }
        $last=$run[-1]
        $terminalRevenue=$last.Revenue*(1+$Growth)
        $terminalEBIT=$last.OperatingMargin*$terminalRevenue
        $terminalTaxFloor=$terminalRevenue*$ForeignCashTaxFloor
        $terminalNOPAT=$terminalEBIT-[math]::Max($terminalEBIT*$CashTaxRate,$terminalTaxFloor)
        $terminalNetInvest=$Growth/$targetReturn*$terminalNOPAT
        $terminalInterest=$last.Debt*[decimal]$driver.Rate
        $terminalTax=[math]::Max(($terminalEBIT-$terminalInterest)*$CashTaxRate,$terminalTaxFloor)
        $terminalNI=$terminalEBIT-$terminalInterest-$terminalTax-$last.NCI*(1+$Growth)
        $terminalCF=$terminalNI-(1-$useLeverage)*$terminalNetInvest
        $tvPV=$terminalCF/($Rate-$Growth)*(D $Rate 10)

        # Only finite, already-on-model eligible tax benefits can be recovered here.
        # The steady-state Gordon perpetuity continues to use normalized cash tax.
        $tailCreditPV=[decimal]0
        $tailCreditSchedule=@()
        if($Correct -and $taxBank -gt 0 -and $terminalTax -gt $terminalTaxFloor){
            $taxCapacity=$terminalTax-$terminalTaxFloor
            for($p=11;$p -le 40 -and $taxBank -gt 0;$p++){
                $useTail=[math]::Min($taxBank,$taxCapacity*$TaxShieldUse)
                $tailCreditPV+=$useTail*(D $Rate $p)
                $taxBank-=$useTail
                $tailCreditSchedule+=@([pscustomobject]@{Period=$p; Amount=$useTail})
                $taxCapacity*=1+$Growth
            }
        }
        $unfloored=($cashPV+$tvPV+$excess+$tailCreditPV)/$Shares
        $caseResults[$id]=[pscustomobject]@{
            ID=$id;Name=$driver.Name;Probability=$driver.Probability;Value=[math]::Max([decimal]0,$unfloored)
            Raw=$unfloored; ExplicitPV=$cashPV; TVPV=$tvPV; Excess=$excess; Rows=$run
            TerminalNOPAT=$terminalNOPAT; TerminalInvestment=$terminalNetInvest; TerminalFCFE=$terminalCF
            TaxBank=$last.TaxBank;TailCreditPV=$tailCreditPV;TailCreditSchedule=$tailCreditSchedule
        }
    }
    [decimal]$distressRecovery=0
    foreach($amount in $DistressAssets){$distressRecovery+=[decimal]$amount}
    foreach($amount in $DistressClaims){$distressRecovery-=[decimal]$amount}
    $distressRaw=$distressRecovery*(D $Rate 3)/$Shares
    $caseResults['F']=[pscustomobject]@{ID='F';Name='Financial Restructuring';Probability=$DefaultProbability;Value=[math]::Max([decimal]0,$distressRaw);Raw=$distressRaw}
    $sumP=[decimal]0
    $weighted=[decimal]0
    $printed=[decimal]0
    foreach($outcome in $caseResults.Values){
        $sumP+=$outcome.Probability
        $weighted+=$outcome.Value*$outcome.Probability
        $printed+=[decimal]::Round($outcome.Value,2,[MidpointRounding]::AwayFromZero)*$outcome.Probability
    }
    if([math]::Abs($sumP-1) -gt [decimal]0.000000001){throw 'Probability mismatch.'}
    [pscustomobject]@{Rate=$Rate;Cases=$caseResults;Weighted=$weighted;PrintedWeighted=$printed;Probability=$sumP}
}
$baseRate=$Treasury+$ERP
$selectedTreasury=$Treasury
if($TreasuryOverride -gt 0){$selectedTreasury=$TreasuryOverride}
$finalRate=$selectedTreasury+$ERP
$before=Audit $baseRate -Correct $false
$rateOnly=Audit $finalRate -Correct $false
$performCorrection=-not $NoCorrections
$taxOnly=Audit $finalRate -Correct $performCorrection
$taxAndNci=Audit $finalRate -Correct $performCorrection -UseMinorityGuidance:$performCorrection
$beforeCapex=Audit $finalRate -Correct $performCorrection -UseMinorityGuidance:$performCorrection -UseQ4Guidance:$performCorrection
$revised = @{ Correct=$performCorrection; UseMinorityGuidance=$performCorrection; UseQ4Guidance=$performCorrection; UseCapexGuidance=$performCorrection }
$after=Audit $finalRate @revised
$down=Audit ($finalRate-[decimal]0.01) @revised
$up=Audit ($finalRate+[decimal]0.01) @revised
$noDebt=Audit $finalRate -NoBorrow @revised
$hold=Audit $finalRate -Freeze @revised

'Rate original {0:P4}; final {1:P4}; latest IC {2:F4}; L {3:F9}; elapsed stub {4}; remaining Q4 {5}; next fiscal days allocated {6}' -f $baseRate,$finalRate,$latestCapital,$leverage,$pastDays,($q4Days-$pastDays),($firstAnniversary-$periodOneFiscalEnd).Days
'Weighted original {0:F7}; tax only {1:F7}; tax and NCI {2:F7}; before capex {3:F7}; final unrounded {4:F7}; weighted printed {5:F7}; NCI delta {6:F7}; Q4 delta {7:F7}; capex delta {8:F7}' -f $before.Weighted,$taxOnly.Weighted,$taxAndNci.Weighted,$beforeCapex.Weighted,$after.Weighted,$after.PrintedWeighted,($taxAndNci.Weighted-$taxOnly.Weighted),($beforeCapex.Weighted-$taxAndNci.Weighted),($after.Weighted-$beforeCapex.Weighted)
'Guided NCI P1 {0:F9}; P2 {1:F9}; P3 FY28 remaining {2:F9}; P3 share of FY29 {3:F9}' -f $minorityP1,$minorityP2,$remainingGuidedMinority,$fy29P3Portion
'Q4 guided client {0:F6}; server {1:F6}; opening cash correction {2:F6}' -f $guidedQ4Client,$guidedQ4Server,$stubShareCashCorrection
'Gross capex FY26 Q4 {0:F6}; FY27 {1:F6}; P1 {2:F6}; spent pre-valuation in excess of old bridge {3:F6}' -f $guidedQ4GrossCapex,$judgedFY27GrossCapex,$guidedP1GrossCapex,$capexPaidBeforeValuation
foreach($lineName in $filingInputs.Keys){
    [decimal[]]$filed=$filingInputs[$lineName]
    'Reported TTM | {0} | {1:F3}' -f $lineName,($filed[0]+$filed[1]-$filed[2])
}
'ID | P | Original | Tax only | Tax and NCI | Before capex | Final | Final raw | Minus 100 | Plus 100 | No borrow | Hold ratios'
foreach($id in $after.Cases.Keys){
    $z=$after.Cases[$id]
    '{0} | {1:F2} | {2:F8} | {3:F8} | {4:F8} | {5:F8} | {6:F8} | {7:F8} | {8:F8} | {9:F8} | {10:F8} | {11:F8}' -f $id,$z.Probability,$before.Cases[$id].Value,$taxOnly.Cases[$id].Value,$taxAndNci.Cases[$id].Value,$beforeCapex.Cases[$id].Value,$z.Value,$z.Raw,$down.Cases[$id].Value,$up.Cases[$id].Value,$noDebt.Cases[$id].Value,$hold.Cases[$id].Value
}
'ID | P5 revenue | P10 revenue | Explicit PV | Terminal PV | Excess | NOPAT | Terminal net investment | Terminal FCFE | Remaining modeled tax shield | PV tail'
foreach($id in $Profiles.Keys){
    $z=$after.Cases[$id]
    '{0} | {1:F6} | {2:F6} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6} | {8:F6} | {9:F6} | {10:F6}' -f $id,$z.Rows[4].Revenue,$z.Rows[9].Revenue,$z.ExplicitPV,$z.TVPV,$z.Excess,$z.TerminalNOPAT,$z.TerminalInvestment,$z.TerminalFCFE,$z.TaxBank,$z.TailCreditPV
    $revChange=$z.Rows[9].Revenue-$z.Rows[4].Revenue
    $ebitChange=$z.Rows[9].EBIT-$z.Rows[4].EBIT
    'Checks | {0} | P5 gap {1:P3} | P10 gap {2:P3} | P4/P3 {3:P3} | incremental EBIT/Revenue {4:P3}' -f $id,($z.Rows[4].Revenue/[decimal]$publishedSizes[$id][0]-1),($z.Rows[9].Revenue/[decimal]$publishedSizes[$id][1]-1),($z.Rows[3].Revenue/$z.Rows[2].Revenue),($ebitChange/$revChange)
    if(-not $SummaryOnly){
      $annualOwner = $z.Rows | ForEach-Object { '{0:F2}' -f $_.Owner }
      $annualNI = $z.Rows | ForEach-Object { '{0:F2}' -f $_.Income }
      '{0} | owner P1–P10 | {1}' -f $id,($annualOwner -join ' / ')
      '{0} | common P1–P10 | {1}' -f $id,($annualNI -join ' / ')
      $terminalReturn=$Profiles[$id].Return
      if($null -eq $terminalReturn){$terminalReturn=$finalRate}
      '{0} | terminal base | margin {1:P4} | new capital R {2:P4} | P10 net capex {3:F6}' -f $id,$z.Rows[-1].OperatingMargin,$terminalReturn,$z.Rows[-1].NetCapex
      for($i=0;$i -lt 3;$i++){
          $row=$z.Rows[$i]
          '{0} | P{1} | client {2:F6} | server {3:F6} | EBIT {4:F6} | NCI {5:F6} | NI {6:F6} | FCFE {7:F6} | gross capex {8:F6} | D&A {9:F6}' -f $id,($i+1),$row.Client,$row.Server,$row.EBIT,$row.NCI,$row.Income,$row.Owner,$row.GrossCapex,$row.DA
      }
      foreach($q in $z.TailCreditSchedule){'{0} | tail P{1} | {2:F6}' -f $id,$q.Period,$q.Amount}
    }
}

if($WriteOutcomes){
    $inv=[Globalization.CultureInfo]::InvariantCulture
    $outputRows=@()
    $allowedNames=@('name','probability','fair_value')
    foreach($z in $after.Cases.Values){
        if($z.Probability -ge [decimal]0.10 -and $z.Probability%[decimal]0.05 -ne 0){throw 'Invalid ordinary probability step.'}
        if($z.Probability%[decimal]0.01 -ne 0){throw 'Probability exceeds permitted precision.'}
        $p=$z.Probability.ToString('0.00',$inv)
        $value=[decimal]::Round($z.Value,2,[MidpointRounding]::AwayFromZero).ToString('0.00',$inv)
        $quotedName=ConvertTo-Json $z.Name -Compress
        $outputRows+='  {"name": '+$quotedName+', "probability": '+$p+', "fair_value": '+$value+'}'
    }
    $json="[`n"+($outputRows -join ",`n")+"`n]"
    $parsed=ConvertFrom-Json $json
    if($parsed.Count -ne $after.Cases.Count){throw 'JSON count mismatch.'}
    [decimal]$recheckedProbability=0
    [decimal]$recheckedValue=0
    for($k=0;$k -lt $parsed.Count;$k++){
        $expected=@($after.Cases.Values)[$k]
        $record=$parsed[$k]
        if((@($record.PSObject.Properties.Name) -join ',') -ne ($allowedNames -join ',')){throw 'JSON schema mismatch.'}
        if($record.name -cne $expected.Name -or [decimal]$record.probability -ne $expected.Probability -or [decimal]$record.fair_value -ne [decimal]::Round($expected.Value,2,[MidpointRounding]::AwayFromZero)){throw 'JSON data mismatch.'}
        $recheckedProbability+=[decimal]$record.probability
        $recheckedValue+=[decimal]$record.probability*[decimal]$record.fair_value
    }
    if([math]::Abs($recheckedProbability-1) -gt [decimal]0.000000001 -or $recheckedValue -ne $after.PrintedWeighted){throw 'JSON total mismatch.'}
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-outcomes.json') -Value $json -Encoding UTF8
    $json
}

foreach($p in @(1,2)){
    [decimal]$weightedSales=0
    [decimal]$weightedNI=0
    foreach($id in $Profiles.Keys){
        $case=$after.Cases[$id]
        $weightedSales+=$case.Rows[$p-1].Revenue*$case.Probability
        $weightedNI+=$case.Rows[$p-1].Income*$case.Probability
    }
    $likely=$after.Cases['B'].Rows[$p-1]
    'Consensus model P{0} | probability-share raw weighted {1:F6} | {2:F6} | {3:F6} | B {4:F6} | {5:F6} | {6:F6}' -f $p,$weightedSales,$weightedNI,($weightedNI/$Shares),$likely.Revenue,$likely.Income,($likely.Income/$Shares)
}
