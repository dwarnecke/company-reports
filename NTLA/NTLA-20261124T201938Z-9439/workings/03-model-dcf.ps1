# Intellia Therapeutics (NTLA) outcome DCF / FCFE model
# Valuation date: 2026-11-24
# Units: USD millions except patients, rates and per-share values

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- inputs --------------------
[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$r = $Treasury10Y + $EquityRiskPremium
[decimal]$LongRunRealGrowth = 0.02
[decimal]$LongRunInflation = 0.02
[decimal]$g = (1 + $LongRunRealGrowth) * (1 + $LongRunInflation) - 1
[decimal]$Shares = 146.656668
[decimal]$CashAndMarketableAtSep30 = 614.807
[decimal]$InterimOwnerBurn = 63.300
[decimal]$LiquidPublicInvestment = 7.982
[decimal]$MinimumOperatingCash = 100.000
[decimal]$ExcessAssets = $CashAndMarketableAtSep30 - $InterimOwnerBurn + $LiquidPublicInvestment - $MinimumOperatingCash
[decimal]$OpeningDebt = 75.000
[decimal]$BookEquity = 613.089
[decimal]$L = $OpeningDebt / ($OpeningDebt + $BookEquity)
[decimal]$PriorBookDebtPlusEquity = 671.394
[decimal]$TTMNormalizedEBIT = -439.692
[decimal]$AverageBookInvestedCapital = (($OpeningDebt + $BookEquity) + $PriorBookDebtPlusEquity) / 2
[decimal]$PastROIC = $TTMNormalizedEBIT / $AverageBookInvestedCapital
[decimal]$DebtInterestRate = 0.111
[decimal]$TaxRate = 0.25
[decimal]$OpeningFederalNOL = 1671.300
[decimal]$OpeningNWC = -27.087
[decimal]$OpeningPPE = 13.919
[decimal]$MoatReturn = 0.1695
[decimal]$PriceGrowth = 0.02
[decimal]$WcAssetRatio = 0.15
[decimal]$WcLiabilityRatio = 0.07

[decimal[]]$LeaseAssets = @(198,184,170,156,142,128,114,100,86,72)
[decimal[]]$LeaseLiabilities = @(148,139,130,121,112,103,94,85,76,67)
[decimal[]]$CapexRatios = @(0.030,0.030,0.030,0.030,0.030,0.030,0.028,0.026,0.023,0.020)
[decimal[]]$DandARatios = @(0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020)

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$LonvoUnits,
        [decimal]$LonvoNetPriceP1,
        [decimal[]]$NexUnits,
        [int]$NexLaunchPeriod,
        [decimal]$NexEconomicPriceAtLaunch,
        [decimal[]]$CollaborationRevenue,
        [decimal]$CogsRatio,
        [decimal[]]$RAndD,
        [decimal[]]$GAndA,
        [bool]$HasTerminalMoat,
        [int]$BorrowStart,
        [decimal]$MaxDebt,
        [int]$PreFadePeriod
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        LonvoUnits=$LonvoUnits; LonvoNetPriceP1=$LonvoNetPriceP1
        NexUnits=$NexUnits; NexLaunchPeriod=$NexLaunchPeriod; NexEconomicPriceAtLaunch=$NexEconomicPriceAtLaunch
        CollaborationRevenue=$CollaborationRevenue; CogsRatio=$CogsRatio
        RAndD=$RAndD; GAndA=$GAndA; HasTerminalMoat=$HasTerminalMoat
        BorrowStart=$BorrowStart; MaxDebt=$MaxDebt; PreFadePeriod=$PreFadePeriod
    }
}

$Outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Dual franchise' -Probability 0.20 `
        -LonvoUnits @(40,220,450,650,650,580,500,430,380,388) -LonvoNetPriceP1 1.50 `
        -NexUnits @(0,0,0,100,550,1300,2300,3300,3850,3925) -NexLaunchPeriod 4 -NexEconomicPriceAtLaunch 0.75 `
        -CollaborationRevenue @(35,32,28,25,20,18,16,15,15,15) -CogsRatio 0.15 `
        -RAndD @(325,350,380,420,500,620,780,900,1000,1040) -GAndA @(190,230,280,360,460,650,850,1020,1120,1170) `
        -HasTerminalMoat $true -BorrowStart 1 -MaxDebt 270 -PreFadePeriod 7),
    (New-Outcome -Id 'O2' -Name 'HAE franchise' -Probability 0.35 `
        -LonvoUnits @(40,200,400,550,560,500,440,390,350,357) -LonvoNetPriceP1 1.50 `
        -NexUnits @(0,0,0,0,0,0,0,0,0,0) -NexLaunchPeriod 10 -NexEconomicPriceAtLaunch 0 `
        -CollaborationRevenue @(35,32,28,25,20,18,16,15,15,15) -CogsRatio 0.15 `
        -RAndD @(325,300,260,220,180,160,150,145,140,140) -GAndA @(190,220,260,310,350,330,300,280,260,255) `
        -HasTerminalMoat $true -BorrowStart 1 -MaxDebt 270 -PreFadePeriod 7),
    (New-Outcome -Id 'O3' -Name 'Unprotected niche' -Probability 0.20 `
        -LonvoUnits @(15,50,90,120,125,120,110,105,100,102) -LonvoNetPriceP1 1.00 `
        -NexUnits @(0,0,0,0,0,0,0,0,0,0) -NexLaunchPeriod 10 -NexEconomicPriceAtLaunch 0 `
        -CollaborationRevenue @(35,32,28,25,20,18,16,15,15,15) -CogsRatio 0.25 `
        -RAndD @(300,220,150,100,70,50,40,32,27,25) -GAndA @(170,135,110,90,78,72,68,66,65,65) `
        -HasTerminalMoat $false -BorrowStart 1 -MaxDebt 150 -PreFadePeriod 7),
    (New-Outcome -Id 'O4' -Name 'ATTR pivot' -Probability 0.15 `
        -LonvoUnits @(0,0,0,0,0,0,0,0,0,0) -LonvoNetPriceP1 0 `
        -NexUnits @(0,0,0,0,200,750,1600,2600,3300,3365) -NexLaunchPeriod 5 -NexEconomicPriceAtLaunch 0.75 `
        -CollaborationRevenue @(35,32,28,25,20,18,16,15,15,15) -CogsRatio 0.17 `
        -RAndD @(340,320,300,300,330,420,520,650,720,750) -GAndA @(180,120,100,110,180,300,480,650,720,730) `
        -HasTerminalMoat $true -BorrowStart 5 -MaxDebt 150 -PreFadePeriod 8)
)

function Get-DiscountFactor {
    param([decimal]$Rate,[int]$Period)
    [decimal]$compound = 1
    for ($j=1; $j -le $Period; $j++) { $compound *= (1 + $Rate) }
    return (1 / $compound)
}

function Get-DecMin {
    param([decimal]$A,[decimal]$B)
    if ($A -lt $B) { return $A }
    return $B
}

function Get-DecMax {
    param([decimal]$A,[decimal]$B)
    if ($A -gt $B) { return $A }
    return $B
}

# Required arithmetic check: 100 discounted one year at 10%.
[decimal]$Known = 100 * (Get-DiscountFactor -Rate 0.10 -Period 1)
[decimal]$KnownExpected = [decimal]::Parse('90.90909090909090909090909091', [Globalization.CultureInfo]::InvariantCulture)
[decimal]$KnownDifference = $Known - $KnownExpected
if ($KnownDifference -lt 0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]0.00000000000000000001) {
    throw "Decimal/repeated-multiplication check failed: $Known"
}

function Get-Price {
    param([decimal]$StartPrice,[int]$StartPeriod,[int]$Period)
    if ($StartPrice -eq 0 -or $Period -lt $StartPeriod) { return [decimal]0 }
    [decimal]$price = $StartPrice
    for ($j=$StartPeriod; $j -lt $Period; $j++) { $price *= (1 + $PriceGrowth) }
    return $price
}

function Invoke-OutcomeModel {
    param(
        [pscustomobject]$Outcome,
        [decimal]$DiscountRate,
        [bool]$AllowNewBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal[]]$revenueCache = @()
    [decimal[]]$ebitCache = @()
    [decimal[]]$capexCache = @()
    [decimal[]]$daCache = @()
    for ($i=1; $i -le 10; $i++) {
        [decimal]$lonvoPrice = Get-Price -StartPrice $Outcome.LonvoNetPriceP1 -StartPeriod 1 -Period $i
        [decimal]$nexPrice = Get-Price -StartPrice $Outcome.NexEconomicPriceAtLaunch -StartPeriod $Outcome.NexLaunchPeriod -Period $i
        [decimal]$lonvoRevenue = $Outcome.LonvoUnits[$i-1] * $lonvoPrice
        [decimal]$nexRevenue = $Outcome.NexUnits[$i-1] * $nexPrice
        [decimal]$productRevenue = $lonvoRevenue + $nexRevenue
        [decimal]$revenue = $productRevenue + $Outcome.CollaborationRevenue[$i-1]
        [decimal]$cogs = $productRevenue * $Outcome.CogsRatio
        [decimal]$ebit = $revenue - $cogs - $Outcome.RAndD[$i-1] - $Outcome.GAndA[$i-1]
        [decimal]$capex = Get-DecMax -A 3 -B ($revenue * $CapexRatios[$i-1])
        [decimal]$da = Get-DecMax -A 8 -B ($revenue * $DandARatios[$i-1])
        $revenueCache += $revenue; $ebitCache += $ebit; $capexCache += $capex; $daCache += $da
    }

    [int]$pre = $Outcome.PreFadePeriod - 1
    [decimal]$heldMargin = $ebitCache[$pre] / $revenueCache[$pre]
    [decimal]$heldCapexRatio = $capexCache[$pre] / $revenueCache[$pre]
    [decimal]$heldDaRatio = $daCache[$pre] / $revenueCache[$pre]

    [decimal]$debt = $OpeningDebt
    [decimal]$nol = $OpeningFederalNOL
    [decimal]$priorNwc = $OpeningNWC
    [decimal]$ppe = $OpeningPPE
    [decimal]$pvCashFlows = 0
    $rows = @()

    for ($i=1; $i -le 10; $i++) {
        [decimal]$lonvoPrice = Get-Price -StartPrice $Outcome.LonvoNetPriceP1 -StartPeriod 1 -Period $i
        [decimal]$nexPrice = Get-Price -StartPrice $Outcome.NexEconomicPriceAtLaunch -StartPeriod $Outcome.NexLaunchPeriod -Period $i
        [decimal]$lonvoRevenue = $Outcome.LonvoUnits[$i-1] * $lonvoPrice
        [decimal]$nexRevenue = $Outcome.NexUnits[$i-1] * $nexPrice
        [decimal]$productRevenue = $lonvoRevenue + $nexRevenue
        [decimal]$revenue = $productRevenue + $Outcome.CollaborationRevenue[$i-1]
        [decimal]$cogs = $productRevenue * $Outcome.CogsRatio

        [decimal]$ebit = $ebitCache[$i-1]
        [decimal]$capex = $capexCache[$i-1]
        [decimal]$da = $daCache[$i-1]
        if ($HoldPreFadeRatios -and $i -gt $Outcome.PreFadePeriod) {
            $ebit = $revenue * $heldMargin
            $capex = $revenue * $heldCapexRatio
            $da = $revenue * $heldDaRatio
        }

        [decimal]$openingDebtForInterest = $debt
        [decimal]$interest = $openingDebtForInterest * $DebtInterestRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) {
            [decimal]$nolUse = Get-DecMin -A $nol -B ($pretax * [decimal]0.80)
            $tax = ($pretax - $nolUse) * $TaxRate
            $nol -= $nolUse
        } else {
            $nol += -$pretax
        }
        [decimal]$netIncome = $pretax - $tax

        [decimal]$wcAssets = $revenue * $WcAssetRatio
        [decimal]$wcLiabilities = $revenue * $WcLiabilityRatio
        [decimal]$nwc = $wcAssets - $wcLiabilities
        [decimal]$wcInvestment = $nwc - $priorNwc
        [decimal]$otherReinvestment = 0
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment

        [decimal]$netBorrowing = 0
        if ($AllowNewBorrowing -and $i -ge $Outcome.BorrowStart) {
            [decimal]$desiredBorrowing = $L * $netInvestment
            if ($desiredBorrowing -gt 0) {
                [decimal]$remainingCapacity = Get-DecMax -A 0 -B ($Outcome.MaxDebt - $debt)
                $netBorrowing = Get-DecMin -A $desiredBorrowing -B $remainingCapacity
            } elseif ($desiredBorrowing -lt 0) {
                $netBorrowing = Get-DecMax -A $desiredBorrowing -B (-$debt)
            }
        }
        $debt += $netBorrowing

        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$discountFactor = Get-DiscountFactor -Rate $DiscountRate -Period $i
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pv

        $ppe = Get-DecMax -A 0 -B ($ppe + $capex - $da)
        [decimal]$opCash = $MinimumOperatingCash
        [decimal]$assets = $opCash + $wcAssets + $ppe + $LeaseAssets[$i-1]
        [decimal]$operatingLiabilities = $wcLiabilities + $LeaseLiabilities[$i-1]
        [decimal]$ownerCapital = $assets - $operatingLiabilities - $debt
        [decimal]$balanceCheck = $assets - ($operatingLiabilities + $debt + $ownerCapital)

        $rows += [pscustomobject]@{
            Period=$i; Year=2026+$i; LonvoUnits=$Outcome.LonvoUnits[$i-1]; NexUnits=$Outcome.NexUnits[$i-1]
            LonvoRevenue=$lonvoRevenue; NexRevenue=$nexRevenue; CollaborationRevenue=$Outcome.CollaborationRevenue[$i-1]
            Revenue=$revenue; COGS=$cogs; RAndD=$Outcome.RAndD[$i-1]; GAndA=$Outcome.GAndA[$i-1]
            EBIT=$ebit; Interest=$interest; Tax=$tax; NetIncome=$netIncome; DAndA=$da; Capex=$capex
            WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; PV=$pv; NOL=$nol; Debt=$debt
            OpCash=$opCash; WCAssets=$wcAssets; PPE=$ppe; ROUAsset=$LeaseAssets[$i-1]; TotalOpAssets=$assets
            WCLiabilities=$wcLiabilities; LeaseLiability=$LeaseLiabilities[$i-1]
            OwnerCapital=$ownerCapital; BalanceCheck=$balanceCheck
        }
        $priorNwc = $nwc
    }

    $last = $rows[-1]
    [decimal]$terminalMargin = $last.EBIT / $last.Revenue
    [decimal]$terminalCapexRatio = $last.Capex / $last.Revenue
    [decimal]$terminalDaRatio = $last.DAndA / $last.Revenue
    if ($HoldPreFadeRatios) {
        $terminalMargin = $heldMargin; $terminalCapexRatio = $heldCapexRatio; $terminalDaRatio = $heldDaRatio
    }
    [decimal]$returnOnNewCapital = if ($Outcome.HasTerminalMoat) { $MoatReturn } else { $DiscountRate }
    [decimal]$reinvestmentShare = $g / $returnOnNewCapital
    [decimal]$revenue11 = $last.Revenue * (1 + $g)
    [decimal]$ebit11 = $revenue11 * $terminalMargin
    [decimal]$nopat11 = $ebit11 * (1 - $TaxRate)
    [decimal]$netInvestment11 = $reinvestmentShare * $nopat11
    [decimal]$interest11 = $last.Debt * $DebtInterestRate
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$netIncome11 = if ($pretax11 -gt 0) { $pretax11 * (1 - $TaxRate) } else { $pretax11 }
    [decimal]$terminalBorrowing = if ($AllowNewBorrowing) { $L * $netInvestment11 } else { 0 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $terminalBorrowing
    [decimal]$terminalValue = $ownerCashFlow11 / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue * (Get-DiscountFactor -Rate $DiscountRate -Period 10)
    [decimal]$equityValue = $pvCashFlows + $pvTerminal + $ExcessAssets
    [decimal]$unflooredPerShare = $equityValue / $Shares
    [decimal]$flooredPerShare = Get-DecMax -A 0 -B $unflooredPerShare

    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; DiscountRate=$DiscountRate; PVPeriods=$pvCashFlows
        Revenue11=$revenue11; EBIT11=$ebit11; NOPAT11=$nopat11; R=$returnOnNewCapital
        ReinvestmentShare=$reinvestmentShare; NetInvestment11=$netInvestment11
        NetIncome11=$netIncome11; TerminalBorrowing=$terminalBorrowing; OwnerCashFlow11=$ownerCashFlow11
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$flooredPerShare
        TerminalMargin=$terminalMargin; TerminalCapexRatio=$terminalCapexRatio; TerminalDaRatio=$terminalDaRatio
        HeldMargin=$heldMargin; HeldCapexRatio=$heldCapexRatio; HeldDaRatio=$heldDaRatio
    }
}

$Results = @{}
foreach ($o in $Outcomes) {
    $base = Invoke-OutcomeModel -Outcome $o -DiscountRate $r
    $Results[$o.Id] = [pscustomobject]@{
        Base=$base
        Minus100bp=(Invoke-OutcomeModel -Outcome $o -DiscountRate ($r-[decimal]0.01))
        Plus100bp=(Invoke-OutcomeModel -Outcome $o -DiscountRate ($r+[decimal]0.01))
        NoNewBorrowing=(Invoke-OutcomeModel -Outcome $o -DiscountRate $r -AllowNewBorrowing $false)
        HoldRatios=(Invoke-OutcomeModel -Outcome $o -DiscountRate $r -HoldPreFadeRatios $true)
    }
}

# O5 recovery: end-period-2 distressed wind-down, not a going concern.
[decimal]$O5CashAtExit = 50
[decimal]$O5ReceivablesRecovery = 2
[decimal]$O5PPERecovery = 2.8
[decimal]$O5IPSaleProceeds = 100
[decimal]$O5RecoverableAssets = $O5CashAtExit + $O5ReceivablesRecovery + $O5PPERecovery + $O5IPSaleProceeds
[decimal]$O5DebtClaim = 75 + 3.563
[decimal]$O5TradeAndAccruedClaims = 12.553 + 46.774
[decimal]$O5LeaseSettlement = 78.207
[decimal]$O5WindDownAndFollowUp = 75
[decimal]$O5UnflooredRecovery = $O5RecoverableAssets - $O5DebtClaim - $O5TradeAndAccruedClaims - $O5LeaseSettlement - $O5WindDownAndFollowUp
[decimal]$O5PVRecovery = $O5UnflooredRecovery * (Get-DiscountFactor -Rate $r -Period 2)
[decimal]$O5UnflooredPerShare = $O5PVRecovery / $Shares
[decimal]$O5PerShare = Get-DecMax -A 0 -B $O5UnflooredPerShare

# -------------------- printed audit output --------------------
"KNOWN_TEST=$($Known.ToString('0.0000000000'))"
"r=$($r.ToString('0.0000')); g=$($g.ToString('0.0000')); L=$($L.ToString('0.0000000000')); excess_assets=$($ExcessAssets.ToString('0.000')); shares=$($Shares.ToString('0.000000')); past_roic=$($PastROIC.ToString('0.0000'))"
foreach ($o in $Outcomes) {
    $set = $Results[$o.Id]
    $b = $set.Base
    "OUTCOME $($o.Id) $($o.Name): PV10=$($b.PVPeriods.ToString('0.000')); PVTV=$($b.PVTerminal.ToString('0.000')); equity=$($b.EquityValue.ToString('0.000')); unfloored_ps=$($b.UnflooredPerShare.ToString('0.00')); ps=$($b.PerShare.ToString('0.00')); P10_margin=$($b.TerminalMargin.ToString('0.0000')); R=$($b.R.ToString('0.0000')); reinvest_share=$($b.ReinvestmentShare.ToString('0.0000'))"
    "TERM $($o.Id): revenue11=$($b.Revenue11.ToString('0.0')); ebit11=$($b.EBIT11.ToString('0.0')); nopat11=$($b.NOPAT11.ToString('0.0')); net_income11=$($b.NetIncome11.ToString('0.0')); net_investment11=$($b.NetInvestment11.ToString('0.0')); borrowing11=$($b.TerminalBorrowing.ToString('0.0')); ocf11=$($b.OwnerCashFlow11.ToString('0.0')); TV=$($b.TerminalValue.ToString('0.0')); PVTV=$($b.PVTerminal.ToString('0.0'))"
    "SENS $($o.Id): r-100=$($set.Minus100bp.PerShare.ToString('0.00')); r+100=$($set.Plus100bp.PerShare.ToString('0.00')); no_borrow=$($set.NoNewBorrowing.PerShare.ToString('0.00')); hold_ratios=$($set.HoldRatios.PerShare.ToString('0.00'))"
    foreach ($row in $b.Rows) {
        "ROW $($o.Id) P$($row.Period): lonvo=$($row.LonvoRevenue.ToString('0.0')); nex=$($row.NexRevenue.ToString('0.0')); collab=$($row.CollaborationRevenue.ToString('0.0')); rev=$($row.Revenue.ToString('0.0')); cogs=$($row.COGS.ToString('0.0')); rd=$($row.RAndD.ToString('0.0')); ga=$($row.GAndA.ToString('0.0')); ebit=$($row.EBIT.ToString('0.0')); interest=$($row.Interest.ToString('0.0')); tax=$($row.Tax.ToString('0.0')); ni=$($row.NetIncome.ToString('0.0')); da=$($row.DAndA.ToString('0.0')); capex=$($row.Capex.ToString('0.0')); wc=$($row.WCInvestment.ToString('0.0')); other=$($row.OtherReinvestment.ToString('0.0')); borrow=$($row.NetBorrowing.ToString('0.0')); ocf=$($row.OwnerCashFlow.ToString('0.0')); debt=$($row.Debt.ToString('0.0')); bscheck=$($row.BalanceCheck.ToString('0.000000'))"
        "BS $($o.Id) P$($row.Period): cash=$($row.OpCash.ToString('0.0')); wc_assets=$($row.WCAssets.ToString('0.0')); ppe_plus_rou=$(($row.PPE+$row.ROUAsset).ToString('0.0')); op_assets=$($row.TotalOpAssets.ToString('0.0')); wc_plus_lease_liab=$(($row.WCLiabilities+$row.LeaseLiability).ToString('0.0')); debt=$($row.Debt.ToString('0.0')); owner_capital=$($row.OwnerCapital.ToString('0.0')); check=$($row.BalanceCheck.ToString('0.000000'))"
    }
}
"O5: assets=$($O5RecoverableAssets.ToString('0.000')); claims=$((-$O5UnflooredRecovery+$O5RecoverableAssets).ToString('0.000')); unfloored_recovery=$($O5UnflooredRecovery.ToString('0.000')); pv=$($O5PVRecovery.ToString('0.000')); unfloored_ps=$($O5UnflooredPerShare.ToString('0.00')); ps=$($O5PerShare.ToString('0.00'))"

[decimal]$ProbabilitySum = 0
[decimal]$WeightedValue = 0
foreach ($o in $Outcomes) { $ProbabilitySum += $o.Probability; $WeightedValue += $o.Probability * $Results[$o.Id].Base.PerShare }
$ProbabilitySum += [decimal]0.10
$WeightedValue += [decimal]0.10 * $O5PerShare
"probability_sum=$($ProbabilitySum.ToString('0.00')); probability_weighted_value=$($WeightedValue.ToString('0.00'))"
