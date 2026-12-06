param(
    [switch]$SummaryOnly,
    [switch]$SkipRanges,
    [switch]$BeforeEvidence,
    [switch]$Export
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if ($BeforeEvidence) {
    $cases.D.Infra[2] = 36
    $cases.D.Infra[3] = 38
}

$checkFactor = [decimal]1
1..2 | ForEach-Object { $checkFactor *= [decimal]1.10 }
if ([decimal]121 / $checkFactor -ne [decimal]100) { throw 'Decimal discounting check failed.' }

$rate = $treasury + $equityPremium
$septemberDebt = $septemberNoteBook + $financeLeaseDebt
$fundedCapital = $septemberBookEquity + $septemberDebt - $septemberLiquidity - $privateInvestmentBook + $minimumCash
$debtShare = $septemberDebt / $fundedCapital
$elapsed = $q4DaysBeforeValuation / $q4Length
$remaining = $q4DaysAfterValuation / $q4Length
$openingPpe = $septemberNetPpe + ($q4CashPpe + $q4NewFinanceAssets - $q4DAndA) * $elapsed
$openingNwc = $septemberWorkingCapital + $q4WorkingCapitalInvestment * $elapsed
$openingOther = $fundedCapital + $septemberLegacyAccrual - $septemberNetPpe - $septemberWorkingCapital - $netOperatingLeaseAsset - $minimumCash + $q4OtherInvestment * $elapsed
$openingDebt = $septemberDebt + $newDebts + ($q4NewFinanceAssets-$q4FinancePrincipal)*$elapsed
$liquidCashBridge = $septemberLiquidity + $newNetDebtProceeds + $preferredProceeds + ($q4CashFromOps - $q4CashPpe - $q4FinancePrincipal - $q4OtherInvestment - $q4NetOrdinaryDividendsAndTaxWithholding) * $elapsed
$excessAssets = $liquidCashBridge - $minimumCash + $privateInvestmentValue

function Get-Outcome {
    param(
        [string]$Id,
        [decimal]$Discount,
        [string]$Change = '',
        [decimal]$Set = 0,
        [switch]$NoBorrowing,
        [switch]$HoldRatios
    )
    $shareCount = $shares
    if ($Change -eq 'ShareCount') { $shareCount = $Set }
    if ($Id -eq 'F') {
        $recoveryFactor = [decimal]1
        1..$recoveryPeriod | ForEach-Object { $recoveryFactor *= 1 + $Discount }
        $raw = ($recoveryAssets - $recoveryClaims) / $recoveryFactor / $shareCount
        return [pscustomobject]@{ ID='F'; P=$defaultProbability; Value=[Math]::Max([decimal]0,$raw); Raw=$raw }
    }
    $case = $cases[$Id]
    $growth = $terminalGrowth
    if ($Change -eq 'StableGrowth') { $growth = $Set }
    if ($Discount -le $growth) { throw 'Discount rate must exceed terminal growth.' }
    $returns = [decimal]$case.R
    if ($returns -eq 0) { $returns = $Discount }
    elseif ($Change -eq 'DurableReturn') { $returns = $Set }
    $fractionBorrowed = $debtShare
    if ($NoBorrowing) { $fractionBorrowed = [decimal]0 }
    $ppe = $openingPpe
    $shortPpe = $ppe * $shortAssetWeight
    $nwc = $openingNwc
    $other = $openingOther
    $debt = $openingDebt
    $bookCapital = $ppe + $nwc + $other + $minimumCash + $netOperatingLeaseAsset
    $bookEquity = $bookCapital - $debt
    $factor = [decimal]1
    $pvCash = [decimal]0
    $incomeLifeRate = $shortDepreciation
    if ($Change -eq 'AssetLife') { $incomeLifeRate = $shortDepreciation * [decimal]5.5 / $Set }
    $p5 = $null
    $last = $null
    $taxLossCarry = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($index=0; $index -lt 10; $index++) {
        $year = $index+1
        $phase = [decimal][Math]::Max(0,$year-3) / 7
        $people = [decimal]$case.Dap[$index]
        $price = [decimal]$case.Price[$index]
        if ($Change -eq 'Users') { $people *= 1 + $Set*$phase }
        if ($Change -eq 'Yield') { $price *= 1 + $Set*$phase }
        $inventory = $people * [decimal]$case.Imps[$index]
        $ads = $inventory*$price
        $msg = [decimal]$case.Messages[$index]*$messagePrice
        $sub = [decimal]$case.Accounts[$index]*$subscriptionPrice/1000
        $fees = [decimal]$case.Fees[$index]
        if ($Id -eq 'B') { $fees = $commerceVolume[$index]*$commerceTake }
        if ($Id -eq 'B' -and $Change -eq 'Commerce') { $msg *= $Set; $sub *= $Set; $fees *= $Set }
        $quest = [decimal]$case.Quest[$index]*$questPrice/1000
        $glassesUnitPrice = $glassesPrice
        if ($Id -eq 'B') { $glassesUnitPrice += [decimal]75*$phase }
        $glasses = [decimal]$case.Glasses[$index]*$glassesUnitPrice/1000
        if ($Change -eq 'Device') { $glasses *= 1 + ($Set-1)*$phase }
        $content = [decimal]$case.Content[$index]
        $rl = $quest+$glasses+$content
        $foa = $ads+$msg+$sub+$fees
        $serve = $inventory*[decimal]$case.Serve[$index]
        $infra = [decimal]$case.Infra[$index]
        if ($Change -eq 'CoreCost') { $infra += $foa*$Set*$phase }
        $staff = $foa*[decimal]$case.Staff[$index]
        $foaSbc = $foa*$sbcFoA[$index]
        $trust = $foa*[decimal]$case.Trust[$index]
        $deviceVariable = $quest*$questCogs + $glasses*$glassesCogs + $content*$softwareCogs
        $deviceResearch = [decimal]$case.DeviceRnD[$index]
        $deviceSbc = $sbcRL[$index]
        $capex = [decimal]$case.Capacity[$index]
        if ($Change -eq 'Capacity') { $capex *= 1 + ($Set-1)*[decimal]@(1,1,1,1,1,0.85,0.65,0.45,0.25,0.15)[$index] }
        $shortDa = $shortPpe*$incomeLifeRate + $capex*$shortAssetWeight*$incomeLifeRate*$firstYearServiceShare
        $longDa = ($ppe-$shortPpe)*$longDepreciation + $capex*(1-$shortAssetWeight)*$longDepreciation*$firstYearServiceShare
        $da = $shortDa+$longDa
        $otherInvestment = [decimal]$case.OtherCap[$index]
        if ($Change -eq 'OtherInvestment') { $otherInvestment *= $Set }
        $tax = $commonTaxRates[$index]
        if ($Change -eq 'Tax') { $tax += $Set }
        if ($year -eq 1) {
            $ads = $ads*$nextYearFraction + $q4Ad*$remaining
            $msg = $msg*$nextYearFraction + [decimal]0.67*$remaining
            $sub = $sub*$nextYearFraction + [decimal]0.60*$remaining
            $fees = $fees*$nextYearFraction + ($q4Other-[decimal]1.27)*$remaining
            $quest = $quest*$nextYearFraction + [decimal]0.53*$remaining
            $glasses = $glasses*$nextYearFraction + [decimal]0.46*$remaining
            $content = $content*$nextYearFraction + ($q4RL-[decimal]0.99)*$remaining
            $foa = $ads+$msg+$sub+$fees
            $rl = $quest+$glasses+$content
            # Q4 cost allocation: the components total Q4 guided-revenue midpoint less chosen EBIT and D&A.
            $q4NonDepreciation = $q4Ad+$q4Other+$q4RL-$q4OperatingIncome-$q4DAndA
            $serve = $serve*$nextYearFraction + $q4NonDepreciation*[decimal]0.17*$remaining
            $infra = $infra*$nextYearFraction + $q4NonDepreciation*[decimal]0.14*$remaining
            $staff = $staff*$nextYearFraction + $q4NonDepreciation*[decimal]0.245*$remaining
            $foaSbc = $foaSbc*$nextYearFraction + $q4NonDepreciation*[decimal]0.19*$remaining
            $trust = $trust*$nextYearFraction + $q4NonDepreciation*[decimal]0.13*$remaining
            $deviceVariable = $deviceVariable*$nextYearFraction + $q4NonDepreciation*[decimal]0.02*$remaining
            $deviceResearch = $deviceResearch*$nextYearFraction + $q4NonDepreciation*[decimal]0.08*$remaining
            $deviceSbc = $deviceSbc*$nextYearFraction + $q4NonDepreciation*[decimal]0.025*$remaining
            $capex = $capex*$nextYearFraction + ($q4CashPpe+$q4NewFinanceAssets)*$remaining
            $shortDa = $shortDa*$nextYearFraction + $q4DAndA*$shortAssetWeight*$remaining
            $longDa = $longDa*$nextYearFraction + $q4DAndA*(1-$shortAssetWeight)*$remaining
            $da = $shortDa+$longDa
            $otherInvestment = $otherInvestment*$nextYearFraction + $q4OtherInvestment*$remaining
            $tax = $tax*$nextYearFraction + [decimal]0.16*(1-$nextYearFraction)
        }
        $revenue = $foa+$rl
        $foaEbit = $foa-$serve-$infra-$staff-$foaSbc-$trust-$da*$assetShareFoA
        $rlEbit = $rl-$deviceVariable-$deviceResearch-$deviceSbc-$da*(1-$assetShareFoA)
        $ebit = $foaEbit+$rlEbit
        $targetNwcRatio = [decimal]$case.Nwc[$index]
        if ($Change -eq 'WorkingCapital') { $targetNwcRatio += $Set*$phase }
        if ($HoldRatios -and $year -gt 5) {
            $ebit = $revenue*$p5.Margin
            $capex = $revenue*$p5.CapexRatio
            $da = $revenue*$p5.DaRatio
            $shortDa = $da*$shortAssetWeight
            $targetNwcRatio = $p5.NwcRatio
        }
        $newNwc = $revenue*$targetNwcRatio
        $deltaNwc = $newNwc-$nwc
        $netInvestment = $capex-$da+$deltaNwc+$otherInvestment
        $newBorrowing = $fractionBorrowed*$netInvestment
        if ($NoBorrowing -and $netInvestment -lt 0) { $newBorrowing = $debtShare*$netInvestment }
        $interestRate = $debtRates[$index]
        if ($Change -eq 'DebtCost') { $interestRate += ($Set-[decimal]0.057)*[decimal]$year/10 }
        $interest = $debt*$interestRate
        $taxable = $ebit-$interest
        if ($taxable -lt 0) { $taxLossCarry -= $taxable }
        $lossUsed = [Math]::Min($taxLossCarry,[Math]::Max([decimal]0,$taxable*[decimal]0.80))
        $taxLossCarry -= $lossUsed
        $taxAmount = [Math]::Max([decimal]0,$taxable-$lossUsed)*$tax
        $netIncome = $ebit-$interest-$taxAmount-$preferredDividend[$index]
        $coreCash = $netIncome-$netInvestment+$newBorrowing
        $legacyCash = [decimal]$case.Legacy[$index]+$taxResolution[$index]
        if ($Change -eq 'Legal') { $legacyCash *= $Set }
        # The fixed youth obligations are outside the disputed-claims sensitivity.
        $legacyCash += $certainLegal[$index]
        $cashFlow = $coreCash-$legacyCash+$restrictedReleases[$index]
        $impairment = [decimal]0
        if ($Id -eq 'E') { $impairment = $overhangImpairments[$index] }
        $ppe += $capex-$da-$impairment
        $shortPpe += $capex*$shortAssetWeight-$shortDa-$impairment*$shortAssetWeight
        $other += $otherInvestment
        $debt += $newBorrowing
        $bookEquity += $netIncome-$coreCash-$impairment
        $bookCapital = $ppe+$newNwc+$other+$minimumCash+$netOperatingLeaseAsset
        if ([Math]::Abs($bookCapital-$debt-$bookEquity) -gt [decimal]0.000001) { throw "Balance check failed for $Id P$year." }
        $nwc = $newNwc
        $factor *= 1+$Discount
        $pvCash += $cashFlow/$factor
        $row = [pscustomobject]@{
            ID=$Id; Period=$year; DAP=$people; Impressions=$inventory; Yield=$price; Ad=$ads; Messages=$msg; Sub=$sub; Fees=$fees
            Quest=$quest; Glasses=$glasses; Content=$content; FoA=$foa; RL=$rl; Revenue=$revenue
            Serve=$serve; Infra=$infra; Staff=$staff; FoASBC=$foaSbc; Trust=$trust
            DeviceVariable=$deviceVariable; DeviceRnD=$deviceResearch; RLSBC=$deviceSbc
            FoAEBIT=$foaEbit; RLEBIT=$rlEbit; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$taxAmount
            TaxRate=$tax; Preferred=$preferredDividend[$index]; NI=$netIncome; Impairment=$impairment; DA=$da; Capex=$capex; WCInvestment=$deltaNwc
            OtherInv=$otherInvestment; NetBorrow=$newBorrowing; CoreCF=$coreCash; Legacy=$legacyCash
            Escrow=$restrictedReleases[$index]; CF=$cashFlow; PV=$cashFlow/$factor
            PPE=$ppe; NWC=$nwc; Other=$other; Debt=$debt; Equity=$bookEquity; Capital=$bookCapital
            NwcRatio=$targetNwcRatio; CapexRatio=$capex/$revenue; DaRatio=$da/$revenue
        }
        if ($year -eq 5) { $p5=$row }
        $last=$row
        $rows.Add($row)
    }
    $terminalSales = $last.Revenue*(1+$growth)
    $terminalEbit = $terminalSales*$last.Margin
    $terminalNopat = $terminalEbit*(1-$last.TaxRate)
    $terminalInterestRate = $debtRates[-1]
    if ($Change -eq 'DebtCost') { $terminalInterestRate = $Set }
    $terminalInterest = $debt*$terminalInterestRate
    $terminalNi = ($terminalEbit-$terminalInterest)*(1-$last.TaxRate)
    $terminalNetInvestment = $terminalNopat*$growth/$returns
    if ($HoldRatios) {
        $terminalNetInvestment = $terminalSales*($p5.CapexRatio-$p5.DaRatio) + ($terminalSales-$last.Revenue)*$p5.NwcRatio + $last.OtherInv*(1+$growth)
    }
    $terminalCash = $terminalNi-$terminalNetInvestment*(1-$fractionBorrowed)
    $pvTerminal = $terminalCash/($Discount-$growth)/$factor
    $forwardPv = $forwardProceeds/(1+$Discount)
    $assets = $excessAssets
    if ($Change -eq 'AssetCash') { $assets += $Set }
    $rawValue = ($pvCash+$pvTerminal+$forwardPv+$assets)/$shareCount
    [pscustomobject]@{
        ID=$Id; P=$case.P; Value=[Math]::Max([decimal]0,$rawValue); Raw=$rawValue; Rows=$rows
        PVCF=$pvCash; PVTV=$pvTerminal; Assets=$assets; Forward=$forwardPv; R=$returns; Reinvest=$terminalNetInvestment/$terminalNopat
        TVSales=$terminalSales; TVNI=$terminalNi; TVNopat=$terminalNopat; TVNetInv=$terminalNetInvestment
        TVInterest=$terminalInterest; TVCF=$terminalCash; TVBorrow=$terminalNetInvestment*$fractionBorrowed
        TVCapex=$terminalNetInvestment+$last.DA*(1+$growth)-($terminalSales-$last.Revenue)*$last.NwcRatio-$last.OtherInv*(1+$growth)
    }
}

function Get-WeightedValue {
    param([string]$Change,[decimal]$Set)
    $total = [decimal]0
    foreach ($id in @('A','B','C','D','E','F')) {
        $result = Get-Outcome $id $rate $Change $Set
        $total += $result.Value*$result.P
    }
    $total
}

$results = foreach ($id in @('A','B','C','D','E','F')) { Get-Outcome $id $rate }
$weighted = [decimal]0
$probability = [decimal]0
foreach ($result in $results) { $weighted += $result.P*$result.Value; $probability += $result.P }
if ($probability -ne 1) { throw 'Outcome probabilities do not sum to one.' }
'Treasury {0:P2}; ERP {1:P2}; rate {2:P2}; growth {3:P2}; shares {4:N6}; assets {5:N4}; L {6:P6}' -f $treasury,$equityPremium,$rate,$terminalGrowth,$shares,$excessAssets,$debtShare
'Funding cap {0:N3}; opening debt {1:N3}; opening PPE {2:N3}; opening NWC {3:N3}; opening other {4:N3}; opening gross liquid {5:N3}' -f $fundedCapital,$openingDebt,$openingPpe,$openingNwc,$openingOther,$liquidCashBridge
'Weighted value: {0:N4}' -f $weighted
$results | Select-Object ID,P,Value,Raw,PVCF,PVTV,Forward,R,Reinvest,TVSales,TVNI,TVNopat,TVNetInv,TVCF,TVInterest,TVBorrow,TVCapex |
    Format-Table -AutoSize | Out-String -Width 260
$sensitivity = foreach ($result in $results) {
    $id = $result.ID
    [pscustomobject]@{
        ID=$id
        Less100=(Get-Outcome $id ($rate-[decimal]0.01)).Value
        More100=(Get-Outcome $id ($rate+[decimal]0.01)).Value
        NoNewBorrow=(Get-Outcome $id $rate -NoBorrowing).Value
        PreFade=(Get-Outcome $id $rate -HoldRatios).Value
    }
}
$sensitivity | Format-Table -AutoSize
if (!$SkipRanges) {
    $screen = foreach ($test in $testRanges.GetEnumerator()) {
        $lowValue = Get-WeightedValue $test.Key $test.Value[0]
        $highValue = Get-WeightedValue $test.Key $test.Value[2]
        [pscustomobject]@{
            Driver=$test.Key; Low=$test.Value[0]; Middle=$test.Value[1]; High=$test.Value[2]
            ValueLow=$lowValue; ValueHigh=$highValue; Swing=[Math]::Abs($highValue-$lowValue)
        }
    }
    $screen = $screen | Sort-Object -Property Swing -Descending
    $screen | Format-Table -AutoSize
}
if (!$SummaryOnly) {
    foreach ($result in $results[0..4]) {
        "Outcome $($result.ID)"
        $result.Rows | Select-Object Period,FoA,RL,Revenue,FoAEBIT,RLEBIT,EBIT,Margin,Interest,Tax,NI,DA,Capex,WCInvestment,OtherInv,NetBorrow,Legacy,Escrow,CF,PV,PPE,NWC,Other,Debt,Equity,Capital |
            Format-Table -AutoSize | Out-String -Width 250
    }
}
if ($Export) {
    foreach ($result in $results[0..4]) {
        $result.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $PSScriptRoot "02-model-schedule-$($result.ID).csv")
    }
    $results | Select-Object ID,P,Value,Raw,PVCF,PVTV,R,Reinvest,TVSales,TVNI,TVNopat,TVNetInv,TVCF,TVInterest,TVBorrow,TVCapex |
        Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $PSScriptRoot '02-model-valuation.csv')
    $sensitivity | Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    if (!$SkipRanges) { $screen | Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv') }
}
