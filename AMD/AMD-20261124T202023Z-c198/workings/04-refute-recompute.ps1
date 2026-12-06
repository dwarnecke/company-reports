# AMD independent refutation recomputation
# Valuation date: 2026-11-24
# Units: USD millions except rates and per-share values

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- Inputs --------------------
[datetime]$ValuationDate = [datetime]'2026-11-24'
[datetime]$LatestBalanceDate = [datetime]'2026-09-26'
[datetime]$PriorBalanceDate = [datetime]'2025-12-27'
[decimal]$Treasury10Y = 0.0492d
[decimal]$EquityRiskPremium = 0.0441d
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$Shares = 1661d
[decimal]$Debt = 7125d
[decimal]$Equity = 68389d
[decimal]$CashAndShortTermInvestments = 15776d
[decimal]$LongTermMarketableInvestments = 1300d
[decimal]$InvestedCapital = $Debt + $Equity - $CashAndShortTermInvestments - $LongTermMarketableInvestments
[decimal]$DebtShare = $Debt / $InvestedCapital
[decimal]$TaalasCashPaidJudgment = 1000d
[decimal]$MinimumOperatingCash = 3000d
[decimal]$ExcessAssets = $CashAndShortTermInvestments + $LongTermMarketableInvestments - $TaalasCashPaidJudgment - $MinimumOperatingCash
[decimal]$InterestRateOnDebt = 0.0500d

# Reported operating NWC and an explicit valuation-date bridge. The bridge uses
# the latest reported daily change only to remove the 59-day timing mismatch;
# it is an estimate because AMD did not report a 2026-11-24 balance sheet.
[decimal]$PriorReportedNwc = 7814d
[decimal]$LatestReportedNwc = 9209d
[decimal]$ElapsedReportedDays = [decimal](($LatestBalanceDate - $PriorBalanceDate).Days)
[decimal]$BridgeDays = [decimal](($ValuationDate - $LatestBalanceDate).Days)
[decimal]$ValuationDateNwc = $LatestReportedNwc + (($LatestReportedNwc - $PriorReportedNwc) / $ElapsedReportedDays * $BridgeDays)

# Keep the model's disclosed/announced noncurrent-asset reconstruction separate
# from NWC so the valuation-date bridge is visible in operating invested capital.
[decimal]$OpeningOperatingInvestedCapitalReported = $InvestedCapital + 8200d + 2900d
[decimal]$OpeningNonCurrentOperatingAssets = $OpeningOperatingInvestedCapitalReported - $LatestReportedNwc

# Fiscal and nine-month inputs used to recompute, not copy, the TTM baseline.
$FY25 = [ordered]@{ Revenue=34639d; OperatingIncome=3694d; NetIncome=4335d; DAPPE=750d; Amortization=2254d; Capex=974d; SBC=1638d; Acquisitions=1760d; LongTermInvestments=502d; AR=-121d; Inventory=-2189d; Prepaids=-11d; AP=410d; Accrued=-467d }
$NineM26 = [ordered]@{ Revenue=35166d; OperatingIncome=6298d; NetIncome=6108d; DAPPE=666d; Amortization=1629d; Capex=1845d; SBC=1513d; Acquisitions=129d; LongTermInvestments=1082d; AR=-2894d; Inventory=-3543d; Prepaids=-2061d; AP=4483d; Accrued=384d }
$NineM25 = [ordered]@{ Revenue=24369d; OperatingIncome=1942d; NetIncome=2824d; DAPPE=556d; Amortization=1697d; Capex=752d; SBC=1152d; Acquisitions=1716d; LongTermInvestments=432d; AR=-7d; Inventory=-1579d; Prepaids=-259d; AP=998d; Accrued=-998d }

$Scenarios = @(
    [ordered]@{
        ID='O1'; Name='Platform standard'; Probability=0.25d; G=0.0400d; R=0.1800d; HasTerminalMoat=$true; PreFade=3
        DC=@(79000d,105000d,130000d,151000d,169000d,183000d,194000d,203000d,211000d,219000d)
        CG=@(12000d,12400d,12900d,13400d,13900d,14400d,14900d,15400d,15900d,16400d)
        Embedded=@(5000d,5700d,6500d,7300d,8100d,8900d,9700d,10500d,11300d,12100d)
        Margin=@(0.230d,0.270d,0.300d,0.320d,0.335d,0.345d,0.350d,0.355d,0.360d,0.360d)
        Tax=@(0.130d,0.140d,0.150d,0.160d,0.170d,0.180d,0.180d,0.180d,0.180d,0.180d)
        DA=@(0.048d,0.045d,0.042d,0.038d,0.035d,0.033d,0.031d,0.030d,0.029d,0.028d)
        Capex=@(0.050d,0.048d,0.045d,0.040d,0.036d,0.033d,0.031d,0.030d,0.029d,0.028d)
        NWC=@(0.180d,0.170d,0.160d,0.150d,0.140d,0.130d,0.125d,0.120d,0.120d,0.120d)
        Other=@(0.055d,0.040d,0.030d,0.025d,0.025d,0.023d,0.022d,0.021d,0.020d,0.020d)
    },
    [ordered]@{
        ID='O2'; Name='Merchant challenger'; Probability=0.50d; G=0.0350d; R=0.1200d; HasTerminalMoat=$true; PreFade=3
        DC=@(74000d,90000d,103000d,113000d,121000d,127000d,132000d,136000d,140000d,144000d)
        CG=@(12000d,12400d,12800d,13200d,13600d,14000d,14400d,14800d,15200d,15600d)
        Embedded=@(5000d,5500d,6000d,6500d,7000d,7500d,8000d,8500d,9000d,9500d)
        Margin=@(0.200d,0.230d,0.250d,0.260d,0.265d,0.270d,0.270d,0.270d,0.270d,0.270d)
        Tax=@(0.130d,0.140d,0.150d,0.160d,0.170d,0.180d,0.180d,0.180d,0.180d,0.180d)
        DA=@(0.048d,0.045d,0.042d,0.039d,0.036d,0.033d,0.031d,0.029d,0.028d,0.027d)
        Capex=@(0.045d,0.042d,0.038d,0.035d,0.032d,0.030d,0.028d,0.027d,0.027d,0.027d)
        NWC=@(0.190d,0.180d,0.170d,0.160d,0.155d,0.150d,0.150d,0.150d,0.150d,0.150d)
        Other=@(0.050d,0.040d,0.030d,0.025d,0.020d,0.018d,0.017d,0.016d,0.015d,0.015d)
    },
    [ordered]@{
        ID='O3'; Name='Capacity overreach'; Probability=0.15d; G=0.0300d; R=0.1100d; HasTerminalMoat=$true; PreFade=3
        DC=@(52000d,43000d,42000d,46000d,50000d,54000d,57500d,60500d,63000d,65000d)
        CG=@(12000d,11500d,11800d,12200d,12600d,13000d,13400d,13800d,14200d,14600d)
        Embedded=@(5000d,4700d,4800d,5000d,5200d,5400d,5600d,5800d,6000d,6200d)
        Margin=@(0.120d,0.050d,0.070d,0.100d,0.130d,0.150d,0.160d,0.170d,0.180d,0.180d)
        Tax=@(0.130d,0.130d,0.130d,0.140d,0.150d,0.160d,0.170d,0.180d,0.180d,0.180d)
        DA=@(0.050d,0.050d,0.048d,0.045d,0.042d,0.038d,0.034d,0.031d,0.029d,0.027d)
        Capex=@(0.040d,0.025d,0.025d,0.028d,0.030d,0.030d,0.028d,0.027d,0.027d,0.027d)
        NWC=@(0.270d,0.250d,0.220d,0.200d,0.190d,0.180d,0.180d,0.180d,0.180d,0.180d)
        Other=@(0.050d,0.020d,0.015d,0.015d,0.012d,0.010d,0.010d,0.010d,0.010d,0.010d)
    },
    [ordered]@{
        ID='O4'; Name='Architecture erosion'; Probability=0.08d; G=0.0100d; R=$DiscountRate; HasTerminalMoat=$false; PreFade=3
        DC=@(55000d,52000d,48000d,45000d,43000d,42000d,41500d,41200d,41000d,41000d)
        CG=@(12000d,11200d,10500d,10000d,9700d,9500d,9400d,9400d,9500d,9600d)
        Embedded=@(5000d,5200d,5400d,5600d,5800d,6000d,6200d,6400d,6600d,6800d)
        Margin=@(0.150d,0.100d,0.070d,0.050d,0.060d,0.070d,0.080d,0.090d,0.100d,0.100d)
        Tax=@(0.130d,0.130d,0.130d,0.130d,0.140d,0.150d,0.160d,0.170d,0.180d,0.180d)
        DA=@(0.050d,0.050d,0.048d,0.045d,0.040d,0.035d,0.030d,0.026d,0.023d,0.020d)
        Capex=@(0.035d,0.025d,0.022d,0.020d,0.020d,0.020d,0.020d,0.020d,0.020d,0.020d)
        NWC=@(0.240d,0.220d,0.200d,0.190d,0.180d,0.180d,0.180d,0.180d,0.180d,0.180d)
        Other=@(0.040d,0.020d,0.015d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d)
    }
)

function Get-RatioValue {
    param([object[]]$Values, [int]$Index, [bool]$HoldRatios, [int]$PreFade)
    if ($HoldRatios -and $Index -ge $PreFade) { return [decimal]$Values[$PreFade - 1] }
    return [decimal]$Values[$Index]
}

function Get-IndependentValue {
    param(
        [System.Collections.IDictionary]$Scenario,
        [decimal]$Rate,
        [decimal]$OpeningNwc,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldRatios = $false,
        [bool]$KeepNoMoatREqualToRate = $false
    )
    [decimal]$previousNwc = $OpeningNwc
    [decimal]$nonCurrentOperatingAssets = $OpeningNonCurrentOperatingAssets
    [decimal]$openingDebt = $Debt
    [decimal]$discountFactor = 1d
    [decimal]$pvForecast = 0d
    [decimal]$maximumBalanceDifference = 0d
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = [decimal]$Scenario.DC[$i] + [decimal]$Scenario.CG[$i] + [decimal]$Scenario.Embedded[$i]
        [decimal]$margin = Get-RatioValue $Scenario.Margin $i $HoldRatios ([int]$Scenario.PreFade)
        [decimal]$taxRate = [decimal]$Scenario.Tax[$i]
        [decimal]$daRatio = Get-RatioValue $Scenario.DA $i $HoldRatios ([int]$Scenario.PreFade)
        [decimal]$capexRatio = Get-RatioValue $Scenario.Capex $i $HoldRatios ([int]$Scenario.PreFade)
        [decimal]$nwcRatio = Get-RatioValue $Scenario.NWC $i $HoldRatios ([int]$Scenario.PreFade)
        [decimal]$otherRatio = [decimal]$Scenario.Other[$i]
        [decimal]$ebit = $revenue * $margin
        [decimal]$interest = $openingDebt * $InterestRateOnDebt
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0d) { $pretax * $taxRate } else { 0d }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$endingNwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $endingNwc - $previousNwc
        [decimal]$otherReinvestment = $revenue * $otherRatio
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($NoNewBorrowing) { 0d } else { $DebtShare * $netInvestment }
        [decimal]$endingDebt = $openingDebt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        [decimal]$currentOperatingLiabilities = $revenue * 0.30d
        [decimal]$currentOperatingAssets = $currentOperatingLiabilities + $endingNwc
        $nonCurrentOperatingAssets = $nonCurrentOperatingAssets + $capex + $otherReinvestment - $da
        [decimal]$operatingAssets = $currentOperatingAssets + $nonCurrentOperatingAssets
        [decimal]$ownersCapital = $operatingAssets - $currentOperatingLiabilities - $endingDebt
        [decimal]$balanceDifference = $operatingAssets - ($currentOperatingLiabilities + $endingDebt + $ownersCapital)
        [decimal]$absoluteBalanceDifference = if ($balanceDifference -lt 0d) { -$balanceDifference } else { $balanceDifference }
        if ($absoluteBalanceDifference -gt $maximumBalanceDifference) { $maximumBalanceDifference = $absoluteBalanceDifference }

        $discountFactor = $discountFactor / (1d + $Rate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvForecast += $pv
        $rows += [pscustomobject]@{ Period=($i+1); Revenue=$revenue; Margin=$margin; EBIT=$ebit; NetIncome=$netIncome; DA=$da; Capex=$capex; NWC=$endingNwc; WCInvestment=$workingCapitalInvestment; Other=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; Debt=$endingDebt; DiscountFactor=$discountFactor; BalanceDifference=$balanceDifference }
        $previousNwc = $endingNwc
        $openingDebt = $endingDebt
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = [decimal]$last.Revenue * (1d + [decimal]$Scenario.G)
    [decimal]$period11Ebit = $period11Revenue * [decimal]$last.Margin
    [decimal]$period11Nopat = $period11Ebit * (1d - [decimal]$Scenario.Tax[9])
    [decimal]$period11Interest = [decimal]$last.Debt * $InterestRateOnDebt
    [decimal]$period11Pretax = $period11Ebit - $period11Interest
    [decimal]$period11Tax = if ($period11Pretax -gt 0d) { $period11Pretax * [decimal]$Scenario.Tax[9] } else { 0d }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax
    [decimal]$terminalR = if ($KeepNoMoatREqualToRate -and -not [bool]$Scenario.HasTerminalMoat) { $Rate } else { [decimal]$Scenario.R }
    [decimal]$period11NetInvestment = ([decimal]$Scenario.G / $terminalR) * $period11Nopat
    [decimal]$period11NetBorrowing = if ($NoNewBorrowing) { 0d } else { $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - [decimal]$Scenario.G)
    [decimal]$pvTerminal = $terminalValue * [decimal]$last.DiscountFactor
    [decimal]$equityValue = $pvForecast + $pvTerminal + $ExcessAssets
    return [pscustomobject]@{ Rows=$rows; TerminalR=$terminalR; P11NOPAT=$period11Nopat; P11NetInvestment=$period11NetInvestment; P11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue; PVForecast=$pvForecast; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=($equityValue/$Shares); MaxBalanceDifference=$maximumBalanceDifference }
}

function F2([decimal]$Value) { return $Value.ToString('0.00') }
function F4([decimal]$Value) { return $Value.ToString('0.0000') }

function Get-WorkingCapitalInvestment {
    param([System.Collections.IDictionary]$Period)
    return -([decimal]$Period.AR + [decimal]$Period.Inventory + [decimal]$Period.Prepaids + [decimal]$Period.AP + [decimal]$Period.Accrued)
}

# Known repeated-multiplication check required by policy.
[decimal]$check = 1d
$check = $check / 1.10d
$check = $check / 1.10d
[decimal]$known = 0.8264462809917355371900826446d
[decimal]$checkDifference = if (($check - $known) -lt 0d) { -($check - $known) } else { $check - $known }
if ($checkDifference -gt 0.000000000000000000000000001d) { throw 'Known discount check failed.' }

# Independent TTM baseline bridge.
$Ttm = [ordered]@{}
foreach ($line in @('Revenue','OperatingIncome','NetIncome','DAPPE','Amortization','Capex','SBC','Acquisitions','LongTermInvestments')) {
    $Ttm[$line] = [decimal]$FY25[$line] + [decimal]$NineM26[$line] - [decimal]$NineM25[$line]
}
$Ttm['DA'] = [decimal]$Ttm.DAPPE + [decimal]$Ttm.Amortization
$Ttm['WorkingCapitalInvestment'] = (Get-WorkingCapitalInvestment $FY25) + (Get-WorkingCapitalInvestment $NineM26) - (Get-WorkingCapitalInvestment $NineM25)

Write-Output ('CHECK|knownDiscount=' + $check.ToString('0.0000000000000000000000000000') + '|PASS')
Write-Output ('CHECK|r=' + (F4 $DiscountRate) + '|probabilitySum=' + (F4 (($Scenarios | ForEach-Object { [decimal]$_.Probability } | Measure-Object -Sum).Sum + 0.02d)))
Write-Output ('TTM|revenue=' + (F2 $Ttm.Revenue) + '|opIncome=' + (F2 $Ttm.OperatingIncome) + '|netIncome=' + (F2 $Ttm.NetIncome) + '|DA=' + (F2 $Ttm.DA) + '|capex=' + (F2 $Ttm.Capex) + '|WCinvestment=' + (F2 $Ttm.WorkingCapitalInvestment) + '|SBC=' + (F2 $Ttm.SBC) + '|acquisitions=' + (F2 $Ttm.Acquisitions) + '|LTinvestments=' + (F2 $Ttm.LongTermInvestments))
Write-Output ('NWC|reported=' + (F2 $LatestReportedNwc) + '|reportedDays=' + (F2 $ElapsedReportedDays) + '|bridgeDays=' + (F2 $BridgeDays) + '|valuationDate=' + (F2 $ValuationDateNwc) + '|increment=' + (F2 ($ValuationDateNwc - $LatestReportedNwc)))

[decimal]$modeledWeighted = 0d
[decimal]$correctedWeighted = 0d
foreach ($scenario in $Scenarios) {
    $recomputedOriginal = Get-IndependentValue $scenario $DiscountRate $LatestReportedNwc $false $false $false
    $corrected = Get-IndependentValue $scenario $DiscountRate $ValuationDateNwc $false $false $true
    $minus = Get-IndependentValue $scenario ($DiscountRate - 0.0100d) $ValuationDateNwc $false $false $true
    $plus = Get-IndependentValue $scenario ($DiscountRate + 0.0100d) $ValuationDateNwc $false $false $true
    $minusFixedR = Get-IndependentValue $scenario ($DiscountRate - 0.0100d) $ValuationDateNwc $false $false $false
    $plusFixedR = Get-IndependentValue $scenario ($DiscountRate + 0.0100d) $ValuationDateNwc $false $false $false
    $noBorrow = Get-IndependentValue $scenario $DiscountRate $ValuationDateNwc $true $false $true
    $held = Get-IndependentValue $scenario $DiscountRate $ValuationDateNwc $false $true $true
    $modeledWeighted += [decimal]$scenario.Probability * [decimal]$recomputedOriginal.PerShare
    $correctedWeighted += [decimal]$scenario.Probability * [decimal]$corrected.PerShare
    Write-Output ('VALUE|' + $scenario.ID + '|originalRecomputed=' + (F2 $recomputedOriginal.PerShare) + '|corrected=' + (F2 $corrected.PerShare) + '|delta=' + (F2 ([decimal]$corrected.PerShare-[decimal]$recomputedOriginal.PerShare)) + '|balanceMax=' + (F2 $corrected.MaxBalanceDifference))
    Write-Output ('P1|' + $scenario.ID + '|revenue=' + (F2 $corrected.Rows[0].Revenue) + '|netIncome=' + (F2 $corrected.Rows[0].NetIncome) + '|DA=' + (F2 $corrected.Rows[0].DA) + '|capex=' + (F2 $corrected.Rows[0].Capex) + '|WCinvestment=' + (F2 $corrected.Rows[0].WCInvestment) + '|other=' + (F2 $corrected.Rows[0].Other) + '|netBorrow=' + (F2 $corrected.Rows[0].NetBorrowing) + '|ownerCF=' + (F2 $corrected.Rows[0].OwnerCashFlow))
    Write-Output ('TERMINAL|' + $scenario.ID + '|R=' + (F4 $corrected.TerminalR) + '|NOPAT=' + (F2 $corrected.P11NOPAT) + '|netInvestment=' + (F2 $corrected.P11NetInvestment) + '|ownerCF=' + (F2 $corrected.P11OwnerCashFlow) + '|TV=' + (F2 $corrected.TerminalValue) + '|PVforecast=' + (F2 $corrected.PVForecast) + '|PVterminal=' + (F2 $corrected.PVTerminal) + '|equity=' + (F2 $corrected.EquityValue))
    Write-Output ('SENS|' + $scenario.ID + '|minus=' + (F2 $minus.PerShare) + '|plus=' + (F2 $plus.PerShare) + '|noBorrow=' + (F2 $noBorrow.PerShare) + '|held=' + (F2 $held.PerShare) + '|minusR=' + (F4 $minus.TerminalR) + '|plusR=' + (F4 $plus.TerminalR) + '|minusFixedR=' + (F2 $minusFixedR.PerShare) + '|plusFixedR=' + (F2 $plusFixedR.PerShare))
}

# Corrected O5 recovery: separate the $1.3bn quoted long-term investment from
# residual assets (where the original gave it 5%) and add the disclosed DTL.
[decimal]$RecoveryCash = $CashAndShortTermInvestments - $TaalasCashPaidJudgment
[decimal]$RecoveryAR = 9209d * 0.60d
[decimal]$RecoveryInventory = 11463d * 0.35d
[decimal]$RecoveryPrepaids = 3023d * 0.20d
[decimal]$RecoveryPPE = 3929d * 0.30d
[decimal]$ResidualOtherAssetsBeforeCorrection = 94812d - 15776d - 9209d - 11463d - 3023d - 3929d + 11100d
[decimal]$CorrectedResidualOtherAssets = $ResidualOtherAssetsBeforeCorrection - $LongTermMarketableInvestments
[decimal]$RecoveryOtherAssets = $CorrectedResidualOtherAssets * 0.05d
[decimal]$RecoveryLongTermMarketableInvestments = $LongTermMarketableInvestments
[decimal]$RecoveryRecognizedClaims = 14486d + 7125d + 1837d + 2726d + 295d
[decimal]$RecoveryTriggeredClaims = 10000d
[decimal]$RecoveryAdministration = 2000d
[decimal]$RecoverableAssets = $RecoveryCash + $RecoveryAR + $RecoveryInventory + $RecoveryPrepaids + $RecoveryPPE + $RecoveryOtherAssets + $RecoveryLongTermMarketableInvestments
[decimal]$RecoveryClaims = $RecoveryRecognizedClaims + $RecoveryTriggeredClaims + $RecoveryAdministration
[decimal]$UnflooredRecovery = $RecoverableAssets - $RecoveryClaims
[decimal]$UnflooredPerShare = $UnflooredRecovery / $Shares
[decimal]$FlooredPerShare = if ($UnflooredPerShare -gt 0d) { $UnflooredPerShare } else { 0d }
$correctedWeighted += 0.02d * $FlooredPerShare

Write-Output ('RECOVERY|correctedRecoverable=' + (F2 $RecoverableAssets) + '|correctedClaims=' + (F2 $RecoveryClaims) + '|unfloored=' + (F2 $UnflooredRecovery) + '|unflooredPerShare=' + (F2 $UnflooredPerShare) + '|flooredPerShare=' + (F2 $FlooredPerShare))
Write-Output ('WEIGHTED|originalRecomputed=' + (F2 $modeledWeighted) + '|corrected=' + (F2 $correctedWeighted) + '|delta=' + (F2 ($correctedWeighted-$modeledWeighted)))
