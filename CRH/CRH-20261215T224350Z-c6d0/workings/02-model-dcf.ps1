param(
    [ValidateSet('Base','Screen','Tables','All')][string]$Mode='Base',
    [hashtable]$Overrides=@{}
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
foreach ($key in $Overrides.Keys) {
    Set-Variable -Name $key -Value ([decimal]$Overrides[$key]) -Scope Script
}

$Segments = @('M','B','I')
$OpeningCashOperating = $OperatingCash+$TrappedCash
$ExcessAssets = $OpeningGrossCash-$OpeningCashOperating
$BookCapital = $SeptDebt+$FinanceLeases+$SeptEquity+$RedeemableMinority-($SeptCash-$OpeningCashOperating)
$L = ($SeptDebt+$FinanceLeases)/$BookCapital
$OpeningCapital = $OpeningDebt+$OpeningMinority+$OpeningCommonEquity
$OpeningOtherOperating = $OpeningCapital-$OpeningProductiveAssets-$OpeningGoodwill-$OpeningWC-$OpeningCashOperating
$Products = @(foreach ($row in $ProductInputs) {
    [pscustomobject]@{
        Name=$row[0]; Segment=$row[1]; Ytd=[decimal]$row[2]; Q4=[decimal]$row[3];
        Base=([decimal]$row[2]+[decimal]$row[3]+[decimal]$row[4]);
        Q4Normalized=([decimal]$row[3]+[decimal]$row[4]/4);
        UnitPrice=[decimal]$row[5]; Exposure=[decimal]$row[6]
    }
})
$BaseBySegment = @{}
foreach ($segment in $Segments) {
    [decimal]$sum = 0
    foreach ($product in $Products) { if ($product.Segment -eq $segment) { $sum += $product.Base } }
    $BaseBySegment[$segment] = $sum
}
$BaseRevenue = [decimal]$BaseBySegment.M+$BaseBySegment.B+$BaseBySegment.I

# Explicit known decimal calculation before the model.
[decimal]$check = 1
for ($test=0; $test -lt 2; $test++) { $check /= [decimal]1.10 }
if ([decimal]::Round(121*$check,10) -ne [decimal]100) { throw 'Discount factor test failed.' }
if ($DiscountRate -ne [decimal]0.0946) { throw 'Base discount rate checksum failed.' }
if ($TerminalGrowth -ge $DiscountRate-[decimal]0.01) { throw 'Terminal growth must stay below all discount rates.' }

function Get-Model([string]$Id,[decimal]$Rate,[bool]$NoBorrowing,[bool]$HoldRatios) {
    $case = $Cases[$Id]
    if ($Id -eq 'D') {
        $enterpriseRecovery = $DistressEbitda*$DistressMultiple
        $grossCommon = $enterpriseRecovery+$ExcessAssets-$OpeningDebt-$OpeningMinority-$DistressCosts
        return [pscustomobject]@{ ID=$Id; Unfloored=$grossCommon/$Shares; Value=[math]::Max([decimal]0,$grossCommon/$Shares); EnterpriseRecovery=$enterpriseRecovery; CommonRecovery=$grossCommon; Probability=$case.Probability }
    }

    [decimal]$borrowShare = $L
    if ($NoBorrowing) { $borrowShare = 0 }
    [decimal]$newReturn = $Rate
    if ([decimal]$case.Return -gt 0) { $newReturn = [decimal]$case.Return+$MoatROICTilt }

    $quantities = @{}
    $priceIndex = @{}
    foreach ($product in $Products) {
        $quantities[$product.Name] = $product.Base/$product.UnitPrice
        $priceIndex[$product.Name] = $product.UnitPrice
    }
    $dealWeights = @{}
    foreach ($product in $Products) {
        $segmentPosition = [array]::IndexOf($Segments,$product.Segment)
        [decimal]$intra = $product.Base/$BaseBySegment[$product.Segment]
        if ($Id -eq 'B' -and $product.Segment -eq 'B') {
            if ($product.Name -like '*utility*') { $intra = [decimal]0.92 }
            else { $intra = [decimal]0.08 }
        }
        $dealWeights[$product.Name] = $intra*[decimal]$case.DealMix[$segmentPosition]
    }
    [decimal]$df = 1
    [decimal]$pv = 0
    [decimal]$openingDebtPeriod = $OpeningDebt
    [decimal]$commonEquity = $OpeningCommonEquity
    [decimal]$priorRevenue = $BaseRevenue
    [decimal]$productive = $OpeningProductiveAssets
    [decimal]$goodwill = $OpeningGoodwill
    [decimal]$wc = $OpeningWC
    [decimal]$otherOperating = $OpeningOtherOperating
    $trajectory = New-Object 'System.Collections.Generic.List[object]'
    $productDetails = New-Object 'System.Collections.Generic.List[object]'
    $segmentDetails = New-Object 'System.Collections.Generic.List[object]'
    $preFade = @{}
    $costIndex = @( [decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1 )
    for ($p=1; $p -le 10; $p++) {
        $i=$p-1
        [decimal]$shock = $CycleDepth*[decimal]$CycleProfile[$i]
        [decimal]$fade = $FadeWeights[$i]
        [decimal]$newSales = $case.BoltOn[$i]
        if ($HoldRatios) { $fade = 0 }
        $bySegment = @{}
        foreach ($segment in $Segments) { $bySegment[$segment] = @{ R=[decimal]0; Actual=[decimal]0; Planned=[decimal]0 } }
        foreach ($product in $Products) {
            $name=$product.Name
            $seg=$product.Segment
            [decimal]$volumeChange = $case.Volume[$seg][$i]
            [decimal]$priceChange = $case.Price[$i]
            if ($p -le 7) {
                $volumeChange += $MediumTermDemandTilt
                if ($name -like '*aggregate*') {
                    $priceChange += [decimal]0.004+$MaterialsPriceTilt
                    if ($Id -eq 'C' -and $p -le 5) { $priceChange -= [decimal]0.016 }
                }
                if ($name -like '*cement*') { $priceChange -= [decimal]0.003 }
                if ($name -like '*utility*') {
                    $volumeChange += [decimal]0.022
                    if ($Id -eq 'B') { $volumeChange += [decimal]0.050 }
                }
                if ($name -like '*outdoor*') { $volumeChange -= [decimal]0.015 }
                if ($name -eq 'Americas paving' -and $Id -eq 'E' -and $p -ge 2 -and $p -le 5) { $volumeChange -= [decimal]0.031 }
                if ($name -eq 'Americas asphalt' -and $Id -eq 'E' -and $p -ge 2 -and $p -le 5) { $volumeChange -= [decimal]0.018 }
                if ($name -like '*aggregate*' -and $Id -eq 'C' -and $p -ge 2 -and $p -le 5) { $volumeChange -= [decimal]0.014 }
            }
            $priceIndex[$name] *= (1+$priceChange)
            [decimal]$pp = $priceIndex[$name]*(1-[decimal]0.040*$shock*$product.Exposure)
            $quantities[$name] *= (1+$volumeChange)
            $quantities[$name] += $newSales*[decimal]$dealWeights[$name]/$pp
            [decimal]$planned = $quantities[$name]
            [decimal]$actual = $planned*(1-$shock*$product.Exposure)
            [decimal]$revenue = $actual*$pp
            [decimal]$stubDelta = 0
            if ($p -eq 1) {
                [decimal]$nextQ4 = $revenue*$product.Q4Normalized/$product.Base
                $stubDelta = $FiscalStub*($product.Q4-$nextQ4)
                $revenue += $stubDelta
                $actual += $stubDelta/$pp
            }
            $bySegment[$seg].R += $revenue
            $bySegment[$seg].Actual += $actual*$product.UnitPrice
            $bySegment[$seg].Planned += $planned*$product.UnitPrice
            $productDetails.Add([pscustomobject]@{ID=$Id; Period=$p; Segment=$seg; Product=$name;
                Qty=$actual; UnitPrice=$pp; Revenue=$revenue; NewSales=$newSales*[decimal]$dealWeights[$name]; StubDelta=$stubDelta })
        }
        for ($k=0; $k -lt $CostNames.Count; $k++) {
            $costIndex[$k] *= (1+$MatureCostInflation+[decimal]$CostInflationDifferential[$k])
        }
        [decimal]$totalRevenue=0
        [decimal]$totalDda=0
        [decimal]$totalCapex=0
        [decimal]$targetWc=0
        [decimal]$totalEBIT=0
        [decimal]$totalSbc=0
        [decimal]$totalCashCost=0
        [decimal]$totalCostSaving=0
        [decimal]$dealCost = $newSales*([decimal]$case.DealMultiple+$DealPriceTilt)
        foreach ($seg in $Segments) {
            $position = [array]::IndexOf($Segments,$seg)
            $line = $bySegment[$seg]
            [decimal]$segmentSales = $line.R
            [decimal]$segmentSbc = $segmentSales*$SbcRatio
            [decimal]$cashCost=0
            [decimal]$allocatedSaving = [decimal]$CommonProductivity[$i]*[decimal]$case.CostBenefit*$BaseBySegment[$seg]/$BaseRevenue
            $labels = [ordered]@{}
            for ($k=0;$k -lt $CostNames.Count;$k++) {
                [decimal]$fixed = $FixedCostShares[$k]
                [decimal]$unitActivity = $line.Actual*(1-$fixed)+$line.Planned*$fixed
                [decimal]$cost = [decimal]$BaseCost[$seg][$k]*$unitActivity*$costIndex[$k]
                if ($k -eq 3 -and $Id -eq 'C' -and $p -ge 3) { $cost += [decimal]0.004*$segmentSales }
                if ($k -eq 5) { $cost -= $allocatedSaving }
                $cost = $cost*(1-$fade)+$segmentSales*[decimal]$case.SteadyCost[$seg][$k]*$fade
                # A group-wide cost uncertainty spread, divided consistently by expense category.
                $cost += $CostTilt*$segmentSales/[decimal]$CostNames.Count
                $cashCost += $cost
                $labels[$CostNames[$k]] = $cost
            }
            [decimal]$depRatio = ([decimal]$DepBase[$seg]+[decimal]$case.DepShift[$i])*(1-$fade)+[decimal]$case.SteadyDA[$position]*$fade+$AmortizationTilt
            [decimal]$capexRatio = ([decimal]$CapexBase[$seg]+[decimal]$case.CapexShift[$i])*(1-$fade)+[decimal]$case.SteadyCap[$position]*$fade+$CapexTilt
            [decimal]$wcRatio = [decimal]$WCBase[$seg]+[decimal]$case.WCTilt+$WorkingCapitalTilt+$shock*[decimal]0.055
            [decimal]$segmentEbit = $segmentSales-$cashCost-$segmentSbc-$segmentSales*$depRatio
            if ($p -eq 7) { $preFade[$seg]=@{ Dep=$depRatio; Cap=$capexRatio; WC=$wcRatio; Margin=$segmentEbit/$segmentSales } }
            if ($HoldRatios -and $p -gt 7) {
                $depRatio=$preFade[$seg].Dep
                $capexRatio=$preFade[$seg].Cap
                $wcRatio=$preFade[$seg].WC
                $segmentEbit=$segmentSales*[decimal]$preFade[$seg].Margin
                [decimal]$heldCost=$segmentSales-$segmentSbc-$segmentSales*$depRatio-$segmentEbit
                foreach ($costName in $CostNames) { $labels[$costName] *= $heldCost/$cashCost }
                $cashCost=$heldCost
            }
            $totalRevenue += $segmentSales
            $totalDda += $segmentSales*$depRatio
            $totalCapex += $segmentSales*$capexRatio
            $targetWc += $segmentSales*$wcRatio
            $totalEBIT += $segmentEbit
            $totalSbc += $segmentSbc
            $totalCashCost += $cashCost
            $totalCostSaving += $allocatedSaving*(1-$fade)
            $segmentDetails.Add([pscustomobject]@{
                ID=$Id; Period=$p; Segment=$seg; Revenue=$segmentSales; Labor=$labels.Labor; Energy=$labels.Energy;
                Materials=$labels.Materials; Freight=$labels.Freight; Subcontract=$labels.Subcontract; Overhead=$labels.Overhead;
                SBC=$segmentSbc; DDA=$segmentSales*$depRatio; EBIT=$segmentEbit; Capex=$segmentSales*$capexRatio; WorkingCapital=$segmentSales*$wcRatio
            })
        }
        [decimal]$centralCost=$dealCost*$RecurringDealCost
        [decimal]$taxBenefit = 0
        [decimal]$interestSpread = $case.InterestSpread
        if ($p -eq 1) { $centralCost += $OtherInitialCostP1+$PensionCashOverServiceP1; $taxBenefit=$P1TaxBenefit }
        if ($p -eq 2) { $centralCost += $OtherInitialCostP2+$PensionCashOverServiceP2; $taxBenefit=$P2TaxBenefit }
        if ($p -le 2) { $interestSpread=0 }
        $totalEBIT -= $centralCost
        if ($p -eq 7) {
            $heldMargin = $totalEBIT/$totalRevenue
            $heldDdaRatio = $totalDda/$totalRevenue
            $heldCapexRatio = $totalCapex/$totalRevenue
            $heldWcRatio = $targetWc/$totalRevenue
        }
        if ($HoldRatios -and $p -gt 7) {
            $totalEBIT = $heldMargin*$totalRevenue
            $totalDda = $heldDdaRatio*$totalRevenue
            $totalCapex = $heldCapexRatio*$totalRevenue
            $targetWc = $heldWcRatio*$totalRevenue
            $totalCashCost = $totalRevenue-$totalEBIT-$totalDda-$totalSbc-$centralCost
        }
        [decimal]$interest = $openingDebtPeriod*($InterestRate-[decimal]$InterestTransition[$i]+$interestSpread)
        [decimal]$pretax = $totalEBIT-$interest
        [decimal]$tax = [math]::Max([decimal]0,$pretax*$TaxRate-$taxBenefit)
        [decimal]$minorityIncome=$MinorityIncomeBase*$totalRevenue/$BaseRevenue
        [decimal]$jvIncome=$EquityMethodIncomeBase*$totalRevenue/$BaseRevenue
        [decimal]$commonIncome = $pretax-$tax-$minorityIncome+$jvIncome
        [decimal]$acquiredWC = $dealCost*$DealWCFraction
        [decimal]$wcUse = $targetWc-$wc-$acquiredWC
        [decimal]$netInvestment = $totalCapex-$totalDda+$wcUse+$dealCost
        [decimal]$newDebt = $borrowShare*$netInvestment
        [decimal]$ownerCash=$commonIncome-$netInvestment+$newDebt
        $productive += $totalCapex-$totalDda+$dealCost*$DealAssetFraction
        $goodwill += $dealCost*(1-$DealAssetFraction-$DealWCFraction)
        $wc=$targetWc
        [decimal]$closingDebt=$openingDebtPeriod+$newDebt
        $commonEquity += $commonIncome-$ownerCash
        [decimal]$investedCapital=$productive+$goodwill+$wc+$OpeningCashOperating+$otherOperating
        [decimal]$funding=$closingDebt+$OpeningMinority+$commonEquity
        if ([math]::Abs($investedCapital-$funding) -gt [decimal]0.00000001) { throw "Balance check failed for $Id P$p." }
        $df /= (1+$Rate)
        $pv += $ownerCash*$df
        $trajectory.Add([pscustomobject]@{
            ID=$Id; Period=$p; Revenue=$totalRevenue; Mat=$bySegment.M.R; Build=$bySegment.B.R;
            Intl=$bySegment.I.R; Growth=$totalRevenue/$priorRevenue-1; EBIT=$totalEBIT;
            Margin=$totalEBIT/$totalRevenue; Interest=$interest; Tax=$tax; Minority=$minorityIncome; JV=$jvIncome;
            NI=$commonIncome; DDA=$totalDda; Capex=$totalCapex; WCUse=$wcUse; Other=$dealCost; Invest=$netInvestment;
            Borrow=$newDebt; OwnerCash=$ownerCash; PV=$ownerCash*$df; DF=$df;
            Cash=$OpeningCashOperating; Productive=$productive; Goodwill=$goodwill; WC=$wc; NetOp=$otherOperating;
            Debt=$closingDebt; OpenDebt=$openingDebtPeriod; ComEquity=$commonEquity; NonControlling=$OpeningMinority;
            IC=$investedCapital; Funding=$funding; SBC=$totalSbc; CashCost=$totalCashCost; Central=$centralCost; Saving=$totalCostSaving
        })
        $priorRevenue=$totalRevenue
        $openingDebtPeriod=$closingDebt
    }

    $last = $trajectory[9]
    [decimal]$terminalSales = $last.Revenue*(1+$TerminalGrowth)
    [decimal]$terminalEBIT = $terminalSales*$last.Margin
    [decimal]$terminalNopat = $terminalEBIT*(1-$TaxRate)
    [decimal]$terminalInterest = $last.Debt*($InterestRate+[decimal]$case.InterestSpread)
    [decimal]$terminalPretax = $terminalEBIT-$terminalInterest
    [decimal]$terminalTax = [math]::Max([decimal]0,$terminalPretax*$TaxRate)
    [decimal]$terminalCommon = $terminalPretax-$terminalTax+($EquityMethodIncomeBase-$MinorityIncomeBase)*$terminalSales/$BaseRevenue
    [decimal]$reinvestmentRate = $TerminalGrowth/$newReturn
    [decimal]$terminalInvestment = $reinvestmentRate*$terminalNopat
    [decimal]$terminalBorrow = $borrowShare*$terminalInvestment
    [decimal]$terminalCash = $terminalCommon-$terminalInvestment+$terminalBorrow
    [decimal]$terminalValue = $terminalCash/($Rate-$TerminalGrowth)
    [decimal]$terminalPv = $terminalValue*$df
    [decimal]$unfloored = ($pv+$terminalPv+$ExcessAssets)/$Shares
    $terminal = [pscustomobject]@{
        Revenue=$terminalSales; Margin=$last.Margin; EBIT=$terminalEBIT; NOPAT=$terminalNopat;
        Interest=$terminalInterest; Tax=$terminalTax; NI=$terminalCommon; R=$newReturn;
        ReinvestRate=$reinvestmentRate; Invest=$terminalInvestment; Borrow=$terminalBorrow;
        OwnerCash=$terminalCash; TV=$terminalValue; PV=$terminalPv; OperatingPV=$pv;
        DDA=$last.DDA*(1+$TerminalGrowth); Capex=$last.Capex*(1+$TerminalGrowth); WCUse=$last.WC*$TerminalGrowth
    }
    return [pscustomobject]@{
        ID=$Id; Value=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; Probability=$case.Probability;
        Years=$trajectory; Products=$productDetails; Segments=$segmentDetails; Terminal=$terminal
    }
}

function Get-Weighted([decimal]$Rate=$DiscountRate) {
    [decimal]$weighted = 0
    [decimal]$totalProbability = 0
    foreach ($id in $Cases.Keys) {
        $result = Get-Model $id $Rate $false $false
        $weighted += $result.Value*$result.Probability
        $totalProbability += $result.Probability
    }
    if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
    return $weighted
}

$results = @(foreach ($id in $Cases.Keys) { Get-Model $id $DiscountRate $false $false })
[decimal]$weighted = 0
foreach ($result in $results) { $weighted += $result.Value*$result.Probability }
'RISKFREE={0:P2}; ERP={1:P2}; R={2:P2}; SHARES BN={3:N9}; EXCESS BN={4:N3}; L={5:P8}; L BOOK IC={6:N3}; OPEN OTHER OP={7:N3}; BASE REVENUE={8:N3}' -f $Treasury,$EquityPremium,$DiscountRate,$Shares,$ExcessAssets,$L,$BookCapital,$OpeningOtherOperating,$BaseRevenue
[decimal]$q4Sum = 0
foreach ($q4Product in $Products) { $q4Sum += $q4Product.Q4 }
'Q4 2026: REVENUE={0:N3}; GUIDED EBITDA={1:N3}; NET={2:N3}; DA={3:N3}' -f $q4Sum,($FY26EBITDAMid-$YTD26EBITDA),($FY26NetMid-$YTD26Net),($FY26DAMid-$YTD26DA)
foreach ($result in $results) {
    $id=$result.ID
    if ($id -eq 'D') {
        '{0}: enterprise recovery {1:N3}, unfloored/share {2:N2}, floored/share {3:N2}' -f $id,$result.EnterpriseRecovery,$result.Unfloored,$result.Value
        continue
    }
    '{0}: P1/P5/P10 revenue {1:N2}/{2:N2}/{3:N2}; P10 growth {4:P2}; P10 EBIT margin {5:P2}; PV explicit {6:N3}; PV TV {7:N3}; raw/share {8:N2}; floored/share {9:N2}' -f $id,$result.Years[0].Revenue,$result.Years[4].Revenue,$result.Years[9].Revenue,$result.Years[9].Growth,$result.Years[9].Margin,$result.Terminal.OperatingPV,$result.Terminal.PV,$result.Unfloored,$result.Value
    if ($Mode -in @('Tables','All')) {
        $minus = Get-Model $id ($DiscountRate-[decimal]0.01) $false $false
        $plus = Get-Model $id ($DiscountRate+[decimal]0.01) $false $false
        $unleveredInvestment = Get-Model $id $DiscountRate $true $false
        $held = Get-Model $id $DiscountRate $false $true
        'Sensitivity {0}: {1:N2} | {2:N2} | {3:N2} | {4:N2}' -f $id,$minus.Value,$plus.Value,$unleveredInvestment.Value,$held.Value
    }
}
'WEIGHTED VALUE {0:N4}' -f $weighted

if ($Mode -in @('Tables','All')) {
    $paths=@('cash-flow','balance','product','segment','terminal')
    foreach ($path in $paths) {
        $outputPath=Join-Path $PSScriptRoot "02-model-$path.csv"
        if ($path -eq 'cash-flow') { $results | Where-Object ID -ne 'D' | ForEach-Object Years | Select-Object ID,Period,Mat,Build,Intl,Revenue,Growth,Margin,EBIT,Interest,Tax,JV,Minority,NI,DDA,Capex,WCUse,Other,Invest,Borrow,OwnerCash,DF,PV | Export-Csv -NoTypeInformation -Encoding UTF8 $outputPath }
        if ($path -eq 'balance') { $results | Where-Object ID -ne 'D' | ForEach-Object Years | Select-Object ID,Period,Cash,Productive,Goodwill,WC,NetOp,IC,Debt,ComEquity,NonControlling,Funding | Export-Csv -NoTypeInformation -Encoding UTF8 $outputPath }
        if ($path -eq 'product') { $results | Where-Object ID -ne 'D' | ForEach-Object Products | Export-Csv -NoTypeInformation -Encoding UTF8 $outputPath }
        if ($path -eq 'segment') { $results | Where-Object ID -ne 'D' | ForEach-Object Segments | Export-Csv -NoTypeInformation -Encoding UTF8 $outputPath }
        if ($path -eq 'terminal') {
            $results | Where-Object ID -ne 'D' | ForEach-Object {
                $trm=$_.Terminal
                [pscustomobject]@{ ID=$_.ID; R=$trm.R; Revenue=$trm.Revenue; EBIT=$trm.EBIT; NOPAT=$trm.NOPAT;
                    Interest=$trm.Interest; Tax=$trm.Tax; NI=$trm.NI; ReinvestRate=$trm.ReinvestRate; Invest=$trm.Invest;
                    DDA=$trm.DDA; Capex=$trm.Capex; WCUse=$trm.WCUse; Other=$trm.Invest-$trm.Capex+$trm.DDA-$trm.WCUse;
                    Borrow=$trm.Borrow; OwnerCash=$trm.OwnerCash; TV=$trm.TV; PV=$trm.PV; ExplicitPV=$trm.OperatingPV;
                    Excess=$ExcessAssets; Value=$_.Value; Unfloored=$_.Unfloored }
            } | Export-Csv -NoTypeInformation -Encoding UTF8 $outputPath
        }
    }
}

if ($Mode -in @('Screen','All')) {
    . (Join-Path $PSScriptRoot '02-model-ranges.ps1')
    $screen = foreach ($spec in $Ranges) {
        $name = $spec[0]
        $original = Get-Variable -Name $name -ValueOnly -Scope Script
        Set-Variable -Name $name -Value ([decimal]$spec[1]) -Scope Script
        [decimal]$lowValue = Get-Weighted
        Set-Variable -Name $name -Value ([decimal]$spec[2]) -Scope Script
        [decimal]$highValue = Get-Weighted
        Set-Variable -Name $name -Value $original -Scope Script
        [pscustomobject]@{ Variable=$name; Figure=$original; Low=$spec[1]; High=$spec[2]; WeightedLow=$lowValue; WeightedHigh=$highValue; Span=[math]::Abs($highValue-$lowValue) }
    }
    $screen | Sort-Object Span -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-screen.csv')
    $screen | Sort-Object Span -Descending | Format-Table -AutoSize
}




