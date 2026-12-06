# Independent refutation-stage recomputation of PayPal's baseline and valuation.
# USD millions except per-share values. All arithmetic is [decimal].

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- sourced inputs --------------------
[decimal]$Treasury10Y = 0.0491
[decimal]$Erp = 0.0441
[decimal]$R = $Treasury10Y + $Erp
[decimal]$Shares = 839.658
[decimal]$Tax = 0.21

# FY2025, 9M26 and 9M25 statement values.
$FY25 = [ordered]@{ Revenue=[decimal]33172; EBIT=[decimal]6065; NetIncome=[decimal]5233; DA=[decimal]963; Capex=[decimal]852; CFO=[decimal]6416; SbcExpense=[decimal]1084; SbcCashFlow=[decimal]1002 }
$M926 = [ordered]@{ Revenue=[decimal]25619; EBIT=[decimal]4317; NetIncome=[decimal]3290; DA=[decimal]735; Capex=[decimal]600; CFO=[decimal]4709; SbcExpense=[decimal]846; SbcCashFlow=[decimal]767 }
$M925 = [ordered]@{ Revenue=[decimal]24496; EBIT=[decimal]4554; NetIncome=[decimal]3796; DA=[decimal]729; Capex=[decimal]658; CFO=[decimal]4032; SbcExpense=[decimal]851; SbcCashFlow=[decimal]792 }

function Ttm([decimal]$fy, [decimal]$current, [decimal]$prior) { return $fy + $current - $prior }
$Ttm = [ordered]@{}
foreach ($key in $FY25.Keys) { $Ttm[$key] = Ttm $FY25[$key] $M926[$key] $M925[$key] }

# -------------------- capital and starting operating balance sheet --------------------
[decimal]$CashInvestments = 13337
[decimal]$StrategicInvestments = 1728
[decimal]$MinimumCash = 5000
[decimal]$OctoberMaturity = 1250
# The October 21 cover count is about 6.342m below the rounded September 30 count.
# Estimate the associated known post-balance-sheet cash use at the disclosed 9M26 average repurchase cost.
[decimal]$SeptemberShares = 837
[decimal]$October21Shares = 830.658298
[decimal]$Average2026RepurchaseCost = 47.78
[decimal]$KnownPostQuarterRepurchaseCash = ($SeptemberShares - $October21Shares) * $Average2026RepurchaseCost
[decimal]$ExcessAssetsBeforeBuybackRoll = $CashInvestments - $OctoberMaturity - $MinimumCash + $StrategicInvestments
[decimal]$ExcessAssets = $ExcessAssetsBeforeBuybackRoll - $KnownPostQuarterRepurchaseCash
[decimal]$DebtAtSeptember = 13472 + 11
[decimal]$BookEquity = 19483
[decimal]$L = $DebtAtSeptember / ($DebtAtSeptember + $BookEquity)
[decimal]$OpeningDebt = $DebtAtSeptember - $OctoberMaturity
[decimal]$OpeningNwc = -1742
[decimal]$OpeningCredit = 9305
[decimal]$OpeningPpe = 2481
[decimal]$Goodwill = 10968

# FY2026 revenue bridge.
[decimal]$Q425 = 8676
[decimal]$Q426Growth = 0.015
[decimal]$Q426 = $Q425 * (1 + $Q426Growth)
[decimal]$FY26 = 25619 + $Q426
[decimal]$Q426Annualized = $Q426 * 4
[decimal]$StubDays = 37
[decimal]$ForwardDays = 328
[decimal]$Days = 365

$FY26Seg = [ordered]@{ Checkout=$FY26*0.40; Consumer=$FY26*0.18; Payment=$FY26*0.42 }
$Q4RunSeg = [ordered]@{ Checkout=$Q426Annualized*0.40; Consumer=$Q426Annualized*0.18; Payment=$Q426Annualized*0.42 }
[decimal[]]$Interest = @(0.0425,0.0450,0.0475,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500)

$Cases = [ordered]@{
 A=[ordered]@{
  Name='Integrated renewal'; Probability=[decimal]0.25; G=[decimal]0.030; TerminalR=[decimal]0.150
  Checkout=[decimal[]]@(0.03,0.05,0.06,0.06,0.055,0.05,0.045,0.04,0.035,0.03)
  Consumer=[decimal[]]@(0.12,0.12,0.11,0.10,0.09,0.08,0.07,0.06,0.05,0.04)
  Payment=[decimal[]]@(0.08,0.09,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03)
  Margin=[decimal[]]@(0.180,0.190,0.200,0.210,0.220,0.2225,0.225,0.2275,0.230,0.230)
  Capex=[decimal[]]@(0.030,0.030,0.030,0.030,0.028,0.0275,0.027,0.0265,0.026,0.026)
  DA=[decimal[]]@(0.028,0.028,0.028,0.0275,0.027,0.0268,0.0266,0.0264,0.0262,0.026)
  WC=[decimal[]]@(0.010,0.010,0.010,0.010,0.010,0.009,0.008,0.007,0.006,0.005)
  Other=[decimal[]]@(0.030,0.030,0.030,0.030,0.030,0.028,0.026,0.024,0.022,0.020)
 }
 B=[ordered]@{
  Name='Infrastructure pivot'; Probability=[decimal]0.45; G=[decimal]0.025; TerminalR=[decimal]0.110
  Checkout=[decimal[]]@(-0.01,0.00,0.00,0.005,0.01,0.015,0.02,0.022,0.024,0.025)
  Consumer=[decimal[]]@(0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.03)
  Payment=[decimal[]]@(0.07,0.07,0.065,0.06,0.05,0.045,0.04,0.035,0.03,0.03)
  Margin=[decimal[]]@(0.170,0.175,0.180,0.185,0.190,0.192,0.194,0.196,0.198,0.200)
  Capex=[decimal[]]@(0.027,0.027,0.027,0.027,0.026,0.0255,0.025,0.0245,0.024,0.024)
  DA=[decimal[]]@(0.028,0.028,0.0275,0.027,0.0265,0.026,0.0255,0.025,0.0245,0.024)
  WC=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.0035,0.003,0.0025)
  Other=[decimal[]]@(0.020,0.020,0.020,0.020,0.020,0.019,0.018,0.017,0.016,0.015)
 }
 C=[ordered]@{
  Name='Ecosystem squeeze'; Probability=[decimal]0.25; G=[decimal]0.020; TerminalR=$R
  Checkout=[decimal[]]@(-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0.00,0.005,0.01,0.015)
  Consumer=[decimal[]]@(0.04,0.03,0.02,0.01,0.00,0.00,0.005,0.01,0.015,0.02)
  Payment=[decimal[]]@(0.02,0.01,0.00,-0.01,-0.01,0.00,0.005,0.01,0.015,0.02)
  Margin=[decimal[]]@(0.155,0.145,0.135,0.125,0.115,0.116,0.117,0.118,0.119,0.120)
  Capex=[decimal[]]@(0.023,0.023,0.023,0.023,0.0225,0.0225,0.022,0.022,0.022,0.022)
  DA=[decimal[]]@(0.028,0.028,0.027,0.026,0.025,0.0245,0.024,0.0235,0.023,0.023)
  WC=[decimal[]]@(0.0025,0.0025,0.0025,0.0025,0.0025,0.0020,0.0015,0.0010,0.0005,0.0000)
  Other=[decimal[]]@(0.005,0.005,0.005,0.0025,0.000,0.000,0.000,0.000,0.000,0.000)
 }
}

function DiscountFactor([decimal]$rate, [int]$period) {
 [decimal]$factor=1
 for($i=1;$i -le $period;$i++){ $factor *= (1+$rate) }
 return $factor
}
if ((DiscountFactor 0.10 2) -ne [decimal]1.21) { throw 'Known check failed' }

function Build-CalendarSegments([hashtable]$case) {
 $calendar = @()
 [decimal]$checkout=$FY26Seg.Checkout
 [decimal]$consumer=$FY26Seg.Consumer
 [decimal]$payment=$FY26Seg.Payment
 $calendar += [pscustomobject]@{Year=2026;Checkout=$checkout;Consumer=$consumer;Payment=$payment}
 for($i=0;$i -lt 10;$i++){
  $checkout *= (1+$case.Checkout[$i])
  $consumer *= (1+$case.Consumer[$i])
  $payment *= (1+$case.Payment[$i])
  $calendar += [pscustomobject]@{Year=(2027+$i);Checkout=$checkout;Consumer=$consumer;Payment=$payment}
 }
 return $calendar
}

function Run-Case {
 param([string]$Id,[decimal]$Rate=$R,[bool]$Borrow=$true,[bool]$PreFade=$false)
 $case=$Cases[$Id]
 [decimal]$terminalR=if($Id -eq 'C'){$Rate}else{$case.TerminalR}
 [decimal]$borrowShare=if($Borrow){$L}else{0}
 $cal=Build-CalendarSegments $case
 [decimal]$debt=$OpeningDebt
 [decimal]$priorRevenue=$FY26
 [decimal]$nwc=$OpeningNwc
 [decimal]$credit=$OpeningCredit
 [decimal]$ppe=$OpeningPpe
 [decimal]$pvTen=0
 [decimal]$maxBalanceError=0
 $rows=@()
 for($p=1;$p -le 10;$p++){
  $idx=$p-1
  if($p -eq 1){
   [decimal]$checkout=(($Q4RunSeg.Checkout*$StubDays)+($cal[1].Checkout*$ForwardDays))/$Days
   [decimal]$consumer=(($Q4RunSeg.Consumer*$StubDays)+($cal[1].Consumer*$ForwardDays))/$Days
   [decimal]$payment=(($Q4RunSeg.Payment*$StubDays)+($cal[1].Payment*$ForwardDays))/$Days
  } else {
   # Every valuation period straddles two fiscal/calendar years: 37 days of the earlier year, 328 of the later.
   [decimal]$checkout=(($cal[$idx].Checkout*$StubDays)+($cal[$idx+1].Checkout*$ForwardDays))/$Days
   [decimal]$consumer=(($cal[$idx].Consumer*$StubDays)+($cal[$idx+1].Consumer*$ForwardDays))/$Days
   [decimal]$payment=(($cal[$idx].Payment*$StubDays)+($cal[$idx+1].Payment*$ForwardDays))/$Days
  }
  [decimal]$revenue=$checkout+$consumer+$payment
  [decimal]$margin=$case.Margin[$idx]
  [decimal]$capexRatio=$case.Capex[$idx]
  [decimal]$daRatio=$case.DA[$idx]
  [decimal]$wcRatio=$case.WC[$idx]
  if($PreFade -and $p -gt 5){$margin=$case.Margin[4];$capexRatio=$case.Capex[4];$daRatio=$case.DA[4];$wcRatio=$case.WC[4]}
  [decimal]$ebit=$revenue*$margin
  [decimal]$interestExpense=$debt*$Interest[$idx]
  [decimal]$pretax=$ebit-$interestExpense
  [decimal]$taxExpense=if($pretax -gt 0){$pretax*$Tax}else{0}
  [decimal]$netIncome=$pretax-$taxExpense
  [decimal]$da=$revenue*$daRatio
  [decimal]$capex=$revenue*$capexRatio
  [decimal]$wcInvestment=($revenue-$priorRevenue)*$wcRatio
  [decimal]$otherInvestment=$revenue*$case.Other[$idx]
  [decimal]$netInvestment=$capex-$da+$wcInvestment+$otherInvestment
  [decimal]$netBorrow=$borrowShare*$netInvestment
  [decimal]$ownerCf=$netIncome-$netInvestment+$netBorrow
  [decimal]$df=DiscountFactor $Rate $p
  [decimal]$pv=$ownerCf/$df
  $pvTen+=$pv
  $debt+=$netBorrow;$nwc+=$wcInvestment;$credit+=$otherInvestment;$ppe+=($capex-$da)
  [decimal]$noa=$MinimumCash+$nwc+$credit+$ppe+$Goodwill
  [decimal]$ownerCapital=$noa-$debt
  [decimal]$balance=$noa-$debt-$ownerCapital
  [decimal]$absoluteBalance=if($balance -lt 0){-$balance}else{$balance}
  if($absoluteBalance -gt $maxBalanceError){$maxBalanceError=$absoluteBalance}
  $rows += [pscustomobject]@{P=$p;Revenue=$revenue;EBIT=$ebit;NetIncome=$netIncome;DA=$da;Capex=$capex;WC=$wcInvestment;Other=$otherInvestment;NetInvestment=$netInvestment;Borrow=$netBorrow;OwnerCF=$ownerCf;PV=$pv;NOA=$noa;Debt=$debt;OwnerCapital=$ownerCapital;Balance=$balance}
  $priorRevenue=$revenue
 }
 $last=$rows[-1]
 [decimal]$p11Revenue=$last.Revenue*(1+$case.G)
 [decimal]$p11Ebit=$p11Revenue*$case.Margin[9]
 if($PreFade){$p11Ebit=$p11Revenue*$case.Margin[4]}
 [decimal]$p11Nopat=$p11Ebit*(1-$Tax)
 [decimal]$p11Ni=($p11Ebit-($last.Debt*$Interest[9]))*(1-$Tax)
 [decimal]$p11Investment=($case.G/$terminalR)*$p11Nopat
 [decimal]$p11Borrow=$borrowShare*$p11Investment
 [decimal]$p11OwnerCf=$p11Ni-$p11Investment+$p11Borrow
 [decimal]$tv=$p11OwnerCf/($Rate-$case.G)
 [decimal]$pvTv=$tv/(DiscountFactor $Rate 10)
 [decimal]$equity=$pvTen+$pvTv+$ExcessAssets
 return [pscustomobject]@{Id=$Id;Rows=$rows;PV10=$pvTen;P11NOPAT=$p11Nopat;P11Investment=$p11Investment;P11OwnerCF=$p11OwnerCf;TV=$tv;PVTV=$pvTv;Equity=$equity;PerShare=$equity/$Shares;MaxBalanceError=$maxBalanceError;TerminalR=$terminalR}
}

function N2([decimal]$v){$v.ToString('0.00')}
function Pc([decimal]$v){($v*100).ToString('0.00')+'%'}

Write-Output "CHECK|factor=$(N2 (DiscountFactor 0.10 2))|r=$(Pc $R)|prob=$(N2 ($Cases.A.Probability+$Cases.B.Probability+$Cases.C.Probability+0.04+0.01))"
Write-Output "TTM|Revenue=$(N2 $Ttm.Revenue)|EBIT=$(N2 $Ttm.EBIT)|NI=$(N2 $Ttm.NetIncome)|DA=$(N2 $Ttm.DA)|Capex=$(N2 $Ttm.Capex)|CFO=$(N2 $Ttm.CFO)|SBCexpense=$(N2 $Ttm.SbcExpense)|SBCcashflow=$(N2 $Ttm.SbcCashFlow)"
Write-Output "CAPITAL|ExcessBeforeBuyback=$(N2 $ExcessAssetsBeforeBuybackRoll)|PostQuarterBuybackCash=$(N2 $KnownPostQuarterRepurchaseCash)|Excess=$(N2 $ExcessAssets)|L=$(Pc $L)|OpeningDebt=$(N2 $OpeningDebt)|Shares=$(N2 $Shares)"

$Results=[ordered]@{}
foreach($id in @('A','B','C')){
 $caseResult=Run-Case $id
 $Results[$id]=$caseResult
 $low=Run-Case $id ($R-0.01)
 $high=Run-Case $id ($R+0.01)
 $noBorrow=Run-Case $id $R $false
 $preFade=Run-Case $id $R $true $true
 Write-Output "CASE|$id|PerShare=$(N2 $caseResult.PerShare)|PV10=$(N2 $caseResult.PV10)|PVTV=$(N2 $caseResult.PVTV)|P11NOPAT=$(N2 $caseResult.P11NOPAT)|P11Inv=$(N2 $caseResult.P11Investment)|P11OwnerCF=$(N2 $caseResult.P11OwnerCF)|TV=$(N2 $caseResult.TV)|Equity=$(N2 $caseResult.Equity)|Balance=$(N2 $caseResult.MaxBalanceError)"
 Write-Output "SENS|$id|Low=$(N2 $low.PerShare)|High=$(N2 $high.PerShare)|NoBorrow=$(N2 $noBorrow.PerShare)|PreFade=$(N2 $preFade.PerShare)"
 foreach($row in $caseResult.Rows){Write-Output "ROW|$id|$($row.P)|Rev=$(N2 $row.Revenue)|NI=$(N2 $row.NetIncome)|NetInv=$(N2 $row.NetInvestment)|Borrow=$(N2 $row.Borrow)|OwnerCF=$(N2 $row.OwnerCF)|PV=$(N2 $row.PV)|NOA=$(N2 $row.NOA)|Debt=$(N2 $row.Debt)|Owner=$(N2 $row.OwnerCapital)|Bal=$(N2 $row.Balance)"}
}

[decimal]$DValue=$Results.B.PerShare
[decimal]$EUnflooredEquity=($ExcessAssets*0.50)+($OpeningCredit*0.60)+($OpeningPpe*0.10)+$OpeningNwc-$OpeningDebt-3000
[decimal]$EUnflooredPerShare=$EUnflooredEquity/$Shares
[decimal]$EValue=if($EUnflooredPerShare -gt 0){$EUnflooredPerShare}else{0}
[decimal]$Weighted=($Results.A.PerShare*0.25)+($Results.B.PerShare*0.45)+($Results.C.PerShare*0.25)+($DValue*0.04)+($EValue*0.01)
Write-Output "OUTCOME|A=$(N2 $Results.A.PerShare)|B=$(N2 $Results.B.PerShare)|C=$(N2 $Results.C.PerShare)|D=$(N2 $DValue)|EUnfloored=$(N2 $EUnflooredPerShare)|E=$(N2 $EValue)|Weighted=$(N2 $Weighted)"
