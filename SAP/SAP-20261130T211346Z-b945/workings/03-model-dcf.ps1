$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

$baseDiscountRate = $treasury + $equityPremium
[decimal]$trialFactor = 1
foreach ($i in 1..2) { $trialFactor *= (1 + [decimal]'.10') }
if (([decimal]121 / $trialFactor) -ne [decimal]100) { throw 'Discount-factor test failed' }
if (([decimal]100 * $fx) -ne [decimal]'108.94') { throw 'FX test failed' }

$salesKeys = 'Cloud','Support','License','AtsServices','CoreServices','ExtraPlatform'
$overheadKeys = 'Research','Sales','Admin'
function Get-Revenue($business) {
    [decimal]$result = 0
    foreach ($line in $salesKeys) { $result += [decimal]$business[$line] }
    $result
}
function Get-GrossProfit($business, [decimal[]]$rates) {
    ($business.Cloud + $business.ExtraPlatform) * $rates[0] +
        ($business.Support + $business.License) * $rates[1] +
        ($business.AtsServices + $business.CoreServices) * $rates[2]
}
function Get-Sales($prior, $case, [int]$index) {
    $next = @{}
    foreach ($line in $salesKeys[0..4]) {
        $next[$line] = [decimal]$prior[$line] * (1 + [decimal]$case[$line][$index])
    }
    $next.ExtraPlatform = $next.Cloud * [decimal]$case.ExtraPlatform[$index]
    $next
}
function Get-PhaseValues([decimal[]]$first, [decimal[]]$middle, [decimal[]]$last, [int]$year) {
    if ($year -le $openingInputs.PreFadeYear) {
        $start = $first
        $end = $middle
        $fraction = [decimal]($year - 1) / ($openingInputs.PreFadeYear - 1)
    } else {
        $start = $middle
        $end = $last
        $fraction = [decimal]($year - $openingInputs.PreFadeYear) / (10 - $openingInputs.PreFadeYear)
    }
    for ($j = 0; $j -lt $start.Count; $j++) { $start[$j] + ($end[$j] - $start[$j]) * $fraction }
}

# Guidance bridge and period-1 calendar stubs, measured in USD at the common FX rate.
$q4 = @{}
$q4.Cloud = ($bridge.CloudConstantCurrency + $bridge.CloudFxGrowthImpact * $fy25.Cloud -
    $nine26.Cloud) * $fx
$q4.Support = ($fy25.Support - $nine25.Support) * (1 + $bridge.Q4SupportGrowth) * $fx
$q4.License = ($fy25.License - $nine25.License) * (1 + $bridge.Q4LicenseGrowth) * $fx
$q4ServiceRevenue = ($fy25.AtsServices + $fy25.CoreServices - $nine25.AtsServices -
    $nine25.CoreServices) * (1 + $bridge.Q4ServiceGrowth) * $fx
$q4.CoreServices = $q4ServiceRevenue * $bridge.Q4CoreServiceMix
$q4.AtsServices = $q4ServiceRevenue - $q4.CoreServices
$q4.ExtraPlatform = [decimal]0
$q4Revenue = Get-Revenue $q4
[decimal[]]$q4GrossRates = $bridge.Q4CloudMargin,$bridge.Q4LegacyMargin,$bridge.Q4ServicesMargin
$q4Gross = Get-GrossProfit $q4 $q4GrossRates
$q4Costs = @{
    Research = $bridge.Q4Research * $fx
    Sales = $bridge.Q4Sales * $fx
    Admin = ($bridge.Q4Admin + $bridge.Q4OtherOperatingCost) * $fx
}
$q4Ebit = $q4Gross - $q4Costs.Research - $q4Costs.Sales - $q4Costs.Admin

$fy26 = @{}
foreach ($line in $salesKeys[0..4]) { $fy26[$line] = $nine26[$line] * $fx + $q4[$line] }
$fy26.ExtraPlatform = [decimal]0
$fy26Revenue = Get-Revenue $fy26
$fy26Costs = @{
    Research = $nine26.Research * $fx + $q4Costs.Research
    Sales = $nine26.Sales * $fx + $q4Costs.Sales
    Admin = ($nine26.Admin + $nine26.OtherOperatingCost - $nine26.Teradata) * $fx + $q4Costs.Admin
}
$nineMonthRestructuring = [decimal]16
$fy26Ebit = ($nine26.Ebit + $nine26.Teradata + $nineMonthRestructuring) * $fx + $q4Ebit
$revenue2025 = $fy25.GroupRevenue * $fx
$fy26CloudAndSwCC = $fy26.Cloud + $fy26.License + $fy26.Support -
    $bridge.CloudAndSoftwareFxGrowthImpact * ($fy25.Cloud + $fy25.License + $fy25.Support) * $fx
$fy26NonIfrsTarget = ($bridge.NonIfrsEbitConstantCurrency +
    $bridge.EbitFxGrowthImpact * $fy25.NonIfrsEbit) * $fx

# Reclassify matched customer funds against their obligation before determining surplus liquidity.
$matchedCustomerFunds = [decimal]$openingInputs.CustomerFunding * $fx
$openingDebt = ([decimal]$september.FaceDebt + $september.LeaseDebt) * $fx
$openingNci = [decimal]$september.Minority * $fx
$openingMinimumCash = $fy26Revenue * $openingInputs.MinimumCashRatio
$openingWcAssets = ([decimal]$september.TradeReceivables + $september.OtherOperatingAssets) * $fx
$openingWcLiab = ([decimal]$september.TradePayables + $september.OtherNonfinancialLiabilities +
    $september.Provisions + $september.ContractLiabilities) * $fx
$openingPensionAsset = [decimal]$september.PensionAsset * $fx
$openingTaxAssets = ([decimal]$september.CurrentAndOtherTaxAssets + $september.DeferredTaxAssets -
    $september.CurrentAndOtherTaxLiabilities - $september.DeferredTaxLiabilities) * $fx
$septemberFixed = ([decimal]$september.Goodwill + $september.Intangibles + $september.PPE) * $fx
$septemberNwc = $openingWcAssets - $openingWcLiab
$septemberIc = $openingMinimumCash + $septemberNwc + $openingTaxAssets +
    $septemberFixed + $openingPensionAsset
$lenderShare = $openingDebt / $septemberIc
$openingFixed = $septemberFixed + $openingInputs.SepNovNetFixedInvestment * $fx
$openingNwc = $septemberNwc + $openingInputs.SepNovWorkingBalanceChange * $fx
$openingIc = $openingFixed + $openingNwc + $openingTaxAssets +
    $openingMinimumCash + $openingPensionAsset
$openingCommonOperatingEquity = $openingIc - $openingDebt - $openingNci

$septGrossLiquidity = ([decimal]$september.NetLiquidity + $september.FaceDebt) * $fx
$octNovFcf = ($openingInputs.FY26SapFcfOutlook - $openingInputs.NineMonthFcf) *
    $openingInputs.OctNovFcfFraction * $fx
$octNovCashInterest = $openingInputs.NineMonthNetCashInterest * 2 / 9 * $fx
$buybackCash = $openingInputs.DisclosedPostQuarterBuybacks * $fx
$otherCashUse = $openingInputs.ReserveForUnreportedOutflows * $fx
$unavailableCash = $openingInputs.UnavailableCashReserve * $fx
$excessCash = $septGrossLiquidity + $octNovFcf - $octNovCashInterest -
    $buybackCash - $otherCashUse - $openingMinimumCash - $unavailableCash - $matchedCustomerFunds
$excessPortfolio = $openingInputs.FY25EquityInvestments * (1 - $openingInputs.PortfolioHaircut) * $fx
$excessAssets = $excessCash + $excessPortfolio

function Invoke-Case($case, [decimal]$discountRate, [bool]$noBorrowing, [bool]$holdRatios) {
    [decimal]$borrowingShare = $lenderShare
    if ($noBorrowing) { $borrowingShare = 0 }
    [decimal]$terminalReturn = $discountRate
    if ($null -ne $case.R) { $terminalReturn = $case.R }
    if ($discountRate -le $case.G -or $terminalReturn -le $case.G) { throw 'Invalid terminal rates' }

    $fy27 = Get-Sales $fy26 $case 0
    $fy27Revenue = Get-Revenue $fy27
    $fy27Growth = $fy27Revenue / $fy26Revenue - 1
    $periodOneSales = @{}
    $dec26 = @{}
    $janNov27 = @{}
    $dec27Total = [decimal]0
    $dec26Total = [decimal]0
    foreach ($line in $salesKeys) {
        [decimal]$q4MonthShare = [decimal]1 / 3
        [decimal]$fyMonthShare = [decimal]1 / 12
        if ($line -eq 'License') {
            $q4MonthShare = $bridge.DecemberLicenseOfQ4
            $fyMonthShare = $bridge.DecemberLicenseOfFiscalYear27
        }
        $dec26[$line] = [decimal]$q4[$line] * $q4MonthShare
        $janNov27[$line] = [decimal]$fy27[$line] * (1 - $fyMonthShare)
        $dec26Total += $dec26[$line]
        $dec27Total += [decimal]$fy27[$line] * $fyMonthShare
        $periodOneSales[$line] = $dec26[$line] + $janNov27[$line]
    }
    $revenue1 = Get-Revenue $periodOneSales
    $fy27Research = $fy26Costs.Research * (1 + $fy27Growth * [decimal]$case.FirstOpexGrowthMultipliers[0])
    $fy27Sales = $fy26Costs.Sales * (1 + $fy27Growth * [decimal]$case.FirstOpexGrowthMultipliers[1])
    $fy27Admin = $fy26Costs.Admin * (1 + $fy27Growth * [decimal]$case.FirstOpexGrowthMultipliers[2])
    $fy27Gross = Get-GrossProfit $fy27 $case.FirstGross
    $fy27Ebit = $fy27Gross - $fy27Research - $fy27Sales - $fy27Admin
    $expenseGrowth = ($fy27Revenue - $fy27Ebit) / ($fy26Revenue - $fy26Ebit) - 1
    $periodOneGross = (Get-GrossProfit $dec26 $q4GrossRates) +
        (Get-GrossProfit $janNov27 $case.FirstGross)
    $firstResearch = $q4Costs.Research / 3 + $fy27Research * [decimal]11 / 12
    $firstSales = $q4Costs.Sales / 3 + $fy27Sales * [decimal]11 / 12
    $firstAdmin = $q4Costs.Admin / 3 + $fy27Admin * [decimal]11 / 12
    [decimal[]]$firstCost = [decimal]$case.FirstGross[0], [decimal]$case.FirstGross[1],
        [decimal]$case.FirstGross[2], ($firstResearch / $revenue1),
        ($firstSales / $revenue1), ($firstAdmin / $revenue1)

    # Anchor other investment to the steady-state requirement using the base economics.
    # Discount-rate scenarios hold the operating forecast fixed.
    $endBusiness = $periodOneSales
    foreach ($index in 1..9) { $endBusiness = Get-Sales $endBusiness $case $index }
    [decimal[]]$endCost = $case.Cost10
    $structuralMargin = (Get-GrossProfit $endBusiness $endCost[0..2]) /
        (Get-Revenue $endBusiness) - $endCost[3] - $endCost[4] - $endCost[5]
    [decimal]$steadyReturn = $baseDiscountRate
    if ($null -ne $case.R) { $steadyReturn = $case.R }
    [decimal[]]$endInvest = @($case.Invest10) + @([decimal]0)
    $endInvest[3] = $case.G / $steadyReturn * $structuralMargin * (1 - $taxRates[9]) -
        $endInvest[0] + $endInvest[1] -
        ($endInvest[2] + $openingInputs.MinimumCashRatio) * $case.G / (1 + $case.G)

    [decimal]$factor = 1
    [decimal]$discountedCash = 0
    $debt = $openingDebt
    $fixed = $openingFixed
    $nwc = $openingNwc
    $taxAssets = $openingTaxAssets
    $cash = $openingMinimumCash
    $commonCapital = $openingCommonOperatingEquity
    $priorRevenue = $fy26Revenue
    $business = $periodOneSales
    $preFadeMargin = [decimal]0
    $grossWorkingAssetRatio = $openingWcAssets / $fy26Revenue
    $rows = @(
        foreach ($period in 1..10) {
            if ($period -gt 1) { $business = Get-Sales $business $case ($period - 1) }
            $revenue = Get-Revenue $business
            [decimal[]]$cost = @(Get-PhaseValues $firstCost $case.Cost5 $case.Cost10 $period)
            [decimal[]]$invest = @(Get-PhaseValues $case.Invest1 $case.Invest5 $endInvest $period)
            $grossProfit = Get-GrossProfit $business $cost[0..2]
            if ($period -eq 1) { $grossProfit = $periodOneGross }
            $research = $revenue * $cost[3]
            $selling = $revenue * $cost[4]
            $admin = $revenue * $cost[5]
            $ebit = $grossProfit - $research - $selling - $admin
            if ($period -eq $openingInputs.PreFadeYear) { $preFadeMargin = $ebit / $revenue }
            if ($holdRatios -and $period -gt $openingInputs.PreFadeYear) {
                $invest[0] = [decimal]$case.Invest5[0]
                $invest[1] = [decimal]$case.Invest5[1]
                $invest[2] = [decimal]$case.Invest5[2]
                $ebit = $revenue * $preFadeMargin
                $admin = $grossProfit - $research - $selling - $ebit
            }
            # Normalized expense already includes SBC. This is a memorandum line.
            $sbc = $revenue * $openingInputs.OperationalSbcRatio
            $interest = $debt * $case.DebtRate
            $taxRate = $taxRates[$period - 1]
            $tax = ($ebit - $interest) * $taxRate
            $cashTaxRelief = $taxUse[$period - 1] * $fx
            $taxCash = $tax - $cashTaxRelief
            $groupIncome = $ebit - $interest - $tax
            $minorityIncome = $groupIncome * $openingInputs.MinorityProfitShare
            $income = $groupIncome - $minorityIncome
            $capex = $revenue * $invest[0]
            $depreciation = $revenue * $invest[1]
            $nextNwc = $revenue * $invest[2]
            $nextCash = $revenue * $openingInputs.MinimumCashRatio
            $workingInvestment = $nextNwc - $nwc + $nextCash - $cash - $cashTaxRelief
            $other = $revenue * $invest[3]
            $netInvestment = $capex - $depreciation + $workingInvestment + $other
            $borrowing = $borrowingShare * $netInvestment
            $ocf = $income - $netInvestment + $borrowing
            $factor *= 1 + $discountRate
            $pv = $ocf / $factor
            $discountedCash += $pv

            $fixed += $capex - $depreciation + $other
            $nwc = $nextNwc
            $cash = $nextCash
            $taxAssets -= $cashTaxRelief
            $debt += $borrowing
            $commonCapital += $income - $ocf
            $operatingAssets = $cash + $fixed + $taxAssets + $openingPensionAsset + $revenue * $grossWorkingAssetRatio
            $operatingLiab = $revenue * $grossWorkingAssetRatio - $nwc
            $capital = $operatingAssets - $operatingLiab
            $check = $capital - $debt - $commonCapital - $openingNci
            if ($check -gt [decimal]'.00000001' -or $check -lt [decimal]'-.00000001') {
                throw "Balance sheet failed in period $period for $($case.Name): $check"
            }
            [pscustomobject][ordered]@{
                Period = $period; End = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
                Revenue = $revenue; Growth = $revenue / $priorRevenue - 1
                Ats = $revenue - $business.CoreServices; Core = $business.CoreServices
                Cloud = $business.Cloud; Extra = $business.ExtraPlatform; Support = $business.Support
                License = $business.License; AtsServices = $business.AtsServices
                Gross = $grossProfit; Research = $research; Selling = $selling; Admin = $admin
                Ebit = $ebit; Margin = $ebit / $revenue; Sbc = $sbc; BookTax = $tax; CashTax = $taxCash
                Interest = $interest; MinorityIncome = $minorityIncome; CommonIncome = $income
                Capex = $capex; Da = $depreciation; Wci = $workingInvestment; Other = $other
                NetInvestment = $netInvestment; Borrow = $borrowing; OwnerCash = $ocf; PresentValue = $pv
                OperatingCash = $cash; Nwc = $nwc; Fixed = $fixed; NetTaxAssets = $taxAssets
                Assets = $operatingAssets; OperatingLiab = $operatingLiab; Capital = $capital
                Debt = $debt; CommonOperatingEquity = $commonCapital; Nci = $openingNci
                Check = $check
            }
            $priorRevenue = $revenue
        }
    )
    $last = $rows[9]
    $terminalSales = $last.Revenue * (1 + $case.G)
    $terminalEbit = $terminalSales * $last.Margin
    $terminalInterest = $last.Debt * $case.DebtRate
    $terminalPbt = $terminalEbit - $terminalInterest
    $terminalTax = $terminalPbt * $taxRates[9]
    $terminalIncome = ($terminalPbt - $terminalTax) * (1 - $openingInputs.MinorityProfitShare)
    $terminalNopat = $terminalEbit * (1 - $taxRates[9])
    $reinvestmentRate = $case.G / $terminalReturn
    $terminalInvestment = $reinvestmentRate * $terminalNopat
    $terminalCapex = $terminalSales * $last.Capex / $last.Revenue
    $terminalDa = $terminalSales * $last.Da / $last.Revenue
    $terminalWci = ($last.Nwc + $last.OperatingCash) * $case.G
    $terminalOther = $terminalInvestment - $terminalCapex + $terminalDa - $terminalWci
    $terminalBorrowing = $borrowingShare * $terminalInvestment
    $terminalOwnerCash = $terminalIncome - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($discountRate - $case.G)
    $pvTerminal = $terminalValue / $factor
    $equity = $discountedCash + $pvTerminal + $excessAssets
    $unfloored = $equity / $dilutedAdrMillions
    $perShare = $unfloored
    if ($perShare -lt 0) { $perShare = [decimal]0 }
    if ($last.Growth - $case.G -gt [decimal]'.02' -or $case.G - $last.Growth -gt [decimal]'.02') {
        throw "Period-10 growth is not within two points of g for $($case.Name)"
    }
    [pscustomobject]@{
        Rows = $rows; Dec26 = $dec26Total; JanNov27 = $fy27Revenue - $dec27Total
        Fiscal27Revenue = $fy27Revenue; Fiscal27Ebit = $fy27Ebit
        Fiscal27Growth = $fy27Growth; ExpenseGrowth = $expenseGrowth
        Rate = $discountRate; R = $terminalReturn; G = $case.G; PvCash = $discountedCash
        StableOtherRatio = $endInvest[3]
        ReinvestmentRate = $reinvestmentRate; TerminalSales = $terminalSales
        TerminalNopat = $terminalNopat; TerminalIncome = $terminalIncome
        TerminalInvestment = $terminalInvestment; TerminalBorrowing = $terminalBorrowing
        TerminalCapex = $terminalCapex; TerminalDa = $terminalDa; TerminalWci = $terminalWci
        TerminalOther = $terminalOther
        TerminalOwnerCash = $terminalOwnerCash; TerminalValue = $terminalValue
        PvTerminal = $pvTerminal; Equity = $equity; Unfloored = $unfloored; PerShare = $perShare
    }
}
function Invoke-Recovery([decimal]$rate) {
    $cash = $distress.RemainingCash * $fx
    $portfolio = $openingInputs.FY25EquityInvestments * $distress.PortfolioRecovery * $fx
    $receivables = $september.TradeReceivables * $distress.TradeReceivablesRecovery * $fx
    $otherAssets = $september.OtherOperatingAssets * $distress.OtherOperatingAssetsRecovery * $fx
    $ppe = $september.PPE * $distress.PpeRecovery * $fx
    $ip = ([decimal]$september.Goodwill + $september.Intangibles) *
        $distress.GoodwillAndIntangibleRecovery * $fx
    $proceeds = $cash + $portfolio + $receivables + $otherAssets + $ppe + $ip
    $operatingClaims = ([decimal]$september.TradePayables + $september.OtherNonfinancialLiabilities +
        $september.Provisions + $september.CurrentAndOtherTaxLiabilities +
        ($september.ContractLiabilities * $distress.ContractClaimsShare)) * $fx
    $claims = $openingDebt + $operatingClaims + $distress.Administration * $fx
    $residual = $proceeds - $claims
    [decimal]$factor = 1
    foreach ($period in 1..$distress.ResolutionYear) { $factor *= 1 + $rate }
    $unfloored = $residual / $factor / $dilutedAdrMillions
    $perShare = $unfloored
    if ($perShare -lt 0) { $perShare = [decimal]0 }
    [pscustomobject]@{
        Cash = $cash; Portfolio = $portfolio; Receivables = $receivables
        OtherAssets = $otherAssets; Ppe = $ppe; Ip = $ip; Proceeds = $proceeds
        Debt = $openingDebt; OperatingClaims = $operatingClaims
        Administration = $distress.Administration * $fx; Claims = $claims; Residual = $residual
        Unfloored = $unfloored; PerShare = $perShare
    }
}

function Write-Columns($lines, [string[]]$columns, [string[]]$percentColumns = @()) {
    $columns -join '|'
    foreach ($line in $lines) {
        $cells = foreach ($column in $columns) {
            $value = $line.$column
            if ($column -in $percentColumns) { '{0:F2}' -f (100 * $value) }
            elseif ($value -is [decimal]) { '{0:F3}' -f $value }
            else { "$value" }
        }
        $cells -join '|'
    }
}

'Known checks: USD 121 / (1.1 x 1.1) = 100; EUR 100 x 1.0894 = USD 108.94'
'Constants: valuation {0:yyyy-MM-dd}; Treasury {1}; ERP {2}; r {3}; FX {4}; ADRm {5}; L {6:P6}' -f
    $valuationDate,$treasury,$equityPremium,$baseDiscountRate,$fx,$dilutedAdrMillions,$lenderShare
[pscustomobject][ordered]@{
    SeptLiquidity = $septGrossLiquidity; OctNovFcf = $octNovFcf; NetInterest = $octNovCashInterest
    Buybacks = $buybackCash; OtherReserve = $otherCashUse; MinimumCash = $openingMinimumCash
    UnavailableCash = $unavailableCash; CustomerFunds = $matchedCustomerFunds; ExcessCash = $excessCash
    ExcessPortfolio = $excessPortfolio; ExcessAssets = $excessAssets; OpeningDebt = $openingDebt
    OpeningNwc = $openingNwc; OpeningFixed = $openingFixed; OpeningNetTax = $openingTaxAssets
    OpeningPensionAsset = $openingPensionAsset; OpeningCapital = $openingIc
    OpeningCommonEquity = $openingCommonOperatingEquity; OpeningNci = $openingNci
} | Format-List | Out-String -Width 200
'Bridge in USDm (Q4 and FY26)'
$bridgeRows = foreach ($line in $salesKeys[0..4]) {
    [pscustomobject]@{ Item=$line; Q4=$q4[$line]; FY26=$fy26[$line] }
}
Write-Columns $bridgeRows @('Item','Q4','FY26')
'Q4 total {0:F3}; FY26 total {1:F3}; Q4 normalized EBIT {2:F3}; FY26 normalized EBIT {3:F3}; FY26 non-IFRS implication from guidance {4:F3}; FY26 CC cloud+software proxy {5:F3}' -f
    $q4Revenue,$fy26Revenue,$q4Ebit,$fy26Ebit,$fy26NonIfrsTarget,$fy26CloudAndSwCC

$pastCapital = @(
    foreach ($year in $history) {
        $ic = ([decimal]$year[4] + $year[5] - $year[6] + $year[7] + $year[8] +
            [decimal]$year[1] * $openingInputs.MinimumCashRatio) * $fx
        [pscustomobject]@{ Year=$year[0]; Capital=$ic; Nopat=([decimal]$year[2] * (1 - [decimal]$year[3]) * $fx) }
    }
)
Write-Columns $pastCapital @('Year','Capital','Nopat')
'FY24 ROIC on closing capital {0:P3}; FY25 ROIC on average FY24-FY25 capital {1:P3}' -f
    ($pastCapital[0].Nopat / $pastCapital[0].Capital),
    ($pastCapital[1].Nopat / (($pastCapital[0].Capital + $pastCapital[1].Capital) / 2))
foreach ($index in 0..2) {
    'FY{0} reported tax / PBT {1:P3}; cash tax / PBT {2:P3}' -f (25-$index),
        ([decimal]$historicalBookTaxExpense[$index] / $historicalPbt[$index]),
        ([decimal]$historicalCashTax[$index] / $historicalPbt[$index])
}

[decimal]$weighted = 0
[decimal]$probabilityTotal = 0
$sensitivity = foreach ($entry in $scenarios.GetEnumerator()) {
    $case = $entry.Value
    $base = Invoke-Case $case $baseDiscountRate $false $false
    $downRate = Invoke-Case $case ($baseDiscountRate - [decimal]'.01') $false $false
    $upRate = Invoke-Case $case ($baseDiscountRate + [decimal]'.01') $false $false
    $noRaise = Invoke-Case $case $baseDiscountRate $true $false
    $constantRatios = Invoke-Case $case $baseDiscountRate $false $true
    $weighted += $base.PerShare * $case.Probability
    $probabilityTotal += $case.Probability

    if (-not $openingInputs.SummaryOnly) {
        # Spend detail, cash flow, operating balance sheet.
        $scheduleColumns = @(
            'Period','Ats','Core','Revenue','Growth','Cloud','Extra','Support','License','AtsServices',
            'Gross','Research','Selling','Admin','Ebit','Margin','Sbc','Interest','BookTax','CashTax',
            'MinorityIncome','CommonIncome','Capex','Da','Wci','Other','NetInvestment','Borrow',
            'OwnerCash','PresentValue','OperatingCash','Nwc','Fixed','NetTaxAssets','Assets',
            'OperatingLiab','Capital','Debt','CommonOperatingEquity','Nci'
        )
        "SCHEDULE $($entry.Key)"
        Write-Columns $base.Rows $scheduleColumns @('Growth','Margin')
    }
    "TERM AND SUMMARY $($entry.Key)"
    Write-Columns @($base) @(
        'Dec26','JanNov27','Fiscal27Revenue','Fiscal27Ebit','Fiscal27Growth','ExpenseGrowth',
        'Rate','R','G','PvCash','ReinvestmentRate','StableOtherRatio','TerminalSales','TerminalNopat',
        'TerminalIncome','TerminalInvestment','TerminalCapex','TerminalDa','TerminalWci','TerminalOther','TerminalBorrowing','TerminalOwnerCash',
        'TerminalValue','PvTerminal','Equity','Unfloored','PerShare'
    ) @('Fiscal27Growth','ExpenseGrowth','Rate','R','G','ReinvestmentRate','StableOtherRatio')
    # Use type marking to keep these rows separate from informational output in the pipeline.
    [pscustomobject]@{ Case=$entry.Key; LowRate=$downRate.PerShare; HighRate=$upRate.PerShare
        NoNewDebt=$noRaise.PerShare; PreFade=$constantRatios.PerShare
        PreFadeMargin=$base.Rows[4].Margin; FinalMargin=$base.Rows[9].Margin; Value=$base.PerShare }
}
foreach ($outputItem in $sensitivity) {
    if ($outputItem -is [string]) { $outputItem }
}
'RECOVERY E'
$recovery = Invoke-Recovery $baseDiscountRate
Write-Columns @($recovery) @('Cash','Portfolio','Receivables','OtherAssets','Ppe','Ip','Proceeds',
    'Debt','OperatingClaims','Administration','Claims','Residual','Unfloored','PerShare')
$weighted += $recovery.PerShare * $distress.Probability
$probabilityTotal += $distress.Probability
if ($probabilityTotal -ne 1) { throw "Probability total $probabilityTotal" }
'SENSITIVITIES'
Write-Columns ($sensitivity | Where-Object { $_ -isnot [string] }) @(
    'Case','LowRate','HighRate','NoNewDebt','PreFade','PreFadeMargin','FinalMargin','Value'
) @('PreFadeMargin','FinalMargin')
'E|0.000|0.000|0.000|0.000|-|-|0.000'
'Probability-weighted value USD/ADR {0:F5}' -f $weighted
