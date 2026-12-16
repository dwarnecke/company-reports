param([switch]$Write)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1') # Only raw published model drivers, never its calculations.

# Independently transcribed opening Sep-26 balances, 2025/26 segment inputs, and discount sources. USD bn.
$balanceSheet = [ordered]@{
 Cash=4.162D; ShortInvest=3.213D; LongInvest=1.456D; Restricted=14.559D; Trade=.439D; Card=9.200D
 NetLoans=13.040D; Inventory=1.028D; OtherCurrent=1.204D; PPE=2.998D; Rou=2.932D; GoodwillIntangible=.183D
 DeferredTax=2.402D; OtherLong=.438D; Payable=6.231D; Customer=17.400D; CardsDue=5.629D; Wages=1.034D
 Taxes=1.221D; OtherCurrentDue=.564D; OtherLongDue=.436D; DeferredTaxDue=.385D; Lease=2.964D; Eq=8.200D
 DebtCurrent=6.909D; DebtLong=6.281D; Collateralized=4.164D; BillsCurrent=2.354D; BillsLong=.765D
}
$auditOpeningGross = 17.884D
$grossFY25 = 12.508D
$fy25Total = 28.893D
$fy25Commerce = 16.294D
$fy25Credit = 5.858D
$nine25 = @(11.316D, 4.811D, 4.007D)
$nine26 = @(16.771D, 6.283D, 6.710D)
$q3 = @(6.141D, 2.189D, 2.420D)
$decQ4 = @(6.970D, 2.480D, 2.400D)
$published = [ordered]@{A=3302.92D; B=5301.53D; C=613.76D; D=2207.38D; E=0.00D}
$sharesAudit = (50696802D + 50697106D - 50696994D)/1000000D
$rAudit = .0484D + .0462D
$gAudit = .035D
$excessAudit = 8.126D - 3.5D - 2.0D
$rateAudit = .0565D
$ordinaryTax = .325D
$litigationClaims = 49.054D
function Assert-Near([decimal]$a, [decimal]$b, [string]$note, [decimal]$tolerance = 0.000000001D) {
 if ([Math]::Abs($a-$b) -gt $tolerance) { throw "$note ($a compared with $b)" }
}
Assert-Near (121D/(1.10D*1.10D)) 100D 'Known discount case'
Assert-Near ($fy25Total - ($nine25[0]+$nine25[1]+$nine25[2])) 8.759D 'Q4 FY25 total'
Assert-Near ($fy25Commerce-$nine25[0]) 4.978D 'Q4 FY25 Commerce'
Assert-Near ($fy25Credit-$nine25[2]) 1.851D 'Q4 FY25 Credit'
Assert-Near ($fy25Total-$fy25Commerce-$fy25Credit-$nine25[1]) 1.930D 'Q4 FY25 remaining Fintech'
Assert-Near ($q3[0]+$q3[1]+$q3[2]) 10.750D 'Q3 2026 revenue'
Assert-Near ($fy25Total + ($nine26[0]+$nine26[1]+$nine26[2]) - ($nine25[0]+$nine25[1]+$nine25[2])) 38.523D 'TTM revenue'

$b = $balanceSheet
$loanLinked = $b.Collateralized + $b.BillsCurrent + $b.BillsLong
$financingDebt = $b.DebtCurrent + $b.DebtLong - $loanLinked
$investedSep = $b.Eq + $financingDebt - $excessAudit
$leverage = $financingDebt / $investedSep
$qFraction = 76D/92D
$stub = 16D/92D
$creditStep = (20.2D-$auditOpeningGross)*$qFraction
$revStep = (47.4D-43.0D)*$qFraction
$paymentStep = (300D-273.116D)*$qFraction
$openingGross = $auditOpeningGross+$creditStep
$startNetLoans = $b.NetLoans + .73D*$creditStep
$startTied = $loanLinked + .415D*$creditStep
$startNwc = $b.Trade+$b.Inventory+$b.OtherCurrent-$b.Payable-$b.Wages-$b.Taxes-$b.OtherCurrentDue + .026D*$revStep
$startSettle = $b.Restricted+$b.Card-$b.Customer-$b.CardsDue + .0025D*$paymentStep
$startFixed = $b.PPE+$b.GoodwillIntangible+(.49D-.31D)*$qFraction
$startLiquid = $b.Cash+$b.ShortInvest+$b.LongInvest-$excessAudit+.016D*$revStep
$staticNet = $b.DeferredTax+$b.OtherLong-$b.OtherLongDue-$b.DeferredTaxDue+$b.Rou-$b.Lease
$capital0 = $startLiquid+$startSettle+$startNwc+$startFixed+$staticNet+$startNetLoans-$startTied
$septemberAssets = $b.Cash+$b.ShortInvest+$b.LongInvest+$b.Restricted+$b.Trade+$b.Card+$b.NetLoans+$b.Inventory+$b.OtherCurrent+$b.PPE+$b.Rou+$b.GoodwillIntangible+$b.DeferredTax+$b.OtherLong
$septemberClaims = $b.Payable+$b.Wages+$b.Taxes+$b.OtherCurrentDue+$b.OtherLongDue+$b.DeferredTaxDue+$b.Lease+$b.Customer+$b.CardsDue+$b.DebtCurrent+$b.DebtLong
Assert-Near $septemberAssets 57.254D 'Assets from original filing'
Assert-Near $septemberClaims 49.054D 'Liabilities from original filing'
Assert-Near ($septemberAssets-$septemberClaims) $b.Eq 'Filed balance'

function Get-Interpolated($steps,[int]$year) {
 for ($j=1; $j -lt $steps.Count; $j++) {
  if ($year -le $steps[$j][0]) {
   $p = ([decimal]$year-[decimal]$steps[$j-1][0])/([decimal]$steps[$j][0]-[decimal]$steps[$j-1][0])
   return ,@(for ($k=0; $k -lt $steps[$j].Count; $k++) { (1D-$p)*[decimal]$steps[$j-1][$k]+$p*[decimal]$steps[$j][$k] })
  }
 }
 throw "No drivers for $year"
}
function Get-BrazilGmvWeight([int]$year) {
 $q = ([decimal]([math]::Min($year,10))-1D)/9D
 $weights = @(for ($i=0; $i -lt 4; $i++) { ($GeoFirst.Commerce[$i]*(1D-$q)+$GeoLater.Commerce[$i]*$q)*$GeoItemPrice[$i] })
 $marketWeights = @(for ($i=0; $i -lt 4; $i++) { $weights[$i]*$GeoServiceYield[$i] })
 $marketWeights[0]/($marketWeights[0]+$marketWeights[1]+$marketWeights[2]+$marketWeights[3])
}
function Invoke-Independent($case, [decimal]$discount, [bool]$fixStub, [bool]$freeze, [bool]$zeroBorrow, [bool]$freezeAll) {
 $debt=$financingDebt; $gross=$openingGross; $netCredit=$startNetLoans-$startTied; $ic=$capital0
 $lastRevenue=41.614D; $lastPayment=273.116D+$paymentStep; $equity=$ic-$debt
 $liquid=$startLiquid; $fixed=$startFixed; $coreNet=$startNwc; $settleNet=$startSettle
 $coreAsset=($b.Trade+$b.Inventory+$b.OtherCurrent)*(1D+$revStep/43D)
 $settleAsset=$b.Restricted+$b.Card+($b.Restricted+$b.Card)*$paymentStep/273.116D
 $rentAsset=$b.Rou; $lastCommerce=23.741D
 $staticAssets=$b.DeferredTax+$b.OtherLong; $staticOperatingLiabilities=$b.DeferredTaxDue+$b.OtherLongDue
 $pv=0D; $df=1D
 $debtFraction=$leverage
 if ($zeroBorrow) { $debtFraction=0D }
 $book = for ($y=1; $y -le $case.Years; $y++) {
  $v=Get-Interpolated $Volumes[$case.ID] $y
  $p=Get-Interpolated $Prices[$case.ID] $y
  $c=Get-Interpolated $Costs[$case.ID] $y
  $k=Get-Interpolated $Capital[$case.ID] $y
  $geo=Get-BrazilGmvWeight $y
  $s=[decimal]([Math]::Min(5,$y))/5D
  $creditAverage=($v[5]+$gross)/2D
  $gmv=$v[1]*$v[2]*$v[3]/1000D
  $payVolume=$v[4]
  $realization=$p[1]+(1D-$p[1])*$p[2]+$p[3]+$p[4]+$p[5]
  $retail=$gmv*$p[1]
  $commerce=$gmv*$realization
  $payments=$payVolume*$p[6]
  $credit=$creditAverage*$v[6]
  $levyFactor=1D
  $coveredGmv=$gmv
  if ($y -eq 1) {
   $before27GMV=$gmv*(1D-$stub*.32D)
   $before27TPV=$payVolume*(1D-$stub*.30D)
   $gmv=$before27GMV+$decQ4[0]/.266D*$stub
   $payVolume=$before27TPV+$decQ4[1]/.0335D*$stub
   $retail=$gmv*$p[1]
   $commerce=$gmv*$realization
   $payments=$payVolume*$p[6]
   $coveredGmv=$gmv
   if ($fixStub) {
    $coveredGmv=$before27GMV+$decQ4[0]*$stub/$realization
    $retail=$coveredGmv*$p[1]
    $commerce=$before27GMV*$realization+$decQ4[0]*$stub
    $payments=$before27TPV*$p[6]+$decQ4[1]*$stub
   }
   $fy27End=$v[5]+($v[5]-$openingGross)*16D/365D
   $credit=(20.2D+$fy27End)/2D*$v[6]*(1D-$stub*.29D)+$decQ4[2]*$stub
   $levyFactor=.70D
  }
  $revenue=$commerce+$payments+$credit
  $cide=$geo*$coveredGmv*((1D-$p[1])*$p[2]+$p[3])*.025D*$levyFactor
  $spend=$retail*$c[1]+$gmv*($c[2]+.0035D*$s)+$commerce*($c[3]+$c[4])+$payments*$c[5]+$creditAverage*($c[6]+$c[7])+$credit*$c[8]+$revenue*$k[1]+$cide
  $daRatio=$k[2]; $capexRatio=$k[3]; $wcRatio=$k[4]; $allowance=$k[5]; $tied=$k[6]; $liquidRatio=$k[7]
  $margin=1D-$spend/$revenue-$daRatio
  if ($y -eq $case.Freeze) { $held=@($margin,$daRatio,$capexRatio,$wcRatio,$allowance,$tied,$liquidRatio) }
  if ($freeze -and $y -gt $case.Freeze) {
   $margin,$daRatio,$capexRatio,$wcRatio=$held[0..3]
   if ($freezeAll) { $allowance,$tied,$liquidRatio=$held[4..6] }
  }
  $ebit=$margin*$revenue
  $pretax=$ebit-$debt*$rateAudit-$revenue*.004D
  $relief=0D
  if ($y -le 5) { $relief=[decimal]$TaxBenefit[$y-1] }
  $tax=[Math]::Max(0D,$pretax*$ordinaryTax-$relief)
  $earnings=$pretax-$tax
  $assetCredit=$v[5]*(1D-$allowance)
  $operatingCreditFunding=$v[5]*$tied
  $endingNetCredit=$assetCredit-$operatingCreditFunding
  $newLiquidity=($revenue-$lastRevenue)*$liquidRatio
  $newSettlement=($payVolume-$lastPayment)*.0025D
  $other=$endingNetCredit-$netCredit+$newLiquidity+$newSettlement
  $working=($revenue-$lastRevenue)*$wcRatio
  $da=$revenue*$daRatio
  $capex=$revenue*$capexRatio
  $investment=$capex-$da+$working+$other
  $finance=$debtFraction*$investment
  $fcfe=$earnings-$investment+$finance
  $df *= 1D+$discount
  $pv+=$fcfe/$df
  $gross=$v[5]; $netCredit=$endingNetCredit; $debt+=$finance; $equity+=$earnings-$fcfe; $ic+=$investment
  $liquid+=$newLiquidity; $fixed+=$capex-$da; $coreNet+=$working; $settleNet+=$newSettlement
  $coreAsset*=$revenue/$lastRevenue; $settleAsset*=$payVolume/$lastPayment; $rentAsset*=$commerce/$lastCommerce
  $assets=$liquid+$fixed+$coreAsset+$settleAsset+$rentAsset+$staticAssets+$assetCredit
  $operatingLiabilities=$coreAsset-$coreNet+$settleAsset-$settleNet+$rentAsset+($b.Lease-$b.Rou)+$staticOperatingLiabilities+$operatingCreditFunding
  Assert-Near ($ic-$debt) $equity "$($case.ID) P$y independent operating balance"
  Assert-Near ($assets-$operatingLiabilities-$debt) $equity "$($case.ID) P$y independent gross balance"
  [pscustomobject]@{ID=$case.ID; Year=$y; Commerce=$commerce; Payments=$payments; Credit=$credit; Revenue=$revenue; Growth=$revenue/$lastRevenue-1D; EBIT=$ebit; Margin=$margin; NetIncome=$earnings; DA=$da; Capex=$capex; WC=$working; Other=$other; NetInvestment=$investment; Borrowing=$finance; OwnerCash=$fcfe; Assets=$assets; OpLiab=$operatingLiabilities; Debt=$debt; Invested=$ic; Equity=$equity}
  $lastRevenue=$revenue; $lastPayment=$payVolume; $lastCommerce=$commerce
 }
 $end=$book[-1]
 $R=$discount
 if ($case.Moat) { $R=.14D }
 $terminalSales=$end.Revenue*(1D+$gAudit)
 $terminalEb=$terminalSales*$end.Margin
 $terminalNopat=$terminalEb*(1D-$ordinaryTax)
 $terminalNet=$gAudit*$terminalNopat/$R
 $terminalBorrow=$terminalNet*$debtFraction
 $terminalIncome=($terminalEb-$terminalSales*.004D-$debt*$rateAudit)*(1D-$ordinaryTax)
 $cashTerminal=$terminalIncome-$terminalNet+$terminalBorrow
 $tv=$cashTerminal/($discount-$gAudit)
 # Diagnostic of the mandated Gordon formula if a separate debt/interest path were imposed forever.
 $exactDebtTail=($debt-$terminalBorrow/$gAudit)*$rateAudit*(1D-$ordinaryTax)*(1D/($discount-$gAudit)-1D/$discount)
 $unfloored=($pv+$tv/$df+$excessAudit)*1000D/$sharesAudit
 [pscustomobject]@{ID=$case.ID; P=$case.P; Value=[Math]::Max(0D,$unfloored); Unfloored=$unfloored; Rows=$book; R=$R; NOPAT=$terminalNopat; TerminalSales=$terminalSales; TerminalIncome=$terminalIncome; TerminalInvestment=$terminalNet; TerminalBorrow=$terminalBorrow; TerminalCash=$cashTerminal; TerminalValue=$tv; DebtTailPV=$exactDebtTail/$df; Debt=$debt; SteadyDebt=$terminalBorrow/$gAudit; PVExplicit=$pv; PVTerminal=$tv/$df}
}

function Get-AuditE([decimal]$discount) {
 $realized=.95D*$b.Cash+$b.Restricted+.90D*($b.ShortInvest+$b.LongInvest)+.75D*$b.Card+.58D*$b.NetLoans+.58D*$b.Inventory+.55D*$b.PPE+.40D*$b.Rou+.75D*$b.Trade+.25D*($b.DeferredTax+$b.OtherLong+$b.OtherCurrent+$b.GoodwillIntangible)
 $net=$realized-$litigationClaims-1.2D
 [pscustomobject]@{ID='E'; P=.02D; Value=[Math]::Max(0D,$net/(1D+$discount)*1000D/$sharesAudit); Unfloored=$net/(1D+$discount)*1000D/$sharesAudit; Realized=$realized}
}

$original = @(foreach ($case in $Cases) { Invoke-Independent $case $rAudit $false $false $false $false }) + @(Get-AuditE $rAudit)
$anchored = @(foreach ($case in $Cases) { Invoke-Independent $case $rAudit $true $false $false $true }) + @(Get-AuditE $rAudit)
$schedule = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$reproducedRows = @($original | Where-Object { $_.ID -ne 'E' } | ForEach-Object Rows)
if ($schedule.Count -ne 70 -or $schedule.Count -ne $reproducedRows.Count) { throw 'Unexpected number of audited annual periods.' }
for ($j=0; $j -lt $schedule.Count; $j++) {
 $file=$schedule[$j]; $audit=$reproducedRows[$j]
 if ($file.ID -cne $audit.ID -or [int]$file.Year -ne $audit.Year) { throw 'Unexpected annual row order.' }
 foreach ($name in @('Commerce','Payments','Credit','Revenue','EBIT','Capex','WC','Other','NetInvestment','OwnerCash','Assets','OpLiab','Debt','Equity')) {
  Assert-Near ([decimal]$file.$name) $audit.$name "$($file.ID) P$($file.Year) $name"
 }
 Assert-Near ([decimal]$file.NI) $audit.NetIncome "$($file.ID) P$($file.Year) common income"
 Assert-Near ([decimal]$file.DandA) $audit.DA "$($file.ID) P$($file.Year) D&A"
 Assert-Near ([decimal]$file.Borrow) $audit.Borrowing "$($file.ID) P$($file.Year) borrowings"
}
$detail = @()
$terminalRows = @()
for ($i=0; $i -lt $original.Count; $i++) {
 $o=$original[$i]; $n=$anchored[$i]
 Assert-Near ([Math]::Round($o.Value,2)) $published[$o.ID] "$($o.ID) reproduction from drivers"
 if ($o.ID -eq 'E') {
  [pscustomobject]@{ID='E'; Published=$published.E; Rebuilt=$o.Value; Unfloored=$o.Unfloored; Corrected=$n.Value; Recovery=$o.Realized}
  continue
 }
 $case=$Cases[$i]
 $lo=Invoke-Independent $case ($rAudit-.01D) $true $false $false $true
 $hi=Invoke-Independent $case ($rAudit+.01D) $true $false $false $true
 $no=Invoke-Independent $case $rAudit $true $false $true $true
 $heldOriginal=Invoke-Independent $case $rAudit $false $true $false $false
 $held=Invoke-Independent $case $rAudit $true $true $false $true
 $detail += [pscustomobject]@{ID=$o.ID; Published=$published[$o.ID]; Rebuilt=$o.Value; Corrected=$n.Value; P=$n.P; P1=$n.Rows[0].Revenue; P1Pre=$o.Rows[0].Revenue; NI1=$n.Rows[0].NetIncome; P2=$n.Rows[1].Revenue; NI2=$n.Rows[1].NetIncome; P5=$n.Rows[4].Revenue; P10=$n.Rows[9].Revenue; Margin=$n.Rows[-1].Margin; Invest=$n.TerminalInvestment; NOPAT=$n.NOPAT; R=$n.R; Minus=$lo.Value; Plus=$hi.Value; NoBorrow=$no.Value; OldHeld=$heldOriginal.Value; Held=$held.Value; OldDebtTailPV=$o.DebtTailPV; Debt=$o.Debt; SteadyDebt=$o.SteadyDebt}
 $terminalRows += [pscustomobject]@{ID=$n.ID; P=$n.Rows[-1].Year + 1; Revenue=$n.TerminalSales; Income=$n.TerminalIncome; NOPAT=$n.NOPAT; Investment=$n.TerminalInvestment; Borrowing=$n.TerminalBorrow; OwnerCash=$n.TerminalCash; Value=$n.TerminalValue; PVExplicit=$n.PVExplicit; PVTerminal=$n.PVTerminal; PerShare=$n.Unfloored}
}
if ($Write) {
 $detail | Export-Csv (Join-Path $PSScriptRoot '03-refute-rebuilt-summary.csv') -NoTypeInformation
 $terminalRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
 $reproducedRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-rebuilt-original.csv') -NoTypeInformation
 $anchored | Where-Object { $_.ID -ne 'E' } | ForEach-Object Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-rebuilt-final.csv') -NoTypeInformation
}
$detail | Format-List
"r=$rAudit L=$leverage opening capital=$capital0 open gross=$openingGross shares(m)=$sharesAudit"
