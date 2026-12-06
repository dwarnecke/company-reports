# AMD outcome DCF / owner-cash-flow model
# Valuation date: 2026-11-24
# Units: USD millions except rates and per-share amounts

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- Inputs --------------------
[datetime]$ValuationDate = [datetime]'2026-11-24'
[decimal]$Treasury10Y = 0.0492d       # U.S. Treasury nominal par yield, 2026-11-23
[decimal]$EquityRiskPremium = 0.0441d # Damodaran TTM adjusted-payout implied ERP, 2026-11-01
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$Shares = 1661d              # Q3 2026 weighted-average diluted shares

# Latest balance-sheet capital structure (2026-09-26)
[decimal]$Debt = 7125d
[decimal]$Equity = 68389d
[decimal]$CashAndShortTermInvestments = 15776d
[decimal]$LongTermMarketableInvestments = 1300d
[decimal]$InvestedCapital = $Debt + $Equity - $CashAndShortTermInvestments - $LongTermMarketableInvestments
[decimal]$DebtShare = $Debt / $InvestedCapital

# Valuation-date excess assets. The October public-company investment merely moved
# cash to a long-term marketable investment and therefore has zero net effect here.
[decimal]$TaalasCashPaidJudgment = 1000d
[decimal]$MinimumOperatingCash = 3000d
[decimal]$ExcessAssets = $CashAndShortTermInvestments + $LongTermMarketableInvestments - $TaalasCashPaidJudgment - $MinimumOperatingCash

# Opening operating balance sheet. Acquisition values are the disclosed announced
# consideration; the final purchase-price allocations were unavailable at valuation date.
[decimal]$OpeningNetWorkingCapital = 9209d
[decimal]$OpeningOperatingInvestedCapital = $InvestedCapital + 8200d + 2900d
[decimal]$OpeningNonCurrentOperatingAssets = $OpeningOperatingInvestedCapital - $OpeningNetWorkingCapital
[decimal]$WeightedExistingCoupon = (625d*0.04319d + 1250d*0.046d + 750d*0.02375d + 1500d*0.05d + 500d*0.03924d + 1000d*0.0525d + 1000d*0.055d + 500d*0.04393d) / $Debt
[decimal]$InterestRateOnDebt = 0.0500d

# Historical normalized ROIC: TTM EBIT excluding the $360d export-control recovery,
# taxed at 13%, divided by average 2025-12-27 / 2026-09-26 operating invested capital.
[decimal]$PriorInvestedCapital = 3250d + 62999d - 10600d - 178d
[decimal]$NormalizedTtmEbit = 8050d - 360d
[decimal]$NormalizedTaxRate = 0.13d
[decimal]$HistoricalRoic = ($NormalizedTtmEbit * (1d - $NormalizedTaxRate)) / (($PriorInvestedCapital + $InvestedCapital) / 2d)

$Scenarios = @(
    [ordered]@{
        ID='O1'; Name='Platform standard'; Probability=0.25d; G=0.0400d; R=0.1800d; PreFade=3
        DC=@(79000d,105000d,130000d,151000d,169000d,183000d,194000d,203000d,211000d,219000d)
        CG=@(12000d,12400d,12900d,13400d,13900d,14400d,14900d,15400d,15900d,16400d)
        Embedded=@(5000d,5700d,6500d,7300d,8100d,8900d,9700d,10500d,11300d,12100d)
        Margin=@(0.230d,0.270d,0.300d,0.320d,0.335d,0.345d,0.350d,0.355d,0.360d,0.360d)
        Tax=@(0.130d,0.140d,0.150d,0.160d,0.170d,0.180d,0.180d,0.180d,0.180d,0.180d)
        DA=@(0.048d,0.045d,0.042d,0.038d,0.035d,0.033d,0.031d,0.030d,0.029d,0.028d)
        Capex=@(0.050d,0.048d,0.045d,0.040d,0.036d,0.033d,0.031d,0.030d,0.029d,0.028d)
        NWC=@(0.180d,0.170d,0.160d,0.150d,0.140d,0.130d,0.125d,0.120d,0.120d,0.120d)
        Other=@(0.055d,0.040d,0.030d,0.025d,0.025d,0.023d,0.022d,0.021d,0.020d,0.020d)
        SBC=@(0.035d,0.034d,0.033d,0.032d,0.031d,0.030d,0.029d,0.028d,0.027d,0.025d)
    },
    [ordered]@{
        ID='O2'; Name='Merchant challenger'; Probability=0.50d; G=0.0350d; R=0.1200d; PreFade=3
        DC=@(74000d,90000d,103000d,113000d,121000d,127000d,132000d,136000d,140000d,144000d)
        CG=@(12000d,12400d,12800d,13200d,13600d,14000d,14400d,14800d,15200d,15600d)
        Embedded=@(5000d,5500d,6000d,6500d,7000d,7500d,8000d,8500d,9000d,9500d)
        Margin=@(0.200d,0.230d,0.250d,0.260d,0.265d,0.270d,0.270d,0.270d,0.270d,0.270d)
        Tax=@(0.130d,0.140d,0.150d,0.160d,0.170d,0.180d,0.180d,0.180d,0.180d,0.180d)
        DA=@(0.048d,0.045d,0.042d,0.039d,0.036d,0.033d,0.031d,0.029d,0.028d,0.027d)
        Capex=@(0.045d,0.042d,0.038d,0.035d,0.032d,0.030d,0.028d,0.027d,0.027d,0.027d)
        NWC=@(0.190d,0.180d,0.170d,0.160d,0.155d,0.150d,0.150d,0.150d,0.150d,0.150d)
        Other=@(0.050d,0.040d,0.030d,0.025d,0.020d,0.018d,0.017d,0.016d,0.015d,0.015d)
        SBC=@(0.038d,0.037d,0.036d,0.035d,0.034d,0.033d,0.032d,0.031d,0.030d,0.030d)
    },
    [ordered]@{
        ID='O3'; Name='Capacity overreach'; Probability=0.15d; G=0.0300d; R=0.1100d; PreFade=3
        DC=@(52000d,43000d,42000d,46000d,50000d,54000d,57500d,60500d,63000d,65000d)
        CG=@(12000d,11500d,11800d,12200d,12600d,13000d,13400d,13800d,14200d,14600d)
        Embedded=@(5000d,4700d,4800d,5000d,5200d,5400d,5600d,5800d,6000d,6200d)
        Margin=@(0.120d,0.050d,0.070d,0.100d,0.130d,0.150d,0.160d,0.170d,0.180d,0.180d)
        Tax=@(0.130d,0.130d,0.130d,0.140d,0.150d,0.160d,0.170d,0.180d,0.180d,0.180d)
        DA=@(0.050d,0.050d,0.048d,0.045d,0.042d,0.038d,0.034d,0.031d,0.029d,0.027d)
        Capex=@(0.040d,0.025d,0.025d,0.028d,0.030d,0.030d,0.028d,0.027d,0.027d,0.027d)
        NWC=@(0.270d,0.250d,0.220d,0.200d,0.190d,0.180d,0.180d,0.180d,0.180d,0.180d)
        Other=@(0.050d,0.020d,0.015d,0.015d,0.012d,0.010d,0.010d,0.010d,0.010d,0.010d)
        SBC=@(0.045d,0.045d,0.043d,0.040d,0.038d,0.036d,0.034d,0.032d,0.031d,0.030d)
    },
    [ordered]@{
        ID='O4'; Name='Architecture erosion'; Probability=0.08d; G=0.0100d; R=$DiscountRate; PreFade=3
        DC=@(55000d,52000d,48000d,45000d,43000d,42000d,41500d,41200d,41000d,41000d)
        CG=@(12000d,11200d,10500d,10000d,9700d,9500d,9400d,9400d,9500d,9600d)
        Embedded=@(5000d,5200d,5400d,5600d,5800d,6000d,6200d,6400d,6600d,6800d)
        Margin=@(0.150d,0.100d,0.070d,0.050d,0.060d,0.070d,0.080d,0.090d,0.100d,0.100d)
        Tax=@(0.130d,0.130d,0.130d,0.130d,0.140d,0.150d,0.160d,0.170d,0.180d,0.180d)
        DA=@(0.050d,0.050d,0.048d,0.045d,0.040d,0.035d,0.030d,0.026d,0.023d,0.020d)
        Capex=@(0.035d,0.025d,0.022d,0.020d,0.020d,0.020d,0.020d,0.020d,0.020d,0.020d)
        NWC=@(0.240d,0.220d,0.200d,0.190d,0.180d,0.180d,0.180d,0.180d,0.180d,0.180d)
        Other=@(0.040d,0.020d,0.015d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d)
        SBC=@(0.045d,0.045d,0.043d,0.040d,0.038d,0.036d,0.034d,0.032d,0.031d,0.030d)
    }
)

# O5 common-equity recovery inputs
[decimal]$RecoveryCash = $CashAndShortTermInvestments - $TaalasCashPaidJudgment
[decimal]$RecoveryAR = 9209d * 0.60d
[decimal]$RecoveryInventory = 11463d * 0.35d
[decimal]$RecoveryPrepaids = 3023d * 0.20d
[decimal]$RecoveryPPE = 3929d * 0.30d
[decimal]$RecoveryOtherAssets = (94812d - 15776d - 9209d - 11463d - 3023d - 3929d + 11100d) * 0.05d
[decimal]$RecoveryRecognizedClaims = 14486d + 7125d + 1837d + 2726d
[decimal]$RecoveryTriggeredClaims = 10000d
[decimal]$RecoveryAdministration = 2000d

# -------------------- Calculation functions --------------------
function Get-RatioValue {
    param([object[]]$Values, [int]$Index, [bool]$HoldRatios, [int]$PreFade)
    if ($HoldRatios -and $Index -ge $PreFade) { return [decimal]$Values[$PreFade - 1] }
    return [decimal]$Values[$Index]
}

function Get-OutcomeValue {
    param(
        [System.Collections.IDictionary]$Scenario,
        [decimal]$Rate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldRatios = $false
    )

    [decimal]$previousNwc = $OpeningNetWorkingCapital
    [decimal]$nonCurrentOperatingAssets = $OpeningNonCurrentOperatingAssets
    [decimal]$openingDebt = $Debt
    [decimal]$discountFactor = 1d
    [decimal]$pvForecast = 0d
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [decimal]$dc = [decimal]$Scenario.DC[$i]
        [decimal]$cg = [decimal]$Scenario.CG[$i]
        [decimal]$embedded = [decimal]$Scenario.Embedded[$i]
        [decimal]$revenue = $dc + $cg + $embedded
        [decimal]$margin = Get-RatioValue $Scenario.Margin $i $HoldRatios ([int]$Scenario.PreFade)
        [decimal]$taxRate = [decimal]$Scenario.Tax[$i]
        [decimal]$daRatio = Get-RatioValue $Scenario.DA $i $HoldRatios ([int]$Scenario.PreFade)
        [decimal]$capexRatio = Get-RatioValue $Scenario.Capex $i $HoldRatios ([int]$Scenario.PreFade)
        [decimal]$nwcRatio = Get-RatioValue $Scenario.NWC $i $HoldRatios ([int]$Scenario.PreFade)
        [decimal]$otherRatio = [decimal]$Scenario.Other[$i]
        [decimal]$sbcRatio = [decimal]$Scenario.SBC[$i]

        [decimal]$ebit = $revenue * $margin
        [decimal]$interest = $openingDebt * $InterestRateOnDebt
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0d) { $pretax * $taxRate } else { 0d }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$nopat = $ebit * (1d - $taxRate)
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$endingNwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $endingNwc - $previousNwc
        [decimal]$otherReinvestment = $revenue * $otherRatio
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($NoNewBorrowing) { 0d } else { $DebtShare * $netInvestment }
        [decimal]$endingDebt = $openingDebt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        # Operating balance sheet: current operating liabilities are presented at
        # 30% of revenue; current operating assets are liabilities plus NWC.
        [decimal]$currentOperatingLiabilities = $revenue * 0.30d
        [decimal]$currentOperatingAssets = $currentOperatingLiabilities + $endingNwc
        $nonCurrentOperatingAssets = $nonCurrentOperatingAssets + $capex + $otherReinvestment - $da
        [decimal]$operatingAssets = $currentOperatingAssets + $nonCurrentOperatingAssets
        [decimal]$ownersCapital = $operatingAssets - $currentOperatingLiabilities - $endingDebt
        [decimal]$balanceCheck = $operatingAssets - ($currentOperatingLiabilities + $endingDebt + $ownersCapital)

        $discountFactor = $discountFactor / (1d + $Rate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvForecast += $pv

        $rows += [pscustomobject]@{
            Period=$period; EndDate=$ValuationDate.AddYears($period).ToString('yyyy-MM-dd')
            DC=$dc; CG=$cg; Embedded=$embedded; Revenue=$revenue; Margin=$margin
            EBIT=$ebit; Interest=$interest; Tax=$tax; NetIncome=$netIncome; NOPAT=$nopat; SBC=$sbc
            DA=$da; Capex=$capex; NWC=$endingNwc; WCInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactor; PV=$pv
            CurrentOperatingAssets=$currentOperatingAssets
            CurrentOperatingLiabilities=$currentOperatingLiabilities
            NonCurrentOperatingAssets=$nonCurrentOperatingAssets
            OperatingAssets=$operatingAssets; Debt=$endingDebt; OwnersCapital=$ownersCapital
            BalanceCheck=$balanceCheck
        }
        $previousNwc = $endingNwc
        $openingDebt = $endingDebt
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = [decimal]$last.Revenue * (1d + [decimal]$Scenario.G)
    [decimal]$period11Ebit = $period11Revenue * [decimal]$last.Margin
    [decimal]$period11TaxRate = [decimal]$Scenario.Tax[9]
    [decimal]$period11Nopat = $period11Ebit * (1d - $period11TaxRate)
    [decimal]$period11Interest = [decimal]$last.Debt * $InterestRateOnDebt
    [decimal]$period11Pretax = $period11Ebit - $period11Interest
    [decimal]$period11Tax = if ($period11Pretax -gt 0d) { $period11Pretax * $period11TaxRate } else { 0d }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax
    [decimal]$period11NetInvestment = ([decimal]$Scenario.G / [decimal]$Scenario.R) * $period11Nopat
    [decimal]$period11NetBorrowing = if ($NoNewBorrowing) { 0d } else { $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - [decimal]$Scenario.G)
    [decimal]$pvTerminal = $terminalValue * [decimal]$last.DiscountFactor
    [decimal]$equityValue = $pvForecast + $pvTerminal + $ExcessAssets
    [decimal]$perShare = $equityValue / $Shares

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; PVForecast=$pvForecast
        Period11Revenue=$period11Revenue; Period11EBIT=$period11Ebit
        Period11NOPAT=$period11Nopat; Period11NetIncome=$period11NetIncome
        Period11NetInvestment=$period11NetInvestment; Period11NetBorrowing=$period11NetBorrowing
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue
        PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare
    }
}

function F2([decimal]$Value) { return $Value.ToString('0.00') }
function F3([decimal]$Value) { return $Value.ToString('0.000') }
function P2([decimal]$Value) { return ($Value * 100d).ToString('0.00') + '%' }

# -------------------- Known-calculation check --------------------
[decimal]$checkFactor = 1d
$checkFactor = $checkFactor / 1.10d
$checkFactor = $checkFactor / 1.10d
[decimal]$knownFactor = 0.8264462809917355371900826446d
[decimal]$checkDifference = $checkFactor - $knownFactor
if ($checkDifference -lt 0d) { $checkDifference = -$checkDifference }
if ($checkDifference -gt 0.000000000000000000000000001d) {
    throw 'Repeated-multiplication discount-factor check failed.'
}
Write-Output ('CHECK|10% two-period discount factor|' + $checkFactor.ToString('0.0000000000000000000000000000') + '|PASS')
Write-Output ('CONSTANTS|r=' + (P2 $DiscountRate) + '|Treasury=' + (P2 $Treasury10Y) + '|ERP=' + (P2 $EquityRiskPremium) + '|shares=' + (F2 $Shares) + '|excessAssets=' + (F2 $ExcessAssets) + '|investedCapital=' + (F2 $InvestedCapital) + '|L=' + (P2 $DebtShare) + '|weightedCoupon=' + (P2 $WeightedExistingCoupon) + '|interestAssumption=' + (P2 $InterestRateOnDebt) + '|historicalROIC=' + (P2 $HistoricalRoic))

$BaseResults = @{}
$SensitivityResults = @{}
[decimal]$weightedValue = 0d

foreach ($scenario in $Scenarios) {
    $base = Get-OutcomeValue $scenario $DiscountRate $false $false
    $BaseResults[$scenario.ID] = $base
    $minus = Get-OutcomeValue $scenario ($DiscountRate - 0.0100d) $false $false
    $plus = Get-OutcomeValue $scenario ($DiscountRate + 0.0100d) $false $false
    $noBorrow = Get-OutcomeValue $scenario $DiscountRate $true $false
    $held = Get-OutcomeValue $scenario $DiscountRate $false $true
    $SensitivityResults[$scenario.ID] = [pscustomobject]@{Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; Held=$held}
    $weightedValue += [decimal]$scenario.Probability * [decimal]$base.PerShare

    Write-Output ('OUTCOME|' + $scenario.ID + '|' + $scenario.Name + '|prob=' + (P2 ([decimal]$scenario.Probability)) + '|g=' + (P2 ([decimal]$scenario.G)) + '|R=' + (P2 ([decimal]$scenario.R)))
    Write-Output 'P|End|DC|ClientGaming|Embedded|Revenue|OpMargin|EBIT|Interest|Tax|NetIncome|SBCmemo|D&A|Capex|NWC|WCinvest|OtherReinvest|NetBorrow|OwnerCF|DF|PV'
    foreach ($row in $base.Rows) {
        Write-Output ((@(
            $row.Period,$row.EndDate,(F2 $row.DC),(F2 $row.CG),(F2 $row.Embedded),(F2 $row.Revenue),(P2 $row.Margin),
            (F2 $row.EBIT),(F2 $row.Interest),(F2 $row.Tax),(F2 $row.NetIncome),(F2 $row.SBC),(F2 $row.DA),
            (F2 $row.Capex),(F2 $row.NWC),(F2 $row.WCInvestment),(F2 $row.OtherReinvestment),(F2 $row.NetBorrowing),
            (F2 $row.OwnerCashFlow),(F3 $row.DiscountFactor),(F2 $row.PV)
        ) -join '|'))
    }
    Write-Output 'BS-P|CurrentOpAssets|CurrentOpLiabilities|NoncurrentOpAssets|TotalOpAssets|Debt|OwnersCapital|BalanceCheck'
    foreach ($row in $base.Rows) {
        Write-Output ((@($row.Period,(F2 $row.CurrentOperatingAssets),(F2 $row.CurrentOperatingLiabilities),
            (F2 $row.NonCurrentOperatingAssets),(F2 $row.OperatingAssets),(F2 $row.Debt),
            (F2 $row.OwnersCapital),(F2 $row.BalanceCheck)) -join '|'))
    }
    Write-Output ('TERMINAL|' + $scenario.ID + '|P11Revenue=' + (F2 $base.Period11Revenue) + '|P11EBIT=' + (F2 $base.Period11EBIT) + '|P11NOPAT=' + (F2 $base.Period11NOPAT) + '|P11NetIncome=' + (F2 $base.Period11NetIncome) + '|P11NetInvestment=' + (F2 $base.Period11NetInvestment) + '|P11Borrow=' + (F2 $base.Period11NetBorrowing) + '|P11OwnerCF=' + (F2 $base.Period11OwnerCashFlow) + '|TV=' + (F2 $base.TerminalValue) + '|PV10=' + (F2 $base.PVForecast) + '|PVTV=' + (F2 $base.PVTerminal) + '|Excess=' + (F2 $ExcessAssets) + '|Equity=' + (F2 $base.EquityValue) + '|PerShare=' + (F2 $base.PerShare))
    Write-Output ('SENS|' + $scenario.ID + '|minus100bp=' + (F2 $minus.PerShare) + '|plus100bp=' + (F2 $plus.PerShare) + '|noBorrow=' + (F2 $noBorrow.PerShare) + '|heldRatios=' + (F2 $held.PerShare))
}

[decimal]$recoverableAssets = $RecoveryCash + $RecoveryAR + $RecoveryInventory + $RecoveryPrepaids + $RecoveryPPE + $RecoveryOtherAssets
[decimal]$recoveryClaims = $RecoveryRecognizedClaims + $RecoveryTriggeredClaims + $RecoveryAdministration
[decimal]$unflooredRecovery = $recoverableAssets - $recoveryClaims
[decimal]$unflooredRecoveryPerShare = $unflooredRecovery / $Shares
[decimal]$recoveryPerShare = if ($unflooredRecoveryPerShare -gt 0d) { $unflooredRecoveryPerShare } else { 0d }
$weightedValue += 0.02d * $recoveryPerShare
Write-Output ('RECOVERY|O5|cash=' + (F2 $RecoveryCash) + '|AR=' + (F2 $RecoveryAR) + '|inventory=' + (F2 $RecoveryInventory) + '|prepaids=' + (F2 $RecoveryPrepaids) + '|PPE=' + (F2 $RecoveryPPE) + '|otherAssets=' + (F2 $RecoveryOtherAssets) + '|recoverable=' + (F2 $recoverableAssets) + '|recognizedClaims=' + (F2 $RecoveryRecognizedClaims) + '|triggeredClaims=' + (F2 $RecoveryTriggeredClaims) + '|admin=' + (F2 $RecoveryAdministration) + '|unfloored=' + (F2 $unflooredRecovery) + '|unflooredPerShare=' + (F2 $unflooredRecoveryPerShare) + '|flooredPerShare=' + (F2 $recoveryPerShare))
Write-Output ('WEIGHTED|perShare=' + (F2 $weightedValue))

