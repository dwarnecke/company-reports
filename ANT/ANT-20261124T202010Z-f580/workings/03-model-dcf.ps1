# Anthropic (ANT) probability-outcome owner-cash-flow valuation
# Valuation date: 2026-11-24
# Units: USD millions except per-share values, ratios and share count (millions)
# All valuation arithmetic is [decimal]. Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------------------
# Inputs
# -------------------------------
[decimal]$Treasury10Y = [decimal]'0.0492'                 # U.S. Treasury, 2026-11-23
[decimal]$EquityRiskPremium = [decimal]'0.0441'           # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$BaseDiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = [decimal]'0.0400'               # 2.0% real GDP + 2.0% PCE inflation
[decimal]$DilutedShares = [decimal]'17616.773420'          # gross fully diluted shares, millions
[decimal]$CashAndShortInvestments = [decimal]'232351'      # pro forma as adjusted
[decimal]$MinimumOperatingCash = [decimal]'35000'          # judgment
[decimal]$ExcessAssets = $CashAndShortInvestments - $MinimumOperatingCash

[decimal]$OpeningFinanceDebt = [decimal]'1674'
[decimal]$ProFormaEquity = [decimal]'128887'
[decimal]$DebtShare = $OpeningFinanceDebt / ($OpeningFinanceDebt + $ProFormaEquity)
[decimal]$DebtInterestRate = [decimal]'0.066'               # finance lease weighted-average discount rate

[decimal]$NormalizedTaxRate = [decimal]'0.25'              # 21% federal plus 4% state/foreign judgment
[decimal]$OpeningFederalNol = [decimal]'8200'
[decimal]$OpeningTaxCredits = [decimal]'999'                # $656m federal + $343m California R&D credits

# Normalized operating opening balance sheet at 2026-09-30, after removing excess cash and
# reclassifying Amazon rollover notes as equity-equivalent because their shares are in the denominator.
[decimal]$OpeningOperatingCash = [decimal]'35000'
[decimal]$OpeningAccountsReceivable = [decimal]'7892'
[decimal]$OpeningPrepaids = [decimal]'1283'
[decimal]$OpeningCurrentOperatingLiabilities = [decimal]'11322' # 9,426 - 349 finance lease + 274 + 1,971
[decimal]$OpeningNetPpe = [decimal]'3061'
[decimal]$OpeningNetOtherOperatingAssets = [decimal]'7054' # restricted cash + operating ROU + goodwill + other assets, net of noncurrent operating liabilities
[decimal]$OpeningOperatingWorkingCapital = $OpeningOperatingCash + $OpeningAccountsReceivable + $OpeningPrepaids - $OpeningCurrentOperatingLiabilities
[decimal]$OpeningOperatingEquity = $OpeningOperatingCash + $OpeningAccountsReceivable + $OpeningPrepaids + $OpeningNetPpe + $OpeningNetOtherOperatingAssets - $OpeningCurrentOperatingLiabilities - $OpeningFinanceDebt

[decimal]$Microsoft2026Revenue = [decimal]'331839'
[decimal]$Microsoft2026OperatingIncome = [decimal]'155237'
[decimal]$Microsoft2026TaxRate = [decimal]'32185' / [decimal]'165934'
[decimal]$Microsoft2026EndingCapital = [decimal]'442387' + [decimal]'40294' - [decimal]'76843'
[decimal]$Microsoft2025EndingCapital = [decimal]'343479' + [decimal]'43151' - [decimal]'94565'
[decimal]$MicrosoftAverageCapital = ($Microsoft2026EndingCapital + $Microsoft2025EndingCapital) / [decimal]'2'
[decimal]$Microsoft2026Nopat = $Microsoft2026OperatingIncome * ([decimal]'1' - $Microsoft2026TaxRate)
[decimal]$Microsoft2026Roic = $Microsoft2026Nopat / $MicrosoftAverageCapital
[decimal]$AnthropicTtmOperatingLoss = [decimal]'-4096'
[decimal]$AnthropicGrossBookRoic = $AnthropicTtmOperatingLoss / ($ProFormaEquity + $OpeningFinanceDebt)

function D([string]$text) { return [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture) }
function Decimal-Array([string[]]$values) {
    $result = @()
    foreach ($value in $values) { $result += (D $value) }
    return ,$result
}

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Frontier compounding'; Probability=(D '0.30'); R=(D '0.20'); PreFadeYear=5
        P1Consumption=(D '96000'); P1Subscription=(D '24000')
        ConsumptionGrowth=Decimal-Array @('0','0.55','0.40','0.30','0.23','0.18','0.14','0.10','0.08','0.06')
        SubscriptionGrowth=Decimal-Array @('0','0.50','0.42','0.35','0.28','0.22','0.17','0.13','0.09','0.06')
        OperatingMargin=Decimal-Array @('0.05','0.15','0.25','0.35','0.40','0.39','0.38','0.37','0.36','0.35')
        SbcRatio=Decimal-Array @('0.10','0.09','0.08','0.07','0.06','0.055','0.05','0.045','0.0425','0.04')
        DaRatio=Decimal-Array @('0.03','0.04','0.05','0.06','0.07','0.075','0.08','0.08','0.08','0.08')
        CapexRatio=Decimal-Array @('0.12','0.15','0.16','0.16','0.14','0.12','0.10','0.09','0.08','0.08')
        OtherReinvestmentRatio=Decimal-Array @('0.12','0.12','0.10','0.09','0.08','0.07','0.06','0.055','0.05','0.05')
        ExCashNwcRatio=Decimal-Array @('-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05')
        ArDays=(D '45'); PrepaidRatio=(D '0.02')
    },
    [pscustomobject]@{
        Id='O2'; Name='Enterprise control'; Probability=(D '0.25'); R=(D '0.15'); PreFadeYear=5
        P1Consumption=(D '70000'); P1Subscription=(D '35000')
        ConsumptionGrowth=Decimal-Array @('0','0.35','0.25','0.20','0.16','0.13','0.10','0.08','0.06','0.055')
        SubscriptionGrowth=Decimal-Array @('0','0.45','0.35','0.28','0.22','0.18','0.14','0.11','0.08','0.055')
        OperatingMargin=Decimal-Array @('0.02','0.10','0.20','0.30','0.35','0.34','0.33','0.32','0.31','0.30')
        SbcRatio=Decimal-Array @('0.10','0.09','0.08','0.07','0.065','0.06','0.055','0.0525','0.05','0.05')
        DaRatio=Decimal-Array @('0.03','0.04','0.05','0.06','0.065','0.07','0.07','0.07','0.07','0.07')
        CapexRatio=Decimal-Array @('0.10','0.13','0.14','0.13','0.11','0.10','0.09','0.08','0.07','0.07')
        OtherReinvestmentRatio=Decimal-Array @('0.10','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.04')
        ExCashNwcRatio=Decimal-Array @('-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04')
        ArDays=(D '50'); PrepaidRatio=(D '0.02')
    },
    [pscustomobject]@{
        Id='O3'; Name='Commodity supplier'; Probability=(D '0.20'); R=$BaseDiscountRate; PreFadeYear=5
        P1Consumption=(D '72000'); P1Subscription=(D '18000')
        ConsumptionGrowth=Decimal-Array @('0','0.25','0.20','0.16','0.13','0.10','0.08','0.07','0.06','0.05')
        SubscriptionGrowth=Decimal-Array @('0','0.20','0.18','0.15','0.12','0.10','0.08','0.07','0.06','0.05')
        OperatingMargin=Decimal-Array @('-0.05','0','0.08','0.16','0.20','0.19','0.18','0.17','0.16','0.15')
        SbcRatio=Decimal-Array @('0.11','0.10','0.09','0.08','0.075','0.07','0.065','0.06','0.06','0.06')
        DaRatio=Decimal-Array @('0.03','0.04','0.05','0.06','0.065','0.065','0.06','0.06','0.06','0.06')
        CapexRatio=Decimal-Array @('0.08','0.10','0.11','0.11','0.09','0.08','0.07','0.065','0.06','0.06')
        OtherReinvestmentRatio=Decimal-Array @('0.08','0.08','0.07','0.06','0.05','0.045','0.04','0.035','0.03','0.03')
        ExCashNwcRatio=Decimal-Array @('0','0','0','0','0','0','0','0','0','0')
        ArDays=(D '55'); PrepaidRatio=(D '0.02')
    },
    [pscustomobject]@{
        Id='O4'; Name='Safety brake'; Probability=(D '0.10'); R=$BaseDiscountRate; PreFadeYear=5
        P1Consumption=(D '52500'); P1Subscription=(D '22500')
        ConsumptionGrowth=Decimal-Array @('0','0.15','0.12','0.10','0.08','0.07','0.06','0.055','0.05','0.045')
        SubscriptionGrowth=Decimal-Array @('0','0.18','0.14','0.11','0.09','0.08','0.07','0.06','0.05','0.045')
        OperatingMargin=Decimal-Array @('-0.15','-0.08','0','0.10','0.15','0.14','0.13','0.12','0.11','0.10')
        SbcRatio=Decimal-Array @('0.12','0.11','0.10','0.09','0.08','0.075','0.07','0.07','0.07','0.07')
        DaRatio=Decimal-Array @('0.03','0.04','0.05','0.06','0.07','0.07','0.07','0.07','0.07','0.07')
        CapexRatio=Decimal-Array @('0.10','0.13','0.14','0.13','0.11','0.09','0.08','0.075','0.07','0.07')
        OtherReinvestmentRatio=Decimal-Array @('0.12','0.12','0.10','0.08','0.07','0.06','0.05','0.045','0.04','0.04')
        ExCashNwcRatio=Decimal-Array @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02')
        ArDays=(D '60'); PrepaidRatio=(D '0.02')
    },
    [pscustomobject]@{
        Id='O5'; Name='Capacity retrenchment'; Probability=(D '0.10'); R=$BaseDiscountRate; PreFadeYear=6
        P1Consumption=(D '48000'); P1Subscription=(D '12000')
        ConsumptionGrowth=Decimal-Array @('0','-0.05','0','0.05','0.07','0.07','0.06','0.05','0.045','0.04')
        SubscriptionGrowth=Decimal-Array @('0','0','0.03','0.05','0.06','0.06','0.05','0.045','0.04','0.04')
        OperatingMargin=Decimal-Array @('-0.40','-0.30','-0.20','-0.10','0','0.08','0.07','0.06','0.055','0.05')
        SbcRatio=Decimal-Array @('0.13','0.12','0.11','0.10','0.09','0.085','0.08','0.08','0.08','0.08')
        DaRatio=Decimal-Array @('0.04','0.06','0.08','0.10','0.10','0.09','0.08','0.07','0.06','0.06')
        CapexRatio=Decimal-Array @('0.15','0.20','0.22','0.20','0.15','0.10','0.08','0.07','0.06','0.06')
        OtherReinvestmentRatio=Decimal-Array @('0.20','0.20','0.18','0.15','0.12','0.08','0.06','0.05','0.04','0.04')
        ExCashNwcRatio=Decimal-Array @('0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03')
        ArDays=(D '65'); PrepaidRatio=(D '0.02')
    }
)

function Min-Decimal([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a } return $b }
function Max-Decimal([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a } return $b }

function Invoke-Valuation {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][decimal]$DiscountRate,
        [bool]$AllowNewBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$consumption = $Outcome.P1Consumption
    [decimal]$subscription = $Outcome.P1Subscription
    [decimal]$debt = $OpeningFinanceDebt
    [decimal]$equity = $OpeningOperatingEquity
    [decimal]$netPpe = $OpeningNetPpe
    [decimal]$netOtherAssets = $OpeningNetOtherOperatingAssets
    [decimal]$priorOperatingWorkingCapital = $OpeningOperatingWorkingCapital
    [decimal]$nol = $OpeningFederalNol
    [decimal]$credits = $OpeningTaxCredits
    [decimal]$discountAccumulator = [decimal]'1'
    [decimal]$pvCashFlows = [decimal]'0'
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        if ($period -gt 1) {
            $consumption *= ([decimal]'1' + [decimal]$Outcome.ConsumptionGrowth[$i])
            $subscription *= ([decimal]'1' + [decimal]$Outcome.SubscriptionGrowth[$i])
        }
        [decimal]$revenue = $consumption + $subscription

        $ratioIndex = $i
        if ($HoldPreFadeRatios -and $period -gt [int]$Outcome.PreFadeYear) {
            $ratioIndex = [int]$Outcome.PreFadeYear - 1
        }
        [decimal]$margin = [decimal]$Outcome.OperatingMargin[$ratioIndex]
        [decimal]$daRatio = [decimal]$Outcome.DaRatio[$ratioIndex]
        [decimal]$capexRatio = [decimal]$Outcome.CapexRatio[$ratioIndex]
        [decimal]$nwcRatio = [decimal]$Outcome.ExCashNwcRatio[$ratioIndex]
        [decimal]$sbcRatio = [decimal]$Outcome.SbcRatio[$i]
        [decimal]$otherRatio = [decimal]$Outcome.OtherReinvestmentRatio[$i]

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$cashOperatingCost = $revenue - $operatingIncome - $sbc
        [decimal]$interest = $debt * $DebtInterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = [decimal]'0'
        if ($pretaxIncome -gt [decimal]'0') {
            [decimal]$nolUsed = Min-Decimal $pretaxIncome $nol
            $nol -= $nolUsed
            [decimal]$taxableIncome = $pretaxIncome - $nolUsed
            [decimal]$grossTax = $taxableIncome * $NormalizedTaxRate
            [decimal]$creditUsed = Min-Decimal $grossTax $credits
            $credits -= $creditUsed
            $tax = $grossTax - $creditUsed
        }
        [decimal]$netIncome = $pretaxIncome - $tax

        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$otherReinvestment = $revenue * $otherRatio
        [decimal]$operatingCash = Max-Decimal $MinimumOperatingCash ($revenue * [decimal]'0.03')
        [decimal]$accountsReceivable = $revenue * [decimal]$Outcome.ArDays / [decimal]'365'
        [decimal]$prepaids = $revenue * [decimal]$Outcome.PrepaidRatio
        [decimal]$exCashNwc = $revenue * $nwcRatio
        [decimal]$currentOperatingLiabilities = $accountsReceivable + $prepaids - $exCashNwc
        [decimal]$operatingWorkingCapital = $operatingCash + $exCashNwc
        [decimal]$workingCapitalInvestment = $operatingWorkingCapital - $priorOperatingWorkingCapital
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = [decimal]'0'
        if ($AllowNewBorrowing) { $netBorrowing = $DebtShare * $netInvestment }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $netPpe += ($capex - $da)
        $netOtherAssets += $otherReinvestment
        $debt += $netBorrowing
        $equity += ($netIncome - $ownerCashFlow)
        $priorOperatingWorkingCapital = $operatingWorkingCapital

        [decimal]$netPresentedAssets = $operatingCash + $accountsReceivable + $prepaids + $netPpe + $netOtherAssets
        [decimal]$liabilitiesAndEquity = $currentOperatingLiabilities + $debt + $equity
        [decimal]$balanceCheck = $netPresentedAssets - $liabilitiesAndEquity

        $discountAccumulator *= ([decimal]'1' + $DiscountRate)
        [decimal]$discountFactor = [decimal]'1' / $discountAccumulator
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvCashFlows += $presentValue

        $rows += [pscustomobject]@{
            Period=$period; Consumption=$consumption; Subscription=$subscription; Revenue=$revenue
            OperatingMargin=$margin; OperatingIncome=$operatingIncome; Sbc=$sbc; CashOperatingCost=$cashOperatingCost
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; Da=$da; Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PresentValue=$presentValue
            OperatingCash=$operatingCash; AccountsReceivable=$accountsReceivable; Prepaids=$prepaids
            CurrentOperatingLiabilities=$currentOperatingLiabilities; NetPpe=$netPpe
            NetOtherOperatingAssets=$netOtherAssets; Debt=$debt; Equity=$equity; BalanceCheck=$balanceCheck
        }
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = [decimal]$last.Revenue * ([decimal]'1' + $TerminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * [decimal]$last.OperatingMargin
    [decimal]$period11Nopat = $period11OperatingIncome * ([decimal]'1' - $NormalizedTaxRate)
    [decimal]$returnOnNewCapital = [decimal]$Outcome.R
    if ($Outcome.Id -in @('O3','O4','O5')) { $returnOnNewCapital = $DiscountRate }
    [decimal]$period11NetInvestment = ($TerminalGrowth / $returnOnNewCapital) * $period11Nopat
    [decimal]$period11Interest = [decimal]$last.Debt * $DebtInterestRate
    [decimal]$period11PretaxIncome = $period11OperatingIncome - $period11Interest
    [decimal]$period11Tax = [decimal]'0'
    if ($period11PretaxIncome -gt [decimal]'0') { $period11Tax = $period11PretaxIncome * $NormalizedTaxRate }
    [decimal]$period11NetIncome = $period11PretaxIncome - $period11Tax
    [decimal]$terminalDebtShare = [decimal]'0'
    if ($AllowNewBorrowing) { $terminalDebtShare = $DebtShare }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $terminalDebtShare * $period11NetInvestment
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $discountAccumulator
    [decimal]$unflooredEquityValue = $pvCashFlows + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = Max-Decimal ([decimal]'0') $unflooredEquityValue
    [decimal]$unflooredPerShare = $unflooredEquityValue / $DilutedShares
    [decimal]$perShare = $equityValue / $DilutedShares

    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$rows
        DiscountRate=$DiscountRate; R=$returnOnNewCapital; ReinvestmentShareOfNopat=$TerminalGrowth/$returnOnNewCapital
        Period11Revenue=$period11Revenue; Period11OperatingIncome=$period11OperatingIncome
        Period11Nopat=$period11Nopat; Period11NetInvestment=$period11NetInvestment
        Period11NetIncome=$period11NetIncome; Period11OwnerCashFlow=$period11OwnerCashFlow
        PvExplicit=$pvCashFlows; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

# Known-calculation check: $100 discounted for two periods at 10% = $82.644628...
[decimal]$checkAccumulator = [decimal]'1'
$checkAccumulator *= [decimal]'1.10'
$checkAccumulator *= [decimal]'1.10'
[decimal]$knownCheck = [decimal]'100' / $checkAccumulator
if (($knownCheck -lt [decimal]'82.6446') -or ($knownCheck -gt [decimal]'82.6447')) { throw 'Repeated-multiplication discount check failed.' }

$BaseResults = @()
$SensitivityRows = @()
[decimal]$ProbabilitySum = [decimal]'0.05'
foreach ($outcome in $Outcomes) {
    $ProbabilitySum += [decimal]$outcome.Probability
    $base = Invoke-Valuation -Outcome $outcome -DiscountRate $BaseDiscountRate -AllowNewBorrowing $true -HoldPreFadeRatios $false
    $minus100 = Invoke-Valuation -Outcome $outcome -DiscountRate ($BaseDiscountRate - [decimal]'0.01') -AllowNewBorrowing $true -HoldPreFadeRatios $false
    $plus100 = Invoke-Valuation -Outcome $outcome -DiscountRate ($BaseDiscountRate + [decimal]'0.01') -AllowNewBorrowing $true -HoldPreFadeRatios $false
    $noBorrowing = Invoke-Valuation -Outcome $outcome -DiscountRate $BaseDiscountRate -AllowNewBorrowing $false -HoldPreFadeRatios $false
    $heldRatios = Invoke-Valuation -Outcome $outcome -DiscountRate $BaseDiscountRate -AllowNewBorrowing $true -HoldPreFadeRatios $true
    $BaseResults += $base
    $SensitivityRows += [pscustomobject]@{
        Id=$outcome.Id; Minus100bp=$minus100.PerShare; Plus100bp=$plus100.PerShare
        NoNewBorrowing=$noBorrowing.PerShare; HeldPreFadeRatios=$heldRatios.PerShare
    }
}
if ($ProbabilitySum -ne [decimal]'1') { throw "Outcome probabilities do not sum to one: $ProbabilitySum" }

# O6 liquidation/restructuring recovery judgment.
[decimal]$ReportedNonCashAssets = [decimal]'22449'
[decimal]$NonCashAssetRecovery = $ReportedNonCashAssets * [decimal]'0.25'
[decimal]$ProFormaReportedLiabilities = [decimal]'125913'
[decimal]$FixedCommitments = [decimal]'900893'
[decimal]$ConditionalOrTerminableCommitments = [decimal]'186200'
[decimal]$NonCancelableCommitments = $FixedCommitments - $ConditionalOrTerminableCommitments
[decimal]$CommitmentClaim = $NonCancelableCommitments * [decimal]'0.25'
[decimal]$RestructuringCost = ($CashAndShortInvestments + $NonCashAssetRecovery) * [decimal]'0.05'
[decimal]$O6UnflooredEquity = $CashAndShortInvestments + $NonCashAssetRecovery - $ProFormaReportedLiabilities - $CommitmentClaim - $RestructuringCost
[decimal]$O6UnflooredPerShare = $O6UnflooredEquity / $DilutedShares
[decimal]$O6PerShare = Max-Decimal ([decimal]'0') $O6UnflooredPerShare

[decimal]$WeightedValue = [decimal]'0'
foreach ($result in $BaseResults) { $WeightedValue += [decimal]$result.Probability * [decimal]$result.PerShare }
$WeightedValue += [decimal]'0.05' * $O6PerShare

Write-Output ('CHECK|100/(1.10*1.10)|{0:N8}' -f $knownCheck)
Write-Output ('CONSTANTS|r={0:P6}|Treasury={1:P4}|ERP={2:P4}|g={3:P4}|shares_m={4:N6}|excess_assets_m={5:N3}|L={6:P6}|debt_rate={7:P4}' -f $BaseDiscountRate,$Treasury10Y,$EquityRiskPremium,$TerminalGrowth,$DilutedShares,$ExcessAssets,$DebtShare,$DebtInterestRate)
Write-Output ('BENCHMARKS|MSFT_margin={0:P4}|MSFT_ROIC={1:P4}|ANT_gross_book_ROIC={2:P4}|ANT_cash_adjusted_ROIC=NM' -f ($Microsoft2026OperatingIncome/$Microsoft2026Revenue),$Microsoft2026Roic,$AnthropicGrossBookRoic)

foreach ($result in $BaseResults) {
    Write-Output ("OUTCOME|$($result.Id)|$($result.Name)|prob=$($result.Probability)|R=$($result.R)|reinvest_share=$($result.ReinvestmentShareOfNopat)")
    $result.Rows | Format-Table Period,Consumption,Subscription,Revenue,OperatingMargin,OperatingIncome,Sbc,NetIncome,Da,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,DiscountFactor,PresentValue -AutoSize | Out-String -Width 280 | Write-Output
    Write-Output ("BALANCE_SHEET|$($result.Id)")
    $result.Rows | Format-Table Period,OperatingCash,AccountsReceivable,Prepaids,CurrentOperatingLiabilities,NetPpe,NetOtherOperatingAssets,Debt,Equity,BalanceCheck -AutoSize | Out-String -Width 240 | Write-Output
    foreach ($row in $result.Rows) {
        Write-Output ('CF|{0}|P{1}|cons={2:N1}|sub={3:N1}|rev={4:N1}|cash_opex={5:N1}|sbc={6:N1}|margin={7:P1}|ebit={8:N1}|interest={9:N1}|tax={10:N1}|ni={11:N1}|da={12:N1}|capex={13:N1}|wci={14:N1}|other={15:N1}|borrow={16:N1}|ocf={17:N1}|pv={18:N1}' -f $result.Id,$row.Period,$row.Consumption,$row.Subscription,$row.Revenue,$row.CashOperatingCost,$row.Sbc,$row.OperatingMargin,$row.OperatingIncome,$row.Interest,$row.Tax,$row.NetIncome,$row.Da,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.PresentValue)
        Write-Output ('BS|{0}|P{1}|opcash={2:N1}|ar_prepaid={3:N1}|current_op_liab={4:N1}|net_ppe={5:N1}|net_other_assets={6:N1}|debt={7:N1}|equity={8:N1}|check={9:N6}' -f $result.Id,$row.Period,$row.OperatingCash,($row.AccountsReceivable+$row.Prepaids),$row.CurrentOperatingLiabilities,$row.NetPpe,$row.NetOtherOperatingAssets,$row.Debt,$row.Equity,$row.BalanceCheck)
    }
    Write-Output ('VALUE|{0}|PV_explicit={1:N3}|P11_revenue={2:N3}|P11_ebit={3:N3}|P11_NOPAT={4:N3}|P11_NI={5:N3}|P11_net_invest={6:N3}|P11_OCF={7:N3}|TV={8:N3}|PV_TV={9:N3}|unfloored_equity={10:N3}|unfloored_ps={11:N4}|ps={12:N4}' -f $result.Id,$result.PvExplicit,$result.Period11Revenue,$result.Period11OperatingIncome,$result.Period11Nopat,$result.Period11NetIncome,$result.Period11NetInvestment,$result.Period11OwnerCashFlow,$result.TerminalValue,$result.PvTerminal,$result.UnflooredEquityValue,$result.UnflooredPerShare,$result.PerShare)
}

Write-Output ('LIQUIDATION|O6|cash={0:N3}|noncash_recovery={1:N3}|reported_liabilities={2:N3}|commitment_claim={3:N3}|restructuring_cost={4:N3}|unfloored_equity={5:N3}|unfloored_ps={6:N4}|ps={7:N4}' -f $CashAndShortInvestments,$NonCashAssetRecovery,$ProFormaReportedLiabilities,$CommitmentClaim,$RestructuringCost,$O6UnflooredEquity,$O6UnflooredPerShare,$O6PerShare)
Write-Output 'SENSITIVITIES'
$SensitivityRows | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output ('WEIGHTED_VALUE_PER_SHARE|{0:N4}' -f $WeightedValue)
Write-Output ('PROBABILITY_SUM|{0:N2}' -f $ProbabilitySum)
