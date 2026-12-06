# Nicolet Bankshares (NIC) - Stage 03 Model
# All dollar amounts are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Common valuation inputs
# -----------------------------
[datetime]$valuationDate = [datetime]'2026-11-15'
[decimal]$treasury10Y = 0.0515       # U.S. Treasury, 2026-11-13
[decimal]$impliedErp = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$r = $treasury10Y + $impliedErp
[decimal]$terminalGrowth = 0.0200
[decimal]$dilutedShares = 21.397385
[decimal]$excessAssets = 0

# Latest operating balance sheet, 2026-09-30.
[decimal]$openingEarningAssets = 13500.750
[decimal]$openingLoans = 10882.449
[decimal]$openingDeposits = 12596.635
[decimal]$openingDebt = 92.750
[decimal]$openingCommonEquity = 2234.240
[decimal]$openingInvestedCapital = $openingDebt + $openingCommonEquity
[decimal]$openingTangibleCommonEquity = 1274.581
[decimal]$openingTangibleAssets = 14105.149
[decimal]$tangibleInvestedCapital = $openingTangibleCommonEquity + $openingDebt
[decimal]$ownerFundedAssetShare = $tangibleInvestedCapital / $openingTangibleAssets
[decimal]$depositFundedAssetShare = [decimal]1 - $ownerFundedAssetShare
[decimal]$L = $openingDebt / $openingInvestedCapital
[decimal]$loanShareOfEarningAssets = $openingLoans / $openingEarningAssets

# Latest-quarter and normalized operating inputs.
[decimal]$q3CoreQuarterlyRevenue = 142.230 + 32.786 # NII + noninterest income excluding asset gains/losses
[decimal]$q3AnnualizedCoreRevenue = $q3CoreQuarterlyRevenue * [decimal]4
[decimal]$q3CoreNetIncome = 67.790
[decimal]$q3AnnualizedCoreNetIncome = $q3CoreNetIncome * [decimal]4
[decimal]$q3CoreNetMargin = $q3CoreNetIncome / $q3CoreQuarterlyRevenue
[decimal]$q3AnnualizedNetCapex = (10.987 - 5.332) * [decimal]4
[decimal]$q3EffectiveTaxRate = 0.215
[decimal]$baseAnnualGrossFeeIncome = 32.786 * [decimal]4
[decimal]$debtInterestRate = 0.0612
[decimal]$workingCapitalPctRevenue = 0.005
[decimal]$periodOneStubDays = 46
[decimal]$periodOneNextYearDays = 319
[decimal]$daysPerYear = 365

# Existing-asset D&A path. Period 1 is built from remaining 2026 scheduled
# amortization, 2027 scheduled amortization, and estimated depreciation.
# Later amounts follow the filed finite-lived amortization table plus a
# depreciation floor of 2.5% of revenue.
[decimal[]]$baseDa = @(
    42.069, 39.800, 36.700, 33.400, 28.500,
    24.000, 22.000, 21.000, 20.500, 20.000
)

# Period 1 includes 46 days of Q4 2026 and 319 days of 2027. Durbin is assumed
# to be half phased-in during calendar 2027 and fully phased-in thereafter.
[decimal[]]$durbinCost = @(
    3.714, 7.943, 8.500, 8.670, 8.843,
    9.020, 9.200, 9.384, 9.572, 9.763
)

# SBC stays in noninterest expense and is never added back.
[decimal[]]$sbcPctRevenue = @(
    0.023, 0.022, 0.021, 0.020, 0.019,
    0.019, 0.019, 0.019, 0.019, 0.019
)

$outcomes = @(
    [pscustomobject]@{
        Id = 'O1'; Name = 'Integration compounds'; Probability = [decimal]0.28
        AssetGrowth = [decimal[]]@(0.050,0.055,0.050,0.045,0.040,0.035,0.030,0.027,0.023,0.020)
        FeeGrowth = [decimal[]]@(0.060,0.060,0.055,0.050,0.045,0.040,0.035,0.030,0.025,0.020)
        PreDebtSpread = [decimal[]]@(0.0417,0.0410,0.0400,0.0390,0.0380,0.0370,0.0360,0.0350,0.0340,0.0325)
        ExpensePctRevenue = [decimal[]]@(0.520,0.505,0.500,0.505,0.510,0.515,0.520,0.525,0.530,0.535)
        ProvisionRateLoans = [decimal[]]@(0.0015,0.0015,0.0017,0.0018,0.0019,0.0020,0.0020,0.0020,0.0020,0.0020)
        FixedProvision = $null
        CapexPctRevenue = [decimal[]]@(0.040,0.039,0.038,0.037,0.036,0.035,0.035,0.035,0.035,0.035)
        Synergy = [decimal[]]@(2,5,8,10,12,13,14,15,16,17)
        CapitalRestoration = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id = 'O2'; Name = 'Accretion normalizes'; Probability = [decimal]0.46
        AssetGrowth = [decimal[]]@(0.035,0.040,0.040,0.035,0.032,0.030,0.027,0.025,0.022,0.020)
        FeeGrowth = [decimal[]]@(0.020,0.030,0.035,0.035,0.032,0.030,0.028,0.025,0.022,0.020)
        PreDebtSpread = [decimal[]]@(0.0405,0.0385,0.0365,0.0350,0.0340,0.0332,0.0327,0.0324,0.0322,0.0320)
        ExpensePctRevenue = [decimal[]]@(0.560,0.560,0.565,0.570,0.575,0.580,0.585,0.590,0.595,0.600)
        ProvisionRateLoans = [decimal[]]@(0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020)
        FixedProvision = $null
        CapexPctRevenue = [decimal[]]@(0.038,0.038,0.037,0.037,0.036,0.035,0.035,0.035,0.035,0.035)
        Synergy = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        CapitalRestoration = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id = 'O3'; Name = 'Franchise leakage'; Probability = [decimal]0.15
        AssetGrowth = [decimal[]]@(-0.020,0.000,0.010,0.015,0.020,0.022,0.022,0.021,0.020,0.020)
        FeeGrowth = [decimal[]]@(-0.080,-0.030,0.000,0.010,0.015,0.020,0.020,0.020,0.020,0.020)
        PreDebtSpread = [decimal[]]@(0.0375,0.0340,0.0320,0.0310,0.0308,0.0308,0.0310,0.0312,0.0315,0.0320)
        ExpensePctRevenue = [decimal[]]@(0.650,0.670,0.660,0.640,0.620,0.610,0.600,0.600,0.600,0.600)
        ProvisionRateLoans = [decimal[]]@(0.0025,0.0030,0.0028,0.0025,0.0022,0.0020,0.0020,0.0020,0.0020,0.0020)
        FixedProvision = $null
        CapexPctRevenue = [decimal[]]@(0.034,0.032,0.032,0.033,0.034,0.035,0.035,0.035,0.035,0.035)
        Synergy = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        CapitalRestoration = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id = 'O4'; Name = 'Credit retrenchment'; Probability = [decimal]0.10
        AssetGrowth = [decimal[]]@(-0.040,-0.050,-0.020,0.000,0.010,0.020,0.022,0.022,0.021,0.020)
        FeeGrowth = [decimal[]]@(-0.050,-0.070,-0.030,0.000,0.010,0.020,0.020,0.020,0.020,0.020)
        PreDebtSpread = [decimal[]]@(0.0385,0.0330,0.0300,0.0305,0.0310,0.0312,0.0314,0.0316,0.0318,0.0320)
        ExpensePctRevenue = [decimal[]]@(0.750,0.800,0.750,0.680,0.640,0.620,0.610,0.605,0.600,0.600)
        ProvisionRateLoans = [decimal[]]@(0,0,0,0,0,0.0020,0.0020,0.0020,0.0020,0.0020)
        FixedProvision = [object[]]@([decimal]50,[decimal]75,[decimal]50,[decimal]30,[decimal]25,$null,$null,$null,$null,$null)
        CapexPctRevenue = [decimal[]]@(0.030,0.025,0.025,0.028,0.032,0.035,0.035,0.035,0.035,0.035)
        Synergy = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        CapitalRestoration = [decimal[]]@(30,40,25,10,0,0,0,0,0,0)
    }
)

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = [decimal]1
    if ($period -gt 0) {
        1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    }
    return [decimal]1 / $factor
}

function Get-MaxDecimal([decimal]$a, [decimal]$b) {
    if ($a -gt $b) { return $a }
    return $b
}

function Invoke-OperatingModel {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][decimal]$DiscountRate,
        [bool]$ZeroNetBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$earningAssets = $openingEarningAssets
    [decimal]$deposits = $openingDeposits
    [decimal]$debt = $openingDebt
    [decimal]$investedCapital = $openingInvestedCapital
    [decimal]$commonEquity = $openingCommonEquity
    [decimal]$coreFeeBase = $baseAnnualGrossFeeIncome
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$assumptionIndex = $i
        if ($HoldPreFadeRatios -and $i -ge 5) { $assumptionIndex = 4 }

        [decimal]$assetGrowth = $Outcome.AssetGrowth[$assumptionIndex]
        [decimal]$feeGrowth = $Outcome.FeeGrowth[$assumptionIndex]
        [decimal]$spread = $Outcome.PreDebtSpread[$assumptionIndex]
        [decimal]$expensePct = $Outcome.ExpensePctRevenue[$assumptionIndex]
        [decimal]$provisionRate = $Outcome.ProvisionRateLoans[$assumptionIndex]
        [decimal]$capexPct = $Outcome.CapexPctRevenue[$assumptionIndex]

        [decimal]$openingEa = $earningAssets
        [decimal]$endingEa = $openingEa * ([decimal]1 + $assetGrowth)
        [decimal]$averageEa = ($openingEa + $endingEa) / [decimal]2
        [decimal]$averageLoans = $averageEa * $loanShareOfEarningAssets
        [decimal]$openingDebtPeriod = $debt
        [decimal]$interestOnDebt = $openingDebtPeriod * $debtInterestRate
        [decimal]$niiBeforeDebt = $averageEa * $spread
        [decimal]$netInterestIncome = $niiBeforeDebt - $interestOnDebt

        $coreFeeBase = $coreFeeBase * ([decimal]1 + $feeGrowth)
        [decimal]$synergy = $Outcome.Synergy[$assumptionIndex]
        [decimal]$feeIncome = $coreFeeBase + $synergy - $durbinCost[$i]
        [decimal]$revenue = $netInterestIncome + $feeIncome
        [decimal]$noninterestExpense = $revenue * $expensePct

        [decimal]$provision = 0
        if ($null -ne $Outcome.FixedProvision -and $null -ne $Outcome.FixedProvision[$assumptionIndex]) {
            $provision = [decimal]$Outcome.FixedProvision[$assumptionIndex]
        } else {
            $provision = $averageLoans * $provisionRate
        }

        [decimal]$preTaxIncome = $revenue - $noninterestExpense - $provision
        [decimal]$taxes = 0
        if ($preTaxIncome -gt 0) { $taxes = $preTaxIncome * $q3EffectiveTaxRate }
        [decimal]$netIncome = $preTaxIncome - $taxes

        [decimal]$daFloor = $revenue * [decimal]0.025
        [decimal]$da = Get-MaxDecimal -a $baseDa[$i] -b $daFloor
        [decimal]$capex = $revenue * $capexPct
        [decimal]$workingCapitalInvestment = $revenue * $workingCapitalPctRevenue
        [decimal]$assetChange = $endingEa - $openingEa
        [decimal]$baseOtherReinvestment = $assetChange * $ownerFundedAssetShare
        [decimal]$capitalRestoration = $Outcome.CapitalRestoration[$assumptionIndex]
        [decimal]$otherReinvestment = $baseOtherReinvestment + $capitalRestoration
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if (-not $ZeroNetBorrowing) { $netBorrowing = $L * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$ownerCashNoBorrowing = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment

        # Deposits are operating funding. Capital restoration replaces deposits
        # without increasing earning assets; negative asset changes release capital.
        [decimal]$depositChange = $assetChange - $otherReinvestment
        $deposits = $deposits + $depositChange
        $debt = $debt + $netBorrowing
        $investedCapital = $investedCapital + $netInvestment
        $commonEquity = $commonEquity + $netInvestment - $netBorrowing
        $earningAssets = $endingEa

        [decimal]$discountFactor = Get-DiscountFactor -rate $DiscountRate -period ($i + 1)
        [decimal]$pvOwnerCash = $ownerCash * $discountFactor
        $pvExplicit += $pvOwnerCash

        $rows += [pscustomobject]@{
            Period = $i + 1
            EndDate = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            EarningAssets = $endingEa
            Deposits = $deposits
            Spread = $spread
            NetInterestIncome = $netInterestIncome
            FeeIncome = $feeIncome
            Revenue = $revenue
            NoninterestExpense = $noninterestExpense
            Provision = $provision
            PreTaxIncome = $preTaxIncome
            Taxes = $taxes
            NetIncome = $netIncome
            NetMargin = $(if ($revenue -ne 0) { $netIncome / $revenue } else { [decimal]0 })
            SBC = $revenue * $sbcPctRevenue[$i]
            DandA = $da
            Capex = $capex
            WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            OwnerCashNoBorrowing = $ownerCashNoBorrowing
            Debt = $debt
            CommonEquity = $commonEquity
            InvestedCapital = $investedCapital
            DiscountFactor = $discountFactor
            PV = $pvOwnerCash
        }
    }

    # Terminal year from period 10 drivers. All operating ratios are held at
    # period 10 and growth becomes the common terminal growth rate.
    $last = $rows[-1]
    [decimal]$terminalOpeningEa = $last.EarningAssets
    [decimal]$terminalEndingEa = $terminalOpeningEa * ([decimal]1 + $terminalGrowth)
    [decimal]$terminalAverageEa = ($terminalOpeningEa + $terminalEndingEa) / [decimal]2
    [decimal]$terminalAverageLoans = $terminalAverageEa * $loanShareOfEarningAssets
    [decimal]$terminalSpread = $Outcome.PreDebtSpread[9]
    if ($HoldPreFadeRatios) { $terminalSpread = $Outcome.PreDebtSpread[4] }
    [decimal]$terminalDebtInterest = $last.Debt * $debtInterestRate
    [decimal]$terminalNii = ($terminalAverageEa * $terminalSpread) - $terminalDebtInterest
    [decimal]$terminalCoreFees = $coreFeeBase * ([decimal]1 + $terminalGrowth)
    [decimal]$terminalSynergy = $Outcome.Synergy[9] * ([decimal]1 + $terminalGrowth)
    [decimal]$terminalDurbin = $durbinCost[9] * ([decimal]1 + $terminalGrowth)
    [decimal]$terminalFeeIncome = $terminalCoreFees + $terminalSynergy - $terminalDurbin
    [decimal]$terminalRevenue = $terminalNii + $terminalFeeIncome
    [decimal]$terminalExpensePct = $Outcome.ExpensePctRevenue[9]
    [decimal]$terminalCapexPct = $Outcome.CapexPctRevenue[9]
    [decimal]$terminalProvisionRate = $Outcome.ProvisionRateLoans[9]
    if ($HoldPreFadeRatios) {
        $terminalExpensePct = $Outcome.ExpensePctRevenue[4]
        $terminalCapexPct = $Outcome.CapexPctRevenue[4]
        $terminalProvisionRate = $Outcome.ProvisionRateLoans[4]
    }
    [decimal]$terminalExpense = $terminalRevenue * $terminalExpensePct
    [decimal]$terminalProvision = $terminalAverageLoans * $terminalProvisionRate
    [decimal]$terminalPretax = $terminalRevenue - $terminalExpense - $terminalProvision
    [decimal]$terminalTax = 0
    if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $q3EffectiveTaxRate }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalDa = $terminalRevenue * [decimal]0.025
    [decimal]$terminalCapex = $terminalRevenue * $terminalCapexPct
    [decimal]$terminalWc = $terminalRevenue * $workingCapitalPctRevenue
    [decimal]$terminalAssetReinvestment = ($terminalEndingEa - $terminalOpeningEa) * $ownerFundedAssetShare
    [decimal]$terminalBaseNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalAssetReinvestment

    # Research identified no segment moat supporting excess returns beyond year
    # 10. If necessary, retain enough terminal capital so both the g/reinvestment
    # and balance-sheet incremental-return tests do not exceed r.
    [decimal]$requiredByGrowthReturn = 0
    if ($terminalNetIncome -gt 0) { $requiredByGrowthReturn = ($terminalGrowth / $r) * $terminalNetIncome }
    [decimal]$requiredByIncrementalIncome = 0
    if (($terminalNetIncome - $last.NetIncome) -gt 0) {
        $requiredByIncrementalIncome = ($terminalNetIncome - $last.NetIncome) / $r
    }
    [decimal]$requiredTerminalNetInvestment = Get-MaxDecimal -a $requiredByGrowthReturn -b $requiredByIncrementalIncome
    [decimal]$terminalNetInvestment = Get-MaxDecimal -a $terminalBaseNetInvestment -b $requiredTerminalNetInvestment
    [decimal]$terminalOtherReinvestment = $terminalNetInvestment - ($terminalCapex - $terminalDa + $terminalWc)
    [decimal]$terminalNetBorrowing = 0
    if (-not $ZeroNetBorrowing) { $terminalNetBorrowing = $L * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNetIncome - $terminalNetInvestment + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue * (Get-DiscountFactor -rate $DiscountRate -period 10)
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$unflooredPerShare = $equityValue / $dilutedShares
    [decimal]$perShare = Get-MaxDecimal -a $unflooredPerShare -b ([decimal]0)
    [decimal]$terminalReinvestmentRate = 0
    if ($terminalNetIncome -ne 0) { $terminalReinvestmentRate = $terminalNetInvestment / $terminalNetIncome }
    [decimal]$terminalReturnFromRate = 0
    if ($terminalReinvestmentRate -ne 0) { $terminalReturnFromRate = $terminalGrowth / $terminalReinvestmentRate }
    [decimal]$terminalBalanceSheetReturn = 0
    if ($terminalNetInvestment -ne 0) {
        $terminalBalanceSheetReturn = ($terminalNetIncome - $last.NetIncome) / $terminalNetInvestment
    }

    return [pscustomobject]@{
        Outcome = $Outcome
        Rows = $rows
        PVExplicit = $pvExplicit
        TerminalRevenue = $terminalRevenue
        TerminalNetIncome = $terminalNetIncome
        TerminalDandA = $terminalDa
        TerminalCapex = $terminalCapex
        TerminalWorkingCapital = $terminalWc
        TerminalOtherReinvestment = $terminalOtherReinvestment
        TerminalNetInvestment = $terminalNetInvestment
        TerminalNetBorrowing = $terminalNetBorrowing
        TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue
        PVTerminal = $pvTerminal
        EquityValue = $equityValue
        UnflooredPerShare = $unflooredPerShare
        PerShare = $perShare
        TerminalReinvestmentRate = $terminalReinvestmentRate
        TerminalReturnFromRate = $terminalReturnFromRate
        TerminalBalanceSheetReturn = $terminalBalanceSheetReturn
    }
}

function Format-Pct([decimal]$value) { return ('{0:N2}%' -f ($value * [decimal]100)) }
function Format-M([decimal]$value) { return ('{0:N1}' -f $value) }

# Validate probability and rate arithmetic.
[decimal]$probabilitySum = [decimal]0.01 # O5
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum" }
if ($r -ne [decimal]0.0956) { throw "Unexpected hurdle rate $r" }

$results = @()
foreach ($o in $outcomes) {
    $base = Invoke-OperatingModel -Outcome $o -DiscountRate $r
    $zeroBorrow = Invoke-OperatingModel -Outcome $o -DiscountRate $r -ZeroNetBorrowing $true
    $lowRate = Invoke-OperatingModel -Outcome $o -DiscountRate ($r - [decimal]0.01)
    $highRate = Invoke-OperatingModel -Outcome $o -DiscountRate ($r + [decimal]0.01)
    $preFade = Invoke-OperatingModel -Outcome $o -DiscountRate $r -HoldPreFadeRatios $true
    $results += [pscustomobject]@{
        Outcome = $o
        Base = $base
        ZeroBorrow = $zeroBorrow
        LowRate = $lowRate
        HighRate = $highRate
        PreFade = $preFade
    }
}

# O5 is valued on the resolution mechanism: the declared $0.36 dividend is the
# only supported pre-event common receipt; common recovery is zero (judgment).
[decimal]$o5DividendPerShare = 0.36
[decimal]$o5DaysToDividend = 30
[decimal]$o5FractionalYear = $o5DaysToDividend / [decimal]365
# Fractional discounting requires double precision; this is the only such use.
[decimal]$o5DiscountFactor = [decimal](1 / [math]::Pow([double](1 + $r), [double]$o5FractionalYear))
[decimal]$o5PerShare = $o5DividendPerShare * $o5DiscountFactor
[decimal]$o5EquityValue = $o5PerShare * $dilutedShares
[decimal]$o5LowRateDiscountFactor = [decimal](1 / [math]::Pow([double](1 + $r - [decimal]0.01), [double]$o5FractionalYear))
[decimal]$o5HighRateDiscountFactor = [decimal](1 / [math]::Pow([double](1 + $r + [decimal]0.01), [double]$o5FractionalYear))
[decimal]$o5LowRatePerShare = $o5DividendPerShare * $o5LowRateDiscountFactor
[decimal]$o5HighRatePerShare = $o5DividendPerShare * $o5HighRateDiscountFactor

# O5 period-one accounting path is shown for comparability but does not drive
# the resolution valuation. It is the representative collapse path retained in
# the weigh stage: revenue falls to $500m, net margin is -20%, investment is
# curtailed, and no tax benefit is credited to common.
[decimal]$o5PeriodOneRevenue = 500
[decimal]$o5PeriodOneNetMargin = -0.20
[decimal]$o5PeriodOneCapex = 10
[decimal]$o5PeriodOneDandA = $baseDa[0]
[decimal]$o5PeriodOneTaxRate = 0

[decimal]$weightedPerShare = $o5PerShare * [decimal]0.01
foreach ($result in $results) {
    $weightedPerShare += $result.Base.PerShare * $result.Outcome.Probability
}

"r={0} Treasury={1} ERP={2}" -f $r,$treasury10Y,$impliedErp
"InvestedCapital={0} L={1} OwnerFundedAssetShare={2} DepositFundedAssetShare={3}" -f $openingInvestedCapital,$L,$ownerFundedAssetShare,$depositFundedAssetShare
"ProbabilitySum={0:N9}" -f $probabilitySum
''

foreach ($result in $results) {
    $o = $result.Outcome
    "### {0} {1}" -f $o.Id,$o.Name
    'Income schedule: Period | End | Earning assets | NII | Fee income | Revenue | Noninterest expense | Provision | Tax | Net income | Net margin'
    foreach ($row in $result.Base.Rows) {
        "{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10}" -f $row.Period,$row.EndDate,(Format-M $row.EarningAssets),(Format-M $row.NetInterestIncome),(Format-M $row.FeeIncome),(Format-M $row.Revenue),(Format-M $row.NoninterestExpense),(Format-M $row.Provision),(Format-M $row.Taxes),(Format-M $row.NetIncome),(Format-Pct $row.NetMargin)
    }
    'Owner-cash and balance-sheet schedule: Period | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash | Deposits | Debt | Common equity | Invested capital'
    foreach ($row in $result.Base.Rows) {
        "{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7:N6} | {8} | {9} | {10} | {11} | {12}" -f $row.Period,(Format-M $row.DandA),(Format-M $row.Capex),(Format-M $row.WorkingCapitalInvestment),(Format-M $row.OtherReinvestment),(Format-M $row.NetBorrowing),(Format-M $row.OwnerCash),$row.DiscountFactor,(Format-M $row.PV),(Format-M $row.Deposits),(Format-M $row.Debt),(Format-M $row.CommonEquity),(Format-M $row.InvestedCapital)
    }
    "Terminal: Revenue={0}; NetIncome={1}; D&A={2}; Capex={3}; WC={4}; OtherReinvestment={5}; NetInvestment={6}; NetBorrowing={7}; OwnerCash={8}; ReinvestmentRate={9}; RONIC(g/rate)={10}; RONIC(balance sheet)={11}" -f (Format-M $result.Base.TerminalRevenue),(Format-M $result.Base.TerminalNetIncome),(Format-M $result.Base.TerminalDandA),(Format-M $result.Base.TerminalCapex),(Format-M $result.Base.TerminalWorkingCapital),(Format-M $result.Base.TerminalOtherReinvestment),(Format-M $result.Base.TerminalNetInvestment),(Format-M $result.Base.TerminalNetBorrowing),(Format-M $result.Base.TerminalOwnerCash),(Format-Pct $result.Base.TerminalReinvestmentRate),(Format-Pct $result.Base.TerminalReturnFromRate),(Format-Pct $result.Base.TerminalBalanceSheetReturn)
    "Value: PV explicit={0}; PV terminal={1}; Equity={2}; PerShare={3:N2}; NoNetBorrowing={4:N2}; r-100bp={5:N2}; r+100bp={6:N2}; PreFadeHeld={7:N2}" -f (Format-M $result.Base.PVExplicit),(Format-M $result.Base.PVTerminal),(Format-M $result.Base.EquityValue),$result.Base.PerShare,$result.ZeroBorrow.PerShare,$result.LowRate.PerShare,$result.HighRate.PerShare,$result.PreFade.PerShare
    [decimal]$periodOneStubRevenue = $q3AnnualizedCoreRevenue * $periodOneStubDays / $daysPerYear
    [decimal]$periodOneNextYearRevenue = $result.Base.Rows[0].Revenue - $periodOneStubRevenue
    [decimal]$periodOneNextYearAnnualized = $periodOneNextYearRevenue * $daysPerYear / $periodOneNextYearDays
    "Period-one timing bridge: 46-day Q4 stub at Q3 run rate={0}; 319-day next-year component={1}; next-year component annualized={2}" -f (Format-M $periodOneStubRevenue),(Format-M $periodOneNextYearRevenue),(Format-M $periodOneNextYearAnnualized)
    ''
}

"O5 Resolution event: dividend receipt/share={0:N2}; discounted/share={1:N4}; equity value={2}; recovery=0; no-net-borrowing={1:N4}; r-100bp={3:N4}; r+100bp={4:N4}" -f $o5DividendPerShare,$o5PerShare,(Format-M $o5EquityValue),$o5LowRatePerShare,$o5HighRatePerShare
"O5 period-one accounting comparator: Revenue={0}; NetMargin={1}; Capex={2}; D&A={3}; TaxRate={4}" -f (Format-M $o5PeriodOneRevenue),(Format-Pct $o5PeriodOneNetMargin),(Format-M $o5PeriodOneCapex),(Format-M $o5PeriodOneDandA),(Format-Pct $o5PeriodOneTaxRate)
"Probability-weighted scenario value/share={0:N2}" -f $weightedPerShare
