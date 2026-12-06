# Yum China Holdings (YUMC) outcome DCF
# Valuation date: 2026-11-15
# Units: USD millions except per-share amounts and ratios

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function A([string]$Values) { @($Values.Split(',') | ForEach-Object { D $_.Trim() }) }
function Pct([decimal]$Value) { '{0:N2}%' -f ($Value * (D '100')) }
function Num([decimal]$Value) { '{0:N1}' -f $Value }
function PerShare([decimal]$Value) { '${0:N2}' -f $Value }

# Common inputs
$Treasury10Y = D '0.0515'              # Treasury, 2026-11-13
$ImpliedERP = D '0.0441'               # Damodaran, 2026-11-01
$Hurdle = $Treasury10Y + $ImpliedERP
$Shares = D '337.860'
$CashLikeExcess = D '1816'
$EquityInvestments = D '390'
$ExcessAssets = $CashLikeExcess + $EquityInvestments
$Debt0 = D '1549'
$TotalEquity = D '6096'
$InvestedCapital0 = $TotalEquity + $Debt0 - $ExcessAssets
$Leverage = $Debt0 / $InvestedCapital0

# TTM segment baselines through 2026-09-30
$KfcRevenue0 = D '9513'
$PhRevenue0 = D '2453'
$OtherRevenue0 = D '743'
$TaxRate = D '0.272'
$NciShare = D '0.052'
$InterestRates = A '0.018,0.030,0.038,0.038,0.038,0.038,0.038,0.038,0.038,0.038'
$Ends = @('2027-11-15','2028-11-15','2029-11-15','2030-11-15','2031-11-15','2032-11-15','2033-11-15','2034-11-15','2035-11-15','2036-11-15')

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [decimal]$TerminalGrowth,
        [decimal]$P1Q426, [decimal]$P1NineM27, [decimal]$P1Q427,
        [decimal[]]$KfcUnit, [decimal[]]$KfcSss, [decimal[]]$KfcCapture,
        [decimal[]]$PhUnit, [decimal[]]$PhSss, [decimal[]]$PhCapture,
        [decimal[]]$OtherGrowth,
        [decimal[]]$KfcMargin, [decimal[]]$PhMargin, [decimal[]]$OtherMargin, [decimal[]]$TargetOpMargin,
        [decimal[]]$DaRatio, [decimal[]]$CapexRatio, [decimal[]]$WcRatio, [decimal[]]$OtherReinvestRatio
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth
        P1Q426=$P1Q426; P1NineM27=$P1NineM27; P1Q427=$P1Q427
        KfcUnit=$KfcUnit; KfcSss=$KfcSss; KfcCapture=$KfcCapture
        PhUnit=$PhUnit; PhSss=$PhSss; PhCapture=$PhCapture
        OtherGrowth=$OtherGrowth
        KfcMargin=$KfcMargin; PhMargin=$PhMargin; OtherMargin=$OtherMargin; TargetOpMargin=$TargetOpMargin
        DaRatio=$DaRatio; CapexRatio=$CapexRatio; WcRatio=$WcRatio; OtherReinvestRatio=$OtherReinvestRatio
    }
}

$Outcomes = @(
    New-Outcome -Id 'W1' -Name 'Brand platform' -Probability (D '0.12') -TerminalGrowth (D '0.025') -P1Q426 (D '3100') -P1NineM27 (D '10304') -P1Q427 (D '3300') `
      -KfcUnit (A '0.075,0.090,0.085,0.075,0.065,0.055,0.047,0.040,0.035,0.032') `
      -KfcSss (A '0.010,0.020,0.022,0.022,0.020,0.018,0.016,0.014,0.012,0.010') `
      -KfcCapture (A '0.60,0.60,0.59,0.59,0.58,0.58,0.57,0.57,0.56,0.55') `
      -PhUnit (A '0.100,0.130,0.120,0.105,0.090,0.075,0.065,0.055,0.045,0.035') `
      -PhSss (A '0.010,0.025,0.028,0.027,0.025,0.022,0.018,0.015,0.012,0.010') `
      -PhCapture (A '0.62,0.62,0.61,0.61,0.60,0.60,0.59,0.59,0.58,0.57') `
      -OtherGrowth (A '0.120,0.110,0.100,0.090,0.080,0.070,0.060,0.050,0.040,0.035') `
      -KfcMargin (A '0.148,0.155,0.161,0.166,0.170,0.172,0.174,0.176,0.177,0.178') `
      -PhMargin (A '0.116,0.138,0.152,0.162,0.170,0.175,0.178,0.180,0.182,0.183') `
      -OtherMargin (A '-0.235,-0.210,-0.185,-0.165,-0.145,-0.130,-0.120,-0.110,-0.100,-0.090') `
      -TargetOpMargin (A '0.1200,0.1250,0.1290,0.1320,0.1342,0.1352,0.1362,0.1370,0.1377,0.1383') `
      -DaRatio (A '0.0365,0.0355,0.0345,0.0340,0.0340,0.0335,0.0330,0.0325,0.0320,0.0320') `
      -CapexRatio (A '0.05035,0.0480,0.0460,0.0440,0.0420,0.0410,0.0400,0.0390,0.0385,0.0380') `
      -WcRatio (A '0.0020,0.0020,0.0020,0.0020,0.0020,0.0018,0.0017,0.0016,0.0015,0.0015') `
      -OtherReinvestRatio (A '0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010')

    New-Outcome -Id 'W2' -Name 'White-space compounding' -Probability (D '0.38') -TerminalGrowth (D '0.025') -P1Q426 (D '3075') -P1NineM27 (D '10227.4') -P1Q427 (D '3250') `
      -KfcUnit (A '0.070,0.085,0.080,0.070,0.060,0.052,0.045,0.040,0.035,0.032') `
      -KfcSss (A '0.005,0.012,0.016,0.017,0.016,0.015,0.014,0.013,0.012,0.010') `
      -KfcCapture (A '0.60,0.60,0.59,0.59,0.58,0.58,0.57,0.57,0.56,0.55') `
      -PhUnit (A '0.095,0.125,0.115,0.100,0.085,0.070,0.060,0.050,0.040,0.035') `
      -PhSss (A '0.005,0.015,0.020,0.020,0.018,0.016,0.014,0.012,0.010,0.010') `
      -PhCapture (A '0.62,0.62,0.61,0.61,0.60,0.60,0.59,0.59,0.58,0.57') `
      -OtherGrowth (A '0.100,0.090,0.080,0.070,0.060,0.055,0.050,0.045,0.040,0.035') `
      -KfcMargin (A '0.148,0.152,0.155,0.157,0.159,0.160,0.161,0.162,0.163,0.164') `
      -PhMargin (A '0.115,0.130,0.143,0.152,0.159,0.162,0.164,0.166,0.167,0.168') `
      -OtherMargin (A '-0.235,-0.220,-0.205,-0.190,-0.180,-0.170,-0.165,-0.160,-0.155,-0.150') `
      -TargetOpMargin (A '0.1180,0.1200,0.1215,0.1230,0.1242,0.1250,0.1257,0.1262,0.1266,0.1270') `
      -DaRatio (A '0.0370,0.0360,0.0355,0.0350,0.0350,0.0345,0.0340,0.0335,0.0330,0.0330') `
      -CapexRatio (A '0.04913,0.0480,0.0465,0.0455,0.0450,0.0440,0.0430,0.0425,0.0420,0.0415') `
      -WcRatio (A '0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015') `
      -OtherReinvestRatio (A '0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005')

    New-Outcome -Id 'W3' -Name 'Value-volume balance' -Probability (D '0.28') -TerminalGrowth (D '0.020') -P1Q426 (D '3050') -P1NineM27 (D '10132.8') -P1Q427 (D '3150') `
      -KfcUnit (A '0.060,0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.035,0.030') `
      -KfcSss (A '0.000,0.003,0.005,0.007,0.008,0.009,0.010,0.010,0.010,0.010') `
      -KfcCapture (A '0.60,0.60,0.59,0.59,0.58,0.58,0.57,0.57,0.56,0.55') `
      -PhUnit (A '0.085,0.100,0.090,0.080,0.070,0.060,0.050,0.045,0.040,0.035') `
      -PhSss (A '0.000,0.005,0.007,0.008,0.009,0.010,0.010,0.010,0.010,0.010') `
      -PhCapture (A '0.62,0.62,0.61,0.61,0.60,0.60,0.59,0.59,0.58,0.57') `
      -OtherGrowth (A '0.070,0.060,0.050,0.045,0.040,0.035,0.030,0.030,0.028,0.025') `
      -KfcMargin (A '0.145,0.147,0.149,0.150,0.151,0.151,0.152,0.152,0.152,0.152') `
      -PhMargin (A '0.110,0.119,0.127,0.133,0.138,0.141,0.143,0.145,0.146,0.147') `
      -OtherMargin (A '-0.240,-0.230,-0.220,-0.210,-0.200,-0.195,-0.190,-0.185,-0.180,-0.175') `
      -TargetOpMargin (A '0.1080,0.1080,0.1085,0.1092,0.1100,0.1107,0.1113,0.1119,0.1124,0.1129') `
      -DaRatio (A '0.0372,0.0372,0.0370,0.0370,0.0370,0.0365,0.0360,0.0355,0.0350,0.0350') `
      -CapexRatio (A '0.04767,0.0480,0.0480,0.0480,0.0480,0.0475,0.0470,0.0460,0.0455,0.0450') `
      -WcRatio (A '0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015') `
      -OtherReinvestRatio (A '0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010')

    New-Outcome -Id 'W4' -Name 'Network saturation' -Probability (D '0.17') -TerminalGrowth (D '0.005') -P1Q426 (D '2950') -P1NineM27 (D '9940.3') -P1Q427 (D '3000') `
      -KfcUnit (A '0.040,0.035,0.025,0.015,0.010,0.008,0.008,0.010,0.012,0.012') `
      -KfcSss (A '-0.010,-0.012,-0.010,-0.005,0.000,0.002,0.004,0.005,0.005,0.005') `
      -KfcCapture (A '0.60,0.60,0.59,0.59,0.58,0.58,0.57,0.57,0.56,0.55') `
      -PhUnit (A '0.060,0.045,0.030,0.015,0.005,0.000,0.005,0.010,0.012,0.012') `
      -PhSss (A '-0.015,-0.015,-0.012,-0.008,-0.005,0.000,0.003,0.005,0.005,0.005') `
      -PhCapture (A '0.62,0.62,0.61,0.61,0.60,0.60,0.59,0.59,0.58,0.57') `
      -OtherGrowth (A '0.030,0.015,0.000,-0.010,-0.015,-0.010,0.000,0.005,0.010,0.010') `
      -KfcMargin (A '0.135,0.130,0.127,0.126,0.127,0.129,0.131,0.133,0.135,0.137') `
      -PhMargin (A '0.090,0.085,0.082,0.082,0.085,0.090,0.095,0.100,0.105,0.110') `
      -OtherMargin (A '-0.250,-0.260,-0.270,-0.270,-0.260,-0.250,-0.240,-0.230,-0.220,-0.210') `
      -TargetOpMargin (A '0.0920,0.0880,0.0850,0.0830,0.0845,0.0855,0.0865,0.0875,0.0883,0.0890') `
      -DaRatio (A '0.0387,0.0390,0.0395,0.0400,0.0400,0.0400,0.0395,0.0390,0.0385,0.0380') `
      -CapexRatio (A '0.04259,0.0440,0.0450,0.0460,0.0450,0.0440,0.0430,0.0420,0.0410,0.0400') `
      -WcRatio (A '-0.0005,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000') `
      -OtherReinvestRatio (A '0.0015,0.0020,0.0030,0.0040,0.0040,0.0035,0.0030,0.0025,0.0020,0.0020')

    New-Outcome -Id 'W5' -Name 'Brand displacement' -Probability (D '0.05') -TerminalGrowth (D '-0.010') -P1Q426 (D '2800') -P1NineM27 (D '9583.8') -P1Q427 (D '2700') `
      -KfcUnit (A '0.020,0.000,-0.020,-0.030,-0.035,-0.040,-0.040,-0.035,-0.030,-0.025') `
      -KfcSss (A '-0.040,-0.050,-0.060,-0.060,-0.055,-0.050,-0.045,-0.040,-0.035,-0.030') `
      -KfcCapture (A '0.60,0.60,0.59,0.59,0.58,0.58,0.57,0.57,0.56,0.55') `
      -PhUnit (A '0.030,0.000,-0.025,-0.040,-0.050,-0.055,-0.055,-0.050,-0.040,-0.030') `
      -PhSss (A '-0.060,-0.070,-0.080,-0.080,-0.075,-0.070,-0.065,-0.060,-0.055,-0.050') `
      -PhCapture (A '0.62,0.62,0.61,0.61,0.60,0.60,0.59,0.59,0.58,0.57') `
      -OtherGrowth (A '0.000,-0.030,-0.050,-0.060,-0.060,-0.050,-0.040,-0.030,-0.020,-0.010') `
      -KfcMargin (A '0.105,0.095,0.085,0.078,0.072,0.068,0.066,0.065,0.064,0.063') `
      -PhMargin (A '0.050,0.035,0.020,0.010,0.000,-0.005,-0.010,-0.010,-0.010,-0.010') `
      -OtherMargin (A '-0.270,-0.285,-0.300,-0.315,-0.330,-0.340,-0.340,-0.335,-0.330,-0.325') `
      -TargetOpMargin (A '0.0720,0.0650,0.0580,0.0530,0.0498,0.0470,0.0450,0.0440,0.0440,0.0444') `
      -DaRatio (A '0.0400,0.0410,0.0415,0.0420,0.0420,0.0415,0.0410,0.0400,0.0390,0.0380') `
      -CapexRatio (A '0.03851,0.0385,0.0382,0.0380,0.0380,0.0365,0.0350,0.0335,0.0325,0.0320') `
      -WcRatio (A '-0.0010,-0.0015,-0.0020,-0.0020,-0.0020,-0.0020,-0.0015,-0.0015,-0.0010,-0.0010') `
      -OtherReinvestRatio (A '0.0030,0.0040,0.0050,0.0060,0.0060,0.0060,0.0055,0.0050,0.0045,0.0040')
)

function Invoke-OutcomeModel {
    param([pscustomobject]$Outcome, [decimal]$Rate, [bool]$NoBorrowing=$false, [bool]$HoldPreFade=$false)

    [decimal]$kfc = $KfcRevenue0
    [decimal]$ph = $PhRevenue0
    [decimal]$other = $OtherRevenue0
    [decimal]$debt = $Debt0
    [decimal]$ic = $InvestedCapital0
    [decimal]$df = D '1'
    [decimal]$pvFlows = D '0'
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $j = if ($HoldPreFade -and $i -gt 4) { 4 } else { $i }
        [decimal]$kfcGrowth = ((D '1') + $Outcome.KfcSss[$j]) * ((D '1') + $Outcome.KfcUnit[$j] * $Outcome.KfcCapture[$j]) - (D '1')
        [decimal]$phGrowth = ((D '1') + $Outcome.PhSss[$j]) * ((D '1') + $Outcome.PhUnit[$j] * $Outcome.PhCapture[$j]) - (D '1')
        $kfc = $kfc * ((D '1') + $kfcGrowth)
        $ph = $ph * ((D '1') + $phGrowth)
        $other = $other * ((D '1') + $Outcome.OtherGrowth[$j])
        [decimal]$revenue = $kfc + $ph + $other
        if ($i -eq 0) {
            # Period 1 = 46/92 of Q4 2026 + 9M 2027 + 46/92 of Q4 2027.
            [decimal]$p1Target = ($Outcome.P1Q426 * (D '46') / (D '92')) + $Outcome.P1NineM27 + ($Outcome.P1Q427 * (D '46') / (D '92'))
            [decimal]$p1Scale = $p1Target / $revenue
            $kfc = $kfc * $p1Scale
            $ph = $ph * $p1Scale
            $other = $other * $p1Scale
            $revenue = $kfc + $ph + $other
        }
        [decimal]$rawSegmentOp = $kfc * $Outcome.KfcMargin[$j] + $ph * $Outcome.PhMargin[$j] + $other * $Outcome.OtherMargin[$j]
        [decimal]$segmentCalibration = ($revenue * $Outcome.TargetOpMargin[$j]) / $rawSegmentOp
        [decimal]$op = ($kfc * $Outcome.KfcMargin[$j] * $segmentCalibration) + ($ph * $Outcome.PhMargin[$j] * $segmentCalibration) + ($other * $Outcome.OtherMargin[$j] * $segmentCalibration)
        [decimal]$opMargin = $op / $revenue
        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * $InterestRates[$i]
        [decimal]$pretax = $op - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $TaxRate } else { D '0' }
        [decimal]$incomeWithNci = $pretax - $tax
        [decimal]$nci = if ($incomeWithNci -gt 0) { $incomeWithNci * $NciShare } else { D '0' }
        [decimal]$netIncomeCommon = $incomeWithNci - $nci
        [decimal]$da = $revenue * $Outcome.DaRatio[$j]
        [decimal]$capex = $revenue * $Outcome.CapexRatio[$j]
        [decimal]$wc = $revenue * $Outcome.WcRatio[$j]
        [decimal]$otherReinvest = $revenue * $Outcome.OtherReinvestRatio[$j]
        [decimal]$netInvestment = $capex - $da + $wc + $otherReinvest
        [decimal]$netBorrowing = if ($NoBorrowing) { D '0' } else { $Leverage * $netInvestment }
        [decimal]$ownerCash = $netIncomeCommon + $da - $capex - $wc - $otherReinvest + $netBorrowing
        $debt = $debt + $netBorrowing
        $ic = $ic + $netInvestment
        $df = $df * ((D '1') + $Rate)
        [decimal]$pv = $ownerCash / $df
        $pvFlows += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; End=$Ends[$i]; KfcUnit=$Outcome.KfcUnit[$j]; KfcSss=$Outcome.KfcSss[$j]; KfcGrowth=$kfcGrowth; KfcRevenue=$kfc
            PhUnit=$Outcome.PhUnit[$j]; PhSss=$Outcome.PhSss[$j]; PhGrowth=$phGrowth; PhRevenue=$ph; OtherRevenue=$other; Revenue=$revenue
            OperatingProfit=$op; OpMargin=$opMargin; OpeningDebt=$openingDebt; Interest=$interest; Tax=$tax; TaxRate=$TaxRate
            Nci=$nci; NetIncomeCommon=$netIncomeCommon; Da=$da; Capex=$capex; WcInvestment=$wc; OtherReinvestment=$otherReinvest
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue
            EndingDebt=$debt; EndingInvestedCapital=$ic; OperatingEquity=$ic-$debt; Leverage=$debt/$ic; DiscountFactor=$df; PvOwnerCash=$pv
        }
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * ((D '1') + $Outcome.TerminalGrowth)
    [decimal]$terminalOp = $terminalRevenue * $last.OpMargin
    [decimal]$terminalInterest = $last.EndingDebt * $InterestRates[9]
    [decimal]$terminalPretax = $terminalOp - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $TaxRate } else { D '0' }
    [decimal]$terminalIncomeWithNci = $terminalPretax - $terminalTax
    [decimal]$terminalNci = if ($terminalIncomeWithNci -gt 0) { $terminalIncomeWithNci * $NciShare } else { D '0' }
    [decimal]$terminalNetIncome = $terminalIncomeWithNci - $terminalNci
    [decimal]$terminalDa = $terminalRevenue * ($last.Da / $last.Revenue)
    [decimal]$terminalCapex = $terminalRevenue * ($last.Capex / $last.Revenue)
    [decimal]$terminalWc = $terminalRevenue * ($last.WcInvestment / $last.Revenue)
    [decimal]$terminalOther = $terminalRevenue * ($last.OtherReinvestment / $last.Revenue)
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    [decimal]$terminalNetBorrowing = if ($NoBorrowing) { D '0' } else { $Leverage * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($Rate - $Outcome.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$equityValue = $pvFlows + $pvTerminal + $ExcessAssets
    [decimal]$unfloored = $equityValue / $Shares
    [decimal]$perShare = if ($unfloored -lt 0) { D '0' } else { $unfloored }
    [decimal]$nopat10 = $last.OperatingProfit * ((D '1') - $TaxRate)
    [decimal]$nopat9 = $rows[8].OperatingProfit * ((D '1') - $TaxRate)
    [decimal]$terminalReinvestmentRate = if ($nopat10 -eq 0) { D '0' } else { $last.NetInvestment / $nopat10 }
    [decimal]$impliedRonic = if ($terminalReinvestmentRate -eq 0) { D '0' } else { $Outcome.TerminalGrowth / $terminalReinvestmentRate }
    [decimal]$incrementalReturn = if ($last.NetInvestment -eq 0) { D '0' } else { ($nopat10 - $nopat9) / $last.NetInvestment }
    [decimal]$avgIc = ($rows[8].EndingInvestedCapital + $last.EndingInvestedCapital) / (D '2')
    [decimal]$roic10 = $nopat10 / $avgIc

    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; PvFlows=$pvFlows; TerminalRevenue=$terminalRevenue; TerminalOp=$terminalOp; TerminalNetIncome=$terminalNetIncome
        TerminalDa=$terminalDa; TerminalCapex=$terminalCapex; TerminalWc=$terminalWc; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; EquityValue=$equityValue; UnflooredPerShare=$unfloored; PerShare=$perShare
        ReinvestmentRate=$terminalReinvestmentRate; ImpliedRonic=$impliedRonic; IncrementalReturn=$incrementalReturn; Roic10=$roic10
    }
}

$Results = @()
foreach ($o in $Outcomes) {
    $base = Invoke-OutcomeModel -Outcome $o -Rate $Hurdle
    $noDebtGrowth = Invoke-OutcomeModel -Outcome $o -Rate $Hurdle -NoBorrowing $true
    $minus100 = Invoke-OutcomeModel -Outcome $o -Rate ($Hurdle - (D '0.010'))
    $plus100 = Invoke-OutcomeModel -Outcome $o -Rate ($Hurdle + (D '0.010'))
    $preFade = Invoke-OutcomeModel -Outcome $o -Rate $Hurdle -HoldPreFade $true
    $Results += [pscustomobject]@{ Base=$base; NoBorrow=$noDebtGrowth; Minus100=$minus100; Plus100=$plus100; PreFade=$preFade }
}

$probabilitySum = ($Outcomes | Measure-Object -Property Probability -Sum).Sum
[decimal]$weightedValue = D '0'
foreach ($r in $Results) { $weightedValue += $r.Base.Outcome.Probability * $r.Base.PerShare }

"COMMON"
"Treasury10Y=$(Pct $Treasury10Y) ERP=$(Pct $ImpliedERP) r=$(Pct $Hurdle) shares=$(Num $Shares) excess=$(Num $ExcessAssets) IC0=$(Num $InvestedCapital0) debt0=$(Num $Debt0) L=$(Pct $Leverage) probabilitySum=$probabilitySum"
foreach ($r in $Results) {
    $b = $r.Base
    "`n$($b.Outcome.Id) $($b.Outcome.Name) probability=$(Pct $b.Outcome.Probability) g=$(Pct $b.Outcome.TerminalGrowth)"
    "P1 bridge: 46/92*Q4-26 $(Num $b.Outcome.P1Q426) + 9M27 $(Num $b.Outcome.P1NineM27) + 46/92*Q4-27 $(Num $b.Outcome.P1Q427) = $(Num $b.Rows[0].Revenue)"
    "Period|End|KFC unit|KFC SSS|KFC rev|PH unit|PH SSS|PH rev|Other rev|Revenue|OP|OP margin|Interest|Tax|NCI|NI common|D&A|Capex|WC inv|Other inv|Net borrow|Owner cash|OCF margin|End debt|End IC|Op equity|Leverage|PV OCF"
    foreach ($x in $b.Rows) {
        "$($x.Period)|$($x.End)|$(Pct $x.KfcUnit)|$(Pct $x.KfcSss)|$(Num $x.KfcRevenue)|$(Pct $x.PhUnit)|$(Pct $x.PhSss)|$(Num $x.PhRevenue)|$(Num $x.OtherRevenue)|$(Num $x.Revenue)|$(Num $x.OperatingProfit)|$(Pct $x.OpMargin)|$(Num $x.Interest)|$(Num $x.Tax)|$(Num $x.Nci)|$(Num $x.NetIncomeCommon)|$(Num $x.Da)|$(Num $x.Capex)|$(Num $x.WcInvestment)|$(Num $x.OtherReinvestment)|$(Num $x.NetBorrowing)|$(Num $x.OwnerCash)|$(Pct $x.OwnerCashMargin)|$(Num $x.EndingDebt)|$(Num $x.EndingInvestedCapital)|$(Num $x.OperatingEquity)|$(Pct $x.Leverage)|$(Num $x.PvOwnerCash)"
    }
    "Terminal revenue=$(Num $b.TerminalRevenue) margin=$(Pct ($b.TerminalOp/$b.TerminalRevenue)) DA=$(Num $b.TerminalDa) capex=$(Num $b.TerminalCapex) WC=$(Num $b.TerminalWc) other=$(Num $b.TerminalOther) netInv=$(Num $b.TerminalNetInvestment) NB=$(Num $b.TerminalNetBorrowing) OCF=$(Num $b.TerminalOwnerCash)"
    "PVflows=$(Num $b.PvFlows) PVterminal=$(Num $b.PvTerminal) excess=$(Num $ExcessAssets) equity=$(Num $b.EquityValue) perShare=$(PerShare $b.PerShare) unfloored=$(PerShare $b.UnflooredPerShare) noBorrow=$(PerShare $r.NoBorrow.PerShare) rate-100=$(PerShare $r.Minus100.PerShare) rate+100=$(PerShare $r.Plus100.PerShare) preFade=$(PerShare $r.PreFade.PerShare) reinvestRate=$(Pct $b.ReinvestmentRate) impliedRONIC=$(Pct $b.ImpliedRonic) incrReturn=$(Pct $b.IncrementalReturn) ROIC10=$(Pct $b.Roic10)"
}
"`nWeighted scenario value=$(PerShare $weightedValue)"
