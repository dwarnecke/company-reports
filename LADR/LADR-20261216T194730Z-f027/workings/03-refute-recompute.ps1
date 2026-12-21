param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$r = $Treasury + $Premium
$g = $Base.TerminalGrowth
$leverage = $Filed.Debt / ($Filed.Debt + $Filed.Common)
$filedAssets = $Filed.Loan + $Filed.Warehouse + $Filed.Securities + $Filed.Property + $Filed.JV + $Filed.Cash + $Filed.Restricted + $Filed.OtherAssets
$filedLiabilities = $Filed.OtherLiabilities + $Filed.Dividend + $Filed.LoanRepo + $Filed.SecurityRepo + $Filed.PropertyDebt + $Filed.Debt
if ($filedAssets -ne ($filedLiabilities + $Filed.Common + $Filed.NCI)) { throw 'Filed balance does not reconcile.' }
$origProbability = [decimal]0
foreach ($scenario in $Cases.Values) { $origProbability += $scenario.Probability }
if ($origProbability -ne 1) { throw 'The original probabilities do not total one.' }

function New-Discount([decimal]$rate, [int]$time) {
    [decimal]$factor = 1
    for ($step = 0; $step -lt $time; $step++) { $factor *= 1 + $rate }
    1 / $factor
}

if ([math]::Abs((New-Discount ([decimal]'.1') 2) * 121 - 100) -gt [decimal]'0.00000000000000001') { throw 'Discount control failed.' }

function Get-StartingBalances {
    $loans = $Filed.Loan + $Bridge.LoanGrowth
    $property = $Filed.Property + $Bridge.PropertyMovement
    $loansPledged = $Filed.LoanRepo + $Bridge.LoanRepoDraws
    $securitiesPledged = $Filed.SecurityRepo + $Bridge.SecRepoDraws
    $common = $Filed.Common + $Bridge.RetainedEarnings
    $otherClaims = $Filed.OtherLiabilities + $Filed.Dividend - $Bridge.DividendPaid - $Bridge.SecuritySettlement
    $otherAssets = $Filed.Cash + $Filed.Restricted + $Filed.OtherAssets
    $assets = $loans + $Filed.Warehouse + $Filed.Securities + $property + $Filed.JV + $otherAssets
    $assetAttached = $loansPledged + $securitiesPledged + $Filed.PropertyDebt
    $corporate = $assets - $assetAttached - $otherClaims - $common - $Filed.NCI
    @{
        Loans=$loans; HeldSale=$Filed.Warehouse; Bonds=$Filed.Securities; Buildings=$property; Ventures=$Filed.JV
        Cash=$Filed.Cash; Restricted=$Filed.Restricted; MiscAssets=$Filed.OtherAssets; Assets=$assets
        LoanDebt=$loansPledged; BondDebt=$securitiesPledged; PropertyDebt=$Filed.PropertyDebt; Attached=$assetAttached
        MiscClaims=$otherClaims; Corporate=$corporate; Equity=$common; Minority=$Filed.NCI
        WorkingCapital=$otherAssets-$otherClaims
    }
}

function Get-AnnualInterest([decimal]$openingDebt, [decimal]$benchmarkRate, [decimal]$replacementRate, [int]$year) {
    $begin = $ForecastDate.AddYears($year - 1)
    $end = $ForecastDate.AddYears($year)
    [decimal]$annualInterest = 0
    [decimal]$availableDebt = $openingDebt
    $contracts = @($OpeningNotes)
    $contracts += @{Balance=$RevolverBalance; Rate=$benchmarkRate + [decimal]'.0125'; Maturity=$RevolverMaturity}
    $contracts += @{Balance=$TermBalance; Rate=$benchmarkRate + [decimal]'.0140'; Maturity=$TermMaturity}
    foreach ($contract in $contracts) {
        if ($contract.Maturity -le $begin) { continue }
        $date = if ($contract.Maturity -lt $end) { $contract.Maturity } else { $end }
        $proratedBalance = $contract.Balance * [decimal]($date - $begin).Days / [decimal]($end - $begin).Days
        $existing = [math]::Min($proratedBalance, $availableDebt)
        $availableDebt -= $existing
        $annualInterest += $existing * $contract.Rate
    }
    $annualInterest + $availableDebt * $replacementRate
}

function Build-Operating([string]$id, [decimal]$rate, [bool]$fixedStub, [bool]$banBorrowing, [bool]$holdRatios) {
    $plan = $Cases[$id]
    $initial = Get-StartingBalances
    $begin = $initial
    [decimal]$pastRevenue = 0
    [decimal]$salaryFactor = 1
    [decimal]$rentFactor = 1
    [decimal]$plannedPropertyLast = $initial.Buildings
    $reference = $null
    $schedule = foreach ($year in 1..10) {
        $index = $year - 1
        $fade = [math]::Max([decimal]0, [decimal]($year - 6) / 4)
        $staffPhase = [math]::Min([decimal]1, [decimal]$year / 4)
        $shock = $LossCycle[$index] + $fade * $Base.CycleAverage
        $stub = if ($year -eq 1) { $Quarter4Days / $YearOneDays } else { [decimal]0 }
        $nextYearShare = 1 - $stub
        $yearRate = $Benchmark[$index] + ($Base.BenchmarkLong - [decimal]'.034') * $BenchmarkWeight[$index]
        $blendedRate = $yearRate * $nextYearShare + [decimal]'.0405' * $stub
        # The original calculation passed an already blended benchmark into the next-fiscal-year asset coupon.
        $couponRate = if ($fixedStub) { $yearRate } else { $blendedRate }

        $loanEnd = $initial.Loans + ($plan.LoanEnd[$index] - $initial.Loans) * $Base.LoanDeployment
        $funding = ($plan.Funded[$index] * $nextYearShare + $Quarter4Pace.HeldFunding * $stub) * $Base.LoanDeployment
        $sales = $plan.Sold[$index] * $nextYearShare + $Quarter4Pace.ConduitSold * $stub
        if ($id -eq 'B') { $sales *= $Base.ConduitProduction }
        $salesEnd = [math]::Max([decimal]15, $sales * (75 + 45 * $shock) / 365)
        $bondsEnd = [decimal]$plan.Securities[$index]
        $propertyTarget = [decimal]$plan.Property[$index]
        $assetFactor = ($loanEnd + $bondsEnd + $propertyTarget) / ($initial.Loans + $initial.Bonds + $initial.Buildings)
        $loanAverage = ($begin.Loans + $loanEnd) / 2
        $bondAverage = ($begin.Bonds + $bondsEnd) / 2
        $propertyAverage = ($begin.Buildings + $propertyTarget) / 2

        $loanPrice = [decimal]'.9' * [math]::Max($couponRate, [decimal]'.029') + [decimal]'.0041' + $Base.LoanSpread + $LoanSpreadCycle[$index]
        $loanInterest = $loanAverage * $loanPrice * $nextYearShare + $begin.Loans * $Quarter4Pace.LoanYield * $stub
        $loanInterest += ($begin.HeldSale + $salesEnd) / 2 * [decimal]'.05'
        $fees = $funding * [decimal]'.0036' + $loanAverage * [decimal]'.0012'
        $gain = $sales * ($Base.ConduitGain - [decimal]'.006' * $shock)
        $bondPrice = [decimal]'.78' * $couponRate + [decimal]'.22' * [decimal]'.0365' + $Base.SecSpread
        $bondIncome = $bondAverage * $bondPrice * $nextYearShare + $begin.Bonds * $Quarter4Pace.SecurityYield * $stub
        $cashIncome = $begin.Cash * [math]::Max([decimal]0, $blendedRate - [decimal]'.002')

        $rentScale = ([decimal]'.45' + [decimal]'.55' * $propertyAverage / $initial.Buildings) * $rentFactor * $plan.RealEstateChange
        $netLease = [decimal]'2.6' * ([decimal]'.985' - [decimal]'.025' * $shock) * [decimal]'15.95' * $rentScale
        $otherOccupancy = $PropertyOccupancy[$index] - [decimal]'.08' * $Base.CycleAverage * $fade + ($Base.PropertyRetention - 1) / 2
        $otherLease = [decimal]'2.530614' * $otherOccupancy * 18 * $rentScale
        $hotel = 19 * (1 - [decimal]'.21' * $shock) * $rentScale
        $rent = ($netLease + $otherLease + $hotel) * $nextYearShare + $Quarter4Pace.PropertyRevenue * $stub
        $propertyCost = [decimal]'.22' * $netLease + [decimal]'.51' * $otherLease + [decimal]'.78' * $hotel + 3 * $shock
        $rentFactor *= [decimal]'1.02' - [decimal]'.015' * $shock
        $revenue = $loanInterest + $fees + $gain + $bondIncome + $cashIncome + $rent

        $lossRate = $Base.LoanLoss + $Base.StressLoss * $shock + $plan.CreditPenalty * ($shock + [decimal]'.35')
        if ($year -eq 1) { $lossRate -= [decimal]'.0012' }
        $loss = $loanAverage * $lossRate
        $cashCost = $Base.CashOverhead * $salaryFactor * (1 + $plan.StaffChange * $staffPhase)
        $equityPay = $Base.SBC * $salaryFactor * (1 + $plan.StaffChange * $staffPhase)
        $salaryFactor *= 1 + $Base.CashCostGrowth
        $servicing = $funding * [decimal]'.0015' + $loanAverage * [decimal]'.00065' + $bondAverage * [decimal]'.00040'
        $salesCost = $sales * ($Base.ConduitHedgeCost + $plan.SaleStaffVariable + [decimal]'.0045' * $shock)
        $attachedInterest = $begin.LoanDebt * ($blendedRate + [decimal]'.0140' + [decimal]'.004' * $shock)
        $attachedInterest += $begin.BondDebt * ($blendedRate + [decimal]'.0048' + [decimal]'.0035' * $shock)
        $propertyInterest = $begin.PropertyDebt * ([decimal]'.060' + [decimal]'.004' * $shock)
        $attachedInterest += $propertyInterest
        $newRate = $Base.RefiRate + $RefiCycle[$index] + $plan.RefiPenalty * $staffPhase * (1 - $fade / 2)
        $corporateInterest = Get-AnnualInterest $begin.Corporate $blendedRate $newRate $year

        $maintenance = $propertyAverage * $Base.CapexRate + 2 * $shock
        $depreciation = $propertyAverage * $Base.DepRate + [decimal]'.45'
        $workingCapital = $revenue * $Base.WorkingRate + 11 * $shock
        if ($holdRatios -and $year -gt $PrefadeYear) {
            $maintenance = $revenue * $reference.Capex / $reference.Revenue
            $depreciation = $revenue * $reference.DA / $reference.Revenue
            $workingCapital = $revenue * $reference.WC / $reference.Revenue
        }
        $operatingIncome = $revenue - ($loss + $propertyCost + $cashCost + $equityPay + $servicing + $salesCost + $attachedInterest + $corporateInterest + $depreciation)
        if ($holdRatios -and $year -gt $PrefadeYear) { $operatingIncome = $revenue * $reference.OpIncome / $reference.Revenue }
        $taxable = $Base.TRSBase * (1 + $plan.StaffChange * $staffPhase) + [decimal]'.65' * [math]::Max([decimal]0, $gain - $salesCost) + [decimal]'.035' * $rent
        $offset = if ($year -eq 1) { [math]::Min($StartingNol, $taxable * [decimal]'.8') } else { [decimal]0 }
        $tax = [math]::Max([decimal]0, ($taxable - $offset) * $Base.TaxRate)
        $venturesIncome = $begin.Ventures * [decimal]'.065'
        $income = $operatingIncome + $venturesIncome - $tax

        $plannedAverageProperty = ($plannedPropertyLast + $propertyTarget) / 2
        $propertyCashAcquisitions = $propertyTarget - $plannedPropertyLast + $plannedAverageProperty * ($Base.DepRate - $Base.CapexRate) + [decimal]'.45' - 2 * $shock
        $propertyEnd = $begin.Buildings + $maintenance - $depreciation + $propertyCashAcquisitions
        $loanDebtEnd = $loanEnd * $plan.LoanRepoShare + $salesEnd * [decimal]'.54'
        $bondDebtEnd = $bondsEnd * ($Base.SecAdvance - [decimal]'.04' * $shock - [decimal]'.035' * $plan.CreditPenalty / [decimal]'.004')
        $propertyDebtEnd = $propertyEnd * ($Base.PropertyAdvance - [decimal]'.06' * $shock - [decimal]'.04' * $plan.CreditPenalty / [decimal]'.004')
        $attachedEnd = $loanDebtEnd + $bondDebtEnd + $propertyDebtEnd
        $ventureEnd = $initial.Ventures * (1 + [decimal]'.12' * ($assetFactor - 1))
        $cashEnd = $MinCash * $assetFactor
        $restrictedEnd = $initial.Restricted * $assetFactor
        $miscEnd = $initial.MiscAssets * $assetFactor
        $assets = $loanEnd + $salesEnd + $bondsEnd + $propertyEnd + $ventureEnd + $cashEnd + $restrictedEnd + $miscEnd
        $claims = $cashEnd + $restrictedEnd + $miscEnd - $workingCapital
        $capital = $assets - $attachedEnd - $claims - $initial.Minority
        $priorCapital = $begin.Assets - $begin.Attached - $begin.MiscClaims - $initial.Minority
        $investment = $capital - $priorCapital
        $wcInvestment = $workingCapital - $begin.WorkingCapital
        $otherInvestment = $investment - $maintenance + $depreciation - $wcInvestment

        $financingShare = $leverage
        if ($id -eq 'C') {
            $financingShare = [decimal]'.30' * (1 - $fade) + $leverage * $fade
            if ($investment -lt 0) { $financingShare = [decimal]1 }
        }
        $borrow = [math]::Max(-$begin.Corporate, $investment * $financingShare)
        if ($banBorrowing) { $borrow = [math]::Min([decimal]0, $borrow) }
        $debt = $begin.Corporate + $borrow
        $equity = $capital - $debt
        $owner = $begin.Equity + $income - $equity
        $equation = $income + $depreciation - $maintenance - $wcInvestment - $otherInvestment + $borrow
        if ([math]::Abs($equation - $owner) -gt [decimal]'.00000001') { throw "$id P$year cash flows disagree." }

        $row = [pscustomobject]@{
            ID=$id; P=$year; Funded=$funding; Sold=$sales; LoanRevenue=$loanInterest+$fees; SaleGain=$gain
            SecuritiesRevenue=$bondIncome+$cashIncome; PropertyRevenue=$rent; Revenue=$revenue
            Growth=$(if ($pastRevenue -gt 0) { $revenue / $pastRevenue - 1 } else { 0 })
            PropertyCost=$propertyCost; CreditLoss=$loss; CashOverhead=$cashCost; SBC=$equityPay; DirectCosts=$servicing+$salesCost
            AssetInterest=$attachedInterest; PropertyInterest=$propertyInterest; CorporateInterest=$corporateInterest; JVIncome=$venturesIncome; OpIncome=$operatingIncome
            Tax=$tax; Income=$income; NOPAT=$income+$corporateInterest; Capex=$maintenance; DA=$depreciation; WC=$workingCapital
            WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; Investment=$investment; Borrowing=$borrow; OwnerCash=$owner
            PV=$owner*(New-Discount $rate $year); Loans=$loanEnd; Warehouse=$salesEnd; Securities=$bondsEnd; Property=$propertyEnd; JV=$ventureEnd
            Cash=$cashEnd; Restricted=$restrictedEnd; OtherAssets=$miscEnd; Assets=$assets; Attached=$attachedEnd; LoanDebt=$loanDebtEnd
            SecuritiesDebt=$bondDebtEnd; PropertyDebt=$propertyDebtEnd; Corporate=$debt; OtherClaims=$claims; Common=$equity; Minority=$initial.Minority
        }
        if ($year -eq $PrefadeYear) { $reference = $row }
        $begin = @{Loans=$loanEnd; HeldSale=$salesEnd; Bonds=$bondsEnd; Buildings=$propertyEnd; Ventures=$ventureEnd; Cash=$cashEnd; Assets=$assets
            LoanDebt=$loanDebtEnd; BondDebt=$bondDebtEnd; PropertyDebt=$propertyDebtEnd; Attached=$attachedEnd; MiscClaims=$claims
            Corporate=$debt; Equity=$equity; WorkingCapital=$workingCapital}
        $pastRevenue = $revenue
        $plannedPropertyLast = $propertyTarget
        $row
    }
    $last = $schedule[-1]
    $terminalIncome = (1 + $g) * $last.Income
    $terminalNopat = (1 + $g) * $last.NOPAT
    $nextInvestment = $terminalNopat * $g / $rate
    $newBorrowing = $nextInvestment * $leverage
    if ($banBorrowing) { $newBorrowing = [math]::Min([decimal]0, $newBorrowing) }
    $terminalCash = $terminalIncome - $nextInvestment + $newBorrowing
    $terminal = $terminalCash / ($rate - $g)
    [decimal]$pvOperation = 0
    foreach ($rep in $schedule) { $pvOperation += $rep.PV }
    $raw = ($pvOperation + $terminal * (New-Discount $rate 10) + $Excess) / $Shares
    [pscustomobject]@{ID=$id; Rows=$schedule; R=$rate; TerminalIncome=$terminalIncome; TerminalNOPAT=$terminalNopat
        TerminalInvestment=$nextInvestment; TerminalBorrowing=$newBorrowing; TerminalCash=$terminalCash; TerminalValue=$terminal
        PVPeriods=$pvOperation; PVTerminal=$terminal*(New-Discount $rate 10); Raw=$raw; Floored=[math]::Max([decimal]0, $raw)}
}

function Build-Creditor([decimal]$rate) {
    $a = Get-StartingBalances
    $loans = ($a.Loans + $a.HeldSale) * $Base.RecoveryLoan
    $securities = $a.Bonds * $Base.RecoverySecurity
    $property = $a.Buildings * $Base.RecoveryProperty
    $venture = $a.Ventures * $Base.RecoveryJV
    $other = ($a.Restricted + $a.MiscAssets) * $Base.RecoveryOther
    $claims = $a.Corporate + $a.LoanDebt + $a.BondDebt + [math]::Min($property, $a.PropertyDebt) + $a.MiscClaims + [decimal]'13.324'
    $gross = $loans + $securities + $property + $venture + $other + $a.Cash
    $residue = $gross - $claims - $Base.RecoveryCost
    $raw = $residue * (New-Discount $rate $Cases.D.RecoveryPeriod) / $Shares
    [pscustomobject]@{ID='D'; Gross=$gross; Claims=$claims; Cost=$Base.RecoveryCost; Residue=$residue; Raw=$raw; Floored=[math]::Max([decimal]0, $raw)}
}

$original = @{}
$corrected = @{}
foreach ($id in @('A', 'B', 'C')) {
    $original[$id] = Build-Operating $id $r $false $false $false
    $corrected[$id] = Build-Operating $id $r $true $false $false
}
$original.D = Build-Creditor $r
$corrected.D = Build-Creditor $r

# Read the prior schedules only after constructing all four independent calculations.
$comparison = Get-Content (Join-Path $PSScriptRoot '02-model-schedules.json') -Raw | ConvertFrom-Json
$previousValues = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
foreach ($reported in $previousValues) {
    $id = $reported.ID
    $rebuilt = $original[$id]
    if ([math]::Abs($rebuilt.Raw - [decimal]$reported.Raw) -gt [decimal]'.00000001') { throw "$id value does not match reconstructed drivers." }
    if ($id -eq 'D') { continue }
    $oldFrozen = Build-Operating $id $r $false $false $true
    if ([math]::Abs($oldFrozen.Raw - [decimal]$reported.HoldPrefadeRaw) -gt [decimal]'.00000001') { throw "$id prior fade test does not reconcile." }
    $mapping = @{Revenue='Revenue'; Income='CommonIncome'; OpIncome='OperatingIncome'; DA='DA'; Capex='Capex'; WCInvestment='WcInvestment'; OtherInvestment='OtherInvestment'; Investment='NetInvestment'; Borrowing='NetBorrowing'; OwnerCash='OwnerCash'; PV='PV'; Assets='Assets'; Attached='AttachedDebt'; Corporate='CorporateDebt'; Common='Common'}
    for ($i = 0; $i -lt 10; $i++) {
        foreach ($key in $mapping.Keys) {
            if ([math]::Abs($rebuilt.Rows[$i].$key - [decimal]$comparison.$id.Rows[$i].($mapping[$key])) -gt [decimal]'.00000001') { throw "$id P$($i+1) disagreement for $key." }
        }
    }
}

$baseReport = foreach ($id in @('A', 'B', 'C', 'D')) {
    [pscustomobject]@{ID=$id; PriorRaw=$original[$id].Raw; CorrectedRaw=$corrected[$id].Raw; Floored=$corrected[$id].Floored}
}
$baseReport | Format-Table -AutoSize
. (Join-Path $PSScriptRoot '03-refute-runoff.ps1')
$corrected.E = Get-WindDown $r $false $false
$probabilities = [ordered]@{A=$Cases.A.Probability-$Runoff.AddProbability; B=$Cases.B.Probability; C=$Cases.C.Probability; D=$Cases.D.Probability; E=$Runoff.AddProbability}
$names = @{A=$Cases.A.Name; B=$Cases.B.Name; C=$Cases.C.Name; D=$Cases.D.Name; E='Orderly Portfolio Runoff'}
[decimal]$probabilityTotal = 0
[decimal]$weightedPrinted = 0
[decimal]$weightedPrecise = 0
$final = foreach ($id in $probabilities.Keys) {
    if ($probabilities[$id] -le 0 -or $probabilities[$id] -gt 1 -or ($probabilities[$id] % [decimal]'.05') -ne 0) { throw "$id probability is invalid." }
    $probabilityTotal += $probabilities[$id]
    $floored = $corrected[$id].Floored
    $cents = [math]::Round($floored, 2, [MidpointRounding]::AwayFromZero)
    $weightedPrinted += $probabilities[$id] * $cents
    $weightedPrecise += $probabilities[$id] * $floored
    [pscustomobject]@{ID=$id; Name=$names[$id]; Probability=$probabilities[$id]; Raw=$corrected[$id].Raw; FairValue=$cents}
}
if ([math]::Abs($probabilityTotal - 1) -gt [decimal]'.000000001') { throw 'Final probabilities do not sum to 1.' }
if ([math]::Round($weightedPrinted,2) -ne [math]::Round($weightedPrecise,2)) { throw 'Printed and precise weighted values differ to the cent.' }

$sens = foreach ($id in @('A','B','C','D','E')) {
    if ($id -eq 'E') {
        $variants = (Get-WindDown ($r - [decimal]'.01') $false $false), (Get-WindDown ($r + [decimal]'.01') $false $false), (Get-WindDown $r $true $false), (Get-WindDown $r $false $true)
    } elseif ($id -eq 'D') {
        $variants = (Build-Creditor ($r - [decimal]'.01')), (Build-Creditor ($r + [decimal]'.01')), $corrected.D, $corrected.D
    } else {
        $variants = (Build-Operating $id ($r - [decimal]'.01') $true $false $false), (Build-Operating $id ($r + [decimal]'.01') $true $false $false), (Build-Operating $id $r $true $true $false), (Build-Operating $id $r $true $false $true)
    }
    [pscustomobject]@{ID=$id; Minus100=$variants[0].Floored; Plus100=$variants[1].Floored; NoNewDebt=$variants[2].Floored; HoldPrefade=$variants[3].Floored
        MinusRaw=$variants[0].Raw; PlusRaw=$variants[1].Raw; NoNewRaw=$variants[2].Raw; HoldRaw=$variants[3].Raw}
}
$final | Format-Table -AutoSize
$sens | Format-Table -AutoSize
"Weighted from displayed cents $weightedPrinted; unrounded $weightedPrecise."
if ($WriteFiles) {
    $baseReport | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-audit.csv')
    $corrected | ConvertTo-Json -Depth 9 | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-audited-schedules.json')
    $final | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
    $sens | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    $records = $final | ForEach-Object { [pscustomobject]@{name=$_.Name; probability=$_.Probability; fair_value=$_.FairValue} }
    $culture = [cultureinfo]::InvariantCulture
    $lines = foreach ($record in $records) {
        $serializedName = ConvertTo-Json -InputObject $record.name -Compress
        $serializedProbability = $record.probability.ToString('0.00', $culture)
        $serializedValue = $record.fair_value.ToString('0.00', $culture)
        '  {"name": ' + $serializedName + ', "probability": ' + $serializedProbability + ', "fair_value": ' + $serializedValue + '}'
    }
    $json = "[`n" + ($lines -join ",`n") + "`n]"
    $parsed = $json | ConvertFrom-Json
    if ($parsed.Count -ne $final.Count) { throw 'Outcome JSON row count differs from final table.' }
    for ($i=0; $i -lt $parsed.Count; $i++) {
        $record = $parsed[$i]
        if (@($record.PSObject.Properties.Name).Count -ne 3 -or $record.name -ne $final[$i].Name -or [decimal]$record.probability -ne $final[$i].Probability -or [decimal]$record.fair_value -ne $final[$i].FairValue) {
            throw "Outcome JSON differs at row $i."
        }
    }
    $json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-outcomes-check.json')
}
