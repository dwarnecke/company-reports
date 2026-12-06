param([switch]$Export)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# September balance sheet and Q4 midpoint inputs. All money is in USD billions.
$filedPpe = [decimal]253.222
$ppeCredit = [decimal]21.109
$filedDebt = [decimal]83.669
$filedCash = [decimal]82.449
$filedEquity = [decimal]272.386
$filedPrivate = [decimal]32.624
$newBondPrincipal = [decimal]15 + [decimal]9 * [decimal]1.0801
$feeEstimate = [decimal]0.130
$seriesAPrice = [decimal]12.5
$q4Revenue = [decimal]74.5
$nineMonthRevenue = [decimal]181.712
$nineMonthCashCapexWithPrincipal = [decimal]85.824
$capexGuideMidpoint = [decimal]140
$actualShares = [decimal]2.214472367 + [decimal]0.341768886
$awardIncrement = [decimal]0.021
$commonForwardShares = [decimal]0.046
$preferredConversion = [decimal]0.0185
$auditShares = $actualShares + $awardIncrement + $commonForwardShares + $preferredConversion
$scaleCheck = [decimal]1
1..2 | ForEach-Object { $scaleCheck *= [decimal]1.1 }
if ([decimal]121 / $scaleCheck -ne 100 -or $auditShares -ne $shares) { throw 'Input check failed.' }

$pricing = [ordered]@{
    Rate = [decimal]0.0970
    GrossPpe = $false
    Preferred = $false
    Proceeds = $false
    NetBondCash = $newBondPrincipal - $feeEstimate
    NetPreferredCash = $seriesAPrice
    ContractForward = [decimal]28.654
}
# Corrections are enabled sequentially after the uncorrected run is reproduced.
. (Join-Path $PSScriptRoot '03-refute-findings.ps1')
$periodCalendar = [datetime]'2026-12-04'
$fiscalEnd = [datetime]'2026-12-31'
$quarterOpen = [datetime]'2026-09-30'
$quarterDays = [decimal]($fiscalEnd-$quarterOpen).Days
$quarterPassed = [decimal]($periodCalendar-$quarterOpen).Days / $quarterDays
$quarterLeft = [decimal]1-$quarterPassed
$calendarWeight = [decimal]($periodCalendar.AddYears(1)-$fiscalEnd).Days / 365
$capital = $filedEquity + $filedDebt + $financeLeaseDebt - $filedCash - $filedPrivate + $minimumCash
$financingRatio = ($filedDebt+$financeLeaseDebt)/$capital
$q4PaidPpe = $capexGuideMidpoint-$nineMonthCashCapexWithPrincipal-$q4FinancePrincipal
$q4BalanceMovement = $q4PaidPpe+$q4NewFinanceAssets-$q4DAndA
$openingAssetsNet = $filedPpe-$ppeCredit+$quarterPassed*$q4BalanceMovement
$openingWorking = $septemberWorkingCapital+$quarterPassed*$q4WorkingCapitalInvestment
$openingOperatingOther = $capital+$septemberLegacyAccrual-($filedPpe-$ppeCredit)-$septemberWorkingCapital-$netOperatingLeaseAsset-$minimumCash+$quarterPassed*$q4OtherInvestment
$openingFinancing = $filedDebt+$financeLeaseDebt+$newBondPrincipal+$quarterPassed*($q4NewFinanceAssets-$q4FinancePrincipal)
$cashGeneration = $q4CashFromOps-($q4PaidPpe+$q4FinancePrincipal+$q4OtherInvestment+$q4NetOrdinaryDividendsAndTaxWithholding)
$carryNet = $minimumCash+$netOperatingLeaseAsset
$q4WithoutDa = $q4Revenue-$q4OperatingIncome-$q4DAndA
$q4Amounts = [decimal[]]@(72,.67,.60,.13,.53,.46,.11)

function Invoke-AuditCase {
    param([string]$Id,[hashtable]$Fix,[decimal]$Rate,[string]$Mode = '')
    $multipliers = [System.Collections.Generic.List[decimal]]::new()
    $multiple = [decimal]1
    1..10 | ForEach-Object { $multiple *= 1+$Rate; $multipliers.Add($multiple) }
    $valuationShares = $auditShares+$Fix.AddShares
    $quarterCostIncrement = [decimal]0
    $quarterRlIncrement = [decimal]0
    if ($Fix.Guidance) {
        $quarterCostIncrement = $auditedQ4Costs-($q4Revenue-$q4OperatingIncome)
        $quarterRlIncrement = $q4RL+$auditedQ4RlLoss-$q4DAndA*(1-$assetShareFoA)-$q4WithoutDa*[decimal]0.125
    }
    $quarterFoaIncrement = $quarterCostIncrement-$quarterRlIncrement
    $newNoncash = ($quarterFoaIncrement * [decimal]0.19 / [decimal]0.875) + ($quarterRlIncrement * [decimal]0.025 / [decimal]0.125)
    $cashGenerationShift = -$quarterCostIncrement*(1-[decimal]0.16)+$newNoncash
    if ($Id -eq 'F') {
        $recoveryShares = $auditShares
        if ($Fix.AddPreference -gt 0) { $recoveryShares -= $preferredConversion }
        $unfloored = ($recoveryAssets-$recoveryClaims-$Fix.AddPreference)/$multipliers[2]/$recoveryShares
        return [pscustomobject]@{ID='F'; P=$defaultProbability; Value=[decimal]0; Raw=$unfloored}
    }
    $path = $cases[$Id]
    $debt = $openingFinancing
    $supplier = [decimal]0
    if ($Fix.GrossPpe) { $supplier = $ppeCredit }
    $netPpe = $openingAssetsNet + $supplier
    $machinePpe = $netPpe*$shortAssetWeight
    $wc = $openingWorking
    $other = $openingOperatingOther
    $equity = $netPpe+$wc+$other+$carryNet-$supplier-$debt
    $taxLoss = [decimal]0
    $annual = [System.Collections.Generic.List[object]]::new()
    $preferredByYear = $preferredDividend
    if ($Fix.PreferredSize -ne 1) {
        $preferredByYear = @($preferredDividend | ForEach-Object { $_ * $Fix.PreferredSize })
    }
    if ($Fix.Preferred) { $preferredByYear = $auditedPreferredDividend }
    for ($k=0; $k -lt 10; $k++) {
        $impressionBundles = [decimal]$path.Dap[$k]*[decimal]$path.Imps[$k]
        $adSales = $impressionBundles*[decimal]$path.Price[$k]
        $fee = [decimal]$path.Fees[$k]
        $unitGlasses = $glassesPrice
        if ($Id -eq 'B') {
            $fee = $commerceVolume[$k]*$commerceTake
            $unitGlasses += [decimal]75*[decimal][Math]::Max(0,$k-2)/7
        }
        $sales = [decimal[]]@(
            $adSales,([decimal]$path.Messages[$k]*$messagePrice),([decimal]$path.Accounts[$k]*$subscriptionPrice/1000),$fee,
            ([decimal]$path.Quest[$k]*$questPrice/1000),([decimal]$path.Glasses[$k]*$unitGlasses/1000),([decimal]$path.Content[$k])
        )
        $foaFull = $sales[0]+$sales[1]+$sales[2]+$sales[3]
        $operatingCost = [decimal[]]@(
            ($impressionBundles*[decimal]$path.Serve[$k]),([decimal]$path.Infra[$k]),($foaFull*[decimal]$path.Staff[$k]),
            ($foaFull*$sbcFoA[$k]),($foaFull*[decimal]$path.Trust[$k]),
            ($sales[4]*$questCogs+$sales[5]*$glassesCogs+$sales[6]*$softwareCogs),([decimal]$path.DeviceRnD[$k]),$sbcRL[$k]
        )
        $capex = [decimal]$path.Capacity[$k]
        $intangibles = [decimal]$path.OtherCap[$k]
        $t = $commonTaxRates[$k]
        $depreciableTotal = $netPpe
        $depreciableShort = $machinePpe
        if ($k -eq 0 -and $Fix.GrossPpe) {
            # The calendar-2027 charge starts at December 31, not at the DCF date.
            $postValuationBuild = $quarterLeft*$q4BalanceMovement
            $depreciableTotal += $postValuationBuild
            $depreciableShort += $postValuationBuild*$shortAssetWeight
        }
        $machineDa = $shortDepreciation*($depreciableShort+$capex*$shortAssetWeight*$firstYearServiceShare)
        $buildingDa = $longDepreciation*($depreciableTotal-$depreciableShort+$capex*(1-$shortAssetWeight)*$firstYearServiceShare)
        if ($k -eq 0) {
            for ($n=0;$n -lt $sales.Count;$n++) { $sales[$n] = $sales[$n]*$calendarWeight+$q4Amounts[$n]*$quarterLeft }
            $q4CostMix = [decimal[]]@(.17,.14,.245,.19,.13,.02,.08,.025)
            for ($n=0;$n -lt $operatingCost.Count;$n++) {
                $quarterExpense = $q4WithoutDa*$q4CostMix[$n]
                if ($n -lt 5) { $quarterExpense += $quarterFoaIncrement*$q4CostMix[$n]/[decimal]0.875 }
                else { $quarterExpense += $quarterRlIncrement*$q4CostMix[$n]/[decimal]0.125 }
                $operatingCost[$n] = $operatingCost[$n]*$calendarWeight+$quarterExpense*$quarterLeft
            }
            $machineDa = $machineDa*$calendarWeight+$q4DAndA*$quarterLeft*$shortAssetWeight
            $buildingDa = $buildingDa*$calendarWeight+$q4DAndA*$quarterLeft*(1-$shortAssetWeight)
            $capex = $capex*$calendarWeight+($q4PaidPpe+$q4NewFinanceAssets)*$quarterLeft
            $intangibles = $intangibles*$calendarWeight+$q4OtherInvestment*$quarterLeft
            $t = $t*$calendarWeight+[decimal]0.16*(1-$calendarWeight)
        }
        $foa = $sales[0]+$sales[1]+$sales[2]+$sales[3]
        $rl = $sales[4]+$sales[5]+$sales[6]
        $revenue = $foa+$rl
        $da = $machineDa+$buildingDa
        $foaProfit = $foa-($operatingCost[0]+$operatingCost[1]+$operatingCost[2]+$operatingCost[3]+$operatingCost[4])-$assetShareFoA*$da
        $rlProfit = $rl-($operatingCost[5]+$operatingCost[6]+$operatingCost[7])-(1-$assetShareFoA)*$da
        $op = $foaProfit+$rlProfit
        $wcRatio = [decimal]$path.Nwc[$k]
        if ($Mode -eq 'Hold' -and $k -ge 5) {
            $pre = $annual[4]
            $op = $revenue*$pre.Margin
            $capex = $revenue*$pre.Capex/$pre.Revenue
            $da = $revenue*$pre.DA/$pre.Revenue
            $machineDa = $da*$shortAssetWeight
            $wcRatio = $pre.WcRatio
        }
        $nextWc = $revenue*$wcRatio
        $workingChange = $nextWc-$wc
        $netReinvest = $capex+$workingChange+$intangibles-$da
        $borrow = $netReinvest*$financingRatio
        if ($Mode -eq 'NoNew' -and $borrow -gt 0) { $borrow = [decimal]0 }
        $interest = $debt*$debtRates[$k]
        $pretax = $op-$interest
        $taxAmount = [decimal]0
        if ($pretax -le 0) { $taxLoss -= $pretax }
        else {
            $useLoss = [Math]::Min($taxLoss,$pretax*[decimal]0.8)
            $taxLoss -= $useLoss
            $taxAmount = ($pretax-$useLoss)*$t
        }
        $preferred = $preferredByYear[$k]
        $income = $pretax-$taxAmount-$preferred
        $preClaims = $income+$borrow-$netReinvest
        $claims = [decimal]$path.Legacy[$k]+$taxResolution[$k]+$certainLegal[$k]
        $escrow = $restrictedReleases[$k]
        $owner = $preClaims-$claims+$escrow
        $impairment = [decimal]0
        if ($Id -eq 'E') { $impairment = $overhangImpairments[$k] }
        $netPpe += $capex-$da-$impairment
        $machinePpe += ($capex-$impairment)*$shortAssetWeight-$machineDa
        $wc = $nextWc
        $other += $intangibles
        $debt += $borrow
        $equity += $income-$preClaims-$impairment
        $assets = $netPpe+$wc+$other+$carryNet
        if ([math]::Abs($assets-$supplier-$debt-$equity) -gt [decimal]0.00000001) { throw "Operating balance failed for $Id in year $($k+1)." }
        $annual.Add([pscustomobject]@{
            ID=$Id; Year=$k+1; Date=$periodCalendar.AddYears($k+1).ToString('yyyy-MM-dd'); FoA=$foa; RL=$rl; Revenue=$revenue
            FoAEBIT=$foaProfit; RLEBIT=$rlProfit; EBIT=$op; Margin=$op/$revenue; DAP=$path.Dap[$k]; Ads=$sales[0]
            SBC=$operatingCost[3]+$operatingCost[7]; TaxRate=$t; Interest=$interest; Tax=$taxAmount; Preferred=$preferred
            NI=$income; DA=$da; Capex=$capex; WCInvestment=$workingChange; OtherInv=$intangibles; NetBorrow=$borrow
            Claims=$claims; Escrow=$escrow; Owner=$owner; PV=$owner/$multipliers[$k]; PPE=$netPpe; Supplier=$supplier
            NWC=$wc; Other=$other; FixedNet=$carryNet; WcRatio=$wcRatio; Debt=$debt; Equity=$equity; Assets=$assets
        })
    }
    $end = $annual[9]
    $terminalSales = $end.Revenue*(1+$terminalGrowth)
    $terminalNopat = $terminalSales*$end.Margin*(1-$end.TaxRate)
    $terminalIncome = $terminalNopat-$end.Debt*$debtRates[9]*(1-$end.TaxRate)
    $incrementalReturn = [decimal]$path.R
    if ($incrementalReturn -eq 0) { $incrementalReturn = $Rate }
    $terminalInvestment = $terminalNopat*$terminalGrowth/$incrementalReturn
    if ($Mode -eq 'Hold') {
        $pre = $annual[4]
        $terminalInvestment = $terminalSales*($pre.Capex-$pre.DA)/$pre.Revenue + ($terminalSales-$end.Revenue)*$pre.WcRatio + $end.OtherInv*(1+$terminalGrowth)
    }
    $terminalBorrow = $terminalInvestment*$financingRatio
    if ($Mode -eq 'NoNew') { $terminalBorrow = [decimal]0 }
    $terminalOwner = $terminalIncome-$terminalInvestment+$terminalBorrow
    $present = [decimal]0
    foreach ($period in $annual) { $present += $period.PV }
    $pvTerminal = $terminalOwner/($Rate-$terminalGrowth)/$multipliers[9]
    $excess = $filedCash+$Fix.NetBondCash+$Fix.NetPreferredCash+$quarterPassed*($cashGeneration+$cashGenerationShift)-$minimumCash+$privateInvestmentValue
    $forward = $Fix.ContractForward/$multipliers[0]
    $unfloored = ($present+$pvTerminal+$excess+$forward)/$valuationShares
    [pscustomobject]@{
        ID=$Id; P=$path.P; Value=[Math]::Max([decimal]0,$unfloored); Raw=$unfloored; Annual=$annual
        Sales11=$terminalSales; Nopat11=$terminalNopat; NI11=$terminalIncome; R=$incrementalReturn; Invest11=$terminalInvestment
        Borrow11=$terminalBorrow; Cash11=$terminalOwner; TV=$terminalOwner/($Rate-$terminalGrowth)
        PVPeriods=$present; PVTerminal=$pvTerminal; Assets=$excess; ForwardPV=$forward; Shares=$valuationShares
    }
}

$ids = @('A','B','C','D','E','F')
$states = [ordered]@{ Original=@{ Rate=$pricing.Rate; GrossPpe=$false; Preferred=$false; Guidance=$false; PreferredSize=[decimal]1; AddShares=[decimal]0; AddPreference=[decimal]0; NetBondCash=$newBondPrincipal-$feeEstimate; NetPreferredCash=$seriesAPrice; ContractForward=[decimal]28.654 } }
$fixState = $states.Original.Clone()
foreach ($fix in $auditSteps.GetEnumerator()) {
    $fixState = $fixState.Clone()
    foreach ($item in $fix.Value.GetEnumerator()) { $fixState[$item.Key] = $item.Value }
    $states[$fix.Key] = $fixState
}

$allResults = [ordered]@{}
$stageValues = foreach ($stage in $states.GetEnumerator()) {
    $atStage = foreach ($id in $ids) { Invoke-AuditCase $id $stage.Value $stage.Value.Rate }
    $allResults[$stage.Key] = $atStage
    $pSum = [decimal]0
    $vSum = [decimal]0
    foreach ($item in $atStage) { $pSum += $item.P; $vSum += $item.P*[math]::Round($item.Value,2) }
    if ([Math]::Abs($pSum-1) -gt [decimal]0.000000001) { throw 'Bad probability total.' }
    [pscustomobject]@{Stage=$stage.Key; Weighted=[math]::Round($vSum,2)}
}
$stageValues | Format-Table -AutoSize
foreach ($key in $allResults.Keys) {
    $line = foreach ($record in $allResults[$key]) { '{0} {1:F4}' -f $record.ID,$record.Value }
    "$key " + ($line -join ' | ')
}
$finalKey = $states.Keys | Select-Object -Last 1
$final = $allResults[$finalKey]
$finalState = $states[$finalKey]
'September NWC {0:F3}; opening debt {1:F3}; model L {2:P6}; shares {3:F9}; original calendar-2026 revenue {4:F3}' -f $septemberWorkingCapital,$openingFinancing,$financingRatio,$auditShares,($q4Revenue+$nineMonthRevenue)
$sensitivity = foreach ($id in $ids) {
    $outcome = $final | Where-Object ID -eq $id
    $baseline = $allResults.Original | Where-Object ID -eq $id
    if ([math]::Round($outcome.Value,2) -eq [math]::Round($baseline.Value,2)) { continue }
    $baseRate = $finalState.Rate
    [pscustomobject]@{
        ID=$id; Minus=(Invoke-AuditCase $id $finalState ($baseRate-[decimal]0.01)).Value
        Plus=(Invoke-AuditCase $id $finalState ($baseRate+[decimal]0.01)).Value
        NoNew=(Invoke-AuditCase $id $finalState $baseRate 'NoNew').Value
        Hold=(Invoke-AuditCase $id $finalState $baseRate 'Hold').Value
    }
}
$sensitivity | ForEach-Object { '{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2}' -f $_.ID,$_.Minus,$_.Plus,$_.NoNew,$_.Hold }
if ($Export) {
    $stageValues | Export-Csv (Join-Path $PSScriptRoot '03-refute-weighted-steps.csv') -NoTypeInformation -Encoding UTF8
    $sensitivity | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation -Encoding UTF8
    foreach ($key in $allResults.Keys) {
        $allResults[$key] | Select-Object ID,P,Value,Raw,Sales11,Nopat11,NI11,R,Invest11,Borrow11,Cash11,TV,PVPeriods,PVTerminal,Assets,ForwardPV,Shares |
            Export-Csv (Join-Path $PSScriptRoot "03-refute-value-$key.csv") -NoTypeInformation -Encoding UTF8
    }
    foreach ($record in $final) {
        if ($record.ID -eq 'F') { continue }
        $record.Annual | Export-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$($record.ID).csv") -NoTypeInformation -Encoding UTF8
    }
}
