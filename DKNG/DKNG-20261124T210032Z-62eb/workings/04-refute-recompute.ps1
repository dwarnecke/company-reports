# DraftKings refute-stage independent recomputation and corrections
# Valuation date: 2026-11-24
# Units: USD millions except per-share amounts; rates are decimals.
# All valuation arithmetic is [decimal]. Discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------------------
# Inputs: market, capital structure and tax
# -------------------------------
[decimal]$RiskFreeRate = '0.0491'
[decimal]$EquityRiskPremium = '0.0441'
[decimal]$BaseDiscountRate = $RiskFreeRate + $EquityRiskPremium
[decimal]$LongTermGrowth = '0.0300'
[decimal]$Shares = '545.378090'
[decimal]$Cash = '1100.921'
[decimal]$OperatingCashMinimum = '300.000'
[decimal]$EquityMethodInvestments = '46.572'
[decimal]$OtherInvestments = '16.186'
[decimal]$ExcessAssets = ($Cash - $OperatingCashMinimum) + $EquityMethodInvestments + $OtherInvestments
[decimal]$OpeningDebt = '2236.000'
[decimal]$BookEquity = '179.636'
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + $BookEquity)
[decimal]$Period1DebtRate = (([decimal]'591' * [decimal]'0.0554') + ([decimal]'700' * [decimal]'0.0567') + [decimal]'2.700') / $OpeningDebt
[decimal]$RefinancingRate = (([decimal]'591' * [decimal]'0.0554') + ([decimal]'700' * [decimal]'0.0567')) / ([decimal]'591' + [decimal]'700')
[decimal]$TaxRate = '0.2700'
[decimal]$OpeningOldNOL = '600.000'
[decimal]$OpeningPost2017NOL = '3700.000'

# Operating balance sheet at 2026-09-30.
[decimal]$OpeningNWC = ([decimal]'100.449' + [decimal]'121.519') - [decimal]'858.953' - [decimal]'17.997' - ([decimal]'1029.824' - [decimal]'557.020') - [decimal]'8.762'
[decimal]$OpeningLongLived = [decimal]'90.734' + [decimal]'809.503' + [decimal]'1597.647'
[decimal]$OpeningOperatingIC = ($OpeningDebt + $BookEquity) - $ExcessAssets
[decimal]$OtherNetOperatingAssets = $OpeningOperatingIC - $OpeningNWC - $OpeningLongLived

# -------------------------------
# Inputs: reported historical baseline
# -------------------------------
$FY2025 = [ordered]@{
    Revenue=[decimal]'6054.525'; EBIT=[decimal]'-15.817'; NetIncome=[decimal]'3.710'; DA=[decimal]'275.488'
    Capex=[decimal]'15.352'; SBC=[decimal]'339.311'; Software=[decimal]'131.154'; Licenses=[decimal]'7.956'; Acquisitions=[decimal]'16.381'
    WCCashEffect=([decimal]'60.688' - [decimal]'57.695' - [decimal]'16.423' + [decimal]'132.182' - [decimal]'44.452')
}
$YTD2026 = [ordered]@{
    Revenue=[decimal]'4418.374'; EBIT=[decimal]'-555.456'; NetIncome=[decimal]'-515.260'; DA=[decimal]'229.383'
    Capex=[decimal]'55.431'; SBC=[decimal]'233.794'; Software=[decimal]'113.460'; Licenses=[decimal]'2.068'; Acquisitions=[decimal]'0'
    WCCashEffect=([decimal]'13.797' - [decimal]'18.092' + [decimal]'127.675' + [decimal]'42.729')
}
$YTD2025 = [ordered]@{
    Revenue=[decimal]'4065.332'; EBIT=[decimal]'-167.577'; NetIncome=[decimal]'-132.716'; DA=[decimal]'201.486'
    Capex=[decimal]'11.396'; SBC=[decimal]'236.020'; Software=[decimal]'93.432'; Licenses=[decimal]'4.343'; Acquisitions=[decimal]'0'
    WCCashEffect=(-[decimal]'17.673' - [decimal]'25.097' + [decimal]'54.988' + [decimal]'42.899')
}

# Prior-stage reported values are comparison inputs only; none enters a valuation formula.
$PriorValues = [ordered]@{ A=[decimal]'28.816075'; B=[decimal]'37.139335'; C=[decimal]'8.713282'; D=[decimal]'18.175545'; E=[decimal]'0' }
$PriorSensitivities = [ordered]@{
    A=@([decimal]'34.341',[decimal]'24.811',[decimal]'25.548',[decimal]'27.884')
    B=@([decimal]'44.684',[decimal]'31.682',[decimal]'33.350',[decimal]'34.656')
    C=@([decimal]'10.480',[decimal]'7.439',[decimal]'6.364',[decimal]'7.549')
    D=@([decimal]'21.770',[decimal]'15.572',[decimal]'15.470',[decimal]'16.426')
    E=@([decimal]'0',[decimal]'0',[decimal]'0',[decimal]'0')
}
$Probabilities = [ordered]@{ A=[decimal]'0.35'; B=[decimal]'0.20'; C=[decimal]'0.20'; D=[decimal]'0.20'; E=[decimal]'0.05' }

# -------------------------------
# Inputs: outcome drivers restated from the model stage
# -------------------------------
function Get-Decimals([string[]]$Values) {
    [decimal[]]$result = foreach ($value in $Values) { [decimal]$value }
    return ,$result
}
function Get-P1([decimal]$FY2026,[decimal]$FY2027) {
    return (($FY2026 * [decimal]'37') + ($FY2027 * [decimal]'328')) / [decimal]'365'
}

$Cases = [ordered]@{}
$Cases.A = [ordered]@{
    Name='Core compounding'; R=[decimal]'0.1584'
    Seg=@((Get-P1 4200 4400),(Get-P1 1950 2150),(Get-P1 300 300),(Get-P1 0 250))
    G=@((Get-Decimals @('0','0.07','0.06','0.05','0.045','0.04','0.038','0.036','0.034','0.032')),(Get-Decimals @('0','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.035')),(Get-Decimals @('0','0.02','0.02','0.025','0.03','0.03','0.03','0.03','0.03','0.03')),(Get-Decimals @('0','0.20','0.15','0.10','0.08','0.06','0.05','0.04','0.035','0.03')))
    Margin=(Get-Decimals @('0.06','0.10','0.13','0.14','0.15','0.16','0.165','0.17','0.175','0.18'))
    DA=(Get-Decimals @('0.047','0.045','0.043','0.042','0.041','0.04','0.039','0.038','0.036','0.035'))
    Capex=(Get-Decimals @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'))
    Other=(Get-Decimals @('0.025','0.024','0.023','0.022','0.021','0.02','0.02','0.02','0.02','0.02'))
    NWC=(Get-Decimals @('-0.10','-0.09','-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01'))
}
$Cases.B = [ordered]@{
    Name='Exchange breakout'; R=[decimal]'0.20'
    Seg=@((Get-P1 4200 4400),(Get-P1 1950 2150),(Get-P1 300 300),(Get-P1 0 700))
    G=@((Get-Decimals @('0','0.07','0.06','0.05','0.045','0.04','0.038','0.035','0.033','0.03')),(Get-Decimals @('0','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.035')),(Get-Decimals @('0','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03')),(Get-Decimals @('0','0.40','0.30','0.22','0.16','0.12','0.09','0.07','0.05','0.035')))
    Margin=(Get-Decimals @('0.03','0.08','0.13','0.15','0.17','0.185','0.195','0.20','0.205','0.21'))
    DA=(Get-Decimals @('0.05','0.049','0.048','0.047','0.045','0.043','0.042','0.041','0.039','0.038'))
    Capex=(Get-Decimals @('0.012','0.012','0.012','0.0115','0.011','0.0105','0.01','0.01','0.01','0.01'))
    Other=(Get-Decimals @('0.04','0.04','0.04','0.038','0.035','0.032','0.03','0.028','0.025','0.023'))
    NWC=(Get-Decimals @('-0.11','-0.10','-0.09','-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02'))
}
$Cases.C = [ordered]@{
    Name='Promotional treadmill'; R=$BaseDiscountRate
    Seg=@((Get-P1 4200 4200),(Get-P1 1950 2000),(Get-P1 300 300),(Get-P1 0 500))
    G=@((Get-Decimals @('0','0.04','0.035','0.03','0.03','0.028','0.028','0.028','0.028','0.028')),(Get-Decimals @('0','0.06','0.05','0.045','0.04','0.035','0.03','0.03','0.03','0.03')),(Get-Decimals @('0','0.025','0.025','0.025','0.03','0.03','0.03','0.03','0.03','0.03')),(Get-Decimals @('0','0.15','0.10','0.08','0.06','0.05','0.04','0.035','0.03','0.03')))
    Margin=(Get-Decimals @('-0.03','0','0.03','0.04','0.05','0.06','0.065','0.07','0.075','0.08'))
    DA=(Get-Decimals @('0.047','0.046','0.045','0.044','0.043','0.042','0.041','0.04','0.04','0.04'))
    Capex=(Get-Decimals @('0.008','0.008','0.008','0.0085','0.009','0.0095','0.01','0.01','0.01','0.01'))
    Other=(Get-Decimals @('0.03','0.03','0.03','0.028','0.026','0.024','0.023','0.022','0.022','0.022'))
    NWC=(Get-Decimals @('-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.01'))
}
$Cases.D = [ordered]@{
    Name='Regulatory reset'; R=[decimal]'0.1427'
    Seg=@((Get-P1 4200 4350),(Get-P1 1950 2100),(Get-P1 300 300),(Get-P1 0 350))
    G=@((Get-Decimals @('0','0.08','0.05','0.04','0.035','0.032','0.03','0.03','0.03','0.03')),(Get-Decimals @('0','0.07','0.06','0.05','0.045','0.04','0.035','0.032','0.03','0.03')),(Get-Decimals @('0','0.02','0.02','0.025','0.03','0.03','0.03','0.03','0.03','0.03')),(Get-Decimals @('0','-0.70','-0.20','0.05','0.04','0.04','0.03','0.03','0.03','0.03')))
    Margin=(Get-Decimals @('0','0.04','0.07','0.085','0.10','0.11','0.12','0.127','0.134','0.14'))
    DA=(Get-Decimals @('0.047','0.046','0.045','0.044','0.043','0.042','0.041','0.04','0.039','0.038'))
    Capex=(Get-Decimals @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'))
    Other=(Get-Decimals @('0.035','0.03','0.025','0.023','0.022','0.021','0.02','0.02','0.02','0.02'))
    NWC=(Get-Decimals @('-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.01'))
}

function Get-Min([decimal]$A,[decimal]$B) { if ($A -lt $B) { return $A }; return $B }
function Get-Max([decimal]$A,[decimal]$B) { if ($A -gt $B) { return $A }; return $B }
function Get-Abs([decimal]$A) { if ($A -lt 0) { return -$A }; return $A }

function Invoke-Recomputation {
    param(
        [Parameter(Mandatory)][string]$ID,
        [Parameter(Mandatory)][decimal]$ValuationRate,
        [Parameter(Mandatory)][bool]$AllowBorrowing,
        [Parameter(Mandatory)][bool]$HoldPreFade,
        [Parameter(Mandatory)][bool]$CorrectTerminalNOL,
        [Parameter(Mandatory)][bool]$CorrectTerminalHoldMargin,
        [Parameter(Mandatory)][bool]$LinkNoMoatRToRate
    )
    $s = $Cases[$ID]
    [decimal[]]$seg = @([decimal]$s.Seg[0],[decimal]$s.Seg[1],[decimal]$s.Seg[2],[decimal]$s.Seg[3])
    [decimal]$debt = $OpeningDebt
    [decimal]$nwc = $OpeningNWC
    [decimal]$longLived = $OpeningLongLived
    [decimal]$oldNOL = $OpeningOldNOL
    [decimal]$postNOL = $OpeningPost2017NOL
    [decimal]$df = 1
    [decimal]$pvExplicit = 0
    [decimal]$maxBalanceError = 0
    [decimal]$maxInvestmentError = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            for ($j=0; $j -lt 4; $j++) { $seg[$j] = $seg[$j] * (1 + [decimal]$s.G[$j][$i]) }
        }
        [decimal]$revenue = $seg[0] + $seg[1] + $seg[2] + $seg[3]
        [int]$k = $i
        if ($HoldPreFade -and $i -ge 3) { $k = 2 }
        [decimal]$ebit = $revenue * [decimal]$s.Margin[$k]
        [decimal]$da = $revenue * [decimal]$s.DA[$k]
        [decimal]$capex = $revenue * [decimal]$s.Capex[$k]
        [decimal]$otherReinvestment = $revenue * [decimal]$s.Other[$i]
        [decimal]$endingNWC = $revenue * [decimal]$s.NWC[$k]
        [decimal]$wcInvestment = $endingNWC - $nwc
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if ($AllowBorrowing) { $netBorrowing = $DebtShare * $netInvestment }
        if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }
        [decimal]$interestRate = $(if ($i -eq 0) { $Period1DebtRate } else { $RefinancingRate })
        [decimal]$interest = $debt * $interestRate
        [decimal]$ebt = $ebit - $interest
        [decimal]$cashTax = 0
        if ($ebt -le 0) {
            $postNOL = $postNOL - $ebt
        } else {
            [decimal]$afterOld = $ebt
            [decimal]$oldUsed = Get-Min $oldNOL $afterOld
            $oldNOL -= $oldUsed
            $afterOld -= $oldUsed
            [decimal]$postUsed = Get-Min $postNOL ($afterOld * [decimal]'0.80')
            $postNOL -= $postUsed
            $cashTax = ($afterOld - $postUsed) * $TaxRate
        }
        [decimal]$netIncome = $ebt - $cashTax
        [decimal]$ownerCF = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$endingLong = $longLived + $capex + $otherReinvestment - $da
        [decimal]$endingOperatingIC = $endingNWC + $endingLong + $OtherNetOperatingAssets
        [decimal]$ownerOperatingCapital = $endingOperatingIC - $endingDebt
        [decimal]$balanceError = $endingOperatingIC - ($endingDebt + $ownerOperatingCapital)
        [decimal]$openingOperatingICLocal = $nwc + $longLived + $OtherNetOperatingAssets
        [decimal]$investmentError = ($endingOperatingIC - $openingOperatingICLocal) - $netInvestment
        $maxBalanceError = Get-Max $maxBalanceError (Get-Abs $balanceError)
        $maxInvestmentError = Get-Max $maxInvestmentError (Get-Abs $investmentError)
        $df = $df / (1 + $ValuationRate)
        [decimal]$pv = $ownerCF * $df
        $pvExplicit += $pv
        $rows += [pscustomobject]@{P=$i+1;Revenue=$revenue;EBIT=$ebit;Interest=$interest;CashTax=$cashTax;NI=$netIncome;DA=$da;Capex=$capex;WCInv=$wcInvestment;OtherReinv=$otherReinvestment;NetInv=$netInvestment;NetBorrow=$netBorrowing;OwnerCF=$ownerCF;PV=$pv;Debt=$endingDebt;NWC=$endingNWC;LongLived=$endingLong;OperatingIC=$endingOperatingIC;OwnerOperatingCapital=$ownerOperatingCapital;OldNOL=$oldNOL;PostNOL=$postNOL}
        $debt = $endingDebt
        $nwc = $endingNWC
        $longLived = $endingLong
    }

    [int]$terminalMarginIndex = 9
    if ($HoldPreFade -and $CorrectTerminalHoldMargin) { $terminalMarginIndex = 2 }
    [decimal]$terminalR = [decimal]$s.R
    if ($ID -eq 'C' -and $LinkNoMoatRToRate) { $terminalR = $ValuationRate }
    [decimal]$revenue11 = [decimal]$rows[-1].Revenue * (1 + $LongTermGrowth)
    [decimal]$ebit11 = $revenue11 * [decimal]$s.Margin[$terminalMarginIndex]
    [decimal]$nopat11 = $ebit11 * (1 - $TaxRate)
    [decimal]$interest11 = $debt * $RefinancingRate
    [decimal]$ebt11 = $ebit11 - $interest11
    [decimal]$fullTax11 = (Get-Max 0 $ebt11) * $TaxRate
    [decimal]$ni11 = $ebt11 - $fullTax11
    [decimal]$netInvestment11 = ($LongTermGrowth / $terminalR) * $nopat11
    [decimal]$netBorrow11 = $(if ($AllowBorrowing) { $DebtShare * $netInvestment11 } else { [decimal]0 })
    [decimal]$ownerCF11 = $ni11 - $netInvestment11 + $netBorrow11
    [decimal]$terminalValue = $ownerCF11 / ($ValuationRate - $LongTermGrowth)
    [decimal]$pvTerminal = $terminalValue * $df

    # Correct only the finite cash-tax shield omitted at the P10/P11 boundary.
    # The full-tax perpetuity remains the terminal base, avoiding double counting.
    [decimal]$pvNOLShield = 0
    [int]$shieldYears = 0
    $shieldRows = @()
    if ($CorrectTerminalNOL -and (($oldNOL + $postNOL) -gt 0)) {
        [decimal]$futureEBT = $ebt11
        [decimal]$futureDF = $df
        for ($year=11; $year -le 250; $year++) {
            $futureDF = $futureDF / (1 + $ValuationRate)
            if ($futureEBT -gt 0) {
                [decimal]$fullTax = $futureEBT * $TaxRate
                [decimal]$afterOld = $futureEBT
                [decimal]$oldUsed = Get-Min $oldNOL $afterOld
                $oldNOL -= $oldUsed
                $afterOld -= $oldUsed
                [decimal]$postUsed = Get-Min $postNOL ($afterOld * [decimal]'0.80')
                $postNOL -= $postUsed
                [decimal]$actualTax = ($afterOld - $postUsed) * $TaxRate
                [decimal]$taxShield = $fullTax - $actualTax
                [decimal]$pvTaxShield = $taxShield * $futureDF
                $pvNOLShield += $pvTaxShield
                $shieldYears++
                $shieldRows += [pscustomobject]@{Period=$year;EBT=$futureEBT;OldNOLUsed=$oldUsed;PostNOLUsed=$postUsed;TaxShield=$taxShield;DF=$futureDF;PV=$pvTaxShield;EndingPostNOL=$postNOL}
            }
            if (($oldNOL + $postNOL) -le [decimal]'0.0000001') { break }
            $futureEBT = $futureEBT * (1 + $LongTermGrowth)
        }
    }
    [decimal]$equity = $pvExplicit + $pvTerminal + $pvNOLShield + $ExcessAssets
    [decimal]$perShare = (Get-Max 0 $equity) / $Shares
    return [pscustomobject]@{ID=$ID;Rows=$rows;ShieldRows=$shieldRows;PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;PVNOLShield=$pvNOLShield;TerminalValue=$terminalValue;TerminalR=$terminalR;TerminalMargin=[decimal]$s.Margin[$terminalMarginIndex];NetInvestment11=$netInvestment11;NOPAT11=$nopat11;OwnerCF11=$ownerCF11;Equity=$equity;PerShare=$perShare;MaxBalanceError=$maxBalanceError;MaxInvestmentError=$maxInvestmentError;ShieldYears=$shieldYears}
}

# Small known calculation check, performed before result acceptance.
[decimal]$KnownPV = [decimal]'100' / (1 + [decimal]'0.10')
if ((Get-Abs ($KnownPV - [decimal]'90.90909090909090909090909091')) -gt [decimal]'0.000000000000000000000001') { throw 'Known decimal PV check failed.' }

# Independent baseline.
$Baseline = [ordered]@{}
foreach ($key in @('Revenue','EBIT','NetIncome','DA','Capex','SBC','Software','Licenses','Acquisitions','WCCashEffect')) {
    $Baseline[$key] = [decimal]$FY2025[$key] + [decimal]$YTD2026[$key] - [decimal]$YTD2025[$key]
}
$Baseline.WorkingCapitalInvestment = -[decimal]$Baseline.WCCashEffect
$Baseline.OtherReinvestment = [decimal]$Baseline.Software + [decimal]$Baseline.Licenses + [decimal]$Baseline.Acquisitions

# Reproduce the model first, then apply only proved corrections.
$Replicated = [ordered]@{}
$Corrected = [ordered]@{}
$CorrectedSens = [ordered]@{}
foreach ($id in @('A','B','C','D')) {
    $Replicated[$id] = Invoke-Recomputation $id $BaseDiscountRate $true $false $false $false $false
    $Corrected[$id] = Invoke-Recomputation $id $BaseDiscountRate $true $false $true $true $true
    $CorrectedSens[$id] = [ordered]@{
        Minus100=(Invoke-Recomputation $id ($BaseDiscountRate-[decimal]'0.01') $true $false $true $true $true).PerShare
        Plus100=(Invoke-Recomputation $id ($BaseDiscountRate+[decimal]'0.01') $true $false $true $true $true).PerShare
        NoBorrow=(Invoke-Recomputation $id $BaseDiscountRate $false $false $true $true $true).PerShare
        HoldRatios=(Invoke-Recomputation $id $BaseDiscountRate $true $true $true $true $true).PerShare
    }
}

# Independent outcome-E recovery.
[decimal]$RecoveryAssets = $Cash + [decimal]'557.020' + [decimal]'11.402' + ([decimal]'100.449' * [decimal]'0.80') + ([decimal]'121.519' * [decimal]'0.10') + ([decimal]'90.734' * [decimal]'0.40') + ([decimal]'809.503' * [decimal]'0.20') + ([decimal]'1597.647' * [decimal]'0.05') + ([decimal]'46.572' * [decimal]'0.70') + ([decimal]'98.839' * [decimal]'0.30')
[decimal]$RecoveryClaims = $OpeningDebt + [decimal]'858.953' + [decimal]'1029.824' + [decimal]'8.762' + [decimal]'17.997' + [decimal]'80.965' + [decimal]'100.079' + [decimal]'141.700'
[decimal]$RecoveryUnfloored = $RecoveryAssets - $RecoveryClaims
[decimal]$RecoveryPerShare = (Get-Max 0 $RecoveryUnfloored) / $Shares

# Integrity tests.
[decimal]$ProbabilitySum = 0
foreach ($id in @('A','B','C','D','E')) { $ProbabilitySum += [decimal]$Probabilities[$id] }
if ($ProbabilitySum -ne 1) { throw "Probability sum failed: $ProbabilitySum" }
foreach ($id in @('A','B','C','D')) {
    if ($Replicated[$id].MaxBalanceError -gt [decimal]'0.000001') { throw "Balance error: $id" }
    if ($Replicated[$id].MaxInvestmentError -gt [decimal]'0.000001') { throw "Investment roll error: $id" }
    if ((Get-Abs ($Replicated[$id].PerShare - [decimal]$PriorValues[$id])) -gt [decimal]'0.00001') { throw "Prior model did not reproduce: $id" }
}

[decimal]$PriorWeighted = 0
[decimal]$CorrectedWeighted = 0
foreach ($id in @('A','B','C','D')) {
    $PriorWeighted += [decimal]$PriorValues[$id] * [decimal]$Probabilities[$id]
    $CorrectedWeighted += [decimal]$Corrected[$id].PerShare * [decimal]$Probabilities[$id]
}
$CorrectedWeighted += $RecoveryPerShare * [decimal]$Probabilities.E

"KNOWN_CHECK={0:N12}" -f $KnownPV
"BASELINE TTM revenue={0:N3}; EBIT={1:N3}; NI={2:N3}; DA={3:N3}; capex={4:N3}; WCinvestment={5:N3}; SBC={6:N3}; otherReinvestment={7:N3}" -f $Baseline.Revenue,$Baseline.EBIT,$Baseline.NetIncome,$Baseline.DA,$Baseline.Capex,$Baseline.WorkingCapitalInvestment,$Baseline.SBC,$Baseline.OtherReinvestment
"CONSTANTS r={0:P4}; excess={1:N3}; shares={2:N6}; L={3:P6}; probabilitySum={4:N2}" -f $BaseDiscountRate,$ExcessAssets,$Shares,$DebtShare,$ProbabilitySum
foreach ($id in @('A','B','C','D')) {
    $pre = $Replicated[$id]
    $post = $Corrected[$id]
    $p10 = $pre.Rows[-1]
    "RESULT {0}: prior={1:N6}; replicated={2:N6}; corrected={3:N6}; P10oldNOL={4:N3}; P10postNOL={5:N3}; NOLshieldPV={6:N3}; NOLshieldPS={7:N6}; terminalNetInv={8:N3}; terminalNOPAT={9:N3}; BSmax={10:N12}; rollMax={11:N12}" -f $id,$PriorValues[$id],$pre.PerShare,$post.PerShare,$p10.OldNOL,$p10.PostNOL,$post.PVNOLShield,($post.PVNOLShield/$Shares),$post.NetInvestment11,$post.NOPAT11,$pre.MaxBalanceError,$pre.MaxInvestmentError
    "SENS {0}: minus={1:N6}; plus={2:N6}; noBorrow={3:N6}; hold={4:N6}; oldHold={5:N3}" -f $id,$CorrectedSens[$id].Minus100,$CorrectedSens[$id].Plus100,$CorrectedSens[$id].NoBorrow,$CorrectedSens[$id].HoldRatios,$PriorSensitivities[$id][3]
}
"RESULT E: recoveryAssets={0:N3}; claims={1:N3}; unfloored={2:N3}; correctedPS={3:N6}" -f $RecoveryAssets,$RecoveryClaims,$RecoveryUnfloored,$RecoveryPerShare
"WEIGHTED prior={0:N6}; corrected={1:N6}; effect={2:N6}" -f $PriorWeighted,$CorrectedWeighted,($CorrectedWeighted-$PriorWeighted)
