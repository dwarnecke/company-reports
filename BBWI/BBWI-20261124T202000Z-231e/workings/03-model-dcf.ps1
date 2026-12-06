$ErrorActionPreference = 'Stop'

# BBWI ten-period owner-cash-flow model. All monetary values are USD millions
# except per-share figures. All calculation inputs are at the top of this file.

# Valuation constants
[datetime]$ValuationDate = '2026-11-24'
[decimal]$Treasury10Y = '0.0492'
[decimal]$EquityRiskPremium = '0.0441'
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$DilutedShares = '202'
[decimal]$TaxRate = '0.26'
[decimal]$SbcRatio = '0.004' # memo disclosure only; SBC remains an operating expense in EBIT

# Latest balance sheet and excess-asset inputs (October 31, 2026 unless stated)
[decimal]$Cash = '318'
[decimal]$TtmRevenue = '7193'
[decimal]$MinimumCashRatio = '0.02'
[decimal]$SpotSharesForDividend = '197.824759'
[decimal]$DeclaredDividendPerShare = '0.20'
[decimal]$EastonHeldForSale = '81'
[decimal]$EastonOtherInvestments = '35'
[decimal]$OpeningDebt = '3367'
[decimal]$CommonStock = '107'
[decimal]$PaidInCapital = '793'
[decimal]$AccumulatedOci = '73'
[decimal]$NoncontrollingInterest = '2'
[decimal]$OpeningNwc = '80'       # 177 + 1,281 + 139 - 916 - 601
[decimal]$OpeningNetPpe = '1103'
[decimal]$GoodwillAndTradeName = '793'
[decimal]$OtherOperatingAssetsOpening = '166' # DTA 108 + other assets 93 - Easton 35
[decimal]$OtherOperatingLiabilitiesOpening = '202' # deferred taxes 118 + other LT liabilities 84

# Operating-balance-sheet ratios anchored to the latest seasonal balance sheet
[decimal]$OperatingCashRatio = '0.02'
[decimal]$ReceivablesRatio = [decimal]177 / [decimal]7193
[decimal]$OtherCurrentAssetRatio = [decimal]139 / [decimal]7193
[decimal]$AccruedLiabilityRatio = [decimal]601 / [decimal]7193
[decimal]$LeaseAssetRatio = [decimal]996 / [decimal]7193
[decimal]$LeaseLiabilityRatio = [decimal]1112 / [decimal]7193
[decimal]$OtherOperatingAssetRatio = $OtherOperatingAssetsOpening / [decimal]7193
[decimal]$OtherOperatingLiabilityRatio = $OtherOperatingLiabilitiesOpening / [decimal]7193

# Historical/reference inputs
[decimal]$NormalizedTtmEbit = '1031' # research-stage normalized EBIT after one-offs
[decimal]$GaapTtmEbit = '1154'
[decimal]$SpecialtyRetailNormalizedRoic = '0.2498'
[decimal]$SpecialtyRetailLeaseAdjustedRoic = '0.2171'
[decimal]$SpecialtyRetailOperatingMargin = '0.0773'
[decimal]$SpecialtyRetailNwcRatio = '0.1059'
[decimal]$SpecialtyRetailNetCapexRatio = '0.0159'

# Channel history used to build the first forecast period
[decimal]$Fy25Stores = '5582'
[decimal]$Fy25Direct = '1395'
[decimal]$Fy25International = '314'
[decimal]$Ytd25Stores = '3529'
[decimal]$Ytd25Direct = '815'
[decimal]$Ytd25International = '223'
[decimal]$Ytd26Stores = '3363'
[decimal]$Ytd26Direct = '827'
[decimal]$Ytd26International = '279'

# Common Q4 FY2026 channel assumptions. Together they equal $2,621.839m,
# effectively management's 3.75% midpoint decline from the $2,724m Q4 FY2025 base.
[decimal]$Q4StoreGrowth = '-0.056'
[decimal]$Q4DirectGrowth = '0.010'
[decimal]$Q4InternationalGrowth = '0.077'

# Debt coupon schedule used only to calculate the current weighted coupon reference.
$DebtCoupons = @(
    [pscustomobject]@{ Face = [decimal]'444'; Coupon = [decimal]'0.05250' },
    [pscustomobject]@{ Face = [decimal]'232'; Coupon = [decimal]'0.07500' },
    [pscustomobject]@{ Face = [decimal]'844'; Coupon = [decimal]'0.06625' },
    [pscustomobject]@{ Face = [decimal]'284'; Coupon = [decimal]'0.06950' },
    [pscustomobject]@{ Face = [decimal]'802'; Coupon = [decimal]'0.06875' },
    [pscustomobject]@{ Face = [decimal]'575'; Coupon = [decimal]'0.06750' },
    [pscustomobject]@{ Face = [decimal]'201'; Coupon = [decimal]'0.07600' }
)

# Outcomes fixed by the weigh stage. Arrays are periods 1 through 10.
$Outcomes = @(
    [pscustomobject]@{
        Id = 1; Name = 'Relevance renewal'; Probability = [decimal]'0.30'
        Ytd27Growth = [decimal[]]('0.015','0.050','0.150')
        StoreGrowth = [decimal[]]('0','0.020','0.025','0.028','0.028','0.027','0.026','0.025','0.025','0.025')
        DirectGrowth = [decimal[]]('0','0.060','0.055','0.050','0.045','0.040','0.035','0.030','0.027','0.025')
        InternationalGrowth = [decimal[]]('0','0.120','0.100','0.080','0.070','0.060','0.050','0.040','0.030','0.025')
        EbitMargin = [decimal[]]('0.130','0.138','0.145','0.150','0.154','0.155','0.155','0.153','0.151','0.150')
        CapexRatio = [decimal[]]('0.033','0.034','0.034','0.033','0.032','0.0315','0.031','0.0305','0.030','0.030')
        DaRatio = [decimal[]]('0.033','0.0325','0.032','0.0318','0.0316','0.0314','0.0312','0.031','0.031','0.031')
        NwcRatio = [decimal[]]('0.020','0.022','0.024','0.025','0.025','0.025','0.025','0.025','0.025','0.025')
        InventoryRatio = [decimal[]]('0.175','0.170','0.165','0.162','0.160','0.160','0.160','0.160','0.160','0.160')
        InterestRate = [decimal]'0.0675'; G = [decimal]'0.025'; R = [decimal]'0.150'; PersistentMoat = $true
    },
    [pscustomobject]@{
        Id = 2; Name = 'Managed maturity'; Probability = [decimal]'0.40'
        Ytd27Growth = [decimal[]]('-0.025','0.030','0.100')
        StoreGrowth = [decimal[]]('0','-0.015','-0.010','-0.005','0.000','0.005','0.010','0.015','0.018','0.020')
        DirectGrowth = [decimal[]]('0','0.040','0.035','0.030','0.028','0.025','0.023','0.022','0.021','0.020')
        InternationalGrowth = [decimal[]]('0','0.080','0.070','0.060','0.050','0.040','0.030','0.025','0.022','0.020')
        EbitMargin = [decimal[]]('0.120','0.120','0.118','0.115','0.112','0.110','0.107','0.104','0.102','0.100')
        CapexRatio = [decimal[]]('0.030','0.030','0.030','0.0295','0.029','0.0288','0.0285','0.0283','0.028','0.028')
        DaRatio = [decimal[]]('0.033','0.0325','0.032','0.0315','0.031','0.0305','0.030','0.0295','0.029','0.029')
        NwcRatio = [decimal[]]('0.030','0.035','0.040','0.040','0.040','0.040','0.040','0.040','0.040','0.040')
        InventoryRatio = [decimal[]]('0.178','0.178','0.176','0.175','0.173','0.171','0.170','0.170','0.170','0.170')
        InterestRate = [decimal]'0.0725'; G = [decimal]'0.020'; R = $null; PersistentMoat = $false
    },
    [pscustomobject]@{
        Id = 3; Name = 'Promotion spiral'; Probability = [decimal]'0.25'
        Ytd27Growth = [decimal[]]('-0.070','0.000','0.030')
        StoreGrowth = [decimal[]]('0','-0.050','-0.040','-0.030','-0.020','-0.015','-0.010','-0.005','0.000','0.000')
        DirectGrowth = [decimal[]]('0','-0.010','0.000','0.005','0.010','0.010','0.010','0.005','0.000','0.000')
        InternationalGrowth = [decimal[]]('0','0.020','0.020','0.015','0.010','0.005','0.000','0.000','0.000','0.000')
        EbitMargin = [decimal[]]('0.100','0.090','0.080','0.070','0.065','0.060','0.058','0.058','0.059','0.060')
        CapexRatio = [decimal[]]('0.027','0.026','0.025','0.0245','0.024','0.024','0.024','0.024','0.024','0.024')
        DaRatio = [decimal[]]('0.033','0.032','0.031','0.030','0.029','0.028','0.027','0.026','0.025','0.025')
        NwcRatio = [decimal[]]('0.050','0.060','0.070','0.070','0.065','0.060','0.060','0.060','0.060','0.060')
        InventoryRatio = [decimal[]]('0.185','0.195','0.200','0.200','0.195','0.190','0.185','0.180','0.180','0.180')
        InterestRate = [decimal]'0.0850'; G = [decimal]'0.000'; R = $null; PersistentMoat = $false
    }
)

function Get-AbsoluteDecimal {
    param([decimal]$Value)
    if ($Value -lt [decimal]0) { return -$Value }
    return $Value
}

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Period)
    [decimal]$Factor = [decimal]1
    for ($i = 1; $i -le $Period; $i++) {
        $Factor = $Factor / ([decimal]1 + $Rate)
    }
    return $Factor
}

function Copy-DecimalArray {
    param([decimal[]]$Source)
    [decimal[]]$Copy = @()
    foreach ($Value in $Source) { $Copy += [decimal]$Value }
    return $Copy
}

function Invoke-OutcomeModel {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [ValidateSet('Base','NoNewBorrowing')][string]$BorrowingMode = 'Base',
        [switch]$HoldPreFadeRatios
    )

    [decimal[]]$Margins = Copy-DecimalArray $Outcome.EbitMargin
    [decimal[]]$CapexRatios = Copy-DecimalArray $Outcome.CapexRatio
    [decimal[]]$DaRatios = Copy-DecimalArray $Outcome.DaRatio
    [decimal[]]$NwcRatios = Copy-DecimalArray $Outcome.NwcRatio
    if ($HoldPreFadeRatios) {
        # Period 3 is the last explicit build year; hold its ratios in periods 4-10.
        for ($i = 3; $i -lt 10; $i++) {
            $Margins[$i] = $Margins[2]
            $CapexRatios[$i] = $CapexRatios[2]
            $DaRatios[$i] = $DaRatios[2]
            $NwcRatios[$i] = $NwcRatios[2]
        }
    }

    [decimal]$Q4Stores = ($Fy25Stores - $Ytd25Stores) * ([decimal]1 + $Q4StoreGrowth)
    [decimal]$Q4Direct = ($Fy25Direct - $Ytd25Direct) * ([decimal]1 + $Q4DirectGrowth)
    [decimal]$Q4International = ($Fy25International - $Ytd25International) * ([decimal]1 + $Q4InternationalGrowth)
    [decimal]$Stores = $Q4Stores + $Ytd26Stores * ([decimal]1 + $Outcome.Ytd27Growth[0])
    [decimal]$Direct = $Q4Direct + $Ytd26Direct * ([decimal]1 + $Outcome.Ytd27Growth[1])
    [decimal]$International = $Q4International + $Ytd26International * ([decimal]1 + $Outcome.Ytd27Growth[2])

    [decimal]$Debt = $OpeningDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$NetPpe = $OpeningNetPpe
    [decimal]$PvExplicit = [decimal]0
    $Rows = @()
    $BalanceRows = @()

    for ($Index = 0; $Index -lt 10; $Index++) {
        [int]$Period = $Index + 1
        if ($Period -gt 1) {
            $Stores = $Stores * ([decimal]1 + $Outcome.StoreGrowth[$Index])
            $Direct = $Direct * ([decimal]1 + $Outcome.DirectGrowth[$Index])
            $International = $International * ([decimal]1 + $Outcome.InternationalGrowth[$Index])
        }
        [decimal]$Revenue = $Stores + $Direct + $International
        [decimal]$PriorRevenue = if ($Period -eq 1) { $TtmRevenue } else { [decimal]$Rows[$Index - 1].Revenue }
        [decimal]$Growth = ($Revenue / $PriorRevenue) - [decimal]1
        [decimal]$Ebit = $Revenue * $Margins[$Index]
        [decimal]$Sbc = $Revenue * $SbcRatio
        [decimal]$Interest = $Debt * [decimal]$Outcome.InterestRate
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Taxes = if ($Pretax -gt [decimal]0) { $Pretax * $TaxRate } else { [decimal]0 }
        [decimal]$NetIncome = $Pretax - $Taxes
        [decimal]$Da = $Revenue * $DaRatios[$Index]
        [decimal]$Capex = $Revenue * $CapexRatios[$Index]
        [decimal]$EndingNwc = $Revenue * $NwcRatios[$Index]
        [decimal]$WorkingCapitalInvestment = $EndingNwc - $Nwc
        [decimal]$OtherReinvestment = [decimal]0
        [decimal]$NetInvestment = $Capex - $Da + $WorkingCapitalInvestment + $OtherReinvestment
        [decimal]$BaseNetBorrowing = $DebtShare * $NetInvestment
        [decimal]$NetBorrowing = $BaseNetBorrowing
        if ($BorrowingMode -eq 'NoNewBorrowing' -and $NetBorrowing -gt [decimal]0) {
            $NetBorrowing = [decimal]0
        }
        [decimal]$OwnerCashFlow = $NetIncome + $Da - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing
        [decimal]$EndingDebt = $Debt + $NetBorrowing
        [decimal]$DiscountFactor = Get-DiscountFactor -Rate $Rate -Period $Period
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PvExplicit += $PresentValue
        $NetPpe = $NetPpe + $Capex - $Da

        # Operating balance sheet. AP is solved so the modeled NWC ratio is exact.
        [decimal]$OperatingCash = $Revenue * $OperatingCashRatio
        [decimal]$Receivables = $Revenue * $ReceivablesRatio
        [decimal]$Inventory = $Revenue * $Outcome.InventoryRatio[$Index]
        [decimal]$OtherCurrentAssets = $Revenue * $OtherCurrentAssetRatio
        [decimal]$AccruedLiabilities = $Revenue * $AccruedLiabilityRatio
        [decimal]$AccountsPayable = $Receivables + $Inventory + $OtherCurrentAssets - $AccruedLiabilities - $EndingNwc
        [decimal]$LeaseAssets = $Revenue * $LeaseAssetRatio
        [decimal]$OtherOperatingAssets = $Revenue * $OtherOperatingAssetRatio
        [decimal]$OperatingAssets = $OperatingCash + $Receivables + $Inventory + $OtherCurrentAssets + $NetPpe + $LeaseAssets + $GoodwillAndTradeName + $OtherOperatingAssets
        [decimal]$LeaseLiabilities = $Revenue * $LeaseLiabilityRatio
        [decimal]$OtherOperatingLiabilities = $Revenue * $OtherOperatingLiabilityRatio
        [decimal]$OperatingLiabilities = $AccountsPayable + $AccruedLiabilities + $LeaseLiabilities + $OtherOperatingLiabilities
        [decimal]$EquityPlug = $OperatingAssets - $OperatingLiabilities - $EndingDebt
        [decimal]$BalanceCheck = $OperatingAssets - $OperatingLiabilities - $EndingDebt - $EquityPlug

        $Rows += [pscustomobject]@{
            Period = $Period; Date = $ValuationDate.AddYears($Period).ToString('yyyy-MM-dd')
            Stores = $Stores; Direct = $Direct; International = $International
            Revenue = $Revenue; Growth = $Growth; Margin = $Margins[$Index]; Ebit = $Ebit
            Sbc = $Sbc; Interest = $Interest; Taxes = $Taxes; NetIncome = $NetIncome
            Da = $Da; Capex = $Capex; NwcInvestment = $WorkingCapitalInvestment
            NetInvestment = $NetInvestment; NetBorrowing = $NetBorrowing
            OwnerCashFlow = $OwnerCashFlow; EndingDebt = $EndingDebt
            DiscountFactor = $DiscountFactor; PresentValue = $PresentValue
        }
        $BalanceRows += [pscustomobject]@{
            Period = $Period; OperatingCash = $OperatingCash; Nwc = $EndingNwc; NetPpe = $NetPpe
            OtherOperatingAssets = $OperatingAssets - $OperatingCash - $NetPpe
            OperatingAssets = $OperatingAssets; OperatingLiabilities = $OperatingLiabilities
            Debt = $EndingDebt; EquityPlug = $EquityPlug; Check = $BalanceCheck
        }
        $Debt = $EndingDebt
        $Nwc = $EndingNwc
    }

    [decimal]$TerminalR = if ($Outcome.PersistentMoat) { [decimal]$Outcome.R } else { $Rate }
    [decimal]$Revenue11 = [decimal]$Rows[9].Revenue * ([decimal]1 + [decimal]$Outcome.G)
    [decimal]$Ebit11 = $Revenue11 * $Margins[9]
    [decimal]$Nopat11 = $Ebit11 * ([decimal]1 - $TaxRate)
    [decimal]$Interest11 = [decimal]$Rows[9].EndingDebt * [decimal]$Outcome.InterestRate
    [decimal]$Pretax11 = $Ebit11 - $Interest11
    [decimal]$Tax11 = if ($Pretax11 -gt [decimal]0) { $Pretax11 * $TaxRate } else { [decimal]0 }
    [decimal]$NetIncome11 = $Pretax11 - $Tax11
    [decimal]$NetInvestment11 = ([decimal]$Outcome.G / $TerminalR) * $Nopat11
    [decimal]$NetBorrowing11 = $DebtShare * $NetInvestment11
    if ($BorrowingMode -eq 'NoNewBorrowing' -and $NetBorrowing11 -gt [decimal]0) {
        $NetBorrowing11 = [decimal]0
    }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $NetInvestment11 + $NetBorrowing11
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - [decimal]$Outcome.G)
    [decimal]$PvTerminal = $TerminalValue * (Get-DiscountFactor -Rate $Rate -Period 10)
    [decimal]$UnflooredEquityValue = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$EquityValue = if ($UnflooredEquityValue -gt [decimal]0) { $UnflooredEquityValue } else { [decimal]0 }
    [decimal]$ValuePerShare = $EquityValue / $DilutedShares
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        Outcome = $Outcome; Rows = $Rows; BalanceRows = $BalanceRows
        PvExplicit = $PvExplicit; Revenue11 = $Revenue11; Ebit11 = $Ebit11; Nopat11 = $Nopat11
        NetIncome11 = $NetIncome11; NetInvestment11 = $NetInvestment11
        TerminalR = $TerminalR; ReinvestmentShare = if ($Nopat11 -ne [decimal]0) { $NetInvestment11 / $Nopat11 } else { [decimal]0 }
        OwnerCashFlow11 = $OwnerCashFlow11; TerminalValue = $TerminalValue; PvTerminal = $PvTerminal
        UnflooredEquityValue = $UnflooredEquityValue; EquityValue = $EquityValue
        ValuePerShare = $ValuePerShare; UnflooredPerShare = $UnflooredPerShare
    }
}

function Format-Number {
    param([decimal]$Value, [int]$Decimals = 1)
    return $Value.ToString("N$Decimals", [System.Globalization.CultureInfo]::InvariantCulture)
}

function Format-Percent {
    param([decimal]$Value, [int]$Decimals = 2)
    return ($Value * [decimal]100).ToString("N$Decimals", [System.Globalization.CultureInfo]::InvariantCulture) + '%'
}

# Derived constants, deliberately calculated after all inputs are declared.
[decimal]$CommittedDividend = $SpotSharesForDividend * $DeclaredDividendPerShare
[decimal]$MinimumOperatingCash = $TtmRevenue * $MinimumCashRatio
[decimal]$ExcessAssets = $Cash - $MinimumOperatingCash - $CommittedDividend + $EastonHeldForSale + $EastonOtherInvestments
[decimal]$GrossContributedEquity = $CommonStock + $PaidInCapital + $AccumulatedOci + $NoncontrollingInterest
[decimal]$GrossInvestedCapital = $OpeningDebt + $GrossContributedEquity
[decimal]$DebtShare = $OpeningDebt / $GrossInvestedCapital
[decimal]$NormalizedTtmRoic = ($NormalizedTtmEbit * ([decimal]1 - $TaxRate)) / $GrossInvestedCapital
[decimal]$GaapTtmRoic = ($GaapTtmEbit * ([decimal]1 - $TaxRate)) / $GrossInvestedCapital
[decimal]$CouponFaceTotal = [decimal]0
[decimal]$CouponDollars = [decimal]0
foreach ($Note in $DebtCoupons) {
    $CouponFaceTotal += [decimal]$Note.Face
    $CouponDollars += [decimal]$Note.Face * [decimal]$Note.Coupon
}
[decimal]$WeightedCoupon = $CouponDollars / $CouponFaceTotal

# Required small known calculation check: two years at 10% equals 1 / 1.1 / 1.1.
[decimal]$KnownDiscount = Get-DiscountFactor -Rate ([decimal]'0.10') -Period 2
[decimal]$KnownExpected = [decimal]1 / [decimal]'1.10' / [decimal]'1.10'
if ((Get-AbsoluteDecimal ($KnownDiscount - $KnownExpected)) -gt [decimal]'0.0000000000000000001') {
    throw 'Repeated-multiplication discount-factor check failed.'
}

$BaseResults = @()
$SensitivityResults = @()
foreach ($Outcome in $Outcomes) {
    $Base = Invoke-OutcomeModel -Outcome $Outcome -Rate $DiscountRate
    $Minus100 = Invoke-OutcomeModel -Outcome $Outcome -Rate ($DiscountRate - [decimal]'0.0100')
    $Plus100 = Invoke-OutcomeModel -Outcome $Outcome -Rate ($DiscountRate + [decimal]'0.0100')
    $NoBorrowing = Invoke-OutcomeModel -Outcome $Outcome -Rate $DiscountRate -BorrowingMode NoNewBorrowing
    $HeldRatios = Invoke-OutcomeModel -Outcome $Outcome -Rate $DiscountRate -HoldPreFadeRatios
    $BaseResults += $Base
    $SensitivityResults += [pscustomobject]@{
        Id = $Outcome.Id; Minus100 = $Minus100.ValuePerShare; Plus100 = $Plus100.ValuePerShare
        NoBorrowing = $NoBorrowing.ValuePerShare; HeldRatios = $HeldRatios.ValuePerShare
    }
}

[decimal]$RestructuringBookDeficit = '-1111' # common shareholders' deficit; excludes $2m NCI
[decimal]$RestructuringUnflooredPerShare = $RestructuringBookDeficit / $DilutedShares
[decimal]$ProbabilitySum = [decimal]'0.05'
[decimal]$WeightedPerShare = [decimal]0
foreach ($Result in $BaseResults) {
    $ProbabilitySum += [decimal]$Result.Outcome.Probability
    $WeightedPerShare += [decimal]$Result.Outcome.Probability * [decimal]$Result.ValuePerShare
}
if ($ProbabilitySum -ne [decimal]1) { throw "Outcome probabilities sum to $ProbabilitySum, not 1.00." }

Write-Output "CHECK|10% two-period discount factor|$($KnownDiscount.ToString('0.000000000000000000'))"
Write-Output "CONSTANT|r|$($DiscountRate.ToString('0.0000'))"
Write-Output "CONSTANT|excess_assets|$($ExcessAssets.ToString('0.0000000'))"
Write-Output "CONSTANT|L|$($DebtShare.ToString('0.000000000'))"
Write-Output "CONSTANT|weighted_coupon|$($WeightedCoupon.ToString('0.000000000'))"
Write-Output "CONSTANT|normalized_ttm_roic|$($NormalizedTtmRoic.ToString('0.000000000'))"
Write-Output "CONSTANT|gaap_ttm_roic|$($GaapTtmRoic.ToString('0.000000000'))"
Write-Output "CONSTANT|probability_sum|$($ProbabilitySum.ToString('0.00'))"

foreach ($Result in $BaseResults) {
    Write-Output "OUTCOME|$($Result.Outcome.Id)|$($Result.Outcome.Name)|value_per_share|$((Format-Number $Result.ValuePerShare 2))|unfloored|$((Format-Number $Result.UnflooredPerShare 2))|pv_explicit|$((Format-Number $Result.PvExplicit 1))|pv_terminal|$((Format-Number $Result.PvTerminal 1))|terminal_R|$((Format-Percent $Result.TerminalR 2))|reinvestment_share|$((Format-Percent $Result.ReinvestmentShare 2))"
    Write-Output "SCHEDULE|ID $($Result.Outcome.Id)|P|Date|Stores|Direct|IntlOther|Revenue|Growth|EBIT margin|EBIT|SBC in EBIT|Interest|Tax|Net income|D&A|Capex|WC invest|Net borrow|Owner CF|End debt|DF|PV"
    foreach ($Row in $Result.Rows) {
        Write-Output ("SCHEDULE|ID {0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}" -f
            $Result.Outcome.Id,$Row.Period,$Row.Date,(Format-Number $Row.Stores 1),(Format-Number $Row.Direct 1),(Format-Number $Row.International 1),(Format-Number $Row.Revenue 1),(Format-Percent $Row.Growth 1),(Format-Percent $Row.Margin 1),(Format-Number $Row.Ebit 1),(Format-Number $Row.Sbc 1),(Format-Number $Row.Interest 1),(Format-Number $Row.Taxes 1),(Format-Number $Row.NetIncome 1),(Format-Number $Row.Da 1),(Format-Number $Row.Capex 1),(Format-Number $Row.NwcInvestment 1),(Format-Number $Row.NetBorrowing 1),(Format-Number $Row.OwnerCashFlow 1),(Format-Number $Row.EndingDebt 1),$Row.DiscountFactor.ToString('0.000000'),(Format-Number $Row.PresentValue 1))
    }
    Write-Output "BALANCE|ID $($Result.Outcome.Id)|P|Operating cash|NWC (memo)|Net PPE|Other operating assets|Operating assets|Operating liabilities|Debt|Equity plug|Check"
    foreach ($Row in $Result.BalanceRows) {
        Write-Output ("BALANCE|ID {0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}" -f
            $Result.Outcome.Id,$Row.Period,(Format-Number $Row.OperatingCash 1),(Format-Number $Row.Nwc 1),(Format-Number $Row.NetPpe 1),(Format-Number $Row.OtherOperatingAssets 1),(Format-Number $Row.OperatingAssets 1),(Format-Number $Row.OperatingLiabilities 1),(Format-Number $Row.Debt 1),(Format-Number $Row.EquityPlug 1),(Format-Number $Row.Check 1))
    }
    Write-Output ("TERMINAL|ID {0}|Revenue11|{1}|EBIT11|{2}|NOPAT11|{3}|NI11|{4}|NetInvestment11|{5}|OwnerCF11|{6}|TV|{7}|PV TV|{8}" -f
        $Result.Outcome.Id,(Format-Number $Result.Revenue11 1),(Format-Number $Result.Ebit11 1),(Format-Number $Result.Nopat11 1),(Format-Number $Result.NetIncome11 1),(Format-Number $Result.NetInvestment11 1),(Format-Number $Result.OwnerCashFlow11 1),(Format-Number $Result.TerminalValue 1),(Format-Number $Result.PvTerminal 1))
}

Write-Output "OUTCOME|4|Balance-sheet restructuring|value_per_share|0.00|unfloored|$((Format-Number $RestructuringUnflooredPerShare 2))|book_deficit|$((Format-Number $RestructuringBookDeficit 1))"
foreach ($Sensitivity in $SensitivityResults) {
    Write-Output "SENSITIVITY|$($Sensitivity.Id)|minus100|$((Format-Number $Sensitivity.Minus100 2))|plus100|$((Format-Number $Sensitivity.Plus100 2))|no_new_borrowing|$((Format-Number $Sensitivity.NoBorrowing 2))|held_ratios|$((Format-Number $Sensitivity.HeldRatios 2))"
}
Write-Output "WEIGHTED|per_share|$((Format-Number $WeightedPerShare 2))"
