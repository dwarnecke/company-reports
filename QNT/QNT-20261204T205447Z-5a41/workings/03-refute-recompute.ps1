param([switch]$Save)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1') # Driver inputs only. No model output or valuation code is used.

$verifiedFy25 = [decimal]30.931
$verifiedNineMonths25 = [decimal]23.908
$verifiedNineMonths26 = [decimal]22.285
$verifiedGuidanceMidpoint = [decimal]32.5
$usdPerPoundH10 = [decimal]1.3103 # Federal Reserve H.10, November 27, 2026.
$ukDeductionAllowance = [math]::Round([decimal]5 * $usdPerPoundH10,1)
$rate = $treasuryYield + $equityPremium
$stamp = [datetime]'2026-09-30'
$fiscalEnd = [datetime]'2026-12-31'
$q4Used = [decimal]($valuationDate - $stamp).Days / [decimal]($fiscalEnd - $stamp).Days
$q4Left = 1 - $q4Used
$fy27Used = [decimal]($valuationDate.AddYears(1) - $fiscalEnd).Days / 365
$cal26q4 = $verifiedGuidanceMidpoint - $verifiedNineMonths26
$previousYearSales = $verifiedNineMonths26 + $q4Used * $cal26q4 + $q4Left * ($verifiedFy25 - $verifiedNineMonths25)
$cashOutQ4 = $q4.CloudCost + $q4.ServicesCost + $q4.Research + $q4.Selling + $q4.Admin + $q4.Capex + $q4.WorkingInvestment + $q4.CashTax + $q4.OtherCashOut
$excessCash = $septemberCash + $q4Used * ($cal26q4 + $q4.TreasuryIncome - $cashOutQ4) - $minimumCash
$lenderShare = $septemberDebt / ($septemberEquity + $septemberDebt - $septemberCash + $minimumCash)
$usRate = ($matureTaxRate - $ukProfitShare * $ukTaxRate) / (1 - $ukProfitShare)
$codes = @('A','B','C','D','E','F')
$revenueDrivers = @{}
$costDrivers = @{}
foreach ($code in $revenues.Keys) {
    $revenueDrivers[$code] = @($revenues[$code].Trim() -split '\r?\n')
    $costDrivers[$code] = @($costs[$code].Trim() -split '\r?\n' | ForEach-Object {
        ,@($_.Split(',') | ForEach-Object { [decimal]$_ })
    })
}

function Blend([decimal]$stub, [decimal]$fiscal) {
    return $q4Left * $stub + $fy27Used * $fiscal
}

function CostsAt([string]$code, [int]$period) {
    $previous = $costDrivers[$code][0]
    foreach ($target in $costDrivers[$code]) {
        if ($target[0] -eq $period) { return ,$target }
        if ($target[0] -gt $period) {
            $span = $target[0] - $previous[0]
            $ret = for ($i = 0; $i -lt $target.Count; $i++) {
                (($target[0] - $period) * $previous[$i] + ($period - $previous[0]) * $target[$i]) / $span
            }
            return ,@($ret)
        }
        $previous = $target
    }
    throw "Missing cost anchors for $code period $period"
}

function CashTax([decimal]$taxable, [ref]$ukPool, [ref]$usPool, [bool]$withAllowance) {
    $uk = $taxable * $ukProfitShare
    $us = $taxable - $uk
    if ($taxable -le 0) {
        $ukPool.Value -= $uk * $taxDeductibleLossShare
        $usPool.Value -= $us * $taxDeductibleLossShare * $usLossPortability
        return [decimal]0.15
    }
    $ukLimit = $uk * $ukTaxLossUseLimit
    if ($withAllowance) { $ukLimit = $uk - [math]::Max([decimal]0,$uk-$ukDeductionAllowance) * (1-$ukTaxLossUseLimit) }
    $ukUsed = [math]::Min($ukPool.Value,$ukLimit)
    $usUsed = [math]::Min($usPool.Value,$us*$usTaxLossUseLimit)
    $ukPool.Value -= $ukUsed
    $usPool.Value -= $usUsed
    return [math]::Max([decimal]0.15, ($uk-$ukUsed)*$ukTaxRate + ($us-$usUsed)*$usRate)
}

function Reconstruct([string]$code, [decimal]$required, [bool]$borrow, [bool]$hold, [int]$stage) {
    $discounter = [decimal]1
    $multiplier = [decimal]1 / (1 + $required)
    if ($code -eq 'E') {
        for ($period = 0; $period -lt $distress.Year; $period++) { $discounter *= $multiplier }
        $proceeds = $distress.Cash + $distress.AssetRealization + $distress.Collections
        $claims = $distress.LicenseClaim + $distress.OtherClaims + $distress.WindDown
        $raw = ($proceeds-$claims) * $discounter / $shareCount
        return [pscustomobject]@{ ID=$code; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Rows=@() }
    }
    $l = [decimal]0
    if ($borrow) { $l = $lenderShare }
    $debtOpen = $septemberDebt
    $remainingLease = $septemberOperatingLeaseReceivable
    $priorCash = $minimumCash
    $priorWC = $septemberReceivables+$septemberInventory+$septemberPrepaid+$remainingLease+$q4Used*$q4.WorkingInvestment-$septemberTradePayables-$septemberOtherAccruals
    $productionAssets = $septemberProductiveAssets + $q4Used*($q4.Capex-$q4.Da)
    $legacyAssets = $legacyOperatingAssets
    $startingEquity = $priorCash+$priorWC+$productionAssets+$legacyAssets-$legacyOperatingLiabilities-$debtOpen
    $bookEquity = $startingEquity
    $ukPool = $ukOpeningLosses
    $usPool = $openingEligibleHistoricalLosses
    $prevSales = $verifiedGuidanceMidpoint
    if ($stage -ge 1) { $prevSales = $previousYearSales }
    $pv = [decimal]0
    $totalCashNeed = [decimal]0
    $peakCashNeed = [decimal]0
    $lines = [Collections.Generic.List[object]]::new()
    $fixed = $null

    $period = 0
    foreach ($driverLine in $revenueDrivers[$code]) {
        $period++
        $unit, $listPrice, $paid, $listYield, $services = $driverLine.Split(',') | ForEach-Object { [decimal]$_ }
        $c = CostsAt $code $period
        $hardware = $unit * $listPrice
        $online = $paid * $listYield
        if ($code -eq 'A') {
            $phase = [math]::Max([decimal]0,[math]::Min([decimal]1,([decimal]$period-3)/7))
            $hardware -= $hardware * $phase * (40 - $evidenceRevisions.SystemPrice) / 40
            $online -= $online * $phase * ([decimal]2.60 - $evidenceRevisions.CloudPrice) / [decimal]2.60
        }
        $hc = $unit * $listPrice * $c[1]
        $cc = $paid * $listYield * $c[2]
        $sc = $services * $c[3]
        $research,$selling,$admin,$comp,$capex,$da,$other = $c[4..10]
        if ($period -eq 1) {
            $hardware = Blend $q4.Hardware $hardware
            $online = Blend $q4.Cloud $online
            $services = Blend $q4.Services $services
            $hc = Blend $q4.HardwareCost $hc
            $cc = Blend $q4.CloudCost $cc
            $sc = Blend $q4.ServicesCost $sc
            $research = Blend $q4.Research $research
            $selling = Blend $q4.Selling $selling
            $admin = Blend $q4.Admin $admin
            $comp = Blend $q4.Sbc $comp
            $capex = Blend $q4.Capex $capex
            $da = Blend $q4.Da $da
            $other = Blend $q4.OtherCashOut $other
        }
        $sales = $hardware + $online + $services
        if ($period -le 2) { $remainingLease -= [decimal]5.773 }
        $receivables = $sales * 44 / 365
        $inventory = $hc * 105 / 365 + $capex * [decimal]0.09
        $prepaid = 6 + $sales * [decimal]0.025 + $capex * [decimal]0.11
        $payables = ($hc+$cc+$sc+$capex) * 42 / 365
        $accruals = ($research+$selling+$admin)*31/365+$hardware*[decimal]0.09+$online*[decimal]0.055+$services*[decimal]0.045
        if ($period -eq 1) { $accruals += 8 }
        $endCash = [math]::Max($minimumCash,$sales*$scaledCashRatio)
        if ($hold -and $period -gt $preFadeYear[$code]) {
            $factor = $sales / $fixed.Revenue
            $hc,$cc,$sc,$research,$selling,$admin,$comp,$capex,$da,$receivables,$inventory,$prepaid,$payables,$accruals,$endCash = @(
                'HardwareCost','CloudCost','ServiceCost','RD','SalesCost','Admin','SBC','Capex','DA','AR','Inventory','Prepaid','AP','Accruals','Reserve' | ForEach-Object { $fixed.$_ * $factor }
            )
        }
        $endWC = $receivables+$inventory+$prepaid+$remainingLease-$payables-$accruals
        $deltaWC = ($endWC+$endCash) - ($priorWC+$priorCash)
        $investment = $capex + $deltaWC + $other - $da
        $draw = [math]::Max(-$debtOpen, $l * $investment)
        $ebit = $sales - ($hc+$cc+$sc+$research+$selling+$admin+$comp+$da)
        $interest = $debtOpen * $debtRate
        $subscription = [decimal]0
        if ($period -le $grants[$code].Count) { $subscription = [decimal]$grants[$code][$period-1] }
        $pretax = $ebit - $interest
        $equityFunding = $subscription
        if ($stage -eq 0) { $pretax += $subscription; $equityFunding = [decimal]0 }
        $tax = CashTax $pretax ([ref]$ukPool) ([ref]$usPool) ($stage -ge 2)
        $income = $pretax - $tax
        $ownerCash = $income + $da - $capex - $deltaWC - $other + $draw
        $cashToExistingShareTable = $ownerCash + $equityFunding

        $cashExpense = [decimal]0
        if ($period -eq 1) { $cashExpense = $q4.OtherCashOut * $q4Left }
        if ($code -in 'D','F' -and $period -in 2,3,4) { $cashExpense = $other / 2 }
        $charge = [decimal]0
        if ($impairments[$code].ContainsKey($period)) { $charge = [decimal]$impairments[$code][$period] }
        $legacyAssets -= $charge
        $productionAssets += $capex-$da+$other-$cashExpense
        $debtClose = $debtOpen+$draw
        $bookEquity += $income + $equityFunding - $cashToExistingShareTable - $cashExpense - $charge
        $assets = $endCash+$receivables+$inventory+$prepaid+$remainingLease+$productionAssets+$legacyAssets
        $liabilities = $payables+$accruals+$legacyOperatingLiabilities
        $check = $assets - ($liabilities+$debtClose+$bookEquity)
        if ([math]::Abs($check) -gt [decimal]0.000000001 -or $productionAssets -lt 0 -or $debtClose -lt 0) {
            throw "Invalid operating balance sheet for $code P$period"
        }
        $discounter *= $multiplier
        $pv += $discounter * $cashToExistingShareTable
        $totalCashNeed -= $cashToExistingShareTable
        $peakCashNeed = [math]::Max($peakCashNeed,$totalCashNeed)
        $line = [pscustomobject]@{
            ID=$code; P=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd'); Hardware=$hardware; Cloud=$online; Service=$services
            Revenue=$sales; Growth=$sales/$prevSales-1; HardwareCost=$hc; CloudCost=$cc; ServiceCost=$sc; RD=$research; SalesCost=$selling; Admin=$admin
            SBC=$comp; DA=$da; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; NI=$income; Capex=$capex; DeltaWC=$deltaWC; Other=$other
            Investment=$investment; NetBorrowing=$draw; OwnerCash=$ownerCash; EquityFunding=$equityFunding; ValueCash=$cashToExistingShareTable
            AR=$receivables; Inventory=$inventory; Prepaid=$prepaid; AP=$payables; Accruals=$accruals; Reserve=$endCash; LeaseAR=$remainingLease
            Productive=$productionAssets; LegacyAssets=$legacyAssets; OpAssets=$assets; OpLiabilities=$liabilities; Debt=$debtClose; Equity=$bookEquity
            Check=$check; UKPool=$ukPool; USPool=$usPool; DF=$discounter
        }
        $lines.Add($line)
        if ($period -eq $preFadeYear[$code]) { $fixed = $line }
        $prevSales = $sales
        $priorWC = $endWC
        $priorCash = $endCash
        $debtOpen = $debtClose
    }

    $final = $lines[$lines.Count-1]
    $terminalSales = $final.Revenue * (1 + $growth)
    $terminalEBIT = $final.EBIT * (1 + $growth)
    $terminalNOPAT = $terminalEBIT * (1 - $matureTaxRate)
    $terminalInvest = $growth / $required * $terminalNOPAT
    $terminalPretax = $terminalEBIT - $debtOpen * $debtRate
    $terminalNI = $terminalPretax * (1 - $matureTaxRate)
    $terminalDebt = $l * $terminalInvest
    $terminalCash = $terminalNI - $terminalInvest + $terminalDebt
    $coreTerminalPV = $discounter * $terminalCash / ($required - $growth)
    $finiteShield = [decimal]0
    $shieldYears = 0
    if ($stage -ge 3) {
        $futurePretax = $terminalPretax
        while ($ukPool + $usPool -gt [decimal]0.000001 -and $futurePretax -gt 0) {
            $shieldYears++
            if ($shieldYears -gt 120) { throw "Unresolved forecast tax pools for $code" }
            $discounter *= $multiplier
            $actualTax = CashTax $futurePretax ([ref]$ukPool) ([ref]$usPool) $true
            $finiteShield += ($futurePretax * $matureTaxRate - $actualTax) * $discounter
            $futurePretax *= 1+$growth
        }
    }
    $raw = ($excessCash+$pv+$coreTerminalPV+$finiteShield)/$shareCount
    return [pscustomobject]@{
        ID=$code; Raw=$raw; Value=[math]::Max([decimal]0,$raw); PV=$pv; TerminalPV=$coreTerminalPV; Excess=$excessCash
        ShieldPV=$finiteShield; ShieldYears=$shieldYears; TerminalRevenue=$terminalSales; TerminalEBIT=$terminalEBIT; NOPAT=$terminalNOPAT
        R=$required; TerminalInvest=$terminalInvest; TerminalNI=$terminalNI; TerminalDebt=$terminalDebt; TerminalCash=$terminalCash
        PeakCashNeed=$peakCashNeed; Rows=$lines
    }
}

$factorTest = [decimal]1
for ($i=0; $i -lt 2; $i++) { $factorTest *= [decimal]1/[decimal]1.10 }
if ([math]::Abs(121*$factorTest-100) -gt [decimal]0.000000001) { throw 'PV of 121 at 10% for two years is not 100' }
$scenario = @{}
$changes = [Collections.Generic.List[object]]::new()
$allRows = [Collections.Generic.List[object]]::new()
$result = foreach ($code in $codes) {
    $original = Reconstruct $code $rate $true $false 0
    $stage1 = Reconstruct $code $rate $true $false 1
    $stage2 = Reconstruct $code $rate $true $false 2
    $final = Reconstruct $code $rate $true $false 3
    $scenario[$code] = $final
    $old = $original
    $stage = 0
    foreach ($change in @($stage1,$stage2,$final)) {
        $stage++
        $changes.Add([pscustomobject]@{ Stage=$stage; ID=$code; Before=$old.Value; After=$change.Value; WeightedEffect=$probabilities[$code]*($change.Value-$old.Value) })
        $old = $change
    }
    foreach ($row in $final.Rows) { $allRows.Add($row) }
    [pscustomobject]@{
        ID=$code; Name=$names[$code]; Probability=$probabilities[$code]; Baseline=$original.Value; Fair=$final.Value; Raw=$final.Raw
        Minus100=(Reconstruct $code ($rate-[decimal]0.01) $true $false 3).Value
        Plus100=(Reconstruct $code ($rate+[decimal]0.01) $true $false 3).Value
        NoNewBorrowing=(Reconstruct $code $rate $false $false 3).Value
        Hold=(Reconstruct $code $rate $true $true 3).Value
        BaselineHold=(Reconstruct $code $rate $true $true 0).Value
        PV=$final.PV; TerminalPV=$final.TerminalPV; ShieldPV=$final.ShieldPV; ShieldYears=$final.ShieldYears
        NOPAT=$final.NOPAT; R=$final.R; TerminalInvest=$final.TerminalInvest; TerminalNI=$final.TerminalNI; TerminalDebt=$final.TerminalDebt
        TerminalCash=$final.TerminalCash; TerminalRevenue=$final.TerminalRevenue; TerminalEBIT=$final.TerminalEBIT; PeakCashNeed=$final.PeakCashNeed
    }
}
$prob = [decimal]0
$baseWeighted = [decimal]0
$fairWeighted = [decimal]0
$printedWeighted = [decimal]0
foreach ($row in $result) {
    $prob += $row.Probability
    $baseWeighted += $row.Probability * $row.Baseline
    $fairWeighted += $row.Probability * $row.Fair
    $printedWeighted += $row.Probability * [math]::Round($row.Fair,2)
}
if ($prob -ne 1) { throw 'Probability check' }
if ([math]::Round($fairWeighted,2) -ne [math]::Round($printedWeighted,2)) { throw 'Printed precision changes weighted value' }
$result | Format-Table ID,Probability,Baseline,Fair,Raw,Minus100,Plus100,NoNewBorrowing,Hold -AutoSize
"r $rate; L $lenderShare; excess $excessCash; matching prior revenue $previousYearSales; probability $prob; base $baseWeighted; final $fairWeighted; printed weighted $printedWeighted"
foreach ($group in ($changes | Group-Object Stage)) {
    $delta = [decimal]0
    foreach ($entry in $group.Group) { $delta += $entry.WeightedEffect }
    "Stage $($group.Name) effect $delta"
}
if ($Save) {
    $result | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $changes | Export-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation
    $allRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
}
