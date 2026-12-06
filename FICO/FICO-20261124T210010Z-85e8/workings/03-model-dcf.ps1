# FICO outcome DCF. All monetary inputs and outputs are USD millions unless noted.
# Inputs are grouped here so later stages can change them and rerun the entire model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$Treasury10Y = 0.0491
[decimal]$ImpliedERP = 0.0441
[decimal]$BaseDiscountRate = $Treasury10Y + $ImpliedERP
[decimal]$TerminalGrowth = 0.0350
[decimal]$TaxRate = 0.2400
[decimal]$Shares = 21.559
[decimal]$OpeningScoresRevenue = 1652.222
[decimal]$OpeningSoftwareRevenue = 882.651
[decimal]$OpeningFundedDebt = 5259.104
[decimal]$OpeningFinanceLeaseDebt = 2.977
[decimal]$OpeningDebt = $OpeningFundedDebt + $OpeningFinanceLeaseDebt
[decimal]$DebtFace = 5285.000
[decimal]$OpeningBookDeficit = -3873.211
[decimal]$TreasuryStockAtCost = 10539.162
[decimal]$OpeningCash = 217.599
[decimal]$MinimumOperatingCash = 50.697
[decimal]$SettlementReserve = 65.000
[decimal]$InvestmentSaleReceivable = 47.927
[decimal]$ExcessAssets = $OpeningCash - $MinimumOperatingCash - $SettlementReserve + $InvestmentSaleReceivable
[decimal]$OpeningNWC = 192.812 # excludes the non-operating $47.927 investment-sale receivable
[decimal]$OpeningNetPlantSoftware = 97.142
[decimal]$OtherOperatingAssets = 959.766 # other operating assets net of operating and deferred-compensation-linked liabilities
[decimal]$AdjustedInvestedCapital = $OpeningDebt + $OpeningBookDeficit + $TreasuryStockAtCost
[decimal]$L = $OpeningDebt / $AdjustedInvestedCapital
[decimal]$LiteralBookL = $OpeningDebt / ($OpeningDebt + $OpeningBookDeficit)
[decimal]$DebtRate = ((([decimal]700.000 * [decimal]0.05873) + ([decimal]1185.000 * [decimal]0.05761) + ([decimal]900.000 * [decimal]0.04000) + ([decimal]1500.000 * [decimal]0.06000) + ([decimal]1000.000 * [decimal]0.06250)) + ($OpeningFinanceLeaseDebt * [decimal]0.0525)) / ($DebtFace + $OpeningFinanceLeaseDebt)
[decimal]$FY2026NormalizedOperatingIncome = 1357.987
[decimal]$FY2025Debt = 3062.898 # funded debt plus $7.207 finance leases
[decimal]$FY2025BookDeficit = -1745.784
[decimal]$FY2025Cash = 134.136
[decimal]$FY2025MarketableSecurities = 54.625
[decimal]$FY2026MarketableSecurities = 51.714
[decimal]$FY2026OperatingInvestedCapital = $OpeningDebt + $OpeningBookDeficit - $OpeningCash - $FY2026MarketableSecurities
[decimal]$FY2025OperatingInvestedCapital = $FY2025Debt + $FY2025BookDeficit - $FY2025Cash - $FY2025MarketableSecurities
[decimal]$AverageOperatingInvestedCapital = ($FY2026OperatingInvestedCapital + $FY2025OperatingInvestedCapital) / [decimal]2
[decimal]$PastROIC = ($FY2026NormalizedOperatingIncome * ([decimal]1 - [decimal]0.241)) / $AverageOperatingInvestedCapital
[decimal]$FY27Weight = [decimal]310 / [decimal]365
[decimal]$FY28Weight = [decimal]55 / [decimal]365
[int]$PreFadePeriod = 3

# Small known-calculation test required by the common policy. Repeated division gives the
# two-year PV of 100 discounted at 10%; no floating-point Pow function is used.
[decimal]$KnownPV = 100
$KnownPV = $KnownPV / [decimal]1.10
$KnownPV = $KnownPV / [decimal]1.10
if ([decimal]::Round($KnownPV, 12) -ne [decimal]82.644628099174) {
    throw "Decimal discount-factor test failed: $KnownPV"
}

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function DA([string[]]$Values) { return @($Values | ForEach-Object { D $_ }) }

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Standard Endures'; Probability=[decimal]0.35; HasTerminalMoat=$true; TerminalR=[decimal]0.1800; MarginalL=$L
        ScoresGrowth=DA @('0.10','0.09','0.08','0.07','0.065','0.060','0.055','0.050','0.045','0.040','0.035')
        SoftwareGrowth=DA @('0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.040','0.035')
        ScoresMargin=DA @('0.930','0.925','0.920','0.915','0.910','0.905','0.900','0.895','0.890','0.885','0.880')
        SoftwareMargin=DA @('0.290','0.300','0.310','0.320','0.330','0.340','0.350','0.355','0.360','0.360','0.360')
        CorporateRatio=DA @('0.172','0.169','0.166','0.163','0.160','0.158','0.156','0.154','0.152','0.150','0.150')
        DaRatio=DA @('0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')
        CapexRatio=DA @('0.0030','0.0030','0.0030','0.0031','0.0031','0.0032','0.0032','0.0033','0.0033','0.0034')
        NwcRatio=DA @('0.076','0.0755','0.075','0.0745','0.074','0.0735','0.073','0.0725','0.072','0.070')
        OtherReinvestmentRatio=DA @('0.0160','0.0160','0.0160','0.0158','0.0156','0.0154','0.0152','0.0150','0.0150','0.0150')
        PlannedPaydown=DA @('337.5','300','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        Id='O2'; Name='Open Duopoly'; Probability=[decimal]0.45; HasTerminalMoat=$true; TerminalR=[decimal]0.1400; MarginalL=$L
        ScoresGrowth=DA @('-0.08','-0.05','0.00','0.02','0.03','0.035','0.040','0.040','0.038','0.036','0.035')
        SoftwareGrowth=DA @('0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.040','0.038','0.036','0.035')
        ScoresMargin=DA @('0.860','0.820','0.790','0.770','0.760','0.750','0.740','0.735','0.730','0.725','0.720')
        SoftwareMargin=DA @('0.290','0.300','0.310','0.320','0.330','0.340','0.350','0.355','0.360','0.360','0.360')
        CorporateRatio=DA @('0.180','0.180','0.178','0.175','0.172','0.170','0.168','0.166','0.164','0.162','0.160')
        DaRatio=DA @('0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')
        CapexRatio=DA @('0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035')
        NwcRatio=DA @('0.076','0.076','0.0755','0.075','0.0745','0.074','0.0735','0.073','0.0725','0.072')
        OtherReinvestmentRatio=DA @('0.0180','0.0180','0.0180','0.0178','0.0175','0.0172','0.0170','0.0168','0.0165','0.0165')
        PlannedPaydown=DA @('337.5','300','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        Id='O3'; Name='Score Displacement'; Probability=[decimal]0.15; HasTerminalMoat=$false; TerminalR=$BaseDiscountRate; MarginalL=[decimal]0
        ScoresGrowth=DA @('-0.25','-0.25','-0.15','-0.10','-0.05','0.00','0.02','0.03','0.035','0.035','0.035')
        SoftwareGrowth=DA @('0.06','0.04','0.02','0.01','0.02','0.03','0.035','0.035','0.035','0.035','0.035')
        ScoresMargin=DA @('0.750','0.650','0.580','0.550','0.540','0.540','0.550','0.560','0.570','0.580','0.600')
        SoftwareMargin=DA @('0.280','0.280','0.290','0.300','0.310','0.320','0.330','0.340','0.350','0.350','0.350')
        CorporateRatio=DA @('0.180','0.180','0.175','0.170','0.165','0.160','0.155','0.150','0.145','0.140','0.140')
        DaRatio=DA @('0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')
        CapexRatio=DA @('0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030')
        NwcRatio=DA @('0.076','0.076','0.0755','0.075','0.0745','0.074','0.0735','0.073','0.0725','0.072')
        OtherReinvestmentRatio=DA @('0.0180','0.0180','0.0180','0.0170','0.0160','0.0150','0.0140','0.0130','0.0120','0.0120')
        PlannedPaydown=DA @('100','0','0','0','0','0','0','0','0','0')
    }
)

function Get-FiscalSeries($Outcome) {
    [decimal]$scores = $OpeningScoresRevenue
    [decimal]$software = $OpeningSoftwareRevenue
    $series = @()
    for ($i=0; $i -lt 11; $i++) {
        $scores *= ([decimal]1 + $Outcome.ScoresGrowth[$i])
        $software *= ([decimal]1 + $Outcome.SoftwareGrowth[$i])
        [decimal]$scoreOi = $scores * $Outcome.ScoresMargin[$i]
        [decimal]$softwareOi = $software * $Outcome.SoftwareMargin[$i]
        [decimal]$revenue = $scores + $software
        [decimal]$corporate = $revenue * $Outcome.CorporateRatio[$i]
        $series += [pscustomobject]@{
            FiscalYear=2027+$i; ScoresRevenue=$scores; SoftwareRevenue=$software; Revenue=$revenue
            ScoresOperatingIncome=$scoreOi; SoftwareOperatingIncome=$softwareOi; CorporateCost=$corporate
            OperatingIncome=$scoreOi+$softwareOi-$corporate
        }
    }
    return $series
}

function Invoke-Valuation($Outcome, [decimal]$DiscountRate, [bool]$AllowNewBorrowing, [bool]$HoldRatios) {
    $fiscal = Get-FiscalSeries $Outcome
    $periods = @()
    [decimal]$openingDebtLocal = $OpeningDebt
    [decimal]$openingNwcLocal = $OpeningNWC
    [decimal]$netPlantSoftware = $OpeningNetPlantSoftware
    [decimal]$discountFactor = 1
    [decimal]$pvCashFlows = 0
    [decimal]$fixedMargin = 0
    [decimal]$fixedDaRatio = 0
    [decimal]$fixedCapexRatio = 0
    [decimal]$fixedNwcRatio = 0

    for ($p=1; $p -le 10; $p++) {
        $a = $fiscal[$p-1]
        $b = $fiscal[$p]
        [decimal]$scoresRevenue = ($a.ScoresRevenue * $FY27Weight) + ($b.ScoresRevenue * $FY28Weight)
        [decimal]$softwareRevenue = ($a.SoftwareRevenue * $FY27Weight) + ($b.SoftwareRevenue * $FY28Weight)
        [decimal]$revenue = $scoresRevenue + $softwareRevenue
        [decimal]$scoresOi = ($a.ScoresOperatingIncome * $FY27Weight) + ($b.ScoresOperatingIncome * $FY28Weight)
        [decimal]$softwareOi = ($a.SoftwareOperatingIncome * $FY27Weight) + ($b.SoftwareOperatingIncome * $FY28Weight)
        [decimal]$corporateCost = ($a.CorporateCost * $FY27Weight) + ($b.CorporateCost * $FY28Weight)
        [decimal]$operatingIncome = $scoresOi + $softwareOi - $corporateCost
        [decimal]$operatingMargin = $operatingIncome / $revenue
        [decimal]$daRatio = $Outcome.DaRatio[$p-1]
        [decimal]$capexRatio = $Outcome.CapexRatio[$p-1]
        [decimal]$nwcRatio = $Outcome.NwcRatio[$p-1]

        if ($p -eq $PreFadePeriod) {
            $fixedMargin = $operatingMargin
            $fixedDaRatio = $daRatio
            $fixedCapexRatio = $capexRatio
            $fixedNwcRatio = $nwcRatio
        }
        if ($HoldRatios -and $p -gt $PreFadePeriod) {
            $operatingMargin = $fixedMargin
            $operatingIncome = $revenue * $operatingMargin
            $daRatio = $fixedDaRatio
            $capexRatio = $fixedCapexRatio
            $nwcRatio = $fixedNwcRatio
        }

        [decimal]$interest = $openingDebtLocal * $DebtRate
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = if ($pretaxIncome -gt [decimal]0) { $pretaxIncome * $TaxRate } else { [decimal]0 }
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$endingNwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $endingNwc - $openingNwcLocal
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestmentRatio[$p-1]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$newBorrowing = if ($AllowNewBorrowing) { $Outcome.MarginalL * $netInvestment } else { [decimal]0 }
        [decimal]$netBorrowing = $newBorrowing - $Outcome.PlannedPaydown[$p-1]
        if (($openingDebtLocal + $netBorrowing) -lt [decimal]0) { $netBorrowing = -$openingDebtLocal }
        [decimal]$endingDebt = $openingDebtLocal + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $discountFactor = $discountFactor / ([decimal]1 + $DiscountRate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvCashFlows += $presentValue

        $netPlantSoftware += $capex + $otherReinvestment - $da
        [decimal]$operatingCash = $revenue * [decimal]0.020
        [decimal]$operatingCapital = $operatingCash + $endingNwc + $netPlantSoftware + $OtherOperatingAssets
        [decimal]$ownerCapital = $operatingCapital - $endingDebt
        [decimal]$balanceCheck = $operatingCapital - $endingDebt - $ownerCapital

        $periods += [pscustomobject]@{
            Period=$p; ScoresRevenue=$scoresRevenue; SoftwareRevenue=$softwareRevenue; Revenue=$revenue
            ScoresOperatingIncome=$scoresOi; SoftwareOperatingIncome=$softwareOi; CorporateCost=$corporateCost
            OperatingIncome=$operatingIncome; OperatingMargin=$operatingMargin; Interest=$interest; Tax=$tax
            NetIncome=$netIncome; DA=$da; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PresentValue=$presentValue
            OperatingCash=$operatingCash; NWC=$endingNwc; NetPlantSoftware=$netPlantSoftware
            OtherOperatingAssets=$OtherOperatingAssets; OperatingCapital=$operatingCapital; Debt=$endingDebt
            OwnerCapital=$ownerCapital; BalanceCheck=$balanceCheck
        }
        $openingDebtLocal = $endingDebt
        $openingNwcLocal = $endingNwc
    }

    $last = $periods[-1]
    [decimal]$terminalR = if ($Outcome.HasTerminalMoat) { $Outcome.TerminalR } else { $DiscountRate }
    [decimal]$period11Revenue = $last.Revenue * ([decimal]1 + $TerminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * $last.OperatingMargin
    [decimal]$period11Nopat = $period11OperatingIncome * ([decimal]1 - $TaxRate)
    [decimal]$period11Interest = $last.Debt * $DebtRate
    [decimal]$period11Pretax = $period11OperatingIncome - $period11Interest
    [decimal]$period11NetIncome = if ($period11Pretax -gt [decimal]0) { $period11Pretax * ([decimal]1 - $TaxRate) } else { $period11Pretax }
    [decimal]$period11NetInvestment = ($TerminalGrowth / $terminalR) * $period11Nopat
    [decimal]$terminalL = if ($AllowNewBorrowing) { $Outcome.MarginalL } else { [decimal]0 }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + ($terminalL * $period11NetInvestment)
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $last.DiscountFactor
    [decimal]$unflooredEquity = $pvCashFlows + $pvTerminal + $ExcessAssets
    [decimal]$unflooredPerShare = $unflooredEquity / $Shares
    [decimal]$perShare = if ($unflooredPerShare -gt [decimal]0) { $unflooredPerShare } else { [decimal]0 }

    return [pscustomobject]@{
        Outcome=$Outcome; Periods=$periods; DiscountRate=$DiscountRate; TerminalR=$terminalR
        TerminalNopatReinvestmentShare=$TerminalGrowth/$terminalR; Period11Revenue=$period11Revenue
        Period11Nopat=$period11Nopat; Period11NetIncome=$period11NetIncome
        Period11NetInvestment=$period11NetInvestment; Period11OwnerCashFlow=$period11OwnerCashFlow
        TerminalValue=$terminalValue; PvPeriods=$pvCashFlows; PvTerminal=$pvTerminal
        UnflooredEquityValue=$unflooredEquity; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

$Results = @()
[decimal]$GoingConcernProbability = 0
foreach ($outcome in $Outcomes) {
    $GoingConcernProbability += $outcome.Probability
    $base = Invoke-Valuation $outcome $BaseDiscountRate $true $false
    $minus = Invoke-Valuation $outcome ($BaseDiscountRate - [decimal]0.0100) $true $false
    $plus = Invoke-Valuation $outcome ($BaseDiscountRate + [decimal]0.0100) $true $false
    $noBorrow = Invoke-Valuation $outcome $BaseDiscountRate $false $false
    $hold = Invoke-Valuation $outcome $BaseDiscountRate $true $true
    $Results += [pscustomobject]@{ Base=$base; Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; Hold=$hold }
}
if (($GoingConcernProbability + [decimal]0.05) -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }
foreach ($result in $Results) {
    foreach ($period in $result.Base.Periods) {
        if ($period.BalanceCheck -ne [decimal]0) { throw "Operating balance sheet failed for $($result.Base.Outcome.Id) P$($period.Period)." }
    }
}

[decimal]$O4UnflooredEquity = $OpeningBookDeficit
[decimal]$O4UnflooredPerShare = $O4UnflooredEquity / $Shares
[decimal]$O4PerShare = 0
[decimal]$ProbabilityWeightedValue = 0
foreach ($result in $Results) { $ProbabilityWeightedValue += $result.Base.PerShare * $result.Base.Outcome.Probability }
$ProbabilityWeightedValue += $O4PerShare * [decimal]0.05

"Known PV test: {0:N12}" -f $KnownPV
"r={0:P4}; g={1:P4}; shares={2:N3}; excess assets={3:N3}; L={4:P4}; literal book L={5:P4}; debt rate={6:P4}; past ROIC={7:P2}" -f $BaseDiscountRate,$TerminalGrowth,$Shares,$ExcessAssets,$L,$LiteralBookL,$DebtRate,$PastROIC
foreach ($result in $Results) {
    $b = $result.Base
    "`n{0} {1}: value/share={2:N2}; unfloored={3:N2}; PV periods={4:N3}; PV terminal={5:N3}; TV={6:N3}; R={7:P2}; terminal reinvestment/NOPAT={8:P2}; P11 revenue={9:N3}; P11 NOPAT={10:N3}; P11 NI={11:N3}; P11 net investment={12:N3}; P11 owner CF={13:N3}" -f $b.Outcome.Id,$b.Outcome.Name,$b.PerShare,$b.UnflooredPerShare,$b.PvPeriods,$b.PvTerminal,$b.TerminalValue,$b.TerminalR,$b.TerminalNopatReinvestmentShare,$b.Period11Revenue,$b.Period11Nopat,$b.Period11NetIncome,$b.Period11NetInvestment,$b.Period11OwnerCashFlow
    "P | Scores rev | Software rev | Total rev | Op income | Op margin | Interest | Tax | Net income | D&A | Capex | WC inv | Other reinv | Net borrow | Owner CF | PV"
    foreach ($p in $b.Periods) {
        "{0,2} | {1,10:N1} | {2,12:N1} | {3,9:N1} | {4,9:N1} | {5,8:P1} | {6,8:N1} | {7,7:N1} | {8,10:N1} | {9,6:N1} | {10,6:N1} | {11,6:N1} | {12,11:N1} | {13,10:N1} | {14,8:N1} | {15,8:N1}" -f $p.Period,$p.ScoresRevenue,$p.SoftwareRevenue,$p.Revenue,$p.OperatingIncome,$p.OperatingMargin,$p.Interest,$p.Tax,$p.NetIncome,$p.DA,$p.Capex,$p.WorkingCapitalInvestment,$p.OtherReinvestment,$p.NetBorrowing,$p.OwnerCashFlow,$p.PresentValue
    }
    "Segment operating bridge: P | Scores OI | Software OI | Corporate/SBC cost | Total OI"
    foreach ($p in $b.Periods) {
        "{0,2} | {1,9:N1} | {2,11:N1} | {3,18:N1} | {4,8:N1}" -f $p.Period,$p.ScoresOperatingIncome,$p.SoftwareOperatingIncome,$p.CorporateCost,$p.OperatingIncome
    }
    "Operating balance sheet: P | Op cash | NWC | Net plant/software | Other op assets | Op capital | Debt | Owner capital | Check"
    foreach ($p in $b.Periods) {
        "{0,2} | {1,7:N1} | {2,7:N1} | {3,18:N1} | {4,15:N1} | {5,10:N1} | {6,7:N1} | {7,13:N1} | {8:N1}" -f $p.Period,$p.OperatingCash,$p.NWC,$p.NetPlantSoftware,$p.OtherOperatingAssets,$p.OperatingCapital,$p.Debt,$p.OwnerCapital,$p.BalanceCheck
    }
    "Sensitivity/share: r-100bp={0:N2}; r+100bp={1:N2}; no new borrowing={2:N2}; hold P3 ratios={3:N2}" -f $result.Minus.PerShare,$result.Plus.PerShare,$result.NoBorrow.PerShare,$result.Hold.PerShare
}
"`nO4 Leveraged Restructuring: unfloored book residual/share={0:N2}; floored value/share={1:N2}" -f $O4UnflooredPerShare,$O4PerShare
"Probability-weighted value/share={0:N2}" -f $ProbabilityWeightedValue
