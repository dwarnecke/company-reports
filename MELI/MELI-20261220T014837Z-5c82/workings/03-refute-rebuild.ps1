$ErrorActionPreference = 'Stop'
# Reuse the archived assumptions and original reported inputs. No scheduled cash flow,
# calculated price, CSV, or valuation function from Model is used in this rebuild.
. "$PSScriptRoot\02-model-inputs.ps1"

$existingIDs = @('A','B','C','D','E','F','G')
$cases['H'] = @{
    Name='Discovery Shifts'; P=.05; Size=@(74,113); GMV=@(114,145,218); Acquire=@(332,492,925); Loans=@(26,51,84)
    Core=@(.166,.154); Ads=@(.015,.012); Owned=@(.065,.061); Pay=@(.032,.029); Yield=@(.49,.42)
    Parcel=@(.120,.109); PayCost=@(.72,.71); Fund=@(.105,.094); Loss=@(.244,.198); Service=@(.045,.041)
    Capex=@(.038,.028); DA=@(.030,.025); LoanEquity=@(.31,.30); DebtRate=.061; R=0; TaxAdd=.003
    GeoShift=@(.94,1.13,.88,1.12)
}
$nominalBasket.H = @(26.40,26.75,28.70)
$longRunAllowance.H = .20
$probabilityTransfer = .05
$researchSize = @{A=@(92,165); B=@(110,215); C=@(67,100); D=@(81,139); E=@(76,125); G=@(83,145); H=@(74,113)}

function Sum($numbers) { ($numbers | Measure-Object -Sum).Sum }
function Linear([double]$first,[double]$last,[double]$weight) { (1-$weight)*$first+$weight*$last }
function Rates($first,$targets,$year) {
    if ($year -lt 6) { return (Linear $first $targets[0] (($year-1)/4.0)) }
    Linear $targets[0] $targets[1] (($year-5)/5.0)
}
function Volume($targets,$year,$matureRate) {
    if ($year -eq 10) { return $targets[2] }
    if ($year -le 5) { return $targets[0]*[math]::Exp([math]::Log($targets[1]/$targets[0])*($year-1)/4) }
    $weights = @(0,.32,.60,.83,1)
    $targets[1]*[math]::Exp([math]::Log(($targets[2]/(1+$matureRate))/$targets[1])*$weights[$year-5])
}
function RelativeWeights($basis,$multipliers,$time) {
    $raw = @(0..3 | ForEach-Object { $basis[$_] * [math]::Exp([math]::Log($multipliers[$_])*$time) })
    $denominator = Sum $raw
    @($raw | ForEach-Object { $_/$denominator })
}

$r = [double]($treasury+$equityPremium)
$openingByType = [ordered]@{}
$openingByType['Trade'] = $sep.AR+$sep.Inventory-$sep.TradeAndAccruals-$sep.Salaries-$sep.TaxPayables+$stub.Trade
$openingByType['Settlement'] = $sep.SettlementReceivables-$sep.CardPayables+$stub.Settlement
$openingByType['Float'] = $sep.CashAndInvestments-$reportedEligibleCashAndInvestments-$sep.CustomerFunds+$stub.Wallet
$openingByType['Cash'] = $cashFloor+$cashExcluded
$openingByType['Loans'] = $sep.NetLoans-$sep.CollateralizedDebt-$sep.BankBillsAndDeposits-$sep.SecuredLines+$stub.NetCredit
$openingByType['PPE'] = $sep.FixedAssets+$stub.FixedAssets
$openingByType['Other'] = $sep.OtherAssets-$sep.OtherLiabilities+$sep.GoodwillAndIntangibles+$sep.RightOfUseAssets-$sep.OperatingLeases+$stub.Other
$openingByType['DTA'] = $sep.DeferredTaxAssets-$sep.DeferredTaxLiabilities+$stub.DeferredTax
$op0 = Sum $openingByType.Values
$debt0 = $sep.TotalFinancialDebt-$sep.CollateralizedDebt-$sep.BankBillsAndDeposits-$sep.SecuredLines+$stub.ParentDebt
$cashSurplus = $reportedEligibleCashAndInvestments-$cashFloor-$cashExcluded
$standardDebtFraction = ($debt0-$stub.ParentDebt)/($sep.Equity+$debt0-$stub.ParentDebt-$cashSurplus)
$calendarGMV = $nine26GMV+($fy25GMV-$nine25GMV)*(1+$q4GMVGrowth)
$calendarAcquiring = $nine26Acquiring+($fy25Acquiring-$nine25Acquiring)*(1+$q4AcquiringGrowth)

# Infer each region's run rate from the reported nine months and last December quarter.
$regions = @(for($j=0;$j -lt 4;$j++) {
    $oldQ4 = @(for($s=0;$s -lt 4;$s++) { $fy25[$s][$j]-$nine25[$s][$j] })
    $newQ4 = @(for($s=0;$s -lt 4;$s++) { $oldQ4[$s]*(1+$q4RevenueGrowth[$s][$j]) })
    $fy = @(for($s=0;$s -lt 4;$s++) { $nine26[$s][$j]+$newQ4[$s] })
    [pscustomobject]@{
        Q4=$newQ4; FY=$fy; Revenue=(Sum $fy); Q4Revenue=(Sum $newQ4)
        CommerceWeight=($fy[0]+$fy[1])/@(1.02,1.04,.87,.94)[$j]
        PaymentWeight=$fy[2]/@(1,.90,1.40,.95)[$j]
        LoanWeight=$fy[3]/@(1.02,1.07,.97,.82)[$j]
    }
})
$lastYear = Sum $regions.Revenue
$stubRevenue = Sum $regions.Q4Revenue
$baseCoreYield = (Sum @(0..3 | ForEach-Object { $regions[$_].FY[0] }))/$calendarGMV-$baseAdsShare
$baseProductsYield = (Sum @(0..3 | ForEach-Object { $regions[$_].FY[1] }))/$calendarGMV
$allPaymentIncome = Sum @(0..3 | ForEach-Object { $regions[$_].FY[2] })
$basePaymentYield = ($allPaymentIncome-$cashSurplus*$excessOperatingYield)/$calendarAcquiring
$gmvMix0 = RelativeWeights $regions.CommerceWeight @(1,1,1,1) 0
$paymentMix0 = RelativeWeights $regions.PaymentWeight @(1,1,1,1) 0
$coreFactors = @(0..3 | ForEach-Object { ($regions[$_].FY[0]/($calendarGMV*$gmvMix0[$_])-$baseAdsShare)/$baseCoreYield })
$productFactors = @(0..3 | ForEach-Object { $regions[$_].FY[1]/($calendarGMV*$gmvMix0[$_])/$baseProductsYield })
$paymentFactors = @(0..3 | ForEach-Object { $regions[$_].FY[2]/($allPaymentIncome*$paymentMix0[$_]) })

function ReconstructOperations($id) {
    $c = $cases[$id]
    $lastGrossLoans = $fy26EndingGrossLoans
    for ($n=1; $n -le 10; $n++) {
        $ix = $n-1
        $rawGMV = (Volume $c.GMV $n $regionTerminalGMVGrowth)*$gmvShock[$ix]
        $rawTPV = (Volume $c.Acquire $n $regionTerminalPayGrowth)*$acquireShock[$ix]
        $closingGrossLoans = (Volume $c.Loans $n $regionTerminalLoanGrowth)*$loanShock[$ix]
        if($id -eq 'E') { $closingGrossLoans *= $extraCreditRetrenchment[$ix] }
        $avgGrossLoans = ($closingGrossLoans+$lastGrossLoans)/2
        $lastGrossLoans = $closingGrossLoans
        $gmvMix = RelativeWeights $regions.CommerceWeight $c.GeoShift ($n/10)
        $payMix = RelativeWeights $regions.PaymentWeight $c.GeoShift ($n/10)
        $loanMix = RelativeWeights $regions.LoanWeight $c.GeoShift ($n/10)
        $core = (Rates ($baseCoreYield-.003) $c.Core $n)-$coreRebates[$ix]
        $ads = Rates ($baseAdsShare+.002) $c.Ads $n
        $inventorySale = Rates ($baseProductsYield+.003) $c.Owned $n
        $paymentYield = Rates ($basePaymentYield-.001) $c.Pay $n
        $creditYield = Rates .575 $c.Yield $n
        $deliveryCost = (Rates .115 $c.Parcel $n)+$cyclesInMatureMix.Parcel*$n/10+$capacityStressRate[$ix]*.49
        $processCost = (Rates .714 $c.PayCost $n)+$cyclesInMatureMix.PayCost*$n/10
        $creditFundingCost = (Rates .079 $c.Fund $n)+$fundingStressRate[$ix]
        $creditRiskCost = (Rates .315 $c.Loss $n)+$loanLossStress[$ix]+$cyclesInMatureMix.Loss*$n/10
        $creditOpCost = Rates .050 $c.Service $n
        $localCost = Rates $localOperationalCost[0] @($localOperationalCost[1],$localOperationalCost[2]) $n
        $sellerAndBuyerCost = (Rates $marketingCost[0] @($marketingCost[1],$marketingCost[2]) $n)+.4*$matureRecurringSpend[$ix]+.055*$capacityStressRate[$ix]
        $hq = (Rates $centralProductCost[0] @($centralProductCost[1],$centralProductCost[2]) $n)+.6*$matureRecurringSpend[$ix]+(Rates $centralAdminCost[0] @($centralAdminCost[1],$centralAdminCost[2]) $n)

        $local = @(for($j=0;$j -lt 4;$j++) {
            $translation = 1
            if($id -eq 'G' -and $j -eq 2) { $translation = $argentinaTranslationG[$ix] }
            $gv=$rawGMV*$gmvMix[$j]*$translation
            $pv=$rawTPV*$payMix[$j]*$translation
            $la=$avgGrossLoans*$loanMix[$j]*$translation
            $lc=$closingGrossLoans*$loanMix[$j]*$translation
            $services=$gv*($core*$coreFactors[$j]+$ads)
            $product=$gv*$inventorySale*$productFactors[$j]
            $pay=$pv*$paymentYield*$paymentFactors[$j]
            $loans=$la*$creditYield
            if($n -eq 1) {
                $q=$regions[$j].Q4
                $services=$services*(1-$partOfQ4AfterValuation*$seasonalQuarterShare)+$partOfQ4AfterValuation*$q[0]
                $product=$product*(1-$partOfQ4AfterValuation*$seasonalQuarterShare)+$partOfQ4AfterValuation*$q[1]
                $pay=$pay*(1-$partOfQ4AfterValuation*$seasonalQuarterShare)+$partOfQ4AfterValuation*($q[2]-.25*$cashSurplus*$excessOperatingYield*$payMix[$j])
                $loans=$loans*(1-$partOfQ4AfterValuation*$seasonalQuarterShare)+$partOfQ4AfterValuation*$q[3]
            }
            $commercial=$services+$product
            $sales=$commercial+$pay+$loans
            $cost=$product*$retailGoodsCost+$gv*($deliveryCost+$regionParcel[$j])+$pay*($processCost+$regionPayEfficiency[$j])+
                $la*($creditFundingCost+$regionSpread[$j]+$creditRiskCost+$regionLoss[$j]+$creditOpCost)+$commercial*$localCost+$sales*$sellerAndBuyerCost
            [pscustomobject]@{Revenue=$sales; Contribution=$sales-$cost; GrossLoans=$lc; TPV=$pv}
        })

        $sales = Sum $local.Revenue
        $contribution = Sum $local.Contribution
        $ebit = $contribution-$sales*$hq
        $cap = $sales*((Rates .044 $c.Capex $n)-$stressCapexReduction[$ix])
        $amortization = $sales*(Rates .030 $c.DA $n)
        if($n -eq 1) {
            $ebit=$ebit*(1-$partOfQ4AfterValuation*$seasonalQuarterShare)+$partOfQ4AfterValuation*$stubRevenue*$baseQuarterMargin
            $cap=$cap*(1-$partOfQ4AfterValuation*$seasonalQuarterShare)+$partOfQ4AfterValuation*$q426Capex
            $amortization=$amortization*(1-$partOfQ4AfterValuation*$seasonalQuarterShare)+$partOfQ4AfterValuation*$q426DA
        }
        $cashNeed=$sales*(Rates $cashFloorRatios[0] @($cashFloorRatios[1],$cashFloorRatios[2]) $n)+$cashExcluded
        if($id -eq 'G') { $cashNeed += $fxTrappedG[$ix] }
        $trade=$sales*(Rates $tradeRatios[0] @($tradeRatios[1],$tradeRatios[2]) $n)
        $tpvTotal=Sum $local.TPV
        $settlement=$tpvTotal*(Rates $settlementRatios[0] @($settlementRatios[1],$settlementRatios[2]) $n)
        $wallet=$tpvTotal*(Rates $walletRatios[0] @($walletRatios[1],$walletRatios[2]) $n)
        $credit=(Sum $local.GrossLoans)*(Rates .310 $c.LoanEquity $n)
        $friction=0
        if($id -eq 'G') { $friction=$taxEscrowG[$ix] }
        [pscustomobject]@{
            Period=$n; Revenue=$sales; EBIT=$ebit; Margin=$ebit/$sales; Capex=$cap; DA=$amortization
            Working=$cashNeed+$trade+$settlement+$wallet; NetCredit=$credit; CreditGross=(Sum $local.GrossLoans)
            TaxRate=$bookTaxBase[$ix]+$c.TaxAdd; TaxFriction=$friction; TaxRelease=$netTaxUse[$ix]
            PositiveLocal=(Sum @($local | ForEach-Object { [math]::Max(0,$_.Contribution) })); Geo=$local.Revenue
        }
    }
}

function ReconstructCash($id,$operations,$discount,$leverage,[bool]$peak) {
    $c=$cases[$id]
    $initialPeak = $operations | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    $debt=$debt0
    $equity=$op0-$debt0
    $fixed=$openingByType.PPE
    $dta=$openingByType.DTA
    $wc=$openingByType.Trade+$openingByType.Settlement+$openingByType.Float+$openingByType.Cash
    $credit=$openingByType.Loans
    $rows=@(foreach($year in $operations) {
        $ratioYear=$year
        if($peak -and $year.Period -ge $initialPeak.Period) { $ratioYear=$initialPeak }
        $scale=$year.Revenue/$ratioYear.Revenue
        $ebit=$ratioYear.EBIT*$scale
        $capitalSpend=$ratioYear.Capex*$scale
        $da=$ratioYear.DA*$scale
        $newWC=$ratioYear.Working*$scale
        $interest=$debt*$c.DebtRate
        $tax=[math]::Max(.055*$year.PositiveLocal,($ebit-$interest)*$year.TaxRate)+$year.TaxFriction
        $profit=$ebit-$interest-$tax
        $taxAssetUse=[math]::Min($year.TaxRelease,[math]::Max(0,$tax))
        $otherSpend=$year.NetCredit-$credit-$taxAssetUse
        $investment=$capitalSpend-$da+$newWC-$wc+$otherSpend
        $newBorrowing=$leverage*$investment
        $owners=$profit-$investment+$newBorrowing
        $equity+=$profit-$owners
        $debt+=$newBorrowing
        $fixed+=$capitalSpend-$da
        $dta-=$taxAssetUse
        $wc=$newWC
        $credit=$year.NetCredit
        $noncreditOther=$dta+$openingByType.Other
        if([math]::Abs($equity+$debt-$fixed-$wc-$credit-$noncreditOther) -gt 1e-8) { throw "Unbalanced $id period $($year.Period)" }
        [pscustomobject]@{ ID=$id; P=$year.Period; Revenue=$year.Revenue; BR=$year.Geo[0]; MX=$year.Geo[1]; AR=$year.Geo[2]; OtherRevenue=$year.Geo[3]
            EBIT=$ebit; Margin=$ebit/$year.Revenue; Interest=$interest; Tax=$tax; NI=$profit; Capex=$capitalSpend; DA=$da; NetInvest=$investment
            Borrow=$newBorrowing; FCFE=$owners; PPE=$fixed; WC=$wc; NetCredit=$credit; OtherAssets=$noncreditOther; Debt=$debt; Equity=$equity
            PV=$owners/[math]::Pow(1+$discount,$year.Period) }
    })
    $last=$rows[-1]
    $taxRate=$operations[-1].TaxRate
    $longReturn=$c.R
    if($longReturn -eq 0) { $longReturn=$discount }
    $ebit11=$last.EBIT*(1+$terminalGrowth)
    $nopat11=$ebit11*(1-$taxRate)
    $inv11=$nopat11*$terminalGrowth/$longReturn
    $borrow11=$inv11*$leverage
    $ni11=($ebit11-$last.Debt*$c.DebtRate)*(1-$taxRate)
    $fcfe11=$ni11-$inv11+$borrow11
    $reportedTV=$fcfe11/($discount-$terminalGrowth)
    # Exact PV of after-tax interest on the difference between the debt path
    # implied by continuing borrowing and a simple Gordon-growing debt balance.
    $interestAdjustment=-$c.DebtRate*(1-$taxRate)*($borrow11-$terminalGrowth*$last.Debt)/($discount*($discount-$terminalGrowth))
    $realTV=$reportedTV+$interestAdjustment
    $explicit=Sum $rows.PV
    $df=[math]::Pow(1+$discount,10)
    [pscustomobject]@{ID=$id;Rows=$rows; Explicit=$explicit; NaiveTV=$reportedTV; CorrectedTV=$realTV; TVAdjustment=$interestAdjustment;
        OldPerShare=($explicit+$reportedTV/$df+$cashSurplus)*1000/$shares; Final=($explicit+$realTV/$df+$cashSurplus)*1000/$shares;
        TerminalSales=$last.Revenue*(1+$terminalGrowth); EBIT11=$ebit11; NOPAT11=$nopat11; NI11=$ni11; Invest11=$inv11;
        Borrow11=$borrow11; FCFE11=$fcfe11; AfterTaxDebtCost=$c.DebtRate*(1-$taxRate); PVTerminal=$realTV/$df; Discount=$discount; PeakPeriod=$initialPeak.Period }
}

function DefaultPotential([double]$discount) {
    $a=$resolution
    $receipts=$a.FreeLiquidity*$a.FreeLiquidityRecovery+$a.RestrictedAndOtherLiquidity*$a.RestrictedRecovery+$a.TradeAndCardAR*$a.ARRecovery+$a.Inventory*$a.InventoryRecovery+$a.NetLoans*$a.LoansRecovery+$a.FixedAssets*$a.FixedRecovery+$a.OtherRecoverable*$a.OtherRecovery+$a.Franchise
    $obligations=$a.OtherLiabilities+$a.OperatingLeaseBook*$a.LeaseClaimFraction+$a.Costs
    $share=($receipts-$obligations)/(1+$discount)/[math]::Pow(1+$discount,$a.Period-1)*1000/$shares
    [pscustomobject]@{Unfloored=$share; Floor=[math]::Max(0,$share); Receipts=$receipts; Claims=$obligations}
}

$cent = [decimal]0
$operatingRows=@()
$terminalRows=@()
$values = @(foreach($id in @('A','B','C','D','E','F','G','H')) {
    if($id -eq 'F') {
        $v=DefaultPotential $r
        'Default unfloored {0:N2}, receipts {1:N3}, claims {2:N3}' -f $v.Unfloored,$v.Receipts,$v.Claims | Write-Host
        [pscustomobject]@{ ID=$id; Name=$cases[$id].Name; PriorP=.01; Probability=.01; Prior=0; Corrected=0; Minus100=0; Plus100=0; NoBorrow=0; Peak=0 }
        continue
    }
    $op=@(ReconstructOperations $id)
    $base = ReconstructCash $id $op $r $standardDebtFraction $false
    $lo = ReconstructCash $id $op ($r-.01) $standardDebtFraction $false
    $hi = ReconstructCash $id $op ($r+.01) $standardDebtFraction $false
    $no = ReconstructCash $id $op $r 0 $false
    $peak = ReconstructCash $id $op $r $standardDebtFraction $true
    # Independently verify the terminal correction by explicitly rolling 800 periods.
    $debt=$base.Rows[-1].Debt
    $unleveredOwners=$base.NOPAT11-$base.Invest11+$base.Borrow11
    $check=0.0
    for($y=1;$y -le 800;$y++) {
        $growth=[math]::Pow(1+$terminalGrowth,$y-1)
        $check+=($unleveredOwners*$growth-$debt*$base.AfterTaxDebtCost)/[math]::Pow(1+$r,$y)
        $debt+=$base.Borrow11*$growth
    }
    if([math]::Abs($check-$base.CorrectedTV) -gt 1e-8) { throw "Terminal roll check failed: $id" }
    $operatingRows+=$base.Rows
    $terminalRows+=($base | Select-Object ID,Explicit,NaiveTV,CorrectedTV,TVAdjustment,TerminalSales,EBIT11,NOPAT11,NI11,Invest11,Borrow11,FCFE11,PVTerminal,@{n='CloseDebt';e={$base.Rows[-1].Debt}},@{n='P5Sales';e={$base.Rows[4].Revenue}},@{n='P10Sales';e={$base.Rows[9].Revenue}},@{n='P5Gap';e={$base.Rows[4].Revenue/$researchSize[$id][0]-1}},@{n='P10Gap';e={$base.Rows[9].Revenue/$researchSize[$id][1]-1}},@{n='P3Margin';e={$base.Rows[2].Margin}},@{n='P10Margin';e={$base.Rows[9].Margin}})
    $startProb=$cases[$id].P
    if($id -eq 'H') { $startProb=0 }
    $endProb=$cases[$id].P
    if($id -eq 'A') { $endProb-=$probabilityTransfer }
    [pscustomobject]@{ID=$id;Name=$cases[$id].Name;PriorP=$startProb;Probability=$endProb;Prior=$base.OldPerShare;Corrected=$base.Final;
        Minus100=$lo.Final;Plus100=$hi.Final;NoBorrow=$no.Final;Peak=$peak.Final}
})

$values | Export-Csv "$PSScriptRoot\03-refute-values.csv" -NoTypeInformation
$operatingRows | Export-Csv "$PSScriptRoot\03-refute-schedules.csv" -NoTypeInformation
$terminalRows | Export-Csv "$PSScriptRoot\03-refute-terminal.csv" -NoTypeInformation
$values | Format-Table | Out-String -Width 185
function Rounded($number) { [math]::Round([decimal]$number,2,[MidpointRounding]::AwayFromZero) }
$priorWeight=[decimal]0; $afterFormula=[decimal]0; $afterAll=[decimal]0; $weight=[decimal]0
$noBorrowWeight=[decimal]0
foreach($v in $values) {
    $priorWeight+=[decimal]$v.PriorP*(Rounded $v.Prior)
    $afterFormula+=[decimal]$v.PriorP*(Rounded $v.Corrected)
    $afterAll+=[decimal]$v.Probability*(Rounded $v.Corrected)
    $weight+=[decimal]$v.Probability
}
if($weight -ne 1) { throw "Weights total $weight" }
'Printed-row weighted pre-audit {0:N2}, after F1 {1:N2}, after all {2:N2}; F1 exact effect {3:N5}, F2 exact effect {4:N5}' -f $priorWeight,$afterFormula,$afterAll,($afterFormula-$priorWeight),($afterAll-$afterFormula)
$json= "[`r`n"+((@($values | ForEach-Object { '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $_.Name,$_.Probability,(Rounded $_.Corrected) })) -join ",`r`n")+"`r`n]"
$json | Set-Content -Encoding UTF8 "$PSScriptRoot\03-refute-outcomes.json"
$json
