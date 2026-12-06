param([ValidateSet('Report', 'Detail')][string]$Output = 'Report')

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

$known = [decimal]105 / ([decimal]1 + [decimal]0.05)
if ($known -ne [decimal]100) { throw 'Known decimal arithmetic check failed.' }
$one = [decimal]1
$zero = [decimal]0
$bps = [decimal]10000
$rate = $treasury + $erp
$faceDebt = $balance.TermOne + $balance.TermTwo + $balance.Convert
$investedCapital = $balance.BookEquity + $balance.DebtCarrying
$leverage = $balance.DebtCarrying / $investedCapital
$maxUntriggeredDraw = $balance.Revolver * $balance.SpringingUse - $balance.Letters
$statutory = $operations.FederalRate + $operations.OtherTaxRate
$coreRevenueFields = 'Sports','Casino','Predictions','Other'
$expenseFields = 'Marketing','Technology','Overhead','DA','SBC','Capex','Access'

function Min-Decimal([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function Max-Decimal([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }

$q4 = [ordered]@{
    Revenue = $stub.FYRevenue - $interim.Revenue
    AdjEBITDA = $stub.FYAdjustedEBITDA - $interim.AdjustedEBITDA
    Sports = $stub.SportsHandle * $stub.SportsTake
    Casino = $stub.Casino; Predictions = $stub.Predictions
    Technology = $stub.Technology; Overhead = $stub.Overhead; DA = $stub.DA; SBC = $stub.SBC
    Capex = $stub.Capex; Access = $stub.Access
}
$q4.Other = $q4.Revenue - $q4.Sports - $q4.Casino - $q4.Predictions
$q4.EBIT = $q4.AdjEBITDA - $q4.DA - $q4.SBC
$stubGross = @{ Sports = $stub.SportsGross; Casino = $stub.CasinoGross; Predictions = $stub.PredictionsGross; Other = $stub.OtherGross }
$q4Gross = $zero
foreach ($field in $coreRevenueFields) { $q4Gross += $q4[$field] * $stubGross[$field] }
$q4.Marketing = $q4Gross - $q4.Technology - $q4.Overhead - $q4.EBIT
$shareDone = $stub.OctoberNovemberShare
$shareLeft = $one - $shareDone
$bridgeInterest = ($balance.TermOne * $balance.TermOneRate + $balance.TermTwo * $balance.TermTwoRate + ($balance.Revolver - $balance.Letters) * $operations.RevolverUndrawnFee) * [decimal]2 / [decimal]12
$bridgeEarnings = $q4.EBIT * $shareDone - $bridgeInterest - $stub.CashTax * $shareDone
$bridgeCash = $bridgeEarnings + ($q4.DA + $q4.SBC - $q4.Capex - $q4.Access) * $shareDone + $stub.WCRelease - $stub.Withholding - $stub.Buybacks + $stub.OtherCashMovement
$valuationCash = $balance.Cash + $bridgeCash
$excessCash = $valuationCash - $operations.MinimumCash
$investmentValue = $balance.Investments - $balance.UnfundedInvestments
$excessAssets = $excessCash + $investmentValue
$openingNoncashCurrentAssets = $balance.Receivables + $balance.Prepaid
$openingCurrentOperatingLiabs = $balance.Payables + $balance.OtherCurrent + $stub.WCRelease
$openWorkingCapital = $openingNoncashCurrentAssets - $openingCurrentOperatingLiabs
$openingFixed = $balance.Property + $balance.Intangibles + ($q4.Capex + $q4.Access - $q4.DA) * $shareDone
$otherOperatingAssets = $balance.Restricted + $balance.Goodwill + $balance.LeaseAssets + $balance.Deposits
$otherOperatingLiabilities = $balance.LeaseLiability + $balance.LongTax + $balance.OtherLong
$userFundingGap = $balance.UsersLiability - $balance.UsersCash
$openingOperatingAssets = $operations.MinimumCash + $openingNoncashCurrentAssets + $openingFixed + $otherOperatingAssets + $balance.UsersCash
$openingOperatingLiabilities = $openingCurrentOperatingLiabs + $otherOperatingLiabilities + $balance.UsersLiability
$openingEquity = $openingOperatingAssets - $openingOperatingLiabilities - $faceDebt
$equityBridgeCheck = $balance.BookEquity + $bridgeEarnings + $q4.SBC * $shareDone - $stub.Withholding - $stub.Buybacks + $stub.OtherCashMovement - $excessCash - $balance.Investments - ($faceDebt - $balance.DebtCarrying)
if ([math]::Abs($openingEquity - $equityBridgeCheck) -gt [decimal]0.000001) { throw 'Opening balance sheet does not reconcile.' }

$interimPredictionVolume = $zero
foreach ($bar in $predictionVolumeBars) { $interimPredictionVolume += $bar / [decimal]12 }
$baseFiscal = [ordered]@{
    Sports = $interim.SportsRevenue - $interim.PredictionRevenue + $q4.Sports
    Casino = $interim.Casino + $q4.Casino
    Predictions = $interim.PredictionRevenue + $q4.Predictions
    Other = $interim.Other + $q4.Other
    SportsVolume = $interim.SportsVolume - $interimPredictionVolume + $stub.SportsHandle
}
if ($baseFiscal.Sports + $baseFiscal.Casino + $baseFiscal.Predictions + $baseFiscal.Other -ne $stub.FYRevenue) { throw 'FY2026 product revenue does not reconcile.' }

function Get-FiscalForecast($s) {
    $handle = $baseFiscal.SportsVolume
    $casinoVolume = [decimal]100
    $casinoYield = [decimal]1
    $other = $baseFiscal.Other
    $eventVolume = [decimal]$s.PredictionInitial
    for ($i = 0; $i -lt 10; $i++) {
        $handle *= $one + [decimal]$s.SportsGrowth[$i] / $bps
        $casinoVolume *= $one + [decimal]$s.CasinoGrowth[$i] / $bps
        $casinoYield *= $one + [decimal]$s.CasinoYield[$i] / $bps
        $other *= $one + [decimal]$s.OtherGrowth[$i] / $bps
        $eventVolume *= $one + [decimal]$s.PredictionGrowth[$i] / $bps
        $row = [ordered]@{
            Year = 2027 + $i; SportsVolume = $handle; SportsTake = [decimal]$s.SportsTake[$i] / $bps
            CasinoVolume = $casinoVolume; CasinoYield = $casinoYield * [decimal]100
            PredictionVolume = $eventVolume; PredictionTake = [decimal]$s.PredictionTake[$i] / $bps
            Casino = $baseFiscal.Casino * $casinoVolume * $casinoYield / [decimal]100; Other = $other
        }
        $row.Sports = $handle * $row.SportsTake
        $row.Predictions = $eventVolume * $row.PredictionTake
        $core = $row.Sports + $row.Casino + $row.Other
        $row.Revenue = $core + $row.Predictions
        $row.Marketing = $core * [decimal]$s.CoreMarketing[$i] / $bps + [decimal]$s.PredictionMarketing[$i]
        $row.Technology = $core * [decimal]$s.CoreTech[$i] / $bps + [decimal]0.70 * [decimal]$s.PredictionSupport[$i]
        $row.Overhead = $core * [decimal]$s.CoreOverhead[$i] / $bps + [decimal]0.30 * [decimal]$s.PredictionSupport[$i]
        foreach ($field in 'DA','SBC','Capex','Access') { $row[$field] = $row.Revenue * [decimal]$s[$field][$i] / $bps }
        $row.GrossRatios = @{
            Sports = [decimal]$s.SportsGross[$i] / $bps; Casino = [decimal]$s.CasinoGross[$i] / $bps
            Predictions = [decimal]$s.PredictionGross[$i] / $bps; Other = [decimal]0.50
        }
        $row.Gross = $row.Sports * $row.GrossRatios.Sports + $row.Casino * $row.GrossRatios.Casino + $row.Predictions * $row.GrossRatios.Predictions + $row.Other * $row.GrossRatios.Other
        $row.EBIT = $row.Gross - $row.Marketing - $row.Technology - $row.Overhead
        [pscustomobject]$row
    }
}

function Get-AnnualPeriods($fiscals) {
    for ($i = 0; $i -lt 10; $i++) {
        $current = $fiscals[$i]
        $row = [ordered]@{ Period = $i + 1; End = $valuationDate.AddYears($i + 1); Revenue = $zero; Gross = $zero }
        foreach ($field in $coreRevenueFields) {
            $priorAmount = $q4[$field] * $shareLeft
            $priorRatio = $stubGross[$field]
            if ($i -gt 0) {
                $priorAmount = $fiscals[$i-1].$field * $december[$field]
                $priorRatio = $fiscals[$i-1].GrossRatios[$field]
            }
            $currentAmount = $current.$field * ($one - $december[$field])
            $row[$field] = $priorAmount + $currentAmount
            $row.Revenue += $row[$field]
            $row.Gross += $priorAmount * $priorRatio + $currentAmount * $current.GrossRatios[$field]
        }
        foreach ($field in $expenseFields) {
            $priorAmount = $q4[$field] * $shareLeft
            if ($i -gt 0) { $priorAmount = $fiscals[$i-1].$field * $december[$field] }
            $row[$field] = $priorAmount + $current.$field * ($one - $december[$field])
        }
        [pscustomobject]$row
    }
}

function Get-YearShareAfter([datetime]$start, [datetime]$end, [datetime]$eventDate) {
    if ($eventDate -le $start) { return $one }
    if ($eventDate -ge $end) { return $zero }
    return [decimal]($end - $eventDate).Days / [decimal]($end - $start).Days
}

function Get-Valuation($s, $annual, [decimal]$discountRate, [bool]$noNewDebt, [bool]$holdRatios) {
    $periods = @()
    $priorDebt = $faceDebt
    $priorEquity = $openingEquity
    $fixedAssets = $openingFixed
    $priorOperatingCash = $operations.MinimumCash
    $priorWC = $openWorkingCapital
    $remainingOtherOpLiabs = $otherOperatingLiabilities
    $cumulativeDiscretionaryDebt = $zero
    $previousSales = $operations.BaseTtmRevenue
    $priorDate = $valuationDate
    $factor = $one
    $pvExplicit = $zero
    $oldFederalNol = $operations.FederalPre2018Nol
    $federalNol = $operations.FederalNol
    $stateNol = $operations.StateNol
    $fedCredits = $operations.FederalCredits
    $stateCredits = $operations.StateCredits
    foreach ($period in $annual) {
        $i = $period.Period - 1
        $sales = $period.Revenue
        $overhead = $period.Overhead
        $ebit = $period.Gross - $period.Marketing - $period.Technology - $overhead
        $da = $period.DA
        $capex = $period.Capex
        $wcRatio = [decimal]$s.WorkingCapital[$i] / $bps
        $minimumCash = $operations.MinimumCash + (Max-Decimal $zero ($sales - $operations.BaseTtmRevenue)) * $operations.IncrementalCashRatio
        $eventWorkingCapital = $period.Predictions * [decimal]0.125
        $wc = $sales * $wcRatio + $eventWorkingCapital
        if ($holdRatios -and $period.Period -gt $operations.PreFadeYear) {
            $reference = $periods[$operations.PreFadeYear - 1]
            $fixedMarginEbit = $sales * $reference.Margin
            $overhead += $ebit - $fixedMarginEbit
            $ebit = $fixedMarginEbit
            $da = $sales * $reference.DA / $reference.Revenue
            $capex = $sales * $reference.Capex / $reference.Revenue
            $wc = $sales * $reference.TotalWorkingCapital / $reference.Revenue - $minimumCash
            $wcRatio = ($wc - $eventWorkingCapital) / $sales
        }
        $wcInvestment = $wc - $priorWC + $minimumCash - $priorOperatingCash
        $contingentSettlement = $operations.ContingentSettlement[$i]
        $otherInvestment = $period.Access + $contingentSettlement
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment

        $convertRefinancedShare = Get-YearShareAfter $priorDate $period.End $convertMaturity
        $firstTermRefinancedShare = Get-YearShareAfter $priorDate $period.End $termB1Maturity
        $secondTermRefinancedShare = Get-YearShareAfter $priorDate $period.End $termB2Maturity
        $termOneInterest = $balance.TermOne * ($balance.TermOneRate * ($one - $firstTermRefinancedShare) + $s.TermRefiRate * $firstTermRefinancedShare)
        $termTwoInterest = $balance.TermTwo * ($balance.TermTwoRate * ($one - $secondTermRefinancedShare) + $s.TermRefiRate * $secondTermRefinancedShare)
        $undrawn = $balance.Revolver - $balance.Letters - (Max-Decimal $zero $cumulativeDiscretionaryDebt)
        $interest = $termOneInterest + $termTwoInterest + [decimal]$s.RefinanceConvert * $s.ConvertRate * $convertRefinancedShare + $cumulativeDiscretionaryDebt * $s.IncrementalRate + $undrawn * $operations.RevolverUndrawnFee
        $netMaturityBorrowing = $zero
        if ($convertMaturity -gt $priorDate -and $convertMaturity -le $period.End) {
            $netMaturityBorrowing = [decimal]$s.RefinanceConvert - $balance.Convert
            $interest += [decimal]$s.RefinanceConvert * [decimal]$s.RefinanceFee / [decimal]100
        }

        $discretionaryDebt = $zero
        if (-not $noNewDebt) {
            $cap = Min-Decimal ([decimal]$s.IncrementalDebtCap) $maxUntriggeredDraw
            $discretionaryDebt = Min-Decimal ($leverage * $netInvestment) ($cap - $cumulativeDiscretionaryDebt)
            # Negative net investment can repay prior draws. Existing base debt is rolled separately.
            $discretionaryDebt = Max-Decimal $discretionaryDebt (-$cumulativeDiscretionaryDebt)
        }
        $borrow = $netMaturityBorrowing + $discretionaryDebt
        $debt = $priorDebt + $borrow

        $pretax = $ebit - $interest
        $positiveTaxBase = Max-Decimal $zero $pretax
        $oldNolUse = Min-Decimal $oldFederalNol $positiveTaxBase
        $oldFederalNol -= $oldNolUse
        $federalBase = $positiveTaxBase - $oldNolUse
        $nolUse = Min-Decimal $federalNol ($federalBase * $operations.FederalNolLimit)
        $federalNol -= $nolUse
        $stateNol = Max-Decimal $zero ($stateNol - $operations.StateNolAnnualExpiry)
        $stateNolUse = Min-Decimal $stateNol ($positiveTaxBase * $operations.StateNolLimit)
        $stateNol -= $stateNolUse
        $federalTax = ($federalBase - $nolUse) * $operations.FederalRate
        $otherTax = ($positiveTaxBase - $stateNolUse) * $operations.OtherTaxRate
        $federalCreditUsed = Min-Decimal (Min-Decimal $fedCredits $operations.FederalAnnualCredit) $federalTax
        $stateCreditUsed = Min-Decimal (Min-Decimal $stateCredits $operations.StateAnnualCredit) $otherTax
        $fedCredits -= $federalCreditUsed
        $stateCredits -= $stateCreditUsed
        $tax = Max-Decimal $operations.TaxFloor ($federalTax + $otherTax - $federalCreditUsed - $stateCreditUsed)
        $income = $pretax - $tax
        $owner = $income - $netInvestment + $borrow

        $fixedAssets += $capex + $period.Access - $da
        $remainingOtherOpLiabs -= $contingentSettlement
        if ($fixedAssets -lt $zero) { throw 'Fixed assets ran below zero.' }
        $currentOperatingAssets = $sales * $operations.NoncashCurrentAssetRatio + $eventWorkingCapital
        $currentOperatingLiabilities = $currentOperatingAssets - $wc
        $userCash = $balance.UsersCash * $sales / $operations.BaseTtmRevenue
        $userLiability = $userCash + $userFundingGap
        $assets = $minimumCash + $currentOperatingAssets + $userCash + $fixedAssets + $otherOperatingAssets
        $operatingLiabilities = $currentOperatingLiabilities + $userLiability + $remainingOtherOpLiabs
        $equity = $priorEquity + $income - $owner
        $balanceError = $assets - $operatingLiabilities - $debt - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.000001) { throw "Balance sheet does not balance in period $($period.Period)." }

        $factor /= $one + $discountRate
        $pvExplicit += $owner * $factor
        $periods += [pscustomobject]@{
            Period = $period.Period; End = $period.End; Revenue = $sales; Growth = $sales / $previousSales - $one
            Sports = $period.Sports; Casino = $period.Casino; Predictions = $period.Predictions; Other = $period.Other
            Gross = $period.Gross; Marketing = $period.Marketing; Technology = $period.Technology; Overhead = $overhead
            SBC = $period.SBC; EBIT = $ebit; Margin = $ebit / $sales; Interest = $interest; Tax = $tax; NetIncome = $income
            DA = $da; Capex = $capex; WcInvestment = $wcInvestment; OtherInvestment = $otherInvestment; NetInvestment = $netInvestment
            Borrowing = $borrow; Owner = $owner; DiscountFactor = $factor; PVOwner = $owner * $factor
            OpCash = $minimumCash; CurrentOpAssets = $currentOperatingAssets; UserCash = $userCash; Fixed = $fixedAssets; OtherOpAssets = $otherOperatingAssets; Assets = $assets
            CurrentOpLiabs = $currentOperatingLiabilities; UserLiabs = $userLiability; OtherOpLiabs = $remainingOtherOpLiabs
            OpLiabs = $operatingLiabilities; Debt = $debt; Equity = $equity; BalanceError = $balanceError
            WCRatio = $wcRatio; TotalWorkingCapital = $wc + $minimumCash
            FederalNolLeft = $oldFederalNol + $federalNol; StateNolLeft = $stateNol; DebtDrawn = $cumulativeDiscretionaryDebt + $discretionaryDebt
        }
        $priorDebt = $debt
        $priorEquity = $equity
        $priorOperatingCash = $minimumCash
        $priorWC = $wc
        $cumulativeDiscretionaryDebt += $discretionaryDebt
        $previousSales = $sales
        $priorDate = $period.End
    }

    $g = $s.G
    $rOnCapital = $discountRate
    if ($null -ne $s.R) { $rOnCapital = $s.R }
    if ($g -ge $discountRate) { throw 'Terminal growth must be below discount rate.' }
    $last = $periods[-1]
    $terminalRevenue = $last.Revenue * ($one + $g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalInterest = ($balance.TermOne + $balance.TermTwo) * $s.TermRefiRate + [decimal]$s.RefinanceConvert * $s.ConvertRate + $cumulativeDiscretionaryDebt * $s.IncrementalRate + ($balance.Revolver - $balance.Letters - $cumulativeDiscretionaryDebt) * $operations.RevolverUndrawnFee
    $terminalTax = (Max-Decimal $zero ($terminalEbit - $terminalInterest)) * $statutory
    $terminalNi = $terminalEbit - $terminalInterest - $terminalTax
    $terminalNopat = $terminalEbit * ($one - $statutory)
    $terminalInvestment = $g / $rOnCapital * $terminalNopat
    $terminalCapex = $terminalInvestment + $last.DA * ($one + $g) - $last.TotalWorkingCapital * $g - $last.OtherInvestment * ($one + $g)
    $rawTerminalBorrow = $leverage * $terminalInvestment
    $terminalBorrow = $zero
    if (-not $noNewDebt -and $s.IncrementalDebtCap -gt 0) {
        # Stable leverage funds growth of current debt, without assuming an uncommitted increase in debt intensity.
        $terminalBorrow = Min-Decimal $rawTerminalBorrow ($last.Debt * $g)
    }
    $terminalOwner = $terminalNi - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($discountRate - $g)
    $pvTerminal = $terminalValue * $factor
    $raw = ($pvExplicit + $pvTerminal + $excessAssets) / $shares
    $uncappedDifference = ($rawTerminalBorrow - $terminalBorrow) / ($discountRate - $g) * $factor / $shares
    return [pscustomobject]@{
        Periods = $periods; PVExplicit = $pvExplicit; TerminalRevenue = $terminalRevenue; TerminalEBIT = $terminalEbit
        TerminalInterest = $terminalInterest; TerminalTax = $terminalTax; TerminalNI = $terminalNi; TerminalNOPAT = $terminalNopat
        TerminalInvest = $terminalInvestment; TerminalCapex = $terminalCapex
        TerminalBorrow = $terminalBorrow; RawTerminalBorrow = $rawTerminalBorrow; TerminalRawImpliedDebt = $rawTerminalBorrow / $g
        TerminalOwner = $terminalOwner; TerminalValue = $terminalValue; PVTerminal = $pvTerminal
        R = $rOnCapital; G = $g; ReinvestmentRate = $g / $rOnCapital; Raw = $raw; Price = Max-Decimal $zero $raw
        UncappedTerminalPrice = $raw + $uncappedDifference
    }
}

function Write-Table($rows, [string[]]$fields, [string[]]$percentFields = @(), [int]$decimals = 1) {
    '| ' + ($fields -join ' | ') + ' |'
    '| ' + (($fields | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($row in $rows) {
        $cells = foreach ($field in $fields) {
            $v = $row.$field
            if ($field -in $percentFields) { '{0:P2}' -f $v }
            elseif ($v -is [datetime]) { $v.ToString('yyyy-MM-dd') }
            elseif ($v -is [decimal]) { $v.ToString("F$decimals", [cultureinfo]::InvariantCulture) }
            else { $v }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

"Known check: $known; rate: $rate; invested capital: $investedCapital; leverage: $leverage; shares: $shares"
"Q4 revenue: $($q4.Revenue); adjusted EBITDA: $($q4.AdjEBITDA); EBIT: $($q4.EBIT); marketing: $($q4.Marketing)"
"FY2026 forecast anchors: Sportsbook handle $($baseFiscal.SportsVolume); Sportsbook revenue $($baseFiscal.Sports); iGaming $($baseFiscal.Casino); Predictions $($baseFiscal.Predictions); Other $($baseFiscal.Other)"
"October-November EBIT: $($q4.EBIT * $shareDone); interest and fees: $bridgeInterest; cash tax: $($stub.CashTax * $shareDone); change in unrestricted cash: $bridgeCash; cash at valuation: $valuationCash; excess cash: $excessCash; investment credit: $investmentValue; excess assets: $excessAssets"
"Opening assets: $openingOperatingAssets; operating liabilities: $openingOperatingLiabilities; debt: $faceDebt; operating equity: $openingEquity; corporate WC: $openWorkingCapital; PP&E and intangibles: $openingFixed"
"Fixed other operating assets: $otherOperatingAssets; fixed other operating liabilities: $otherOperatingLiabilities; user funding gap: $userFundingGap"

$history = @(
    @{ Date = 'FY2023'; Debt = [decimal]1253.760; Warrants = [decimal]63.568; Equity = [decimal]840.306; Cash = [decimal]1270.503; Investments = [decimal]10.280; EBIT = [decimal]-789.225 }
    @{ Date = 'FY2024'; Debt = [decimal]1256.429; Warrants = [decimal]22.033; Equity = [decimal]1010.626; Cash = [decimal]788.287; Investments = [decimal]13.200; EBIT = [decimal]-608.999 }
    @{ Date = 'FY2025'; Debt = [decimal]1835.640; Warrants = [decimal]0; Equity = [decimal]631.461; Cash = [decimal]1127.545; Investments = [decimal]18.938; EBIT = [decimal]-15.817 }
    @{ Date = 'TTM Sep2026'; Debt = $balance.DebtCarrying; Warrants = [decimal]0; Equity = $balance.BookEquity; Cash = $balance.Cash; Investments = $balance.Investments; EBIT = [decimal]-403.696 }
)
foreach ($item in $history) {
    $capital = $item.Debt + $item.Warrants + $item.Equity - (Max-Decimal $zero ($item.Cash - $operations.MinimumCash)) - $item.Investments
    'Historical closing-capital ROIC {0}: {1:P2}; operating capital {2:F3}' -f $item.Date, ($item.EBIT / $capital), $capital
}

$outputRows = @()
$total = $zero
$probability = $zero
foreach ($id in 'A','B','C','D') {
    $s = $scenarios[$id]
    $fiscal = @(Get-FiscalForecast $s)
    $annual = @(Get-AnnualPeriods $fiscal)
    $base = Get-Valuation $s $annual $rate $false $false
    $down = Get-Valuation $s $annual ($rate - [decimal]0.01) $false $false
    $up = Get-Valuation $s $annual ($rate + [decimal]0.01) $false $false
    $noDebt = Get-Valuation $s $annual $rate $true $false
    $held = Get-Valuation $s $annual $rate $false $true
    $total += $base.Price * $s.Probability
    $probability += $s.Probability
    "`n## $id $($s.Name)"
    Write-Table $fiscal @('Year','SportsVolume','SportsTake','CasinoVolume','CasinoYield','PredictionVolume','PredictionTake','Other') @('SportsTake','PredictionTake')
    Write-Table $base.Periods @('Period','Sports','Casino','Predictions','Other','Revenue','Growth','Gross','Marketing','Technology','Overhead','SBC','EBIT','Margin','Interest','Tax','NetIncome') @('Growth','Margin')
    Write-Table $base.Periods @('Period','DA','Capex','WcInvestment','OtherInvestment','NetInvestment','Borrowing','Owner','PVOwner')
    $bsFields = @('Period','OpCash','CurrentOpAssets','UserCash','Fixed','OtherOpAssets','Assets','CurrentOpLiabs','UserLiabs','OtherOpLiabs','OpLiabs','Debt','Equity')
    if ($Output -eq 'Report') { $bsFields = @('Period','OpCash','CurrentOpAssets','UserCash','Fixed','Assets','CurrentOpLiabs','UserLiabs','OpLiabs','Debt','Equity') }
    Write-Table $base.Periods $bsFields
    Write-Table @($base) @('R','G','ReinvestmentRate','TerminalRevenue','TerminalEBIT','TerminalInterest','TerminalTax','TerminalNI','TerminalNOPAT','TerminalInvest','TerminalBorrow','RawTerminalBorrow','TerminalOwner','TerminalValue','PVExplicit','PVTerminal','Raw','Price','UncappedTerminalPrice') @('R','G','ReinvestmentRate') 2
    $last = $base.Periods[-1]
    'P10 gross margin {0:P2}; marketing {1:P2}; product and tech {2:P2}; G&A {3:P2}; capex {4:P2}; D&A {5:P2}; implied P11 capex {6:F2} ({7:P2}); debt implied by uncapped terminal borrowing {8:F2}' -f ($last.Gross/$last.Revenue),($last.Marketing/$last.Revenue),($last.Technology/$last.Revenue),($last.Overhead/$last.Revenue),($last.Capex/$last.Revenue),($last.DA/$last.Revenue),$base.TerminalCapex,($base.TerminalCapex/$base.TerminalRevenue),$base.TerminalRawImpliedDebt
    'FY2027 revenue {0:F2}; EBIT {1:F2}; EBITDA before SBC {2:F2}; Dec26 and Jan-Nov27 revenue {3:F2} and {4:F2}; federal NOL at end {5:F2}; state NOL at end {6:F2}' -f $fiscal[0].Revenue,$fiscal[0].EBIT,($fiscal[0].EBIT+$fiscal[0].DA+$fiscal[0].SBC),($q4.Revenue*$shareLeft),($base.Periods[0].Revenue-$q4.Revenue*$shareLeft),$base.Periods[-1].FederalNolLeft,$base.Periods[-1].StateNolLeft
    $outputRows += [pscustomobject]@{ ID = $id; Probability = $s.Probability; Base = $base.Price; Raw = $base.Raw; Minus100 = $down.Price; Plus100 = $up.Price; NoNewBorrowing = $noDebt.Price; PreFadeRatios = $held.Price }
}

$e = $scenarios.E
$recoveryAssets = [decimal]$e.CashAtDistress + $balance.Receivables * $e.ReceivablesRecovery + $balance.Prepaid * $e.PrepaidsRecovery + $balance.Property * $e.PPERecovery + $balance.Intangibles * $e.IntangiblesRecovery + $balance.Deposits * $e.DepositsRecovery + $balance.Investments * $e.EquityInvestmentRecovery
$rawRecovery = $recoveryAssets - $faceDebt - [decimal]$e.ClaimsAndCostsBeyondDebt
$recoveryFactor = $one
for ($i = 0; $i -lt $e.RecoveryPeriod; $i++) { $recoveryFactor /= $one + $rate }
$eRaw = $rawRecovery * $recoveryFactor / $shares
$ePrice = Max-Decimal $zero $eRaw
$total += $ePrice * $e.Probability
$probability += $e.Probability
if ($probability -ne $one) { throw 'Weigh probabilities do not sum to one.' }
"`nE realizable assets: $recoveryAssets; debt: $faceDebt; additional claims and costs: $($e.ClaimsAndCostsBeyondDebt); raw residual: $rawRecovery; unfloored discounted per share: $eRaw; floored per share: $ePrice"
$outputRows += [pscustomobject]@{ ID = 'E'; Probability = $e.Probability; Base = $ePrice; Raw = $eRaw; Minus100 = $ePrice; Plus100 = $ePrice; NoNewBorrowing = 'n/a'; PreFadeRatios = 'n/a' }
Write-Table $outputRows @('ID','Probability','Base','Raw','Minus100','Plus100','NoNewBorrowing','PreFadeRatios') @() 2
'Probability-weighted Class A value: {0:F4}' -f $total
