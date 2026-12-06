param(
    [ValidateSet('Base','Screen','All')] [string]$Mode = 'All',
    [string]$Assumption = '',
    [decimal]$Value = 0,
    [switch]$BeforeEvidence,
    [switch]$Save
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$discountRate = $treasuryYield + $equityPremium
$q4Days = ([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$elapsed = [decimal]($valuationDate - [datetime]'2026-09-30').Days / [decimal]$q4Days
$q4Remaining = [decimal]1 - $elapsed
$fy27Elapsed = [decimal]($valuationDate.AddYears(1) - [datetime]'2026-12-31').Days / [decimal]365

function Convert-InputRows([string]$InputText) {
    foreach ($line in ($InputText.Trim() -split '\r?\n')) {
        ,@($line.Split(',') | ForEach-Object { [decimal]::Parse($_, [Globalization.CultureInfo]::InvariantCulture) })
    }
}

$revenueRows = @{}
$costRows = @{}
foreach ($id in $revenues.Keys) {
    $revenueRows[$id] = @(Convert-InputRows $revenues[$id])
    $costRows[$id] = @(Convert-InputRows $costs[$id])
}

function Get-InterpolatedCosts($rows, [int]$year) {
    $previous = $rows[0]
    foreach ($next in $rows) {
        if ($next[0] -eq $year) { return ,$next }
        if ($next[0] -gt $year) {
            $weight = ([decimal]$year - $previous[0]) / ($next[0] - $previous[0])
            $result = @([decimal]$year)
            for ($column = 1; $column -lt $next.Length; $column++) {
                $result += $previous[$column] + $weight * ($next[$column] - $previous[$column])
            }
            return ,$result
        }
        $previous = $next
    }
    throw "Missing costs for year $year"
}

function Get-CaseValuation([string]$id, [decimal]$rate, [bool]$allowBorrowing, [bool]$holdRatios, [hashtable]$settings) {
    $reserve = [decimal]$settings.CashReserve
    $g = [decimal]$settings.Growth
    $grossTax = [decimal]$settings.Tax
    $borrowingRate = [decimal]$settings.DebtRate
    $capital = $septemberEquity + $septemberDebt - ($septemberCash - $minimumCash)
    $debtShare = $septemberDebt / $capital
    $incrementalDebtShare = [decimal]0
    if ($allowBorrowing) { $incrementalDebtShare = $debtShare }
    $cashChangeBeforeValuation = $elapsed * ($q4.Cloud + $q4.Services - $q4.CloudCost - $q4.ServicesCost - $q4.Research - $q4.Selling - $q4.Admin - $q4.Capex - $q4.WorkingInvestment + $q4.TreasuryIncome - $q4.CashTax - $q4.OtherCashOut)
    $estimatedCash = $septemberCash + $cashChangeBeforeValuation
    $excess = $estimatedCash - $reserve

    if ($id -eq 'E') {
        $recovery = $distress.Cash + [decimal]$settings.RecoveryAssets + $distress.Collections - $distress.LicenseClaim - $distress.OtherClaims - $distress.WindDown
        $factor = [decimal]1
        for ($year = 1; $year -le $distress.Year; $year++) { $factor /= (1 + $rate) }
        $unfloored = $recovery * $factor / $shareCount
        return [pscustomobject]@{ ID=$id; PVFlow=$recovery*$factor; PVTerminal=0; Excess=0; Recovery=$recovery; Unfloored=$unfloored; Fair=[math]::Max([decimal]0,$unfloored); Rows=@() }
    }

    $debt = $septemberDebt
    $legacyLease = $septemberOperatingLeaseReceivable
    $currentAssets = $septemberReceivables + $septemberInventory + $septemberPrepaid + $legacyLease + $elapsed * $q4.WorkingInvestment
    $currentLiabilities = $septemberTradePayables + $septemberOtherAccruals
    $workingCapital = $currentAssets - $currentLiabilities
    $operatingCash = $reserve
    $productive = $septemberProductiveAssets + $elapsed * ($q4.Capex - $q4.Da)
    $legacyAssets = $legacyOperatingAssets
    $equity = $reserve + $currentAssets + $productive + $legacyAssets - $currentLiabilities - $legacyOperatingLiabilities - $debt
    $ukLosses = $ukOpeningLosses
    $usLosses = [decimal]$settings.EligibleTaxLosses
    $factor = [decimal]1
    $pvFlows = [decimal]0
    $cumulativeContributions = [decimal]0
    $maximumContributions = [decimal]0
    $priorRevenue = [decimal]32.5
    $rows = [Collections.Generic.List[object]]::new()
    $baseUsRate = ($grossTax - $ukTaxRate * $ukProfitShare) / (1 - $ukProfitShare)
    $anchor = $null

    for ($year = 1; $year -le $revenueRows[$id].Count; $year++) {
        $inputRow = $revenueRows[$id][$year-1]
        $c = Get-InterpolatedCosts $costRows[$id] $year
        $halfwayWeight = [math]::Min([decimal]1,[math]::Max([decimal]0,([decimal]$year - 3) / 7))
        $matureWeight = [math]::Min([decimal]1,[math]::Max([decimal]0,([decimal]$year - 3) / 5))
        $units = $inputRow[0]
        $price = $inputRow[1]
        $accounts = $inputRow[2]
        $yield = $inputRow[3]
        $services = $inputRow[4]
        if ($id -eq 'A') {
            $units *= 1 + $halfwayWeight * ([decimal]$settings.SystemAcceptances / 25 - 1)
            $price *= 1 + $halfwayWeight * ([decimal]$settings.SystemPrice / 40 - 1)
            $accounts *= 1 + $halfwayWeight * ([decimal]$settings.CloudAccounts / 600 - 1)
            $yield *= 1 + $halfwayWeight * ([decimal]$settings.CloudPrice / [decimal]2.60 - 1)
            $services *= 1 + $halfwayWeight * ([decimal]$settings.ServiceRevenue / 240 - 1)
        }
        $hardware = $units * $price
        $cloud = $accounts * $yield
        $hardwareCostRate = $c[1]
        if ($id -in 'A','B','C') { $hardwareCostRate += $matureWeight * ([decimal]$settings.HardwareDelivery - [decimal]0.50) }
        $cloudCostRate = $c[2]
        if ($id -in 'A','B') { $cloudCostRate += $matureWeight * ([decimal]$settings.CloudDelivery - [decimal]0.32) }
        $hardwareCost = $units * $inputRow[1] * $hardwareCostRate
        $cloudCost = $accounts * $inputRow[3] * $cloudCostRate
        $servicesCost = $services * $c[3]
        $research = $c[4]
        if ($id -eq 'A') { $research *= 1 + $halfwayWeight * ([decimal]$settings.FrontierResearch / 420 - 1) }
        if ($id -in 'C','D','F') { $research *= 1 + $matureWeight * ([decimal]$settings.NicheResearch / 39 - 1) }
        $selling = $c[5] * (1 + $matureWeight * ([decimal]$settings.SalesCost / [decimal]0.07 - 1))
        $admin = $c[6] * (1 + $matureWeight * ([decimal]$settings.AdminCost / [decimal]0.05 - 1))
        $sbc = $c[7] * (1 + $matureWeight * ([decimal]$settings.Sbc / [decimal]0.05 - 1))
        $capex = $c[8]
        $da = $c[9]
        if ($id -in 'A','B') {
            $capex *= 1 + $matureWeight * ([decimal]$settings.FleetCapex / [decimal]0.09125 - 1)
            $da *= 1 + $matureWeight * ([decimal]$settings.DandA / [decimal]0.054 - 1)
        }
        $other = $c[10]

        if ($year -eq 1) {
            $units *= $fy27Elapsed
            $accounts *= $fy27Elapsed
            $hardware = $hardware * $fy27Elapsed + $q4.Hardware * $q4Remaining
            $cloud = $cloud * $fy27Elapsed + $q4.Cloud * $q4Remaining
            $services = $services * $fy27Elapsed + $q4.Services * $q4Remaining
            $hardwareCost = $hardwareCost * $fy27Elapsed + $q4.HardwareCost * $q4Remaining
            $cloudCost = $cloudCost * $fy27Elapsed + $q4.CloudCost * $q4Remaining
            $servicesCost = $servicesCost * $fy27Elapsed + $q4.ServicesCost * $q4Remaining
            $research = $research * $fy27Elapsed + $q4.Research * $q4Remaining
            $selling = $selling * $fy27Elapsed + $q4.Selling * $q4Remaining
            $admin = $admin * $fy27Elapsed + $q4.Admin * $q4Remaining
            $sbc = $sbc * $fy27Elapsed + $q4.Sbc * $q4Remaining
            $capex = $capex * $fy27Elapsed + $q4.Capex * $q4Remaining
            $da = $da * $fy27Elapsed + $q4.Da * $q4Remaining
            $other = $other * $fy27Elapsed + $q4.OtherCashOut * $q4Remaining
        }
        $revenue = $hardware + $cloud + $services

        # Working capital separates actual remaining collections on the existing 45-month lease.
        $leaseCollection = [decimal]0
        if ($year -le 2) { $leaseCollection = [math]::Min($legacyLease,[decimal]5.773) }
        $legacyLease -= $leaseCollection
        $receivableDays = [decimal]44 + ($matureWeight * ([decimal]$settings.CashCycle - 44))
        $receivables = $revenue * $receivableDays / 365
        $inventory = $hardwareCost * [decimal]105 / 365 + $capex * [decimal]0.09
        $prepaid = [decimal]6 + $revenue * [decimal]0.025 + $capex * [decimal]0.11
        $payables = ($hardwareCost + $cloudCost + $servicesCost + $capex) * [decimal]42 / 365
        $accruals = ($research + $selling + $admin) * [decimal]31 / 365 + $hardware * [decimal]0.09 + $cloud * [decimal]0.055 + $services * [decimal]0.045
        # Keep filed incentive and contract liabilities through their scheduled collection/settlement.
        if ($year -eq 1) { $accruals += [decimal]8 }

        if ($holdRatios -and $year -gt $preFadeYear[$id]) {
            $scale = $revenue / $anchor.Revenue
            $hardwareCost = $anchor.HardwareCost * $scale
            $cloudCost = $anchor.CloudCost * $scale
            $servicesCost = $anchor.ServicesCost * $scale
            $research = $anchor.Research * $scale
            $selling = $anchor.Selling * $scale
            $admin = $anchor.Admin * $scale
            $sbc = $anchor.Sbc * $scale
            $capex = $anchor.Capex * $scale
            $da = $anchor.Da * $scale
            $receivables = $anchor.Receivables * $scale
            $inventory = $anchor.Inventory * $scale
            $prepaid = $anchor.Prepaid * $scale
            $payables = $anchor.Payables * $scale
            $accruals = $anchor.Accruals * $scale
        }
        $currentAssets = $receivables + $inventory + $prepaid + $legacyLease
        $currentLiabilities = $payables + $accruals
        $nextWorkingCapital = $currentAssets - $currentLiabilities
        $nextOperatingCash = [math]::Max($reserve, $scaledCashRatio * $revenue)
        if ($holdRatios -and $year -gt $preFadeYear[$id]) { $nextOperatingCash = $anchor.Reserve * $revenue / $anchor.Revenue }
        $workingInvestment = $nextWorkingCapital - $workingCapital + $nextOperatingCash - $operatingCash
        $netInvestment = $capex - $da + $workingInvestment + $other
        $interest = $debt * $borrowingRate
        $netBorrowing = [math]::Max(-$debt,$incrementalDebtShare * $netInvestment)
        $ebit = $revenue - $hardwareCost - $cloudCost - $servicesCost - $research - $selling - $admin - $sbc - $da
        $grant = [decimal]0
        if ($year -le $grants[$id].Count) { $grant = [decimal]$grants[$id][$year-1] * [decimal]$settings.GrantReceipt }
        $pretax = $ebit - $interest + $grant
        $ukIncome = $pretax * $ukProfitShare
        $usIncome = $pretax - $ukIncome
        $tax = [decimal]0.15
        if ($pretax -gt 0) {
            $ukUse = [math]::Min($ukLosses, $ukIncome * $ukTaxLossUseLimit)
            $usUse = [math]::Min($usLosses, $usIncome * $usTaxLossUseLimit)
            $tax = [math]::Max($tax, ($ukIncome - $ukUse) * $ukTaxRate + ($usIncome - $usUse) * $baseUsRate)
            $ukLosses -= $ukUse
            $usLosses -= $usUse
        } else {
            $ukLosses -= $ukIncome * $taxDeductibleLossShare
            $usLosses -= $usIncome * $taxDeductibleLossShare * $usLossPortability
        }
        $netIncome = $pretax - $tax
        $ownerCash = $netIncome - $netInvestment + $netBorrowing

        $impairment = [decimal]0
        if ($impairments[$id].ContainsKey($year)) { $impairment = [decimal]$impairments[$id][$year] }
        $transitionExpense = [decimal]0
        if ($year -eq 1) { $transitionExpense = $q4.OtherCashOut * $q4Remaining }
        if ($id -in 'D','F' -and $year -in 2,3,4) { $transitionExpense = $other / 2 }
        $productive += $capex - $da + $other - $transitionExpense
        $legacyAssets -= $impairment
        $debt += $netBorrowing
        $equity += $netIncome - $ownerCash - $impairment - $transitionExpense
        $workingCapital = $nextWorkingCapital
        $operatingCash = $nextOperatingCash
        $opAssets = $operatingCash + $currentAssets + $productive + $legacyAssets
        $opLiabilities = $currentLiabilities + $legacyOperatingLiabilities
        if ([math]::Abs($opAssets - $opLiabilities - $debt - $equity) -gt [decimal]0.000000001) {
            throw "Balance sheet does not balance for $id period $year."
        }
        if ($productive -lt 0 -or $debt -lt 0) { throw "Negative productive assets or funded debt for $id period $year." }
        $factor /= 1 + $rate
        $pvFlows += $ownerCash * $factor
        $cumulativeContributions -= $ownerCash
        $maximumContributions = [math]::Max($maximumContributions,$cumulativeContributions)

        $row = [pscustomobject]@{
            ID=$id; Year=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Units=$units; SystemPrice=$price; Accounts=$accounts; AnnualYield=$yield
            Hardware=$hardware; Cloud=$cloud; Services=$services; Revenue=$revenue; Growth=$revenue/$priorRevenue-1
            HardwareCost=$hardwareCost; CloudCost=$cloudCost; ServicesCost=$servicesCost; Research=$research; Selling=$selling; Admin=$admin; SBC=$sbc; DA=$da
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Grant=$grant; Tax=$tax; NI=$netIncome; Capex=$capex; ChangeWC=$workingInvestment; Other=$other
            NetInvestment=$netInvestment; NetDebt=$netBorrowing; FCFE=$ownerCash; DiscountFactor=$factor; PV=$factor*$ownerCash
            Receivables=$receivables; Inventory=$inventory; Prepaid=$prepaid; LeaseReceivable=$legacyLease; Payables=$payables; Accruals=$accruals; WC=$workingCapital
            Reserve=$operatingCash; ProductiveAssets=$productive; LegacyAssets=$legacyAssets; OpAssets=$opAssets; LegacyOpLiabilities=$legacyOperatingLiabilities
            OpLiabilities=$opLiabilities; Debt=$debt; Equity=$equity; Impairment=$impairment; TransitionExpense=$transitionExpense; UKLosses=$ukLosses; USLosses=$usLosses
        }
        $rows.Add($row)
        if ($year -eq $preFadeYear[$id]) { $anchor = $row }
        $priorRevenue = $revenue
    }

    $last = $rows[$rows.Count - 1]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEbit * (1 - $grossTax)
    $returnOnNewCapital = $rate
    $reinvestmentRate = $g / $returnOnNewCapital
    $terminalInvestment = $reinvestmentRate * $terminalNopat
    $terminalInterest = $debt * $borrowingRate
    $terminalNi = ($terminalEbit - $terminalInterest) * (1 - $grossTax)
    $terminalBorrowing = $incrementalDebtShare * $terminalInvestment
    $terminalFlow = $terminalNi - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalFlow / ($rate - $g)
    $pvTerminal = $terminalValue * $factor
    $unfloored = ($pvFlows + $pvTerminal + $excess) / $shareCount
    [pscustomobject]@{
        ID=$id; PVFlow=$pvFlows; PVTerminal=$pvTerminal; Excess=$excess; Recovery=0; Unfloored=$unfloored; Fair=[math]::Max([decimal]0,$unfloored)
        Rows=$rows; R=$returnOnNewCapital; ReinvestmentRate=$reinvestmentRate; TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit
        TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalNI=$terminalNi; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalFlow=$terminalFlow; TerminalValue=$terminalValue; PeakCashNeed=$maximumContributions
    }
}

function Get-Valuations([decimal]$rate, [bool]$allowBorrowing, [bool]$holdRatios, [hashtable]$settings) {
    $values = [ordered]@{}
    foreach ($id in $probabilities.Keys) { $values[$id] = Get-CaseValuation $id $rate $allowBorrowing $holdRatios $settings }
    return $values
}

function Get-WeightedValue($values) {
    $weighted = [decimal]0
    foreach ($id in $probabilities.Keys) { $weighted += $values[$id].Fair * $probabilities[$id] }
    return $weighted
}

$baselineSettings = @{}
foreach ($item in $assumptions) { $baselineSettings[$item.Key] = [decimal]$item.Base }
if (!$BeforeEvidence) {
    foreach ($key in $evidenceRevisions.Keys) { $baselineSettings[$key] = $evidenceRevisions[$key] }
}
if ($Assumption) {
    if (!$baselineSettings.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption" }
    $baselineSettings[$Assumption] = $Value
}

$simpleFactor = [decimal]1
for ($period = 0; $period -lt 2; $period++) { $simpleFactor /= [decimal]1.10 }
if ([math]::Abs([decimal]121 * $simpleFactor - [decimal]100) -gt [decimal]0.000000001) { throw 'Known discount calculation failed.' }
$probabilitySum = [decimal]0
foreach ($probability in $probabilities.Values) { $probabilitySum += $probability }
if ($probabilitySum -ne [decimal]1) { throw 'Probability sum does not equal 1.' }
$organicHistoricalCapital = @(
    ($fy24EquityIncludingPreferred + $fy24Warrants - $fy24Cash),
    ($fy25EquityIncludingPreferred + $fy25Warrants + $fy25LicensePrincipal - $fy25Cash)
)
$historicalRoic = $fy25OperatingIncome / (($organicHistoricalCapital[0] + $organicHistoricalCapital[1]) / 2)
$lastFiledOperatingLiabilities = $septemberTradePayables + $septemberOtherAccruals + $legacyOperatingLiabilities
if ($septemberAssets - $lastFiledOperatingLiabilities - $septemberDebt - $septemberEquity -ne 0) { throw 'Opening filed balance sheet failed.' }
$investedCapital = $septemberEquity + $septemberDebt - ($septemberCash - $minimumCash)
$l = $septemberDebt / $investedCapital
'Check: 121 cash in period 2 at 10% = {0:N2}. Probabilities = {1}.' -f ([decimal]121*$simpleFactor), $probabilitySum
'r={0}; L={1}; filed invested capital={2}; historical FY25 ROIC={3}; Q4 passed fraction={4}; FY27 forecast fraction={5}.' -f $discountRate,$l,$investedCapital,$historicalRoic,$elapsed,$fy27Elapsed

$base = Get-Valuations $discountRate $true $false $baselineSettings
$weighted = Get-WeightedValue $base
'Weighted base: {0:N6}' -f $weighted
$suffix = ''
if ($BeforeEvidence) { $suffix = '-before-evidence' }

if ($Mode -in 'Base','All') {
    $minus = Get-Valuations ($discountRate - [decimal]0.01) $true $false $baselineSettings
    $plus = Get-Valuations ($discountRate + [decimal]0.01) $true $false $baselineSettings
    $noBorrow = Get-Valuations $discountRate $false $false $baselineSettings
    $held = Get-Valuations $discountRate $true $true $baselineSettings
    $summary = foreach ($id in $base.Keys) {
        $item = $base[$id]
        $row5 = $null
        $row10 = $null
        $last = $null
        if ($item.Rows.Count) {
            $row5 = $item.Rows[4]; $row10 = $item.Rows[9]; $last = $item.Rows[$item.Rows.Count-1]
            if (!$Assumption -and ([math]::Abs($row5.Revenue - $researchSizes[$id][0]) -gt [decimal]0.25*$researchSizes[$id][0] -or [math]::Abs($row10.Revenue - $researchSizes[$id][1]) -gt [decimal]0.25*$researchSizes[$id][1])) {
                throw "Research size differs by more than 25% in $id."
            }
        }
        [pscustomobject]@{ ID=$id; Name=$names[$id]; Probability=$probabilities[$id]; P5=$row5.Revenue; P10=$row10.Revenue; Last=$last.Year; LastRevenue=$last.Revenue; LastGrowth=$last.Growth; LastMargin=$last.Margin
            PVFlow=$item.PVFlow; PVTerminal=$item.PVTerminal; Excess=$item.Excess; Unfloored=$item.Unfloored; Fair=$item.Fair; Minus100=$minus[$id].Fair; Plus100=$plus[$id].Fair; NoBorrow=$noBorrow[$id].Fair; HeldRatios=$held[$id].Fair
            R=$item.R; ReinvestmentRate=$item.ReinvestmentRate; TerminalRevenue=$item.TerminalRevenue; TerminalEBIT=$item.TerminalEbit; TerminalNOPAT=$item.TerminalNopat; TerminalInterest=$item.TerminalInterest; TerminalNI=$item.TerminalNI; TerminalInvestment=$item.TerminalInvestment; TerminalBorrowing=$item.TerminalBorrowing; TerminalFCFE=$item.TerminalFlow; TerminalValue=$item.TerminalValue; PeakCashNeed=$item.PeakCashNeed; UKLossesRemaining=$last.UKLosses; USLossesRemaining=$last.USLosses }
    }
    $summary | Select-Object ID,P5,P10,Last,@{n='Margin';e={'{0:P1}' -f $_.LastMargin}},@{n='PVFlow';e={'{0:N1}' -f $_.PVFlow}},@{n='PVTerminal';e={'{0:N1}' -f $_.PVTerminal}},@{n='Unfloored';e={'{0:N3}' -f $_.Unfloored}},@{n='Fair';e={'{0:N3}' -f $_.Fair}} | Format-Table -AutoSize
    'Weighted sensitivity: {0:N6} lower rate; {1:N6} higher rate; {2:N6} no incremental debt; {3:N6} held ratios.' -f (Get-WeightedValue $minus),(Get-WeightedValue $plus),(Get-WeightedValue $noBorrow),(Get-WeightedValue $held)
    if ($Save) {
        $summary | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-summary$suffix.csv")
        $allRows = foreach ($id in $base.Keys) { foreach ($row in $base[$id].Rows) { $row } }
        if (!$BeforeEvidence) { $allRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') }
    }
}

if ($Mode -in 'Screen','All') {
    $screen = foreach ($item in $assumptions) {
        $lowSettings = $baselineSettings.Clone(); $lowSettings[$item.Key] = [decimal]$item.Low
        $highSettings = $baselineSettings.Clone(); $highSettings[$item.Key] = [decimal]$item.High
        $low = Get-WeightedValue (Get-Valuations $discountRate $true $false $lowSettings)
        $high = Get-WeightedValue (Get-Valuations $discountRate $true $false $highSettings)
        [pscustomobject]@{ Key=$item.Key; Covers=$item.Covers; Unit=$item.Unit; Base=$baselineSettings[$item.Key]; Low=$item.Low; High=$item.High; WeightedAtLow=$low; WeightedAtHigh=$high; Swing=[math]::Abs($high - $low) }
    }
    $sorted = $screen | Sort-Object Swing -Descending
    $sorted | Select-Object Key,Covers,Base,Low,High,@{n='AtLow';e={'{0:N4}' -f $_.WeightedAtLow}},@{n='AtHigh';e={'{0:N4}' -f $_.WeightedAtHigh}},@{n='Swing';e={'{0:N4}' -f $_.Swing}} | Format-Table -AutoSize
    if ($Save) { $sorted | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-assumption-screen$suffix.csv") }
}
