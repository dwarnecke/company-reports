# USD millions and millions of shares except per-share output. Forecast inputs are
# read from Refute. This script imports only the reviewed driver assignments.
$ErrorActionPreference = 'Stop'
$culture = [cultureinfo]::InvariantCulture
$cent = [MidpointRounding]::AwayFromZero
$ids = @('A','B','C','D')
$names = @('Relationships Retained','Deposit Advantage Erodes','Acquired Credit Repair','Distressed Resolution')
$priorTotals = @(134.461206d, 134.346200d, 133.307708d, 133.314106d)
$priorOutcomeValues = @(
    @(165.319320d, 93.801005d, 89.116406d, 0d),
    @(165.171048d, 93.735025d, 89.038293d, 0d),
    @(164.026338d, 92.817946d, 88.081516d, 0d),
    @(164.026338d, 92.817946d, 88.081516d, .319888d)
)
$centsFromCompare = @(164.03d, 92.82d, 88.08d, .32d)
$publishedWeighted = 133.31d
$dividendPayableDate = [datetime]'2026-12-15' # October 20 Form 8-K, Item 7.01.
$tolerance = .000000001d
$json = @'
[
  {"name": "Relationships Retained", "probability": 0.60, "fair_value": 164.03},
  {"name": "Deposit Advantage Erodes", "probability": 0.30, "fair_value": 92.82},
  {"name": "Acquired Credit Repair", "probability": 0.08, "fair_value": 88.08},
  {"name": "Distressed Resolution", "probability": 0.02, "fair_value": 0.35}
]
'@
$inputs = @(
    'treasury','equityRiskPremium','shares','valuationDate','probabilities','excessAssets','debtRate','reported',
    'finiteAmortization','servicingAmortization','loanAccretion','annualDurbin','cashToDeposits',
    'annualPpeDepRate','initialCashOpex','initialSbc','initialWealth','initialMortgage','initialCard',
    'initialDepositFee','initialOtherFee','baseServicingCreation','newServicingAmortRate','sbcGrowth',
    'taxShieldPerYear','bridge','december','cases','taxRates','liquidation','sourceRows',
    'q3OctBasicShares','q3DilutedAverage','q3BasicAverage','unfundedReserve','intangibleTaxRate','decemberDividend'
)

$tokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile(
    (Join-Path $PSScriptRoot '04-refute-dcf.ps1'), [ref]$tokens, [ref]$parseErrors)
if ($parseErrors.Count) { throw 'Cannot parse the Refute driver file.' }
foreach ($inputName in $inputs) {
    $definition = @($ast.EndBlock.Statements | Where-Object {
        $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $_.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $_.Left.VariablePath.UserPath -ceq $inputName
    })
    if ($definition.Count -ne 1) { throw "Expected one definition for $inputName." }
    . ([scriptblock]::Create($definition[0].Extent.Text))
}

function Assert-Near([decimal]$Actual, [decimal]$Expected, [decimal]$Limit, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt $Limit) {
        throw "$Label failed. Actual $Actual, expected $Expected."
    }
}

function Print-Row([object[]]$Cells, [string]$Format = '0.000000') {
    ($Cells | ForEach-Object {
        if ($_ -is [decimal]) { $_.ToString($Format, $culture) } else { $_ }
    }) -join ' | '
}

function Portfolio-Assets($Balance) {
    $Balance.Loans - $Balance.Allowance + $Balance.Cash + $Balance.Securities + $Balance.HeldForSale +
        $Balance.OtherInvestments + $Balance.Boli + $Balance.PPE + $Balance.Goodwill + $Balance.FiniteIntangibles +
        $Balance.AccruedAssets + $Balance.Legacy + $Balance.NewMSR
}

$compound = 1d
foreach ($year in 1..2) { $compound *= 1.10d }
Assert-Near (121d / $compound) 100d $tolerance 'known discount'
$rate = $treasury + $equityRiskPremium
$baseDebtShare = $reported.Debt / ($reported.Debt + $reported.Equity)
Assert-Near $rate .0934d $tolerance 'discount rate'
Assert-Near ($q3OctBasicShares + $q3DilutedAverage - $q3BasicAverage) $shares $tolerance 'diluted shares'

$ttm = @{}
foreach ($key in $sourceRows.Keys) {
    $columns = $sourceRows[$key]
    $ttm[$key] = $columns[0] + $columns[1] - $columns[2]
}
$ttmRevenue = $ttm.InterestIncome - $ttm.InterestExpense + $ttm.NoninterestIncome
$ttmIncome = $ttmRevenue - $ttm.NoninterestExpense - $ttm.Credit - $ttm.Tax
Assert-Near $ttmRevenue 591.019d $tolerance 'trailing revenue'
Assert-Near $ttmIncome 176.149d $tolerance 'trailing income'
Print-Row @('TTM NII / fees / revenue / credit / GAAP NI / core NI / SBC / other operating WC',
    ($ttm.InterestIncome - $ttm.InterestExpense), $ttm.NoninterestIncome, $ttmRevenue, $ttm.Credit,
    $ttmIncome, $ttm.CoreNI, $ttm.SBC, (-$ttm.OtherAssetCashChange - $ttm.OtherLiabCashChange))

$filed = $reported.Clone()
$filed.Legacy = $filed.Servicing
$filed.NewMSR = 0d
Assert-Near (Portfolio-Assets $filed) $filed.Assets $tolerance 'filed assets'
$opening = $filed.Clone()
$opening.Loans *= 1d + $bridge.LoanGrowth
$opening.Allowance *= 1d + $bridge.LoanGrowth
$depositBridgeFactor = 1d + $bridge.DepositGrowth
foreach ($item in 'Deposits','Nib','Cash','Restricted','OtherInvestments','HeldForSale','Boli','AccruedAssets','OpLiabilities') {
    $opening[$item] *= $depositBridgeFactor
}
$opening.PPE += $bridge.Capex - $bridge.PpeDep
$opening.FiniteIntangibles -= $finiteAmortization[0] * 2d / 3d
$opening.Legacy -= $servicingAmortization[0] * 2d / 3d
$opening.NewMSR = $baseServicingCreation / 6d
$opening.Equity += $bridge.RetainedNetIncome
$opening.Securities = 0d
$opening.Securities = $opening.Deposits + $opening.OpLiabilities + $opening.Debt + $opening.Equity -
    (Portfolio-Assets $opening)
$opening.Wealth = $initialWealth
$opening.SBC = $initialSbc
$opening.CashCost = $initialCashOpex
$opening.Unfunded = $unfundedReserve * $depositBridgeFactor
$adjustedAccruedBase = $filed.AccruedAssets + $opening.FiniteIntangibles * $intangibleTaxRate / $depositBridgeFactor
$december.CapitalRatio = ($opening.Equity + $opening.Debt - $opening.Goodwill - $opening.FiniteIntangibles) /
    ((Portfolio-Assets $opening) - $opening.Goodwill - $opening.FiniteIntangibles)
Print-Row @('November operating assets / finite intangibles / estimated DTL / debt share', (Portfolio-Assets $opening),
    $opening.FiniteIntangibles, ($opening.FiniteIntangibles * $intangibleTaxRate), $baseDebtShare)

function Run-GoingConcern($Scenario, [bool]$RecordUnfunded, [bool]$RunOffTax) {
    $prior = $opening.Clone()
    $debt = $opening.Debt
    $equity = $opening.Equity
    $pv = 0d
    $discount = 1d
    $annual = @()
    $subtotal = @{ Revenue = 0d; Operating = 0d; Capex = 0d; DA = 0d; WC = 0d; Other = 0d }
    for ($step = 0; $step -le 10; $step++) {
        if ($step -eq 0) {
            $driver = $december
            $time = 1d / 12d
            $intangiblesAmort = $finiteAmortization[0] / 3d
            $legacyAmort = $servicingAmortization[0] / 3d
            $accretion = $loanAccretion[0] / 3d
            $debitCap = 0d
        } else {
            $driver = @{}
            foreach ($key in $december.Keys) {
                if ($key -ne 'Tax') { $driver[$key] = $Scenario[$key][$step - 1] }
            }
            $driver.Tax = $taxRates[$step - 1]
            $time = 1d
            $precedingDecemberWeight = 1d / 12d
            $capMonths = 12d
            if ($step -eq 1) {
                $time = 11d / 12d
                $precedingDecemberWeight = 0d
                $capMonths = 5d
            }
            $intangiblesAmort = (11d * $finiteAmortization[$step] / 12d) +
                $precedingDecemberWeight * $finiteAmortization[$step - 1]
            $legacyAmort = (11d * $servicingAmortization[$step] / 12d) +
                $precedingDecemberWeight * $servicingAmortization[$step - 1]
            $accretion = (11d * $loanAccretion[$step] / 12d) +
                $precedingDecemberWeight * $loanAccretion[$step - 1]
            $debitCap = $annualDurbin * $capMonths / 12d
        }

        $now = $prior.Clone()
        $now.Loans *= 1d + $driver.LoanGrow * $time
        $now.Deposits *= 1d + $driver.DepGrow * $time
        $now.Allowance = $now.Loans * $driver.AllowanceRatio
        $now.Nib = $now.Deposits * $driver.NibShare
        $depFactor = $now.Deposits / $filed.Deposits
        $loanFactor = $now.Loans / $filed.Loans
        $now.Unfunded = $unfundedReserve * $depFactor
        foreach ($key in 'OtherInvestments','Boli','Restricted','OpLiabilities') {
            $now[$key] = $filed[$key] * $depFactor
        }
        $now.Cash = $now.Restricted + $cashToDeposits * $now.Deposits
        $now.HeldForSale = $filed.HeldForSale * $loanFactor
        $now.FiniteIntangibles -= $intangiblesAmort
        $now.Wealth *= 1d + $time * $driver.WealthGrow
        $now.CashCost *= 1d + $time * $driver.CostGrow
        $now.SBC *= 1d + $time * $sbcGrowth

        $avgLoans = ($now.Loans + $prior.Loans) / 2d
        $avgDeposits = ($now.Deposits + $prior.Deposits) / 2d
        $avgNib = ($now.Nib + $prior.Nib) / 2d
        $avgLoanFactor = $avgLoans / $filed.Loans
        $avgDepositFactor = $avgDeposits / $filed.Deposits
        $addMSR = $baseServicingCreation * $avgLoanFactor * $time
        $legacyAmort = [math]::Min([decimal]$prior.Legacy, [decimal]$legacyAmort)
        $newAmort = [math]::Min(($prior.NewMSR + $addMSR),
            ($newServicingAmortRate * $time * ($prior.NewMSR + $addMSR / 2d)))
        $now.Legacy -= $legacyAmort
        $now.NewMSR += $addMSR - $newAmort
        $capex = $driver.CapexRate * $time * $avgDeposits
        $depreciation = $prior.PPE * $annualPpeDepRate * $time
        $now.PPE += $capex - $depreciation

        $now.AccruedAssets = $filed.AccruedAssets * $depFactor * $driver.WorkCapitalAdj
        $targetAssets = ($now.Deposits + $now.OpLiabilities) / (1d - $driver.CapitalRatio) +
            $now.Goodwill + $now.FiniteIntangibles
        $now.Securities = 0d
        $now.Securities = $targetAssets - (Portfolio-Assets $now)
        if ($RunOffTax) {
            $now.AccruedAssets = $adjustedAccruedBase * $depFactor * $driver.WorkCapitalAdj -
                $intangibleTaxRate * $now.FiniteIntangibles
        }

        $earningCash = ($now.Cash + $prior.Cash - $now.Restricted - $prior.Restricted) / 2d -
            $filed.TillCash * $avgDepositFactor
        $interest = $time * ($driver.LoanRate * $avgLoans + $driver.CashRate * $earningCash +
            $driver.SecRate * ($now.Securities + $prior.Securities) / 2d - $driver.DepRate * ($avgDeposits - $avgNib))
        $fees = $time * (($now.Wealth + $prior.Wealth) / 2d + $initialMortgage * $avgLoanFactor +
            $initialDepositFee * $avgNib / $filed.Nib + ($initialCard + $initialOtherFee) * $avgDepositFactor)
        $revenue = $interest + $accretion + $fees - $debitCap * $avgDepositFactor
        $cost = $time * (($prior.CashCost + $now.CashCost + $prior.SBC + $now.SBC) / 2d + $driver.Workouts) +
            $depreciation + $intangiblesAmort
        $provision = $time * $avgLoans * $driver.LoanLoss + $now.Allowance - $prior.Allowance
        if ($RecordUnfunded) { $provision += $now.Unfunded - $prior.Unfunded }

        $subtotal.Revenue += $revenue
        $subtotal.Operating += $revenue - $cost - $provision
        $subtotal.Capex += $capex
        $subtotal.DA += $depreciation + $intangiblesAmort + $legacyAmort + $newAmort
        $subtotal.WC += ($now.AccruedAssets - $now.OpLiabilities) - ($prior.AccruedAssets - $prior.OpLiabilities)
        $subtotal.Other += $addMSR - ($now.Deposits - $prior.Deposits) - ($now.Allowance - $prior.Allowance)
        foreach ($item in 'Loans','Cash','Securities','OtherInvestments','HeldForSale','Boli') {
            $subtotal.Other += $now[$item] - $prior[$item]
        }
        $prior = $now
        if ($step -eq 0) { continue }

        $taxRelief = if ($step -lt 5) { $taxShieldPerYear * $time } else { 0d }
        $commonIncome = ($subtotal.Operating - $debt * $debtRate) * (1d - $driver.Tax) + $taxRelief
        $investment = $subtotal.Capex - $subtotal.DA + $subtotal.WC + $subtotal.Other
        $borrowing = $baseDebtShare * $investment
        $owner = $commonIncome - $investment + $borrowing
        $debt += $borrowing
        $equity += $commonIncome - $owner
        Assert-Near (Portfolio-Assets $now) ($now.Deposits + $now.OpLiabilities + $debt + $equity) $tolerance "P$step balance"
        $discount *= 1d + $rate
        $pv += $owner / $discount
        $annual += [pscustomobject]@{
            Date = $valuationDate.AddYears($step); Revenue = $subtotal.Revenue; NI = $commonIncome
            Owner = $owner; Operating = $subtotal.Operating; Investment = $investment
        }
        $subtotal = @{ Revenue = 0d; Operating = 0d; Capex = 0d; DA = 0d; WC = 0d; Other = 0d }
    }

    $returnOnCapital = $Scenario.R
    if ($returnOnCapital -eq 0d) { $returnOnCapital = $rate }
    $nopat = $annual[-1].Operating * (1d + $Scenario.G) * (1d - $taxRates[-1])
    $terminalInvestment = $nopat * $Scenario.G / $returnOnCapital
    $terminalNI = $nopat - $debt * $debtRate * (1d - $taxRates[-1])
    $terminalFlow = $terminalNI - $terminalInvestment * (1d - $baseDebtShare)
    $terminal = $terminalFlow / ($rate - $Scenario.G)
    $terminalPV = $terminal / $discount
    $raw = ($pv + $terminalPV + $excessAssets) / $shares
    [pscustomobject]@{
        Annual = $annual; Value = [math]::Max($raw, 0d); P11NOPAT = $nopat; P11Investment = $terminalInvestment
        P11Owner = $terminalFlow; Terminal = $terminal; PVExplicit = $pv; PVTerminal = $terminalPV
    }
}

function Run-Resolution([bool]$PaysDividend) {
    $realization = $opening.Cash * $liquidation.Cash + $opening.Securities * $liquidation.Securities +
        ($opening.Loans - $opening.Allowance) * $liquidation.NetLoans +
        $opening.HeldForSale * $liquidation.HeldForSale + $opening.Boli * $liquidation.Boli +
        ($opening.PPE + $opening.AccruedAssets + $opening.OtherInvestments) * $liquidation.Other
    $priorityClaims = $opening.Deposits + $opening.OpLiabilities + $opening.Debt + $liquidation.Costs
    $paid = if ($PaysDividend) { $decemberDividend * $q3OctBasicShares } else { 0d }
    $residual = $realization - $priorityClaims - $paid
    [pscustomobject]@{
        Realization = $realization; Claims = $priorityClaims; Paid = $paid; Residual = $residual
        Value = ([math]::Max($residual, 0d) + $paid) / ((1d + $rate) * $shares)
    }
}

function Date-DiscountFactor([decimal]$AnnualRate, [int]$Days) {
    # Newton iteration for the effective daily multiplier, using decimal powers.
    $annualFactor = 1d + $AnnualRate
    $dailyFactor = 1d + $AnnualRate / 365d
    foreach ($iteration in 1..8) {
        $dailyPower = 1d
        foreach ($day in 1..364) { $dailyPower *= $dailyFactor }
        $dailyFactor = (364d * $dailyFactor + $annualFactor / $dailyPower) / 365d
    }
    $periodFactor = 1d
    for ($day = 0; $day -lt $Days; $day++) { $periodFactor *= $dailyFactor }
    $periodFactor
}

function Price-DatedResolution($D, [decimal]$AnnualRate, [int]$Days) {
    $dividendPV = $D.Paid / (Date-DiscountFactor $AnnualRate $Days)
    $residualPV = [math]::Max($D.Residual, 0d) / (1d + $AnnualRate)
    ($dividendPV + $residualPV) / $shares
}

for ($version = 0; $version -le 3; $version++) {
    $weighted = 0d
    for ($j = 0; $j -lt $ids.Count; $j++) {
        $id = $ids[$j]
        $outcome = if ($id -eq 'D') { Run-Resolution ($version -eq 3) } else {
            Run-GoingConcern $cases[$id] ($version -ge 1) ($version -ge 2)
        }
        Assert-Near $outcome.Value ($priorOutcomeValues[$version][$j]) .00000051d "$id version $version reproduction"
        $weighted += $probabilities[$id] * $outcome.Value
        Print-Row @('Outcome', $version, $id, $outcome.Value)
        if ($version -eq 3 -and $id -ne 'D') {
            Print-Row @($id, 'first and final dates', $outcome.Annual[0].Date.ToString('yyyy-MM-dd'),
                $outcome.Annual[-1].Date.ToString('yyyy-MM-dd'), 'P1 revenue / NI / owner cash',
                $outcome.Annual[0].Revenue, $outcome.Annual[0].NI, $outcome.Annual[0].Owner,
                'P11 NOPAT / investment / owner cash / terminal / PV explicit / PV terminal',
                $outcome.P11NOPAT, $outcome.P11Investment, $outcome.P11Owner, $outcome.Terminal,
                $outcome.PVExplicit, $outcome.PVTerminal)
        }
        if ($version -eq 3 -and $id -eq 'D') {
            Print-Row @($id, 'proceeds / claims / declared dividend / raw residual USD millions',
                $outcome.Realization, $outcome.Claims, $outcome.Paid, $outcome.Residual)
        }
    }
    Assert-Near $weighted ($priorTotals[$version]) .00000051d "weighted version $version"
    if ($version -gt 0) { Print-Row @("R$version", 'independent weighted effect', ($weighted - $previousWeighted)) }
    $previousWeighted = $weighted
}

Assert-Near (Date-DiscountFactor .10d 365) 1.10d $tolerance 'known actual/365 compound factor'
$daysBeforePayment = ($dividendPayableDate - $valuationDate).Days
$priorD = Run-Resolution $true
$reviewedD = Price-DatedResolution $priorD $rate $daysBeforePayment
$weightedTimingEffect = $probabilities.D * ($reviewedD - $priorD.Value)
$finalCents = $centsFromCompare.Clone()
$finalCents[3] = [math]::Round($reviewedD, 2, $cent)
Print-Row @('D dated result / days to dividend / weighted timing effect / corrected full precision total',
    $reviewedD, $daysBeforePayment, $weightedTimingEffect, ($previousWeighted + $weightedTimingEffect))
Print-Row @('D sensitivities: rate down / rate up / no new borrowing',
    (Price-DatedResolution $priorD ($rate - .01d) $daysBeforePayment),
    (Price-DatedResolution $priorD ($rate + .01d) $daysBeforePayment), $reviewedD)

# Check the upstream printed rows and verify that each actual value change was logged.
$pattern = '(?m)^\| ([ABCD]) \| ([^|]+?) \| (0\.\d+) \| \$(\d+\.\d{2}) \|'
$compareDoc = Get-Content (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
$refuteDoc = Get-Content (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$agreeingTables = @{}
foreach ($match in [regex]::Matches($compareDoc, $pattern)) { $agreeingTables[$match.Groups[1].Value] = $match }
if ($agreeingTables.Count -ne 4) { throw 'Compare outcome table is incomplete.' }

$changeRows = [regex]::Matches($refuteDoc, '(?m)^\| (R[123]) \| ([ABCD]) \| (0\.\d+)\s+[^\d\s]+\s+(0\.\d+) \| \$(\d+\.\d{2})\s+[^\d\s]+\s+\$(\d+\.\d{2}) \|')
if ($changeRows.Count -ne 7) { throw 'Expected seven Refute change log entries.' }
foreach ($match in $changeRows) {
    $change = [int]$match.Groups[1].Value.Substring(1)
    $id = $match.Groups[2].Value
    $i = [array]::IndexOf($ids, $id)
    Assert-Near ([decimal]$match.Groups[3].Value) $probabilities[$id] $tolerance "$id prior logged probability"
    Assert-Near ([decimal]$match.Groups[4].Value) $probabilities[$id] $tolerance "$id final logged probability"
    Assert-Near ([decimal]$match.Groups[5].Value) ([math]::Round($priorOutcomeValues[$change - 1][$i], 2, $cent)) $tolerance "$id prior logged value"
    Assert-Near ([decimal]$match.Groups[6].Value) ([math]::Round($priorOutcomeValues[$change][$i], 2, $cent)) $tolerance "$id final logged value"
}

$parsedJson = ConvertFrom-Json -InputObject $json
$jsonMoney = [regex]::Matches($json, '"fair_value"\s*:\s*(\d+\.\d{2})(?=\s*})')
if ($parsedJson.Count -ne 4 -or $jsonMoney.Count -ne 4 -or $json.Trim()[0] -ne '[') { throw 'Wrong JSON shape.' }
$probabilityTotal = 0d
$fromPrintedValues = 0d
$fromCompareValues = 0d
for ($i = 0; $i -lt $ids.Count; $i++) {
    $id = $ids[$i]
    $probability = $probabilities[$id]
    $stepSize = if ($probability -lt .10d) { .01d } else { .05d }
    if ($probability % $stepSize -ne 0d) { throw "$id probability is off-step." }
    $probabilityTotal += $probability
    $match = $agreeingTables[$id]
    if ($match.Groups[2].Value -cne $names[$i]) { throw "$id printed name differs." }
    Assert-Near ([decimal]$match.Groups[3].Value) $probability $tolerance "$id printed probability"
    Assert-Near ([decimal]$match.Groups[4].Value) $centsFromCompare[$i] $tolerance "$id printed value"
    if (($parsedJson[$i].PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $parsedJson[$i].name -cne $names[$i] -or $parsedJson[$i].probability -is [string] -or
        $parsedJson[$i].fair_value -is [string]) { throw "$id JSON schema differs." }
    Assert-Near ([decimal]$parsedJson[$i].probability) $probability $tolerance "$id JSON probability"
    Assert-Near ([decimal]$jsonMoney[$i].Groups[1].Value) $finalCents[$i] $tolerance "$id JSON fair value"
    $fromCompareValues += $probability * $centsFromCompare[$i]
    $fromPrintedValues += $probability * $finalCents[$i]
}
Assert-Near $probabilityTotal 1d $tolerance 'final probability total'
$displayWeighted = [math]::Round($fromPrintedValues, 2, $cent)
Print-Row @('Weighted from Compare printed rows / published comparison / timing-adjusted printed rows / corrected rounded',
    $fromCompareValues, $publishedWeighted, $fromPrintedValues, $displayWeighted)
$json
