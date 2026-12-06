$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

# Confirmed repurchase ledger total; the other inputs are the original case drivers.
$correctedBuybackEurM = [decimal]'521.91427931'
$confirmedValues = [ordered]@{
    A = [decimal]'192.485731091'
    B = [decimal]'237.093692776'
    C = [decimal]'120.126712393'
    D = [decimal]'69.843628267'
    E = [decimal]0
}
$finalJson = @'
[
  {"name": "Core Cloud Migration", "probability": 0.65, "fair_value": 192.49},
  {"name": "Suite Standardization", "probability": 0.20, "fair_value": 237.09},
  {"name": "Independent Maintenance", "probability": 0.10, "fair_value": 120.13},
  {"name": "ERP Displacement", "probability": 0.04, "fair_value": 69.84},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$fy25Base = @{ Revenue=36800; Ebit=9617; Common=7161 }
$ytd26Base = @{ Revenue=29703; Ebit=8313; Common=6360 }
$ytd25Base = @{ Revenue=27116; Ebit=7276; Common=5481 }

function Total([decimal[]]$values) {
    [decimal]$totalValue = 0
    foreach ($value in $values) { $totalValue += $value }
    $totalValue
}

function Discount-Divisor([decimal]$rate, [int]$periods) {
    [decimal]$product = 1
    for ($year = 0; $year -lt $periods; $year++) { $product *= 1 + $rate }
    $product
}

function Gross-Profit([decimal[]]$sales, [decimal[]]$rates) {
    ($sales[0] + $sales[5]) * $rates[0] + ($sales[1] + $sales[2]) * $rates[1] +
        ($sales[3] + $sales[4]) * $rates[2]
}

function At-Period([decimal[]]$first, [decimal[]]$fifth, [decimal[]]$last, [int]$period) {
    if ($period -le 5) {
        $start = $first
        $target = $fifth
        $fraction = [decimal]($period - 1) / 4
    } else {
        $start = $fifth
        $target = $last
        $fraction = [decimal]($period - 5) / 5
    }
    for ($line = 0; $line -lt $start.Count; $line++) {
        $start[$line] + ($target[$line] - $start[$line]) * $fraction
    }
}

$r = $treasury + $equityPremium
if (([decimal]121 / (Discount-Divisor ([decimal]'.10') 2)) -ne [decimal]100) {
    throw 'Known discount calculation failed.'
}
[decimal[]]$q4Sales = @(
    ($bridge.CloudConstantCurrency + $bridge.CloudFxGrowthImpact * $fy25.Cloud - $nine26.Cloud)
    (($fy25.Support - $nine25.Support) * (1 + $bridge.Q4SupportGrowth))
    (($fy25.License - $nine25.License) * (1 + $bridge.Q4LicenseGrowth))
    (($fy25.AtsServices + $fy25.CoreServices - $nine25.AtsServices - $nine25.CoreServices) *
        (1 + $bridge.Q4ServiceGrowth) * (1 - $bridge.Q4CoreServiceMix))
    (($fy25.AtsServices + $fy25.CoreServices - $nine25.AtsServices - $nine25.CoreServices) *
        (1 + $bridge.Q4ServiceGrowth) * $bridge.Q4CoreServiceMix)
    0
)
[decimal[]]$nineMonthsSales = $nine26.Cloud,$nine26.Support,$nine26.License,$nine26.AtsServices,$nine26.CoreServices,0
[decimal[]]$fiscal26 = for ($line = 0; $line -lt 6; $line++) { $q4Sales[$line] + $nineMonthsSales[$line] }
[decimal[]]$q4GrossRates = $bridge.Q4CloudMargin,$bridge.Q4LegacyMargin,$bridge.Q4ServicesMargin
[decimal[]]$q4Expense = $bridge.Q4Research,$bridge.Q4Sales,($bridge.Q4Admin + $bridge.Q4OtherOperatingCost)
[decimal[]]$fiscal26Expense = ($nine26.Research + $q4Expense[0]),($nine26.Sales + $q4Expense[1]),
    ($nine26.Admin + $nine26.OtherOperatingCost - $nine26.Teradata + $q4Expense[2])
$fiscal26Revenue = Total $fiscal26
$fixedOpening = [decimal]$september.PPE + $september.Intangibles + $september.Goodwill
$netWorkingOpening = [decimal]$september.TradeReceivables + $september.OtherOperatingAssets -
    $september.TradePayables - $september.OtherNonfinancialLiabilities - $september.Provisions -
    $september.ContractLiabilities
$taxAssetOpening = [decimal]$september.CurrentAndOtherTaxAssets - $september.CurrentAndOtherTaxLiabilities +
    $september.DeferredTaxAssets - $september.DeferredTaxLiabilities
$cashOpening = $fiscal26Revenue * $openingInputs.MinimumCashRatio
$debtOpening = [decimal]$september.FaceDebt + $september.LeaseDebt
$investedOpening = $fixedOpening + $netWorkingOpening + $taxAssetOpening + $cashOpening + $september.PensionAsset
$funding = $debtOpening / $investedOpening

function Opening-Excess([decimal]$repurchases) {
    $cashBeforeReserves = [decimal]$september.NetLiquidity + $september.FaceDebt +
        ($openingInputs.FY26SapFcfOutlook - $openingInputs.NineMonthFcf) * $openingInputs.OctNovFcfFraction
    $cashBeforeReserves - $repurchases - $openingInputs.NineMonthNetCashInterest * 2 / 9 -
        $openingInputs.ReserveForUnreportedOutflows - $openingInputs.UnavailableCashReserve -
        $openingInputs.CustomerFunding - $cashOpening +
        $openingInputs.FY25EquityInvestments * (1 - $openingInputs.PortfolioHaircut)
}

$revisedExcess = Opening-Excess $correctedBuybackEurM
$priorExcess = Opening-Excess $openingInputs.DisclosedPostQuarterBuybacks

function Audit-GoingConcern($case) {
    $names = 'Cloud','Support','License','AtsServices','CoreServices'
    [decimal[]]$calendar27 = for ($line = 0; $line -lt 5; $line++) {
        $fiscal26[$line] * (1 + [decimal]($case[$names[$line]][0]))
    }
    $calendar27 += $calendar27[0] * [decimal]$case.ExtraPlatform[0]
    [decimal[]]$december26 = for ($line = 0; $line -lt 6; $line++) {
        if ($line -eq 2) { $q4Sales[$line] * $bridge.DecemberLicenseOfQ4 }
        else { $q4Sales[$line] / 3 }
    }
    [decimal[]]$janToNovember27 = for ($line = 0; $line -lt 6; $line++) {
        if ($line -eq 2) { $calendar27[$line] * (1 - $bridge.DecemberLicenseOfFiscalYear27) }
        else { $calendar27[$line] * 11 / 12 }
    }
    [decimal[]]$firstSales = for ($line = 0; $line -lt 6; $line++) {
        $december26[$line] + $janToNovember27[$line]
    }
    $fyGrowth = (Total $calendar27) / $fiscal26Revenue - 1
    $firstRevenue = Total $firstSales
    [decimal[]]$firstExpenseRatios = for ($line = 0; $line -lt 3; $line++) {
        $fiscal27Expense = $fiscal26Expense[$line] * (1 + $fyGrowth * [decimal]$case.FirstOpexGrowthMultipliers[$line])
        ($q4Expense[$line] / 3 + $fiscal27Expense * 11 / 12) / $firstRevenue
    }
    [decimal[]]$firstCost = @($case.FirstGross) + @($firstExpenseRatios)
    $firstGross = (Gross-Profit $december26 $q4GrossRates) + (Gross-Profit $janToNovember27 $case.FirstGross)

    # Rebuild revenue by business line before applying margin and investment drivers.
    $annualSales = ,($firstSales.Clone())
    [decimal[]]$sales = $firstSales.Clone()
    for ($index = 1; $index -lt 10; $index++) {
        for ($line = 0; $line -lt 5; $line++) {
            $sales[$line] *= 1 + [decimal]($case[$names[$line]][$index])
        }
        $sales[5] = $sales[0] * [decimal]$case.ExtraPlatform[$index]
        $annualSales += ,($sales.Clone())
    }

    [decimal]$newReturn = $r
    if ($null -ne $case.R) { $newReturn = $case.R }
    $terminalTax = $taxRates[9]
    $terminalGrowth = $case.G
    [decimal[]]$lastCost = $case.Cost10
    $lastEbitMargin = (Gross-Profit $annualSales[9] $lastCost[0..2]) / (Total $annualSales[9]) -
        (Total $lastCost[3..5])
    [decimal[]]$lastInvestment = $case.Invest10
    $terminalNetInvestmentRatio = $terminalGrowth / $newReturn * $lastEbitMargin * (1 - $terminalTax)
    $lastOtherRatio = $terminalNetInvestmentRatio - ($lastInvestment[0] - $lastInvestment[1]) -
        ($lastInvestment[2] + $openingInputs.MinimumCashRatio) * $terminalGrowth / (1 + $terminalGrowth)
    $lastInvestment += $lastOtherRatio

    [decimal]$present = 0
    [decimal]$fixed = $fixedOpening
    [decimal]$taxAsset = $taxAssetOpening
    [decimal]$priorWorking = $netWorkingOpening + $cashOpening
    [decimal]$debt = $debtOpening
    [decimal]$commonCapital = $investedOpening - $debtOpening - $september.Minority
    [decimal]$discountDivisor = 1
    [decimal]$maximumBalanceError = 0
    $calendar = @(
        for ($period = 1; $period -le 10; $period++) {
            [decimal[]]$sales = $annualSales[$period - 1]
            $revenue = Total $sales
            $cost = @(At-Period $firstCost $case.Cost5 $lastCost $period)
            $investment = @(At-Period $case.Invest1 $case.Invest5 $lastInvestment $period)
            $gross = Gross-Profit $sales $cost[0..2]
            if ($period -eq 1) { $gross = $firstGross }
            $ebit = $gross - $revenue * (Total $cost[3..5])
            $interest = $debt * $case.DebtRate
            $commonIncome = ($ebit - $interest) * (1 - $taxRates[$period - 1]) *
                (1 - $openingInputs.MinorityProfitShare)
            $working = $revenue * ($investment[2] + $openingInputs.MinimumCashRatio)
            $creditUsed = $taxUse[$period - 1]
            $workingInvest = $working - $priorWorking - $creditUsed
            $fixedInvest = $revenue * ($investment[0] - $investment[1] + $investment[3])
            $borrowing = $funding * ($fixedInvest + $workingInvest)
            $ownerCash = $commonIncome - $fixedInvest - $workingInvest + $borrowing
            $discountDivisor *= 1 + $r
            $present += $ownerCash / $discountDivisor

            $priorWorking = $working
            $fixed += $fixedInvest
            $taxAsset -= $creditUsed
            $debt += $borrowing
            $commonCapital += $commonIncome - $ownerCash
            $invested = $fixed + $working + $taxAsset + $september.PensionAsset
            $errorAmount = [Math]::Abs($invested - $debt - $commonCapital - $september.Minority)
            if ($errorAmount -gt $maximumBalanceError) { $maximumBalanceError = $errorAmount }

            [pscustomobject]@{ Period=$period; Revenue=$revenue; Ebit=$ebit; OwnerCash=$ownerCash }
        }
    )
    if ($maximumBalanceError -gt [decimal]'.0000000001') { throw 'Operating balance sheet failed.' }
    $year11Ebit = $calendar[9].Ebit * (1 + $terminalGrowth)
    $year11Nopat = $year11Ebit * (1 - $terminalTax)
    $year11NetInvestment = $terminalGrowth / $newReturn * $year11Nopat
    $year11CommonIncome = ($year11Ebit - $debt * $case.DebtRate) * (1 - $terminalTax) *
        (1 - $openingInputs.MinorityProfitShare)
    $year11Cash = $year11CommonIncome - $year11NetInvestment * (1 - $funding)
    $terminalPv = $year11Cash / ($r - $terminalGrowth) / $discountDivisor
    [pscustomobject]@{
        Prior=($present + $terminalPv + $priorExcess) * $fx / $dilutedAdrMillions
        Value=($present + $terminalPv + $revisedExcess) * $fx / $dilutedAdrMillions
        P1Revenue=$calendar[0].Revenue * $fx; P1Cash=$calendar[0].OwnerCash * $fx
        ExplicitPv=$present * $fx; TerminalPv=$terminalPv * $fx
        TerminalInvestment=$year11NetInvestment * $fx; MaxBalanceError=$maximumBalanceError
    }
}

$proceeds = $distress.RemainingCash + $openingInputs.FY25EquityInvestments * $distress.PortfolioRecovery +
    $september.TradeReceivables * $distress.TradeReceivablesRecovery +
    $september.OtherOperatingAssets * $distress.OtherOperatingAssetsRecovery + $september.PPE * $distress.PpeRecovery +
    ($september.Goodwill + $september.Intangibles) * $distress.GoodwillAndIntangibleRecovery
$claims = $debtOpening + $september.TradePayables + $september.OtherNonfinancialLiabilities + $september.Provisions +
    $september.CurrentAndOtherTaxLiabilities + $september.ContractLiabilities * $distress.ContractClaimsShare +
    $distress.Administration
$rawRecovery = ($proceeds - $claims) * $fx / $dilutedAdrMillions / (Discount-Divisor $r $distress.ResolutionYear)
'E proceeds USDm {0:F6}; claims USDm {1:F6}; year {2}; unfloored USD/ADR {3:F9}' -f
    ($proceeds*$fx),($claims*$fx),$distress.ResolutionYear,$rawRecovery
'r {0:P4}; opening leverage {1:P9}; corrected excess USDm {2:F9}; P1 ends {3:yyyy-MM-dd}' -f
    $r,$funding,($revisedExcess*$fx),$valuationDate.AddYears(1)
foreach ($key in $fy25Base.Keys | Sort-Object) {
    $trailing = [decimal]$fy25Base[$key] + $ytd26Base[$key] - $ytd25Base[$key]
    'TTM {0}: EURm {1}; USDm {2:F4}' -f $key,$trailing,($trailing*$fx)
}

$rebuilt = [ordered]@{}
'ID|Pre-R1 value|Audited value|P1 revenue USDm|P1 cash USDm|Explicit PV USDm|P11 investment USDm|Terminal PV USDm|Max balance error EURm'
foreach ($id in $scenarios.Keys) {
    $result = Audit-GoingConcern $scenarios[$id]
    $rebuilt[$id] = $result.Value
    '{0}|{1:F9}|{2:F9}|{3:F6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}|{8:G}' -f
        $id,$result.Prior,$result.Value,$result.P1Revenue,$result.P1Cash,$result.ExplicitPv,$result.TerminalInvestment,
        $result.TerminalPv,$result.MaxBalanceError
}
$rebuilt['E'] = [Math]::Max([decimal]0, $rawRecovery)

if (-not $finalJson.TrimStart().StartsWith('[')) { throw 'Expected a bare JSON array.' }
$serialized = ConvertFrom-Json -InputObject $finalJson
$allCases = @($scenarios.Values) + @($distress)
if ($serialized.Count -ne $rebuilt.Count) { throw 'JSON outcome count mismatch.' }
[decimal]$probabilitySum = 0
[decimal]$weightedPrinted = 0
[decimal]$weightedRaw = 0
$position = 0
foreach ($id in $rebuilt.Keys) {
    $record = $serialized[$position]
    $case = $allCases[$position]
    if (($record.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $record.name -cne $case.Name -or $record.probability -is [string] -or $record.fair_value -is [string]) {
        throw "Invalid JSON object for $id."
    }
    $probability = [decimal]$record.probability
    $printedValue = [decimal]$record.fair_value
    if ($probability -ne $case.Probability -or
        $printedValue -ne [Math]::Round($rebuilt[$id], 2) -or
        [Math]::Abs($rebuilt[$id] - $confirmedValues[$id]) -gt [decimal]'.000000001') {
        throw "Prior result or final table mismatch for $id."
    }
    $step = [decimal]'.05'
    if ($probability -lt [decimal]'.10') { $step = [decimal]'.01' }
    if ($probability % $step -ne 0) { throw "Probability step failed for $id." }
    $probabilitySum += $probability
    $weightedPrinted += $probability * $printedValue
    $weightedRaw += $probability * $rebuilt[$id]
    $position++
}
if ([Math]::Abs($probabilitySum - 1) -gt [decimal]'.000000001' -or
    [Math]::Round($weightedPrinted, 2) -ne [Math]::Round($weightedRaw, 2)) {
    throw 'Probability total or printed weighted value mismatch.'
}
'Validated bare JSON; probability sum {0:F12}; as printed weighted {1:F4}; raw weighted {2:F12}; to cent {3:F2}' -f
    $probabilitySum,$weightedPrinted,$weightedRaw,([Math]::Round($weightedPrinted,2))


