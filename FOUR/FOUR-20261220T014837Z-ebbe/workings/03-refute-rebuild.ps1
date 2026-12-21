param([switch]$WriteWorkings)
$ErrorActionPreference = 'Stop'

# Reuse the scenario input data only. None of the model's derived values,
# operating schedules, forecasting functions, or valuation functions are loaded.
$priorScript = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$priorText = Get-Content -Raw -Encoding UTF8 -LiteralPath $priorScript
$inputEnd = $priorText.IndexOf('# Opening balance-sheet classification and bridge.')
if ($inputEnd -lt 0) { throw 'Input boundary missing in the prior model.' }
. ([scriptblock]::Create($priorText.Substring(0,$inputEnd)))

# Audit choices and source-backed formula switches are independent of prior output.
$auditInputs = @{
    PrintedValues=@{A=96.58;B=191.88;C=38.85;D=75.49;E=58.46;F=0.00}
    ApplyTerminalDebtContinuity=$true
}
$nearCash = $cashBridge.RequiredCash + $cashBridge.TrappedCash
$normalizedCapital = $book.TotalAssets - $book.DTA - $book.PrivateInvestments - $book.Cash + $nearCash -
    ($book.SettlementLiabilities + $book.AccountsPayable + $book.Accruals + $book.Leases + $book.OtherLiabilities - $book.Earnouts)
$debtShare = $book.GrossDebt / $normalizedCapital
$openingCash = $book.Cash + $cashBridge.OperatingCashToDate -
    ($cashBridge.ParamountCash + $cashBridge.InterimCommonBuybacks + $cashBridge.PreferredPaid +
        $cashBridge.RequiredPrincipal + $cashBridge.InterimTRA)
$economicDebt = $book.GrossDebt - $book.SepEuroDebt + 1115 * $usdPerEur -
    $cashBridge.RequiredPrincipal - $cashBridge.ConvertibleReserve
$netExcess = $openingCash - ($nearCash+$cashBridge.ConvertibleReserve) + $cashBridge.InvestmentRecovery -
    ($book.TRA-$cashBridge.InterimTRA+$book.Earnouts+$cashBridge.ParamountEarnout)
$referenceReceivables = $book.Receivables + $book.Prepaids
$referenceTradePayables = $book.AccountsPayable + $book.Accruals - $book.Earnouts
$referenceNetTrade = $referenceReceivables-$referenceTradePayables
$openingNetWC = $nearCash+$referenceNetTrade+$book.SettlementAssets-$book.SettlementLiabilities
$periodFraction = $stubDays/$q4Days
$periods = 10
$preferredShares = 10253296/1000000
$openTaxLoss = $cashBridge.DeferredTaxShield

# Independent reconstruction of the operating drivers going into each case.
function New-DriverStrip {
    param($case)
    for ($year=1; $year -le $periods; $year++) {
        $j=$year-1
        $cyclicMix=$normalizationShare[$j]
        $processed=$case.Volume[$j]*($volumeShock[$j]-$cyclicMix*(1-$cycle.Volume))
        $cardAndGateway=$case.Volume[$j]*($case.NetCard[$j]+10)/10*
            ($retainedShock[$j]-$cyclicMix*(1-$cycle.Retained))
        $refundFee=$case.Eligible[$j]*$case.TFSYield[$j]/10*
            ($tfsShock[$j]-$cyclicMix*(1-$cycle.TFS))
        if ($year -eq 3) { $refundFee=$case.Eligible[1]*$case.TFSYield[1]/10*$tfsShock[2] }
        $subFee=$case.Locations[$j]*$case.Price[$j]/1000
        $basePayments=$cardAndGateway+$processed*$case.Alt[$j]/10+.09*$refundFee
        $network=$processed*$case.Network[$j]/10
        $calendarBase=$basePayments+$refundFee+$subFee
        if ($year -eq 1) {
            $q4payments=$q4.NetRevenue-$q4.Subscription-$q4.TFS
            $processed=(1-$q4FY27.Volume*$periodFraction)*$processed+$q4.Volume*$periodFraction
            $network=(1-$q4FY27.Volume*$periodFraction)*$network+$q4.Network*$periodFraction
            $basePayments=(1-$q4FY27.NetPayment*$periodFraction)*$basePayments+$q4payments*$periodFraction
            $refundFee=(1-$q4FY27.TFS*$periodFraction)*$refundFee+$q4.TFS*$periodFraction
            $subFee=(1-$q4FY27.Subscription*$periodFraction)*$subFee+$q4.Subscription*$periodFraction
        }
        $feeBase=$basePayments+$refundFee+$subFee
        $refundFootprint=if ($case.Name -eq 'Direct Refunds') {
            [Math]::Max(.54,[Math]::Pow($case.TFSYield[$j]/153,.72))
        } else {1}
        $refundFixed=$cost.RefFixed*$refundFootprint*[Math]::Pow(1+$cost.RefFixedInflation,$j)*
            [Math]::Pow($case.Eligible[$j]/33,$cost.RefFixedVolumeElasticity)*
            ($tfsFixedShock[$j]-$cyclicMix*(1-$cycle.TFSFixed))
        $platformFixed=$cost.MerchantCashFixed*$case.CostScale*[Math]::Pow(1+$cost.MerchantFixedInflation,$j)*
            [Math]::Pow($feeBase/2800,$cost.MerchantFixedVolumeElasticity)
        $opex=$case.PayCost[$j]*$basePayments + $case.TFSVariable*$refundFee + $refundFixed +
            $cost.SoftwareCashCost*$subFee + ($cost.CorporateVariable+$cost.SBC)*$feeBase + $platformFixed +
            $case.Integration[$j]+$transitionalCost[$j]+$cyclicMix*$cycle.TransitionCost
        $k=$capexShock[$j]-$cyclicMix*(1-$cycle.Capex)
        $spend=@(($case.Equipment*$feeBase*$k),($case.Software*$feeBase*$k),($case.Customer*$feeBase*$k),$case.Deals[$j])
        if ($year -eq 1) {
            $annualCashCosts=$opex*$calendarBase/$feeBase
            $opex=$annualCashCosts*(1-$q4FY27.Cost*$periodFraction)+($q4.NetRevenue-$q4.CashEBITDA)*$periodFraction
            $remainingFY27=1-$q4FY27.Spend*$periodFraction
            $spend=@(
                ($case.Equipment*$calendarBase*$remainingFY27+$q4.TangibleSpend*$periodFraction),
                ($case.Software*$calendarBase*$remainingFY27+$q4.SoftwareSpend*$periodFraction),
                ($case.Customer*$calendarBase*$remainingFY27+$q4.CustomerSpend*$periodFraction),
                ($case.Deals[$j]*$remainingFY27+$q4.AcquisitionSpend*$periodFraction)
            )
        }
        $operatingCash=$cashBridge.TrappedCash+$cashBridge.RequiredCash*$feeBase/$cost.BaseRetained
        $netTrade=$referenceNetTrade + $cost.CoreIncrementalNWC*($feeBase-$cost.BaseRetained) +
            $cost.TFSNetAdvances*($refundFee*($tfsInventoryShock[$j]+$cyclicMix*($cycle.Aging-1))-$cost.BaseTFS)
        $netSettlement=$cost.SettlementNetRate*$feeBase
        [pscustomobject]@{
            Period=$year; Processed=$processed; Gross=$feeBase+$network; FeeBase=$feeBase
            PaymentFees=$basePayments; RefundFees=$refundFee; SubFees=$subFee; CashCosts=$opex
            NWC=$operatingCash+$netTrade+$netSettlement; Additions=$spend
        }
    }
}
function Get-AuditValue {
    param(
        $case,$driverStrip,[decimal]$discount,
        [bool]$noBorrow=$false,$peak=$null,$baseRows=$null,[bool]$debtContinuity=$false
    )
    $cashDebt=$economicDebt
    $openingWC=$openingNetWC
    $openingLoss=$openTaxLoss
    $bookProperty=$book.Tangible
    $bookSoftware=$book.Software
    $bookCustomer=$book.CustomerAssets
    $bookOld=$book.Intangibles-$book.Software
    $bookDeal=$cashBridge.ParamountFiniteAssets
    $bookRights=0.0
    $rows=@()
    foreach ($line in $driverStrip) {
        $j=$line.Period-1
        $add=$line.Additions.Clone()
        $working=$line.NWC
        $growthRights=0.0
        if ($null -ne $peak) {
            $ratio=$line.Gross/$peak.Gross
            $working=$peak.WC*$ratio
            $add=@(($peak.Equipment*$ratio),$baseRows[$j].Software,$baseRows[$j].Customer,$baseRows[$j].Acquisitions)
            $growthRights=$baseRows[$j].GrowthRights
        }
        $dProperty=($bookProperty+.5*$add[0])/$cost.EquipmentYears
        $dSoftware=($bookSoftware+.5*$add[1])/$cost.SoftwareYears
        $dCustomer=($bookCustomer+.5*$add[2])/$cost.CustomerYears
        $dOld=[Math]::Min([double]$bookOld,[double]$legacyDA[$j])
        $dDeal=($bookDeal+$add[3]*.5*$cost.AcquiredIntangibleShare)/$cost.AcquiredNewYears
        $dRights=$bookRights/10
        if ($line.Period -eq 1) {
            $dOld=($dOld*(1-$q4FY27.Cost*$periodFraction))+$q4.AcquisitionDA*$periodFraction
        }
        if ($null -ne $peak) {
            $depreciation=$peak.DA*$ratio
            $ebit=$peak.EBIT*$ratio
        } else {
            $depreciation=$dProperty+$dSoftware+$dCustomer+$dOld+$dDeal+$dRights
            $ebit=$line.FeeBase-$line.CashCosts-$depreciation
        }
        $dWC=$working-$openingWC
        $beforeMature=($add | Measure-Object -Sum).Sum-$depreciation+$dWC
        if ($null -eq $peak -and $line.Period -ge 9) {
            $requiredInvestment=$ebit*(1-$taxRate)*$g/$r
            $growthRights=[Math]::Max(0.0,($requiredInvestment-$beforeMature)*($line.Period-8)/2)
        }
        $totalInvestment=$beforeMature+$growthRights
        $marketCoupon=$case.DebtRate[$j]
        $interest=$cashDebt*$marketCoupon
        if ($line.Period -eq 1) { $interest+=$cashBridge.ConvertibleReserve*$oldNoteCoupon*$oldNoteDays/365 }
        $pretax=$ebit-$interest
        $availableLoss=$openingLoss+[Math]::Max(0.0,-$pretax*$taxDomesticShare)
        $lossUsed=[Math]::Min($availableLoss,[Math]::Min($taxAnnualLossUseMax,[Math]::Max(0.0,$pretax*$taxDomesticShare*$taxLossCap)))
        $closingLoss=$availableLoss-$lossUsed
        $taxable=$pretax-$taxCreditDirect[$j]/$taxRate-$lossUsed*$taxLossRate/$taxRate
        $tax=[Math]::Max(0.0,$taxable*$taxRate)
        $preferred=if ($line.Period -eq 1) {$preferredAnnual} elseif ($line.Period -eq 2) {$preferredAnnual*$preferredPeriod2} else {0}
        $minority=$minorityTfsRate*$line.RefundFees
        $ni=$pretax-$tax-$preferred-$minority
        $borrow=if ($noBorrow) {0.0} else {$debtShare*$totalInvestment}
        $owner=$ni-($totalInvestment-$borrow)
        $cashDebt+=$borrow
        $openingLoss=$closingLoss
        $openingWC=$working
        $bookProperty+=$add[0]-$dProperty
        $bookSoftware+=$add[1]-$dSoftware
        $bookCustomer+=$add[2]-$dCustomer
        $bookOld-=$dOld
        $bookDeal+=$add[3]*$cost.AcquiredIntangibleShare-$dDeal
        $bookRights+=$growthRights-$dRights
        $rows += [pscustomobject]@{
            Period=$line.Period; Gross=$line.Gross; FeeBase=$line.FeeBase; EBIT=$ebit; DA=$depreciation
            Interest=$interest; IncomeTax=$tax; Minority=$minority; Preferred=$preferred; NI=$ni; WC=$working
            Equipment=$add[0]; DWC=$dWC; Software=$add[1]; Customer=$add[2]; Acquisitions=$add[3]
            GrowthRights=$growthRights; NetInvestment=$totalInvestment; NetBorrowing=$borrow
            OwnerCF=$owner; PV=$owner/[Math]::Pow(1+[double]$discount,$line.Period); ClosingDebt=$cashDebt
        }
    }
    $last=$rows[-1]
    $terminalEBIT=$last.EBIT*(1+$g)
    $terminalNOPAT=$terminalEBIT*(1-$taxRate)
    $terminalInterest=$last.ClosingDebt*$case.DebtRate[-1]
    $terminalMinority=$last.Minority*(1+$g)
    $terminalNI=$terminalEBIT-$terminalInterest-[Math]::Max(0.0,($terminalEBIT-$terminalInterest)*$taxRate)-$terminalMinority
    $terminalInvestment=$g/[double]$discount*$terminalNOPAT
    $terminalBorrow=if ($noBorrow) {0.0} else {$debtShare*$terminalInvestment}
    $terminalCF=$terminalNI-$terminalInvestment+$terminalBorrow
    $disc=[double]$discount
    $terminal= $terminalCF/($disc-$g)

    # Independently roll B_t and interest forever. The first-year owner cash
    # flow is identical; subsequent interest is not generally growing at g.
    $interestMismatch=($terminalBorrow/$g-$last.ClosingDebt)*$case.DebtRate[-1]*(1-$taxRate)
    $interestContinuityCorrection=-$interestMismatch*(1/($disc-$g)-1/$disc)
    $unflooredTermWithContinuity=$terminal+$interestContinuityCorrection
    $directTailPV=0.0
    $rollDebt=$last.ClosingDebt
    for ($k=1; $k -le 500; $k++) {
        $scale=[Math]::Pow(1+$g,$k-1)
        $rolledInterest=$rollDebt*$case.DebtRate[-1]
        $taxableTail=$terminalEBIT*$scale-$rolledInterest
        $rolledTax=[Math]::Max(0.0,$taxableTail*$taxRate)
        $rolledOwnerCF=$taxableTail-$rolledTax-$terminalMinority*$scale-($terminalInvestment-$terminalBorrow)*$scale
        $directTailPV += $rolledOwnerCF/[Math]::Pow(1+$disc,$k)
        $rollDebt += $terminalBorrow*$scale
    }
    if ([Math]::Abs($unflooredTermWithContinuity-$directTailPV) -gt .00001) {
        throw "Terminal formula and 500-period loan roll differ for $($case.Name)."
    }
    if ($debtContinuity) { $terminal=$unflooredTermWithContinuity }
    $explicit=($rows | Measure-Object -Property PV -Sum).Sum
    [pscustomobject]@{
        Rows=$rows; PVExplicit=$explicit; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT
        TerminalInterest=$terminalInterest; TerminalCommonNI=$terminalNI; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalBorrow; TerminalCF=$terminalCF; TerminalGrowthCF=$terminalCF-$interestMismatch
        TerminalLevelCF=$interestMismatch; TerminalOpeningDebt=$last.ClosingDebt
        TerminalImpliedDebt=$terminalBorrow/$g; TerminalDebtRate=$case.DebtRate[-1]
        TerminalTV=$terminal; PVTerminal=$terminal/[Math]::Pow(1+$disc,$periods)
        DebtContinuityTV=$unflooredTermWithContinuity; DebtContinuityDeltaPerShare=$interestContinuityCorrection/[Math]::Pow(1+$disc,$periods)/$shares
        Value=($explicit+$netExcess+$terminal/[Math]::Pow(1+$disc,$periods))/$shares
    }
}

$meta=@()
$all=@{}
foreach ($key in $paths.Keys) {
    $case=$paths[$key]
    $drivers=@(New-DriverStrip $case)
    $benchmark=Get-AuditValue $case $drivers $r
    $adopted=Get-AuditValue $case $drivers $r $false $null $null $auditInputs.ApplyTerminalDebtContinuity
    $top=$benchmark.Rows | Sort-Object @{Expression={$_.EBIT/$_.Gross};Descending=$true},Period | Select-Object -First 1
    $lo=Get-AuditValue $case $drivers ($r-.01) $false $null $null $auditInputs.ApplyTerminalDebtContinuity
    $hi=Get-AuditValue $case $drivers ($r+.01) $false $null $null $auditInputs.ApplyTerminalDebtContinuity
    $none=Get-AuditValue $case $drivers $r $true $null $null $auditInputs.ApplyTerminalDebtContinuity
    $pinned=Get-AuditValue $case $drivers $r $false $top $benchmark.Rows $auditInputs.ApplyTerminalDebtContinuity
    $sameCent=[Math]::Round($benchmark.Value,2,[MidpointRounding]::AwayFromZero)
    $meta += [pscustomobject]@{
        ID=$key; Name=$case.Name; Probability=$case.Probability; Prior=$auditInputs.PrintedValues[$key]
        Rebuild=$sameCent; Edited=[Math]::Round($adopted.Value,2,[MidpointRounding]::AwayFromZero)
        DebtContinuityDelta=$benchmark.DebtContinuityDeltaPerShare
        P5Gap=$benchmark.Rows[4].Gross/$case.Size5-1; P10Gap=$benchmark.Rows[-1].Gross/$case.Size10-1
        Lower=$lo.Value; Upper=$hi.Value; NoBorrowing=$none.Value; Peak=$pinned.Value
    }
    $all[$key]=@{One=$benchmark.Rows[0]; Two=$benchmark.Rows[1]; Base=$benchmark; Adopted=$adopted}
}
$recoveryProceeds=$default.DistressedEBITDA*$default.SaleMultiple+$default.RealizableCash-$default.SaleCosts
$claims=$economicDebt+$default.NewDistressDebt+$default.RemainingTRA+$default.OtherClaims+$default.SubsidiaryMinority+$default.PreConversionPreference
$fBeforeFloor=($recoveryProceeds-$claims)/[Math]::Pow(1+[double]$r,$default.RecoveryPeriod)/$shares
$meta += [pscustomobject]@{
    ID='F';Name=$default.Name;Probability=$default.Probability;Prior=0;Rebuild=[Math]::Max(0,$fBeforeFloor)
    Edited=[Math]::Max(0,$fBeforeFloor);DebtContinuityDelta=0;P5Gap=$null;P10Gap=$null
    Lower=0;Upper=0;NoBorrowing=0;Peak=0
}
$probTotal=[decimal]0
$oldWeighted=[decimal]0
$newWeighted=[decimal]0
foreach ($x in $meta) {
    $probTotal += [decimal]$x.Probability
    $oldWeighted += [decimal]$x.Prior*[decimal]$x.Probability
    $newWeighted += [decimal]$x.Edited*[decimal]$x.Probability
}
if ($probTotal -ne 1) { throw 'Probability sum changed.' }
$meta | Format-Table ID,Prior,Rebuild,Edited,DebtContinuityDelta,P5Gap,P10Gap,Lower,Upper,NoBorrowing,Peak -AutoSize
"Independent capital=$normalizedCapital opening debt=$economicDebt equity bridge=$netExcess"
"Default unfloored=$fBeforeFloor"
"Weighted from printed values: prior=$([Math]::Round($oldWeighted,2)) adopted=$([Math]::Round($newWeighted,2))"
foreach ($key in $paths.Keys) {
    $v=$all[$key]
    '{0} P1 revenue {1:F2} NI {2:F2} ; P2 revenue {3:F2} NI {4:F2}' -f $key,$v.One.Gross,$v.One.NI,$v.Two.Gross,$v.Two.NI
}
if ($WriteWorkings) {
    $all.GetEnumerator() | ForEach-Object {
        $key=$_.Key
        $_.Value.Adopted.Rows | Select-Object @{Name='ID';Expression={$key}},* 
    } | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-schedules.csv')
    $meta | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv')
    $terminalRows=foreach ($key in $paths.Keys) {
        $q=$all[$key].Adopted
        [pscustomobject]@{
            ID=$key; OpeningDebt=$q.TerminalOpeningDebt; ImpliedDebt=$q.TerminalImpliedDebt
            Interest=$q.TerminalInterest; CommonNI=$q.TerminalCommonNI; NetInvestment=$q.TerminalInvestment
            Borrowing=$q.TerminalBorrowing; FirstCashFlow=$q.TerminalCF; GrowingLeg=$q.TerminalGrowthCF
            LevelLeg=$q.TerminalLevelCF; TerminalValue=$q.TerminalTV; PVExplicit=$q.PVExplicit; PVTerminal=$q.PVTerminal
        }
    }
    $terminalRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
}
