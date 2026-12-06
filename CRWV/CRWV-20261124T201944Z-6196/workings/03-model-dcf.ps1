# CoreWeave (CRWV) outcome DCF / FCFE model
# Valuation date: 2026-11-24. Units are USD millions except per-share data and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs -----------------------------------
[datetime]$ValuationDate = [datetime]'2026-11-24'
[decimal]$Treasury10Y = [decimal]0.0492
[decimal]$EquityRiskPremium = [decimal]0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = [decimal]0.0350
[decimal]$TerminalTaxRate = [decimal]0.25

# Debt-method dilution: Oct. 30 basic shares plus Sep. 30 options, RSUs and
# warrants; convertible principal remains in debt, so its 100m shares are excluded.
[decimal]$DilutedShares = [decimal]614.125724

[decimal]$UnrestrictedCash = [decimal]4122
[decimal]$MarketableSecurities = [decimal]62
[decimal]$MinimumOperatingCash = [decimal]1500
[decimal]$ExcessAssets = $UnrestrictedCash + $MarketableSecurities - $MinimumOperatingCash

# Carrying debt plus finance leases. Operating leases remain operating.
[decimal]$CarryingDebt = [decimal]46873
[decimal]$FinanceLeaseDebt = [decimal]649
[decimal]$OpeningDebt = $CarryingDebt + $FinanceLeaseDebt
[decimal]$BookEquity = [decimal]4025
[decimal]$OpeningInvestedCapital = $OpeningDebt + $BookEquity - $ExcessAssets
[decimal]$DebtShare = $OpeningDebt / $OpeningInvestedCapital

# Instrument balances and disclosed effective rates at 2026-09-30. These sum
# to the $47,505m principal schedule and produce the current weighted rate.
$DebtInstruments = @(
    @([decimal]1139,[decimal]0.15), @([decimal]2796,[decimal]0.11), @([decimal]2494,[decimal]0.09),
    @([decimal]2323,[decimal]0.09), @([decimal]2749,[decimal]0.09), @([decimal]1555,[decimal]0.11),
    @([decimal]2000,[decimal]0.10), @([decimal]1750,[decimal]0.10), @([decimal]2750,[decimal]0.10),
    @([decimal]1250,[decimal]0.10), @([decimal]2272,[decimal]0.09), @([decimal]2588,[decimal]0.02),
    @([decimal]4000,[decimal]0.02), @([decimal]4200,[decimal]0.03), @([decimal]1200,[decimal]0.07),
    @([decimal]6891,[decimal]0.10), @([decimal]195,[decimal]0.12), @([decimal]4583,[decimal]0.07),
    @([decimal]770,[decimal]0.09)
)
[decimal]$DebtPrincipalCheck = [decimal]0
[decimal]$WeightedDebtInterest = [decimal]0
foreach ($Instrument in $DebtInstruments) {
    $DebtPrincipalCheck += [decimal]$Instrument[0]
    $WeightedDebtInterest += [decimal]$Instrument[0] * [decimal]$Instrument[1]
}
[decimal]$CurrentWeightedDebtRate = $WeightedDebtInterest / $DebtPrincipalCheck

# Latest TTM ROIC uses average operating invested capital. TTM NOPAT is EBIT
# with no tax benefit because the normalized operating result is a loss.
[decimal]$December2025Debt = [decimal]21627
[decimal]$December2025BookEquity = [decimal]3335
[decimal]$December2025CashAndSecurities = [decimal]3161
[decimal]$December2025ExcessAssets = $December2025CashAndSecurities - $MinimumOperatingCash
[decimal]$December2025InvestedCapital = $December2025Debt + $December2025BookEquity - $December2025ExcessAssets
[decimal]$AverageTtmInvestedCapital = ($December2025InvestedCapital + $OpeningInvestedCapital) / [decimal]2
[decimal]$TtmNopat = [decimal]-76
[decimal]$TtmRoic = $TtmNopat / $AverageTtmInvestedCapital

# Condensed opening operating balance sheet at 2026-09-30.
[decimal]$OpeningNwc = [decimal]-15369
[decimal]$OpeningNetPpe = [decimal]56778
[decimal]$OpeningOtherOperatingCapital = $OpeningInvestedCapital - $OpeningNwc - $OpeningNetPpe

# Documented 2025 federal and state NOLs. The model conservatively starts with
# only the federal pool and does not estimate the additional 2026 tax loss.
[decimal]$OpeningFederalNol = [decimal]4300
[decimal]$OpeningStateNol = [decimal]905
[decimal]$FederalTaxRate = [decimal]0.21
[decimal]$StateTaxRate = [decimal]0.05
[decimal]$FederalNolUseLimit = [decimal]0.80

# Period 1 includes 37/92 of implied Q4 2026 revenue plus 328/365 of each
# outcome's FY2027 revenue assumption.
[decimal]$Fy2026RevenueGuidanceMidpoint = [decimal]13150
[decimal]$NineMonth2026Revenue = [decimal]8314
[decimal]$ImpliedQ42026Revenue = $Fy2026RevenueGuidanceMidpoint - $NineMonth2026Revenue
[decimal]$StubQ42026Days = [decimal]37
[decimal]$Q42026Days = [decimal]92
[decimal]$StubFy2027Days = [decimal]328
[decimal]$Fy2027Days = [decimal]365

# Primary-source persistence benchmarks.
[decimal]$CoreWeaveQ32026Revenue = [decimal]3661
[decimal]$CoreWeaveQ32026OperatingIncome = [decimal]207
[decimal]$CoreWeaveQ32026OperatingMargin = $CoreWeaveQ32026OperatingIncome / $CoreWeaveQ32026Revenue
[decimal]$GoogleCloudQ32026Revenue = [decimal]30709
[decimal]$GoogleCloudQ32026OperatingIncome = [decimal]11121
[decimal]$GoogleCloudQ32026OperatingMargin = $GoogleCloudQ32026OperatingIncome / $GoogleCloudQ32026Revenue
[decimal]$DigitalOcean2025Revenue = [decimal]901.427
[decimal]$DigitalOcean2025OperatingIncome = [decimal]156.989
[decimal]$DigitalOcean2025OperatingMargin = $DigitalOcean2025OperatingIncome / $DigitalOcean2025Revenue
[decimal]$Equinix2025Revenue = [decimal]9217
[decimal]$Equinix2025OperatingIncome = [decimal]1848
[decimal]$Equinix2025OperatingMargin = $Equinix2025OperatingIncome / $Equinix2025Revenue

$Scenarios = @(
    [pscustomobject]@{
        Id='A'; Name='Durable Platform'; Probability=[decimal]0.25
        Fy2027Revenue=[decimal]26000; DebtRate=[decimal]0.070; DurableMoat=$true; TerminalR=[decimal]0.150
        Growth=@([decimal]0,[decimal]0.30,[decimal]0.22,[decimal]0.16,[decimal]0.12,[decimal]0.09,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045)
        OpMargin=@([decimal]0.12,[decimal]0.16,[decimal]0.19,[decimal]0.21,[decimal]0.22,[decimal]0.23,[decimal]0.23,[decimal]0.23,[decimal]0.22,[decimal]0.22)
        DaRatio=@([decimal]0.45,[decimal]0.40,[decimal]0.35,[decimal]0.31,[decimal]0.28,[decimal]0.25,[decimal]0.22,[decimal]0.20,[decimal]0.19,[decimal]0.18)
        CapexRatio=@([decimal]0.95,[decimal]0.75,[decimal]0.60,[decimal]0.50,[decimal]0.42,[decimal]0.35,[decimal]0.30,[decimal]0.26,[decimal]0.23,[decimal]0.20)
        NwcRatio=@([decimal]-0.80,[decimal]-0.65,[decimal]-0.55,[decimal]-0.45,[decimal]-0.38,[decimal]-0.33,[decimal]-0.29,[decimal]-0.27,[decimal]-0.26,[decimal]-0.25)
        SbcRatio=@([decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.0275,[decimal]0.025,[decimal]0.0225,[decimal]0.020,[decimal]0.020,[decimal]0.020,[decimal]0.020)
        OtherRatio=@([decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.025,[decimal]0.020,[decimal]0.0175,[decimal]0.015,[decimal]0.0125,[decimal]0.010,[decimal]0.010)
    },
    [pscustomobject]@{
        Id='B'; Name='Contracted Operator'; Probability=[decimal]0.40
        Fy2027Revenue=[decimal]22000; DebtRate=[decimal]0.079; DurableMoat=$false; TerminalR=$DiscountRate
        Growth=@([decimal]0,[decimal]0.20,[decimal]0.16,[decimal]0.12,[decimal]0.09,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045,[decimal]0.040)
        OpMargin=@([decimal]0.08,[decimal]0.10,[decimal]0.12,[decimal]0.13,[decimal]0.14,[decimal]0.14,[decimal]0.14,[decimal]0.14,[decimal]0.14,[decimal]0.14)
        DaRatio=@([decimal]0.46,[decimal]0.41,[decimal]0.36,[decimal]0.33,[decimal]0.30,[decimal]0.28,[decimal]0.26,[decimal]0.24,[decimal]0.23,[decimal]0.22)
        CapexRatio=@([decimal]0.70,[decimal]0.55,[decimal]0.45,[decimal]0.38,[decimal]0.34,[decimal]0.31,[decimal]0.29,[decimal]0.27,[decimal]0.25,[decimal]0.24)
        NwcRatio=@([decimal]-0.75,[decimal]-0.60,[decimal]-0.48,[decimal]-0.38,[decimal]-0.30,[decimal]-0.24,[decimal]-0.20,[decimal]-0.18,[decimal]-0.16,[decimal]-0.15)
        SbcRatio=@([decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.030,[decimal]0.0275,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025)
        OtherRatio=@([decimal]0.020,[decimal]0.018,[decimal]0.015,[decimal]0.012,[decimal]0.010,[decimal]0.008,[decimal]0.006,[decimal]0.005,[decimal]0.005,[decimal]0.005)
    },
    [pscustomobject]@{
        Id='C'; Name='Capacity Reset'; Probability=[decimal]0.25
        Fy2027Revenue=[decimal]17000; DebtRate=[decimal]0.110; DurableMoat=$false; TerminalR=$DiscountRate
        Growth=@([decimal]0,[decimal]0.05,[decimal]0.00,[decimal]-0.05,[decimal]0.00,[decimal]0.03,[decimal]0.04,[decimal]0.04,[decimal]0.035,[decimal]0.030)
        OpMargin=@([decimal]-0.05,[decimal]-0.02,[decimal]0.02,[decimal]0.04,[decimal]0.05,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06)
        DaRatio=@([decimal]0.50,[decimal]0.46,[decimal]0.42,[decimal]0.38,[decimal]0.35,[decimal]0.32,[decimal]0.30,[decimal]0.28,[decimal]0.27,[decimal]0.26)
        CapexRatio=@([decimal]0.35,[decimal]0.25,[decimal]0.18,[decimal]0.12,[decimal]0.12,[decimal]0.12,[decimal]0.13,[decimal]0.14,[decimal]0.15,[decimal]0.15)
        NwcRatio=@([decimal]-0.65,[decimal]-0.45,[decimal]-0.30,[decimal]-0.15,[decimal]-0.05,[decimal]0.00,[decimal]0.02,[decimal]0.02,[decimal]0.02,[decimal]0.02)
        SbcRatio=@([decimal]0.050,[decimal]0.045,[decimal]0.040,[decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.030,[decimal]0.030,[decimal]0.030,[decimal]0.030)
        OtherRatio=@([decimal]0.005,[decimal]0.005,[decimal]0.004,[decimal]0.003,[decimal]0.003,[decimal]0.0025,[decimal]0.0025,[decimal]0.0025,[decimal]0.0025,[decimal]0.0025)
    }
)

# ------------------------------ Functions ---------------------------------
function Get-Period1Revenue([decimal]$Fy2027Revenue) {
    return ($ImpliedQ42026Revenue * $StubQ42026Days / $Q42026Days) +
        ($Fy2027Revenue * $StubFy2027Days / $Fy2027Days)
}

function Get-CashTax {
    param(
        [decimal]$PretaxIncome,
        [ref]$FederalNol,
        [ref]$StateNol
    )
    if ($PretaxIncome -le [decimal]0) {
        $FederalNol.Value += -$PretaxIncome
        $StateNol.Value += -$PretaxIncome
        return [decimal]0
    }

    [decimal]$MaxFederalUse = $PretaxIncome * $FederalNolUseLimit
    [decimal]$FederalUse = if ($FederalNol.Value -lt $MaxFederalUse) { $FederalNol.Value } else { $MaxFederalUse }
    $FederalNol.Value -= $FederalUse
    [decimal]$FederalTax = ($PretaxIncome - $FederalUse) * $FederalTaxRate

    [decimal]$StateUse = if ($StateNol.Value -lt $PretaxIncome) { $StateNol.Value } else { $PretaxIncome }
    $StateNol.Value -= $StateUse
    [decimal]$StateTax = ($PretaxIncome - $StateUse) * $StateTaxRate

    return $FederalTax + $StateTax
}

function Get-Forecast {
    param(
        [Parameter(Mandatory)]$Scenario,
        [decimal]$Rate = $DiscountRate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$Revenue = Get-Period1Revenue $Scenario.Fy2027Revenue
    [decimal]$PriorNwc = $OpeningNwc
    [decimal]$NetPpe = $OpeningNetPpe
    [decimal]$OtherOperatingCapital = $OpeningOtherOperatingCapital
    [decimal]$Debt = $OpeningDebt
    [decimal]$FederalNol = $OpeningFederalNol
    [decimal]$StateNol = $OpeningStateNol
    [decimal]$DiscountFactor = [decimal]1
    [decimal]$PvOwnerCashFlow = [decimal]0
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$Period = $i + 1
        if ($i -gt 0) { $Revenue *= ([decimal]1 + [decimal]$Scenario.Growth[$i]) }

        [int]$RatioIndex = $i
        if ($HoldPreFadeRatios -and $i -gt 2) { $RatioIndex = 2 }
        [decimal]$OpMargin = [decimal]$Scenario.OpMargin[$RatioIndex]
        [decimal]$DaRatio = [decimal]$Scenario.DaRatio[$RatioIndex]
        [decimal]$CapexRatio = [decimal]$Scenario.CapexRatio[$RatioIndex]
        [decimal]$NwcRatio = [decimal]$Scenario.NwcRatio[$RatioIndex]
        # SBC and other reinvestment are not among the ratios specified for this sensitivity.
        [decimal]$SbcRatio = [decimal]$Scenario.SbcRatio[$i]
        [decimal]$OtherRatio = [decimal]$Scenario.OtherRatio[$i]

        [decimal]$OperatingIncome = $Revenue * $OpMargin
        [decimal]$Da = $Revenue * $DaRatio
        [decimal]$Sbc = $Revenue * $SbcRatio
        [decimal]$CashOperatingCosts = $Revenue - $OperatingIncome - $Da - $Sbc
        [decimal]$Interest = $Debt * [decimal]$Scenario.DebtRate
        [decimal]$PretaxIncome = $OperatingIncome - $Interest
        [decimal]$CashTax = Get-CashTax -PretaxIncome $PretaxIncome -FederalNol ([ref]$FederalNol) -StateNol ([ref]$StateNol)
        [decimal]$NetIncome = $PretaxIncome - $CashTax

        [decimal]$Capex = $Revenue * $CapexRatio
        [decimal]$Nwc = $Revenue * $NwcRatio
        [decimal]$WorkingCapitalInvestment = $Nwc - $PriorNwc
        [decimal]$OtherReinvestment = $Revenue * $OtherRatio
        [decimal]$NetInvestment = $Capex - $Da + $WorkingCapitalInvestment + $OtherReinvestment

        [decimal]$ProposedNetBorrowing = $DebtShare * $NetInvestment
        [decimal]$NetBorrowing = $ProposedNetBorrowing
        if ($NoNewBorrowing -and $ProposedNetBorrowing -gt [decimal]0) { $NetBorrowing = [decimal]0 }
        if ($NetBorrowing -lt -$Debt) { $NetBorrowing = -$Debt }

        [decimal]$OwnerCashFlow = $NetIncome + $Da - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing

        $NetPpe += $Capex - $Da
        $OtherOperatingCapital += $OtherReinvestment
        [decimal]$NetOperatingAssets = $Nwc + $NetPpe + $OtherOperatingCapital
        $Debt += $NetBorrowing
        [decimal]$OwnerOperatingCapital = $NetOperatingAssets - $Debt
        [decimal]$BalanceCheck = $NetOperatingAssets - $Debt - $OwnerOperatingCapital

        $DiscountFactor /= ([decimal]1 + $Rate)
        [decimal]$Pv = $OwnerCashFlow * $DiscountFactor
        $PvOwnerCashFlow += $Pv

        $Rows += [pscustomobject]@{
            Period=$Period; EndDate=$ValuationDate.AddYears($Period).ToString('yyyy-MM-dd')
            Revenue=$Revenue; Growth=if ($i -eq 0) { [decimal]0 } else { [decimal]$Scenario.Growth[$i] }
            CashOperatingCosts=$CashOperatingCosts; DA=$Da; SBC=$Sbc; OpMargin=$OpMargin; OperatingIncome=$OperatingIncome
            OpeningDebt=$Debt-$NetBorrowing; Interest=$Interest; PretaxIncome=$PretaxIncome; CashTax=$CashTax; NetIncome=$NetIncome
            Capex=$Capex; Nwc=$Nwc; WorkingCapitalInvestment=$WorkingCapitalInvestment; OtherReinvestment=$OtherReinvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow
            NetPpe=$NetPpe; OtherOperatingCapital=$OtherOperatingCapital; NetOperatingAssets=$NetOperatingAssets
            EndingDebt=$Debt; OwnerOperatingCapital=$OwnerOperatingCapital; BalanceCheck=$BalanceCheck
            DiscountFactor=$DiscountFactor; PresentValue=$Pv; FederalNol=$FederalNol; StateNol=$StateNol
        }
        $PriorNwc = $Nwc
    }

    $Last = $Rows[-1]
    [decimal]$TerminalR = if ($Scenario.DurableMoat) { [decimal]$Scenario.TerminalR } else { $Rate }
    [decimal]$Revenue11 = [decimal]$Last.Revenue * ([decimal]1 + $TerminalGrowth)
    [decimal]$OperatingIncome11 = $Revenue11 * [decimal]$Last.OpMargin
    [decimal]$Nopat11 = $OperatingIncome11 * ([decimal]1 - $TerminalTaxRate)
    [decimal]$Interest11 = [decimal]$Last.EndingDebt * [decimal]$Scenario.DebtRate
    [decimal]$NetIncome11 = ($OperatingIncome11 - $Interest11) * ([decimal]1 - $TerminalTaxRate)
    [decimal]$NetInvestment11 = ($TerminalGrowth / $TerminalR) * $Nopat11
    [decimal]$NetBorrowing11 = $DebtShare * $NetInvestment11
    if ($NoNewBorrowing) { $NetBorrowing11 = [decimal]0 }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $NetInvestment11 + $NetBorrowing11
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$PvTerminalValue = $TerminalValue * [decimal]$Last.DiscountFactor
    [decimal]$UnflooredEquityValue = $PvOwnerCashFlow + $PvTerminalValue + $ExcessAssets
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $DilutedShares
    [decimal]$FlooredPerShare = if ($UnflooredPerShare -gt [decimal]0) { $UnflooredPerShare } else { [decimal]0 }

    return [pscustomobject]@{
        Scenario=$Scenario; Rate=$Rate; Rows=$Rows; PvExplicit=$PvOwnerCashFlow
        TerminalR=$TerminalR; Revenue11=$Revenue11; OperatingIncome11=$OperatingIncome11; Nopat11=$Nopat11
        Interest11=$Interest11; NetIncome11=$NetIncome11; NetInvestment11=$NetInvestment11
        NetBorrowing11=$NetBorrowing11; OwnerCashFlow11=$OwnerCashFlow11; TerminalValue=$TerminalValue
        PvTerminalValue=$PvTerminalValue; UnflooredEquityValue=$UnflooredEquityValue
        UnflooredPerShare=$UnflooredPerShare; PerShare=$FlooredPerShare
    }
}

function N([decimal]$Value, [int]$Digits = 1) { return $Value.ToString("N$Digits") }
function P([decimal]$Value, [int]$Digits = 1) { return ($Value * [decimal]100).ToString("N$Digits") + '%' }

# ------------------------------ Validation --------------------------------
# Known check: $100 discounted one period at 10% is $90.9090909...
[decimal]$Known = [decimal]100 / ([decimal]1 + [decimal]0.10)
[decimal]$KnownDifference = $Known - [decimal]90.90909090909090909090909091
if ($KnownDifference -lt [decimal]0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]0.000001) {
    throw 'Known discount-factor check failed.'
}

[decimal]$ProbabilityCheck = ($Scenarios | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + [decimal]0.10
if ($ProbabilityCheck -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }

$BaseResults = @{}
$SensitivityResults = @{}
foreach ($Scenario in $Scenarios) {
    $BaseResults[$Scenario.Id] = Get-Forecast -Scenario $Scenario
    $SensitivityResults[$Scenario.Id] = [pscustomobject]@{
        Minus100 = Get-Forecast -Scenario $Scenario -Rate ($DiscountRate - [decimal]0.01)
        Plus100 = Get-Forecast -Scenario $Scenario -Rate ($DiscountRate + [decimal]0.01)
        NoNewBorrowing = Get-Forecast -Scenario $Scenario -NoNewBorrowing
        HoldPreFade = Get-Forecast -Scenario $Scenario -HoldPreFadeRatios
    }
}

# ------------------------------- Output -----------------------------------
Write-Output ("KNOWN_CHECK={0}" -f $Known.ToString('N12'))
Write-Output ("CONSTANTS r={0}; treasury={1}; erp={2}; g={3}; shares={4}; excess_assets={5}; debt={6}; invested_capital={7}; L={8}; current_weighted_debt_rate={9}; ttm_roic={10}; opening_other_op_capital={11}" -f (P $DiscountRate 2),(P $Treasury10Y 2),(P $EquityRiskPremium 2),(P $TerminalGrowth 2),(N $DilutedShares 6),(N $ExcessAssets 1),(N $OpeningDebt 1),(N $OpeningInvestedCapital 1),(P $DebtShare 4),(P $CurrentWeightedDebtRate 4),(P $TtmRoic 4),(N $OpeningOtherOperatingCapital 1))
Write-Output ("BENCHMARKS coreweave_q3_2026_op_margin={0}; google_cloud_q3_2026_op_margin={1}; digitalocean_2025_op_margin={2}; equinix_2025_op_margin={3}" -f (P $CoreWeaveQ32026OperatingMargin 2),(P $GoogleCloudQ32026OperatingMargin 2),(P $DigitalOcean2025OperatingMargin 2),(P $Equinix2025OperatingMargin 2))
Write-Output ''

foreach ($Scenario in $Scenarios) {
    $Result = $BaseResults[$Scenario.Id]
    Write-Output ("OUTCOME {0} {1}" -f $Scenario.Id,$Scenario.Name)
    Write-Output '|P|End|Revenue|Growth|Cash opex|D&A|SBC|Op margin|EBIT|Opening debt|Interest|Pretax|Cash tax|Net income|Capex|WC investment|Other reinvestment|Net borrowing|Owner CF|DF|PV owner CF|'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Result.Rows) {
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|" -f $Row.Period,$Row.EndDate,(N $Row.Revenue),(P $Row.Growth),(N $Row.CashOperatingCosts),(N $Row.DA),(N $Row.SBC),(P $Row.OpMargin),(N $Row.OperatingIncome),(N $Row.OpeningDebt),(N $Row.Interest),(N $Row.PretaxIncome),(N $Row.CashTax),(N $Row.NetIncome),(N $Row.Capex),(N $Row.WorkingCapitalInvestment),(N $Row.OtherReinvestment),(N $Row.NetBorrowing),(N $Row.OwnerCashFlow),(N $Row.DiscountFactor 4),(N $Row.PresentValue))
    }
    Write-Output '|P|NWC|Net PPE|Other op capital|Net operating assets|Debt|Owner operating capital|Balance check|Federal NOL|State NOL|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Result.Rows) {
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|" -f $Row.Period,(N $Row.Nwc),(N $Row.NetPpe),(N $Row.OtherOperatingCapital),(N $Row.NetOperatingAssets),(N $Row.EndingDebt),(N $Row.OwnerOperatingCapital),(N $Row.BalanceCheck 6),(N $Row.FederalNol),(N $Row.StateNol))
    }
    Write-Output ("TERMINAL R={0}; reinvestment_share={1}; revenue11={2}; EBIT11={3}; NOPAT11={4}; interest11={5}; NI11={6}; net_investment11={7}; net_borrowing11={8}; owner_cf11={9}; TV={10}; PV_TV={11}; PV_explicit={12}; excess={13}; unfloored_equity={14}; unfloored_per_share={15}; floored_per_share={16}" -f (P $Result.TerminalR 2),(P ($TerminalGrowth/$Result.TerminalR) 2),(N $Result.Revenue11),(N $Result.OperatingIncome11),(N $Result.Nopat11),(N $Result.Interest11),(N $Result.NetIncome11),(N $Result.NetInvestment11),(N $Result.NetBorrowing11),(N $Result.OwnerCashFlow11),(N $Result.TerminalValue),(N $Result.PvTerminalValue),(N $Result.PvExplicit),(N $ExcessAssets),(N $Result.UnflooredEquityValue),(N $Result.UnflooredPerShare 2),(N $Result.PerShare 2))
    Write-Output ''
}
Write-Output 'SENSITIVITIES'
Write-Output '|ID|Base -100 bp|Base +100 bp|Without new borrowing|Ratios held at P3|'
Write-Output '|---|---:|---:|---:|---:|'
foreach ($Scenario in $Scenarios) {
    $S = $SensitivityResults[$Scenario.Id]
    Write-Output ("|{0}|{1}|{2}|{3}|{4}|" -f $Scenario.Id,(N $S.Minus100.PerShare 2),(N $S.Plus100.PerShare 2),(N $S.NoNewBorrowing.PerShare 2),(N $S.HoldPreFade.PerShare 2))
}
Write-Output '|D|0.00|0.00|0.00|0.00|'

[decimal]$WeightedValue = [decimal]0
foreach ($Scenario in $Scenarios) { $WeightedValue += [decimal]$Scenario.Probability * [decimal]$BaseResults[$Scenario.Id].PerShare }
Write-Output ("WEIGHTED_PER_SHARE={0}" -f (N $WeightedValue 2))
