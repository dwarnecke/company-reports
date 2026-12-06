# Independent refutation-stage recalculation for Aurora Innovation, Inc. (AUR)
# Units: USD millions except per-share amounts and percentages.
# Inputs are stated here rather than imported from the model-stage script.
# All financial arithmetic is [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value,[Globalization.CultureInfo]::InvariantCulture) }
function DA([string[]]$Values) { @($Values | ForEach-Object { D $_ }) }

# Valuation and capital-structure inputs
[decimal]$Treasury10Y = 0.0491d
[decimal]$EquityRiskPremium = 0.0441d
[decimal]$BaseRate = $Treasury10Y + $EquityRiskPremium
[decimal]$LongGrowth = 0.035d
[decimal]$TaxRate = 0.25d
[decimal]$NolLimit = 0.80d
[decimal]$OpeningNol = 2688d
[decimal]$Shares = 2211.447857d
[decimal]$DebtShare = 0d
[decimal]$OpeningNwc = -69d
[decimal]$ExcessAssets = 734.54347826086956521739130435d
[decimal]$MoatSpread = 0.0568d

# Reported history used to re-derive the TTM baseline: FY2025 + 9M2026 - 9M2025.
# Ordering: revenue, operating income, net income, D&A, capex, SBC, R&D, CFO.
$FY2025 = DA @('3','-901','-816','30','31','188','745','-581')
$NineM2026 = DA @('6','-767','-727','18','92','160','609','-554')
$NineM2025 = DA @('2','-663','-610','17','23','140','551','-435')
[decimal]$FY2025CostOfRevenue = 17d
[decimal]$NineM2026CostOfRevenue = 21d
[decimal]$NineM2025CostOfRevenue = 11d
[decimal]$FY2025RouReduction = 28d
[decimal]$NineM2026RouReduction = 20d
[decimal]$NineM2025RouReduction = 21d
[decimal]$FY2025OtherAssetInvestment = 9d
[decimal]$NineM2026OtherAssetInvestment = 2d
[decimal]$NineM2025OtherAssetInvestment = 6d
[decimal]$FY2025OtherLiabilitySource = 67d
[decimal]$NineM2026OtherLiabilitySource = 2d
[decimal]$NineM2025OtherLiabilitySource = 46d
[decimal]$FY2025LeaseLiabilityInvestment = 29d
[decimal]$NineM2026LeaseLiabilityInvestment = 19d
[decimal]$NineM2025LeaseLiabilityInvestment = 21d

# Outcome inputs, independently keyed from the stated model schedules.
$Cases = @(
    [pscustomobject]@{
        Id='A'; Name='Scaled moat'; Probability=0.25d; HasMoat=$true
        TaaS=DA @('350','500','500','400','300','200','150','120','100','80')
        DaaS=DA @('350','1500','4000','8000','14000','21000','29000','36000','40000','41000')
        Programs=DA @('0','0','0','0','0','0','0','0','0','0'); ProgramRevenue=DA @('0','0','0','0','0','0','0','0','0','0')
        TaaSUnit=0.400d; TaaSGrowth=0.025d; DaaSUnit=0.2125d; DaaSGrowth=0.025d
        Margin=DA @('-3.00','-0.70','0','0.12','0.20','0.24','0.27','0.29','0.295','0.30')
        Sbc=DA @('190','180','170','160','150','150','160','175','190','210')
        Da=DA @('45','55','65','80','100','125','160','200','240','280')
        Capex=DA @('200','180','160','150','160','180','220','260','300','340')
        NwcRatio=DA @('0.020','0.020','0.020','0.020','0.020','0.025','0.025','0.025','0.025','0.025')
    },
    [pscustomobject]@{
        Id='B'; Name='Open competition'; Probability=0.35d; HasMoat=$false
        TaaS=DA @('300','450','450','400','300','220','160','120','90','70')
        DaaS=DA @('250','900','2200','4000','6500','9000','11500','13500','14500','14800')
        Programs=DA @('0','0','0','0','0','0','0','0','0','0'); ProgramRevenue=DA @('0','0','0','0','0','0','0','0','0','0')
        TaaSUnit=0.400d; TaaSGrowth=0.015d; DaaSUnit=0.2125d; DaaSGrowth=0.010d
        Margin=DA @('-4.00','-1.50','-0.40','-0.05','0.05','0.10','0.14','0.16','0.17','0.18')
        Sbc=DA @('190','180','160','145','130','120','115','110','105','100')
        Da=DA @('45','50','55','65','75','85','95','105','115','120')
        Capex=DA @('180','150','110','90','85','90','95','100','105','110')
        NwcRatio=DA @('0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020')
    },
    [pscustomobject]@{
        Id='C'; Name='Industrial reset'; Probability=0.20d; HasMoat=$false
        TaaS=DA @('160','180','150','100','60','30','20','15','10','5')
        DaaS=DA @('60','150','250','300','300','280','250','220','200','180')
        Programs=DA @('0','1','2','3','5','6','7','8','8','8'); ProgramRevenue=DA @('0','20','35','50','50','55','55','52.5','56.25','58.4')
        TaaSUnit=0.400d; TaaSGrowth=0.010d; DaaSUnit=0.2125d; DaaSGrowth=0.010d
        Margin=DA @('-9.00','-4.00','-1.50','-0.50','-0.10','0','0.04','0.07','0.09','0.10')
        Sbc=DA @('180','140','90','60','45','35','30','25','20','18')
        Da=DA @('40','42','40','35','30','27','25','23','22','21')
        Capex=DA @('100','50','30','25','20','18','16','15','15','15')
        NwcRatio=DA @('0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
    },
    [pscustomobject]@{
        Id='D'; Name='Safety reversal'; Probability=0.10d; HasMoat=$false
        TaaS=DA @('100','30','40','60','80','80','70','60','50','40')
        DaaS=DA @('20','10','30','80','180','350','550','700','760','775')
        Programs=DA @('0','1','2','3','3','4','5','6','6','6'); ProgramRevenue=DA @('0','10','10','10','15','15','15','15','16','16.56')
        TaaSUnit=0.380d; TaaSGrowth=0.010d; DaaSUnit=0.180d; DaaSGrowth=0.010d
        Margin=DA @('-18.00','-10.00','-5.00','-2.00','-0.80','-0.30','-0.05','0.02','0.04','0.05')
        Sbc=DA @('170','100','60','40','30','25','20','18','16','15')
        Da=DA @('35','32','28','24','22','20','19','18','18','18')
        Capex=DA @('60','25','15','12','10','10','10','10','10','10')
        NwcRatio=DA @('0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
    }
)

function Get-Revenue($Case) {
    $revenue = @()
    [decimal]$taasUnit = $Case.TaaSUnit
    [decimal]$daasUnit = $Case.DaaSUnit
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $taasUnit *= (1d + $Case.TaaSGrowth)
            $daasUnit *= (1d + $Case.DaaSGrowth)
        }
        $revenue += $Case.TaaS[$i]*$taasUnit + $Case.DaaS[$i]*$daasUnit + $Case.Programs[$i]*$Case.ProgramRevenue[$i]
    }
    $revenue
}

function Invoke-Recalculation($Case,[decimal]$Rate,[bool]$CorrectCostFloor,[bool]$HoldRatios,[decimal]$BorrowingShare) {
    $revenue = Get-Revenue $Case
    [decimal]$nol = $OpeningNol
    [decimal]$lastNwc = $OpeningNwc
    [decimal]$discountFactor = 1d
    [decimal]$pvCashFlows = 0d
    [decimal]$fixedAssets = 806d
    [decimal]$operatingEquity = 935d
    [decimal]$largestBalanceError = 0d
    $rows = @()

    [decimal]$p5CapexRatio = $Case.Capex[4] / $revenue[4]
    [decimal]$p5DaRatio = $Case.Da[4] / $revenue[4]
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$margin = $Case.Margin[$i]
        [decimal]$capex = $Case.Capex[$i]
        [decimal]$da = $Case.Da[$i]
        [decimal]$nwcRatio = $Case.NwcRatio[$i]
        if ($HoldRatios -and $i -ge 5) {
            $margin = $Case.Margin[4]
            $capex = $revenue[$i] * $p5CapexRatio
            $da = $revenue[$i] * $p5DaRatio
            $nwcRatio = $Case.NwcRatio[4]
        }

        [decimal]$opIncome = $revenue[$i] * $margin
        # Confirmed correction: non-disrupted A/B cannot fall below Q3's $260m
        # quarterly GAAP operating-cost run rate while management says R&D is
        # steady, SG&A rises, and commercial fleet cost is scaling. The floor
        # affects A periods 1-2 and B periods 1-3, then the modeled cost is higher.
        [decimal]$modeledOperatingCost = $revenue[$i] - $opIncome
        if ($CorrectCostFloor -and ($Case.Id -eq 'A' -or $Case.Id -eq 'B') -and $modeledOperatingCost -lt 1040d) {
            $opIncome = $revenue[$i] - 1040d
            $margin = $opIncome / $revenue[$i]
        }

        [decimal]$preTax = $opIncome
        [decimal]$cashTax = 0d
        if ($preTax -le 0d) {
            $nol -= $preTax
        } else {
            [decimal]$maxUse = $preTax * $NolLimit
            [decimal]$nolUse = if ($nol -lt $maxUse) { $nol } else { $maxUse }
            $cashTax = ($preTax - $nolUse) * $TaxRate
            $nol -= $nolUse
        }
        [decimal]$netIncome = $preTax - $cashTax
        [decimal]$nwc = $revenue[$i] * $nwcRatio
        [decimal]$nwcInvestment = $nwc - $lastNwc
        [decimal]$netInvestment = $capex - $da + $nwcInvestment
        [decimal]$borrowing = $BorrowingShare * $netInvestment
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $nwcInvestment + $borrowing

        # Independent roll-forward check: assets - liabilities - equity must be zero.
        $fixedAssets += $capex - $da
        [decimal]$currentAssets = if (0.05d*$revenue[$i] -gt 31d) { 0.05d*$revenue[$i] } else { 31d }
        [decimal]$currentLiabilities = $currentAssets - $nwc
        [decimal]$assets = 150d + $currentAssets + $fixedAssets + 81d + 55d
        [decimal]$liabilities = $currentLiabilities + 80d + 8d
        [decimal]$newEquity = $assets - $liabilities
        [decimal]$equityFromFlow = $operatingEquity + $netIncome - $ownerCashFlow + $borrowing
        [decimal]$balanceError = $newEquity - $equityFromFlow
        [decimal]$absError = if ($balanceError -lt 0d) { -$balanceError } else { $balanceError }
        if ($absError -gt $largestBalanceError) { $largestBalanceError = $absError }
        $operatingEquity = $newEquity

        $discountFactor /= (1d + $Rate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pv
        $rows += [pscustomobject]@{P=$i+1;Revenue=$revenue[$i];Margin=$margin;OpIncome=$opIncome;Tax=$cashTax;NetIncome=$netIncome;Capex=$capex;Da=$da;NwcInvestment=$nwcInvestment;OwnerCashFlow=$ownerCashFlow;Nol=$nol;Df=$discountFactor;Pv=$pv}
        $lastNwc = $nwc
    }

    [decimal]$returnOnNewCapital = if ($Case.HasMoat) { $Rate + $MoatSpread } else { $Rate }
    [decimal]$p11Revenue = $revenue[9] * (1d + $LongGrowth)
    [decimal]$p11Nopat = $p11Revenue * $rows[9].Margin * (1d - $TaxRate)
    [decimal]$p11NetInvestment = ($LongGrowth / $returnOnNewCapital) * $p11Nopat
    [decimal]$p11OwnerCashFlow = $p11Nopat - $p11NetInvestment + $BorrowingShare*$p11NetInvestment
    [decimal]$terminalValue = $p11OwnerCashFlow / ($Rate - $LongGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unfloored = ($pvCashFlows + $pvTerminal + $ExcessAssets) / $Shares
    [decimal]$floored = if ($unfloored -lt 0d) { 0d } else { $unfloored }
    [pscustomobject]@{Id=$Case.Id;Rows=$rows;PvCashFlows=$pvCashFlows;PvTerminal=$pvTerminal;P11Nopat=$p11Nopat;P11NetInvestment=$p11NetInvestment;TerminalValue=$terminalValue;Unfloored=$unfloored;PerShare=$floored;BalanceError=$largestBalanceError;R=$returnOnNewCapital}
}

# Known-value control before any valuation.
[decimal]$testDf = 1d
$testDf /= 1.10d
$testDf /= 1.10d
[decimal]$testPv = 100d*$testDf
[decimal]$testError = $testPv - 82.64462809917355371900826446d
if ($testError -lt 0d) { $testError = -$testError }
if ($testError -gt 0.00000000000000000000000001d) { throw "Known calculation failed" }
Write-Output ("KNOWN_CHECK={0:N12} PASS" -f $testPv)

$ttm = @()
for ($i=0; $i -lt $FY2025.Count; $i++) { $ttm += $FY2025[$i] + $NineM2026[$i] - $NineM2025[$i] }
[decimal]$ttmCostOfRevenue = $FY2025CostOfRevenue + $NineM2026CostOfRevenue - $NineM2025CostOfRevenue
[decimal]$ttmRouReduction = $FY2025RouReduction + $NineM2026RouReduction - $NineM2025RouReduction
[decimal]$fyOperatingWcInvestment = $FY2025OtherAssetInvestment - $FY2025OtherLiabilitySource
[decimal]$nineM2026OperatingWcInvestment = $NineM2026OtherAssetInvestment - $NineM2026OtherLiabilitySource
[decimal]$nineM2025OperatingWcInvestment = $NineM2025OtherAssetInvestment - $NineM2025OtherLiabilitySource
[decimal]$ttmOperatingWcInvestment = $fyOperatingWcInvestment + $nineM2026OperatingWcInvestment - $nineM2025OperatingWcInvestment
[decimal]$ttmWcIncludingLease = ($fyOperatingWcInvestment+$FY2025LeaseLiabilityInvestment) + ($nineM2026OperatingWcInvestment+$NineM2026LeaseLiabilityInvestment) - ($nineM2025OperatingWcInvestment+$NineM2025LeaseLiabilityInvestment)
[decimal]$ttmFreeCashFlow = $ttm[7] - $ttm[4]
Write-Output ("TTM revenue={0}; cost-revenue={1}; op-income={2}; net-income={3}; D&A={4}; ROU-reduction={5}; capex={6}; op-WC-invest={7}; WC-incl-lease={8}; SBC={9}; R&D={10}; other-reinvest=0; CFO={11}; FCF={12}" -f $ttm[0],$ttmCostOfRevenue,$ttm[1],$ttm[2],$ttm[3],$ttmRouReduction,$ttm[4],$ttmOperatingWcInvestment,$ttmWcIncludingLease,$ttm[5],$ttm[6],$ttm[7],$ttmFreeCashFlow)
[decimal]$probabilitySum = 0.10d
foreach ($case in $Cases) { $probabilitySum += $case.Probability }
Write-Output ("CONSTANTS r={0:P4}; probability-sum={1:N4}; excess={2:N6}; shares={3:N6}" -f $BaseRate,$probabilitySum,$ExcessAssets,$Shares)

[decimal]$originalWeighted = 0d
[decimal]$correctedWeighted = 0d
foreach ($case in $Cases) {
    $original = Invoke-Recalculation $case $BaseRate $false $false $DebtShare
    $corrected = Invoke-Recalculation $case $BaseRate $true $false $DebtShare
    $minus = Invoke-Recalculation $case ($BaseRate-0.01d) $true $false $DebtShare
    $plus = Invoke-Recalculation $case ($BaseRate+0.01d) $true $false $DebtShare
    $noBorrow = Invoke-Recalculation $case $BaseRate $true $false 0d
    $held = Invoke-Recalculation $case $BaseRate $true $true $DebtShare
    $originalWeighted += $case.Probability*$original.PerShare
    $correctedWeighted += $case.Probability*$corrected.PerShare
    Write-Output ("OUTCOME {0}: original={1:N8}; corrected={2:N8}; unfloored={3:N8}; delta={4:N8}; PV-OCF={5:N6}; PV-terminal={6:N6}; balance-max={7:N12}; P11-NOPAT={8:N6}; P11-net-invest={9:N6}; terminal={10:N6}" -f $case.Id,$original.PerShare,$corrected.PerShare,$corrected.Unfloored,($corrected.PerShare-$original.PerShare),$corrected.PvCashFlows,$corrected.PvTerminal,$corrected.BalanceError,$corrected.P11Nopat,$corrected.P11NetInvestment,$corrected.TerminalValue)
    Write-Output ("SENS {0}: minus100={1:N8}; plus100={2:N8}; no-borrow={3:N8}; pre-fade={4:N8}" -f $case.Id,$minus.PerShare,$plus.PerShare,$noBorrow.PerShare,$held.PerShare)
    if ($case.Id -eq 'A' -or $case.Id -eq 'B') {
        for ($j=0; $j -lt 10; $j++) {
            if ($original.Rows[$j].OpIncome -ne $corrected.Rows[$j].OpIncome) {
                Write-Output ("CORRECTION {0} P{1}: revenue={2:N6}; old-op-income={3:N6}; corrected-op-income={4:N6}; old-OCF={5:N6}; corrected-OCF={6:N6}; corrected-PV={7:N6}" -f $case.Id,($j+1),$corrected.Rows[$j].Revenue,$original.Rows[$j].OpIncome,$corrected.Rows[$j].OpIncome,$original.Rows[$j].OwnerCashFlow,$corrected.Rows[$j].OwnerCashFlow,$corrected.Rows[$j].Pv)
            }
        }
    }
}

# Outcome E recovery, recomputed independently.
[decimal]$failureRecovery = 150d + 17d + 189d*0.40d + (31d+55d)*0.50d - 211d - 250d
[decimal]$failurePv = $failureRecovery/(1d+$BaseRate)
[decimal]$failurePerShare = $failurePv/$Shares
[decimal]$failureFloored = if ($failurePerShare -lt 0d) { 0d } else { $failurePerShare }
$originalWeighted += 0.10d*$failureFloored
$correctedWeighted += 0.10d*$failureFloored
Write-Output ("OUTCOME E: failure-recovery={0:N6}; PV={1:N6}; unfloored/share={2:N8}; floored/share={3:N8}" -f $failureRecovery,$failurePv,$failurePerShare,$failureFloored)
Write-Output ("WEIGHTED original={0:N8}; corrected={1:N8}; change={2:N8}" -f $originalWeighted,$correctedWeighted,($correctedWeighted-$originalWeighted))
