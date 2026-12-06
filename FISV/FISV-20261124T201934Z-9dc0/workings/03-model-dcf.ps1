# Fiserv outcome DCF and recovery model
# Valuation date: 2026-11-24
# Monetary amounts are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ----------------------------
# Common sourced/model inputs
# ----------------------------
[decimal]$treasury10Year = 0.0491
[decimal]$equityRiskPremium = 0.0441
[decimal]$discountRate = $treasury10Year + $equityRiskPremium
[decimal]$taxRate = 0.1900
[decimal]$corporateDebtRate = 0.0500
[decimal]$shares = 533.6
[decimal]$excessAssets = 0

# 2026-09-30 balance sheet. The $641 foreign lines fund settlement advances and
# are classified as operating, not financing, under the stage instructions.
[decimal]$reportedDebt = 27063
[decimal]$settlementAdvanceLines = 641
[decimal]$financingDebt = $reportedDebt - $settlementAdvanceLines
[decimal]$totalEquity = 21084
[decimal]$investedCapital = $financingDebt + $totalEquity
[decimal]$debtShare = $financingDebt / $investedCapital

# Opening operating-balance-sheet components. Settlement assets and obligations
# net to zero. Operating cash is included in other operating assets.
[decimal]$openingDepreciableAssets = 3367 + 4274 + 5190 + 1056
[decimal]$openingOperatingWorkingCapital = 3826 + 3030 - 4435 - 751
[decimal]$openingOtherOperatingAssets = $investedCapital - $openingDepreciableAssets - $openingOperatingWorkingCapital
[decimal]$openingAdjustedRevenue = 19390
[decimal]$openingWorkingCapitalRatio = $openingOperatingWorkingCapital / $openingAdjustedRevenue

# 2025 historical ROIC: GAAP operating income after the reported 19% effective
# tax rate, divided by average corporate-debt-plus-equity invested capital.
[decimal]$debt2024ExSettlementLines = (1110 + 23730) - 784
[decimal]$equity2024 = 27686
[decimal]$debt2025ExSettlementLines = 28997 - 762
[decimal]$equity2025 = 25809
[decimal]$averageInvestedCapital2025 = (($debt2024ExSettlementLines + $equity2024) + ($debt2025ExSettlementLines + $equity2025)) / 2
[decimal]$gaapOperatingIncome2025 = 5818
[decimal]$historicalNopat2025 = $gaapOperatingIncome2025 * (1 - $taxRate)
[decimal]$historicalRoic2025 = $historicalNopat2025 / $averageInvestedCapital2025

# Starting fiscal-year estimates used only to construct period 1. FY2026 is nine
# months actual plus a Q4 estimate: Merchant 2,590 and Financial 2,429. Period 1
# has 37 days of FY2026 and 328 days of the outcome's FY2027 assumption.
[decimal]$fy2026Merchant = 10092
[decimal]$fy2026Financial = 9417
[decimal]$days2026InPeriod1 = 37
[decimal]$days2027InPeriod1 = 328
[decimal]$daysInYear = 365

# Decimal arithmetic policy check.
[decimal]$known = ([decimal]100 / [decimal]1.10) / [decimal]1.10
[decimal]$knownExpected = [decimal]::Parse('82.64462809917355371900826446', [Globalization.CultureInfo]::InvariantCulture)
[decimal]$knownDifference = $known - $knownExpected
if ($knownDifference -lt 0) { $knownDifference = -$knownDifference }
if ($knownDifference -gt [decimal]0.00000000000000000000000001) {
    throw "Decimal discount check failed: $known"
}

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$Fy2027Merchant,
        [decimal]$Fy2027Financial,
        [decimal[]]$MerchantGrowth,
        [decimal[]]$FinancialGrowth,
        [decimal[]]$MerchantMargin,
        [decimal[]]$FinancialMargin,
        [decimal[]]$CorporateCostRatio,
        [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$WcRatio,
        [decimal[]]$OtherReinvestmentRatio,
        [decimal]$TerminalGrowth,
        [decimal]$ReturnOnNewCapital,
        [bool]$HasTerminalMoat
    )
    if ($MerchantGrowth.Count -ne 9 -or $FinancialGrowth.Count -ne 9) {
        throw "$Id needs nine growth rates for periods 2-10."
    }
    foreach ($series in @($MerchantMargin, $FinancialMargin, $CorporateCostRatio, $DaRatio, $CapexRatio, $WcRatio, $OtherReinvestmentRatio)) {
        if ($series.Count -ne 10) { throw "$Id needs ten annual ratio inputs." }
    }
    [pscustomobject]@{
        Id = $Id
        Name = $Name
        Probability = $Probability
        Fy2027Merchant = $Fy2027Merchant
        Fy2027Financial = $Fy2027Financial
        MerchantGrowth = $MerchantGrowth
        FinancialGrowth = $FinancialGrowth
        MerchantMargin = $MerchantMargin
        FinancialMargin = $FinancialMargin
        CorporateCostRatio = $CorporateCostRatio
        DaRatio = $DaRatio
        CapexRatio = $CapexRatio
        WcRatio = $WcRatio
        OtherReinvestmentRatio = $OtherReinvestmentRatio
        TerminalGrowth = $TerminalGrowth
        ReturnOnNewCapital = $ReturnOnNewCapital
        HasTerminalMoat = $HasTerminalMoat
    }
}

$o1 = New-Outcome -Id 'O1' -Name 'Service Recovery' -Probability (D '0.35') `
    -Fy2027Merchant (D '10596.60') -Fy2027Financial (D '9699.51') `
    -MerchantGrowth @((D '.050'),(D '.048'),(D '.045'),(D '.042'),(D '.038'),(D '.035'),(D '.032'),(D '.029'),(D '.027')) `
    -FinancialGrowth @((D '.035'),(D '.035'),(D '.034'),(D '.032'),(D '.030'),(D '.028'),(D '.027'),(D '.026'),(D '.025')) `
    -MerchantMargin @((D '.290'),(D '.305'),(D '.315'),(D '.322'),(D '.328'),(D '.332'),(D '.335'),(D '.337'),(D '.339'),(D '.340')) `
    -FinancialMargin @((D '.385'),(D '.395'),(D '.403'),(D '.410'),(D '.415'),(D '.420'),(D '.423'),(D '.426'),(D '.428'),(D '.430')) `
    -CorporateCostRatio @((D '.115'),(D '.105'),(D '.098'),(D '.093'),(D '.089'),(D '.085'),(D '.082'),(D '.079'),(D '.077'),(D '.075')) `
    -DaRatio @((D '.170'),(D '.160'),(D '.150'),(D '.140'),(D '.130'),(D '.120'),(D '.110'),(D '.105'),(D '.102'),(D '.100')) `
    -CapexRatio @((D '.100'),(D '.100'),(D '.095'),(D '.090'),(D '.088'),(D '.086'),(D '.084'),(D '.082'),(D '.081'),(D '.080')) `
    -WcRatio @((D '.088'),(D '.089'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090')) `
    -OtherReinvestmentRatio @((D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005'),(D '.005')) `
    -TerminalGrowth (D '.025') -ReturnOnNewCapital (D '.1507') -HasTerminalMoat $true

$o2 = New-Outcome -Id 'O2' -Name 'Durable Plateau' -Probability (D '0.40') `
    -Fy2027Merchant (D '10243.38') -Fy2027Financial (D '9511.17') `
    -MerchantGrowth @((D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) `
    -FinancialGrowth @((D '.015'),(D '.015'),(D '.016'),(D '.017'),(D '.018'),(D '.019'),(D '.020'),(D '.020'),(D '.020')) `
    -MerchantMargin @((D '.285'),(D '.290'),(D '.293'),(D '.295'),(D '.297'),(D '.298'),(D '.299'),(D '.300'),(D '.300'),(D '.300')) `
    -FinancialMargin @((D '.380'),(D '.385'),(D '.390'),(D '.392'),(D '.394'),(D '.396'),(D '.397'),(D '.398'),(D '.399'),(D '.400')) `
    -CorporateCostRatio @((D '.120'),(D '.113'),(D '.108'),(D '.104'),(D '.101'),(D '.098'),(D '.095'),(D '.093'),(D '.091'),(D '.090')) `
    -DaRatio @((D '.170'),(D '.160'),(D '.150'),(D '.145'),(D '.140'),(D '.135'),(D '.130'),(D '.125'),(D '.120'),(D '.115')) `
    -CapexRatio @((D '.095'),(D '.093'),(D '.092'),(D '.091'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090'),(D '.090')) `
    -WcRatio @((D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086'),(D '.086')) `
    -OtherReinvestmentRatio @((D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025')) `
    -TerminalGrowth (D '.020') -ReturnOnNewCapital (D '.1008') -HasTerminalMoat $true

$o3 = New-Outcome -Id 'O3' -Name 'Franchise Erosion' -Probability (D '0.20') `
    -Fy2027Merchant (D '9688.32') -Fy2027Financial (D '9134.49') `
    -MerchantGrowth @((D '-.030'),(D '-.020'),(D '-.010'),(D '.000'),(D '.005'),(D '.010'),(D '.010'),(D '.010'),(D '.0125')) `
    -FinancialGrowth @((D '-.025'),(D '-.020'),(D '-.010'),(D '.000'),(D '.005'),(D '.010'),(D '.010'),(D '.010'),(D '.0125')) `
    -MerchantMargin @((D '.270'),(D '.260'),(D '.250'),(D '.240'),(D '.230'),(D '.225'),(D '.220'),(D '.220'),(D '.220'),(D '.220')) `
    -FinancialMargin @((D '.370'),(D '.360'),(D '.350'),(D '.340'),(D '.330'),(D '.320'),(D '.310'),(D '.305'),(D '.300'),(D '.300')) `
    -CorporateCostRatio @((D '.130'),(D '.130'),(D '.128'),(D '.125'),(D '.120'),(D '.115'),(D '.110'),(D '.105'),(D '.102'),(D '.100')) `
    -DaRatio @((D '.170'),(D '.160'),(D '.150'),(D '.140'),(D '.130'),(D '.120'),(D '.110'),(D '.100'),(D '.090'),(D '.080')) `
    -CapexRatio @((D '.085'),(D '.080'),(D '.075'),(D '.070'),(D '.065'),(D '.060'),(D '.055'),(D '.050'),(D '.050'),(D '.050')) `
    -WcRatio @((D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085'),(D '.085')) `
    -OtherReinvestmentRatio @((D '.000'),(D '.000'),(D '.000'),(D '.000'),(D '.000'),(D '.000'),(D '.000'),(D '.000'),(D '.000'),(D '.000')) `
    -TerminalGrowth (D '.010') -ReturnOnNewCapital $discountRate -HasTerminalMoat $false

$outcomes = @($o1, $o2, $o3)
[decimal]$o4Probability = D '.05'
[decimal]$probabilityCheck = $o1.Probability + $o2.Probability + $o3.Probability + $o4Probability
if ($probabilityCheck -ne (D '1.00')) { throw "Outcome probabilities do not sum to 1.00." }

function Invoke-Valuation {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [bool]$AllowBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$merchant = (($fy2026Merchant * $days2026InPeriod1) + ($Outcome.Fy2027Merchant * $days2027InPeriod1)) / $daysInYear
    [decimal]$financial = (($fy2026Financial * $days2026InPeriod1) + ($Outcome.Fy2027Financial * $days2027InPeriod1)) / $daysInYear
    [decimal]$debt = $financingDebt
    [decimal]$netDepreciableAssets = $openingDepreciableAssets
    [decimal]$workingCapital = $openingOperatingWorkingCapital
    [decimal]$otherOperatingAssets = $openingOtherOperatingAssets
    [decimal]$discountFactor = 1
    [decimal]$pvCashFlows = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        if ($period -gt 1) {
            $merchant = $merchant * (1 + $Outcome.MerchantGrowth[$i - 1])
            $financial = $financial * (1 + $Outcome.FinancialGrowth[$i - 1])
        }
        [int]$ratioIndex = $i
        if ($HoldPreFadeRatios -and $i -gt 2) { $ratioIndex = 2 }

        [decimal]$revenue = $merchant + $financial
        [decimal]$merchantOperatingIncome = $merchant * $Outcome.MerchantMargin[$ratioIndex]
        [decimal]$financialOperatingIncome = $financial * $Outcome.FinancialMargin[$ratioIndex]
        [decimal]$corporateCost = $revenue * $Outcome.CorporateCostRatio[$ratioIndex]
        [decimal]$operatingIncome = $merchantOperatingIncome + $financialOperatingIncome - $corporateCost
        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * $corporateDebtRate
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $taxRate } else { 0 }
        [decimal]$nci = $revenue * (D '.0005')
        [decimal]$netIncomeCommon = $pretaxIncome - $tax - $nci

        [decimal]$da = $revenue * $Outcome.DaRatio[$ratioIndex]
        [decimal]$capex = $revenue * $Outcome.CapexRatio[$ratioIndex]
        [decimal]$newWorkingCapital = $revenue * $Outcome.WcRatio[$ratioIndex]
        [decimal]$workingCapitalInvestment = $newWorkingCapital - $workingCapital
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestmentRatio[$ratioIndex]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($AllowBorrowing) { $debtShare * $netInvestment } else { 0 }
        [decimal]$ownerCashFlow = $netIncomeCommon + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $debt = $debt + $netBorrowing
        $netDepreciableAssets = $netDepreciableAssets + $capex - $da
        $workingCapital = $newWorkingCapital
        $otherOperatingAssets = $otherOperatingAssets + $otherReinvestment
        [decimal]$endingInvestedCapital = $netDepreciableAssets + $workingCapital + $otherOperatingAssets
        [decimal]$ownerCapital = $endingInvestedCapital - $debt
        [decimal]$balanceCheck = $endingInvestedCapital - ($debt + $ownerCapital)

        $discountFactor = $discountFactor / (1 + $Rate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pv

        $rows += [pscustomobject]@{
            Period = $period
            EndDate = (Get-Date '2026-11-24').AddYears($period).ToString('yyyy-MM-dd')
            MerchantRevenue = $merchant
            FinancialRevenue = $financial
            Revenue = $revenue
            MerchantOperatingIncome = $merchantOperatingIncome
            FinancialOperatingIncome = $financialOperatingIncome
            CorporateCost = $corporateCost
            OperatingIncome = $operatingIncome
            OperatingMargin = $operatingIncome / $revenue
            Interest = $interest
            Tax = $tax
            Nci = $nci
            NetIncomeCommon = $netIncomeCommon
            Da = $da
            Capex = $capex
            WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow
            DiscountFactor = $discountFactor
            PresentValue = $pv
            NetDepreciableAssets = $netDepreciableAssets
            WorkingCapital = $workingCapital
            OtherOperatingAssets = $otherOperatingAssets
            InvestedCapital = $endingInvestedCapital
            Debt = $debt
            OwnerCapital = $ownerCapital
            BalanceCheck = $balanceCheck
        }
    }

    $last = $rows[-1]
    [decimal]$g = $Outcome.TerminalGrowth
    [decimal]$terminalR = if ($Outcome.HasTerminalMoat) { $Outcome.ReturnOnNewCapital } else { $Rate }
    [decimal]$period11Revenue = $last.Revenue * (1 + $g)
    [decimal]$period10Margin = $last.OperatingMargin
    [decimal]$period11OperatingIncome = $period11Revenue * $period10Margin
    [decimal]$period11Nopat = $period11OperatingIncome * (1 - $taxRate)
    [decimal]$period11Interest = $last.Debt * $corporateDebtRate
    [decimal]$period11Pretax = $period11OperatingIncome - $period11Interest
    [decimal]$period11Tax = if ($period11Pretax -gt 0) { $period11Pretax * $taxRate } else { 0 }
    [decimal]$period11Nci = $period11Revenue * (D '.0005')
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax - $period11Nci
    [decimal]$period11NetInvestment = ($g / $terminalR) * $period11Nopat
    [decimal]$period11Borrowing = if ($AllowBorrowing) { $debtShare * $period11NetInvestment } else { 0 }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $g)
    [decimal]$pvTerminal = $terminalValue * $last.DiscountFactor
    [decimal]$unflooredEquityValue = $pvCashFlows + $pvTerminal + $excessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { 0 }
    [decimal]$perShare = $equityValue / $shares
    [decimal]$unflooredPerShare = $unflooredEquityValue / $shares

    [pscustomobject]@{
        Outcome = $Outcome
        Rate = $Rate
        AllowBorrowing = $AllowBorrowing
        HoldPreFadeRatios = $HoldPreFadeRatios
        Rows = $rows
        PvCashFlows = $pvCashFlows
        Period11Revenue = $period11Revenue
        Period11OperatingIncome = $period11OperatingIncome
        Period11Nopat = $period11Nopat
        Period11NetIncome = $period11NetIncome
        Period11NetInvestment = $period11NetInvestment
        Period11Borrowing = $period11Borrowing
        Period11OwnerCashFlow = $period11OwnerCashFlow
        TerminalR = $terminalR
        ReinvestmentShareOfNopat = $period11NetInvestment / $period11Nopat
        TerminalValue = $terminalValue
        PvTerminal = $pvTerminal
        UnflooredEquityValue = $unflooredEquityValue
        EquityValue = $equityValue
        UnflooredPerShare = $unflooredPerShare
        PerShare = $perShare
    }
}

$results = @{}
foreach ($outcome in $outcomes) {
    $base = Invoke-Valuation -Outcome $outcome -Rate $discountRate
    $minus100 = Invoke-Valuation -Outcome $outcome -Rate ($discountRate - (D '.0100'))
    $plus100 = Invoke-Valuation -Outcome $outcome -Rate ($discountRate + (D '.0100'))
    $noBorrowing = Invoke-Valuation -Outcome $outcome -Rate $discountRate -AllowBorrowing $false
    $preFade = Invoke-Valuation -Outcome $outcome -Rate $discountRate -HoldPreFadeRatios $true
    $results[$outcome.Id] = [pscustomobject]@{
        Base = $base
        Minus100 = $minus100
        Plus100 = $plus100
        NoBorrowing = $noBorrowing
        PreFade = $preFade
    }
}

# O4 restructuring recovery: reported asset categories, explicit recovery
# haircuts, settlement assets/obligations netted, all non-settlement operating
# claims and corporate financing debt paid before common.
[decimal]$recoveryCash = 545 * (D '1.00')
[decimal]$recoveryReceivables = 3826 * (D '.90')
[decimal]$recoveryPrepaids = 3030 * (D '.30')
[decimal]$recoveryPpe = 3367 * (D '.50')
[decimal]$recoveryCustomerRelationships = 4274 * (D '.20')
[decimal]$recoveryOtherIntangibles = 5190 * (D '.10')
[decimal]$recoveryGoodwill = 30953 * (D '.00')
[decimal]$recoveryContractCosts = 1056 * (D '.00')
[decimal]$recoveryAffiliates = 1122 * (D '.50')
[decimal]$recoveryOtherLongTermAssets = 2885 * (D '.30')
[decimal]$recoveredAssets = $recoveryCash + $recoveryReceivables + $recoveryPrepaids + $recoveryPpe + $recoveryCustomerRelationships + $recoveryOtherIntangibles + $recoveryGoodwill + $recoveryContractCosts + $recoveryAffiliates + $recoveryOtherLongTermAssets
[decimal]$nonSettlementOperatingClaims = (51503 - 16339 - 27063) + $settlementAdvanceLines
[decimal]$o4UnflooredEquity = $recoveredAssets - $nonSettlementOperatingClaims - $financingDebt
[decimal]$o4UnflooredPerShare = $o4UnflooredEquity / $shares
[decimal]$o4PerShare = 0

# ----------------------------
# Printed audit output
# ----------------------------
"Known decimal check: {0:N12}" -f $known
"Discount rate: {0:P4}" -f $discountRate
"Financing debt: {0:N1}" -f $financingDebt
"Invested capital: {0:N1}" -f $investedCapital
"Debt share L: {0:P6}" -f $debtShare
"Opening WC ratio: {0:P6}" -f $openingWorkingCapitalRatio
"2025 GAAP ROIC: {0:P6}" -f $historicalRoic2025

foreach ($outcome in $outcomes) {
    $valuation = $results[$outcome.Id].Base
    ""
    "{0} {1}" -f $outcome.Id, $outcome.Name
    "P | MRev | FRev | Rev | MOp | FOp | CorpCost | EBIT | Margin | Interest | Tax | NCI | NICommon | D&A | Capex | WCInv | OtherInv | NetInv | Borrow | OwnerCF | DF | PV"
    foreach ($row in $valuation.Rows) {
        "{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:P2} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N1} | {18:N1} | {19:N1} | {20:N6} | {21:N1}" -f $row.Period,$row.MerchantRevenue,$row.FinancialRevenue,$row.Revenue,$row.MerchantOperatingIncome,$row.FinancialOperatingIncome,$row.CorporateCost,$row.OperatingIncome,$row.OperatingMargin,$row.Interest,$row.Tax,$row.Nci,$row.NetIncomeCommon,$row.Da,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PresentValue
    }
    "Operating balance sheet: P | Net dep assets | WC | Other op assets | Invested capital | Debt | Owner capital | Check"
    foreach ($row in $valuation.Rows) {
        "{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N6}" -f $row.Period,$row.NetDepreciableAssets,$row.WorkingCapital,$row.OtherOperatingAssets,$row.InvestedCapital,$row.Debt,$row.OwnerCapital,$row.BalanceCheck
    }
    "P11 revenue {0:N1}; EBIT {1:N1}; NOPAT {2:N1}; NI common {3:N1}; net investment {4:N1}; borrowing {5:N1}; OCF {6:N1}" -f $valuation.Period11Revenue,$valuation.Period11OperatingIncome,$valuation.Period11Nopat,$valuation.Period11NetIncome,$valuation.Period11NetInvestment,$valuation.Period11Borrowing,$valuation.Period11OwnerCashFlow
    "PV P1-P10 {0:N1}; terminal {1:N1}; PV terminal {2:N1}; equity {3:N1}; unfloored/share {4:N2}; per share {5:N2}" -f $valuation.PvCashFlows,$valuation.TerminalValue,$valuation.PvTerminal,$valuation.UnflooredEquityValue,$valuation.UnflooredPerShare,$valuation.PerShare
    "Sensitivities: r-100 {0:N2}; r+100 {1:N2}; no borrowing {2:N2}; pre-fade ratios {3:N2}" -f $results[$outcome.Id].Minus100.PerShare,$results[$outcome.Id].Plus100.PerShare,$results[$outcome.Id].NoBorrowing.PerShare,$results[$outcome.Id].PreFade.PerShare
}

""
"O4 Debt Restructuring"
"Recovered assets {0:N1}; operating claims {1:N1}; financing debt {2:N1}; unfloored equity {3:N1}; unfloored/share {4:N2}; floored/share {5:N2}" -f $recoveredAssets,$nonSettlementOperatingClaims,$financingDebt,$o4UnflooredEquity,$o4UnflooredPerShare,$o4PerShare

[decimal]$probabilityWeightedValue = `
    ($o1.Probability * $results.O1.Base.PerShare) + `
    ($o2.Probability * $results.O2.Base.PerShare) + `
    ($o3.Probability * $results.O3.Base.PerShare) + `
    ($o4Probability * $o4PerShare)
"Probability-weighted per-share value: {0:N2}" -f $probabilityWeightedValue
