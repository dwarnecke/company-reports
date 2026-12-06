param(
    [ValidateSet('Base','Screen','Final')][string]$Mode = 'Final',
    [string]$Assumption = '',
    [decimal]$Value = 1,
    [switch]$WriteFiles,
    [switch]$BeforeEvidence
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-path-inputs.ps1')

# USD millions except per-share, dose prices in USD millions and ratios as decimals.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$baseRate = $treasury + $erp
$shares = [decimal]146.656668
$legacyDebt = [decimal]75
$operatingCash = [decimal]75
$restrictedCash = [decimal]15.404
$marketableCash = [decimal]614.807
$equityInvestments = [decimal]11.497
$quarterOperatingCashUsed = [decimal]285.889 - [decimal]200.459
$quarterCapex = [decimal]2.776 - [decimal]1.888
$cashDateDays = [decimal]65
$q4Days = [decimal]92
$yearDays = [decimal]365
$stubDays = [decimal]27
$stubFraction = $stubDays / $q4Days
$calendarFraction = ($yearDays - $stubDays) / $yearDays
$observedCashAtDate = $marketableCash - ($quarterOperatingCashUsed + $quarterCapex) * $cashDateDays / $q4Days
$excess = $observedCashAtDate - $operatingCash + $equityInvestments
$openingAR = [decimal]7.499
$openingPA = [decimal]24.741
$openingPayables = [decimal]59.327
$openingFixed = [decimal]13.919
$openingOther = [decimal]2.204
$openingLeaseAsset = [decimal]212.489
$openingLease = [decimal]156.413
$openingWC = $openingAR + $openingPA - $openingPayables
$operatingCapital = $operatingCash + $restrictedCash + $openingWC + $openingFixed + $openingOther + $openingLeaseAsset - $openingLease
$leverage = $legacyDebt / $operatingCapital
$fy25Capital = [decimal]118.802
$ttmEbit = [decimal]-434.327

# Assumption settings below are multipliers unless the key is a rate.
$baseInputs = @{
    HaeStarts = [decimal]1; HaePrice = [decimal]1; CardiacStarts = [decimal]1
    CardiacPrice = [decimal]1; NeuroStarts = [decimal]1; NeuroPrice = [decimal]1
    Research = [decimal]1; Field = [decimal]1; Admin = [decimal]1; Sbc = [decimal]1
    Cogs = [decimal]1; Capital = [decimal]1; WorkingCapital = [decimal]1
    TaxAttributes = [decimal]1; Refi = [decimal]0.111; Growth = [decimal]0.02
    PartnerRevenue = [decimal]1; InitialFunding = [decimal]1
    HaeTiming = [decimal]0; CardiacTiming = [decimal]0; NeuroTiming = [decimal]0
    CashBridge = [decimal]1; Recovery = [decimal]115
}
$haeEarlyConversion = @(1d,1d)
if (!$BeforeEvidence) {
    # Early pre-authorization and infusion conversion is slower than prescription writing.
    $haeEarlyConversion = @(0.78125d,(430d/475d))
}
$testRanges = [ordered]@{
    HaeStarts = @(0.69d,1.32d); HaePrice = @(0.70d,1.22d)
    CardiacStarts = @(0.61d,1.32d); CardiacPrice = @(0.68d,1.18d)
    NeuroStarts = @(0.62d,1.30d); NeuroPrice = @(0.76d,1.23d)
    Research = @(0.80d,1.26d); Field = @(0.80d,1.25d); Admin = @(0.82d,1.22d)
    Sbc = @(0.75d,1.24d); Cogs = @(0.80d,1.32d)
    Capital = @(0.65d,1.45d); WorkingCapital = @(0.67d,1.45d)
    TaxAttributes = @(0.50d,1.00d); Refi = @(0.090d,0.145d)
    Growth = @(0.005d,0.030d); PartnerRevenue = @(0.55d,1.30d)
    InitialFunding = @(0.0d,1.0d)
    HaeTiming = @(-0.15d,0.65d); CardiacTiming = @(-0.50d,1.00d); NeuroTiming = @(-0.50d,1.00d)
    CashBridge = @(0.89d,1.24d); Recovery = @(75d,160d)
}

function Get-PresentValue([decimal]$Amount, [decimal]$DiscountRate, [int]$Periods) {
    $denominator = [decimal]1
    for ($i = 0; $i -lt $Periods; $i++) { $denominator *= (1 + $DiscountRate) }
    $Amount / $denominator
}
if ((Get-PresentValue 121 0.10 2) -ne 100) { throw 'Discounting check failed.' }

function Get-Tax([decimal]$Profit, [hashtable]$Tax, [int]$Year) {
    # Conservative year-end convention for first documented expiry year.
    if ($Year -ge 8) { $Tax.Old = [decimal]0 }
    if ($Year -ge 3) { $Tax.StateCredit = [decimal]0 }
    if ($Year -ge 8) { $Tax.FederalCredit = [decimal]0 }
    if ($Profit -le 0) {
        $Tax.New -= $Profit
        $Tax.StateNol -= $Profit
        return [decimal]0
    }
    $stateDeduction = [math]::Min($Tax.StateNol, $Profit * [decimal]0.5)
    $Tax.StateNol -= $stateDeduction
    $stateBefore = ($Profit - $stateDeduction) * [decimal]0.05
    $stateCredit = [math]::Min($Tax.StateCredit, $stateBefore * [decimal]0.5)
    $Tax.StateCredit -= $stateCredit
    $stateBill = $stateBefore - $stateCredit
    $federalBase = $Profit - $stateBill
    $oldClaim = [math]::Min($Tax.Old, $federalBase)
    $Tax.Old -= $oldClaim
    $federalBase -= $oldClaim
    $newClaim = [math]::Min($Tax.New, $federalBase * [decimal]0.8)
    $Tax.New -= $newClaim
    $federalBefore = ($federalBase - $newClaim) * [decimal]0.21
    $creditLimit = $federalBefore - [decimal]0.25 * [math]::Max([decimal]0, $federalBefore - [decimal]0.025)
    $fedCredit = [math]::Min($Tax.FederalCredit, $creditLimit)
    $Tax.FederalCredit -= $fedCredit
    $stateBill + $federalBefore - $fedCredit
}

function Get-Starts($Series, [int]$YearIndex, [decimal]$Timing) {
    if ($null -eq $Series) { return [decimal]0 }
    $present = [decimal]$Series[$YearIndex]
    if ($Timing -eq 0) { return $present }
    $otherYear = $YearIndex - [math]::Sign($Timing)
    $other = if ($otherYear -lt 0) { [decimal]0 } elseif ($otherYear -ge $Series.Count) { $present } else { [decimal]$Series[$otherYear] }
    $present + [math]::Abs($Timing)*($other-$present)
}

function Get-Outcome([string]$Id, [hashtable]$Inputs, [decimal]$Rate, [switch]$NoDebt, [switch]$HoldRatios) {
    if ($Id -eq 'H') {
        # Break around P3. This pool already includes the usable cash still on hand.
        $liquidation = $Inputs.Recovery + $restrictedCash + [decimal]14 - [decimal]79 - [decimal]48 - [decimal]60 - [decimal]27
        $raw = (Get-PresentValue $liquidation $Rate 3) / $shares
        return [pscustomobject]@{ Id=$Id; Prob=[decimal]0.05; Equity=[math]::Max([decimal]0,$raw); Raw=$raw; Rows=@() }
    }
    $p = $pathInputs[$Id]
    $tax = @{
        Old=[decimal]36.9*$Inputs.TaxAttributes; New=[decimal]1634.4*$Inputs.TaxAttributes
        FederalCredit=[decimal]175.5*$Inputs.TaxAttributes; StateNol=[decimal]1678*$Inputs.TaxAttributes
        StateCredit=[decimal]86.4*$Inputs.TaxAttributes
    }
    $cashBase = $operatingCash + $restrictedCash
    $ar = $openingAR
    $prepaid = $openingPA
    $inventory = [decimal]0
    $payables = $openingPayables
    $wc = $openingWC
    $ppe = $openingFixed
    $otherCapital = $openingOther
    $lease = $openingLease
    $leaseAsset = $openingLeaseAsset
    $debt = $legacyDebt
    $book = $operatingCapital - $debt
    $pv = [decimal]0
    $priorRevenue = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $fullLease = @(139d,125d,110d,94d,81d,70d,60d,53d,48d,46d)
    $leaseDifference = @(50d,44d,38d,32d,27d,22d,17d,13d,10d,8d)
    $productCostFraction = @(0.19d,0.18d,0.165d,0.15d,0.14d,0.137d,0.135d,0.135d,0.14d,0.14d)
    $hPrices = if ($Id -eq 'F') { $productPrices.FH } elseif ($Id -eq 'I') { $productPrices.IH } else { $productPrices.H }
    $cPrices = if ($Id -eq 'I') { $productPrices.IC } else { $productPrices.C }
    $small = $Id -in @('E','F','G')
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $hStarts = (Get-Starts $p.H $i $Inputs.HaeTiming)*$Inputs.HaeStarts
        if ($i -lt 2 -and $Id -in @('A','B','C')) { $hStarts *= $haeEarlyConversion[$i] }
        $cStarts = (Get-Starts $p.C $i $Inputs.CardiacTiming)*$Inputs.CardiacStarts
        $pStarts = (Get-Starts $p.P $i $Inputs.NeuroTiming)*$Inputs.NeuroStarts
        $hPrice = [decimal]$hPrices[$i]*$Inputs.HaePrice
        $cPrice = [decimal]$cPrices[$i]*$Inputs.CardiacPrice
        $pPrice = [decimal]$productPrices.P[$i]*$Inputs.NeuroPrice
        $hae = $hStarts*$hPrice
        $cm = $cStarts*$cPrice
        $pn = $pStarts*$pPrice
        $product = $hae + $cm + $pn
        $attrDevelopment = [decimal]$p.K[$i]
        $cashRd = [decimal]$p.RD[$i]*$Inputs.Research
        $field = [decimal]$p.field[$i]*$Inputs.Field
        $admin = [decimal]$p.admin[$i]*$Inputs.Admin
        $sbc = [decimal]$p.sbc[$i]*$Inputs.Sbc
        $collaboration = [decimal]$p.other[$i]*$Inputs.PartnerRevenue + $attrDevelopment*[decimal]0.25
        $capex = [decimal]$p.facility[$i]*$Inputs.Capital
        if ($year -eq 1) {
            # Remaining calendar 2026 from observed Q3 run rate, then calendar 2027 through December 4.
            $attrDevelopment = 25*$stubFraction + $attrDevelopment*$calendarFraction
            $cashRd = 47*$stubFraction + $cashRd*$calendarFraction
            $field = 17*$stubFraction + $field*$calendarFraction
            $admin = 25*$stubFraction + $admin*$calendarFraction
            $sbc = [decimal]13.588*$stubFraction + $sbc*$calendarFraction
            $collaboration = [decimal]7.163*$stubFraction + $collaboration*$calendarFraction
            $capex = $quarterCapex*$stubFraction + $capex*$calendarFraction
        }
        $revenue = $product + $collaboration
        $prodRate = [decimal]$productCostFraction[$i]*$Inputs.Cogs
        $royaltyBurden = if ($Id -eq 'I') { [decimal]0.06 } else { [decimal]0 }
        $royaltyRate = [decimal]0.045 + $royaltyBurden
        $haeCost = $hae*$royaltyRate + $hStarts*[decimal]$hPrices[$i]*($prodRate-[decimal]0.045)
        $attrCost = ($cm+$pn)*$royaltyRate +
            ($cStarts*[decimal]$cPrices[$i]+$pStarts*[decimal]$productPrices.P[$i])*($prodRate-[decimal]0.025)
        $cogs = $haeCost + $attrCost
        $attrFixedField = if ($product -gt 0) { $field*($cm+$pn)/$product } else { [decimal]0 }
        $field += $product*[decimal]0.045
        $attrProfit = ($cm+$pn)*(1-[decimal]0.045)-$attrCost-$attrDevelopment
        $attrShare = [decimal]0.25*[math]::Max([decimal]0, $attrProfit-$attrFixedField)
        $da = [decimal]0.18*$ppe + [decimal]0.09*$capex
        if ($year -eq 1) { $da = [decimal]1.9*$stubFraction + [decimal]7.6*$calendarFraction }
        $ebit = $revenue-$cogs-$cashRd-$attrDevelopment-$field-$admin-$sbc-$da-$attrShare
        $nextAR = ([decimal]0.125*$product+[decimal]0.22*$collaboration)*$Inputs.WorkingCapital
        $nextPrepaid = [decimal]12 + [decimal]0.015*($cashRd+$attrDevelopment+$field)
        $nextInv = [decimal]0.35*$cogs*$Inputs.WorkingCapital
        $nextPay = [math]::Max([decimal]0,[decimal]0.125*($cashRd+$attrDevelopment+$field+$admin)+[decimal]0.135*$cogs)
        $nextWC = $nextAR+$nextInv+$nextPrepaid-$nextPay
        $targetLease = [decimal]$fullLease[$i]
        if ($small -and $year -ge 4) { $targetLease *= [decimal]0.60 }
        $targetLeaseAsset = $targetLease + [decimal]$leaseDifference[$i]
        $targetOther = $otherCapital
        if ($year -eq 5) { $targetOther += $product*[decimal]0.002 }
        if ($year -gt 5) { $targetOther = [decimal]2.204 + $product*[decimal]0.002 }
        if ($HoldRatios -and $year -gt $p.fade) {
            $frozen = $rows[$p.fade-1]
            $scale = $revenue / $frozen.Revenue
            $capex = $frozen.Capex*$scale
            $da = $frozen.Da*$scale
            $nextAR = $frozen.Ar*$scale
            $nextInv = $frozen.Inv*$scale
            $nextPrepaid = $frozen.Prepaid*$scale
            $nextPay = $frozen.Pay*$scale
            $nextWC = $nextAR+$nextInv+$nextPrepaid-$nextPay
            $ebit = $frozen.Margin*$revenue
        }
        $capitalDelta = $targetLeaseAsset - $targetLease - ($leaseAsset-$lease) + $targetOther-$otherCapital
        $wcChange = $nextWC-$wc
        $investment = $capex-$da+$wcChange+$capitalDelta
        $netDebt = [decimal]0
        if (!$NoDebt) {
            if ($p.ContainsKey('pa')) { $netDebt = [decimal]$p.pa[$i]*$Inputs.InitialFunding }
            # OrbiMed does not provide formula lending before its maturity. No redacted revenue draw is assumed.
            # A/B/C/D/I refinance at P5 and use sector working-capital financing after the bridge.
            if ($year -ge 6 -and !$small) { $netDebt = [math]::Max(-$debt, $leverage*$investment) }
        }
        $interest = $debt*$Inputs.Refi
        if ($year -le 3) { $interest += [decimal]1.05 }
        $taxExpense = Get-Tax ($ebit-$interest) $tax $year
        $netIncome = $ebit-$interest-$taxExpense
        $ownerFlow = $netIncome-$investment+$netDebt
        $pv += Get-PresentValue $ownerFlow $Rate $year
        $openingDebt = $debt
        $debt += $netDebt
        $ppe += $capex-$da
        $book += $netIncome-$ownerFlow
        $assets = $cashBase+$nextAR+$nextInv+$nextPrepaid+$ppe+$targetOther+$targetLeaseAsset
        $liabs = $nextPay+$targetLease+$debt
        if ([math]::Abs($assets-$liabs-$book) -gt [decimal]0.000001) { throw "Balance check failed for $Id year $year." }
        if ($ppe -lt 0) { throw "Negative PPE for $Id year $year." }
        $growth = if ($priorRevenue -gt 0) { $revenue/$priorRevenue-1 } else { [decimal]0 }
        $rows.Add([pscustomobject][ordered]@{
            ID=$Id; P=$year; HStarts=$hStarts; CStarts=$cStarts; PStarts=$pStarts
            HPrice=$hPrice; CPrice=$cPrice; PPrice=$pPrice; HAE=$hae; CM=$cm; PN=$pn; Partner=$collaboration
            Revenue=$revenue; Growth=$growth; COGS=$cogs; Research=($cashRd+$attrDevelopment); Field=$field; Admin=$admin
            SBC=$sbc; Da=$da; AttrShare=$attrShare; EBIT=$ebit; Margin=($ebit/$revenue)
            Interest=$interest; CashTax=$taxExpense; NI=$netIncome; Capex=$capex; DwC=$wcChange; OtherInvestment=$capitalDelta
            NetInvestment=$investment; NetDebt=$netDebt; FCFE=$ownerFlow; PV=(Get-PresentValue $ownerFlow $Rate $year)
            Cash=$cashBase; Ar=$nextAR; Inv=$nextInv; Prepaid=$nextPrepaid; WC=$nextWC; PPE=$ppe; LeaseAsset=$targetLeaseAsset; OtherAssets=$targetOther
            OpAssets=$assets; Pay=$nextPay; Lease=$targetLease; OpLiab=($nextPay+$targetLease)
            OpenDebt=$openingDebt; Debt=$debt; OperatingEquity=$book; FederalNol=($tax.Old+$tax.New); FederalCredit=$tax.FederalCredit
        })
        $priorRevenue = $revenue
        $wc = $nextWC
        $lease = $targetLease
        $leaseAsset = $targetLeaseAsset
        $otherCapital = $targetOther
    }
    $growthRate = $Inputs.Growth
    $continuingRevenue = $revenue*(1+$growthRate)
    $terminalEbit = $ebit*(1+$growthRate)
    $terminalNopat = $terminalEbit*(1-[decimal]0.2495)
    $terminalInterest = $debt*$Inputs.Refi
    $terminalNi = ($terminalEbit-$terminalInterest)*(1-[decimal]0.2495)
    $terminalInvestment = $growthRate/$Rate*$terminalNopat
    $terminalBorrow = if ($NoDebt) { [decimal]0 } else { $leverage*$terminalInvestment }
    $terminalFlow = $terminalNi-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalFlow/($Rate-$growthRate)
    $terminalPv = Get-PresentValue $terminalValue $Rate 10
    $scenarioExcess = $excess - ($marketableCash-$observedCashAtDate)*($Inputs.CashBridge-1)
    $raw = ($pv+$terminalPv+$scenarioExcess)/$shares
    [pscustomobject]@{
        Id=$Id; Prob=[decimal]$p.prob; Rows=$rows; Raw=$raw; Equity=[math]::Max([decimal]0,$raw)
        PV=$pv; TVPV=$terminalPv; TermFlow=$terminalFlow; TermIncome=$terminalNi; TermInterest=$terminalInterest; TermRevenue=$continuingRevenue
        TermNopat=$terminalNopat; TermInvest=$terminalInvestment; TermBorrow=$terminalBorrow; R=$Rate; Reinvest=($growthRate/$Rate)
    }
}

$ids = @('A','B','C','D','E','F','G','H','I')
function Get-Weighted([object[]]$Results) {
    $total = [decimal]0
    foreach ($result in $Results) { $total += $result.Prob*$result.Equity }
    $total
}
if ($Assumption) {
    if (!$baseInputs.ContainsKey($Assumption)) { throw "Unknown assumption: $Assumption" }
    $baseInputs[$Assumption] = $Value
}
$results = foreach ($id in $ids) { Get-Outcome $id $baseInputs $baseRate }
$probSum = [decimal]0
foreach ($result in $results) { $probSum += $result.Prob }
if ($probSum -ne 1) { throw 'Probabilities must add to 1.' }
$weighted = Get-Weighted $results
'Rate={0:P4} g={1:P2} shares={2:F6} cash-date={3:F4} excess={4:F4} debt share={5:P5} weighted={6:F5}' -f $baseRate,$baseInputs.Growth,$shares,$observedCashAtDate,$excess,$leverage,$weighted
'Latest invested capital={0:F3} FY25 end invested capital={1:F3} trailing NOPAT/average invested capital={2:P2}' -f $operatingCapital,$fy25Capital,($ttmEbit/(($operatingCapital+$fy25Capital)/2))
if ($Mode -ne 'Screen') {
    $valuations = foreach ($result in $results) {
        $id = $result.Id
        $minus = Get-Outcome $id $baseInputs ($baseRate-[decimal]0.01)
        $plus = Get-Outcome $id $baseInputs ($baseRate+[decimal]0.01)
        $noDebt = Get-Outcome $id $baseInputs $baseRate -NoDebt
        $hold = Get-Outcome $id $baseInputs $baseRate -HoldRatios
        $rows = $result.Rows
        [pscustomobject][ordered]@{
            ID=$id; Prob=$result.Prob; Raw=$result.Raw; Value=$result.Equity
            Minus100=$minus.Equity; Plus100=$plus.Equity; NoDebt=$noDebt.Equity; Frozen=$hold.Equity
            PV=$result.PV; TVPV=$result.TVPV; R=$result.R; Reinvest=$result.Reinvest; TermRevenue=$result.TermRevenue
            TNI=$result.TermIncome; TNOPAT=$result.TermNopat; TI=$result.TermInvest; TB=$result.TermBorrow; TFCFE=$result.TermFlow
            P5=$(if($rows.Count){$rows[4].Revenue})
            P10=$(if($rows.Count){$rows[9].Revenue})
            LastMargin=$(if($rows.Count){$rows[9].Margin})
            LastGrowth=$(if($rows.Count){$rows[9].Growth})
            Fade=$(if($rows.Count){$pathInputs[$id].fade})
        }
    }
    $valuations | Select-Object ID,Prob,Raw,Value,Minus100,Plus100,NoDebt,Frozen,P5,P10,LastMargin,LastGrowth | Format-Table -AutoSize | Out-String -Width 190
    if ($WriteFiles) {
        $valuations | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-values.csv')
        $results | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-schedules.csv')
    }
}
if ($Mode -ne 'Base') {
    $impact = foreach ($key in $testRanges.Keys) {
        $low = $baseInputs.Clone()
        $high = $baseInputs.Clone()
        $low[$key] = $testRanges[$key][0]
        $high[$key] = $testRanges[$key][1]
        $lowResult = Get-Weighted @(foreach ($id in $ids) { Get-Outcome $id $low $baseRate })
        $highResult = Get-Weighted @(foreach ($id in $ids) { Get-Outcome $id $high $baseRate })
        [pscustomobject][ordered]@{ Key=$key; Low=$low[$key]; High=$high[$key]; LowValue=$lowResult; HighValue=$highResult; Spread=[math]::Abs($highResult-$lowResult) }
    }
    $impact = $impact | Sort-Object Spread -Descending
    $impact | Format-Table -AutoSize | Out-String -Width 160
    if ($WriteFiles) { $impact | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-screen.csv') }
}


