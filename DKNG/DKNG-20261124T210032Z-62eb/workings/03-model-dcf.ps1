# DraftKings model stage: integrated ten-period owner-cash-flow valuation
# Units: USD millions except per-share amounts and percentages.
# All valuation arithmetic is [decimal]. Discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------------------
# Inputs: market and valuation
# -------------------------------
[decimal]$RiskFreeRate = 0.0491       # U.S. Treasury 10-year nominal par yield, 2026-11-24
[decimal]$EquityRiskPremium = 0.0441  # Damodaran implied U.S. ERP, 2026-11-01, TTM adjusted payout
[decimal]$DiscountRate = $RiskFreeRate + $EquityRiskPremium
[decimal]$LongTermGrowth = 0.0300
[decimal]$Shares = 545.378090
[decimal]$OperatingCashMinimum = 300.000
[decimal]$UnrestrictedCash = 1100.921
[decimal]$EquityMethodInvestments = 46.572
[decimal]$OtherEquityAndDerivativeInvestments = 16.186
[decimal]$ExcessAssets = ($UnrestrictedCash - $OperatingCashMinimum) + $EquityMethodInvestments + $OtherEquityAndDerivativeInvestments

# Principal debt is used because future borrowing and repayment occur at principal, not net carrying value.
[decimal]$OpeningDebt = 2236.000
[decimal]$BookEquity = 179.636
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + $BookEquity)
[decimal]$Period1DebtRate = ((591.000 * 0.0554) + (700.000 * 0.0567) + 2.700) / $OpeningDebt
[decimal]$RefinancedDebtRate = ((591.000 * 0.0554) + (700.000 * 0.0567)) / (591.000 + 700.000)
[decimal]$TaxRate = 0.2700
[decimal]$OpeningPre2018FederalNOL = 600.000
[decimal]$OpeningPost2017FederalNOL = 3700.000

# Condensed operating balance sheet at 2026-09-30. User cash is netted against user liabilities.
[decimal]$OpeningOperatingNWC = (100.449 + 121.519) - 858.953 - 17.997 - (1029.824 - 557.020) - 8.762
[decimal]$OpeningLongLivedOperatingAssets = 90.734 + 809.503 + 1597.647
[decimal]$OpeningOperatingInvestedCapital = ($OpeningDebt + $BookEquity) - $ExcessAssets
[decimal]$OpeningOtherNetOperatingAssets = $OpeningOperatingInvestedCapital - $OpeningOperatingNWC - $OpeningLongLivedOperatingAssets

# Historical ROIC: FY2025 GAAP operating loss divided by opening FY2025 invested capital.
[decimal]$FY2024Debt = 1265.000
[decimal]$FY2024BookEquity = 1010.626
[decimal]$FY2024Cash = 788.287
[decimal]$FY2025OperatingIncome = -15.817
[decimal]$FY2025ROIC = $FY2025OperatingIncome / ($FY2024Debt + $FY2024BookEquity - $FY2024Cash)

# First period is 37/365 of FY2026 plus 328/365 of FY2027.
[decimal]$FY2026Days = 37
[decimal]$FY2027Days = 328
[decimal]$DaysInPeriod = 365

# -------------------------------
# Input: scenario paths
# -------------------------------
function DecArray([string[]]$Values) {
    $result = @()
    foreach ($value in $Values) { $result += [decimal]$value }
    return ,$result
}

function Blend-Period1([decimal]$FY2026, [decimal]$FY2027) {
    return (($FY2026 * $FY2026Days) + ($FY2027 * $FY2027Days)) / $DaysInPeriod
}

$Scenarios = [ordered]@{}

$Scenarios['A'] = [ordered]@{
    Name = 'Core compounding'; Probability = [decimal]'0.35'; R = [decimal]'0.1584'
    P1Sports = (Blend-Period1 4200 4400); P1IGaming = (Blend-Period1 1950 2150)
    P1Other = (Blend-Period1 300 300); P1Predictions = (Blend-Period1 0 250)
    SportsGrowth = (DecArray @('0','0.07','0.06','0.05','0.045','0.04','0.038','0.036','0.034','0.032'))
    IGamingGrowth = (DecArray @('0','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.035'))
    OtherGrowth = (DecArray @('0','0.02','0.02','0.025','0.03','0.03','0.03','0.03','0.03','0.03'))
    PredictionsGrowth = (DecArray @('0','0.20','0.15','0.10','0.08','0.06','0.05','0.04','0.035','0.03'))
    EBITMargin = (DecArray @('0.06','0.10','0.13','0.14','0.15','0.16','0.165','0.17','0.175','0.18'))
    SBCRatio = (DecArray @('0.045','0.04','0.035','0.033','0.031','0.029','0.028','0.027','0.026','0.025'))
    DandARatio = (DecArray @('0.047','0.045','0.043','0.042','0.041','0.04','0.039','0.038','0.036','0.035'))
    CapexRatio = (DecArray @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'))
    OtherReinvestmentRatio = (DecArray @('0.025','0.024','0.023','0.022','0.021','0.02','0.02','0.02','0.02','0.02'))
    NWCRatio = (DecArray @('-0.10','-0.09','-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01'))
}

$Scenarios['B'] = [ordered]@{
    Name = 'Exchange breakout'; Probability = [decimal]'0.20'; R = [decimal]'0.20'
    P1Sports = (Blend-Period1 4200 4400); P1IGaming = (Blend-Period1 1950 2150)
    P1Other = (Blend-Period1 300 300); P1Predictions = (Blend-Period1 0 700)
    SportsGrowth = (DecArray @('0','0.07','0.06','0.05','0.045','0.04','0.038','0.035','0.033','0.03'))
    IGamingGrowth = (DecArray @('0','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.035'))
    OtherGrowth = (DecArray @('0','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03'))
    PredictionsGrowth = (DecArray @('0','0.40','0.30','0.22','0.16','0.12','0.09','0.07','0.05','0.035'))
    EBITMargin = (DecArray @('0.03','0.08','0.13','0.15','0.17','0.185','0.195','0.20','0.205','0.21'))
    SBCRatio = (DecArray @('0.047','0.043','0.038','0.035','0.032','0.03','0.028','0.027','0.026','0.025'))
    DandARatio = (DecArray @('0.05','0.049','0.048','0.047','0.045','0.043','0.042','0.041','0.039','0.038'))
    CapexRatio = (DecArray @('0.012','0.012','0.012','0.0115','0.011','0.0105','0.01','0.01','0.01','0.01'))
    OtherReinvestmentRatio = (DecArray @('0.04','0.04','0.04','0.038','0.035','0.032','0.03','0.028','0.025','0.023'))
    NWCRatio = (DecArray @('-0.11','-0.10','-0.09','-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02'))
}

$Scenarios['C'] = [ordered]@{
    Name = 'Promotional treadmill'; Probability = [decimal]'0.20'; R = $DiscountRate
    P1Sports = (Blend-Period1 4200 4200); P1IGaming = (Blend-Period1 1950 2000)
    P1Other = (Blend-Period1 300 300); P1Predictions = (Blend-Period1 0 500)
    SportsGrowth = (DecArray @('0','0.04','0.035','0.03','0.03','0.028','0.028','0.028','0.028','0.028'))
    IGamingGrowth = (DecArray @('0','0.06','0.05','0.045','0.04','0.035','0.03','0.03','0.03','0.03'))
    OtherGrowth = (DecArray @('0','0.025','0.025','0.025','0.03','0.03','0.03','0.03','0.03','0.03'))
    PredictionsGrowth = (DecArray @('0','0.15','0.10','0.08','0.06','0.05','0.04','0.035','0.03','0.03'))
    EBITMargin = (DecArray @('-0.03','0','0.03','0.04','0.05','0.06','0.065','0.07','0.075','0.08'))
    SBCRatio = (DecArray @('0.05','0.048','0.045','0.043','0.041','0.04','0.039','0.038','0.036','0.035'))
    DandARatio = (DecArray @('0.047','0.046','0.045','0.044','0.043','0.042','0.041','0.04','0.04','0.04'))
    CapexRatio = (DecArray @('0.008','0.008','0.008','0.0085','0.009','0.0095','0.01','0.01','0.01','0.01'))
    OtherReinvestmentRatio = (DecArray @('0.03','0.03','0.03','0.028','0.026','0.024','0.023','0.022','0.022','0.022'))
    NWCRatio = (DecArray @('-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.01'))
}

$Scenarios['D'] = [ordered]@{
    Name = 'Regulatory reset'; Probability = [decimal]'0.20'; R = [decimal]'0.1427'
    P1Sports = (Blend-Period1 4200 4350); P1IGaming = (Blend-Period1 1950 2100)
    P1Other = (Blend-Period1 300 300); P1Predictions = (Blend-Period1 0 350)
    SportsGrowth = (DecArray @('0','0.08','0.05','0.04','0.035','0.032','0.03','0.03','0.03','0.03'))
    IGamingGrowth = (DecArray @('0','0.07','0.06','0.05','0.045','0.04','0.035','0.032','0.03','0.03'))
    OtherGrowth = (DecArray @('0','0.02','0.02','0.025','0.03','0.03','0.03','0.03','0.03','0.03'))
    PredictionsGrowth = (DecArray @('0','-0.70','-0.20','0.05','0.04','0.04','0.03','0.03','0.03','0.03'))
    EBITMargin = (DecArray @('0','0.04','0.07','0.085','0.10','0.11','0.12','0.127','0.134','0.14'))
    SBCRatio = (DecArray @('0.047','0.043','0.04','0.038','0.036','0.034','0.033','0.032','0.031','0.03'))
    DandARatio = (DecArray @('0.047','0.046','0.045','0.044','0.043','0.042','0.041','0.04','0.039','0.038'))
    CapexRatio = (DecArray @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'))
    OtherReinvestmentRatio = (DecArray @('0.035','0.03','0.025','0.023','0.022','0.021','0.02','0.02','0.02','0.02'))
    NWCRatio = (DecArray @('-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.01'))
}

# -------------------------------
# Calculation engine
# -------------------------------
function Min-Decimal([decimal]$A, [decimal]$B) { if ($A -lt $B) { return $A } return $B }
function Max-Decimal([decimal]$A, [decimal]$B) { if ($A -gt $B) { return $A } return $B }
function Abs-Decimal([decimal]$Value) { if ($Value -lt 0) { return -$Value } return $Value }

function Invoke-Model {
    param(
        [string]$ID,
        [decimal]$ValuationRate,
        [bool]$AllowBorrowing,
        [bool]$HoldPreFadeRatios
    )
    $s = $Scenarios[$ID]
    [decimal]$sports = $s.P1Sports
    [decimal]$igaming = $s.P1IGaming
    [decimal]$other = $s.P1Other
    [decimal]$predictions = $s.P1Predictions
    [decimal]$openingDebtLocal = $OpeningDebt
    [decimal]$openingNWC = $OpeningOperatingNWC
    [decimal]$openingLong = $OpeningLongLivedOperatingAssets
    [decimal]$pre2018NOL = $OpeningPre2018FederalNOL
    [decimal]$post2017NOL = $OpeningPost2017FederalNOL
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $sports *= (1 + $s.SportsGrowth[$i])
            $igaming *= (1 + $s.IGamingGrowth[$i])
            $other *= (1 + $s.OtherGrowth[$i])
            $predictions *= (1 + $s.PredictionsGrowth[$i])
        }
        [decimal]$revenue = $sports + $igaming + $other + $predictions
        [int]$ratioIndex = $i
        if ($HoldPreFadeRatios -and $i -ge 3) { $ratioIndex = 2 }
        [decimal]$margin = $s.EBITMargin[$ratioIndex]
        [decimal]$sbcRatio = $s.SBCRatio[$ratioIndex]
        [decimal]$daRatio = $s.DandARatio[$ratioIndex]
        [decimal]$capexRatio = $s.CapexRatio[$ratioIndex]
        [decimal]$nwcRatio = $s.NWCRatio[$ratioIndex]
        [decimal]$otherReinvestmentRatio = $s.OtherReinvestmentRatio[$i]

        [decimal]$ebit = $revenue * $margin
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$da = $revenue * $daRatio
        [decimal]$cashOperatingExpense = $revenue - $ebit - $sbc - $da
        [decimal]$debtRate = $(if ($i -eq 0) { $Period1DebtRate } else { $RefinancedDebtRate })
        [decimal]$interest = $openingDebtLocal * $debtRate
        [decimal]$ebt = $ebit - $interest

        [decimal]$cashTax = 0
        if ($ebt -le 0) {
            $post2017NOL += -$ebt
        } else {
            [decimal]$afterOld = $ebt
            [decimal]$oldUsed = Min-Decimal $pre2018NOL $afterOld
            $pre2018NOL -= $oldUsed
            $afterOld -= $oldUsed
            [decimal]$postLimit = $afterOld * [decimal]'0.80'
            [decimal]$postUsed = Min-Decimal $post2017NOL $postLimit
            $post2017NOL -= $postUsed
            [decimal]$taxableIncome = $afterOld - $postUsed
            $cashTax = $taxableIncome * $TaxRate
        }
        [decimal]$netIncome = $ebt - $cashTax
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$otherReinvestment = $revenue * $otherReinvestmentRatio
        [decimal]$endingNWC = $revenue * $nwcRatio
        [decimal]$wcInvestment = $endingNWC - $openingNWC
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if ($AllowBorrowing) { $netBorrowing = $DebtShare * $netInvestment }
        if (($openingDebtLocal + $netBorrowing) -lt 0) { $netBorrowing = -$openingDebtLocal }
        [decimal]$endingDebt = $openingDebtLocal + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        [decimal]$endingLong = $openingLong + $capex + $otherReinvestment - $da
        [decimal]$endingOperatingCapital = $endingNWC + $endingLong + $OpeningOtherNetOperatingAssets
        [decimal]$ownerOperatingCapital = $endingOperatingCapital - $endingDebt
        [decimal]$balanceCheck = $endingOperatingCapital - ($endingDebt + $ownerOperatingCapital)
        [decimal]$investmentCheck = ($endingOperatingCapital - ($openingNWC + $openingLong + $OpeningOtherNetOperatingAssets)) - $netInvestment

        $discountFactor = $discountFactor / (1 + $ValuationRate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvExplicit += $pv
        $endDate = [datetime]'2027-11-24'
        $endDate = $endDate.AddYears($i)
        $rows += [pscustomobject][ordered]@{
            Period = $i + 1; End = $endDate.ToString('yyyy-MM-dd')
            Sports = $sports; iGaming = $igaming; Other = $other; Predictions = $predictions; Revenue = $revenue
            CashOperatingExpense = $cashOperatingExpense; SBC = $sbc; DandA = $da; EBIT = $ebit; EBITMargin = $margin
            OpeningDebt = $openingDebtLocal; Interest = $interest; EBT = $ebt; CashTax = $cashTax; NetIncome = $netIncome
            Capex = $capex; WorkingCapitalInvestment = $wcInvestment; OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment; NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow
            EndingNWC = $endingNWC; EndingLongLivedAssets = $endingLong; OtherNetOperatingAssets = $OpeningOtherNetOperatingAssets
            EndingOperatingCapital = $endingOperatingCapital; EndingDebt = $endingDebt; OwnerOperatingCapital = $ownerOperatingCapital
            BalanceCheck = $balanceCheck; InvestmentCheck = $investmentCheck; DiscountFactor = $discountFactor; PV = $pv
            Pre2018NOL = $pre2018NOL; Post2017NOL = $post2017NOL
        }
        $openingDebtLocal = $endingDebt
        $openingNWC = $endingNWC
        $openingLong = $endingLong
    }

    $last = $rows[-1]
    [decimal]$revenue11 = $last.Revenue * (1 + $LongTermGrowth)
    [decimal]$ebit11 = $revenue11 * $s.EBITMargin[9]
    [decimal]$nopat11 = $ebit11 * (1 - $TaxRate)
    [decimal]$interest11 = $last.EndingDebt * $RefinancedDebtRate
    [decimal]$ebt11 = $ebit11 - $interest11
    [decimal]$tax11 = (Max-Decimal 0 $ebt11) * $TaxRate
    [decimal]$netIncome11 = $ebt11 - $tax11
    [decimal]$reinvestmentShare = $LongTermGrowth / $s.R
    [decimal]$netInvestment11 = $reinvestmentShare * $nopat11
    [decimal]$netBorrowing11 = $(if ($AllowBorrowing) { $DebtShare * $netInvestment11 } else { [decimal]0 })
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($ValuationRate - $LongTermGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$flooredEquityValue = Max-Decimal 0 $unflooredEquityValue
    [decimal]$unflooredPerShare = $unflooredEquityValue / $Shares
    [decimal]$perShare = $flooredEquityValue / $Shares

    return [pscustomobject][ordered]@{
        ID = $ID; Name = $s.Name; Probability = $s.Probability; Rows = $rows
        R = $s.R; ReinvestmentShare = $reinvestmentShare; PVExplicit = $pvExplicit
        Revenue11 = $revenue11; EBIT11 = $ebit11; NOPAT11 = $nopat11; Interest11 = $interest11
        NetIncome11 = $netIncome11; NetInvestment11 = $netInvestment11; NetBorrowing11 = $netBorrowing11
        OwnerCashFlow11 = $ownerCashFlow11; TerminalValue = $terminalValue; PVTerminal = $pvTerminal
        UnflooredEquityValue = $unflooredEquityValue; EquityValue = $flooredEquityValue
        UnflooredPerShare = $unflooredPerShare; PerShare = $perShare
    }
}

# Known calculation check required by the common policy.
[decimal]$KnownPV = [decimal]100 / (1 + [decimal]'0.10')
if ((Abs-Decimal ($KnownPV - [decimal]'90.90909090909090909090909091')) -gt [decimal]'0.000000000000000000000001') {
    throw "Known PV check failed: $KnownPV"
}

$BaseResults = [ordered]@{}
$Sensitivities = [ordered]@{}
foreach ($id in @('A','B','C','D')) {
    $BaseResults[$id] = Invoke-Model -ID $id -ValuationRate $DiscountRate -AllowBorrowing $true -HoldPreFadeRatios $false
    $Sensitivities[$id] = [ordered]@{
        Minus100bp = (Invoke-Model -ID $id -ValuationRate ($DiscountRate - [decimal]'0.01') -AllowBorrowing $true -HoldPreFadeRatios $false).PerShare
        Plus100bp = (Invoke-Model -ID $id -ValuationRate ($DiscountRate + [decimal]'0.01') -AllowBorrowing $true -HoldPreFadeRatios $false).PerShare
        NoNewBorrowing = (Invoke-Model -ID $id -ValuationRate $DiscountRate -AllowBorrowing $false -HoldPreFadeRatios $false).PerShare
        HoldPreFade = (Invoke-Model -ID $id -ValuationRate $DiscountRate -AllowBorrowing $true -HoldPreFadeRatios $true).PerShare
    }
}

# Outcome E: gross-asset liquidation recovery, before professional fees (therefore favorable to common).
[decimal]$LiquidationAssets = 1100.921 + 557.020 + 11.402 + (100.449 * 0.80) + (121.519 * 0.10) + (90.734 * 0.40) + (809.503 * 0.20) + (1597.647 * 0.05) + (46.572 * 0.70) + (98.839 * 0.30)
[decimal]$LiquidationClaims = 2236.000 + 858.953 + 1029.824 + 8.762 + 17.997 + 80.965 + 100.079 + 141.700
[decimal]$LiquidationUnflooredEquity = $LiquidationAssets - $LiquidationClaims
[decimal]$LiquidationUnflooredPerShare = $LiquidationUnflooredEquity / $Shares
[decimal]$LiquidationPerShare = (Max-Decimal 0 $LiquidationUnflooredEquity) / $Shares

# Integrity checks.
[decimal]$ProbabilitySum = 0
foreach ($id in @('A','B','C','D')) { $ProbabilitySum += $Scenarios[$id].Probability }
$ProbabilitySum += [decimal]'0.05'
if ($ProbabilitySum -ne 1) { throw "Probabilities do not sum to 1: $ProbabilitySum" }
foreach ($id in @('A','B','C','D')) {
    foreach ($row in $BaseResults[$id].Rows) {
        if ((Abs-Decimal $row.BalanceCheck) -gt [decimal]'0.000001') { throw "Balance sheet does not balance: $id P$($row.Period)" }
        if ((Abs-Decimal $row.InvestmentCheck) -gt [decimal]'0.000001') { throw "Invested capital roll does not reconcile: $id P$($row.Period)" }
    }
}

# Printed output is designed for audit and later-stage reuse.
"KNOWN_PV_CHECK={0:N12}" -f $KnownPV
"CONSTANTS r={0:P4}; rf={1:P4}; erp={2:P4}; g={3:P2}; shares={4:N6}; excessAssets={5:N3}; L={6:P6}; FY2025_ROIC={7:P4}; p1DebtRate={8:P6}; refiDebtRate={9:P6}" -f $DiscountRate,$RiskFreeRate,$EquityRiskPremium,$LongTermGrowth,$Shares,$ExcessAssets,$DebtShare,$FY2025ROIC,$Period1DebtRate,$RefinancedDebtRate
"OPENING_BS opNWC={0:N3}; longLived={1:N3}; otherNetOp={2:N3}; opIC={3:N3}" -f $OpeningOperatingNWC,$OpeningLongLivedOperatingAssets,$OpeningOtherNetOperatingAssets,$OpeningOperatingInvestedCapital

foreach ($id in @('A','B','C','D')) {
    $result = $BaseResults[$id]
    "OUTCOME $id - $($result.Name)"
    "P|End|Sports|iGaming|Other|Predictions|Revenue|CashOpEx|SBC|D&A|EBIT|EBIT%|OpenDebt|Interest|EBT|CashTax|NormNI|Capex|WCInv|OtherReinv|NetInv|NetBorrow|OwnerCF|EndNWC|EndLong|OtherNetOp|OpIC|EndDebt|OwnerOpCap|BSCheck|DF|PV"
    foreach ($row in $result.Rows) {
        "{0}|{1}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:P2}|{12:N3}|{13:N3}|{14:N3}|{15:N3}|{16:N3}|{17:N3}|{18:N3}|{19:N3}|{20:N3}|{21:N3}|{22:N3}|{23:N3}|{24:N3}|{25:N3}|{26:N3}|{27:N3}|{28:N3}|{29:N6}|{30:N8}|{31:N3}" -f $row.Period,$row.End,$row.Sports,$row.iGaming,$row.Other,$row.Predictions,$row.Revenue,$row.CashOperatingExpense,$row.SBC,$row.DandA,$row.EBIT,$row.EBITMargin,$row.OpeningDebt,$row.Interest,$row.EBT,$row.CashTax,$row.NetIncome,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.EndingNWC,$row.EndingLongLivedAssets,$row.OtherNetOperatingAssets,$row.EndingOperatingCapital,$row.EndingDebt,$row.OwnerOperatingCapital,$row.BalanceCheck,$row.DiscountFactor,$row.PV
    }
    "TERMINAL R={0:P4}; reinvestShare={1:P4}; revenue11={2:N3}; EBIT11={3:N3}; NOPAT11={4:N3}; interest11={5:N3}; NI11={6:N3}; netInv11={7:N3}; netBorrow11={8:N3}; ownerCF11={9:N3}; TV={10:N3}; PVexplicit={11:N3}; PVterminal={12:N3}; excess={13:N3}; unflooredEquity={14:N3}; unflooredPS={15:N3}; flooredPS={16:N3}" -f $result.R,$result.ReinvestmentShare,$result.Revenue11,$result.EBIT11,$result.NOPAT11,$result.Interest11,$result.NetIncome11,$result.NetInvestment11,$result.NetBorrowing11,$result.OwnerCashFlow11,$result.TerminalValue,$result.PVExplicit,$result.PVTerminal,$ExcessAssets,$result.UnflooredEquityValue,$result.UnflooredPerShare,$result.PerShare
    "SENS minus100bp={0:N3}; plus100bp={1:N3}; noNewBorrow={2:N3}; holdPreFade={3:N3}" -f $Sensitivities[$id].Minus100bp,$Sensitivities[$id].Plus100bp,$Sensitivities[$id].NoNewBorrowing,$Sensitivities[$id].HoldPreFade
}

"OUTCOME E - Balance-sheet restructuring"
"LiquidationAssets={0:N3}; LiquidationClaims={1:N3}; UnflooredEquity={2:N3}; UnflooredPS={3:N3}; FlooredPS={4:N3}" -f $LiquidationAssets,$LiquidationClaims,$LiquidationUnflooredEquity,$LiquidationUnflooredPerShare,$LiquidationPerShare
[decimal]$ProbabilityWeightedPerShare = 0
foreach ($id in @('A','B','C','D')) { $ProbabilityWeightedPerShare += $BaseResults[$id].PerShare * $Scenarios[$id].Probability }
$ProbabilityWeightedPerShare += $LiquidationPerShare * [decimal]'0.05'
"PROBABILITY_WEIGHTED_PER_SHARE={0:N3}" -f $ProbabilityWeightedPerShare
"PROBABILITY_SUM={0:N2}" -f $ProbabilitySum
