# CRWV model-stage DCF. All currency amounts are USD billions unless noted.
# Valuation date: 2026-11-11. Period t ends t years after that date.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Externally fixed inputs.
[decimal]$Treasury10Y = 0.0498   # 2026-11-10 Daily Treasury Par Yield Curve Rate
[decimal]$ImpliedErp = 0.0441    # 2026-11-01 Damodaran TTM adjusted-payout ERP
[decimal]$R = $Treasury10Y + $ImpliedErp
[decimal]$SharesBn = 0.616370916
[decimal]$ExcessAssets = 2.184

# September 30, 2026 operating balance sheet.
# Operating assets = minimum cash 2.000 + restricted cash 2.282 + receivables 4.280
# + prepaids/other current 0.937 + PP&E 56.778 + ROU assets 18.922
# + intangibles 0.233 + goodwill 1.101 + other non-current 2.764 = 89.297.
# Non-interest operating liabilities = AP 2.928 + accrued 5.641 + deferred revenue 10.002
# + other current 2.015 + operating/finance leases 19.346 + deferred tax 0.332
# + other non-current 0.319 = 40.583.
[decimal]$OpeningInvestedCapital = 48.714
[decimal]$OpeningDebt = 46.873
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital

# Confirm decimal arithmetic before the model.
if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal addition test failed.' }
if (([decimal]10 / [decimal]4) -ne [decimal]2.5) { throw 'Decimal division test failed.' }

function D([double]$x) { return [decimal]$x }
function AbsD([decimal]$x) { if ($x -lt 0) { return -$x } return $x }

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [double[]]$Revenue, [double[]]$PlatformShare, [double[]]$OpMargin,
        [double[]]$DaRatio, [double[]]$CapexRatio, [double[]]$WcRatio,
        [double[]]$OtherRatio, [double[]]$InterestRate, [double[]]$TaxRate,
        [decimal]$G, [decimal]$TerminalMargin, [decimal]$TerminalRonic
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Revenue=$Revenue
        PlatformShare=$PlatformShare; OpMargin=$OpMargin; DaRatio=$DaRatio
        CapexRatio=$CapexRatio; WcRatio=$WcRatio; OtherRatio=$OtherRatio
        InterestRate=$InterestRate; TaxRate=$TaxRate; G=$G
        TerminalMargin=$TerminalMargin; TerminalRonic=$TerminalRonic
    }
}

$Outcomes = @()
$Outcomes += New-Outcome -Id 'P1' -Name 'Platform Flywheel' -Probability 0.17 `
      -Revenue @(27.700,42.000,55.000,66.000,75.000,82.500,89.100,94.450,99.170,103.140) `
      -PlatformShare @(0.06,0.09,0.12,0.15,0.18,0.20,0.22,0.23,0.24,0.25) `
      -OpMargin @(0.12,0.16,0.20,0.23,0.25,0.26,0.26,0.26,0.26,0.26) `
      -DaRatio @(0.379061,0.40,0.40,0.35,0.30,0.255,0.22,0.20,0.19,0.18) `
      -CapexRatio @(1.331047,0.714286,0.454545,0.333333,0.266667,0.230303,0.22,0.22,0.22,0.21) `
      -WcRatio @(-0.10,-0.06,-0.03,0.00,0.002,0.004,0.005,0.005,0.005,0.005) `
      -OtherRatio @(0.020,0.015,0.010,0.008,0.006,0.005,0.005,0.005,0.005,0.005) `
      -InterestRate @(0.088,0.084,0.080,0.076,0.073,0.071,0.070,0.070,0.070,0.070) `
      -TaxRate @(0,0,0,0,0.10,0.18,0.22,0.23,0.24,0.25) `
      -G 0.030 -TerminalMargin 0.25 -TerminalRonic $R

$Outcomes += New-Outcome -Id 'P2' -Name 'Fleet Harvest' -Probability 0.30 `
      -Revenue @(26.840,39.000,50.000,58.000,64.000,69.000,73.140,76.800,80.260,83.470) `
      -PlatformShare @(0.03,0.035,0.04,0.045,0.05,0.05,0.05,0.05,0.05,0.05) `
      -OpMargin @(0.10,0.14,0.17,0.19,0.20,0.21,0.215,0.22,0.22,0.22) `
      -DaRatio @(0.38,0.42,0.42,0.38,0.34,0.31,0.29,0.28,0.28,0.28) `
      -CapexRatio @(1.373696,0.769231,0.58,0.45,0.38,0.34,0.32,0.31,0.31,0.31) `
      -WcRatio @(-0.10,-0.05,-0.02,0,0,0,0,0,0,0) `
      -OtherRatio @(0.020,0.015,0.010,0.008,0.006,0.005,0.005,0.005,0.005,0.005) `
      -InterestRate @(0.088,0.085,0.082,0.080,0.078,0.077,0.076,0.075,0.075,0.075) `
      -TaxRate @(0,0,0,0,0.05,0.12,0.18,0.21,0.23,0.25) `
      -G 0.030 -TerminalMargin 0.21 -TerminalRonic 0.085

$Outcomes += New-Outcome -Id 'P3' -Name 'Capital Treadmill' -Probability 0.28 `
      -Revenue @(25.980,37.000,46.000,52.000,56.000,59.000,61.950,64.430,66.680,68.680) `
      -PlatformShare @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02) `
      -OpMargin @(0.08,0.11,0.13,0.14,0.15,0.17,0.185,0.195,0.195,0.195) `
      -DaRatio @(0.385,0.45,0.45,0.42,0.39,0.36,0.34,0.34,0.34,0.34) `
      -CapexRatio @(1.419169,0.972973,0.75,0.60,0.50,0.44,0.40,0.38,0.38,0.38) `
      -WcRatio @(-0.10,-0.04,-0.01,0,0,0,0,0,0,0) `
      -OtherRatio @(0.020,0.015,0.010,0.008,0.006,0.005,0.005,0.005,0.005,0.005) `
      -InterestRate @(0.088,0.087,0.086,0.085,0.085,0.085,0.085,0.085,0.085,0.085) `
      -TaxRate @(0,0,0,0,0,0,0,0,0,0) `
      -G 0.025 -TerminalMargin 0.185 -TerminalRonic 0.070

$Outcomes += New-Outcome -Id 'P4' -Name 'Capacity Mismatch' -Probability 0.17 `
      -Revenue @(21.670,25.000,24.000,22.000,21.000,21.000,21.420,21.850,22.290,22.740) `
      -PlatformShare @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02) `
      -OpMargin @(0.14,0.17,0.205,0.24,0.28,0.245,0.223,0.206,0.202,0.198) `
      -DaRatio @(0.415,0.43,0.42,0.40,0.35,0.30,0.27,0.25,0.25,0.25) `
      -CapexRatio @(1.183664,0.40,0.25,0.22,0.22,0.23,0.24,0.24,0.24,0.24) `
      -WcRatio @(-0.10,0.02,0.03,0.02,0.01,0,0,0,0,0) `
      -OtherRatio @(0.020,0.010,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005) `
      -InterestRate @(0.088,0.090,0.100,0.110,0.100,0.090,0.085,0.080,0.080,0.080) `
      -TaxRate @(0,0,0,0,0,0,0,0,0,0) `
      -G 0.020 -TerminalMargin 0.185 -TerminalRonic 0.060

function Invoke-OperatingDcf {
    param([object]$O, [bool]$ZeroBorrowing = $false, [decimal]$DiscountRate = $R)
    [decimal]$Debt = $OpeningDebt
    [decimal]$Ic = $OpeningInvestedCapital
    [decimal]$Df = 1
    [decimal]$Pv = 0
    $Rows = @()
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$Rev = D $O.Revenue[$i]
        [decimal]$Plat = $Rev * (D $O.PlatformShare[$i])
        [decimal]$Infra = $Rev - $Plat
        [decimal]$Ebit = $Rev * (D $O.OpMargin[$i])
        [decimal]$OpeningDebtHere = $Debt
        [decimal]$Interest = $OpeningDebtHere * (D $O.InterestRate[$i])
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * (D $O.TaxRate[$i]) } else { 0 }
        [decimal]$Ni = $Pretax - $Tax
        [decimal]$Da = $Rev * (D $O.DaRatio[$i])
        [decimal]$Capex = $Rev * (D $O.CapexRatio[$i])
        [decimal]$Wc = $Rev * (D $O.WcRatio[$i])
        [decimal]$Other = $Rev * (D $O.OtherRatio[$i])
        [decimal]$NetInv = $Capex - $Da + $Wc + $Other
        [decimal]$NetBorrow = if ($ZeroBorrowing) { 0 } else { $L * $NetInv }
        [decimal]$OwnerCash = $Ni + $Da - $Capex - $Wc - $Other + $NetBorrow
        $Ic += $NetInv
        $Debt += $NetBorrow
        $Df *= (1 + $DiscountRate)
        [decimal]$PvOc = $OwnerCash / $Df
        $Pv += $PvOc
        [decimal]$Growth = if ($i -eq 0) { 0 } else { ($Rev / (D $O.Revenue[$i-1])) - 1 }
        $Rows += [pscustomobject]@{
            Period=$i+1; EndDate=([datetime]'2026-11-11').AddYears($i+1).ToString('yyyy-MM-dd')
            Infrastructure=$Infra; Platform=$Plat; Revenue=$Rev; Growth=$Growth
            OpMargin=(D $O.OpMargin[$i]); Ebit=$Ebit; OpeningDebt=$OpeningDebtHere
            InterestRate=(D $O.InterestRate[$i]); Interest=$Interest; Pretax=$Pretax
            TaxRate=(D $O.TaxRate[$i]); Tax=$Tax; NetIncome=$Ni; Da=$Da; Capex=$Capex
            Wc=$Wc; Other=$Other; NetInvestment=$NetInv; NetBorrowing=$NetBorrow
            OwnerCash=$OwnerCash; EndIc=$Ic; EndDebt=$Debt; DiscountFactor=$Df; PvOwnerCash=$PvOc
        }
    }

    $Last = $Rows[-1]
    [decimal]$TRev = $Last.Revenue * (1 + $O.G)
    [decimal]$TEbit = $TRev * $O.TerminalMargin
    [decimal]$TNopat = $TEbit * (1 - [decimal]0.25)
    [decimal]$TReinvestRate = $O.G / $O.TerminalRonic
    [decimal]$TNetInv = $TNopat * $TReinvestRate
    [decimal]$TDa = $TRev * (D $O.DaRatio[9])
    [decimal]$TWc = $TRev * (D $O.WcRatio[9])
    [decimal]$TOther = $TRev * (D $O.OtherRatio[9])
    [decimal]$TCapex = $TNetInv + $TDa - $TWc - $TOther
    [decimal]$TNetBorrow = if ($ZeroBorrowing) { 0 } else { $L * $TNetInv }
    [decimal]$TInterest = $Last.EndDebt * (D $O.InterestRate[9])
    [decimal]$TPretax = $TEbit - $TInterest
    [decimal]$TTax = if ($TPretax -gt 0) { $TPretax * [decimal]0.25 } else { 0 }
    [decimal]$TNi = $TPretax - $TTax
    [decimal]$TOwnerCash = $TNi + $TDa - $TCapex - $TWc - $TOther + $TNetBorrow
    [decimal]$Tv = $TOwnerCash / ($DiscountRate - $O.G)
    [decimal]$PvTv = $Tv / $Last.DiscountFactor
    [decimal]$EquityUnfloored = $Pv + $PvTv + $ExcessAssets
    [decimal]$Equity = if ($EquityUnfloored -gt 0) { $EquityUnfloored } else { 0 }
    [decimal]$PerShare = $Equity / $SharesBn
    [decimal]$PerShareUnfloored = $EquityUnfloored / $SharesBn

    # Sensitivity in which period-10 operating ratios are held in the terminal year.
    [decimal]$PFMargin = D $O.OpMargin[9]
    [decimal]$PFEbit = $TRev * $PFMargin
    [decimal]$PFInterest = $Last.EndDebt * (D $O.InterestRate[9])
    [decimal]$PFPretax = $PFEbit - $PFInterest
    [decimal]$PFTax = if ($PFPretax -gt 0) { $PFPretax * (D $O.TaxRate[9]) } else { 0 }
    [decimal]$PFNi = $PFPretax - $PFTax
    [decimal]$PFDa = $TRev * (D $O.DaRatio[9])
    [decimal]$PFCapex = $TRev * (D $O.CapexRatio[9])
    [decimal]$PFWc = $TRev * (D $O.WcRatio[9])
    [decimal]$PFOther = $TRev * (D $O.OtherRatio[9])
    [decimal]$PFNetInv = $PFCapex - $PFDa + $PFWc + $PFOther
    [decimal]$PFNetBorrow = if ($ZeroBorrowing) { 0 } else { $L * $PFNetInv }
    [decimal]$PFOwnerCash = $PFNi + $PFDa - $PFCapex - $PFWc - $PFOther + $PFNetBorrow
    [decimal]$PFTv = $PFOwnerCash / ($DiscountRate - $O.G)
    [decimal]$PFEquity = $Pv + ($PFTv / $Last.DiscountFactor) + $ExcessAssets
    [decimal]$PFFloored = if ($PFEquity -gt 0) { $PFEquity } else { 0 }
    [decimal]$PFPerShare = $PFFloored / $SharesBn

    [decimal]$LastNopat = $Last.Ebit * (1-[decimal]0.25)
    [decimal]$BsRoic = $TNopat / ($Last.EndIc + $TNetInv)
    [pscustomobject]@{
        Outcome=$O; Rows=$Rows; PvExplicit=$Pv; TerminalRevenue=$TRev
        TerminalMargin=$O.TerminalMargin; TerminalEbit=$TEbit; TerminalNopat=$TNopat
        TerminalDa=$TDa; TerminalCapex=$TCapex; TerminalWc=$TWc
        TerminalOther=$TOther; TerminalNetInvestment=$TNetInv
        TerminalReinvestmentRate=$TReinvestRate; TerminalRonic=$O.TerminalRonic
        TerminalBsRoic=$BsRoic; TerminalNetBorrowing=$TNetBorrow
        TerminalNetIncome=$TNi; TerminalOwnerCash=$TOwnerCash; TerminalValue=$Tv
        PvTerminal=$PvTv; EquityUnfloored=$EquityUnfloored; Equity=$Equity
        PerShare=$PerShare; PerShareUnfloored=$PerShareUnfloored
        PreFadePerShare=$PFPerShare; PreFadeOwnerCash=$PFOwnerCash
    }
}

function Invoke-DistressDcf {
    param([decimal]$DiscountRate=$R, [bool]$ZeroBorrowing=$false)
    [decimal]$Debt=$OpeningDebt; [decimal]$Ic=$OpeningInvestedCapital; [decimal]$Df=1; [decimal]$Pv=0
    $Rows=@()
    [decimal[]]$Revenues=@(19.930,15.000)
    [decimal[]]$Margins=@(0.16,0.28)
    [decimal[]]$DaRatios=@(0.40,0.40)
    # Period 1 carries the still-future portion of 2026 guidance plus 15% of the 2027 revenue path.
    [decimal[]]$CapexRatios=@(0.33432,0.15)
    [decimal[]]$WcRatios=@(0.05,0.05)
    [decimal[]]$OtherRatios=@(0.005,0.005)
    [decimal[]]$IntRates=@(0.12,0.14)
    [decimal[]]$BorrowRatios=@(-0.20,-0.20)
    for($i=0;$i-lt 2;$i++){
      $rev=$Revenues[$i]; $ebit=$rev*$Margins[$i]; $openingDebtHere=$Debt
      $interest=$openingDebtHere*$IntRates[$i]; $pretax=$ebit-$interest; $tax=0; $ni=$pretax
      $da=$rev*$DaRatios[$i]; $capex=$rev*$CapexRatios[$i]; $wc=$rev*$WcRatios[$i]
      $other=$rev*$OtherRatios[$i]; $netInv=$capex-$da+$wc+$other
      $netBorrow=if($ZeroBorrowing){0}else{$rev*$BorrowRatios[$i]}; $oc=$ni+$da-$capex-$wc-$other+$netBorrow
      $Ic+=$netInv; $Debt+=$netBorrow; $Df*=1+$DiscountRate; $pvOc=$oc/$Df; $Pv+=$pvOc
      $Rows += [pscustomobject]@{Period=$i+1;EndDate=([datetime]'2026-11-11').AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$rev;OpMargin=$Margins[$i];Ebit=$ebit;OpeningDebt=$openingDebtHere;InterestRate=$IntRates[$i];Interest=$interest;Pretax=$pretax;Tax=$tax;NetIncome=$ni;Da=$da;Capex=$capex;Wc=$wc;Other=$other;NetInvestment=$netInv;NetBorrowing=$netBorrow;OwnerCash=$oc;EndIc=$Ic;EndDebt=$Debt;DiscountFactor=$Df;PvOwnerCash=$pvOc}
    }
    [decimal]$Recovery=0
    [decimal]$Unfloored=$Pv+$Recovery+$ExcessAssets
    [decimal]$Floored = if ($Unfloored -gt 0) { $Unfloored } else { 0 }
    [pscustomobject]@{Rows=$Rows;PvExplicit=$Pv;Recovery=$Recovery;EquityUnfloored=$Unfloored;Equity=$Floored;PerShare=$Floored/$SharesBn;PerShareUnfloored=$Unfloored/$SharesBn}
}

$Results=@{}
foreach($o in $Outcomes){
  $normal=Invoke-OperatingDcf $o
  $zero=Invoke-OperatingDcf $o $true
  $lowRate=Invoke-OperatingDcf $o $false ($R-[decimal]0.01)
  $highRate=Invoke-OperatingDcf $o $false ($R+[decimal]0.01)
  $Results[$o.Id]=[pscustomobject]@{Normal=$normal;Zero=$zero;LowRate=$lowRate;HighRate=$highRate}
}
$Distress=Invoke-DistressDcf
$DistressLow=Invoke-DistressDcf ($R-[decimal]0.01)
$DistressHigh=Invoke-DistressDcf ($R+[decimal]0.01)
$DistressZero=Invoke-DistressDcf $R $true

# Model integrity checks.
[decimal]$ProbabilityTotal=0.08
foreach($o in $Outcomes){
  $ProbabilityTotal += $o.Probability
  foreach($row in $Results[$o.Id].Normal.Rows){
    if ((AbsD (($row.Infrastructure+$row.Platform)-$row.Revenue)) -gt [decimal]0.0000001) { throw "$($o.Id) revenue split failed." }
    [decimal]$Bridge=$row.NetIncome+$row.Da-$row.Capex-$row.Wc-$row.Other+$row.NetBorrowing
    if ((AbsD ($Bridge-$row.OwnerCash)) -gt [decimal]0.0000001) { throw "$($o.Id) owner-cash bridge failed." }
  }
  if ($o.G -ge $R) { throw "$($o.Id) terminal growth is not below r." }
}
if ((AbsD ($ProbabilityTotal-[decimal]1)) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one.' }

function N([decimal]$x,[int]$d=3){ return $x.ToString("N$d") }
function P([decimal]$x,[int]$d=1){ return ($x*100).ToString("N$d")+'%' }

Write-Output "CONSTANTS"
Write-Output ("Treasury={0}; ERP={1}; r={2}; shares={3}bn; excess={4}bn; invested capital={5}bn; debt={6}bn; L={7}" -f (P $Treasury10Y 2),(P $ImpliedErp 2),(P $R 2),(N $SharesBn 6),(N $ExcessAssets),(N $OpeningInvestedCapital),(N $OpeningDebt),(P $L 4))

# Period-1 component check: remaining 51/92 of Q4 2026 plus 315/365 of calendar 2027.
[decimal]$Q4RevenueMid=4.836
[decimal]$Q4CapexMid=7.350
[decimal]$FutureQ4Revenue=$Q4RevenueMid*[decimal]51/[decimal]92
[decimal]$FutureQ4Capex=$Q4CapexMid*[decimal]51/[decimal]92
[decimal]$Q3RevenueRunRate=3.661*4
[decimal]$Q3CashCapexRunRate=9.441*4
[decimal]$Q3CompanyCapexRunRate=14.511*4
[decimal]$Q3DaRunRate=1.889*4
Write-Output "PERIOD 1 COMPONENT CHECK"
Write-Output ("Future Q4 revenue midpoint={0}; future Q4 capex midpoint={1}; Q3 annualized revenue={2}; Q3 annualized cash capex={3}; Q3 annualized company capex={4}; Q3 annualized D&A={5}" -f (N $FutureQ4Revenue),(N $FutureQ4Capex),(N $Q3RevenueRunRate),(N $Q3CashCapexRunRate),(N $Q3CompanyCapexRunRate),(N $Q3DaRunRate))
foreach($o in $Outcomes){
  [decimal]$Cy27Revenue=((D $o.Revenue[0])-$FutureQ4Revenue)*[decimal]365/[decimal]315
  [decimal]$Cy27Capex=((D $o.Revenue[0])*(D $o.CapexRatio[0])-$FutureQ4Capex)*[decimal]365/[decimal]315
  [decimal]$RevenueRunRateDeviation=(D $o.Revenue[0])/$Q3RevenueRunRate-1
  Write-Output ("{0}: selected period-1 revenue={1}; implied CY2027 revenue={2}; selected capex={3}; implied CY2027 capex={4}; revenue vs Q3 run rate={5}" -f $o.Id,(N (D $o.Revenue[0])),(N $Cy27Revenue),(N ((D $o.Revenue[0])*(D $o.CapexRatio[0]))),(N $Cy27Capex),(P $RevenueRunRateDeviation))
}
[decimal]$P5Cy27Revenue=([decimal]19.930-$FutureQ4Revenue)*[decimal]365/[decimal]315
[decimal]$P5Period1Capex=$Distress.Rows[0].Capex
[decimal]$P5Cy27Capex=($P5Period1Capex-$FutureQ4Capex)*[decimal]365/[decimal]315
Write-Output ("P5: selected period-1 revenue=19.930; implied CY2027 revenue={0}; selected capex={1}; implied CY2027 capex={2}; revenue vs Q3 run rate={3}" -f (N $P5Cy27Revenue),(N $P5Period1Capex),(N $P5Cy27Capex),(P ([decimal]19.930/$Q3RevenueRunRate-1)))
foreach($o in $Outcomes){
  $bundle=$Results[$o.Id]; $z=$bundle.Normal
  Write-Output ""
  Write-Output ("{0} {1}" -f $o.Id,$o.Name)
  Write-Output "Period|End|Infra rev|Platform rev|Revenue|Growth|Op margin|EBIT|Opening debt|Interest|Pretax|Tax|NI|D&A|Capex|WC inv|Other inv|Net inv|Net borrow|Owner cash|End IC|End debt|DF|PV owner cash"
  foreach($row in $z.Rows){
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}|{22}|{23}" -f $row.Period,$row.EndDate,(N $row.Infrastructure),(N $row.Platform),(N $row.Revenue),(P $row.Growth),(P $row.OpMargin),(N $row.Ebit),(N $row.OpeningDebt),(N $row.Interest),(N $row.Pretax),(N $row.Tax),(N $row.NetIncome),(N $row.Da),(N $row.Capex),(N $row.Wc),(N $row.Other),(N $row.NetInvestment),(N $row.NetBorrowing),(N $row.OwnerCash),(N $row.EndIc),(N $row.EndDebt),(N $row.DiscountFactor),(N $row.PvOwnerCash))
  }
  Write-Output ("Terminal: rev={0}; margin={1}; NI={2}; D&A={3}; capex={4}; WC={5}; other={6}; net investment={7}; reinvestment={8}; RONIC={9}; BS ROIC={10}; net borrowing={11}; owner cash={12}; TV={13}; PV TV={14}" -f (N $z.TerminalRevenue),(P $z.TerminalMargin),(N $z.TerminalNetIncome),(N $z.TerminalDa),(N $z.TerminalCapex),(N $z.TerminalWc),(N $z.TerminalOther),(N $z.TerminalNetInvestment),(P $z.TerminalReinvestmentRate),(P $z.TerminalRonic),(P $z.TerminalBsRoic),(N $z.TerminalNetBorrowing),(N $z.TerminalOwnerCash),(N $z.TerminalValue),(N $z.PvTerminal))
  Write-Output ("Valuation: PV explicit={0}; equity unfloored={1}; per share unfloored={2}; reported per share={3}; zero-borrow per share={4}; pre-fade per share={5}; r-100bp={6}; r+100bp={7}" -f (N $z.PvExplicit),(N $z.EquityUnfloored),(N $z.PerShareUnfloored 2),(N $z.PerShare 2),(N $bundle.Zero.PerShare 2),(N $z.PreFadePerShare 2),(N $bundle.LowRate.PerShare 2),(N $bundle.HighRate.PerShare 2))
}
Write-Output ""
Write-Output "P5 Debt Restructuring"
Write-Output "Period|End|Revenue|Op margin|EBIT|Opening debt|Interest|Pretax|NI|D&A|Capex|WC inv|Other inv|Net inv|Net borrow|Owner cash|End IC|End debt|DF|PV owner cash"
foreach($row in $Distress.Rows){
 Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}" -f $row.Period,$row.EndDate,(N $row.Revenue),(P $row.OpMargin),(N $row.Ebit),(N $row.OpeningDebt),(N $row.Interest),(N $row.Pretax),(N $row.NetIncome),(N $row.Da),(N $row.Capex),(N $row.Wc),(N $row.Other),(N $row.NetInvestment),(N $row.NetBorrowing),(N $row.OwnerCash),(N $row.EndIc),(N $row.EndDebt),(N $row.DiscountFactor),(N $row.PvOwnerCash))
}
Write-Output ("Valuation: PV explicit={0}; recovery={1}; equity unfloored={2}; per share unfloored={3}; reported per share={4}; zero-borrow per share={5}; r-100bp={6}; r+100bp={7}" -f (N $Distress.PvExplicit),(N $Distress.Recovery),(N $Distress.EquityUnfloored),(N $Distress.PerShareUnfloored 2),(N $Distress.PerShare 2),(N $DistressZero.PerShare 2),(N $DistressLow.PerShare 2),(N $DistressHigh.PerShare 2))

[decimal]$Weighted=0
[decimal]$WeightedLowRate=0
[decimal]$WeightedHighRate=0
foreach($o in $Outcomes){
  $Weighted += $o.Probability*$Results[$o.Id].Normal.PerShare
  $WeightedLowRate += $o.Probability*$Results[$o.Id].LowRate.PerShare
  $WeightedHighRate += $o.Probability*$Results[$o.Id].HighRate.PerShare
}
$Weighted += [decimal]0.08*$Distress.PerShare
$WeightedLowRate += [decimal]0.08*$DistressLow.PerShare
$WeightedHighRate += [decimal]0.08*$DistressHigh.PerShare
Write-Output ""
Write-Output ("Weighted scenario value per share={0}" -f (N $Weighted 2))
Write-Output ("Weighted r-100bp={0}; weighted r+100bp={1}" -f (N $WeightedLowRate 2),(N $WeightedHighRate 2))
