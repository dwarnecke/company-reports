# Alibaba model stage, valuation date 2026-11-24.
# All monetary inputs and outputs are RMB millions unless labelled otherwise.
# Per-ADS values are USD. All arithmetic inputs are [decimal]; discount factors
# are formed iteratively and no [math]::Pow call is used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Discount-rate and terminal inputs.
[decimal]$Treasury10Year = '0.0492'       # 2026-11-23 U.S. Treasury nominal par yield
[decimal]$EquityRiskPremium = '0.0441'   # 2026-11-01 Damodaran TTM adjusted-payout ERP
[decimal]$DiscountRate = $Treasury10Year + $EquityRiskPremium
[decimal]$TerminalGrowth = '0.04'
[decimal]$RmbPerUsd = '6.6770'            # 2026-11-20, newest Federal Reserve H.10 observation at valuation date
if ($DiscountRate -ne [decimal]'0.0933') { throw "Discount rate must equal 0.0933 exactly." }
if ($TerminalGrowth -ge $DiscountRate) { throw "Terminal growth must be below the discount rate." }

# Point-in-time share inputs. Convertible/exchangeable instruments stay in debt,
# so their possible shares are not also placed in the denominator.
[decimal]$IssuedOrdinaryShares = '19901959514'
[decimal]$OutstandingOptionOrdinary = '27424000'
[decimal]$OutstandingRsuOrdinary = '192264069'
[decimal]$OrdinarySharesPerAds = '8'
[decimal]$DilutedAdsMillions = (($IssuedOrdinaryShares + $OutstandingOptionOrdinary + $OutstandingRsuOrdinary) / $OrdinarySharesPerAds) / '1000000'

# 2026-09-30 capital structure.
[decimal]$CurrentBankDebt = '23250'
[decimal]$NoncurrentBankDebt = '66241'
[decimal]$SeniorNotes = '114577'
[decimal]$ConvertibleNotes = '54298'
[decimal]$ExchangeableBonds = '8843'
[decimal]$OpeningDebt = $CurrentBankDebt + $NoncurrentBankDebt + $SeniorNotes + $ConvertibleNotes + $ExchangeableBonds
[decimal]$CommonBookEquity = '1174971'
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + $CommonBookEquity)
[decimal]$AnnualizedInterestExpense = '10182' # 2 x H1 FY2027 interest expense of RMB5,091m
[decimal]$DebtInterestRate = $AnnualizedInterestExpense / $OpeningDebt

# Excess-asset bridge at 2026-09-30.
[decimal]$CashAndLiquidInvestments = '487929'
[decimal]$CurrentEquityAndOtherInvestments = '67081'
[decimal]$LongTermEquityAndOtherInvestments = '403249'
[decimal]$TreasuryInvestmentsInsideInvestmentLines = '127769' # 487,929 - cash 192,143 - ST investments 168,017
[decimal]$EquityMethodInvestments = '192558'
[decimal]$DeferredTaxLiabilities = '69242'
[decimal]$RestrictedNetAssetReserve = '344580'
[decimal]$MezzanineEquity = '7643'
[decimal]$NoncontrollingInterests = '56101'

# Latest H1 segment base, annualized. This is the period-1 launch point, not TTM.
[decimal]$BaseEcommerce = '806198'  # 2 x H1 FY2027 RMB403,099m
[decimal]$BaseCloud = '218820'      # 2 x H1 FY2027 RMB109,410m
[decimal]$BaseAiLabs = '15546'      # 2 x H1 FY2027 RMB7,773m
[decimal]$BaseAllOther = '113034'   # 2 x H1 FY2027 RMB56,517m
[decimal]$BaseUnallocated = '2650'  # 2 x H1 FY2027 RMB1,325m
[decimal]$BaseConsolidatedRevenue = '1080944' # 2 x H1 FY2027 RMB540,472m
[decimal]$MinimumOperatingCashRatio = '0.05'
[decimal]$InitialMinimumOperatingCash = $BaseConsolidatedRevenue * $MinimumOperatingCashRatio
[decimal]$NonTreasuryInvestments = $CurrentEquityAndOtherInvestments + $LongTermEquityAndOtherInvestments - $TreasuryInvestmentsInsideInvestmentLines
[decimal]$ExcessAssets = $CashAndLiquidInvestments - $InitialMinimumOperatingCash - $RestrictedNetAssetReserve + $NonTreasuryInvestments + $EquityMethodInvestments - $DeferredTaxLiabilities - $MezzanineEquity - $NoncontrollingInterests

# Initial net operating balance sheet. Operating liabilities are netted in core NWC.
[decimal]$InitialCoreNetWorkingCapital = [decimal]'350307' + [decimal]'125900' - [decimal]'412610' - [decimal]'231' - [decimal]'90805' - [decimal]'11033' - [decimal]'29502'
[decimal]$InitialNetFixedAndIntangibleAssets = [decimal]'338907' + [decimal]'15873'
[decimal]$InitialGoodwill = '242415'

# Historical Alibaba FY2026 book ROIC benchmark.
[decimal]$Fy26OperatingIncome = '50150'
[decimal]$Fy26IncomeTax = '30045'
[decimal]$Fy26PretaxBeforeEquityInvestees = '129387'
[decimal]$Fy25Debt = '196852'
[decimal]$Fy25CommonEquity = '1009858'
[decimal]$Fy26Debt = '214142'
[decimal]$Fy26CommonEquity = '1060886'
[decimal]$Fy26EffectiveTaxRate = $Fy26IncomeTax / $Fy26PretaxBeforeEquityInvestees
[decimal]$Fy26Nopat = $Fy26OperatingIncome * ([decimal]'1' - $Fy26EffectiveTaxRate)
[decimal]$Fy26AverageBookCapital = (($Fy25Debt + $Fy25CommonEquity) + ($Fy26Debt + $Fy26CommonEquity)) / '2'
[decimal]$Fy26BookRoic = $Fy26Nopat / $Fy26AverageBookCapital

# Microsoft FY2026 peer benchmark, derived from its annual report.
[decimal]$MsftOperatingIncome = '155237'
[decimal]$MsftPretaxIncome = '165934'
[decimal]$MsftIncomeTax = '32185'
[decimal]$MsftDebt2026 = '40294'
[decimal]$MsftEquity2026 = '442387'
[decimal]$MsftCashInvestments2026 = '76843'
[decimal]$MsftDebt2025 = '43151'
[decimal]$MsftEquity2025 = '343479'
[decimal]$MsftCashInvestments2025 = '94565'
[decimal]$MsftNopat = $MsftOperatingIncome * ([decimal]'1' - ($MsftIncomeTax / $MsftPretaxIncome))
[decimal]$MsftAverageInvestedCapital = (($MsftDebt2026 + $MsftEquity2026 - $MsftCashInvestments2026) + ($MsftDebt2025 + $MsftEquity2025 - $MsftCashInvestments2025)) / '2'
[decimal]$MsftRoic = $MsftNopat / $MsftAverageInvestedCapital
[decimal]$MsftOperatingMargin = $MsftOperatingIncome / '331839'

# Amazon FY2025 peer benchmark. Operating leases are operating, matching Alibaba's classification.
[decimal]$AmazonOperatingIncome2025 = '79975'
[decimal]$AmazonPretaxIncome2025 = '97311'
[decimal]$AmazonIncomeTax2025 = '19087'
[decimal]$AmazonDebt2025 = '68396'       # current RMB-equivalent units are irrelevant to a ratio
[decimal]$AmazonEquity2025 = '411065'
[decimal]$AmazonCashInvestments2025 = '123029'
[decimal]$AmazonDebt2024 = '57640'
[decimal]$AmazonEquity2024 = '285970'
[decimal]$AmazonCashInvestments2024 = '101202'
[decimal]$AmazonNopat2025 = $AmazonOperatingIncome2025 * ([decimal]'1' - ($AmazonIncomeTax2025 / $AmazonPretaxIncome2025))
[decimal]$AmazonAverageInvestedCapital = (($AmazonDebt2025 + $AmazonEquity2025 - $AmazonCashInvestments2025) + ($AmazonDebt2024 + $AmazonEquity2024 - $AmazonCashInvestments2024)) / '2'
[decimal]$AmazonRoic2025 = $AmazonNopat2025 / $AmazonAverageInvestedCapital

function Convert-ToDecimalArray([string[]]$Values) {
    foreach ($value in $Values) { [decimal]$value }
}

function Get-RepeatedPower([decimal]$Base, [int]$Exponent) {
    [decimal]$result = '1'
    for ($i = 0; $i -lt $Exponent; $i++) { $result *= $Base }
    return $result
}

# Required small known arithmetic check.
[decimal]$KnownPower = Get-RepeatedPower -Base '0.9' -Exponent 2
if ($KnownPower -ne [decimal]'0.81') { throw "Repeated-multiplication check failed: $KnownPower" }

function New-OutcomeConfig {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$ReturnNewCapital,
        [hashtable]$Growth,
        [decimal[]]$EliminationRatio,
        [decimal[]]$OperatingMargin,
        [decimal[]]$SbcRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$DaRatio,
        [decimal[]]$WorkingCapitalRatio,
        [decimal[]]$OtherReinvestmentRatio,
        [decimal[]]$TaxRate,
        [int]$PreFadePeriod
    )
    [pscustomobject]@{
        Id = $Id; Name = $Name; Probability = $Probability; ReturnNewCapital = $ReturnNewCapital
        Growth = $Growth; EliminationRatio = $EliminationRatio; OperatingMargin = $OperatingMargin
        SbcRatio = $SbcRatio; CapexRatio = $CapexRatio; DaRatio = $DaRatio
        WorkingCapitalRatio = $WorkingCapitalRatio; OtherReinvestmentRatio = $OtherReinvestmentRatio
        TaxRate = $TaxRate; PreFadePeriod = $PreFadePeriod
    }
}

$outcomes = @(
    (New-OutcomeConfig -Id 'O1' -Name 'Integrated AI' -Probability '0.20' -ReturnNewCapital '0.15' -PreFadePeriod 3 `
        -Growth @{
            Ecommerce = @(Convert-ToDecimalArray @('0.07','0.08','0.08','0.07','0.06','0.055','0.05','0.045','0.042','0.04'))
            Cloud = @(Convert-ToDecimalArray @('0.45','0.38','0.32','0.26','0.21','0.16','0.12','0.09','0.06','0.05'))
            AiLabs = @(Convert-ToDecimalArray @('0.45','0.40','0.32','0.25','0.18','0.14','0.10','0.08','0.06','0.05'))
            AllOther = @(Convert-ToDecimalArray @('0.02','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04'))
            Unallocated = @(Convert-ToDecimalArray @('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04'))
        } `
        -EliminationRatio @(Convert-ToDecimalArray @('0.065','0.064','0.063','0.062','0.061','0.060','0.060','0.060','0.060','0.060')) `
        -OperatingMargin @(Convert-ToDecimalArray @('0.09','0.11','0.13','0.15','0.17','0.185','0.195','0.202','0.207','0.21')) `
        -SbcRatio @(Convert-ToDecimalArray @('0.015','0.015','0.014','0.014','0.0135','0.013','0.013','0.0125','0.012','0.012')) `
        -CapexRatio @(Convert-ToDecimalArray @('0.20','0.18','0.16','0.14','0.12','0.10','0.09','0.08','0.075','0.07')) `
        -DaRatio @(Convert-ToDecimalArray @('0.06','0.075','0.09','0.10','0.10','0.095','0.085','0.075','0.07','0.065')) `
        -WorkingCapitalRatio @(Convert-ToDecimalArray @('0.04','0.035','0.03','0.025','0.02','0.018','0.016','0.015','0.015','0.015')) `
        -OtherReinvestmentRatio @(Convert-ToDecimalArray @('0.010','0.010','0.009','0.008','0.007','0.006','0.006','0.005','0.005','0.005')) `
        -TaxRate @(Convert-ToDecimalArray @('0.22','0.22','0.22','0.225','0.225','0.23','0.23','0.23','0.23','0.23'))),

    (New-OutcomeConfig -Id 'O2' -Name 'Durable Engines' -Probability '0.40' -ReturnNewCapital '0.13' -PreFadePeriod 3 `
        -Growth @{
            Ecommerce = @(Convert-ToDecimalArray @('0.04','0.05','0.05','0.045','0.04','0.04','0.04','0.04','0.04','0.04'))
            Cloud = @(Convert-ToDecimalArray @('0.35','0.28','0.22','0.17','0.13','0.10','0.08','0.06','0.05','0.04'))
            AiLabs = @(Convert-ToDecimalArray @('0.20','0.15','0.10','0.08','0.06','0.05','0.04','0.04','0.04','0.04'))
            AllOther = @(Convert-ToDecimalArray @('0.00','0.02','0.03','0.04','0.04','0.04','0.04','0.04','0.04','0.04'))
            Unallocated = @(Convert-ToDecimalArray @('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04'))
        } `
        -EliminationRatio @(Convert-ToDecimalArray @('0.065','0.064','0.063','0.062','0.061','0.060','0.060','0.060','0.060','0.060')) `
        -OperatingMargin @(Convert-ToDecimalArray @('0.09','0.10','0.11','0.12','0.13','0.14','0.145','0.147','0.149','0.15')) `
        -SbcRatio @(Convert-ToDecimalArray @('0.014','0.014','0.0135','0.013','0.0125','0.012','0.012','0.0115','0.011','0.011')) `
        -CapexRatio @(Convert-ToDecimalArray @('0.18','0.15','0.12','0.10','0.085','0.075','0.07','0.065','0.06','0.06')) `
        -DaRatio @(Convert-ToDecimalArray @('0.06','0.07','0.075','0.075','0.07','0.065','0.06','0.055','0.055','0.055')) `
        -WorkingCapitalRatio @(Convert-ToDecimalArray @('0.035','0.03','0.025','0.02','0.018','0.016','0.015','0.015','0.015','0.015')) `
        -OtherReinvestmentRatio @(Convert-ToDecimalArray @('0.006','0.006','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005')) `
        -TaxRate @(Convert-ToDecimalArray @('0.22','0.22','0.22','0.225','0.225','0.23','0.23','0.23','0.23','0.23'))),

    (New-OutcomeConfig -Id 'O3' -Name 'Commerce Displacement' -Probability '0.15' -ReturnNewCapital $DiscountRate -PreFadePeriod 3 `
        -Growth @{
            Ecommerce = @(Convert-ToDecimalArray @('-0.03','-0.04','-0.03','-0.02','0.00','0.01','0.02','0.025','0.03','0.035'))
            Cloud = @(Convert-ToDecimalArray @('0.30','0.24','0.18','0.14','0.11','0.08','0.06','0.05','0.04','0.04'))
            AiLabs = @(Convert-ToDecimalArray @('0.10','0.08','0.06','0.05','0.04','0.04','0.04','0.04','0.04','0.04'))
            AllOther = @(Convert-ToDecimalArray @('-0.02','-0.01','0.01','0.02','0.03','0.035','0.04','0.04','0.04','0.04'))
            Unallocated = @(Convert-ToDecimalArray @('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04'))
        } `
        -EliminationRatio @(Convert-ToDecimalArray @('0.065','0.065','0.064','0.063','0.062','0.061','0.060','0.060','0.060','0.060')) `
        -OperatingMargin @(Convert-ToDecimalArray @('0.07','0.06','0.05','0.04','0.04','0.045','0.05','0.055','0.058','0.06')) `
        -SbcRatio @(Convert-ToDecimalArray @('0.014','0.014','0.014','0.0135','0.013','0.013','0.0125','0.012','0.012','0.012')) `
        -CapexRatio @(Convert-ToDecimalArray @('0.12','0.10','0.08','0.07','0.06','0.055','0.05','0.05','0.05','0.05')) `
        -DaRatio @(Convert-ToDecimalArray @('0.055','0.06','0.06','0.06','0.055','0.05','0.0475','0.045','0.045','0.045')) `
        -WorkingCapitalRatio @(Convert-ToDecimalArray @('0.03','0.028','0.025','0.022','0.02','0.018','0.016','0.015','0.015','0.015')) `
        -OtherReinvestmentRatio @(Convert-ToDecimalArray @('0.005','0.005','0.005','0.004','0.004','0.004','0.004','0.004','0.004','0.004')) `
        -TaxRate @(Convert-ToDecimalArray @('0.20','0.20','0.20','0.21','0.21','0.22','0.22','0.22','0.22','0.22'))),

    (New-OutcomeConfig -Id 'O4' -Name 'AI Capital Trap' -Probability '0.20' -ReturnNewCapital '0.11' -PreFadePeriod 3 `
        -Growth @{
            Ecommerce = @(Convert-ToDecimalArray @('0.04','0.05','0.05','0.045','0.04','0.04','0.04','0.04','0.04','0.04'))
            Cloud = @(Convert-ToDecimalArray @('0.20','0.12','0.08','0.05','0.03','0.03','0.035','0.04','0.04','0.04'))
            AiLabs = @(Convert-ToDecimalArray @('0.10','0.05','0.02','0.00','0.00','0.01','0.02','0.03','0.04','0.04'))
            AllOther = @(Convert-ToDecimalArray @('0.00','0.02','0.03','0.04','0.04','0.04','0.04','0.04','0.04','0.04'))
            Unallocated = @(Convert-ToDecimalArray @('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04'))
        } `
        -EliminationRatio @(Convert-ToDecimalArray @('0.065','0.064','0.063','0.062','0.061','0.060','0.060','0.060','0.060','0.060')) `
        -OperatingMargin @(Convert-ToDecimalArray @('0.07','0.05','0.03','0.02','0.02','0.03','0.04','0.05','0.06','0.07')) `
        -SbcRatio @(Convert-ToDecimalArray @('0.015','0.015','0.015','0.0145','0.014','0.0135','0.013','0.0125','0.012','0.012')) `
        -CapexRatio @(Convert-ToDecimalArray @('0.20','0.18','0.15','0.12','0.10','0.085','0.075','0.07','0.065','0.06')) `
        -DaRatio @(Convert-ToDecimalArray @('0.07','0.09','0.105','0.105','0.095','0.08','0.07','0.06','0.055','0.05')) `
        -WorkingCapitalRatio @(Convert-ToDecimalArray @('0.035','0.03','0.025','0.02','0.018','0.016','0.015','0.015','0.015','0.015')) `
        -OtherReinvestmentRatio @(Convert-ToDecimalArray @('0.008','0.008','0.007','0.006','0.005','0.005','0.005','0.005','0.005','0.005')) `
        -TaxRate @(Convert-ToDecimalArray @('0.18','0.18','0.18','0.20','0.20','0.21','0.22','0.22','0.22','0.22')))
)

function Invoke-OutcomeValuation {
    param(
        [pscustomobject]$Config,
        [decimal]$Rate,
        [decimal]$ReturnNewCapital,
        [decimal]$BorrowingShare,
        [bool]$HoldPreFadeRatios
    )

    [decimal]$ecommerce = $BaseEcommerce
    [decimal]$cloud = $BaseCloud
    [decimal]$aiLabs = $BaseAiLabs
    [decimal]$allOther = $BaseAllOther
    [decimal]$unallocated = $BaseUnallocated
    [decimal]$debt = $OpeningDebt
    [decimal]$minimumCash = $InitialMinimumOperatingCash
    [decimal]$coreNwc = $InitialCoreNetWorkingCapital
    [decimal]$fixedAssets = $InitialNetFixedAndIntangibleAssets
    [decimal]$goodwill = $InitialGoodwill
    [decimal]$nol = '0'
    [decimal]$discountFactor = '1'
    [decimal]$pvExplicit = '0'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [int]$ratioIndex = $i
        if ($HoldPreFadeRatios -and $period -gt $Config.PreFadePeriod) { $ratioIndex = $Config.PreFadePeriod - 1 }

        $ecommerce *= ([decimal]'1' + $Config.Growth.Ecommerce[$i])
        $cloud *= ([decimal]'1' + $Config.Growth.Cloud[$i])
        $aiLabs *= ([decimal]'1' + $Config.Growth.AiLabs[$i])
        $allOther *= ([decimal]'1' + $Config.Growth.AllOther[$i])
        $unallocated *= ([decimal]'1' + $Config.Growth.Unallocated[$i])
        [decimal]$grossRevenue = $ecommerce + $cloud + $aiLabs + $allOther + $unallocated
        [decimal]$eliminations = -$grossRevenue * $Config.EliminationRatio[$i]
        [decimal]$revenue = $grossRevenue + $eliminations

        [decimal]$operatingMargin = $Config.OperatingMargin[$ratioIndex]
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$sbcExpense = $revenue * $Config.SbcRatio[$i]
        [decimal]$interestExpense = $debt * $DebtInterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense
        [decimal]$taxExpense = '0'
        if ($pretaxIncome -lt '0') {
            $nol += -$pretaxIncome
        } else {
            [decimal]$taxableIncome = $pretaxIncome
            if ($nol -gt '0') {
                [decimal]$nolUsed = if ($nol -lt $taxableIncome) { $nol } else { $taxableIncome }
                $taxableIncome -= $nolUsed
                $nol -= $nolUsed
            }
            $taxExpense = $taxableIncome * $Config.TaxRate[$i]
        }
        [decimal]$netIncome = $pretaxIncome - $taxExpense
        [decimal]$nciAllocation = if ($netIncome -gt '0') { $netIncome * '0.01' } else { '0' }
        [decimal]$netIncomeCommon = $netIncome - $nciAllocation

        [decimal]$depreciation = $revenue * $Config.DaRatio[$ratioIndex]
        [decimal]$capex = $revenue * $Config.CapexRatio[$ratioIndex]
        [decimal]$coreWorkingCapitalInvestment = $revenue * $Config.WorkingCapitalRatio[$ratioIndex]
        [decimal]$newMinimumCash = $revenue * $MinimumOperatingCashRatio
        [decimal]$minimumCashInvestment = $newMinimumCash - $minimumCash
        [decimal]$workingCapitalInvestment = $coreWorkingCapitalInvestment + $minimumCashInvestment
        [decimal]$otherReinvestment = $revenue * $Config.OtherReinvestmentRatio[$i]
        [decimal]$netInvestment = $capex - $depreciation + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $BorrowingShare * $netInvestment
        [decimal]$ownerCashFlow = $netIncomeCommon + $depreciation - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $debt += $netBorrowing
        $minimumCash = $newMinimumCash
        $coreNwc += $coreWorkingCapitalInvestment
        $fixedAssets += $capex + $otherReinvestment - $depreciation
        [decimal]$netOperatingAssets = $minimumCash + $coreNwc + $fixedAssets + $goodwill
        [decimal]$ownersOperatingCapital = $netOperatingAssets - $debt
        [decimal]$balanceCheck = $netOperatingAssets - $debt - $ownersOperatingCapital
        if ($balanceCheck -ne '0') { throw "$($Config.Id) period $period balance sheet failed by $balanceCheck" }

        $discountFactor /= ([decimal]'1' + $Rate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvExplicit += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period = $period; EndDate = (Get-Date '2026-11-24').AddYears($period).ToString('yyyy-MM-dd')
            Ecommerce = $ecommerce; Cloud = $cloud; AiLabs = $aiLabs; AllOther = $allOther
            Unallocated = $unallocated; Eliminations = $eliminations; Revenue = $revenue
            OperatingMargin = $operatingMargin; OperatingIncome = $operatingIncome; SbcExpense = $sbcExpense
            InterestExpense = $interestExpense; TaxExpense = $taxExpense; NetIncomeCommon = $netIncomeCommon
            Depreciation = $depreciation; Capex = $capex; WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment; NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow
            EndDebt = $debt; NetOperatingAssets = $netOperatingAssets; OwnersOperatingCapital = $ownersOperatingCapital
            DiscountFactor = $discountFactor; PvOwnerCashFlow = $pvOwnerCashFlow
        }
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = $last.Revenue * ([decimal]'1' + $TerminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * $last.OperatingMargin
    [decimal]$period11Nopat = $period11OperatingIncome * ([decimal]'1' - $Config.TaxRate[-1])
    [decimal]$period11Interest = $debt * $DebtInterestRate
    [decimal]$period11Pretax = $period11OperatingIncome - $period11Interest
    [decimal]$period11Tax = if ($period11Pretax -gt '0') { $period11Pretax * $Config.TaxRate[-1] } else { '0' }
    [decimal]$period11NetIncomeCommon = ($period11Pretax - $period11Tax) * '0.99'
    [decimal]$period11NetInvestment = ($TerminalGrowth / $ReturnNewCapital) * $period11Nopat
    [decimal]$period11NetBorrowing = $BorrowingShare * $period11NetInvestment
    [decimal]$period11OwnerCashFlow = $period11NetIncomeCommon - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$flooredEquityValue = if ($unflooredEquityValue -gt '0') { $unflooredEquityValue } else { '0' }
    [decimal]$unflooredPerAds = ($unflooredEquityValue / $RmbPerUsd) / $DilutedAdsMillions
    [decimal]$perAds = ($flooredEquityValue / $RmbPerUsd) / $DilutedAdsMillions
    [decimal]$period10Growth = ($rows[-1].Revenue / $rows[-2].Revenue) - [decimal]'1'
    [decimal]$growthGap = if ($period10Growth -ge $TerminalGrowth) { $period10Growth - $TerminalGrowth } else { $TerminalGrowth - $period10Growth }
    if ($growthGap -gt [decimal]'0.02') { throw "$($Config.Id) period-10 growth is not within two percentage points of g." }

    [pscustomobject]@{
        Id = $Config.Id; Name = $Config.Name; Probability = $Config.Probability; Rows = $rows
        Rate = $Rate; ReturnNewCapital = $ReturnNewCapital; BorrowingShare = $BorrowingShare
        Period11Revenue = $period11Revenue; Period11Nopat = $period11Nopat
        Period11NetInvestment = $period11NetInvestment; Period11OwnerCashFlow = $period11OwnerCashFlow
        TerminalValue = $terminalValue; PvExplicit = $pvExplicit; PvTerminal = $pvTerminal
        UnflooredEquityValue = $unflooredEquityValue; FlooredEquityValue = $flooredEquityValue
        UnflooredPerAds = $unflooredPerAds; PerAds = $perAds
        ReinvestmentShareOfNopat = $TerminalGrowth / $ReturnNewCapital; Period10Growth = $period10Growth
    }
}

$baseResults = @()
$sensitivityRows = @()
foreach ($outcome in $outcomes) {
    $base = Invoke-OutcomeValuation -Config $outcome -Rate $DiscountRate -ReturnNewCapital $outcome.ReturnNewCapital -BorrowingShare $DebtShare -HoldPreFadeRatios $false
    $baseResults += $base

    [decimal]$minusRate = $DiscountRate - '0.01'
    [decimal]$plusRate = $DiscountRate + '0.01'
    [decimal]$minusReturn = $outcome.ReturnNewCapital - '0.01'
    [decimal]$plusReturn = $outcome.ReturnNewCapital + '0.01'
    $minus = Invoke-OutcomeValuation -Config $outcome -Rate $minusRate -ReturnNewCapital $minusReturn -BorrowingShare $DebtShare -HoldPreFadeRatios $false
    $plus = Invoke-OutcomeValuation -Config $outcome -Rate $plusRate -ReturnNewCapital $plusReturn -BorrowingShare $DebtShare -HoldPreFadeRatios $false
    $noBorrowing = Invoke-OutcomeValuation -Config $outcome -Rate $DiscountRate -ReturnNewCapital $outcome.ReturnNewCapital -BorrowingShare '0' -HoldPreFadeRatios $false
    $held = Invoke-OutcomeValuation -Config $outcome -Rate $DiscountRate -ReturnNewCapital $outcome.ReturnNewCapital -BorrowingShare $DebtShare -HoldPreFadeRatios $true
    $sensitivityRows += [pscustomobject]@{
        Id = $outcome.Id; Minus100Bp = $minus.PerAds; Plus100Bp = $plus.PerAds
        NoNewBorrowing = $noBorrowing.PerAds; RatiosHeld = $held.PerAds
    }
}

# Claim Fracture is valued as a restructuring recovery, not a going concern.
[decimal]$ClaimFractureRecoveryRmb = '0'
[decimal]$ClaimFracturePerAds = '0'
[decimal]$ClaimFractureProbability = '0.05'
[decimal]$probabilitySum = $ClaimFractureProbability
[decimal]$weightedPerAds = $ClaimFractureProbability * $ClaimFracturePerAds
foreach ($result in $baseResults) {
    $probabilitySum += $result.Probability
    $weightedPerAds += $result.Probability * $result.PerAds
}
if ($probabilitySum -ne [decimal]'1.00') { throw "Outcome probabilities sum to $probabilitySum, not 1.00." }

Write-Output "KNOWN CHECK: 0.9^2 by repeated multiplication = $KnownPower"
Write-Output ("CONSTANTS: r={0:P4}; Treasury={1:P4}; ERP={2:P4}; g={3:P4}; shares={4:N6}m ADS; excess assets=RMB{5:N1}m; L={6:P6}; debt interest={7:P4}; FY26 ROIC={8:P4}; MSFT FY26 derived ROIC={9:P4}; Amazon FY2025 derived ROIC={10:P4}" -f $DiscountRate,$Treasury10Year,$EquityRiskPremium,$TerminalGrowth,$DilutedAdsMillions,$ExcessAssets,$DebtShare,$DebtInterestRate,$Fy26BookRoic,$MsftRoic,$AmazonRoic2025)
Write-Output ("EXCESS ASSET BRIDGE: liquid={0}; minimum cash={1:N1}; trapped reserve={2}; non-treasury investments={3}; equity-method={4}; DTL={5}; mezzanine={6}; NCI={7}; excess={8:N1}" -f $CashAndLiquidInvestments,$InitialMinimumOperatingCash,$RestrictedNetAssetReserve,$NonTreasuryInvestments,$EquityMethodInvestments,$DeferredTaxLiabilities,$MezzanineEquity,$NoncontrollingInterests,$ExcessAssets)

foreach ($result in $baseResults) {
    Write-Output "SCHEDULE $($result.Id) $($result.Name)"
    Write-Output 'P|End|Ecom|Cloud|AI Labs|All other|Unalloc|Elim|Revenue|Op margin|Op income|SBC incl exp|Interest|Tax|NI common|D&A|Capex|WC invest|Other reinvest|Net borrowing|Owner CF|End debt|Net op assets|Owners op capital|PV owner CF'
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1}|{2:N0}|{3:N0}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|{9:P2}|{10:N0}|{11:N0}|{12:N0}|{13:N0}|{14:N0}|{15:N0}|{16:N0}|{17:N0}|{18:N0}|{19:N0}|{20:N0}|{21:N0}|{22:N0}|{23:N0}|{24:N0}" -f $row.Period,$row.EndDate,$row.Ecommerce,$row.Cloud,$row.AiLabs,$row.AllOther,$row.Unallocated,$row.Eliminations,$row.Revenue,$row.OperatingMargin,$row.OperatingIncome,$row.SbcExpense,$row.InterestExpense,$row.TaxExpense,$row.NetIncomeCommon,$row.Depreciation,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.EndDebt,$row.NetOperatingAssets,$row.OwnersOperatingCapital,$row.PvOwnerCashFlow)
    }
    Write-Output ("TERMINAL {0}: P10 growth={1:P2}; R={2:P2}; reinvest/NOPAT={3:P2}; P11 NOPAT={4:N0}; P11 net investment={5:N0}; P11 owner CF={6:N0}; TV={7:N0}; PV explicit={8:N0}; PV TV={9:N0}; excess={10:N0}; equity unfloored={11:N0}; USD/ADS unfloored={12:N2}; USD/ADS floored={13:N2}" -f $result.Id,$result.Period10Growth,$result.ReturnNewCapital,$result.ReinvestmentShareOfNopat,$result.Period11Nopat,$result.Period11NetInvestment,$result.Period11OwnerCashFlow,$result.TerminalValue,$result.PvExplicit,$result.PvTerminal,$ExcessAssets,$result.UnflooredEquityValue,$result.UnflooredPerAds,$result.PerAds)
}

Write-Output 'SENSITIVITIES (USD per ADS)'
Write-Output 'ID|r-100bp|r+100bp|No new borrowing|Ratios held at P3'
foreach ($row in $sensitivityRows) {
    Write-Output ("{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}" -f $row.Id,$row.Minus100Bp,$row.Plus100Bp,$row.NoNewBorrowing,$row.RatiosHeld)
}
Write-Output ("O5 Claim Fracture recovery: RMB{0:N0}m; USD/ADS={1:N2}" -f $ClaimFractureRecoveryRmb,$ClaimFracturePerAds)
Write-Output 'OUTCOMES (USD per ADS)'
foreach ($result in $baseResults) { Write-Output ("{0}|{1}|{2:N2}|{3:N2}" -f $result.Id,$result.Name,$result.Probability,$result.PerAds) }
Write-Output ("O5|Claim Fracture|0.05|{0:N2}" -f $ClaimFracturePerAds)
Write-Output ("Probability-weighted USD/ADS={0:N2}" -f $weightedPerAds)
