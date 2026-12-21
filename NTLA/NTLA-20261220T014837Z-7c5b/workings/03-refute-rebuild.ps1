param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-drivers.ps1') # Source assumptions only, no prior schedules or DCF routines.

$discount = [double]($Treasury+$EquityPremium)
$taxRate = $TaxTerms.Fed+$TaxTerms.StateNet
$quarterDays = ($FiscalClose-$BalanceDate).Days
$elapsed = ($ValuationDate-$BalanceDate).Days/$quarterDays
$stub = 1-$elapsed
$fy27 = ($ValuationDate.AddYears(1)-$FiscalClose).Days/365
$legacyStubTax = $TaxTerms.PriorResearchTaxDeduction2026*($FiscalClose-$ValuationDate).Days/365
$q4Pretax = $Q4.Collaboration-$Q4.Research-$Q4.SellingAndAdmin-$Q4.Sbc-$Q4.PpeDa-$Q4.CashRent-$Q4.LeaseRelease+$Q4.TreasuryIncome-$Q4.InterestAndFees
$q4Cash = $q4Pretax+$Q4.Sbc+$Q4.PpeDa+$Q4.LeaseRelease-$Q4.Capex-$Q4.WorkingCapitalUse
$cash0 = $Latest.CashAndSecurities+$elapsed*$q4Cash-$Latest.UnpaidLoanFees
$excess = $cash0-$MinimumCash+$Latest.Investments
$otherOp = $Latest.RestrictedCash+$Latest.OtherAssets-$Latest.DeferredLoanFees
$leaseAtSep = $Latest.LeaseAsset-$Latest.LeaseLiability
$wcAtSep = $Latest.Receivables+$Latest.Inventory+$Latest.Prepaids-$Latest.Payables-($Latest.Accruals-$Latest.UnpaidLoanFees)
$capitalAtSep = $MinimumCash+$otherOp+$leaseAtSep+$wcAtSep+$Latest.Ppe
$debtFraction = $Latest.DebtBook/$capitalAtSep
$openingLossAdds = $TaxTerms.YtdBookLoss-$elapsed*$q4Pretax+$TaxTerms.PriorResearchTaxDeduction2026*(($ValuationDate-[datetime]'2025-12-31').Days/365)

function Invoke-Tax([double]$Income, [int]$Year, [double[]]$Balances) {
    # Balances: old federal loss, newer federal loss, state loss, federal credit, state credit.
    $b = [double[]]$Balances.Clone()
    if ($Year -ge 3) { $b[4] *= .9 }
    if ($Year -ge 8) { $b[0]=0; $b[2]*=.95; $b[3]*=.9 }
    if ($Income -le 0) {
        $b[1] -= $Income; $b[2] -= $Income
        return [pscustomobject]@{ Paid=0.0; Balances=$b }
    }
    $takenOld = [math]::Min($Income,$b[0]); $b[0]-=$takenOld
    $currentFederal = $Income-$takenOld
    $takenNew = [math]::Min($b[1],$currentFederal*$TaxTerms.FederalNolLimit); $b[1]-=$takenNew
    $takenState = [math]::Min($b[2],$Income*$TaxTerms.StateNolLimit); $b[2]-=$takenState
    $taxFederal = $TaxTerms.Fed*($currentFederal-$takenNew)
    $taxState = $TaxTerms.StateNet*($Income-$takenState)
    $creditFederal = [math]::Min($b[3],$taxFederal*$TaxTerms.FederalCreditUse); $b[3]-=$creditFederal
    $creditState = [math]::Min($b[4],$taxState*$TaxTerms.StateCreditUse); $b[4]-=$creditState
    [pscustomobject]@{ Paid=$taxFederal+$taxState-$creditFederal-$creditState; Balances=$b }
}

function Get-IndependentValue([string]$Id,[double]$Rate,[int]$Stage,[bool]$ZeroNew,$Peak) {
    $case=$DcfInputs[$Id]
    $carry=[double[]]@(0,0,0)
    $programs=@(
        @{New=$HaeEntrants; Market=$HaeNewMarkets; Attrition=$HaeDropout; Units=$case.H; Price=$case.PriceH; Cost=$HaeCost},
        @{New=$PnEntrants; Market=$PnNewMarkets; Attrition=$PnDropout; Units=$case.P; Price=$case.PriceP; Cost=$PnCost},
        @{New=$CmEntrants; Market=$CmNewMarkets; Attrition=$CmDropout; Units=$case.C; Price=$case.PriceC; Cost=$CmCost}
    )
    $debt=$Latest.DebtFace; $drawn=0.0; $cashFloor=$MinimumCash
    $pp=$Latest.Ppe+($Q4.Capex-$Q4.PpeDa)*$elapsed
    $lease=$leaseAtSep-$Q4.LeaseRelease*$elapsed
    $working=$wcAtSep+$Q4.WorkingCapitalUse*$elapsed
    $rights=0.0; $rightsAmort=0.0
    $taxBalances=[double[]]@($TaxTerms.Pre2018,($TaxTerms.Post2017+$openingLossAdds),($TaxTerms.StateNol+$openingLossAdds),$TaxTerms.FedCredit,$TaxTerms.StateCredit)
    $opEquity=$cashFloor+$working+$pp+$lease+$otherOp-$debt
    $pvYears=0.0; $results=[Collections.Generic.List[object]]::new()
    for ($year=1;$year -le 10;$year++) {
        $i=$year-1
        $periodFraction=if ($year -eq 1) {$fy27} else {1.0}
        $periodStub=if ($year -eq 1) {$stub} else {0.0}
        $units=[double[]]@(0,0,0); $sales=[double[]]@(0,0,0); $cogs=[double[]]@(0,0,0)
        for ($p=0;$p -lt 3;$p++) {
            $driver=$programs[$p]
            $stock=$carry[$p]*(1-$driver.Attrition)+($driver.New[$i]+$driver.Market[$i])*$case.Reach[$p]
            $units[$p]=[math]::Min([double]$driver.Units[$i],[math]::Floor($stock*$MaxAnnualReach))
            $carry[$p]=$stock-$units[$p]
            $sales[$p]=$units[$p]*$driver.Price[$i]/1000
            $cogs[$p]=$units[$p]*$driver.Cost[$i]*$case.UnitCostMultiplier/1000
        }
        $attr=$sales[1]+$sales[2]; $product=$sales[0]+$attr
        $collab=$case.ResearchT[$i]*$periodFraction*$case.ReimburseEligible[$i]*$PartnerShare+$Q4.Collaboration*$periodStub
        $salesTotal=$product+$collab
        $manufacturing=$cogs[0]+$cogs[1]+$cogs[2]
        $royalty=$product*$case.Royalty
        $research=($case.ResearchH[$i]+$case.ResearchT[$i]+$case.ResearchShared[$i])*$periodFraction+$Q4.Research*$periodStub
        $sellingAttr=$case.SalesT[$i]*$periodFraction+$attr*$AttrVariableSelling
        $selling=($case.SalesH[$i]+$case.Gna[$i])*$periodFraction+$Q4.SellingAndAdmin*$periodStub+$sales[0]*$HaeVariableSelling+$sellingAttr
        $payPartner=$PartnerShare*[math]::Max(0.0,$attr*(.96-$case.Royalty)-$cogs[1]-$cogs[2]-$sellingAttr)
        $sbc=$case.Sbc[$i]*$periodFraction+$Q4.Sbc*$periodStub
        $prepaidRentRunoff=[math]::Min($lease,$LeaseRelease[$i]*$periodFraction+$Q4.LeaseRelease*$periodStub)
        $rent=($FixedCashRent[$i]+$VariableRent[$i]+$NewLeaseRent[$i])*$periodFraction+$Q4.CashRent*$periodStub+$prepaidRentRunoff
        $cap=$case.Capex[$i]*$periodFraction+$Q4.Capex*$periodStub
        $daRights=[math]::Min($rights,$rightsAmort)
        $da=$pp/7+$cap/14+$daRights
        $profit=$salesTotal-$manufacturing-$royalty-$payPartner-$research-$selling-$sbc-$rent-$da
        $tr=$case.Terms
        $ar=($product*$tr.ReceivableDays+$collab*60)/365
        $inventory=$manufacturing*$tr.InventoryDays/365
        $prepaid=$research*$tr.PrepaidRatio
        $operatingLiabilities=($manufacturing+$research*$tr.OutsourcedResearch)*$tr.PayableDays/365+($research+$selling)*$tr.AccruedRatio
        $wc=$ar+$inventory+$prepaid-$operatingLiabilities
        if ($null -ne $Peak -and $year -ge $Peak.Year) {
            $profit=$salesTotal*$Peak.Margin
            $cap=$salesTotal*$Peak.CapexRatio
            $da=$salesTotal*$Peak.DaRatio
            $revisedWc=$salesTotal*$Peak.WcRatio
            $prepaid += [math]::Max(0.0,$revisedWc-$wc)
            $operatingLiabilities += [math]::Max(0.0,$wc-$revisedWc)
            $wc=$revisedWc
        }
        $minimum=if ($ZeroNew) {[math]::Min($Latest.DebtFace,[double]$case.CashReserve[$i])} else {$case.CashReserve[$i]}
        $wcUse=$wc-$working+$minimum-$cashFloor
        $ordinaryInvestment=$cap-$da+$wcUse+$case.LicenseUpfront[$i]-$prepaidRentRunoff
        $rightsAdd=$case.LicenseUpfront[$i]+[math]::Max(0.0,$LongGrowth/$discount*[math]::Max(0.0,$profit*(1-$taxRate))-$ordinaryInvestment)*$RenewalTransition[$i]
        $investment=$cap-$da+$wcUse+$rightsAdd-$prepaidRentRunoff
        $loan=0.0
        if ($year -le 5) {
            $old=if ($year -eq 5) {259/365} else {1.0}
            $interest=$debt*($old*$DebtTerms.OrbiMedRate+(1-$old)*$DebtTerms.RefiRate)
            if ($year -le 3) {
                $feeExposure=if ($year -eq 3) {102/365} else {1.0}
                $interest+=($DebtTerms.InitialCommitments-$drawn)*$DebtTerms.UndrawnFee*$feeExposure
            }
            if (!$ZeroNew) {$loan=$case.Draws[$i]}
            $interest += $loan*$DebtTerms.RefiFee
            if ($year -eq 5) {$interest+=$debt*($DebtTerms.ExitFee+$DebtTerms.RefiFee)}
            $drawn+=$loan
        } else {
            $interest=$debt*$DebtTerms.RefiRate
            if (!$ZeroNew) {$loan=[math]::Max(-$debt,$debtFraction*$investment)}
        }
        $debt+=$loan
        $beforeTax=$profit-$interest
        $deduction=$TaxTerms.Deduction[$i]
        if ($Stage -ge 2 -and $year -eq 1) {$deduction+=$legacyStubTax}
        $tax=Invoke-Tax ($beforeTax-$deduction) $year $taxBalances
        $taxBalances=$tax.Balances
        $income=$beforeTax-$tax.Paid
        $owner=$income-$investment+$loan
        $pv=$owner/[math]::Pow(1+$Rate,$year)
        $pvYears+=$pv
        $pp+=$cap-($da-$daRights)
        $rights+=$rightsAdd-$daRights
        $rightsAmort+=$rightsAdd/$LicenseAmortizationYears
        $lease-=$prepaidRentRunoff
        $cashFloor=$minimum; $working=$wc
        $assets=$cashFloor+$ar+$inventory+$prepaid+$pp+$rights+$lease+$otherOp
        $opEquity+=$income-$owner
        if ([math]::Abs($assets-$operatingLiabilities-$debt-$opEquity) -gt 0.000001) {throw "$Id period $year does not balance."}
        $results.Add([pscustomobject]@{ Year=$year; Revenue=$salesTotal; Hae=$sales[0]; Pn=$sales[1]; Cm=$sales[2]; Collab=$collab; EBIT=$profit; Margin=$profit/$salesTotal; Interest=$interest; Tax=$tax.Paid; Income=$income; EPS=$income/$Shares; Capex=$cap; DA=$da; WCInvestment=$wcUse; OtherInvestment=$rightsAdd-$prepaidRentRunoff; Investment=$investment; Borrowing=$loan; Owner=$owner; PV=$pv; Cash=$cashFloor; Assets=$assets; OperatingLiabilities=$operatingLiabilities; Debt=$debt; Equity=$opEquity; CapexRatio=$cap/$salesTotal; DaRatio=$da/$salesTotal; WcRatio=$wc/$salesTotal })
    }
    $last=$results[9]
    $ebit11=$last.EBIT*(1+$LongGrowth)
    $interest11=$debt*$DebtTerms.RefiRate
    $net11=($ebit11-$interest11)*(1-$taxRate)
    $investment11=$LongGrowth/$Rate*$ebit11*(1-$taxRate)
    $borrow11=if ($ZeroNew) {0.0} else {$debtFraction*$investment11}
    $owner11=$net11-$investment11+$borrow11
    $terminal=$owner11/($Rate-$LongGrowth)
    $steadyOpeningDebt=$borrow11/$LongGrowth
    $debtAdjustment=if ($Stage -ge 1) {($steadyOpeningDebt-$debt)*$DebtTerms.RefiRate*(1-$taxRate)*(1/$Rate-1/($Rate-$LongGrowth))} else {0.0}
    $pvTerminal=$terminal/[math]::Pow(1+$Rate,10)
    $pvDebtAdjustment=$debtAdjustment/[math]::Pow(1+$Rate,10)
    $pvTaxTail=0.0
    for ($yr=11;$yr -le 60;$yr++) {
        if (($taxBalances | Measure-Object -Sum).Sum -lt .001) {break}
        $growth=[math]::Pow(1+$LongGrowth,$yr-11)
        $tailDebt=if ($Stage -ge 1) {$debt+$steadyOpeningDebt*($growth-1)} else {$debt*$growth}
        $pre=$ebit11*$growth-$tailDebt*$DebtTerms.RefiRate
        if ($pre -le 0) {break}
        $tax=Invoke-Tax $pre $yr $taxBalances
        $taxBalances=$tax.Balances
        $pvTaxTail+=($pre*$taxRate-$tax.Paid)/[math]::Pow(1+$Rate,$yr)
    }
    $equityValue=$pvYears+$pvTerminal+$pvDebtAdjustment+$pvTaxTail+$excess
    [pscustomobject]@{ Id=$Id; Years=$results.ToArray(); Value=$equityValue/$Shares; Total=$equityValue; Explicit=$pvYears; PVTerminal=$pvTerminal; DebtPV=$pvDebtAdjustment; TaxPV=$pvTaxTail; TerminalInterest=$interest11; Debt10=$debt; Borrow11=$borrow11; SteadyDebt=$steadyOpeningDebt; TerminalOwner=$owner11 }
}

$summary=[Collections.Generic.List[object]]::new()
foreach ($id in $DcfInputs.Keys) {
    $original=Get-IndependentValue $id $discount 0 $false $null
    $debtFix=Get-IndependentValue $id $discount 1 $false $null
    $final=Get-IndependentValue $id $discount 2 $false $null
    $peak=$final.Years | Sort-Object -Property @{Expression='Margin';Descending=$true},Year | Select-Object -First 1
    $low=Get-IndependentValue $id ($discount-.01) 2 $false $null
    $high=Get-IndependentValue $id ($discount+.01) 2 $false $null
    $no=Get-IndependentValue $id $discount 2 $true $null
    $peakCase=Get-IndependentValue $id $discount 2 $false $peak
    $summary.Add([pscustomobject]@{ Id=$id; Name=$DcfInputs[$id].Name; Probability=$DcfInputs[$id].Probability; Rebuilt=$original.Value; DebtFix=$debtFix.Value; Final=$final.Value; LowRate=$low.Value; HighRate=$high.Value; NoNew=$no.Value; Peak=$peakCase.Value; PeakYear=$peak.Year; P5=$final.Years[4].Revenue; P10=$final.Years[9].Revenue; P1Rev=$final.Years[0].Revenue; P1Net=$final.Years[0].Income; P2Rev=$final.Years[1].Revenue; P2Net=$final.Years[1].Income; PVExplicit=$final.Explicit; PVTerminal=$final.PVTerminal; PVDebt=$final.DebtPV; PVTax=$final.TaxPV; Equity=$final.Total; Debt10=$final.Debt10; Borrow11=$final.Borrow11; SteadyDebt=$final.SteadyDebt; TerminalOwner=$final.TerminalOwner })
    if ($WriteSchedules) { $final.Years | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id.csv") -NoTypeInformation -Encoding UTF8 }
}
$proceeds=[math]::Max(0.0,$cash0-$Liquidation.OperationsAndInvestment)+$Liquidation.TechnologySale+7.982*$Liquidation.PublicInvestmentRetention+3.515*$Liquidation.PrivateInvestmentRetention+$Liquidation.ReceivablesAndPpe+$Liquidation.TrappedCashRecovery
$claims=$Latest.DebtFace*(1+$DebtTerms.ExitFee)+$Liquidation.DebtInterestAndFeesDue+$Liquidation.OtherClaims+$Liquidation.LeaseSettlement+$Liquidation.WinddownAndPatientCosts
$unfloored=($proceeds-$claims)/[math]::Pow(1+$discount,$Liquidation.Time)
$recovery=[math]::Max(0.0,$unfloored)/$Shares
$summary.Add([pscustomobject]@{ Id='F'; Name=$Liquidation.Name; Probability=$Liquidation.Probability; Rebuilt=$recovery; DebtFix=$recovery; Final=$recovery; LowRate=$recovery; HighRate=$recovery; NoNew=$recovery; Peak=$recovery; PeakYear=$null; P5=$null; P10=$null; P1Rev=$null; P1Net=$null; P2Rev=$null; P2Net=$null; PVExplicit=$null; PVTerminal=$null; PVDebt=$null; PVTax=$null; Equity=0; Debt10=$null; Borrow11=$null; SteadyDebt=$null; TerminalOwner=$null })
$prob=[decimal](($summary | Measure-Object Probability -Sum).Sum)
if ($prob -ne 1d) {throw 'Probabilities do not add to one.'}
$rawTotals=@{}; $printedTotals=@{}
foreach ($key in @('Rebuilt','DebtFix','Final')) {
    $rawTotals[$key]=($summary | ForEach-Object { $_.Probability*$_.$key } | Measure-Object -Sum).Sum
    $printedTotals[$key]=($summary | ForEach-Object { [decimal]$_.Probability*[math]::Round([decimal]$_.$key,2) } | Measure-Object -Sum).Sum
}
foreach ($row in $summary) {
    '{0} | {1:F6} | {2:F6} | {3:F6} | {4:F4} | {5:F4} | {6:F4} | {7:F4} | peak {8} | P5 {9:F3} | P10 {10:F3} | PV explicit {11:F3} | PV term {12:F3} | PV debt {13:F3} | PV tax {14:F3} | equity {15:F3} | D10 {16:F3} | b11 {17:F3} | equivDebt {18:F3}' -f $row.Id,$row.Rebuilt,$row.DebtFix,$row.Final,$row.LowRate,$row.HighRate,$row.NoNew,$row.Peak,$row.PeakYear,$row.P5,$row.P10,$row.PVExplicit,$row.PVTerminal,$row.PVDebt,$row.PVTax,$row.Equity,$row.Debt10,$row.Borrow11,$row.SteadyDebt
}
'Unfloored F: gross proceeds {0:F3}, claims {1:F3}, present value {2:F3}.' -f $proceeds,$claims,$unfloored
'Omitted 2026 stub deduction {0:F6}. Opening cash {1:F6}; excess {2:F6}; L {3:P9}.' -f $legacyStubTax,$cash0,$excess,$debtFraction
'Weighted raw {0:F8} / {1:F8} / {2:F8}; from printed cents {3:F8} / {4:F8} / {5:F8}.' -f $rawTotals.Rebuilt,$rawTotals.DebtFix,$rawTotals.Final,$printedTotals.Rebuilt,$printedTotals.DebtFix,$printedTotals.Final
'Weighted effects: debt {0:F8}, stub {1:F8}.' -f ($rawTotals.DebtFix-$rawTotals.Rebuilt),($rawTotals.Final-$rawTotals.DebtFix)
if ([math]::Round($rawTotals.Final,2) -ne [math]::Round($printedTotals.Final,2)) {throw 'Printed outcome table rounds to a different weighted cent.'}
if ($WriteSchedules) {
    $summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    $items=foreach ($row in $summary) { '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $row.Name,$row.Probability,$row.Final }
    $json="[`n"+($items -join ",`n")+"`n]"
    $check=ConvertFrom-Json -InputObject $json
    $jsonTotal=($check | ForEach-Object { $_.probability*$_.fair_value } | Measure-Object -Sum).Sum
    if ([math]::Round($jsonTotal,2) -ne [math]::Round($printedTotals.Final,2)) {throw 'JSON and table differ.'}
    [IO.File]::WriteAllText((Join-Path $PSScriptRoot '03-refute-outcomes.json'),$json)
}
