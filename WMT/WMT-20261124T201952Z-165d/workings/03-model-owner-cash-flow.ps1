$ErrorActionPreference = 'Stop'

# Walmart model-stage owner-cash-flow valuation.
# All monetary inputs and outputs are USD millions except per-share values.
# All calculation variables are [decimal]. Discount factors are built by repeated
# multiplication; [math]::Pow is deliberately not used.

# Small known calculation required by the run policy.
[decimal]$knownOne = 2
[decimal]$knownTwo = 3
[decimal]$knownResult = $knownOne + $knownTwo
if ($knownResult -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

# Valuation constants.
[datetime]$valuationDate = [datetime]'2026-11-24'
[decimal]$treasury10Year = 0.0492
[decimal]$equityRiskPremium = 0.0441
[decimal]$baseDiscountRate = $treasury10Year + $equityRiskPremium
[decimal]$dilutedShares = 7952
[decimal]$cash = 13432
[decimal]$ttmRevenue = 745179
[decimal]$minimumCashRatio = 0.015
[decimal]$minimumOperatingCash = $ttmRevenue * $minimumCashRatio
[decimal]$disclosedInvestments = 5675
[decimal]$excessAssets = ($cash - $minimumOperatingCash) + $disclosedInvestments

# Latest financing and balance-sheet inputs at October 31, 2026, except the
# disclosed investment fair value, which is the January 31, 2026 disaggregation.
[decimal]$openingDebt = 64292
[decimal]$totalEquityIncludingNci = 106468
[decimal]$redeemableNci = 293
[decimal]$investedCapital = $openingDebt + $totalEquityIncludingNci + $redeemableNci - $cash - $disclosedInvestments
[decimal]$debtShare = $openingDebt / $investedCapital
[decimal]$openingPpe = 146694
[decimal]$receivables = 12769
[decimal]$inventory = 70630
[decimal]$prepaids = 4611
[decimal]$accountsPayable = 71410
[decimal]$accruedLiabilities = 32550
[decimal]$accruedIncomeTaxes = 487
[decimal]$openingNwc = $minimumOperatingCash + $receivables + $inventory + $prepaids - $accountsPayable - $accruedLiabilities - $accruedIncomeTaxes
[decimal]$openingOtherNetOperatingAssets = $investedCapital - $openingPpe - $openingNwc

# Normalized income inputs. Gross TTM interest is FY2026 less prior nine months
# plus current nine months. The effective rate uses average January/October debt.
[decimal]$fy26GrossInterest = 2318 + 481
[decimal]$priorNineMonthGrossInterest = 1733 + 357
[decimal]$currentNineMonthGrossInterest = 1359 + 377
[decimal]$ttmGrossInterest = $fy26GrossInterest - $priorNineMonthGrossInterest + $currentNineMonthGrossInterest
[decimal]$fy26Debt = 51523
[decimal]$averageDebt = ($fy26Debt + $openingDebt) / 2
[decimal]$debtInterestRate = $ttmGrossInterest / $averageDebt
[decimal]$taxRate = 0.24
[decimal]$nciShareOfAfterTaxIncome = 0.025
[decimal]$normalizedSbcRatio = 2881 / 713163

# Model-consistent historical ROIC and peer-return inputs.
[decimal]$normalizedTtmOperatingIncome = 33535
[decimal]$fy26TotalEquity = 105887
[decimal]$fy26RedeemableNci = 293
[decimal]$fy26Cash = 10727
[decimal]$fy26InvestedCapital = $fy26Debt + $fy26TotalEquity + $fy26RedeemableNci - $fy26Cash - $disclosedInvestments
[decimal]$averageInvestedCapital = ($fy26InvestedCapital + $investedCapital) / 2
[decimal]$historicalRoic = ($normalizedTtmOperatingIncome * (1 - $taxRate)) / $averageInvestedCapital
[decimal]$costco2026OperatingIncome = 11685
[decimal]$costco2026Tax = 3025
[decimal]$costco2026Pretax = 12251
[decimal]$costco2026DebtAndFinanceLeases = 6175 + 1413
[decimal]$costco2026Equity = 35803
[decimal]$costco2026CashAndInvestments = 20207 + 1094
[decimal]$costco2025DebtAndFinanceLeases = 5805 + 1479
[decimal]$costco2025Equity = 29164
[decimal]$costco2025CashAndInvestments = 14161 + 1123
[decimal]$costcoAverageInvestedCapital = (($costco2026DebtAndFinanceLeases + $costco2026Equity - $costco2026CashAndInvestments) + ($costco2025DebtAndFinanceLeases + $costco2025Equity - $costco2025CashAndInvestments)) / 2
[decimal]$costcoRoic = ($costco2026OperatingIncome * (1 - ($costco2026Tax / $costco2026Pretax))) / $costcoAverageInvestedCapital

# Period 1 is built from the estimated remaining FY2027 and the start of FY2028.
# The FY2027 segment anchor equals reported nine months plus an outcome-neutral
# Q4 estimate based on reported segment trends and management's Q4 guidance.
[decimal]$fy27UsRevenue = 504398
[decimal]$fy27InternationalRevenue = 147465
[decimal]$fy27SamsRevenue = 103367
[decimal]$fy27CorporateRevenue = 83
[decimal]$remainingFy27Weight = 68 / 365
[decimal]$fy28Weight = 297 / 365

# Outcome configurations. Arrays are periods 1 through 10. The first growth
# observation is the FY2028 driver used in the blended period-1 revenue anchor.
$outcomes = @(
    [pscustomobject]@{
        Id = 'O1'; Name = 'Integrated Flywheel'; Probability = [decimal]0.50
        G = [decimal]0.0325; HasTerminalMoat = $true; R = [decimal]0.125
        PreFadeIndex = 2
        UsGrowth = [decimal[]]@(0.045,0.045,0.0425,0.040,0.038,0.036,0.035,0.034,0.033,0.0325)
        InternationalGrowth = [decimal[]]@(0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.0375,0.035,0.0325)
        SamsGrowth = [decimal[]]@(0.060,0.055,0.050,0.045,0.040,0.0375,0.035,0.034,0.033,0.0325)
        UsMargin = [decimal[]]@(0.0555,0.0570,0.0585,0.0595,0.0605,0.0610,0.0615,0.0620,0.0623,0.0625)
        InternationalMargin = [decimal[]]@(0.0435,0.0445,0.0455,0.0465,0.0475,0.0480,0.0485,0.0490,0.0495,0.0500)
        SamsMargin = [decimal[]]@(0.0260,0.0270,0.0280,0.0290,0.0300,0.0305,0.0310,0.0315,0.0318,0.0320)
        CorporateCostRatio = [decimal[]]@(0.0038,0.00375,0.00370,0.00365,0.00360,0.00355,0.00350,0.00345,0.00340,0.00335)
        CapexRatio = [decimal[]]@(0.042,0.043,0.043,0.041,0.039,0.037,0.035,0.0335,0.0325,0.032)
        DaRatio = [decimal[]]@(0.0215,0.0220,0.0225,0.0230,0.0235,0.0240,0.0243,0.0245,0.0247,0.0248)
        NwcRatio = [decimal[]]@(-0.0075,-0.0080,-0.0085,-0.0090,-0.0095,-0.0100,-0.0100,-0.0100,-0.0100,-0.0100)
        OtherRatio = [decimal[]]@(0.0020,0.0020,0.0018,0.0015,0.0012,0.0010,0.0010,0.0010,0.0010,0.0010)
        OtherCash = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id = 'O2'; Name = 'Scale Retailer'; Probability = [decimal]0.30
        G = [decimal]0.030; HasTerminalMoat = $true; R = [decimal]0.105
        PreFadeIndex = 2
        UsGrowth = [decimal[]]@(0.035,0.0325,0.030,0.030,0.029,0.029,0.029,0.030,0.030,0.030)
        InternationalGrowth = [decimal[]]@(0.045,0.040,0.035,0.0325,0.030,0.030,0.030,0.030,0.030,0.030)
        SamsGrowth = [decimal[]]@(0.040,0.0375,0.035,0.0325,0.030,0.030,0.030,0.030,0.030,0.030)
        UsMargin = [decimal[]]@(0.0545,0.0548,0.0550,0.0548,0.0545,0.0543,0.0540,0.0538,0.0535,0.0533)
        InternationalMargin = [decimal[]]@(0.0415,0.0418,0.0420,0.0418,0.0415,0.0413,0.0410,0.0408,0.0405,0.0403)
        SamsMargin = [decimal[]]@(0.0250,0.0255,0.0260,0.0258,0.0255,0.0253,0.0250,0.0250,0.0250,0.0250)
        CorporateCostRatio = [decimal[]]@(0.0039,0.00385,0.00380,0.00380,0.00380,0.00380,0.00380,0.00380,0.00380,0.00380)
        CapexRatio = [decimal[]]@(0.040,0.040,0.039,0.037,0.035,0.0335,0.0325,0.0315,0.0305,0.030)
        DaRatio = [decimal[]]@(0.0215,0.0220,0.0225,0.0230,0.0234,0.0237,0.0239,0.0240,0.0240,0.0240)
        NwcRatio = [decimal[]]@(-0.0070,-0.0070,-0.0070,-0.0070,-0.0075,-0.0075,-0.0075,-0.0075,-0.0075,-0.0075)
        OtherRatio = [decimal[]]@(0.0010,0.0010,0.0010,0.0008,0.0007,0.0005,0.0005,0.0005,0.0005,0.0005)
        OtherCash = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id = 'O3'; Name = 'Channel Erosion'; Probability = [decimal]0.15
        G = [decimal]0.020; HasTerminalMoat = $false; R = [decimal]0
        PreFadeIndex = 2
        UsGrowth = [decimal[]]@(0.020,0.010,0.000,-0.010,-0.010,0.000,0.005,0.010,0.015,0.020)
        InternationalGrowth = [decimal[]]@(0.015,0.000,-0.020,-0.030,-0.020,-0.010,0.000,0.010,0.015,0.020)
        SamsGrowth = [decimal[]]@(0.025,0.015,0.000,-0.010,-0.010,0.000,0.005,0.010,0.015,0.020)
        UsMargin = [decimal[]]@(0.0520,0.0480,0.0440,0.0410,0.0390,0.0380,0.0375,0.0370,0.0368,0.0365)
        InternationalMargin = [decimal[]]@(0.0390,0.0350,0.0300,0.0260,0.0240,0.0230,0.0230,0.0235,0.0240,0.0245)
        SamsMargin = [decimal[]]@(0.0240,0.0220,0.0200,0.0190,0.0185,0.0185,0.0190,0.0195,0.0200,0.0200)
        CorporateCostRatio = [decimal[]]@(0.0042,0.0045,0.0048,0.0050,0.0052,0.0053,0.0053,0.0052,0.0051,0.0050)
        CapexRatio = [decimal[]]@(0.038,0.035,0.032,0.028,0.025,0.024,0.024,0.0245,0.025,0.025)
        DaRatio = [decimal[]]@(0.0210,0.0215,0.0215,0.0210,0.0205,0.0200,0.0198,0.0198,0.0198,0.0200)
        NwcRatio = [decimal[]]@(-0.0060,-0.0040,-0.0020,0.0000,0.0020,0.0030,0.0030,0.0020,0.0010,0.0000)
        OtherRatio = [decimal[]]@(0.0005,0.0005,0.0002,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000)
        OtherCash = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id = 'O4'; Name = 'Forced Reset'; Probability = [decimal]0.05
        G = [decimal]0.025; HasTerminalMoat = $true; R = [decimal]0.105
        PreFadeIndex = 2
        UsGrowth = [decimal[]]@(0.020,-0.010,0.000,0.010,0.015,0.020,0.0225,0.023,0.024,0.025)
        InternationalGrowth = [decimal[]]@(-0.050,-0.100,-0.050,0.000,0.010,0.020,0.0225,0.023,0.024,0.025)
        SamsGrowth = [decimal[]]@(0.025,0.000,0.005,0.010,0.015,0.020,0.0225,0.023,0.024,0.025)
        UsMargin = [decimal[]]@(0.0470,0.0430,0.0440,0.0460,0.0480,0.0490,0.0500,0.0505,0.0510,0.0515)
        InternationalMargin = [decimal[]]@(0.0320,0.0200,0.0240,0.0280,0.0310,0.0330,0.0340,0.0350,0.0355,0.0360)
        SamsMargin = [decimal[]]@(0.0230,0.0200,0.0220,0.0240,0.0250,0.0260,0.0265,0.0270,0.0275,0.0280)
        CorporateCostRatio = [decimal[]]@(0.0060,0.0065,0.0055,0.0048,0.0044,0.0042,0.0041,0.0040,0.0039,0.0038)
        CapexRatio = [decimal[]]@(0.032,0.025,0.028,0.032,0.033,0.033,0.0325,0.032,0.0315,0.031)
        DaRatio = [decimal[]]@(0.0210,0.0215,0.0215,0.0215,0.0220,0.0225,0.0230,0.0233,0.0235,0.0237)
        NwcRatio = [decimal[]]@(-0.0050,-0.0020,0.0000,0.0010,0.0010,0.0005,0.0000,-0.0010,-0.0020,-0.0030)
        OtherRatio = [decimal[]]@(0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005)
        OtherCash = [decimal[]]@(5000,3000,1000,0,0,0,0,0,0,0)
    }
)

function Get-OutcomeValue {
    param(
        [Parameter(Mandatory)]$Config,
        [Parameter(Mandatory)][decimal]$DiscountRate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$usRevenue = 0
    [decimal]$internationalRevenue = 0
    [decimal]$samsRevenue = 0
    [decimal]$corporateRevenue = $fy27CorporateRevenue
    [decimal]$beginningNwc = $openingNwc
    [decimal]$beginningPpe = $openingPpe
    [decimal]$beginningOther = $openingOtherNetOperatingAssets
    [decimal]$beginningDebt = $openingDebt
    [decimal]$discountDenominator = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $usRevenue = $fy27UsRevenue * ($remainingFy27Weight + $fy28Weight * (1 + $Config.UsGrowth[$i]))
            $internationalRevenue = $fy27InternationalRevenue * ($remainingFy27Weight + $fy28Weight * (1 + $Config.InternationalGrowth[$i]))
            $samsRevenue = $fy27SamsRevenue * ($remainingFy27Weight + $fy28Weight * (1 + $Config.SamsGrowth[$i]))
        }
        else {
            $usRevenue = $usRevenue * (1 + $Config.UsGrowth[$i])
            $internationalRevenue = $internationalRevenue * (1 + $Config.InternationalGrowth[$i])
            $samsRevenue = $samsRevenue * (1 + $Config.SamsGrowth[$i])
        }

        [int]$ratioIndex = $i
        if ($HoldPreFadeRatios -and $i -gt $Config.PreFadeIndex) {
            $ratioIndex = $Config.PreFadeIndex
        }

        [decimal]$revenue = $usRevenue + $internationalRevenue + $samsRevenue + $corporateRevenue
        [decimal]$operatingIncome = ($usRevenue * $Config.UsMargin[$ratioIndex]) +
            ($internationalRevenue * $Config.InternationalMargin[$ratioIndex]) +
            ($samsRevenue * $Config.SamsMargin[$ratioIndex]) -
            ($revenue * $Config.CorporateCostRatio[$ratioIndex])
        [decimal]$sbcExpense = $revenue * $normalizedSbcRatio
        [decimal]$operatingIncomeBeforeSbc = $operatingIncome + $sbcExpense
        [decimal]$interestExpense = $beginningDebt * $debtInterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense
        [decimal]$incomeTax = $pretaxIncome * $taxRate
        [decimal]$consolidatedNetIncome = $pretaxIncome - $incomeTax
        [decimal]$nciIncome = $consolidatedNetIncome * $nciShareOfAfterTaxIncome
        [decimal]$netIncomeCommon = $consolidatedNetIncome - $nciIncome
        [decimal]$da = $revenue * $Config.DaRatio[$ratioIndex]
        [decimal]$capex = $revenue * $Config.CapexRatio[$ratioIndex]
        [decimal]$endingNwc = $revenue * $Config.NwcRatio[$ratioIndex]
        [decimal]$wcInvestment = $endingNwc - $beginningNwc
        [decimal]$otherReinvestment = ($revenue * $Config.OtherRatio[$i]) + $Config.OtherCash[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if (-not $NoNewBorrowing) { $netBorrowing = $debtShare * $netInvestment }
        [decimal]$ownerCashFlow = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        [decimal]$endingPpe = $beginningPpe + $capex - $da
        [decimal]$endingOther = $beginningOther + $otherReinvestment
        [decimal]$endingInvestedCapital = $endingPpe + $endingNwc + $endingOther
        [decimal]$endingDebt = $beginningDebt + $netBorrowing
        [decimal]$ownerCapital = $endingInvestedCapital - $endingDebt
        [decimal]$balanceCheck = $endingInvestedCapital - $endingDebt - $ownerCapital

        $discountDenominator = $discountDenominator * (1 + $DiscountRate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow / $discountDenominator
        $pvExplicit += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period = $i + 1
            EndDate = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            UsRevenue = $usRevenue
            InternationalRevenue = $internationalRevenue
            SamsRevenue = $samsRevenue
            Revenue = $revenue
            OperatingIncomeBeforeSbc = $operatingIncomeBeforeSbc
            Sbc = $sbcExpense
            OperatingIncome = $operatingIncome
            OperatingMargin = $operatingIncome / $revenue
            Interest = $interestExpense
            Tax = $incomeTax
            NciIncome = $nciIncome
            NetIncomeCommon = $netIncomeCommon
            DA = $da
            Capex = $capex
            EndingNwc = $endingNwc
            WcInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow
            PvOwnerCashFlow = $pvOwnerCashFlow
            NetPpe = $endingPpe
            OtherNetOperatingAssets = $endingOther
            InvestedCapital = $endingInvestedCapital
            Debt = $endingDebt
            OwnerCapital = $ownerCapital
            BalanceCheck = $balanceCheck
        }

        $beginningNwc = $endingNwc
        $beginningPpe = $endingPpe
        $beginningOther = $endingOther
        $beginningDebt = $endingDebt
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = $last.Revenue * (1 + $Config.G)
    [decimal]$period11OperatingIncome = $period11Revenue * $last.OperatingMargin
    [decimal]$period11Interest = $last.Debt * $debtInterestRate
    [decimal]$period11Pretax = $period11OperatingIncome - $period11Interest
    [decimal]$period11Tax = $period11Pretax * $taxRate
    [decimal]$period11ConsolidatedNetIncome = $period11Pretax - $period11Tax
    [decimal]$period11Nci = $period11ConsolidatedNetIncome * $nciShareOfAfterTaxIncome
    [decimal]$period11NetIncomeCommon = $period11ConsolidatedNetIncome - $period11Nci
    [decimal]$period11Nopat = $period11OperatingIncome * (1 - $taxRate)
    [decimal]$returnOnNewCapital = $DiscountRate
    if ($Config.HasTerminalMoat) { $returnOnNewCapital = $Config.R }
    [decimal]$period11ReinvestmentShare = $Config.G / $returnOnNewCapital
    [decimal]$period11NetInvestment = $period11ReinvestmentShare * $period11Nopat
    [decimal]$period11NetBorrowing = 0
    if (-not $NoNewBorrowing) { $period11NetBorrowing = $debtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncomeCommon - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $Config.G)
    [decimal]$pvTerminal = $terminalValue / $discountDenominator
    [decimal]$unflooredEquityValue = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$unflooredPerShare = $unflooredEquityValue / $dilutedShares
    [decimal]$flooredPerShare = $unflooredPerShare
    if ($flooredPerShare -lt 0) { $flooredPerShare = 0 }

    [pscustomobject]@{
        Id = $Config.Id
        Name = $Config.Name
        Probability = $Config.Probability
        DiscountRate = $DiscountRate
        G = $Config.G
        R = $returnOnNewCapital
        ReinvestmentShare = $period11ReinvestmentShare
        Rows = $rows
        PvExplicit = $pvExplicit
        Period11Nopat = $period11Nopat
        Period11NetIncomeCommon = $period11NetIncomeCommon
        Period11NetInvestment = $period11NetInvestment
        Period11NetBorrowing = $period11NetBorrowing
        Period11OwnerCashFlow = $period11OwnerCashFlow
        TerminalValue = $terminalValue
        PvTerminal = $pvTerminal
        ExcessAssets = $excessAssets
        UnflooredEquityValue = $unflooredEquityValue
        UnflooredPerShare = $unflooredPerShare
        FlooredPerShare = $flooredPerShare
    }
}

function Format-Millions([decimal]$Value) { return ('{0:N0}' -f $Value) }
function Format-Percent([decimal]$Value) { return ('{0:N2}%' -f ($Value * 100)) }

'KNOWN CHECK: {0} + {1} = {2}' -f $knownOne, $knownTwo, $knownResult
'CONSTANTS: r={0}; Treasury={1}; ERP={2}; shares={3:N0}; min cash={4:N3}; investments={5:N0}; excess assets={6:N3}; invested capital={7:N3}; L={8}; debt rate={9}; opening NWC={10:N3}; opening other net operating assets={11:N3}' -f (Format-Percent $baseDiscountRate), (Format-Percent $treasury10Year), (Format-Percent $equityRiskPremium), $dilutedShares, $minimumOperatingCash, $disclosedInvestments, $excessAssets, $investedCapital, (Format-Percent $debtShare), (Format-Percent $debtInterestRate), $openingNwc, $openingOtherNetOperatingAssets
'RETURNS: model-consistent Walmart TTM ROIC={0}; Costco FY2026 model-consistent ROIC={1}' -f (Format-Percent $historicalRoic), (Format-Percent $costcoRoic)

$baseResults = @()
$sensitivityResults = @()
foreach ($outcome in $outcomes) {
    $base = Get-OutcomeValue -Config $outcome -DiscountRate $baseDiscountRate
    $minus = Get-OutcomeValue -Config $outcome -DiscountRate ($baseDiscountRate - [decimal]0.01)
    $plus = Get-OutcomeValue -Config $outcome -DiscountRate ($baseDiscountRate + [decimal]0.01)
    $noBorrow = Get-OutcomeValue -Config $outcome -DiscountRate $baseDiscountRate -NoNewBorrowing $true
    $hold = Get-OutcomeValue -Config $outcome -DiscountRate $baseDiscountRate -HoldPreFadeRatios $true
    $baseResults += $base
    $sensitivityResults += [pscustomobject]@{
        Id = $outcome.Id
        Minus100bp = $minus.FlooredPerShare
        Plus100bp = $plus.FlooredPerShare
        NoNewBorrowing = $noBorrow.FlooredPerShare
        HoldPreFadeRatios = $hold.FlooredPerShare
    }

    ''
    'OUTCOME {0}: {1}' -f $base.Id, $base.Name
    'Forecast schedule (USD millions):'
    $base.Rows | ForEach-Object {
        'P{0}|{1}|US={2}|Intl={3}|Sams={4}|Revenue={5}|OpInc={6}|OpMargin={7}|SBC={8}|Interest={9}|Tax={10}|NCI={11}|NICommon={12}|D&A={13}|Capex={14}|WCInv={15}|OtherReinv={16}|NetBorrow={17}|OwnerCF={18}|PV={19}' -f `
            $_.Period,$_.EndDate,(Format-Millions $_.UsRevenue),(Format-Millions $_.InternationalRevenue),(Format-Millions $_.SamsRevenue),(Format-Millions $_.Revenue),(Format-Millions $_.OperatingIncome),(Format-Percent $_.OperatingMargin),(Format-Millions $_.Sbc),(Format-Millions $_.Interest),(Format-Millions $_.Tax),(Format-Millions $_.NciIncome),(Format-Millions $_.NetIncomeCommon),(Format-Millions $_.DA),(Format-Millions $_.Capex),(Format-Millions $_.WcInvestment),(Format-Millions $_.OtherReinvestment),(Format-Millions $_.NetBorrowing),(Format-Millions $_.OwnerCashFlow),(Format-Millions $_.PvOwnerCashFlow)
    }
    'Operating balance sheet schedule (USD millions):'
    $base.Rows | ForEach-Object {
        'P{0}|NWC={1}|NetPPE={2}|OtherNetOpAssets={3}|InvestedCapital={4}|Debt={5}|OwnerCapital={6}|Check={7:N2}' -f `
            $_.Period,(Format-Millions $_.EndingNwc),(Format-Millions $_.NetPpe),(Format-Millions $_.OtherNetOperatingAssets),(Format-Millions $_.InvestedCapital),(Format-Millions $_.Debt),(Format-Millions $_.OwnerCapital),$_.BalanceCheck
    }
    'VALUATION|PV explicit={0}|P11 NOPAT={1}|P11 NI common={2}|P11 reinvestment={3}|P11 borrowing={4}|P11 owner CF={5}|TV={6}|PV TV={7}|Excess assets={8}|Unfloored equity={9}|Unfloored/share={10:N2}|Floored/share={11:N2}|g={12}|R={13}|Reinvestment share={14}' -f `
        (Format-Millions $base.PvExplicit),(Format-Millions $base.Period11Nopat),(Format-Millions $base.Period11NetIncomeCommon),(Format-Millions $base.Period11NetInvestment),(Format-Millions $base.Period11NetBorrowing),(Format-Millions $base.Period11OwnerCashFlow),(Format-Millions $base.TerminalValue),(Format-Millions $base.PvTerminal),(Format-Millions $base.ExcessAssets),(Format-Millions $base.UnflooredEquityValue),$base.UnflooredPerShare,$base.FlooredPerShare,(Format-Percent $base.G),(Format-Percent $base.R),(Format-Percent $base.ReinvestmentShare)
}

''
'SENSITIVITIES (per share):'
$sensitivityResults | ForEach-Object {
    '{0}|r-100bp={1:N2}|r+100bp={2:N2}|no borrowing={3:N2}|P3 ratios held={4:N2}' -f $_.Id,$_.Minus100bp,$_.Plus100bp,$_.NoNewBorrowing,$_.HoldPreFadeRatios
}

[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
foreach ($result in $baseResults) {
    $probabilitySum += $result.Probability
    $weightedValue += $result.Probability * $result.FlooredPerShare
}
''
'OUTCOMES:'
$baseResults | ForEach-Object {
    '{0}|{1}|probability={2:N2}|value/share={3:N2}|unfloored/share={4:N2}' -f $_.Id,$_.Name,$_.Probability,$_.FlooredPerShare,$_.UnflooredPerShare
}
'Probability sum={0:N2}|Probability-weighted value/share={1:N2}' -f $probabilitySum,$weightedValue
