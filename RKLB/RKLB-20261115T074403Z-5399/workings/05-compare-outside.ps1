$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# RKLB compare-stage calculations. USD millions except per-share values.
# Imports the independently reconstructed and corrected Refute inputs.
$null = . "$PSScriptRoot\04-refute-audit.ps1"

$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic sanity check failed.' }

function Run-CompareCase {
    param([object]$Case,[decimal]$DiscountRate)

    $openingDebt = if ($Case.Deal) { $debtDealCorrected } else { $debtStandalone }
    $excess = if ($Case.Deal) { $excessDealCorrected } else { $excessStandalone }
    $lPath = if ($Case.Deal) {
        @(1..10 | ForEach-Object { $dealLCorrected })
    } else {
        @($Case.L)
    }
    $debt = $openingDebt
    $discount = [decimal]1
    $pv = [decimal]0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        if ($Case.Stop -gt 0 -and ($i + 1) -gt $Case.Stop) {
            $discount = $discount * ([decimal]1 + $DiscountRate)
            $rows += [pscustomobject]@{
                Period=$i+1; Revenue=[decimal]0; EBIT=[decimal]0; Interest=[decimal]0
                Pretax=[decimal]0; Tax=[decimal]0; NetIncome=[decimal]0; DA=[decimal]0
                Capex=[decimal]0; WC=[decimal]0; NetInvestment=[decimal]0
                NetBorrowing=[decimal]0; OwnerCash=[decimal]0; ClosingDebt=$debt; DF=$discount
            }
            continue
        }

        $revenue = $Case.EH[$i]*$Case.EHPrice[$i] + $Case.NP[$i]*$nPrice[$i] + $Case.Space[$i] + $Case.Network[$i]
        $da = $Case.DA[$i]
        if ($Case.Deal -and $i -eq 0) {
            # Refute R1: standalone period-1 D&A plus 4.5/12 of Iridium Q3 annualized D&A.
            $da = [decimal]90 + [decimal]62.094*[decimal]4*[decimal]0.375
        }
        $ebit = $revenue*$Case.Margin[$i]
        $interest = $debt*$Case.DebtRate[$i]
        if ($Case.Deal -and $i -eq 0) {
            # Refute R3: legacy debt accrues all year; acquired debt only after the central close.
            $dealDebtOnly = $openingDebt - $debtStandalone
            $interest = $debtStandalone*$Case.DebtRate[$i] + $dealDebtOnly*$Case.DebtRate[$i]*[decimal]0.375
        }
        $pretax = $ebit - $interest
        $tax = $Case.MinTax[$i]
        if ($pretax -gt 0) {
            $calculatedTax = $pretax*$Case.Tax[$i]
            if ($calculatedTax -gt $tax) { $tax = $calculatedTax }
        }
        $netIncome = $pretax - $tax
        $netInvestment = $Case.Capex[$i] - $da + $Case.WC[$i]
        $netBorrowing = $lPath[$i]*$netInvestment
        $ownerCash = $netIncome + $da - $Case.Capex[$i] - $Case.WC[$i] + $netBorrowing
        $debt += $netBorrowing
        $discount *= ([decimal]1 + $DiscountRate)
        $pv += $ownerCash/$discount
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; EBIT=$ebit; Interest=$interest; Pretax=$pretax
            Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$Case.Capex[$i]; WC=$Case.WC[$i]
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            ClosingDebt=$debt; DF=$discount
        }
    }

    $terminalOwnerCash = [decimal]0
    $terminalValue = [decimal]0
    if ($Case.Stop -eq 0 -and $rows[9].OwnerCash -gt 0) {
        $revenue11 = $rows[9].Revenue*([decimal]1 + $g)
        $ebit11 = $revenue11*$Case.Margin[9]
        $da11 = $rows[9].DA*([decimal]1 + $g)
        $capex11 = $rows[9].Capex*([decimal]1 + $g)
        $wc11 = $rows[9].WC*([decimal]1 + $g)
        $netInvestment11 = $capex11 - $da11 + $wc11
        $netBorrowing11 = $lPath[9]*$netInvestment11
        $interest11 = $rows[9].ClosingDebt*$Case.DebtRate[9]
        $pretax11 = $ebit11 - $interest11
        $tax11 = $Case.MinTax[9]
        if ($pretax11 -gt 0) {
            $calculatedTax11 = $pretax11*$Case.Tax[9]
            if ($calculatedTax11 -gt $tax11) { $tax11 = $calculatedTax11 }
        }
        $terminalOwnerCash = $pretax11 - $tax11 + $da11 - $capex11 - $wc11 + $netBorrowing11
        if ($terminalOwnerCash -gt 0) { $terminalValue = $terminalOwnerCash/($DiscountRate - $g) }
    }

    $equityValue = $pv + $terminalValue/$rows[9].DF + $excess
    if ($Case.Deal) { $equityValue *= $existingOwnerShareBound }
    $unfloored = $equityValue/$shares
    $value = if ($unfloored -lt 0) { [decimal]0 } else { $unfloored }
    [pscustomobject]@{Value=$value; Unfloored=$unfloored; Rows=$rows; EquityValue=$equityValue}
}

function Rebase-HalfQuarter {
    param([decimal[]]$Quarterly,[decimal]$Annual2028)
    # P1: half Q4-26 + Q1-Q3-27 + half Q4-27.
    $p1 = [decimal]0.5*$Quarterly[0] + $Quarterly[1] + $Quarterly[2] + $Quarterly[3] + [decimal]0.5*$Quarterly[4]
    # P2: half Q4-27 + Q1-Q3-28 + half implied Q4-28.
    $q4_2028 = $Annual2028 - $Quarterly[5] - $Quarterly[6] - $Quarterly[7]
    $p2 = [decimal]0.5*$Quarterly[4] + $Quarterly[5] + $Quarterly[6] + $Quarterly[7] + [decimal]0.5*$q4_2028
    [pscustomobject]@{P1=$p1;P2=$p2;ImpliedQ4_2028=$q4_2028}
}

# MarketScreener consensus, retrieved 2026-11-15: Q4-26, Q1-Q4-27, Q1-Q3-28,
# plus FY2028. Its projected income-statement table labels USD millions.
$consRevenue = Rebase-HalfQuarter -Quarterly @([decimal]280.6,286.1,326.1,338.9,387.3,394.6,441.2,459.7) -Annual2028 ([decimal]1756)
$consEBIT = Rebase-HalfQuarter -Quarterly @([decimal]-26.29,-24.91,-16.16,-5.254,2.542,14.08,56.09,61.55) -Annual2028 ([decimal]157.7)
$consEBT = Rebase-HalfQuarter -Quarterly @([decimal]-23.06,-30.62,-21.24,-12.67,1.086,39.52,42.29,53.95) -Annual2028 ([decimal]79.06)
$consNI = Rebase-HalfQuarter -Quarterly @([decimal]-21.66,-35.21,-26.02,-18.67,-7.412,0.4125,17.73,24.12) -Annual2028 ([decimal]46.46)

$atPolicyRate = @{}
$at12 = @{}
$at15 = @{}
$at18 = @{}
$weighted = [ordered]@{Policy=[decimal]0;R12=[decimal]0;R15=[decimal]0;R18=[decimal]0}
$pwRevenue = @([decimal]0,[decimal]0)
$pwNI = @([decimal]0,[decimal]0)
foreach ($case in $cases) {
    $atPolicyRate[$case.ID] = Run-CompareCase $case $r
    $at12[$case.ID] = Run-CompareCase $case ([decimal]0.12)
    $at15[$case.ID] = Run-CompareCase $case ([decimal]0.15)
    $at18[$case.ID] = Run-CompareCase $case ([decimal]0.18)
    $weighted.Policy += $case.P*$atPolicyRate[$case.ID].Value
    $weighted.R12 += $case.P*$at12[$case.ID].Value
    $weighted.R15 += $case.P*$at15[$case.ID].Value
    $weighted.R18 += $case.P*$at18[$case.ID].Value
    for ($i=0; $i -lt 2; $i++) {
        $pwRevenue[$i] += $case.P*$atPolicyRate[$case.ID].Rows[$i].Revenue
        $pwNI[$i] += $case.P*$atPolicyRate[$case.ID].Rows[$i].NetIncome
    }
}

$i1 = $atPolicyRate['I1']
$consPeriod = @(
    [pscustomobject]@{Period='P1';Revenue=$consRevenue.P1;EBIT=$consEBIT.P1;EBT=$consEBT.P1;NI=$consNI.P1},
    [pscustomobject]@{Period='P2';Revenue=$consRevenue.P2;EBIT=$consEBIT.P2;EBT=$consEBT.P2;NI=$consNI.P2}
)

Write-Output 'VALUATION DATE FROM SHELL'
Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz'
Write-Output "`nCONSENSUS REBASE INPUT CHECKS"
'Series              P1          P2   implied Q4-28'
'Revenue     {0,11:N6} {1,11:N6} {2,15:N6}' -f $consRevenue.P1,$consRevenue.P2,$consRevenue.ImpliedQ4_2028
'EBIT        {0,11:N6} {1,11:N6} {2,15:N6}' -f $consEBIT.P1,$consEBIT.P2,$consEBIT.ImpliedQ4_2028
'EBT         {0,11:N6} {1,11:N6} {2,15:N6}' -f $consEBT.P1,$consEBT.P2,$consEBT.ImpliedQ4_2028
'Net income  {0,11:N6} {1,11:N6} {2,15:N6}' -f $consNI.P1,$consNI.P2,$consNI.ImpliedQ4_2028

Write-Output "`nCONSENSUS / MODEL COMPARISON (USD m; EPS on 691.848784m shares)"
'Period Series                    Revenue     Net income          EPS'
for ($i=0; $i -lt 2; $i++) {
    '{0}     Consensus             {1,11:N6} {2,14:N6} {3,12:N6}' -f $consPeriod[$i].Period,$consPeriod[$i].Revenue,$consPeriod[$i].NI,($consPeriod[$i].NI/$shares)
    '{0}     Probability-weighted  {1,11:N6} {2,14:N6} {3,12:N6}' -f $consPeriod[$i].Period,$pwRevenue[$i],$pwNI[$i],($pwNI[$i]/$shares)
    '{0}     I1 highest-prob.      {1,11:N6} {2,14:N6} {3,12:N6}' -f $consPeriod[$i].Period,$i1.Rows[$i].Revenue,$i1.Rows[$i].NetIncome,($i1.Rows[$i].NetIncome/$shares)
}

Write-Output "`nNET-INCOME GAP DECOMPOSITION: consensus minus I1"
'Period Gap          Basis      Nonop part     Tax part        Scale         Margin        Check'
for ($i=0; $i -lt 2; $i++) {
    $gap = $consPeriod[$i].NI - $i1.Rows[$i].NetIncome
    $i1NetMargin = $i1.Rows[$i].NetIncome/$i1.Rows[$i].Revenue
    $scale = ($consPeriod[$i].Revenue - $i1.Rows[$i].Revenue)*$i1NetMargin
    # Exact diagnostic bundle: difference in NI-minus-EBIT. It captures the
    # sources' differing net interest, one-off and tax bases, which the
    # aggregator does not disaggregate sufficiently to split further.
    $nonOperatingBasis = ($consPeriod[$i].EBT - $consPeriod[$i].EBIT) - ($i1.Rows[$i].Pretax - $i1.Rows[$i].EBIT)
    $taxBasis = ($consPeriod[$i].NI - $consPeriod[$i].EBT) - ($i1.Rows[$i].NetIncome - $i1.Rows[$i].Pretax)
    $basis = $nonOperatingBasis + $taxBasis
    $margin = $gap - $basis - $scale
    '{0} {1,12:N6} {2,12:N6} {3,14:N6} {4,12:N6} {5,12:N6} {6,12:N6} {7,12:N6}' -f $consPeriod[$i].Period,$gap,$basis,$nonOperatingBasis,$taxBasis,$scale,$margin,($basis+$scale+$margin)
}

Write-Output "`nOUTSIDE-METHOD RATE DIAGNOSTICS"
'Policy r={0:P6}, value={1:N6}' -f $r,$weighted.Policy
'BofA-reported r=12%, value={0:N6}, effect={1:N6}' -f $weighted.R12,($weighted.R12-$weighted.Policy)
'Evercore low r=15%, value={0:N6}, effect={1:N6}' -f $weighted.R15,($weighted.R15-$weighted.Policy)
'Evercore high r=18%, value={0:N6}, effect={1:N6}' -f $weighted.R18,($weighted.R18-$weighted.Policy)
'ID       12%-policy   15%-policy   18%-policy'
foreach ($case in $cases) {
    '{0} {1,15:N6} {2,12:N6} {3,12:N6}' -f $case.ID,($at12[$case.ID].Value-$atPolicyRate[$case.ID].Value),($at15[$case.ID].Value-$atPolicyRate[$case.ID].Value),($at18[$case.ID].Value-$atPolicyRate[$case.ID].Value)
}

$bestockShares = [decimal]586.24
$marketScreenerShares = [decimal]632.021
$bestockValue = $weighted.Policy*$shares/$bestockShares
$marketScreenerValue = $weighted.Policy*$shares/$marketScreenerShares
Write-Output "`nSHARE-COUNT DIAGNOSTICS"
'Run diluted shares={0:N6}m' -f $shares
'BeStock 586.240m denominator: value={0:N6}; effect={1:N6}' -f $bestockValue,($bestockValue-$weighted.Policy)
'MarketScreener 632.021m denominator: value={0:N6}; effect={1:N6}' -f $marketScreenerValue,($marketScreenerValue-$weighted.Policy)
'ID      BeStock effect   MarketScreener effect'
foreach ($case in $cases) {
    $beStockCaseValue = $atPolicyRate[$case.ID].Value*$shares/$bestockShares
    $marketScreenerCaseValue = $atPolicyRate[$case.ID].Value*$shares/$marketScreenerShares
    '{0} {1,18:N6} {2,21:N6}' -f $case.ID,($beStockCaseValue-$atPolicyRate[$case.ID].Value),($marketScreenerCaseValue-$atPolicyRate[$case.ID].Value)
}

Write-Output "`nOUTCOME VALUES RECHECK"
'ID Probability Value Weighted'
foreach ($case in $cases) {
    '{0} {1,11:N9} {2,11:N6} {3,11:N6}' -f $case.ID,$case.P,$atPolicyRate[$case.ID].Value,($case.P*$atPolicyRate[$case.ID].Value)
}
'Total {0,11:N9} {1,11} {2,11:N6}' -f (($cases | Measure-Object -Property P -Sum).Sum),'',$weighted.Policy
