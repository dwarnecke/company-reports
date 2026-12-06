# CompareModel runs the old implementation only after all independent calculations.
param([switch]$Detail, [switch]$CompareModel)
$ErrorActionPreference = 'Stop'
# The published assumptions tables are driver inputs. The annual schedules and
# the original valuation script are never used by this independent recomputation.
$driverPath = Join-Path (Split-Path $PSScriptRoot -Parent) '03-model.md'
$scenarioIds = @('A','B','C','D')
$probabilities = @{ A = [decimal]'.30'; B = [decimal]'.50'; C = [decimal]'.15'; D = [decimal]'.04'; E = [decimal]'.01' }
$terminalGrowth = @{ A = [decimal]'.030'; B = [decimal]'.025'; C = [decimal]'.020'; D = [decimal]'.0225' }
$newCapitalReturn = @{ A = [decimal]'.155'; B = [decimal]'.125'; D = [decimal]'.115' }
$treasuryPar = [decimal]'.0493'
$erp = [decimal]'.0441'
$terminalTax = [decimal]'.215'
$openingTax = [decimal]'.21'
$shares = [decimal]'406.316147'
$grossMargin = [decimal[]]@('0.795','0.570','0.715','0.625','0.40')
$latestSpecies = [decimal[]]@(2889,713,1903,1535,81)
$q4Allocation = [decimal[]]@(840,230,555,496,28)
$guidanceMidRevenue = [decimal]9270
$guidanceAdjustedCostPercent = [decimal]'.29'
$adjustedCostYtd = [decimal]2001
$openingCashYtd = [decimal]1333
$openingInvestments = [decimal]200
$cashFloor = [decimal]'.03'
$cashReserve = [decimal]102
$leaseDebt = [decimal]6
$netDebtNotes = [decimal]9049
$equitySeptember = [decimal]3303
$debtCap = [decimal]'3.5'
$dividend = [decimal]'.53'
$preValuationBuyback = [decimal]180
$q4DandA = [decimal]121
$q4Capex = [decimal]161
$q4OtherInvestment = [decimal]20
$q4Wc = [decimal]-120
$q4Amort = [decimal]30
$q4SpecialOp = [decimal]12
$q4EffectiveCoupon = [decimal]'.0275'
$lossAssetUse = [decimal]10
$settlement = [decimal]295
$fadeStart = 5
$forecastYears = 10
$recentPrice = [decimal]'.01'
$caseNames = @('US Pet','US Livestock','Intl Pet','Intl Livestock','Other')
$fundingYear = 3
# Independent primary-source bridges below. Positive values denote a cash use
# in the working-capital rows.
$filed = @{
    Annual = @{ Revenue = [decimal]9467; COGS = [decimal]2666; SGA = [decimal]2378; RD = [decimal]698
        Amort = [decimal]128; Restructure = [decimal]51; Interest = [decimal]222; Other = [decimal]-36
        DandA = [decimal]487; Capex = [decimal]621; SBC = [decimal]83; Acq = [decimal]24
        TradeWC = [decimal](236 + 199 - 46); BroadWC = [decimal](236 + 199 + 165 - 46 - 85) }
    OriginalNine = @{ Interest = [decimal]165; Other = [decimal]-27; RD = [decimal]499
        DandA = [decimal]366; Capex = [decimal]460; SBC = [decimal]61; Acq = [decimal]10
        TradeWC = [decimal](184 + 212 + 30); BroadWC = [decimal](184 + 212 + 30 + 175 + 3) }
    CurrentNine = @{ Revenue = [decimal]7121; COGS = [decimal]2012; SGA = [decimal]1762; RD = [decimal]527
        Amort = [decimal]93; Restructure = [decimal]142; Pretax = [decimal]2353
        NI = [decimal]1883; CFO = [decimal]1880; DandA = [decimal]357; Capex = [decimal]334
        SBC = [decimal]78; Acq = [decimal]155; TradeWC = [decimal](291 + 143 + 28)
        BroadWC = [decimal](291 + 143 + 28 + 174 + 23) }
    AlignedQuarter = @{ Revenue = [decimal]2259; Pretax = [decimal]674; NI = [decimal]534 }
    AlignedAnnualCfo = [decimal]2900; AlignedNineCfo = [decimal]2056
}
$recoveryAssetInputs = [decimal[]]@(1692,2536,532,398,1500)
$recoveryRateInputs = [decimal[]]@('.85','.55','.30','.35','1.00')
$fixedAssetRecoveryRate = [decimal]'.60'
$processCostRate = [decimal]'.07'
$debtFace = [decimal]9150
$liabilities = [decimal]11785
$deferredLiability = [decimal]104
$extraRecoveryClaims = [decimal]200

function Add-Decimal ([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($v in $Values) { $sum += $v }
    $sum
}
function Check-Near ([decimal]$Actual,[decimal]$Expected,[string]$Label) {
    if ([Math]::Abs($Actual - $Expected) -gt [decimal]'.0000001') {
        throw ('{0}: {1} <> {2}' -f $Label,$Actual,$Expected)
    }
}
function Percent-Sequence ([string]$Text) {
    foreach ($value in ($Text -replace '\s', '').Split('/')) {
        ([decimal]$value / [decimal]100)
    }
}
function Driver-At ([decimal[]]$Series,[int]$Year) {
    if ($Year -le $fadeStart) { return $Series[$Year-1] }
    $k = [decimal]($Year-$fadeStart) / [decimal]($forecastYears-$fadeStart)
    (1-$k)*$Series[$fadeStart-1] + $k*$Series[$fadeStart]
}
function Dec-Format ([decimal[]]$Values) {
    ($Values | ForEach-Object { $_.ToString('F9',[Globalization.CultureInfo]::InvariantCulture) }) -join '|'
}

$smallFactor = [decimal]1
foreach ($year in 1..2) { $smallFactor *= [decimal]'1.10' }
Check-Near ([decimal]121/$smallFactor) 100 '100 known decimal check'
$baseRate = $treasuryPar + $erp
Check-Near (Add-Decimal @($probabilities.Values)) 1 'Weigh probabilities'
$reportedQuarter = $filed.AlignedQuarter
$reportedNine = $filed.CurrentNine
$trailing = [ordered]@{
    Revenue = $reportedNine.Revenue + $reportedQuarter.Revenue
    EBIT = ($reportedNine.Revenue-$reportedNine.COGS-$reportedNine.SGA-$reportedNine.RD-
        $reportedNine.Amort-$reportedNine.Restructure)+$reportedQuarter.Pretax+
        ($filed.Annual.Interest-$filed.OriginalNine.Interest)+($filed.Annual.Other-$filed.OriginalNine.Other)
    Pretax = $reportedNine.Pretax + $reportedQuarter.Pretax
    NetIncome = $reportedNine.NI + $reportedQuarter.NI
    CFO = $reportedNine.CFO + $filed.AlignedAnnualCfo - $filed.AlignedNineCfo
}
foreach ($metric in 'DandA','Capex','SBC','Acq','TradeWC','BroadWC','RD') {
    $trailing[$metric] = $reportedNine[$metric] + $filed.Annual[$metric] - $filed.OriginalNine[$metric]
}
foreach ($line in $trailing.GetEnumerator()) { "Baseline|$($line.Key)|$($line.Value)" }

$raw = (Get-Content -LiteralPath $driverPath -Raw -Encoding UTF8).Replace([string][char]0x2212,'-')
$assumptions = $raw.Substring($raw.IndexOf('### Revenue drivers'))
$configuration = @{}
foreach ($caseId in @('All') + $scenarioIds) {
    $configuration[$caseId] = @{}
}
foreach ($line in ($assumptions -split '\r?\n')) {
    if ($line -notmatch '^\| (All|[A-D]) \|') { continue }
    $cols = ($line.Trim().Trim('|')).Split('|').Trim()
    $caseId, $name = $cols[0], $cols[1]
    if ($name -in $caseNames) {
        $configuration[$caseId][$name] = [decimal[]]@(
            foreach ($cell in $cols[2..7]) { Add-Decimal (Percent-Sequence $cell) }
        )
        continue
    }
    $values = @([regex]::Matches($cols[2], '\*\*([^*]+)\*\*') | ForEach-Object {
        ,([decimal[]]@(Percent-Sequence $_.Groups[1].Value))
    })
    if ($name -like '*gross adjustments') { $keys = @('USExtra','IntlExtra','Shared') }
    elseif ($name -like 'SG&A*') { $keys = @('SGA','RD','OtherExpense') }
    elseif ($name -like 'Capex*') { $keys = @('Capex','DA','WC','OtherInvestment') }
    elseif ($name -eq 'Effective debt rate') { $keys = @('Interest') }
    elseif ($name -like 'Intangible amortization*') { $keys = @('Intangible','SBC') }
    else { continue }
    for ($i = 0; $i -lt $keys.Count; $i++) { $configuration[$caseId][$keys[$i]] = $values[$i] }
}

$quarterSales = $guidanceMidRevenue-$reportedNine.Revenue
Check-Near (Add-Decimal $q4Allocation) $quarterSales 'Q4 guided revenue'
$quarterGross = $quarterSales - ($guidanceMidRevenue*$guidanceAdjustedCostPercent-$adjustedCostYtd)
$quarterSga = [decimal]2355-[decimal]1742+[decimal]4
$quarterRd = [decimal]710-[decimal]526
$quarterEbit = $quarterGross-$quarterSga-$quarterRd-$q4Amort-$q4SpecialOp
$initialDebt = $netDebtNotes+$leaseDebt
$quarterNI = ($quarterEbit-$initialDebt*$q4EffectiveCoupon/4)*(1-$openingTax)
$quarterInvestment = $q4Wc+$q4OtherInvestment+$q4Capex-$q4DandA
$openingAnnualSales = $guidanceMidRevenue + ($reportedQuarter.Revenue-$quarterSales)/3
$initialCashTotal = $openingCashYtd+$openingInvestments+($quarterNI-$quarterInvestment)*2/3-
    $preValuationBuyback-$shares*$dividend
$initialCash = $openingAnnualSales*$cashFloor+$cashReserve
$excess = $initialCashTotal-$initialCash
$latestMinimum = $trailing.Revenue*$cashFloor+$cashReserve
$balanceSheetDebtShare = $initialDebt/($equitySeptember+$initialDebt-$openingCashYtd-$openingInvestments+$latestMinimum)
$initialWc = [decimal](1692+2536+532-419-899-300-113+1)+$q4Wc*2/3
$initialFixed = [decimal]3782+($q4Capex-($q4DandA-$q4Amort))*2/3
$initialOther = [decimal](269+2888+850+608+398-201-104-188-295-217+5)+($q4OtherInvestment-$q4Amort)*2/3
$initialEquity = $equitySeptember + $quarterNI*2/3 - $preValuationBuyback - $shares*$dividend - $excess
Check-Near ($initialEquity+$initialDebt) ($initialWc+$initialFixed+$initialOther+$initialCash) 'opening balance'
"Constants|$(Dec-Format @($baseRate,$balanceSheetDebtShare,$excess,$initialCashTotal,$quarterSales,$quarterEbit,$quarterNI,$openingAnnualSales))"

function Build-Operations ([string]$CaseId, [bool]$OldMix, [bool]$Freeze) {
    $inputs = $configuration[$CaseId]
    $december = [decimal[]]@($q4Allocation | ForEach-Object { $_/3 })
    $current = [decimal[]]@(for ($i=0; $i -lt 5; $i++) { $latestSpecies[$i]+$q4Allocation[$i] })
    $preserved = $null
    foreach ($t in 1..$forecastYears) {
        $groupMargins = [decimal[]]@(for ($i=0; $i -lt 5; $i++) {
            $shift = Driver-At $inputs.Shared $t
            if ($i -eq 0) { $shift += Driver-At $inputs.USExtra $t }
            if ($i -eq 2) { $shift += Driver-At $inputs.IntlExtra $t }
            $grossMargin[$i]+$shift
        })
        $annualized = [decimal[]]@(for ($i=0; $i -lt 5; $i++) {
            $current[$i]*(1+(Driver-At $inputs[$caseNames[$i]] $t))
        })
        $growthBudget = [ordered]@{
            SGA = (Driver-At $inputs.SGA $t); RD = (Driver-At $inputs.RD $t)
            Amort = (Driver-At $configuration.All.Intangible $t); Other = (Driver-At $inputs.OtherExpense $t)
        }
        $decemberBudget = @{ SGA = $quarterSga; RD = $quarterRd; Amort = $q4Amort; Other = $q4SpecialOp }
        $current = $annualized
        $flowSales = Add-Decimal $current
        $quarterWeight = [decimal]0
        if ($t -eq 1) {
            $current = [decimal[]]@(for ($i=0; $i -lt 5; $i++) { $annualized[$i]*11/12+$december[$i] })
            $flowSales = Add-Decimal $annualized
            $flowSales *= [decimal]11/12
            $quarterWeight = [decimal]1/3
        }
        $sales = Add-Decimal $current
        $gross = Add-Decimal @(for ($i=0; $i -lt 5; $i++) {
            if ($t -eq 1 -and !$OldMix) { $annualized[$i]*11/12*$groupMargins[$i] }
            else { $current[$i]*$groupMargins[$i] }
        })
        if ($t -eq 1 -and $OldMix) { $gross *= $flowSales/$sales }
        $gross += $quarterGross*$quarterWeight
        $ebit = $gross - (Add-Decimal @(foreach ($cost in $growthBudget.Keys) {
            $flowSales*$growthBudget[$cost]+$quarterWeight*$decemberBudget[$cost]
        }))
        $operatingMargin = $ebit/$sales
        $fixedRatios = [decimal[]]@((Driver-At $inputs.Capex $t),(Driver-At $inputs.DA $t),(Driver-At $inputs.WC $t))
        if ($t -eq $fadeStart) {
            $preserved = @{ Ebit = $operatingMargin; Ratios = $fixedRatios }
        }
        if ($Freeze -and $t -gt $fadeStart) {
            $fixedRatios = $preserved.Ratios
            $ebit = $sales*$preserved.Ebit
        }
        [pscustomobject]@{
            Year = $t; Sales = $sales; Gross = $gross; EBIT = $ebit; GroupSales = $current
            QuarterWeight = $quarterWeight; FlowSales = $flowSales; Ratios = $fixedRatios
            Amort = $flowSales*$growthBudget.Amort+$quarterWeight*$q4Amort
        }
    }
}

function Compute-Value ([string]$CaseId,[decimal]$Discount,[bool]$OldMix,[bool]$Freeze,[bool]$NoBorrow) {
    $inputs = $configuration[$CaseId]
    $growthForever = $terminalGrowth[$CaseId]
    $hurdle = $Discount
    if ($newCapitalReturn.ContainsKey($CaseId)) { $hurdle = $newCapitalReturn[$CaseId] }
    $requiredReturnForOperations = $baseRate
    if ($newCapitalReturn.ContainsKey($CaseId)) { $requiredReturnForOperations = $newCapitalReturn[$CaseId] }
    $ops = @(Build-Operations $CaseId $OldMix $Freeze)
    $operatingBase = $ops[-1]
    if ($Freeze) { $operatingBase = @(Build-Operations $CaseId $OldMix $false)[-1] }
    $expectedProductiveInvestmentRate = ($growthForever/$requiredReturnForOperations)*
        ($operatingBase.EBIT/$operatingBase.Sales)*(1-$terminalTax)
    $toolingAndReceivableRate = $operatingBase.Ratios[0]-$operatingBase.Ratios[1]+
        ($operatingBase.Ratios[2]+$cashFloor)*$growthForever/(1+$growthForever)
    $otherSeries = [decimal[]]($inputs.OtherInvestment.Clone())
    $otherSeries[-1] = $expectedProductiveInvestmentRate-$toolingAndReceivableRate

    $lambda = $balanceSheetDebtShare
    if ($NoBorrow) { $lambda = [decimal]0 }
    $previousCapital = $initialDebt + $initialEquity
    $availableCash = $initialCash
    $working = $initialWc
    $netPlant = $initialFixed
    $otherAssets = $initialOther
    $owed = $initialDebt
    $equity = $initialEquity
    $multiple = [decimal]1
    $npv = [decimal]0
    $peakLeverage = [decimal]0
    $maxDiscrepancy = [decimal]0
    $firstYear = $null
    $years = [Collections.Generic.List[object]]::new()
    foreach ($operation in $ops) {
        $t = $operation.Year
        $sales = $operation.Sales
        $oldNetWC = $working + $availableCash
        $working = $operation.Ratios[2]*$sales
        $availableCash = $cashFloor*$sales+$cashReserve
        $capex = $operation.Ratios[0]*$operation.FlowSales + $q4Capex*$operation.QuarterWeight
        $da = $operation.Ratios[1]*$operation.FlowSales + $q4DandA*$operation.QuarterWeight
        $other = (Driver-At $otherSeries $t)*$operation.FlowSales + $q4OtherInvestment*$operation.QuarterWeight
        if ($t -le 3) { $other -= $lossAssetUse }
        if ($t -eq $fundingYear) { $other += $settlement }
        $netPlant += $capex - $da + $operation.Amort
        $otherAssets += $other - $operation.Amort
        $capital = $netPlant + $otherAssets + $working + $availableCash
        $cashInvestment = $capex-$da+($working+$availableCash-$oldNetWC)+$other
        Check-Near ($capital-$previousCapital) $cashInvestment "$CaseId investment to balance in year $t"
        $interest = $owed*(Driver-At $inputs.Interest $t)
        $taxable = $operation.EBIT - $interest
        $currentTax = $openingTax+($terminalTax-$openingTax)*[decimal]([Math]::Min($t-1,4))/4
        $netProfit = $taxable-[Math]::Max([decimal]0,$taxable)*$currentTax
        $lend = [Math]::Min($lambda*$cashInvestment,
            [Math]::Max([decimal]0,$debtCap*($operation.EBIT+$da)+$availableCash-$cashReserve-$owed))
        $owed += $lend
        $ownerFlow = $netProfit + $da - $capex - ($working+$availableCash-$oldNetWC) - $other + $lend
        $equity += $netProfit - $ownerFlow
        Check-Near $capital ($owed+$equity) "$CaseId balance sheet in year $t"
        $maxDiscrepancy = [Math]::Max($maxDiscrepancy,[Math]::Abs($capital-$owed-$equity))
        $peakLeverage = [Math]::Max($peakLeverage,($owed-$availableCash+$cashReserve)/($operation.EBIT+$da))
        $multiple *= 1+$Discount
        $npv += $ownerFlow/$multiple
        $years.Add([pscustomobject]@{
            Period = $t; Sales = $sales; Gross = $operation.Gross; EBIT = $operation.EBIT
            Interest = $interest; Tax = $taxable-$netProfit; NI = $netProfit; DandA = $da
            Capex = $capex; ChangeWC = $working+$availableCash-$oldNetWC; Other = $other
            Borrow = $lend; Owner = $ownerFlow; PresentValue = $ownerFlow/$multiple; Cash = $availableCash
            WC = $working; Plant = $netPlant; NetOther = $otherAssets; Capital = $capital
            Debt = $owed; Equity = $equity
        })
        if ($t -eq 1) {
            $firstYear = [decimal[]]@($sales,$operation.Gross,$operation.EBIT,$netProfit,$ownerFlow,$lend,$capex,$da)
        }
        $previousCapital = $capital
    }

    $last = $ops[-1]
    $prior = $ops[-2]
    $nominalSales = $last.Sales*(1+$growthForever)
    $operatingIncome = $last.EBIT*(1+$growthForever)
    $nopat = $operatingIncome*(1-$terminalTax)
    $terminalInvestment = $growthForever*$nopat/$hurdle
    $initialTerminalDebt = $owed
    $profit = ($operatingIncome - $initialTerminalDebt*$inputs.Interest[-1])*(1-$terminalTax)
    $terminalBorrow = $lambda*$terminalInvestment
    $terminalFlow = $profit-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalFlow/($Discount-$growthForever)
    $pvTerminal = $terminalValue/$multiple
    if (!$Freeze -and $Discount -eq $baseRate) {
        $explicitRatiosProjection = $nominalSales*($last.Ratios[0]-$last.Ratios[1]+$otherSeries[-1])+
            ($last.Ratios[2]+$cashFloor)*($nominalSales-$last.Sales)
        Check-Near $terminalInvestment $explicitRatiosProjection "$CaseId terminal operating ratio reconciliation"
    }
    $rawValue = ($npv+$pvTerminal+$excess)/$shares
    [pscustomobject]@{
        Raw = $rawValue; Price = [Math]::Max([decimal]0,$rawValue); First = $firstYear; Years = $years
        Terminal = [decimal[]]@($nominalSales,$operatingIncome,$nopat,$profit,$terminalInvestment,$terminalBorrow,
            $terminalFlow,$terminalValue,$pvTerminal,$npv)
        Peak = $peakLeverage; BalanceError = $maxDiscrepancy
        Margin = $last.EBIT/$last.Sales; IncrementalMargin = ($last.EBIT-$prior.EBIT)/($last.Sales-$prior.Sales)
        LastGrowth = $last.Sales/$prior.Sales-1
        LastDebtGrowth = $terminalBorrow/$initialTerminalDebt
        EquilibriumGrossLeverage = $lambda*$nopat/$hurdle/($operatingIncome+$nominalSales*$last.Ratios[1])
    }
}

$grossRecovery = $initialCashTotal-$cashReserve+$initialFixed*$fixedAssetRecoveryRate
for ($i=0; $i -lt $recoveryAssetInputs.Count; $i++) { $grossRecovery += $recoveryAssetInputs[$i]*$recoveryRateInputs[$i] }
$liabilityRecovery = $debtFace+$leaseDebt+$liabilities-$initialDebt-$deferredLiability+
    $extraRecoveryClaims+$processCostRate*$grossRecovery
$recoveryFactor = [decimal]1
foreach ($y in 1..$fundingYear) { $recoveryFactor *= 1+$baseRate }
$rawRecovery = ($grossRecovery-$liabilityRecovery)/$recoveryFactor/$shares
$floorRecovery = [Math]::Max([decimal]0,$rawRecovery)
"Recovery|$(Dec-Format @($grossRecovery,$liabilityRecovery,$rawRecovery,$floorRecovery))"

$oldWeighted = $floorRecovery*$probabilities.E
$newWeighted = $oldWeighted
$reproduced = @{}
foreach ($id in $scenarioIds) {
    $prior = Compute-Value $id $baseRate $true $false $false
    $corrected = Compute-Value $id $baseRate $false $false $false
    $lower = Compute-Value $id ($baseRate-$recentPrice) $false $false $false
    $higher = Compute-Value $id ($baseRate+$recentPrice) $false $false $false
    $unlevered = Compute-Value $id $baseRate $false $false $true
    $frozen = Compute-Value $id $baseRate $false $true $false
    $oldWeighted += $prior.Price*$probabilities[$id]
    $newWeighted += $corrected.Price*$probabilities[$id]
    $reproduced[$id] = $prior
    "Case|$id|$(Dec-Format @($prior.Price,$corrected.Price,($corrected.Price-$prior.Price),$lower.Price,$higher.Price,$unlevered.Price,$frozen.Price))"
    "Timing|$id|$(Dec-Format $prior.First)|$(Dec-Format $corrected.First)"
    "Terminal|$id|$(Dec-Format $corrected.Terminal)"
    "Diagnostics|$id|$(Dec-Format @($corrected.Margin,$corrected.IncrementalMargin,$corrected.LastGrowth,$corrected.Peak,$corrected.BalanceError,$corrected.LastDebtGrowth,$corrected.EquilibriumGrossLeverage,$frozen.Margin))"
    if ($Detail) {
        $corrected.Years | ConvertTo-Csv -NoTypeInformation | ForEach-Object { "Year|$id|$_" }
    }
}
"Weighted|$(Dec-Format @($oldWeighted,$newWeighted,($newWeighted-$oldWeighted)))"

if ($CompareModel) {
    $columns = [ordered]@{
        Sales=5; Gross=7; EBIT=13; Interest=15; Tax=16; NI=17; DandA=18; Capex=19
        ChangeWC=20; Other=21; Borrow=22; Owner=23; PresentValue=24; Cash=25; WC=26
        Plant=27; NetOther=28; Capital=29; Debt=30; Equity=31
    }
    $rowCount = 0
    foreach ($line in (& (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Compact)) {
        if (!$line.StartsWith('P,')) { continue }
        $parts = $line.Split(',')
        $audit = $reproduced[$parts[1]].Years[[int]$parts[2]-1]
        foreach ($field in $columns.GetEnumerator()) {
            $sourceValue = [decimal]$parts[3+$field.Value]
            if ([Math]::Abs($audit.($field.Key)-$sourceValue) -gt [decimal]'.000501') {
                throw "Original output differs at $($parts[1]) period $($parts[2]) $($field.Key)."
            }
        }
        $rowCount++
    }
    if ($rowCount -ne $forecastYears*$scenarioIds.Count) { throw 'Original comparison has a missing annual schedule.' }
    "Verified|$rowCount original annual rows across $($columns.Count) fields"
}
