Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# AMD stage 03 model. Monetary amounts are USD millions except per-share values.
# All arithmetic is [decimal]. Discount factors are built by repeated multiplication.

# Constants and latest reported balance sheet (2026-09-26)
[decimal]$treasury10Y = 0.0515
[decimal]$impliedErp = 0.0441
[decimal]$r = $treasury10Y + $impliedErp
[decimal]$shares = 1665.087251
[decimal]$excessAssets = 6776
[decimal]$debtPrincipal = 7125
[decimal]$accountsReceivable = 9209
[decimal]$inventory = 11463
[decimal]$prepaids = 3023
[decimal]$accountsPayable = 7756
[decimal]$accruedLiabilities = 6231
[decimal]$otherCurrentLiabilities = 499
[decimal]$ppe = 3929
[decimal]$goodwill = 25470
[decimal]$intangibles = 15101
[decimal]$deferredTaxAssets = 821
[decimal]$otherNoncurrentAssets = 10020
[decimal]$longTermLeaseLiabilities = 1837
[decimal]$deferredTaxLiabilities = 295
[decimal]$otherLongTermLiabilities = 2726
[decimal]$openingNwc = $accountsReceivable + $inventory + $prepaids - $accountsPayable - $accruedLiabilities - $otherCurrentLiabilities
[decimal]$openingLongLivedCapital = $ppe + $goodwill + $intangibles + $deferredTaxAssets + $otherNoncurrentAssets - $longTermLeaseLiabilities - $deferredTaxLiabilities - $otherLongTermLiabilities
[decimal]$openingInvestedCapital = $openingNwc + $openingLongLivedCapital
[decimal]$L = $debtPrincipal / $openingInvestedCapital
[decimal]$ttmOperatingIncome = 8050
[decimal]$currentNormalizedNopat = $ttmOperatingIncome*(1-[decimal]0.16)
[decimal]$currentNormalizedOperatingReturn = $currentNormalizedNopat/$openingInvestedCapital

# Period-1 comparison bridge. The valuation date is approximately halfway through
# AMD's fourth quarter, so 50% of Q4 is treated as still future. AMD's "more than
# 80%" FY2027 statement is converted only into a lower-bound comparison marker.
[decimal]$nineMonth2026Revenue = 35166
[decimal]$q4RevenueGuidanceMidpoint = 17000
[decimal]$q4RemainingFraction = 0.50
[decimal]$fy2026GuidanceMidpoint = $nineMonth2026Revenue+$q4RevenueGuidanceMidpoint
[decimal]$fy2027ManagementFloor = $fy2026GuidanceMidpoint*(1+[decimal]0.80)
[decimal]$period1ManagementFloor = $q4RevenueGuidanceMidpoint*$q4RemainingFraction + $fy2027ManagementFloor*([decimal]10.5/[decimal]12)
[decimal]$q3RevenueAnnualized = 13377*4
[decimal]$q3GaapOperatingMargin = [decimal]2832/[decimal]13377
[decimal]$q3CapexAnnualized = 648*4
[decimal]$q3Depreciation = 666-427
[decimal]$q3AcquiredAmortization = 1629-1095
[decimal]$q3DandAAnnualized = ($q3Depreciation+$q3AcquiredAmortization)*4

# Weighted coupon on the current principal; later refinancing is held inside the
# range of AMD's August 2026 fixed-rate notes (4.600%-5.500%).
[decimal]$openingCoupon = (
    [decimal]625*[decimal]0.04319 + [decimal]1250*[decimal]0.046 + [decimal]750*[decimal]0.02375 + [decimal]1500*[decimal]0.05 +
    [decimal]500*[decimal]0.03924 + [decimal]1000*[decimal]0.0525 + [decimal]1000*[decimal]0.055 + [decimal]500*[decimal]0.04393
) / [decimal]7125
[decimal[]]$interestRates = @($openingCoupon,0.047,0.0485,0.050,0.051,0.052,0.0525,0.0525,0.0525,0.0525)

# Decimal-arithmetic smoke test required by the analytical policy.
[decimal]$known = [decimal]100 / [decimal]4 + [decimal]2
if ($known -ne 27) { throw 'Decimal arithmetic smoke test failed.' }
if ($r -ne 0.0956) { throw 'Rate addition recheck failed.' }
if ($openingNwc -ne 9209 -or $openingInvestedCapital -ne 59692) { throw 'Opening invested-capital recheck failed.' }

function D([string]$s) { return [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function Arr([string]$s) { return @($s.Split(',') | ForEach-Object { D $_ }) }
function F([decimal]$x) { return ('{0:N3}' -f $x) }
function P([decimal]$x) { return ('{0:P2}' -f $x) }

function New-Outcome {
    param(
        [string]$Id,[string]$Name,[decimal]$Probability,
        [decimal]$Dc1,[decimal]$Cg1,[decimal]$Emb1,
        [decimal[]]$DcGrowth,[decimal[]]$CgGrowth,[decimal[]]$EmbGrowth,
        [decimal[]]$OpMargin,[decimal[]]$TaxRate,[decimal[]]$CapexPct,
        [decimal[]]$DaPct,[decimal[]]$NwcPct,[decimal[]]$OtherPct,
        [decimal]$TerminalGrowth
    )
    foreach ($a in @($DcGrowth,$CgGrowth,$EmbGrowth)) { if ($a.Count -ne 9) { throw "$Id growth array must have 9 entries" } }
    foreach ($a in @($OpMargin,$TaxRate,$CapexPct,$DaPct,$NwcPct,$OtherPct)) { if ($a.Count -ne 10) { throw "$Id ratio array must have 10 entries" } }
    return [pscustomobject]@{Id=$Id;Name=$Name;Probability=$Probability;Dc1=$Dc1;Cg1=$Cg1;Emb1=$Emb1;
        DcGrowth=$DcGrowth;CgGrowth=$CgGrowth;EmbGrowth=$EmbGrowth;OpMargin=$OpMargin;TaxRate=$TaxRate;
        CapexPct=$CapexPct;DaPct=$DaPct;NwcPct=$NwcPct;OtherPct=$OtherPct;TerminalGrowth=$TerminalGrowth}
}

$taxCommon = Arr '0.13,0.14,0.15,0.15,0.16,0.16,0.16,0.16,0.16,0.16'
$outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Open platform' -Probability 0.30 -Dc1 76375 -Cg1 10200 -Emb1 5925 `
      -DcGrowth (Arr '0.35,0.25,0.18,0.14,0.11,0.09,0.07,0.055,0.045') -CgGrowth (Arr '0.02,0.03,0.04,0.04,0.04,0.04,0.04,0.035,0.03') -EmbGrowth (Arr '0.15,0.12,0.10,0.09,0.08,0.07,0.06,0.055,0.05') `
      -OpMargin (Arr '0.25,0.29,0.32,0.33,0.33,0.325,0.315,0.30,0.29,0.28') -TaxRate $taxCommon `
      -CapexPct (Arr '0.05,0.05,0.047,0.045,0.043,0.042,0.042,0.042,0.042,0.042') -DaPct (Arr '0.04,0.038,0.037,0.038,0.04,0.041,0.0415,0.042,0.042,0.042') `
      -NwcPct (Arr '0.19,0.185,0.18,0.175,0.17,0.165,0.16,0.155,0.15,0.15') -OtherPct (Arr '0.05,0.05,0.045,0.04,0.038,0.037,0.036,0.035,0.035,0.036') -TerminalGrowth 0.025),
    (New-Outcome -Id 'O2' -Name 'Co-designed supplier' -Probability 0.43 -Dc1 69375 -Cg1 10200 -Emb1 5925 `
      -DcGrowth (Arr '0.20,0.15,0.12,0.09,0.07,0.06,0.05,0.045,0.04') -CgGrowth (Arr '0.00,0.01,0.02,0.03,0.03,0.03,0.03,0.03,0.03') -EmbGrowth (Arr '0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.045,0.04') `
      -OpMargin (Arr '0.23,0.25,0.27,0.27,0.265,0.255,0.245,0.23,0.22,0.21') -TaxRate $taxCommon `
      -CapexPct (Arr '0.045,0.044,0.042,0.041,0.04,0.04,0.04,0.04,0.04,0.04') -DaPct (Arr '0.042,0.04,0.039,0.039,0.04,0.04,0.04,0.04,0.04,0.04') `
      -NwcPct (Arr '0.19,0.185,0.18,0.175,0.17,0.165,0.16,0.155,0.15,0.15') -OtherPct (Arr '0.045,0.04,0.037,0.035,0.034,0.034,0.034,0.034,0.035,0.035') -TerminalGrowth 0.025),
    (New-Outcome -Id 'O3' -Name 'Subsidized scale' -Probability 0.17 -Dc1 74625 -Cg1 10200 -Emb1 5925 `
      -DcGrowth (Arr '0.28,0.20,0.14,0.10,0.07,0.05,0.035,0.03,0.025') -CgGrowth (Arr '-0.02,0.00,0.01,0.02,0.025,0.03,0.03,0.03,0.03') -EmbGrowth (Arr '0.08,0.07,0.06,0.055,0.05,0.045,0.04,0.035,0.03') `
      -OpMargin (Arr '0.20,0.215,0.225,0.21,0.18,0.16,0.14,0.12,0.108,0.098') -TaxRate $taxCommon `
      -CapexPct (Arr '0.05,0.052,0.05,0.048,0.047,0.046,0.045,0.045,0.045,0.045') -DaPct (Arr '0.041,0.04,0.04,0.041,0.042,0.043,0.044,0.045,0.045,0.045') `
      -NwcPct (Arr '0.20,0.20,0.195,0.19,0.185,0.18,0.175,0.17,0.165,0.16') -OtherPct (Arr '0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.035,0.028,0.023') -TerminalGrowth 0.015),
    (New-Outcome -Id 'O4' -Name 'Platform displacement' -Probability 0.08 -Dc1 49250 -Cg1 10200 -Emb1 5925 `
      -DcGrowth (Arr '-0.25,-0.15,-0.08,-0.03,0.00,0.02,0.025,0.03,0.03') -CgGrowth (Arr '-0.03,-0.02,0.00,0.01,0.02,0.025,0.03,0.03,0.03') -EmbGrowth (Arr '0.03,0.03,0.035,0.04,0.04,0.04,0.04,0.04,0.04') `
      -OpMargin (Arr '0.10,0.04,0.02,0.04,0.065,0.08,0.095,0.105,0.115,0.12') -TaxRate $taxCommon `
      -CapexPct (Arr '0.035,0.03,0.028,0.028,0.03,0.032,0.034,0.035,0.035,0.035') -DaPct (Arr '0.055,0.055,0.052,0.048,0.044,0.04,0.037,0.035,0.035,0.035') `
      -NwcPct (Arr '0.18,0.17,0.16,0.15,0.145,0.14,0.14,0.14,0.14,0.14') -OtherPct (Arr '0.025,0.02,0.015,0.012,0.012,0.015,0.02,0.024,0.026,0.028') -TerminalGrowth 0.025)
)

if (($outcomes | ForEach-Object Probability | Measure-Object -Sum).Sum + 0.02 -ne 1) { throw 'Outcome probabilities do not sum to one.' }

function Get-Schedule {
    param([object]$Outcome,[decimal]$DiscountRate=$r,[bool]$UseBorrowing=$true)
    $rows = @()
    [decimal]$dc = $Outcome.Dc1; [decimal]$cg = $Outcome.Cg1; [decimal]$emb = $Outcome.Emb1
    [decimal]$priorNwc = $openingNwc; [decimal]$longCapital = $openingLongLivedCapital; [decimal]$debt = $debtPrincipal
    [decimal]$factor = 1; [decimal]$pv = 0
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) { $dc *= 1+$Outcome.DcGrowth[$i-1]; $cg *= 1+$Outcome.CgGrowth[$i-1]; $emb *= 1+$Outcome.EmbGrowth[$i-1] }
        [decimal]$revenue = $dc+$cg+$emb
        [decimal]$ebit = $revenue*$Outcome.OpMargin[$i]
        [decimal]$interest = $debt*$interestRates[$i]
        [decimal]$pretax = $ebit-$interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax*$Outcome.TaxRate[$i] } else { 0 }
        [decimal]$netIncome = $pretax-$tax
        [decimal]$da = $revenue*$Outcome.DaPct[$i]
        [decimal]$capex = $revenue*$Outcome.CapexPct[$i]
        [decimal]$nwc = $revenue*$Outcome.NwcPct[$i]
        [decimal]$wcInvestment = $nwc-$priorNwc
        [decimal]$otherReinvestment = $revenue*$Outcome.OtherPct[$i]
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$otherReinvestment
        [decimal]$netBorrowing = if ($UseBorrowing) { $L*$netInvestment } else { 0 }
        [decimal]$ownerCash = $netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing
        [decimal]$openingDebt = $debt
        $debt += $netBorrowing
        if ($debt -lt 0) { $netBorrowing -= $debt; $debt=0; $ownerCash=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing }
        $longCapital += $capex-$da+$otherReinvestment
        [decimal]$investedCapital = $nwc+$longCapital
        [decimal]$ownerCapital = $investedCapital-$debt
        $factor *= 1+$DiscountRate
        [decimal]$pvOwnerCash = $ownerCash/$factor
        $pv += $pvOwnerCash
        $rows += [pscustomobject]@{Period=$i+1;EndDate=(Get-Date '2026-11-15').AddYears($i+1).ToString('yyyy-MM-dd');DC=$dc;CG=$cg;Embedded=$emb;Revenue=$revenue;
            OpMargin=$Outcome.OpMargin[$i];EBIT=$ebit;OpeningDebt=$openingDebt;Interest=$interest;TaxRate=$Outcome.TaxRate[$i];Tax=$tax;NetIncome=$netIncome;
            DA=$da;Capex=$capex;NWC=$nwc;WCInvestment=$wcInvestment;OtherReinvestment=$otherReinvestment;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;
            OwnerCash=$ownerCash;OwnerCashMargin=$ownerCash/$revenue;LongLivedCapital=$longCapital;InvestedCapital=$investedCapital;Debt=$debt;OwnerCapital=$ownerCapital;
            DiscountFactor=$factor;PV=$pvOwnerCash}
        $priorNwc=$nwc
    }
    $last=$rows[-1]; [decimal]$g=$Outcome.TerminalGrowth; [decimal]$terminalRevenue=$last.Revenue*(1+$g)
    [decimal]$terminalEbit=$terminalRevenue*$Outcome.OpMargin[9]
    [decimal]$terminalInterest=$last.Debt*$interestRates[9]
    [decimal]$terminalPretax=$terminalEbit-$terminalInterest
    [decimal]$terminalTax=if($terminalPretax -gt 0){$terminalPretax*$Outcome.TaxRate[9]}else{0}
    [decimal]$terminalNi=$terminalPretax-$terminalTax
    [decimal]$terminalDa=$terminalRevenue*$Outcome.DaPct[9]
    [decimal]$terminalCapex=$terminalRevenue*$Outcome.CapexPct[9]
    [decimal]$terminalNwc=$terminalRevenue*$Outcome.NwcPct[9]
    [decimal]$terminalWcInvestment=$terminalNwc-$last.NWC
    [decimal]$terminalOther=$terminalRevenue*$Outcome.OtherPct[9]
    [decimal]$terminalNetInvestment=$terminalCapex-$terminalDa+$terminalWcInvestment+$terminalOther
    [decimal]$terminalNetBorrowing=if($UseBorrowing){$L*$terminalNetInvestment}else{0}
    [decimal]$terminalOwnerCash=$terminalNi+$terminalDa-$terminalCapex-$terminalWcInvestment-$terminalOther+$terminalNetBorrowing
    [decimal]$terminalValue=$terminalOwnerCash/($DiscountRate-$g)
    [decimal]$pvTerminal=$terminalValue/$last.DiscountFactor
    [decimal]$equityValue=$pv+$pvTerminal+$excessAssets
    [decimal]$nopat=$terminalEbit*(1-$Outcome.TaxRate[9])
    [decimal]$reinvestmentRate=$terminalNetInvestment/$nopat
    [decimal]$incrementalRonic=$g/$reinvestmentRate
    [decimal]$period10Nopat=$last.EBIT*(1-$Outcome.TaxRate[9])
    [decimal]$balanceSheetRonic=($nopat-$period10Nopat)/$terminalNetInvestment
    [decimal]$terminalInvestedCapital=$last.InvestedCapital+$terminalNetInvestment
    [decimal]$investedCapitalReturn=$nopat/$terminalInvestedCapital
    return [pscustomobject]@{Outcome=$Outcome;Rows=$rows;Terminal=[pscustomobject]@{Revenue=$terminalRevenue;Margin=$Outcome.OpMargin[9];DA=$terminalDa;Capex=$terminalCapex;NWC=$terminalNwc;WCInvestment=$terminalWcInvestment;Other=$terminalOther;NetInvestment=$terminalNetInvestment;NetBorrowing=$terminalNetBorrowing;OwnerCash=$terminalOwnerCash;Nopat=$nopat;ReinvestmentRate=$reinvestmentRate;IncrementalRonic=$incrementalRonic;BalanceSheetRonic=$balanceSheetRonic;InvestedCapital=$terminalInvestedCapital;InvestedCapitalReturn=$investedCapitalReturn;Growth=$g;Value=$terminalValue;PV=$pvTerminal};PVExplicit=$pv;EquityValue=$equityValue;PerShare=$equityValue/$shares}
}

function Get-NoFadeSensitivity {
    param([object]$BaseOutcome)
    # Period 7 is the last explicit high-growth economics before the final fade.
    # Hold each segment's P7 growth and all P7 ratios through P10 and perpetuity.
    [decimal]$heldDc=$BaseOutcome.DcGrowth[5]; [decimal]$heldCg=$BaseOutcome.CgGrowth[5]; [decimal]$heldEmb=$BaseOutcome.EmbGrowth[5]
    $dcg=@($BaseOutcome.DcGrowth[0..5])+@($heldDc,$heldDc,$heldDc)
    $cgg=@($BaseOutcome.CgGrowth[0..5])+@($heldCg,$heldCg,$heldCg)
    $emg=@($BaseOutcome.EmbGrowth[0..5])+@($heldEmb,$heldEmb,$heldEmb)
    $m=@($BaseOutcome.OpMargin[0..6])+@($BaseOutcome.OpMargin[6],$BaseOutcome.OpMargin[6],$BaseOutcome.OpMargin[6])
    $tr=@($BaseOutcome.TaxRate[0..6])+@($BaseOutcome.TaxRate[6],$BaseOutcome.TaxRate[6],$BaseOutcome.TaxRate[6])
    $cx=@($BaseOutcome.CapexPct[0..6])+@($BaseOutcome.CapexPct[6],$BaseOutcome.CapexPct[6],$BaseOutcome.CapexPct[6])
    $da=@($BaseOutcome.DaPct[0..6])+@($BaseOutcome.DaPct[6],$BaseOutcome.DaPct[6],$BaseOutcome.DaPct[6])
    $nw=@($BaseOutcome.NwcPct[0..6])+@($BaseOutcome.NwcPct[6],$BaseOutcome.NwcPct[6],$BaseOutcome.NwcPct[6])
    $ot=@($BaseOutcome.OtherPct[0..6])+@($BaseOutcome.OtherPct[6],$BaseOutcome.OtherPct[6],$BaseOutcome.OtherPct[6])
    $tmp=New-Outcome -Id $BaseOutcome.Id -Name $BaseOutcome.Name -Probability $BaseOutcome.Probability -Dc1 $BaseOutcome.Dc1 -Cg1 $BaseOutcome.Cg1 -Emb1 $BaseOutcome.Emb1 -DcGrowth $dcg -CgGrowth $cgg -EmbGrowth $emg -OpMargin $m -TaxRate $tr -CapexPct $cx -DaPct $da -NwcPct $nw -OtherPct $ot -TerminalGrowth 0.01
    $pre=Get-Schedule $tmp
    [decimal]$heldGrowth=($pre.Rows[-1].Revenue/$pre.Rows[-2].Revenue)-1
    $tmp.TerminalGrowth=$heldGrowth
    if($heldGrowth -ge $r){ throw "No-fade growth for $($BaseOutcome.Id) is not below r" }
    return Get-Schedule $tmp
}

$models=@()
foreach($o in $outcomes){
    $base=Get-Schedule $o
    $zero=Get-Schedule $o $r $false
    $low=Get-Schedule $o ($r-0.01)
    $high=Get-Schedule $o ($r+0.01)
    $nofade=Get-NoFadeSensitivity $o
    $models += [pscustomobject]@{Base=$base;ZeroBorrow=$zero;LowRate=$low;HighRate=$high;NoFade=$nofade}
}

# O5 liquidation/restructuring mechanism (USD millions). Operating invested capital
# is recovered at 60% for NWC and 5% for long-lived capital. Excess assets are used
# once. Central claims assume 50% of maximum guarantees and 25% of uncommenced lease
# payments crystallize, plus $2bn pre-event owner support. The common residual is floored.
[decimal]$o5NwcRecovery=$openingNwc*0.60
[decimal]$o5LongRecovery=$openingLongLivedCapital*0.05
[decimal]$o5Guarantees=8450*0.50
[decimal]$o5LeaseShortfall=13300*0.25
[decimal]$o5PreEventSupport=2000
[decimal]$o5Residual=$o5NwcRecovery+$o5LongRecovery+$excessAssets-$debtPrincipal-$o5Guarantees-$o5LeaseShortfall-$o5PreEventSupport
[decimal]$o5Pv=$o5Residual/(1+$r)
[decimal]$o5UnflooredPerShare=$o5Pv/$shares
[decimal]$o5PerShare=if($o5UnflooredPerShare -lt 0){0}else{$o5UnflooredPerShare}

Write-Output 'CONSTANTS'
Write-Output "Treasury10Y=$treasury10Y; ERP=$impliedErp; r=$r; Shares=$shares; ExcessAssets=$excessAssets"
Write-Output "OpeningNWC=$openingNwc; OpeningLongLivedCapital=$openingLongLivedCapital; InvestedCapital=$openingInvestedCapital; DebtPrincipal=$debtPrincipal; L=$L; WeightedCoupon=$openingCoupon"
Write-Output "TTMOperatingIncome=$ttmOperatingIncome; NormalizedNOPATat16pct=$currentNormalizedNopat; NormalizedNOPAToverOpeningIC=$currentNormalizedOperatingReturn"
Write-Output "Period1Comparison: FY2026GuideMid=$fy2026GuidanceMidpoint; FY2027MgmtFloor=$fy2027ManagementFloor; Period1MgmtFloor=$period1ManagementFloor; Q3RevenueAnnualized=$q3RevenueAnnualized; Q3GaapOpMargin=$q3GaapOperatingMargin; Q3CapexAnnualized=$q3CapexAnnualized; Q3DandAAnnualized=$q3DandAAnnualized"
Write-Output ''
foreach($m in $models){
    $b=$m.Base; Write-Output "$($b.Outcome.Id) $($b.Outcome.Name) probability=$($b.Outcome.Probability)"
    Write-Output ('P EndDate        DC        C+G   Embedded    Revenue   OpM%      EBIT  Interest     Tax       NI      D&A    Capex  WCinvest OtherReinv NetBorrow OwnerCash OCFM%     NWC   InvestedCap Debt')
    foreach($x in $b.Rows){
        Write-Output ('{0,2} {1} {2,9:N1} {3,9:N1} {4,9:N1} {5,10:N1} {6,6:P1} {7,9:N1} {8,9:N1} {9,8:N1} {10,9:N1} {11,8:N1} {12,8:N1} {13,9:N1} {14,10:N1} {15,9:N1} {16,9:N1} {17,6:P1} {18,8:N1} {19,11:N1} {20,8:N1}' -f $x.Period,$x.EndDate,$x.DC,$x.CG,$x.Embedded,$x.Revenue,$x.OpMargin,$x.EBIT,$x.Interest,$x.Tax,$x.NetIncome,$x.DA,$x.Capex,$x.WCInvestment,$x.OtherReinvestment,$x.NetBorrowing,$x.OwnerCash,$x.OwnerCashMargin,$x.NWC,$x.InvestedCapital,$x.Debt)
    }
    $t=$b.Terminal
    Write-Output "Terminal: Revenue=$(F $t.Revenue); Growth=$(P $t.Growth); Margin=$(P $t.Margin); DandA=$(F $t.DA); Capex=$(F $t.Capex); NWC=$(F $t.NWC); WCinvestment=$(F $t.WCInvestment); Other=$(F $t.Other); NetInvestment=$(F $t.NetInvestment); NetBorrowing=$(F $t.NetBorrowing); OwnerCash=$(F $t.OwnerCash)"
    Write-Output "Terminal checks: NOPAT=$(F $t.Nopat); ReinvestmentRate=$(P $t.ReinvestmentRate); g/Reinvestment=$(P $t.IncrementalRonic); DeltaNOPAT/DeltaIC=$(P $t.BalanceSheetRonic); InvestedCapital=$(F $t.InvestedCapital); NOPAT/IC=$(P $t.InvestedCapitalReturn); r=$(P $r)"
    Write-Output "Valuation: ExplicitPV=$(F $b.PVExplicit); TerminalPV=$(F $t.PV); ExcessAssets=$(F $excessAssets); EquityValue=$(F $b.EquityValue); PerShare=$(F $b.PerShare); ZeroBorrowPerShare=$(F $m.ZeroBorrow.PerShare); Rate-100bp=$(F $m.LowRate.PerShare); Rate+100bp=$(F $m.HighRate.PerShare); NoFadeP7=$(F $m.NoFade.PerShare)"
    Write-Output ''
}
Write-Output 'O5 Funding rupture probability=0.02'
Write-Output "NWC recovery=$o5NwcRecovery; Long-lived recovery=$o5LongRecovery; Excess assets=$excessAssets; Less debt=$debtPrincipal; Less guarantee claims=$o5Guarantees; Less lease shortfall=$o5LeaseShortfall; Less pre-event support=$o5PreEventSupport"
Write-Output "Residual=$o5Residual; PV=$o5Pv; UnflooredPerShare=$o5UnflooredPerShare; FlooredPerShare=$o5PerShare"
Write-Output ''
[decimal]$weighted=0; [decimal]$weightedZero=0
foreach($m in $models){$weighted += $m.Base.Outcome.Probability*$m.Base.PerShare; $weightedZero += $m.Base.Outcome.Probability*$m.ZeroBorrow.PerShare}
$weighted += 0.02*[decimal]$o5PerShare; $weightedZero += 0.02*[decimal]$o5PerShare
Write-Output "WeightedScenarioPerShare=$weighted; WeightedZeroBorrowPerShare=$weightedZero; ProbabilityCheck=$(($outcomes | ForEach-Object Probability | Measure-Object -Sum).Sum+0.02)"
