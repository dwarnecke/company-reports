param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-drivers.ps1')

$BaseRate = [double]($Treasury + $EquityPremium)
$ElapsedQ4 = ($ValuationDate - $BalanceDate).Days / ($FiscalClose - $BalanceDate).Days
$Stub = 1 - $ElapsedQ4
$NextFiscal = ($ValuationDate.AddYears(1) - $FiscalClose).Days / 365
$Q4Ebit = $Q4.Collaboration - $Q4.Research - $Q4.SellingAndAdmin - $Q4.Sbc - $Q4.PpeDa - $Q4.CashRent - $Q4.LeaseRelease
$Q4OrdinaryLoss = -($Q4Ebit + $Q4.TreasuryIncome - $Q4.InterestAndFees)
$Q4CashChange = -$Q4OrdinaryLoss + $Q4.Sbc + $Q4.PpeDa + $Q4.LeaseRelease - $Q4.Capex - $Q4.WorkingCapitalUse
$CashToday = $Latest.CashAndSecurities + $ElapsedQ4 * $Q4CashChange - $Latest.UnpaidLoanFees
$ExcessAssets = $CashToday - $MinimumCash + $Latest.Investments
$LatestOperatingCapital = $Latest.Equity + $Latest.DebtBook + $Latest.UnpaidLoanFees - $Latest.DeferredLoanFees - ($Latest.CashAndSecurities - $MinimumCash) - $Latest.Investments
$Leverage = $Latest.DebtBook / $LatestOperatingCapital
$OpeningPpe = $Latest.Ppe + $ElapsedQ4 * ($Q4.Capex - $Q4.PpeDa)
$OpeningLeaseNet = $Latest.LeaseAsset - $Latest.LeaseLiability - $ElapsedQ4 * $Q4.LeaseRelease
$OpeningNwc = $Latest.Receivables + $Latest.Inventory + $Latest.Prepaids - $Latest.Payables - $Latest.Accruals + $Latest.UnpaidLoanFees + $ElapsedQ4 * $Q4.WorkingCapitalUse
$OtherOperating = $Latest.RestrictedCash + $Latest.OtherAssets - $Latest.DeferredLoanFees
$OpeningOperatingCapital = $MinimumCash + $OpeningNwc + $OpeningPpe + $OpeningLeaseNet + $OtherOperating
if ([math]::Abs($LatestOperatingCapital - ($OpeningOperatingCapital - $ElapsedQ4 * ($Q4.Capex - $Q4.PpeDa - $Q4.LeaseRelease + $Q4.WorkingCapitalUse))) -gt 0.0001) {
    throw 'September operating capital does not reconcile to the operating assets and liabilities.'
}
$Forecast2026Loss = $TaxTerms.YtdBookLoss + $ElapsedQ4 * $Q4OrdinaryLoss + $TaxTerms.PriorResearchTaxDeduction2026 * (($ValuationDate - [datetime]'2025-12-31').Days / 365)

function New-TaxState {
    @{ FedOld=$TaxTerms.Pre2018; FedNew=$TaxTerms.Post2017+$Forecast2026Loss; State=$TaxTerms.StateNol+$Forecast2026Loss; FedCredit=$TaxTerms.FedCredit; StateCredit=$TaxTerms.StateCredit }
}

function Get-CashTax([hashtable]$TaxState, [double]$Pretax, [double]$Deduction, [int]$Year) {
    $taxable = $Pretax - $Deduction
    if ($Year -ge 3) { $TaxState.StateCredit *= 0.9 }
    if ($Year -ge 8) { $TaxState.FedCredit *= 0.9 }
    if ($Year -ge 8) { $TaxState.FedOld = 0.0; $TaxState.State *= 0.95 }
    if ($taxable -le 0) {
        $TaxState.FedNew -= $taxable
        $TaxState.State -= $taxable
        return 0.0
    }
    $oldNol = [math]::Min($TaxState.FedOld, $taxable)
    $remaining = $taxable - $oldNol
    $newNol = [math]::Min($TaxState.FedNew, $remaining * $TaxTerms.FederalNolLimit)
    $stateNol = [math]::Min($TaxState.State, $taxable * $TaxTerms.StateNolLimit)
    $TaxState.FedOld -= $oldNol
    $TaxState.FedNew -= $newNol
    $TaxState.State -= $stateNol
    $fed = ($remaining - $newNol) * $TaxTerms.Fed
    $state = ($taxable - $stateNol) * $TaxTerms.StateNet
    $fedCredit = [math]::Min($TaxState.FedCredit, $fed * $TaxTerms.FederalCreditUse)
    $stateCredit = [math]::Min($TaxState.StateCredit, $state * $TaxTerms.StateCreditUse)
    $TaxState.FedCredit -= $fedCredit
    $TaxState.StateCredit -= $stateCredit
    $fed + $state - $fedCredit - $stateCredit
}

function Get-ProgramFlow([double[]]$Slots, [double[]]$Prices, [double[]]$MarketOpen, [double[]]$Entrants, [double]$Dropout, [double]$Reach) {
    $carry = 0.0
    for ($i=0; $i -lt 10; $i++) {
        $prevalent = $carry * (1 - $Dropout) + $MarketOpen[$i] * $Reach
        $newlyEligible = $Entrants[$i] * $Reach
        $eligible = $prevalent + $newlyEligible
        $infusions = [math]::Min($Slots[$i], [math]::Floor($eligible * $MaxAnnualReach))
        $carry = $eligible - $infusions
        [pscustomobject]@{ Eligible=$eligible; New=$newlyEligible; Infusions=$infusions; EndEligible=$carry; Price=$Prices[$i]; Revenue=$infusions*$Prices[$i]/1000 }
    }
}

function Get-ProgramCosts([hashtable]$Case, [int]$Index, $Hae, $Pn, $Cm) {
    $first = $Index -eq 0
    $part = if ($first) { $NextFiscal } else { 1.0 }
    $programResearch = $Case.ResearchH[$Index] * $part
    $attrResearch = $Case.ResearchT[$Index] * $part
    $sharedResearch = $Case.ResearchShared[$Index] * $part
    $haeSales = $Case.SalesH[$Index] * $part + $Hae.Revenue * $HaeVariableSelling
    $attrSales = $Case.SalesT[$Index] * $part + ($Pn.Revenue+$Cm.Revenue) * $AttrVariableSelling
    $gna = $Case.Gna[$Index] * $part
    $collab = $attrResearch * $Case.ReimburseEligible[$Index] * $PartnerShare
    $sbc = $Case.Sbc[$Index] * $part
    $leaseCash = ($FixedCashRent[$Index]+$VariableRent[$Index]+$NewLeaseRent[$Index]) * $part
    $leaseCharge = $LeaseRelease[$Index] * $part
    $capex = $Case.Capex[$Index] * $part
    if ($first) {
        $programResearch += 19 * $Stub
        $attrResearch += 29 * $Stub
        $sharedResearch += 24 * $Stub
        $haeSales += 17 * $Stub
        $gna += 21 * $Stub
        $collab += $Q4.Collaboration * $Stub
        $sbc += $Q4.Sbc * $Stub
        $leaseCash += $Q4.CashRent * $Stub
        $leaseCharge += $Q4.LeaseRelease * $Stub
        $capex += $Q4.Capex * $Stub
    }
    $attrRevenue = $Pn.Revenue + $Cm.Revenue
    $haeCogs = $Hae.Infusions*$HaeCost[$Index]*$Case.UnitCostMultiplier/1000
    $attrCogs = ($Pn.Infusions*$PnCost[$Index]+$Cm.Infusions*$CmCost[$Index])*$Case.UnitCostMultiplier/1000
    $royalty = ($Hae.Revenue+$attrRevenue)*$Case.Royalty
    $profitShare = $PartnerShare * [math]::Max(0.0, $attrRevenue * (1-$Case.Royalty-.04) - $attrCogs - $attrSales)
    @{
        Research=$programResearch+$attrResearch+$sharedResearch; HaeResearch=$programResearch; AttrResearch=$attrResearch; SharedResearch=$sharedResearch
        SalesAdmin=$haeSales+$attrSales+$gna; HaeSales=$haeSales; AttrSales=$attrSales; Gna=$gna
        Collab=$collab; Sbc=$sbc; LeaseCash=$leaseCash; LeaseCharge=$leaseCharge; Capex=$capex
        HaeCogs=$haeCogs; AttrCogs=$attrCogs; Royalties=$royalty; PartnerProfit=$profitShare
    }
}

function Get-CaseValue([string]$Id, [double]$Rate, [bool]$NoBorrow, $Peak) {
    $case = $DcfInputs[$Id]
    $haeFlow = @(Get-ProgramFlow $case.H $case.PriceH $HaeNewMarkets $HaeEntrants $HaeDropout $case.Reach[0])
    $pnFlow = @(Get-ProgramFlow $case.P $case.PriceP $PnNewMarkets $PnEntrants $PnDropout $case.Reach[1])
    $cmFlow = @(Get-ProgramFlow $case.C $case.PriceC $CmNewMarkets $CmEntrants $CmDropout $case.Reach[2])
    $debt = $Latest.DebtFace
    $cumDrawn = 0.0
    $nwc = $OpeningNwc
    $ppe = $OpeningPpe
    $leaseNet = $OpeningLeaseNet
    $reserve = $MinimumCash
    $intangibles = 0.0
    $annualLicenseAmort = 0.0
    $netAssets = $OpeningOperatingCapital
    $opEquity = $netAssets - $debt
    $taxState = New-TaxState
    $annual = [Collections.Generic.List[object]]::new()
    $runningPv = 0.0
    $cumulativeOwner = 0.0
    $worstFunding = 0.0
    $prevRevenue = 0.0
    for ($i=0; $i -lt 10; $i++) {
        $year = $i + 1
        $h = $haeFlow[$i]; $p = $pnFlow[$i]; $c = $cmFlow[$i]
        $cost = Get-ProgramCosts $case $i $h $p $c
        $productRevenue = $h.Revenue + $p.Revenue + $c.Revenue
        $revenue = $productRevenue + $cost.Collab
        $cashCogs = $cost.HaeCogs + $cost.AttrCogs
        $capex = $cost.Capex
        $ppeDa = $ppe / 7 + $capex / 14
        $licenseDa = [math]::Min($intangibles, $annualLicenseAmort)
        $da = $ppeDa + $licenseDa
        $leaseCharge = [math]::Min($leaseNet, $cost.LeaseCharge)
        $rent = $cost.LeaseCash + $leaseCharge
        $ebit = $revenue - $cashCogs - $cost.Royalties - $cost.PartnerProfit - $cost.Research - $cost.SalesAdmin - $cost.Sbc - $rent - $da
        $terms = $case.Terms
        $ar = ($productRevenue * $terms.ReceivableDays + $cost.Collab * 60) / 365
        $inventory = $cashCogs * $terms.InventoryDays / 365
        $prepaid = $cost.Research * $terms.PrepaidRatio
        $payables = ($cashCogs + $cost.Research*$terms.OutsourcedResearch) * $terms.PayableDays / 365
        $accrual = ($cost.Research + $cost.SalesAdmin) * $terms.AccruedRatio
        $newNwc = $ar + $inventory + $prepaid - $payables - $accrual

        if ($null -ne $Peak -and $year -ge $Peak.Period) {
            $ebit = $revenue * $Peak.Margin
            $capex = $revenue * $Peak.CapexRatio
            $da = $revenue * $Peak.DaRatio
            $ppeDa = $da - $licenseDa
            $targetNwc = $revenue * $Peak.NwcRatio
            $prepaid += [math]::Max(0.0, $targetNwc - $newNwc)
            $accrual += [math]::Max(0.0, $newNwc - $targetNwc)
            $newNwc = $targetNwc
        }
        $newReserve = $case.CashReserve[$i]
        if ($NoBorrow) { $newReserve = [math]::Min($newReserve, $Latest.DebtFace) }
        $workingInvestment = $newNwc - $nwc + $newReserve - $reserve
        $rightsPayment = $case.LicenseUpfront[$i]
        $priorNetInvestment = $capex - $da + $workingInvestment + $rightsPayment - $leaseCharge
        $renewal = [math]::Max(0.0, ($LongGrowth/$BaseRate)*[math]::Max(0.0, $ebit*(1-$TaxTerms.Fed-$TaxTerms.StateNet)) - $priorNetInvestment) * $RenewalTransition[$i]
        $licenseInvestment = $rightsPayment + $renewal
        $other = $licenseInvestment - $leaseCharge
        $netInvestment = $capex - $da + $workingInvestment + $other
        $borrowing = 0.0
        $openingDebt = $debt
        $interest = $DebtTerms.RefiRate * $openingDebt
        if ($year -le 5) {
            $oldDebtYearFraction = if ($year -eq 5) { 259.0/365.0 } else { 1.0 }
            $interest = $openingDebt * ($oldDebtYearFraction * $DebtTerms.OrbiMedRate + (1-$oldDebtYearFraction) * $DebtTerms.RefiRate)
            if ($year -le 3) {
                $feeYears = if ($year -eq 3) { 102.0/365.0 } else { 1.0 }
                $interest += ($DebtTerms.InitialCommitments-$cumDrawn)*$DebtTerms.UndrawnFee*$feeYears
            }
            if (!$NoBorrow) { $borrowing = $case.Draws[$i] }
            $cumDrawn += $borrowing
            $interest += $borrowing * $DebtTerms.RefiFee
            if ($year -eq 5) { $interest += $openingDebt*($DebtTerms.ExitFee+$DebtTerms.RefiFee) }
        } elseif (!$NoBorrow) {
            $borrowing = [math]::Max(-$openingDebt, $Leverage*$netInvestment)
        }
        $debt += $borrowing
        $pretax = $ebit - $interest
        $tax = Get-CashTax $taxState $pretax $TaxTerms.Deduction[$i] $year
        $netIncome = $pretax - $tax
        $ownerCash = $netIncome - $netInvestment + $borrowing
        $pv = $ownerCash / [math]::Pow(1 + $Rate, $year)
        $runningPv += $pv
        $cumulativeOwner += $ownerCash
        $worstFunding = [math]::Min($worstFunding, $cumulativeOwner)

        $ppe += $capex - $ppeDa
        $intangibles += $licenseInvestment - $licenseDa
        $annualLicenseAmort += $licenseInvestment / $LicenseAmortizationYears
        $leaseNet -= $leaseCharge
        $nwc = $newNwc
        $reserve = $newReserve
        $operatingAssets = $reserve + $ar + $inventory + $prepaid + $ppe + $intangibles + $leaseNet + $OtherOperating
        $operatingLiabilities = $payables + $accrual
        $netAssets += $netInvestment
        $opEquity += $netIncome - $ownerCash
        $bsResidual = $operatingAssets - $operatingLiabilities - $debt - $opEquity
        if ([math]::Abs($bsResidual) -gt 0.00001 -or [math]::Abs($netAssets - ($operatingAssets - $operatingLiabilities)) -gt 0.00001) {
            throw "$Id period $year operating balance sheet failed: $bsResidual"
        }
        $growth = if ($prevRevenue -gt 0) { $revenue/$prevRevenue-1 } else { $null }
        $prevRevenue = $revenue
        $annual.Add([pscustomobject]@{
            Period=$year; Date=$ValuationDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$revenue; Growth=$growth; Hae=$h.Revenue; Pn=$p.Revenue; Cm=$c.Revenue; Collab=$cost.Collab
            HaeInfusions=$h.Infusions; PnInfusions=$p.Infusions; CmInfusions=$c.Infusions; HaePrice=$h.Price; PnPrice=$p.Price; CmPrice=$c.Price
            HaePool=$h.Eligible; PnPool=$p.Eligible; CmPool=$c.Eligible; HaeNew=$h.New; PnNew=$p.New; CmNew=$c.New
            Manufacturing=$cashCogs; Royalties=$cost.Royalties; PartnerProfit=$cost.PartnerProfit; Research=$cost.Research; SellingAdmin=$cost.SalesAdmin; Rent=$rent; SBC=$cost.Sbc
            HaeResearch=$cost.HaeResearch; AttrResearch=$cost.AttrResearch; SharedResearch=$cost.SharedResearch; HaeSales=$cost.HaeSales; AttrSales=$cost.AttrSales; Gna=$cost.Gna
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; Capex=$capex; DA=$da; NwcInvestment=$workingInvestment
            OtherInvestment=$other; LicenseOutlay=$licenseInvestment; LeaseRunoff=-$leaseCharge; NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCash=$ownerCash; PV=$pv
            Cash=$reserve; Receivables=$ar; Inventory=$inventory; Prepaids=$prepaid; Payables=$payables; Accrual=$accrual; NetWorkingCapital=$nwc; PPE=$ppe; Intangible=$intangibles
            NetLeaseAsset=$leaseNet; OtherOperatingAssets=$OtherOperating; Debt=$debt; OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities; OpEquity=$opEquity; BsResidual=$bsResidual
            CapexRatio=$capex/$revenue; DaRatio=$da/$revenue; NwcRatio=$nwc/$revenue; FedNol=$taxState.FedNew+$taxState.FedOld; FedCredit=$taxState.FedCredit; StateNol=$taxState.State; StateCredit=$taxState.StateCredit
        })
    }
    $last = $annual[$annual.Count-1]
    $terminalRevenue = $last.Revenue * (1+$LongGrowth)
    $terminalEbit = $terminalRevenue * $last.Margin
    $normalizedTax = $TaxTerms.Fed + $TaxTerms.StateNet
    $terminalNopat = $terminalEbit * (1-$normalizedTax)
    $terminalInterest = $last.Debt * $DebtTerms.RefiRate
    $terminalTax = ($terminalEbit - $terminalInterest) * $normalizedTax
    $terminalNet = $terminalEbit - $terminalInterest - $terminalTax
    $terminalInvest = ($LongGrowth / $Rate) * $terminalNopat
    $terminalBorrow = if ($NoBorrow) { 0 } else { $Leverage * $terminalInvest }
    $terminalOwner = $terminalNet - $terminalInvest + $terminalBorrow
    $terminalValue = $terminalOwner / ($Rate - $LongGrowth)
    $pvTerminal = $terminalValue / [math]::Pow(1+$Rate,10)
    # Run off existing tax attributes separately from the perpetual normalized tax rate.
    $taxRunoffPv = 0.0
    $tailEbit = $terminalEbit
    $tailInterest = $terminalInterest
    for ($year=11; $year -le 60; $year++) {
        if ($taxState.FedOld+$taxState.FedNew+$taxState.FedCredit+$taxState.State+$taxState.StateCredit -lt .001) { break }
        $tailPretax = $tailEbit - $tailInterest
        if ($tailPretax -le 0) { break }
        $tailNormalizedTax = $tailPretax*$normalizedTax
        $tailCashTax = Get-CashTax $taxState $tailPretax 0.0 $year
        $taxRunoffPv += ($tailNormalizedTax-$tailCashTax) / [math]::Pow(1+$Rate,$year)
        $tailEbit *= 1+$LongGrowth
        $tailInterest *= 1+$LongGrowth
    }
    $totalValue = $runningPv + $pvTerminal + $taxRunoffPv + $ExcessAssets
    [pscustomobject]@{
        Id=$Id; Annual=$annual.ToArray(); Value=$totalValue/$Shares; Equity=$totalValue; ExplicitPv=$runningPv; TerminalPv=$pvTerminal; TerminalValue=$terminalValue
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNet=$terminalNet
        TerminalInvest=$terminalInvest; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; R=$Rate
        TaxRunoffPv=$taxRunoffPv; WorstFunding=$worstFunding; GapAfterExistingCash=[math]::Max(0.0, -$worstFunding-($CashToday-$MinimumCash))
    }
}

function Get-Winddown([double]$Rate) {
    $claims = $Latest.DebtFace*(1+$DebtTerms.ExitFee) + $Liquidation.DebtInterestAndFeesDue + $Liquidation.OtherClaims + $Liquidation.LeaseSettlement + $Liquidation.WinddownAndPatientCosts
    $residualCash = [math]::Max(0.0, $CashToday - $Liquidation.OperationsAndInvestment)
    $recovery = $residualCash + $Liquidation.TechnologySale + 7.982*$Liquidation.PublicInvestmentRetention + 3.515*$Liquidation.PrivateInvestmentRetention + $Liquidation.ReceivablesAndPpe + $Liquidation.TrappedCashRecovery
    $unfloored = ($recovery-$claims) / [math]::Pow(1+$Rate,$Liquidation.Time)
    [pscustomobject]@{ ResidualCash=$residualCash; Recovery=$recovery; Claims=$claims; Unfloored=$unfloored; UnflooredPerShare=$unfloored/$Shares; Value=[math]::Max(0.0,$unfloored)/$Shares }
}

function Add-TableRow([Collections.Generic.List[string]]$Lines, [object[]]$Cells) {
    $formatted = foreach ($cell in $Cells) {
        if ($null -eq $cell) { '—' }
        elseif ($cell -is [string]) { $cell }
        elseif ($cell -is [int]) { $cell.ToString() }
        else { '{0:F1}' -f $cell }
    }
    $Lines.Add('| ' + ($formatted -join ' | ') + ' |')
}

function Save-CaseSchedules([string]$Id, $Result) {
    $table = [Collections.Generic.List[string]]::new()
    $table.Add("## $Id · $($DcfInputs[$Id].Name)")
    $table.Add('')
    $table.Add('| Period | HAE infusions / net $k | PN infusions / net $k | CM infusions / net $k | HAE / PN / CM / collaboration sales | COGS / royalties / partner | R&D / SG&A / SBC | Rent / D&A | EBIT | Margin | Interest | Tax | Net to common |')
    $table.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $Result.Annual) {
        Add-TableRow $table @($row.Period, ('{0:F0}/{1:F0}' -f $row.HaeInfusions,$row.HaePrice), ('{0:F0}/{1:F0}' -f $row.PnInfusions,$row.PnPrice), ('{0:F0}/{1:F0}' -f $row.CmInfusions,$row.CmPrice), ('{0:F0}/{1:F0}/{2:F0}/{3:F0}' -f $row.Hae,$row.Pn,$row.Cm,$row.Collab), ('{0:F0}/{1:F0}/{2:F0}' -f $row.Manufacturing,$row.Royalties,$row.PartnerProfit), ('{0:F0}/{1:F0}/{2:F0}' -f $row.Research,$row.SellingAdmin,$row.SBC), ('{0:F0}/{1:F0}' -f $row.Rent,$row.DA), $row.EBIT, ('{0:P1}' -f $row.Margin), $row.Interest, $row.Tax, $row.NetIncome)
    }
    $table.Add('')
    $table.Add('| Period | Revenue | Capex | ΔWC and cash floor | Other net investment | Net investment | Net borrowing | Owner cash | PV owner cash | Cash | Operating assets | Operating liabilities | Debt | Operating equity |')
    $table.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $Result.Annual) {
        Add-TableRow $table @($row.Period,$row.Revenue,$row.Capex,$row.NwcInvestment,$row.OtherInvestment,$row.NetInvestment,$row.Borrowing,$row.OwnerCash,$row.PV,$row.Cash,$row.OperatingAssets,$row.OperatingLiabilities,$row.Debt,$row.OpEquity)
    }
    $table.Add('')
    $table.Add('| Period | AR | Inventory | Prepaid | PP&E | Rights | Net lease asset | Other operating assets | AP | Accruals | Fed NOL | Fed credits | State NOL | State credits |')
    $table.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $Result.Annual) {
        Add-TableRow $table @($row.Period,$row.Receivables,$row.Inventory,$row.Prepaids,$row.PPE,$row.Intangible,$row.NetLeaseAsset,$row.OtherOperatingAssets,$row.Payables,$row.Accrual,$row.FedNol,$row.FedCredit,$row.StateNol,$row.StateCredit)
    }
    $table.Add('')
    $table.Add(('Terminal: sales {0:F2}, EBIT {1:F2}, NOPAT {2:F2}, interest {3:F2}, tax {4:F2}, net income {5:F2}, net investment {6:F2}, borrowing {7:F2}, owner cash {8:F2}, TV {9:F2}.' -f $Result.TerminalRevenue,$Result.TerminalEbit,$Result.TerminalNopat,$Result.TerminalInterest,$Result.TerminalTax,$Result.TerminalNet,$Result.TerminalInvest,$Result.TerminalBorrow,$Result.TerminalOwner,$Result.TerminalValue))
    $table.Add(('PV periods {0:F2}, PV terminal {1:F2}, excess {2:F2}, equity {3:F2}, per share {4:F4}, and finite tax shield PV {5:F2}.' -f $Result.ExplicitPv,$Result.TerminalPv,$ExcessAssets,$Result.Equity,$Result.Value,$Result.TaxRunoffPv))
    $Result.Annual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$Id.csv") -NoTypeInformation -Encoding UTF8
    [IO.File]::WriteAllLines((Join-Path $PSScriptRoot "02-model-$Id.md"),$table)
}

'r={0:F4} = {1:F4}+{2:F4}; g={3:F4}; diluted shares={4:F6}m; L={5:P6}; reinvestment={6:P4}' -f $BaseRate,$Treasury,$EquityPremium,$LongGrowth,$Shares,$Leverage,($LongGrowth/$BaseRate)
'Quarter fractions: before valuation {0:F8}, after {1:F8}, FY27 {2:F8}. Q4 EBIT {3:F3}, projected cash change {4:F3}, valuation-date cash {5:F3}, excess assets {6:F3}.' -f $ElapsedQ4,$Stub,$NextFiscal,$Q4Ebit,$Q4CashChange,$CashToday,$ExcessAssets
'September operating capital {0:F3}; opening operating capital {1:F3}; PP&E {2:F3}; operating WC {3:F3}; net lease asset {4:F3}; other op. assets {5:F3}; older federal NOL {6:F3}; newer federal NOL {7:F3}; state NOL {8:F3}.' -f $LatestOperatingCapital,$OpeningOperatingCapital,$OpeningPpe,$OpeningNwc,$OpeningLeaseNet,$OtherOperating,$TaxTerms.Pre2018,($TaxTerms.Post2017+$Forecast2026Loss),($TaxTerms.StateNol+$Forecast2026Loss)
$historicalCapital = @(foreach ($key in $Historical.Keys) { $d=$Historical[$key]; $d.Equity - ($d.Cash-$MinimumCash) - $d.OtherInvestment })
$historicalKeys = @($Historical.Keys)
for ($i=1; $i -lt $historicalKeys.Count; $i++) {
    $key=$historicalKeys[$i]
    'Historical {0} ROIC {1:P2} using average invested capital of {2:F3}.' -f $key,($Historical[$key].OperatingLoss/(($historicalCapital[$i-1]+$historicalCapital[$i])/2)),(($historicalCapital[$i-1]+$historicalCapital[$i])/2)
}
if ($WriteSchedules) {
    $allRows = [Collections.Generic.List[object]]::new()
    $summary = [Collections.Generic.List[string]]::new()
    $summary.Add('| ID | Probability | Base | r−100bp | r+100bp | No new borrowing | Peak ratios | Peak period |')
    $summary.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
}
$weighted = 0.0
$probabilityTotal = $Liquidation.Probability
foreach ($id in $DcfInputs.Keys) {
    $base = Get-CaseValue $id $BaseRate $false $null
    $peak = $base.Annual | Sort-Object -Property @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    $down = Get-CaseValue $id ($BaseRate-.01) $false $null
    $up = Get-CaseValue $id ($BaseRate+.01) $false $null
    $no = Get-CaseValue $id $BaseRate $true $null
    $held = Get-CaseValue $id $BaseRate $false $peak
    $d = $DcfInputs[$id]
    if ([math]::Abs($base.Annual[9].Growth - $LongGrowth) -gt .02001) { throw "$id terminal growth is outside the required range." }
    if ([math]::Abs($base.Annual[4].Revenue/$d.Size5-1) -gt .25 -or [math]::Abs($base.Annual[9].Revenue/$d.Size10-1) -gt .25) { throw "$id is outside research size tolerance." }
    $probabilityTotal += $d.Probability
    $weighted += $base.Value * $d.Probability
    '{0}: p={1:F2}; value/share {2:F4}; equity {3:F2}; PV explicit {4:F2}; PV terminal {5:F2}; peak P{6}; r−100 {7:F4}; r+100 {8:F4}; zero new loans {9:F4}; peak ratios {10:F4}' -f $id,$d.Probability,$base.Value,$base.Equity,$base.ExplicitPv,$base.TerminalPv,$peak.Period,$down.Value,$up.Value,$no.Value,$held.Value
    '   P5 rev {0:F2}; P10 rev {1:F2} growth {2:P2} margin {3:P2}; P10 NOL {4:F2}; terminal rev {5:F2} EBIT {6:F2} NOPAT {7:F2} net {8:F2} NIv {9:F2} borrow {10:F2} owner {11:F2} TV {12:F2}' -f $base.Annual[4].Revenue,$base.Annual[9].Revenue,$base.Annual[9].Growth,$base.Annual[9].Margin,$base.Annual[9].FedNol,$base.TerminalRevenue,$base.TerminalEbit,$base.TerminalNopat,$base.TerminalNet,$base.TerminalInvest,$base.TerminalBorrow,$base.TerminalOwner,$base.TerminalValue
    '   Terminal opening-debt interest {0:F2}; terminal normalized tax {1:F2}; separate tax runoff PV {2:F2}; peak cumulative funding gap with retained surplus cash {3:F2}.' -f $base.TerminalInterest,$base.TerminalTax,$base.TaxRunoffPv,$base.GapAfterExistingCash
    if ($WriteSchedules) {
        Save-CaseSchedules $id $base
        $summary.Add(('| {0} | {1:F2} | {2:F4} | {3:F4} | {4:F4} | {5:F4} | {6:F4} | {7} |' -f $id,$d.Probability,$base.Value,$down.Value,$up.Value,$no.Value,$held.Value,$peak.Period))
    }
}
$f = Get-Winddown $BaseRate
$fDown = Get-Winddown ($BaseRate-.01)
$fUp = Get-Winddown ($BaseRate+.01)
$weighted += $f.Value * $Liquidation.Probability
if ([math]::Abs($probabilityTotal-1) -gt 0.000001) { throw 'Outcome probabilities do not sum to one.' }
'F: residual cash {0:F3}; total recovery {1:F3}; claims {2:F3}; unfloored PV {3:F3}; unfloored per share {4:F4}; floored {5:F4}; minus and plus sensitivity unfloored {6:F4}/{7:F4}' -f $f.ResidualCash,$f.Recovery,$f.Claims,$f.Unfloored,$f.UnflooredPerShare,$f.Value,$fDown.UnflooredPerShare,$fUp.UnflooredPerShare
'Probability-weighted value per common share: {0:F6}' -f $weighted
if ($WriteSchedules) {
    $summary.Add(('| F | {0:F2} | {1:F4} | {2:F4} | {3:F4} | {1:F4} | {1:F4} | — |' -f $Liquidation.Probability,$f.Value,$fDown.Value,$fUp.Value))
    $summary.Add('')
    $summary.Add(('F nominal gross recovery {0:F3}, nominal claims {1:F3}, unfloored PV {2:F3}, unfloored per share {3:F4}.' -f $f.Recovery,$f.Claims,$f.Unfloored,$f.UnflooredPerShare))
    $summary.Add(('Probability-weighted fair value per share {0:F6}.' -f $weighted))
    [IO.File]::WriteAllLines((Join-Path $PSScriptRoot '02-model-valuation.md'),$summary)
}
