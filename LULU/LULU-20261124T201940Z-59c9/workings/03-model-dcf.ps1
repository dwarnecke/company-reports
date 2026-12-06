# LULU model-stage outcome DCF and recovery calculations
# Units: USD millions except per-share values, dates, ratios, and probabilities.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Inputs
# -----------------------------

# Valuation constants.
[datetime]$valuationDate = [datetime]'2026-11-24'
[decimal]$treasury10Year = [decimal]0.0492       # U.S. Treasury, 2026-11-23
[decimal]$equityRiskPremium = [decimal]0.0441    # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$discountRate = $treasury10Year + $equityRiskPremium
[decimal]$dilutedShares = [decimal]110.731
[decimal]$debtShare = [decimal]0
[decimal]$taxRate = [decimal]0.30

# Small known calculation checks. Discount factors are built by repeated division,
# not by [math]::Pow (which would return a double).
[decimal]$knownOnePlusR = [decimal]1.10
[decimal]$knownDiscountFactor = [decimal]1
$knownDiscountFactor = $knownDiscountFactor / $knownOnePlusR
$knownDiscountFactor = $knownDiscountFactor / $knownOnePlusR
[decimal]$knownDiscounted100 = [decimal]100 * $knownDiscountFactor
[decimal]$knownExpected = [decimal]'82.64462809917355371900826446'
[decimal]$knownDifference = $knownDiscounted100 - $knownExpected
if ($knownDifference -lt [decimal]0) { $knownDifference = -$knownDifference }
if ($knownDifference -gt [decimal]'0.0000000000000000000000001') {
    throw "Known discount check failed: $knownDiscounted100"
}

# Latest filed balance sheet, 2026-08-02, adjusted only for the disclosed
# post-quarter repurchase through 2026-08-28. Other unreported cash movements
# through the valuation date are assumed net zero.
[decimal]$filedCash = [decimal]1389.737
[decimal]$disclosedPostQuarterRepurchase = [decimal]118.800
[decimal]$valuationCashProxy = $filedCash - $disclosedPostQuarterRepurchase
[decimal]$fy2026GuidanceMidpointRevenue = ([decimal]10350 + [decimal]10500) / [decimal]2
[decimal]$minimumOperatingCashRatio = [decimal]0.05
[decimal]$minimumOperatingCash = $fy2026GuidanceMidpointRevenue * $minimumOperatingCashRatio
[decimal]$fy2025OutsideUsCash = [decimal]935.100
[decimal]$fy2025TotalCash = [decimal]1807.202
[decimal]$domesticCashFraction = ([decimal]1 - ($fy2025OutsideUsCash / $fy2025TotalCash))
[decimal]$grossExcessCash = $valuationCashProxy - $minimumOperatingCash
[decimal]$excessAssets = $grossExcessCash * $domesticCashFraction

# Latest operating balance sheet inputs, 2026-08-02.
[decimal]$openingAccountsReceivable = [decimal]171.164
[decimal]$openingInventory = [decimal]1711.450
[decimal]$openingPrepaids = [decimal]193.288
[decimal]$openingAccountsPayable = [decimal]346.717
[decimal]$openingAccruedLiabilities = [decimal]584.912
[decimal]$openingAccruedCompensation = [decimal]122.747
[decimal]$openingGiftCards = [decimal]277.318
[decimal]$openingOtherCurrentLiabilities = [decimal]35.933
[decimal]$openingNetPpe = [decimal]2046.363
[decimal]$openingRouAssets = [decimal]1947.077
[decimal]$openingLeaseLiabilities = [decimal]2141.127
[decimal]$openingGoodwillAndIntangibles = [decimal]188.370
[decimal]$openingOtherOperatingAssets = [decimal]332.644
[decimal]$openingOtherNoncurrentLiabilities = [decimal]60.288
[decimal]$openingNwc = $openingAccountsReceivable + $openingInventory + $openingPrepaids `
    - $openingAccountsPayable - $openingAccruedLiabilities - $openingAccruedCompensation `
    - $openingGiftCards - $openingOtherCurrentLiabilities

# Component ratios use TTM revenue. Inventory becomes the residual that makes
# each outcome's stated operating-NWC ratio balance.
[decimal]$ttmRevenue = [decimal]11093.955
[decimal]$accountsReceivableRatio = $openingAccountsReceivable / $ttmRevenue
[decimal]$prepaidsRatio = $openingPrepaids / $ttmRevenue
[decimal]$accountsPayableRatio = $openingAccountsPayable / $ttmRevenue
[decimal]$accruedLiabilitiesRatio = $openingAccruedLiabilities / $ttmRevenue
[decimal]$accruedCompensationRatio = $openingAccruedCompensation / $ttmRevenue
[decimal]$giftCardRatio = $openingGiftCards / $ttmRevenue
[decimal]$otherCurrentLiabilitiesRatio = $openingOtherCurrentLiabilities / $ttmRevenue
[decimal]$rouAssetRatio = $openingRouAssets / $ttmRevenue
[decimal]$leaseLiabilityRatio = $openingLeaseLiabilities / $ttmRevenue
[decimal]$otherOperatingAssetRatio = $openingOtherOperatingAssets / $ttmRevenue
[decimal]$otherNoncurrentLiabilityRatio = $openingOtherNoncurrentLiabilities / $ttmRevenue

# Period-1 bridge. FY2025 provides the most recent reported full quarterly
# seasonality. FY2026 Q4 remaining at the valuation date is 68/91 days; the
# FY2027 portion includes Q1-Q3 plus 24/91 of Q4.
[decimal]$fy2025Revenue = [decimal]11102.600
[decimal]$fy2025FirstThreeQuartersRevenue = [decimal]7461.799
[decimal]$fy2025Q4Share = ($fy2025Revenue - $fy2025FirstThreeQuartersRevenue) / $fy2025Revenue
[decimal]$remainingFy2026Weight = $fy2025Q4Share * ([decimal]68 / [decimal]91)
[decimal]$throughNov24Fy2027Weight = ([decimal]1 - $fy2025Q4Share) + ($fy2025Q4Share * ([decimal]24 / [decimal]91))

# Management's FY2026 revenue midpoint allocated by segment. This allocation is
# a model judgment informed by H1 regional growth and sums exactly to guidance.
$fy2026SegmentRevenue = [ordered]@{
    Americas = [decimal]7020
    China = [decimal]1895
    RestOfWorld = [decimal]1510
}

# Historical ROIC approximation: normalized TTM NOPAT over average operating
# invested capital (equity less cash above 5% of revenue); leases are operating.
[decimal]$normalizedTtmOperatingIncome = [decimal]1864.575
[decimal]$fy2025Equity = [decimal]4961.840
[decimal]$aug2026Equity = [decimal]4791.174
[decimal]$fy2025MinimumCash = $fy2025Revenue * $minimumOperatingCashRatio
[decimal]$fy2025ExcessCash = $fy2025TotalCash - $fy2025MinimumCash
[decimal]$aug2026MinimumCash = $ttmRevenue * $minimumOperatingCashRatio
[decimal]$aug2026ExcessCash = $filedCash - $aug2026MinimumCash
[decimal]$beginInvestedCapital = $fy2025Equity - $fy2025ExcessCash
[decimal]$endInvestedCapital = $aug2026Equity - $aug2026ExcessCash
[decimal]$averageInvestedCapital = ($beginInvestedCapital + $endInvestedCapital) / [decimal]2
[decimal]$historicalRoic = ($normalizedTtmOperatingIncome * ([decimal]1 - $taxRate)) / $averageInvestedCapital

function New-DecimalArray([object[]]$values) {
    [decimal[]]$result = @()
    foreach ($value in $values) { $result += [decimal]$value }
    return ,$result
}

function Assert-Ten([string]$name, [decimal[]]$values) {
    if ($values.Count -ne 10) { throw "$name must have ten values" }
}

# W1-W3 assumptions. Revenue growth arrays apply from period 2 through period 10;
# FY2027 growth is used only to construct period 1.
$scenarios = @(
    [pscustomobject]@{
        Id='W1'; Name='Product renewal'; Probability=[decimal]0.30
        Fy2027SegmentGrowth=[ordered]@{Americas=[decimal]-0.01; China=[decimal]0.07; RestOfWorld=[decimal]0.05}
        AmericasGrowth=New-DecimalArray @(0.04,0.06,0.055,0.05,0.045,0.04,0.035,0.032,0.030)
        ChinaGrowth=New-DecimalArray @(0.08,0.08,0.07,0.06,0.05,0.045,0.04,0.038,0.035)
        RestOfWorldGrowth=New-DecimalArray @(0.06,0.07,0.06,0.055,0.05,0.045,0.04,0.038,0.035)
        GrossMargin=New-DecimalArray @(0.545,0.550,0.560,0.570,0.575,0.575,0.573,0.570,0.568,0.565)
        OperatingMargin=New-DecimalArray @(0.135,0.145,0.160,0.170,0.167,0.164,0.160,0.157,0.153,0.150)
        DaRatio=New-DecimalArray @(0.050,0.050,0.050,0.050,0.049,0.048,0.047,0.046,0.044,0.042)
        CapexRatio=New-DecimalArray @(0.062,0.062,0.060,0.058,0.057,0.056,0.055,0.054,0.053,0.053)
        NwcRatio=New-DecimalArray @(0.070,0.070,0.068,0.065,0.064,0.063,0.062,0.061,0.060,0.060)
        OtherReinvestmentRatio=New-DecimalArray @(0.0075,0.0075,0.0070,0.0065,0.0060,0.0055,0.0050,0.0045,0.0040,0.0040)
        SbcRatio=New-DecimalArray @(0.0090,0.0090,0.0090,0.0085,0.0080,0.0080,0.0075,0.0075,0.0070,0.0070)
        G=[decimal]0.025; R=[decimal]0.1577
    },
    [pscustomobject]@{
        Id='W2'; Name='Regional franchise'; Probability=[decimal]0.40
        Fy2027SegmentGrowth=[ordered]@{Americas=[decimal]-0.03; China=[decimal]0.10; RestOfWorld=[decimal]0.07}
        AmericasGrowth=New-DecimalArray @(-0.01,0.00,0.01,0.015,0.018,0.020,0.020,0.020,0.020)
        ChinaGrowth=New-DecimalArray @(0.09,0.08,0.07,0.06,0.055,0.050,0.045,0.040,0.040)
        RestOfWorldGrowth=New-DecimalArray @(0.07,0.06,0.055,0.050,0.045,0.040,0.038,0.035,0.035)
        GrossMargin=New-DecimalArray @(0.540,0.535,0.540,0.545,0.545,0.544,0.543,0.542,0.541,0.540)
        OperatingMargin=New-DecimalArray @(0.130,0.128,0.132,0.138,0.137,0.136,0.135,0.133,0.1315,0.130)
        DaRatio=New-DecimalArray @(0.050,0.050,0.049,0.048,0.047,0.046,0.045,0.043,0.041,0.040)
        CapexRatio=New-DecimalArray @(0.058,0.058,0.057,0.056,0.0555,0.055,0.0545,0.054,0.0535,0.0535)
        NwcRatio=New-DecimalArray @(0.072,0.073,0.072,0.070,0.069,0.068,0.067,0.066,0.065,0.065)
        OtherReinvestmentRatio=New-DecimalArray @(0.0075,0.0075,0.0070,0.0065,0.0060,0.0055,0.0050,0.0045,0.0040,0.0040)
        SbcRatio=New-DecimalArray @(0.0090,0.0090,0.0090,0.0085,0.0085,0.0080,0.0080,0.0080,0.0080,0.0080)
        G=[decimal]0.025; R=[decimal]0.1200
    },
    [pscustomobject]@{
        Id='W3'; Name='Brand commoditization'; Probability=[decimal]0.25
        Fy2027SegmentGrowth=[ordered]@{Americas=[decimal]-0.07; China=[decimal]-0.01; RestOfWorld=[decimal]-0.02}
        AmericasGrowth=New-DecimalArray @(-0.05,-0.03,-0.01,0.00,0.005,0.010,0.0125,0.015,0.015)
        ChinaGrowth=New-DecimalArray @(-0.03,-0.02,-0.01,0.00,0.005,0.010,0.0125,0.015,0.015)
        RestOfWorldGrowth=New-DecimalArray @(-0.02,-0.01,0.00,0.005,0.010,0.0125,0.015,0.015,0.015)
        GrossMargin=New-DecimalArray @(0.520,0.500,0.480,0.460,0.460,0.465,0.470,0.475,0.480,0.480)
        OperatingMargin=New-DecimalArray @(0.100,0.085,0.070,0.055,0.055,0.056,0.057,0.058,0.059,0.060)
        DaRatio=New-DecimalArray @(0.048,0.047,0.046,0.045,0.043,0.041,0.039,0.036,0.033,0.031)
        CapexRatio=New-DecimalArray @(0.045,0.040,0.035,0.030,0.030,0.031,0.032,0.033,0.034,0.035)
        NwcRatio=New-DecimalArray @(0.075,0.080,0.085,0.090,0.085,0.080,0.077,0.074,0.072,0.070)
        OtherReinvestmentRatio=New-DecimalArray @(0.0050,0.0040,0.0030,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020)
        SbcRatio=New-DecimalArray @(0.0080,0.0070,0.0060,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050,0.0050)
        G=[decimal]0.015; R=$discountRate
    }
)

foreach ($scenario in $scenarios) {
    Assert-Ten "$($scenario.Id) gross margin" $scenario.GrossMargin
    Assert-Ten "$($scenario.Id) operating margin" $scenario.OperatingMargin
    Assert-Ten "$($scenario.Id) D&A" $scenario.DaRatio
    Assert-Ten "$($scenario.Id) capex" $scenario.CapexRatio
    Assert-Ten "$($scenario.Id) NWC" $scenario.NwcRatio
    Assert-Ten "$($scenario.Id) other reinvestment" $scenario.OtherReinvestmentRatio
    Assert-Ten "$($scenario.Id) SBC" $scenario.SbcRatio
}

function Get-PeriodDates {
    $dates = @()
    for ($period=1; $period -le 10; $period++) {
        $dates += $valuationDate.AddYears($period)
    }
    return ,$dates
}

function Get-RevenueSchedule($scenario) {
    [decimal]$fy2027Americas = $fy2026SegmentRevenue.Americas * ([decimal]1 + $scenario.Fy2027SegmentGrowth.Americas)
    [decimal]$fy2027China = $fy2026SegmentRevenue.China * ([decimal]1 + $scenario.Fy2027SegmentGrowth.China)
    [decimal]$fy2027Rest = $fy2026SegmentRevenue.RestOfWorld * ([decimal]1 + $scenario.Fy2027SegmentGrowth.RestOfWorld)

    [decimal[]]$americas = @($fy2026SegmentRevenue.Americas * $remainingFy2026Weight + $fy2027Americas * $throughNov24Fy2027Weight)
    [decimal[]]$china = @($fy2026SegmentRevenue.China * $remainingFy2026Weight + $fy2027China * $throughNov24Fy2027Weight)
    [decimal[]]$rest = @($fy2026SegmentRevenue.RestOfWorld * $remainingFy2026Weight + $fy2027Rest * $throughNov24Fy2027Weight)
    for ($index=0; $index -lt 9; $index++) {
        $americas += $americas[-1] * ([decimal]1 + $scenario.AmericasGrowth[$index])
        $china += $china[-1] * ([decimal]1 + $scenario.ChinaGrowth[$index])
        $rest += $rest[-1] * ([decimal]1 + $scenario.RestOfWorldGrowth[$index])
    }
    return [pscustomobject]@{ Americas=$americas; China=$china; RestOfWorld=$rest }
}

function Get-Valuation($scenario, [decimal]$rate, [bool]$noNewBorrowing, [bool]$holdPreFadeRatios) {
    $dates = Get-PeriodDates
    $revenueSchedule = Get-RevenueSchedule $scenario
    $rows = @()
    [decimal]$openingDebt = [decimal]0
    [decimal]$priorNwc = $openingNwc
    [decimal]$priorPpe = $openingNetPpe
    [decimal]$priorOtherOperatingAssets = $openingOtherOperatingAssets
    [decimal]$discountFactor = [decimal]1
    [decimal]$pvExplicit = [decimal]0
    [int]$preFadeIndex = 3 # period 4 is the last pre-fade year

    for ($index=0; $index -lt 10; $index++) {
        [decimal]$revenue = $revenueSchedule.Americas[$index] + $revenueSchedule.China[$index] + $revenueSchedule.RestOfWorld[$index]
        [int]$ratioIndex = $index
        if ($holdPreFadeRatios -and $index -gt $preFadeIndex) { $ratioIndex = $preFadeIndex }

        [decimal]$grossMargin = $scenario.GrossMargin[$index]
        [decimal]$operatingMargin = $scenario.OperatingMargin[$ratioIndex]
        [decimal]$grossProfit = $revenue * $grossMargin
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$sgaAndAmortization = $grossProfit - $operatingIncome
        [decimal]$sbc = $revenue * $scenario.SbcRatio[$index]
        [decimal]$interestExpense = $openingDebt * $rate
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense
        [decimal]$taxExpense = $pretaxIncome * $taxRate
        [decimal]$netIncome = $pretaxIncome - $taxExpense
        [decimal]$da = $revenue * $scenario.DaRatio[$ratioIndex]
        [decimal]$capex = $revenue * $scenario.CapexRatio[$ratioIndex]
        [decimal]$nwc = $revenue * $scenario.NwcRatio[$ratioIndex]
        [decimal]$workingCapitalInvestment = $nwc - $priorNwc
        [decimal]$otherReinvestment = $revenue * $scenario.OtherReinvestmentRatio[$index]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$borrowingShare = $debtShare
        if ($noNewBorrowing) { $borrowingShare = [decimal]0 }
        [decimal]$netBorrowing = $borrowingShare * $netInvestment
        [decimal]$closingDebt = $openingDebt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        # Balanced operating balance sheet. The inventory ratio is the residual
        # that delivers the scenario NWC ratio; owner capital is the balancing line.
        [decimal]$operatingCash = $revenue * $minimumOperatingCashRatio
        [decimal]$accountsReceivable = $revenue * $accountsReceivableRatio
        [decimal]$prepaids = $revenue * $prepaidsRatio
        [decimal]$accountsPayable = $revenue * $accountsPayableRatio
        [decimal]$accruedLiabilities = $revenue * $accruedLiabilitiesRatio
        [decimal]$accruedCompensation = $revenue * $accruedCompensationRatio
        [decimal]$giftCards = $revenue * $giftCardRatio
        [decimal]$otherCurrentLiabilities = $revenue * $otherCurrentLiabilitiesRatio
        [decimal]$inventoryRatio = $scenario.NwcRatio[$ratioIndex] + $accountsPayableRatio + $accruedLiabilitiesRatio `
            + $accruedCompensationRatio + $giftCardRatio + $otherCurrentLiabilitiesRatio `
            - $accountsReceivableRatio - $prepaidsRatio
        [decimal]$inventory = $revenue * $inventoryRatio
        [decimal]$rouAssets = $revenue * $rouAssetRatio
        [decimal]$leaseLiabilities = $revenue * $leaseLiabilityRatio
        [decimal]$otherOperatingAssets = $revenue * $otherOperatingAssetRatio
        [decimal]$otherAssetAmortization = $priorOtherOperatingAssets + $otherReinvestment - $otherOperatingAssets
        [decimal]$ppeDepreciation = $da - $otherAssetAmortization
        if ($ppeDepreciation -lt [decimal]0) { throw "Implied PPE depreciation is negative in $($scenario.Id) period $($index+1)" }
        [decimal]$netPpe = $priorPpe + $capex - $ppeDepreciation
        [decimal]$otherNoncurrentLiabilities = $revenue * $otherNoncurrentLiabilityRatio
        [decimal]$operatingCurrentAssets = $operatingCash + $accountsReceivable + $inventory + $prepaids
        [decimal]$operatingCurrentLiabilities = $accountsPayable + $accruedLiabilities + $accruedCompensation + $giftCards + $otherCurrentLiabilities
        [decimal]$totalOperatingAssets = $operatingCurrentAssets + $netPpe + $rouAssets + $openingGoodwillAndIntangibles + $otherOperatingAssets
        [decimal]$totalOperatingLiabilities = $operatingCurrentLiabilities + $leaseLiabilities + $otherNoncurrentLiabilities
        [decimal]$ownerCapital = $totalOperatingAssets - $totalOperatingLiabilities - $closingDebt
        [decimal]$balanceCheck = $totalOperatingAssets - $totalOperatingLiabilities - $closingDebt - $ownerCapital

        $discountFactor = $discountFactor / ([decimal]1 + $rate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvExplicit += $presentValue

        $rows += [pscustomobject]@{
            Period=$index+1; EndDate=$dates[$index]; AmericasRevenue=$revenueSchedule.Americas[$index]
            ChinaRevenue=$revenueSchedule.China[$index]; RestOfWorldRevenue=$revenueSchedule.RestOfWorld[$index]
            Revenue=$revenue; GrossMargin=$grossMargin; GrossProfit=$grossProfit
            SgaAndAmortization=$sgaAndAmortization; Sbc=$sbc; OperatingMargin=$operatingMargin
            OperatingIncome=$operatingIncome; InterestExpense=$interestExpense; PretaxIncome=$pretaxIncome
            TaxExpense=$taxExpense; NetIncome=$netIncome; DA=$da; Capex=$capex; Nwc=$nwc
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactor; PresentValue=$presentValue; OperatingCash=$operatingCash
            OperatingCurrentAssets=$operatingCurrentAssets; NetPpe=$netPpe; RouAssets=$rouAssets
            GoodwillAndIntangibles=$openingGoodwillAndIntangibles; OtherOperatingAssets=$otherOperatingAssets
            TotalOperatingAssets=$totalOperatingAssets; OperatingCurrentLiabilities=$operatingCurrentLiabilities
            LeaseLiabilities=$leaseLiabilities; OtherNoncurrentLiabilities=$otherNoncurrentLiabilities
            TotalOperatingLiabilities=$totalOperatingLiabilities; Debt=$closingDebt; OwnerCapital=$ownerCapital
            BalanceCheck=$balanceCheck; OtherAssetAmortization=$otherAssetAmortization
        }

        $openingDebt = $closingDebt
        $priorNwc = $nwc
        $priorPpe = $netPpe
        $priorOtherOperatingAssets = $otherOperatingAssets
    }

    [decimal]$terminalMargin = $scenario.OperatingMargin[9]
    if ($holdPreFadeRatios) { $terminalMargin = $scenario.OperatingMargin[$preFadeIndex] }
    [decimal]$period11Revenue = $rows[9].Revenue * ([decimal]1 + $scenario.G)
    [decimal]$period11OperatingIncome = $period11Revenue * $terminalMargin
    [decimal]$period11Nopat = $period11OperatingIncome * ([decimal]1 - $taxRate)
    [decimal]$period11NetIncome = $period11Nopat # no funded debt or excess-cash income
    [decimal]$period11NetInvestment = ($scenario.G / $scenario.R) * $period11Nopat
    [decimal]$terminalBorrowingShare = $debtShare
    if ($noNewBorrowing) { $terminalBorrowingShare = [decimal]0 }
    [decimal]$period11NetBorrowing = $terminalBorrowingShare * $period11NetInvestment
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($rate - $scenario.G)
    [decimal]$pvTerminal = $terminalValue * $rows[9].DiscountFactor
    [decimal]$unflooredEquityValue = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$flooredEquityValue = $unflooredEquityValue
    if ($flooredEquityValue -lt [decimal]0) { $flooredEquityValue = [decimal]0 }
    [decimal]$perShareValue = $flooredEquityValue / $dilutedShares

    return [pscustomobject]@{
        Id=$scenario.Id; Name=$scenario.Name; Rows=$rows; Rate=$rate; G=$scenario.G; R=$scenario.R
        PvExplicit=$pvExplicit; Period11Nopat=$period11Nopat; Period11NetInvestment=$period11NetInvestment
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        UnflooredEquityValue=$unflooredEquityValue; FlooredEquityValue=$flooredEquityValue
        PerShareValue=$perShareValue; ReinvestmentShare=($scenario.G/$scenario.R)
    }
}

$results = @()
$sensitivities = @()
foreach ($scenario in $scenarios) {
    $base = Get-Valuation $scenario $discountRate $false $false
    $minus100 = Get-Valuation $scenario ($discountRate - [decimal]0.01) $false $false
    $plus100 = Get-Valuation $scenario ($discountRate + [decimal]0.01) $false $false
    $noBorrowing = Get-Valuation $scenario $discountRate $true $false
    $heldRatios = Get-Valuation $scenario $discountRate $false $true
    $results += $base
    $sensitivities += [pscustomobject]@{
        Id=$scenario.Id; Minus100=$minus100.PerShareValue; Plus100=$plus100.PerShareValue
        NoBorrowing=$noBorrowing.PerShareValue; HeldRatios=$heldRatios.PerShareValue
    }
}

# W4 recovery analysis. Claims include operating liabilities in full, leases at
# 50% negotiated recovery, deferred tax liabilities in full, and restructuring
# costs equal to 5% of FY2026 midpoint revenue. This is a stress recovery, not a DCF.
$w4Recovery = [ordered]@{
    Cash = $valuationCashProxy
    AccountsReceivable = $openingAccountsReceivable * [decimal]0.95
    Inventory = $openingInventory * [decimal]0.40
    PrepaidTaxes = [decimal]479.948 * [decimal]0.80
    PrepaidsAndOtherCurrent = $openingPrepaids * [decimal]0.10
    NetPpe = $openingNetPpe * [decimal]0.20
    RouAssets = [decimal]0
    GoodwillAndIntangibles = [decimal]0
    DeferredTaxAssets = [decimal]24.537 * [decimal]0.50
    OtherNoncurrentAssets = $openingOtherOperatingAssets * [decimal]0.25
}
$w4Claims = [ordered]@{
    AccountsPayable = $openingAccountsPayable
    AccruedLiabilities = $openingAccruedLiabilities
    AccruedCompensation = $openingAccruedCompensation
    CurrentIncomeTaxes = [decimal]67.375
    GiftCards = $openingGiftCards
    OtherCurrentLiabilities = $openingOtherCurrentLiabilities
    LeaseClaims = $openingLeaseLiabilities * [decimal]0.50
    DeferredTaxLiabilities = [decimal]56.987
    OtherNoncurrentLiabilities = $openingOtherNoncurrentLiabilities
    RestructuringAndAdministration = $fy2026GuidanceMidpointRevenue * [decimal]0.05
}
function Get-Sum([System.Collections.IDictionary]$items) {
    [decimal]$sum = [decimal]0
    foreach ($value in $items.Values) { $sum += [decimal]$value }
    return $sum
}
[decimal]$w4RecoveredAssets = Get-Sum $w4Recovery
[decimal]$w4TotalClaims = Get-Sum $w4Claims
[decimal]$w4UnflooredEquity = $w4RecoveredAssets - $w4TotalClaims
[decimal]$w4FlooredEquity = $w4UnflooredEquity
if ($w4FlooredEquity -lt [decimal]0) { $w4FlooredEquity = [decimal]0 }
[decimal]$w4UnflooredPerShare = $w4UnflooredEquity / $dilutedShares
[decimal]$w4PerShare = $w4FlooredEquity / $dilutedShares

# Probability checks and weighted value.
[decimal]$probabilityTotal = [decimal]0
[decimal]$probabilityWeightedValue = [decimal]0
foreach ($scenario in $scenarios) {
    $probabilityTotal += $scenario.Probability
    $match = $results | Where-Object Id -eq $scenario.Id
    $probabilityWeightedValue += $scenario.Probability * $match.PerShareValue
}
[decimal]$w4Probability = [decimal]0.05
$probabilityTotal += $w4Probability
$probabilityWeightedValue += $w4Probability * $w4PerShare
if ($probabilityTotal -ne [decimal]1) { throw "Probabilities do not sum to 1: $probabilityTotal" }

# -----------------------------
# Results
# -----------------------------

Write-Output ("Known calculation check: 100 / 1.10 / 1.10 = {0:N12} (PASS)" -f $knownDiscounted100)
Write-Output ("Valuation date: {0:yyyy-MM-dd}" -f $valuationDate)
Write-Output ("r: {0:P4} = Treasury {1:P4} + ERP {2:P4}" -f $discountRate,$treasury10Year,$equityRiskPremium)
Write-Output ("Shares: {0:N3}; valuation cash proxy: {1:N3}; minimum cash: {2:N3}; excess assets: {3:N3}; L: {4:P2}" -f $dilutedShares,$valuationCashProxy,$minimumOperatingCash,$excessAssets,$debtShare)
Write-Output ("Period-1 weights: remaining FY2026 {0:N6}; FY2027 through Nov. 24 {1:N6}; historical ROIC {2:P2}" -f $remainingFy2026Weight,$throughNov24Fy2027Weight,$historicalRoic)
Write-Output ""

foreach ($result in $results) {
    Write-Output ("==== {0} {1} ====" -f $result.Id,$result.Name)
    Write-Output "Revenue schedule"
    Write-Output ("{0,-3} {1,-10} {2,12} {3,12} {4,12} {5,12}" -f 'P','End','Americas','China','ROW','Total')
    foreach ($row in $result.Rows) {
        Write-Output ("{0,-3} {1,-10} {2,12:N1} {3,12:N1} {4,12:N1} {5,12:N1}" -f $row.Period,$row.EndDate.ToString('yyyy-MM-dd'),$row.AmericasRevenue,$row.ChinaRevenue,$row.RestOfWorldRevenue,$row.Revenue)
    }
    Write-Output "Income and owner cash flow schedule"
    Write-Output ("{0,-3} {1,9} {2,9} {3,10} {4,10} {5,9} {6,9} {7,9} {8,9} {9,9} {10,10} {11,9}" -f 'P','GM','OM','EBIT','NI','D&A','Capex','WC inv','Other','Borrow','Owner CF','PV')
    foreach ($row in $result.Rows) {
        Write-Output ("{0,-3} {1,9:P1} {2,9:P1} {3,10:N1} {4,10:N1} {5,9:N1} {6,9:N1} {7,9:N1} {8,9:N1} {9,9:N1} {10,10:N1} {11,9:N1}" -f $row.Period,$row.GrossMargin,$row.OperatingMargin,$row.OperatingIncome,$row.NetIncome,$row.DA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.PresentValue)
    }
    Write-Output "Balanced operating balance sheet"
    Write-Output ("{0,-3} {1,11} {2,10} {3,11} {4,11} {5,11} {6,11} {7,10} {8,11} {9,10}" -f 'P','Curr assets','Net PPE','ROU+other','Total assets','Curr liab','Lease+other','Debt','Owner cap','Check')
    foreach ($row in $result.Rows) {
        [decimal]$rouAndOther = $row.RouAssets + $row.GoodwillAndIntangibles + $row.OtherOperatingAssets
        [decimal]$leaseAndOther = $row.LeaseLiabilities + $row.OtherNoncurrentLiabilities
        Write-Output ("{0,-3} {1,11:N1} {2,10:N1} {3,11:N1} {4,11:N1} {5,11:N1} {6,11:N1} {7,10:N1} {8,11:N1} {9,10:N1}" -f $row.Period,$row.OperatingCurrentAssets,$row.NetPpe,$rouAndOther,$row.TotalOperatingAssets,$row.OperatingCurrentLiabilities,$leaseAndOther,$row.Debt,$row.OwnerCapital,$row.BalanceCheck)
    }
    Write-Output ("P11 NOPAT {0:N1}; net investment {1:N1}; owner CF {2:N1}; terminal value {3:N1}" -f $result.Period11Nopat,$result.Period11NetInvestment,$result.Period11OwnerCashFlow,$result.TerminalValue)
    Write-Output ("PV explicit {0:N1}; PV terminal {1:N1}; excess assets {2:N1}; equity {3:N1}; per share {4:N2}; R {5:P2}; g/R {6:P2}" -f $result.PvExplicit,$result.PvTerminal,$excessAssets,$result.FlooredEquityValue,$result.PerShareValue,$result.R,$result.ReinvestmentShare)
    Write-Output ""
}

Write-Output "==== W4 Formal retrenchment recovery ===="
Write-Output "Recovered assets"
foreach ($key in $w4Recovery.Keys) { Write-Output ("{0,-32} {1,12:N1}" -f $key,$w4Recovery[$key]) }
Write-Output "Claims and costs"
foreach ($key in $w4Claims.Keys) { Write-Output ("{0,-32} {1,12:N1}" -f $key,$w4Claims[$key]) }
Write-Output ("Recovered assets {0:N1}; claims/costs {1:N1}; unfloored equity {2:N1}; unfloored/share {3:N2}; floored/share {4:N2}" -f $w4RecoveredAssets,$w4TotalClaims,$w4UnflooredEquity,$w4UnflooredPerShare,$w4PerShare)
Write-Output ""

Write-Output "Sensitivities per share"
Write-Output ("{0,-3} {1,12} {2,12} {3,14} {4,14}" -f 'ID','r - 100bp','r + 100bp','No borrowing','Hold ratios')
foreach ($sensitivity in $sensitivities) {
    Write-Output ("{0,-3} {1,12:N2} {2,12:N2} {3,14:N2} {4,14:N2}" -f $sensitivity.Id,$sensitivity.Minus100,$sensitivity.Plus100,$sensitivity.NoBorrowing,$sensitivity.HeldRatios)
}
Write-Output ("Probability total {0:N2}; probability-weighted per-share value {1:N2}" -f $probabilityTotal,$probabilityWeightedValue)
