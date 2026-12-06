$ErrorActionPreference = 'Stop'

# Stage 05 comparison calculations for ServiceNow.
# USD millions except per-share values; decimal percentages; periods end on
# November 9. Reuse the independently rebuilt, corrected Stage 04 schedules.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function D([string]$x) { [decimal]$x }
function Fmt([decimal]$x) { '{0:N3}' -f $x }
function Dollar([decimal]$x) { '$' + ('{0:N4}' -f $x) }
function Signed([decimal]$x) { '{0:+0.0000;-0.0000;0.0000}' -f $x }

$decimalTest=(D '1')/(D '8')
Write-Output "Decimal test 1/8=$decimalTest"

# Outside consensus inputs as published on a fiscal-calendar basis.
# Simply Wall St: revenue and 'earnings' (definition not stated; historical
# earnings match filed GAAP net income). Tenet/InsiderStreet: Street-basis EPS.
$fy26Revenue=D '16234'; $fy27Revenue=D '19263'; $fy28Revenue=D '22782'
$fy26GaapLikeNi=D '1470'; $fy27GaapLikeNi=D '2263'; $fy28GaapLikeNi=D '3349'
$fy26StreetEps=D '3.95'; $fy27StreetEps=D '4.80'; $fy28StreetEps=D '5.87'

# Calendar-day rebase to Nov. 10-Nov. 9 valuation periods.
$p1Fy26=(D '52')/(D '365'); $p1Fy27=(D '313')/(D '365')
$p2Fy27=(D '52')/(D '365'); $p2Fy28=(D '314')/(D '366')
function Rebase([decimal]$a,[decimal]$b,[decimal]$fa,[decimal]$fb) { $a*$fa+$b*$fb }

$consensus=[ordered]@{}
$consensus.P1Revenue=Rebase $fy26Revenue $fy27Revenue $p1Fy26 $p1Fy27
$consensus.P2Revenue=Rebase $fy27Revenue $fy28Revenue $p2Fy27 $p2Fy28
$consensus.P1GaapLikeNi=Rebase $fy26GaapLikeNi $fy27GaapLikeNi $p1Fy26 $p1Fy27
$consensus.P2GaapLikeNi=Rebase $fy27GaapLikeNi $fy28GaapLikeNi $p2Fy27 $p2Fy28
$consensus.P1StreetEps=Rebase $fy26StreetEps $fy27StreetEps $p1Fy26 $p1Fy27
$consensus.P2StreetEps=Rebase $fy27StreetEps $fy28StreetEps $p2Fy27 $p2Fy28
$consensus.P1StreetNi=$consensus.P1StreetEps*$shares
$consensus.P2StreetNi=$consensus.P2StreetEps*$shares

$model=@{}
foreach($p in 1..2){
 $rev=D '0';$ni=D '0'
 foreach($c in $configs){$row=$fullyCorrected[$c.ID].Rows[$p-1];$rev+=$c.Prob*$row.Revenue;$ni+=$c.Prob*$row.NI}
 # O5 has 1% probability and no going-concern income statement; zero is the
 # arithmetic placeholder for this comparison, not an operating forecast.
 $model["P${p}Revenue"]=$rev;$model["P${p}Ni"]=$ni;$model["P${p}Eps"]=$ni/$shares
}
$o2p1=$fullyCorrected.O2.Rows[0];$o2p2=$fullyCorrected.O2.Rows[1]

# Estimate the principal basis differences between GAAP model NI and Street EPS.
# Excess-cash interest is removed from the DCF because excess assets are added
# separately. Street/company-adjusted earnings exclude SBC and acquired-intangible
# amortization; neither exclusion is made in the model.
$tax=D '0.25';$excessCashAndMarketable=(D '6961')-(D '1500')
$annualizedCashYield=((D '69')*(D '4'))/(D '6961')
$excessCashInterestAfterTax=$excessCashAndMarketable*$annualizedCashYield*(1-$tax)
$p1PurchasedAmort=(D '197')*((D '52')/(D '92'))+(D '783')*$p1Fy27
$p2PurchasedAmort=(D '783')*$p2Fy27+(D '730')*$p2Fy28
$p1SbcAfterTax=$o2p1.Revenue*(D '0.148')*(1-$tax)
$p2SbcAfterTax=$o2p2.Revenue*(D '0.140')*(1-$tax)
$p1AmortAfterTax=$p1PurchasedAmort*(1-$tax)
$p2AmortAfterTax=$p2PurchasedAmort*(1-$tax)

function GapRow([string]$period,[string]$series,[decimal]$outsideNi,[object]$modelRow,[decimal]$basis) {
 $gap=$outsideNi-$modelRow.NI
 $scale=($consensus["${period}Revenue"]-$modelRow.Revenue)*($modelRow.NI/$modelRow.Revenue)
 $margin=$gap-$basis-$scale
 [pscustomobject]@{Period=$period;Series=$series;Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin}
}
$gaps=@(
 GapRow 'P1' 'GAAP-like' $consensus.P1GaapLikeNi $o2p1 $excessCashInterestAfterTax
 GapRow 'P2' 'GAAP-like' $consensus.P2GaapLikeNi $o2p2 $excessCashInterestAfterTax
 GapRow 'P1' 'Street adjusted' $consensus.P1StreetNi $o2p1 ($excessCashInterestAfterTax+$p1SbcAfterTax+$p1AmortAfterTax)
 GapRow 'P2' 'Street adjusted' $consensus.P2StreetNi $o2p2 ($excessCashInterestAfterTax+$p2SbcAfterTax+$p2AmortAfterTax)
)

# One-convention-at-a-time fair-value diagnostics.
$rate85=@{};$rate855=@{};$growth25=@{};$finiteMoat=@{};$fcffConvention=@{};$cashOnly=@{};$outsideShares=@{}
$fundamentalyticsCash=D '2393';$fundamentalyticsShares=D '1041'
foreach($c in $configs){
 $rate85[$c.ID]=Recompute $c $true $true (D '0.085') $carryingL $carryingDebt0 $carryingIc0
 $rate855[$c.ID]=Recompute $c $true $true (D '0.0855') $carryingL $carryingDebt0 $carryingIc0
 $oldG=$c.g;$c.g=D '0.025';$growth25[$c.ID]=Recompute $c $true $true $r $carryingL $carryingDebt0 $carryingIc0;$c.g=$oldG

 $x=$fullyCorrected[$c.ID];$last=$x.Rows[-1]
 # Diagnostic finite-moat convention: new terminal investment earns exactly r.
 $termNopat=$x.TerminalRevenue*$c.OM[9]*(1-$c.Tax)
 $p10Nopat=$last.Op*(1-$c.Tax)
 $requiredInvestment=($termNopat-$p10Nopat)/$r
 $finiteTermOcf=$x.TerminalOCF-(1-$carryingL)*($requiredInvestment-$x.TerminalNetInv)
 $finiteEquity=$x.PvFlows+($finiteTermOcf/($r-$c.g))/$last.DF+$excessAssets
 $finiteMoat[$c.ID]=$finiteEquity/$shares

 # Diagnostic firm-cash-flow convention using the same 9.06% rate, then deduct
 # opening carrying debt. This isolates the cash-flow convention only.
 $pvFcff=D '0'
 foreach($row in $x.Rows){$pvFcff+=($row.OCF-$row.Borrow+$row.InterestExpense*(1-$c.Tax))/$row.DF}
 $termBorrow=$carryingL*$x.TerminalNetInv
 $termInterest=$last.Debt*$debtRates[9]
 $termFcff=$x.TerminalOCF-$termBorrow+$termInterest*(1-$c.Tax)
 $fcffEquity=$pvFcff+($termFcff/($r-$c.g))/$last.DF+$excessAssets-$carryingDebt0
 $fcffConvention[$c.ID]=$fcffEquity/$shares
 $cashOnly[$c.ID]=$x.Value-($excessAssets-$fundamentalyticsCash)/$shares
 $outsideShares[$c.ID]=$x.Equity/$fundamentalyticsShares
}

function Weighted([hashtable]$set,[string]$property) {
 $v=D '0';foreach($c in $configs){if($property){$v+=$c.Prob*$set[$c.ID].$property}else{$v+=$c.Prob*$set[$c.ID]}};$v
}
$weightedBase=$weightedFull
$weightedRate85=Weighted $rate85 'Value'
$weightedRate855=Weighted $rate855 'Value'
$weightedGrowth25=Weighted $growth25 'Value'
$weightedFinite=Weighted $finiteMoat ''
$weightedFcff=Weighted $fcffConvention ''
$weightedCashOnly=Weighted $cashOnly ''
$weightedOutsideShares=Weighted $outsideShares ''

Write-Output "`nCONSENSUS REBASE"
Write-Output '| Period | Series | Revenue | Net income | EPS |'
Write-Output '|---|---|---:|---:|---:|'
foreach($p in 1..2){
 $rev=$consensus["P${p}Revenue"];$gni=$consensus["P${p}GaapLikeNi"];$sni=$consensus["P${p}StreetNi"];$seps=$consensus["P${p}StreetEps"]
 Write-Output ('| P{0} | Aggregator GAAP-like | {1} | {2} | {3} |' -f $p,(Fmt $rev),(Fmt $gni),(Dollar ($gni/$shares)))
 Write-Output ('| P{0} | Street adjusted | {1} | {2} | {3} |' -f $p,(Fmt $rev),(Fmt $sni),(Dollar $seps))
 Write-Output ('| P{0} | Probability-weighted model | {1} | {2} | {3} |' -f $p,(Fmt $model["P${p}Revenue"]),(Fmt $model["P${p}Ni"]),(Dollar $model["P${p}Eps"]))
 $o2=if($p-eq 1){$o2p1}else{$o2p2}
 Write-Output ('| P{0} | O2 highest-probability | {1} | {2} | {3} |' -f $p,(Fmt $o2.Revenue),(Fmt $o2.NI),(Dollar ($o2.NI/$shares)))
}

Write-Output "`nGAP DECOMPOSITION VERSUS O2"
foreach($g in $gaps){Write-Output ('{0} {1}: gap={2}; basis={3}; scale={4}; margin={5}; check={6}' -f $g.Period,$g.Series,(Fmt $g.Gap),(Fmt $g.Basis),(Fmt $g.Scale),(Fmt $g.Margin),(Fmt ($g.Basis+$g.Scale+$g.Margin)))}
Write-Output ('Basis detail: excess-cash interest after tax={0}; P1 SBC={1}, amort={2}; P2 SBC={3}, amort={4}' -f (Fmt $excessCashInterestAfterTax),(Fmt $p1SbcAfterTax),(Fmt $p1AmortAfterTax),(Fmt $p2SbcAfterTax),(Fmt $p2AmortAfterTax))

Write-Output "`nFAIR-VALUE CONVENTION DIAGNOSTICS"
Write-Output '| Outcome | Base | r=8.5% effect | g=2.5% effect | terminal RONIC=r effect | FCFF effect | cash-only effect | 1,041m shares effect |'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|'
foreach($c in $configs){$id=$c.ID;$base=$fullyCorrected[$id].Value;Write-Output ('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $id,(Dollar $base),(Signed ($rate85[$id].Value-$base)),(Signed ($growth25[$id].Value-$base)),(Signed ($finiteMoat[$id]-$base)),(Signed ($fcffConvention[$id]-$base)),(Signed ($cashOnly[$id]-$base)),(Signed ($outsideShares[$id]-$base)))}
Write-Output ('Weighted base={0}; r=8.5%={1} ({2}); r=8.55%={3} ({4}); g=2.5%={5} ({6}); terminal RONIC=r={7} ({8}); FCFF={9} ({10}); cash-only={11} ({12}); 1,041m shares={13} ({14})' -f (Dollar $weightedBase),(Dollar $weightedRate85),(Signed ($weightedRate85-$weightedBase)),(Dollar $weightedRate855),(Signed ($weightedRate855-$weightedBase)),(Dollar $weightedGrowth25),(Signed ($weightedGrowth25-$weightedBase)),(Dollar $weightedFinite),(Signed ($weightedFinite-$weightedBase)),(Dollar $weightedFcff),(Signed ($weightedFcff-$weightedBase)),(Dollar $weightedCashOnly),(Signed ($weightedCashOnly-$weightedBase)),(Dollar $weightedOutsideShares),(Signed ($weightedOutsideShares-$weightedBase)))

Write-Output "`nINPUT AUDIT"
Write-Output ('Annual consensus: FY26 rev={0}, GAAP-like NI={1}, Street EPS={2}; FY27 rev={3}, NI={4}, EPS={5}; FY28 rev={6}, NI={7}, EPS={8}' -f $fy26Revenue,$fy26GaapLikeNi,$fy26StreetEps,$fy27Revenue,$fy27GaapLikeNi,$fy27StreetEps,$fy28Revenue,$fy28GaapLikeNi,$fy28StreetEps)
Write-Output ('P1 fractions FY26={0}, FY27={1}; P2 fractions FY27={2}, FY28={3}; shares={4}; probability sum={5}' -f $p1Fy26,$p1Fy27,$p2Fy27,$p2Fy28,$shares,((D '0.29')+(D '0.40')+(D '0.17')+(D '0.13')+(D '0.01')))
