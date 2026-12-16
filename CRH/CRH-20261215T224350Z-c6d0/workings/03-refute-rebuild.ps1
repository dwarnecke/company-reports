param([switch]$Export)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1') # Stated judgments and product drivers only. No model functions or computed schedules.

# Independently transcribed from the cover, balance sheet, notes and subsequent filings.
[decimal]$FiledCash = 5.108
[decimal]$FiledBorrowings = 19.624
[decimal]$FiledFinanceLeases = 0.633
[decimal]$FiledEquity = 26.018
[decimal]$FiledMinorities = 1.021
[decimal]$FiledRedeemable = 0.407
[decimal]$RecordSharesProxy = 0.665230751
[decimal]$DilutiveShares = 0.0017
[decimal]$DividendPerShare = 0.39
[decimal]$EarlierBridge = 3.25
[decimal]$CurrentDebtMovement = 3.883
[decimal]$TermLoan = 2.5
[decimal]$BondFace = 4.2
[decimal]$BondCash = 4.163621725
[decimal]$EnterprisePrice = 8.5
[decimal]$ArcosaNotes = 1.0
[decimal]$Principal2029 = 0.366245
[decimal]$Principal2032 = 0.594306
[decimal]$Consideration2029 = 0.98375
[decimal]$Consideration2032 = 1.035
[decimal]$InterestDays2029 = 35
[decimal]$InterestDays2032 = 95
[decimal]$Yield = 0.0484
[decimal]$Premium = 0.0462
[decimal]$BRevisedReturn = 0.112
[decimal]$RevenueNineMonths = 29.543
[decimal]$VelocityBudget = 0.400
[decimal]$VelocityBooked = 0.049
[decimal]$GuidanceOther = 0.300
[decimal]$GuidanceIntegration = 0.200
[decimal]$YtdEquityMethodLoss = 0.043
[decimal]$YtdOtherPensionIncome = 0.022
[decimal]$YtdIntegration = 0.004
[decimal]$FiledReceivables = 7.136
[decimal]$FiledInventory = 5.095
[decimal]$FiledPayables = 3.475
[decimal]$WindOrdersJune = 0.5374
[decimal]$WindDeliveredH1 = 0.1411
[decimal]$WindFY23Revenue = 0.1864
[decimal]$WindFY24Revenue = 0.2792
[decimal]$WindFY25Revenue = 0.3552
[decimal]$WindFY25CreditNet = 0.0728d-0.0051d
[decimal]$WindH2Share = 0.28
[decimal]$WindFY27Share = 0.66

$discountTest = [decimal]121
foreach ($t in 1..2) { $discountTest /= [decimal]1.1 }
if ([decimal]::Round($discountTest,12) -ne 100) { throw 'Discount arithmetic test failed.' }
$auditRate = $Yield + $Premium
$auditShares = $RecordSharesProxy + $DilutiveShares
$reserved = $OperatingCash + $TrappedCash
$minorityCapital = $FiledMinorities + $FiledRedeemable
$filedCapital = $FiledBorrowings + $FiledFinanceLeases + $FiledEquity + $FiledRedeemable - $FiledCash + $reserved
$debtFraction = ($FiledBorrowings + $FiledFinanceLeases) / $filedCapital
$principal = $Principal2029 + $Principal2032
$bridgeDebt = $FiledBorrowings + $FiledFinanceLeases + ($CurrentDebtMovement - $EarlierBridge) + $TermLoan + $BondFace + $ArcosaNotes - $principal
$bridgeCash = $FiledCash - ($EnterprisePrice - $ArcosaNotes - $EarlierBridge - $TermLoan) + ($CurrentDebtMovement - $EarlierBridge) + $BondCash - $EarlierBridge - $principal - [decimal]0.048
$auditDebt = [decimal]::Truncate($bridgeDebt*1000)/1000 # Model opening precision.
$baseCash = [decimal]::Round($bridgeCash,3)
$dividend = $RecordSharesProxy * $DividendPerShare
$tenderAccrued = ($Principal2029*[decimal]0.04375*$InterestDays2029 + $Principal2032*[decimal]0.06875*$InterestDays2032)/360
$tenderCash = $Principal2029*$Consideration2029 + $Principal2032*$Consideration2032 + $tenderAccrued
$tenderCorrection = ($principal+[decimal]0.048) - $tenderCash
$velocityFY26Proxy = $GuidanceOther-$YtdEquityMethodLoss+$YtdOtherPensionIncome
$velocityRemaining = $VelocityBudget-$velocityFY26Proxy
$nextYearSpecial = $velocityRemaining/2 + $FiscalStub*($velocityFY26Proxy-$VelocityBooked+$GuidanceIntegration-$YtdIntegration)
$followingYearSpecial = $velocityRemaining/2
$cashFromWorkingCapital = $FiledReceivables+$FiledInventory-$FiledPayables-$OpeningWC
$windFY26 = $WindDeliveredH1 + $WindOrdersJune*$WindH2Share
$windFY27 = $WindOrdersJune*$WindFY27Share
$windFY28 = ($WindFY23Revenue+$WindFY24Revenue)/2
$windFY26Quarter = $WindOrdersJune*$WindH2Share/2
$p1WindCredit = ($windFY27*(1-$FiscalStub/4)+$windFY26Quarter*$FiscalStub)*$WindFY25CreditNet/$WindFY25Revenue
$p2WindCredit = $windFY27*$FiscalStub/4*$WindFY25CreditNet/$WindFY25Revenue
$netOther = $auditDebt + ($FiledEquity - $FiledMinorities) + $minorityCapital - $OpeningProductiveAssets - $OpeningGoodwill - $OpeningWC - $reserved
$productSegments = @('M','B','I')
$annualBase = @{M=[decimal]0;B=[decimal]0;I=[decimal]0}
[decimal]$ytd = 0
[decimal]$quarter = 0
foreach ($row in $ProductInputs) {
    $ytd += [decimal]$row[2]
    $quarter += [decimal]$row[3]
    $annualBase[$row[1]] += [decimal]$row[2]+[decimal]$row[3]+[decimal]$row[4]
}
if ($ytd -ne $RevenueNineMonths) { throw 'Product revenues do not reconcile with the September filing.' }
$activityBase = $annualBase.M+$annualBase.B+$annualBase.I

function Invoke-Rebuild([string]$Id, [int]$Stage, [decimal]$Rate, [switch]$NoDebt, [switch]$KeepRatios) {
    $caseData = $Cases[$Id]
    $cash = $baseCash - $reserved
    if ($Stage -ge 1) { $cash -= $dividend }
    if ($Stage -ge 2) { $cash += $tenderCorrection }
    if ($Stage -ge 6) { $cash += $cashFromWorkingCapital }
    if ($Id -eq 'D') {
        $waterfall = $DistressEbitda*$DistressMultiple + $cash - $auditDebt - $minorityCapital - $DistressCosts
        return [pscustomobject]@{ ID=$Id; Probability=$caseData.Probability; Raw=$waterfall/$auditShares; Value=[math]::Max([decimal]0,$waterfall/$auditShares); Excess=$cash }
    }
    $funded = $debtFraction
    if ($NoDebt) { $funded = [decimal]0 }
    $incrementalReturn = $Rate
    if ($caseData.Return) { $incrementalReturn = [decimal]$caseData.Return }
    if ($Id -eq 'B' -and $Stage -ge 4) { $incrementalReturn = $BRevisedReturn }

    $cohorts = foreach ($row in $ProductInputs) {
        [decimal]$runRate = [decimal]$row[2] + [decimal]$row[3] + [decimal]$row[4]
        [decimal]$localMix = $runRate/$annualBase[$row[1]]
        if ($Id -eq 'B' -and $row[1] -eq 'B') {
            $localMix = [decimal]0.08
            if ($row[0] -like '*utility*') { $localMix = [decimal]0.92 }
        }
        [pscustomobject]@{ Line=$row[0]; Region=$row[1]; OpeningUnitPrice=[decimal]$row[5]; Price=[decimal]$row[5];
            Units=$runRate/[decimal]$row[5]; ShockWeight=[decimal]$row[6]; PreviousQuarter=[decimal]$row[3];
            QuarterShare=([decimal]$row[3]+[decimal]$row[4]/4)/$runRate;
            ShareOfDeals=$localMix*[decimal]$caseData.DealMix[$productSegments.IndexOf($row[1])] }
    }
    $opening = @{ PP=$OpeningProductiveAssets; Goodwill=$OpeningGoodwill; WC=$OpeningWC; Debt=$auditDebt; Equity=$FiledEquity-$FiledMinorities }
    [decimal]$annualDiscount = 1
    [decimal]$operatingPV = 0
    $rateIndex = @(1d,1d,1d,1d,1d,1d)
    $priorRevenue = $activityBase
    [decimal]$impliedWindUnits = $windFY26
    [decimal]$windSustainableSales = $windFY28
    $rows = foreach ($i in 0..9) {
        $year = $i+1
        $industryShock = $CycleDepth*[decimal]$CycleProfile[$i]
        $fadeWeight = [decimal]$FadeWeights[$i]
        $rollRevenue = ($year -eq 1 -or $Stage -ge 3)
        $shipments = foreach ($item in $cohorts) {
            [decimal]$priceChange = $caseData.Price[$i]
            [decimal]$quantityChange = $caseData.Volume[$item.Region][$i]
            if ($year -le 7) {
                switch -Wildcard ($item.Line) {
                    '*aggregate*' {
                        $priceChange += [decimal]0.004
                        if ($Id -eq 'C' -and $year -le 5) {
                            $priceChange -= [decimal]0.016
                            if ($year -ge 2) { $quantityChange -= [decimal]0.014 }
                        }
                    }
                    '*cement*' { $priceChange -= [decimal]0.003 }
                    '*utility*' {
                        $quantityChange += [decimal]0.022
                        if ($Id -eq 'B') { $quantityChange += [decimal]0.050 }
                    }
                    '*outdoor*' { $quantityChange -= [decimal]0.015 }
                    'Americas paving' { if ($Id -eq 'E' -and $year -ge 2 -and $year -le 5) { $quantityChange -= [decimal]0.031 } }
                    'Americas asphalt' { if ($Id -eq 'E' -and $year -ge 2 -and $year -le 5) { $quantityChange -= [decimal]0.018 } }
                }
            }
            $item.Price *= 1+$priceChange
            $loss = $industryShock*$item.ShockWeight
            $soldPrice = $item.Price*(1-[decimal]0.040*$loss)
            $item.Units = $item.Units*(1+$quantityChange) + [decimal]$caseData.BoltOn[$i]*$item.ShareOfDeals/$soldPrice
            $sold = $item.Units*(1-$loss)
            $calendarRevenue = $sold*$soldPrice
            $currentQuarter = $calendarRevenue*$item.QuarterShare
            $plannedUnits = $item.Units
            if ($Stage -ge 7 -and $item.Line -eq 'Americas utility and infrastructure') {
                $impliedWindUnits *= 1+$quantityChange
                $embeddedWindRevenue = $impliedWindUnits*(1-$loss)*$soldPrice
                if ($year -gt 2) { $windSustainableSales *= 1+$priceChange }
                $windCalendar = $windSustainableSales*(1-$loss)
                if ($year -eq 1) { $windCalendar = $windFY27 }
                $calendarRevenue += $windCalendar-$embeddedWindRevenue
                $currentQuarter += $windCalendar/4-$embeddedWindRevenue*$item.QuarterShare
                $sold += ($windCalendar-$embeddedWindRevenue)/$soldPrice
                $plannedUnits += $windCalendar/((1-$loss)*$soldPrice)-$impliedWindUnits
            }
            $delta = [decimal]0
            if ($rollRevenue) { $delta = $FiscalStub*($item.PreviousQuarter-$currentQuarter) }
            $item.PreviousQuarter = $currentQuarter
            [pscustomobject]@{ Segment=$item.Region; Sales=$calendarRevenue+$delta;
                Actual=($sold+$delta/$soldPrice)*$item.OpeningUnitPrice; Potential=$plannedUnits*$item.OpeningUnitPrice }
        }
        foreach ($k in 0..5) { $rateIndex[$k] *= 1+$MatureCostInflation+[decimal]$CostInflationDifferential[$k] }
        $statement = @{ Revenue=0d; EBIT=0d; DDA=0d; Capex=0d; WC=0d; SBC=0d; CashCost=0d }
        $regionalSales = @{}
        foreach ($region in $productSegments) {
            $position = $productSegments.IndexOf($region)
            [decimal]$sales = 0; [decimal]$actualActivity = 0; [decimal]$plannedActivity = 0
            foreach ($shipment in $shipments) {
                if ($shipment.Segment -ne $region) { continue }
                $sales += $shipment.Sales; $actualActivity += $shipment.Actual; $plannedActivity += $shipment.Potential
            }
            $regionalSales[$region] = $sales
            [decimal]$expense = 0
            foreach ($k in 0..5) {
                $basis = $actualActivity + ($plannedActivity-$actualActivity)*[decimal]$FixedCostShares[$k]
                $line = $basis*$rateIndex[$k]*[decimal]$BaseCost[$region][$k]
                if ($k -eq 3 -and $Id -eq 'C' -and $year -ge 3) { $line += [decimal]0.004*$sales }
                if ($k -eq 5) { $line -= [decimal]$CommonProductivity[$i]*[decimal]$caseData.CostBenefit*$annualBase[$region]/$activityBase }
                $expense += $line + ($sales*[decimal]$caseData.SteadyCost[$region][$k]-$line)*$fadeWeight
            }
            $depreciation = [decimal]$DepBase[$region]+[decimal]$caseData.DepShift[$i]
            $spending = [decimal]$CapexBase[$region]+[decimal]$caseData.CapexShift[$i]
            $depreciation += ([decimal]$caseData.SteadyDA[$position]-$depreciation)*$fadeWeight
            $spending += ([decimal]$caseData.SteadyCap[$position]-$spending)*$fadeWeight
            $statement.Revenue += $sales
            $statement.DDA += $sales*$depreciation
            $statement.Capex += $sales*$spending
            $statement.WC += $sales*([decimal]$WCBase[$region]+[decimal]$caseData.WCTilt+[decimal]0.055*$industryShock)
            $statement.SBC += $sales*$SbcRatio
            $statement.CashCost += $expense
        }
        $dealCash = [decimal]$caseData.BoltOn[$i]*[decimal]$caseData.DealMultiple
        if ($Stage -ge 7) {
            if ($year -eq 1) { $statement.CashCost -= $p1WindCredit }
            if ($year -eq 2) { $statement.CashCost -= $p2WindCredit }
        }
        $corporate = $dealCash*$RecurringDealCost
        $p1Special = $OtherInitialCostP1
        $p2Special = $OtherInitialCostP2
        if ($Stage -ge 5) { $p1Special = $nextYearSpecial; $p2Special = $followingYearSpecial }
        $shortTerm = @{1=@(($p1Special+$PensionCashOverServiceP1),$P1TaxBenefit);2=@(($p2Special+$PensionCashOverServiceP2),$P2TaxBenefit)}
        $credit = [decimal]0
        $interestSpread = [decimal]$caseData.InterestSpread
        if ($shortTerm.ContainsKey($year)) { $corporate += $shortTerm[$year][0]; $credit=$shortTerm[$year][1]; $interestSpread=0d }
        $statement.EBIT = $statement.Revenue-$statement.CashCost-$statement.SBC-$statement.DDA-$corporate
        if ($year -eq 7) {
            $beforeFade = @{}
            foreach ($line in @('EBIT','DDA','Capex','WC')) { $beforeFade[$line]=$statement[$line]/$statement.Revenue }
        }
        if ($KeepRatios -and $year -gt 7) {
            foreach ($line in $beforeFade.Keys) { $statement[$line]=$beforeFade[$line]*$statement.Revenue }
            $statement.CashCost = $statement.Revenue-$statement.SBC-$statement.DDA-$corporate-$statement.EBIT
        }
        $interest = $opening.Debt*($InterestRate-[decimal]$InterestTransition[$i]+$interestSpread)
        $preTax = $statement.EBIT-$interest
        $tax = [math]::Max([decimal]0,$preTax*$TaxRate-$credit)
        $income = $preTax-$tax+($EquityMethodIncomeBase-$MinorityIncomeBase)*$statement.Revenue/$activityBase
        $organicWC = $statement.WC-$opening.WC-$dealCash*$DealWCFraction
        $netUse = $statement.Capex-$statement.DDA+$dealCash+$organicWC
        $borrowing = $netUse*$funded
        $ownerFlow = $income+$statement.DDA-$statement.Capex-$dealCash-$organicWC+$borrowing
        $closing = @{ PP=$opening.PP+$statement.Capex-$statement.DDA+$dealCash*$DealAssetFraction;
            Goodwill=$opening.Goodwill+$dealCash*(1-$DealAssetFraction-$DealWCFraction); WC=$statement.WC;
            Debt=$opening.Debt+$borrowing; Equity=$opening.Equity+$income-$ownerFlow }
        $invested = $closing.PP+$closing.Goodwill+$closing.WC+$reserved+$netOther
        $capital = $closing.Debt+$closing.Equity+$minorityCapital
        if ([math]::Abs($invested-$capital) -gt [decimal]1e-12) { throw "$Id P$year failed the balance-sheet check." }
        $annualDiscount /= 1+$Rate
        $present = $annualDiscount*$ownerFlow
        $operatingPV += $present
        [pscustomobject]@{ ID=$Id; Period=$year; Mat=$regionalSales.M; Build=$regionalSales.B; Intl=$regionalSales.I;
            Revenue=$statement.Revenue; Growth=$statement.Revenue/$priorRevenue-1; EBIT=$statement.EBIT; Margin=$statement.EBIT/$statement.Revenue;
            Interest=$interest; Tax=$tax; NI=$income; DDA=$statement.DDA; Capex=$statement.Capex; WCUse=$organicWC;
            Other=$dealCash; Invest=$netUse; Borrow=$borrowing; OwnerCash=$ownerFlow; DF=$annualDiscount; PV=$present;
            Productive=$closing.PP; Goodwill=$closing.Goodwill; WC=$closing.WC; Debt=$closing.Debt; ComEquity=$closing.Equity;
            IC=$invested; Funding=$capital; SBC=$statement.SBC; CashCost=$statement.CashCost; Central=$corporate }
        $opening = $closing
        $priorRevenue = $statement.Revenue
    }

    $last = $rows[-1]
    $terminalSales = $last.Revenue*(1+$TerminalGrowth)
    $terminalEbit = $last.EBIT*(1+$TerminalGrowth)
    $netOperating = $terminalEbit*(1-$TaxRate)
    $financingCost = $last.Debt*($InterestRate+[decimal]$caseData.InterestSpread)
    $taxable = $terminalEbit-$financingCost
    $normalizedIncome = $taxable-[math]::Max([decimal]0,$taxable*$TaxRate)+($EquityMethodIncomeBase-$MinorityIncomeBase)*$terminalSales/$activityBase
    $investment = $netOperating*$TerminalGrowth/$incrementalReturn
    $terminalOwner = $normalizedIncome-$investment+$investment*$funded
    $terminalValue = $terminalOwner/($Rate-$TerminalGrowth)
    $terminalPV = $terminalValue*$annualDiscount
    $shareValue = ($operatingPV+$terminalPV+$cash)/$auditShares
    $terminal = [pscustomobject]@{ ID=$Id; Revenue=$terminalSales; EBIT=$terminalEbit; NOPAT=$netOperating; R=$incrementalReturn;
        Interest=$financingCost; NI=$normalizedIncome; ReinvestRate=$TerminalGrowth/$incrementalReturn; Invest=$investment;
        DDA=$last.DDA*(1+$TerminalGrowth); Capex=$last.Capex*(1+$TerminalGrowth); WCUse=$last.WC*$TerminalGrowth;
        Borrow=$investment*$funded; OwnerCash=$terminalOwner; TV=$terminalValue; PV=$terminalPV; ExplicitPV=$operatingPV;
        Excess=$cash; Value=$shareValue }
    [pscustomobject]@{ ID=$Id; Probability=$caseData.Probability; Raw=$shareValue; Value=[math]::Max([decimal]0,$shareValue); Rows=$rows; Terminal=$terminal; Excess=$cash }
}

$computed = @{}
$weighted = @{}
foreach ($stage in 0..7) {
    $computed[$stage] = @(foreach ($id in $Cases.Keys) { Invoke-Rebuild $id $stage $auditRate })
    $weighted[$stage] = [decimal]0
    $probabilitySum = 0d
    foreach ($result in $computed[$stage]) {
        $weighted[$stage] += $result.Probability*$result.Value
        $probabilitySum += $result.Probability
        '{0} {1}: {2:N9} unfloored {3:N9}' -f $stage,$result.ID,$result.Value,$result.Raw
    }
    if ($probabilitySum -ne 1) { throw 'Probabilities must sum to one.' }
    'Step {0} weighted {1:N9}' -f $stage,$weighted[$stage]
}
$oldSchedules = Import-Csv (Join-Path $PSScriptRoot '02-model-cash-flow.csv')
$oldBalance = Import-Csv (Join-Path $PSScriptRoot '02-model-balance.csv')
$oldTerminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
[decimal]$maxDiff = 0
foreach ($result in $computed[0]) {
    if ($result.ID -eq 'D') { continue }
    foreach ($series in @(@($result.Rows,$oldSchedules),@($result.Rows,$oldBalance),@(@($result.Terminal),$oldTerminal))) {
        foreach ($row in $series[0]) {
            $old = $series[1] | Where-Object { $_.ID -eq $row.ID -and $_.Period -eq $row.Period }
            foreach ($column in $row.PSObject.Properties.Name) {
                if ($column -in @('ID','Period') -or $column -notin $old.PSObject.Properties.Name) { continue }
                $difference = [math]::Abs([decimal]$old.$column-[decimal]$row.$column)
                $maxDiff = [math]::Max($maxDiff,$difference)
                if ($difference -gt [decimal]1e-9) { throw "Original disagreement $($row.ID) P$($row.Period) ${column}: $difference" }
            }
        }
    }
}
$final = $computed[7]
$sensitivity = foreach ($id in $Cases.Keys) {
    [pscustomobject]@{ ID=$id; Minus=(Invoke-Rebuild $id 7 ($auditRate-[decimal]0.01)).Value; Plus=(Invoke-Rebuild $id 7 ($auditRate+[decimal]0.01)).Value;
        NoBorrowing=(Invoke-Rebuild $id 7 $auditRate -NoDebt).Value; HoldRatios=(Invoke-Rebuild $id 7 $auditRate -KeepRatios).Value }
}
'Opening: rate={0:P2} shares/bn={1:N9} gross debt={2:N3} excess={3:N9} L={4:P8} year-zero sales={5:N3} Q4 sales={6:N3}' -f $auditRate,$auditShares,$auditDebt,$final[0].Excess,$debtFraction,$activityBase,$quarter
'Maximum original numerical difference {0}; dividend {1:N9}; early tender cash {2:N9}; accrued {3:N9}; cash correction {4:N9}' -f $maxDiff,$dividend,$tenderCash,$tenderAccrued,$tenderCorrection
'Special costs P1/P2 {0:N9} / {1:N9}, estimated from known program total and guidance combined lines.' -f $nextYearSpecial,$followingYearSpecial
'Implied pre-valuation core working-capital collection {0:N3}.' -f $cashFromWorkingCapital
'Wind FY26-28 sales {0:N6}/{1:N6}/{2:N6}, manufacturing credits P1/P2 {3:N6}/{4:N6}.' -f $windFY26,$windFY27,$windFY28,$p1WindCredit,$p2WindCredit

if ($Export) {
    $final | Where-Object ID -ne 'D' | ForEach-Object Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-corrected-annual.csv') -NoTypeInformation
    $final | Where-Object ID -ne 'D' | ForEach-Object Terminal | Export-Csv (Join-Path $PSScriptRoot '03-refute-corrected-terminal.csv') -NoTypeInformation
    $sensitivity | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
    $stagedResults = foreach ($stage in 0..7) {
        foreach ($result in $computed[$stage]) { [pscustomobject]@{ Stage=$stage; ID=$result.ID; Probability=$result.Probability; Value=$result.Value; Raw=$result.Raw; Weighted=$weighted[$stage] } }
    }
    $stagedResults | Export-Csv (Join-Path $PSScriptRoot '03-refute-working-values.csv') -NoTypeInformation
}
