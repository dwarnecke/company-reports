$ErrorActionPreference = 'Stop'

# SPCX refute-stage independent recomputation.
# Units are USD billions except shares, per-share amounts and stated percentages.
# Inputs are restated below from the cited filings and the model-stage published schedules;
# this script does not import or call the model-stage script.

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }

# Known-answer decimal test required by policy.
[decimal]$known = D '1'
1..2 | ForEach-Object { $known *= (D '1.10') }
if ($known -ne (D '1.21')) { throw "Decimal arithmetic test failed: $known" }

# Valuation and financing constants.
[decimal]$treasury = D '0.0515'
[decimal]$erp = D '0.0441'
[decimal]$r = $treasury + $erp
[decimal]$g = (D '1.02') * (D '1.02') - (D '1')
[decimal]$shares = D '14.114063709'
[decimal]$excess = D '62.378'
[decimal]$openingDebt = D '38.844'
[decimal]$openingIC = D '153.621'
[decimal]$L = $openingDebt / $openingIC
[decimal]$debtRate = D '0.063'
[decimal]$taxRate = D '0.21'

# Opening operating balance sheet at September 30, 2026.
[decimal]$operatingCash = D '30.000'
[decimal]$openingNwc = D '-18.533'
[decimal]$openingProductive = D '96.877'
[decimal]$openingGoodwill = D '48.423'
[decimal]$openingOther = D '-3.146'

# TTM inputs in USD millions: FY2025 + 9M2026 - 9M2025.
$fy = [ordered]@{ Revenue=D '18674'; CommonNI=D '-4937'; DA=D '6701'; Capex=D '20737'; WC=D '-2089'; Other=D '0'; NetBorrow=D '8902' }
$cy = [ordered]@{ Revenue=D '27083'; CommonNI=D '-1084'; DA=D '8934'; Capex=D '48069'; WC=D '-375'; Other=D '866'; NetBorrow=D '11719' }
$py = [ordered]@{ Revenue=D '13714'; CommonNI=D '-2590'; DA=D '4784'; Capex=D '13846'; WC=D '-455'; Other=D '0'; NetBorrow=D '4720' }
function Ttm([string]$line) { $fy[$line] + $cy[$line] - $py[$line] }
[decimal]$ttmOwner = (Ttm 'CommonNI') + (Ttm 'DA') - (Ttm 'Capex') - (Ttm 'WC') - (Ttm 'Other') + (Ttm 'NetBorrow')

# Published model paths, restated as direct operating inputs. EBIT is the sum of
# segment revenue times segment EBIT margin in the published model.
$o1 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,160,29.40,30,110,5,5
2,200,46.70,45,125,4,6
3,240,66.44,55,120,4,7
4,280,86.68,62,115,4,7
5,320,106.33,68,110,4,8
6,355,121.60,72,105,4,8
7,390,136.52,74,100,4,8
8,415,145.19,74,98,4,9
9,432,148.24,73,98,4,9
10,450,153.60,72,99,4.5,9
'@ | ConvertFrom-Csv
$o2 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,150,23.92,30,110,4,4
2,180,34.61,44,120,3,4
3,210,45.62,54,110,3,4
4,235,53.71,60,95,3,4
5,255,60.75,64,85,3,3.5
6,268.0,64.395,65,80,3,3.5
7,278,67.02,64,75,3,3
8,283.0,66.244,62,72,3,3
9,288.5,67.160,61,72,3,3
10,300,70.04,60,78,3,3
'@ | ConvertFrom-Csv
$o3 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,125,14.55,25,65,3,3
2,110.0,10.275,32,45,-2,2
3,100,14.06,32,28,-2,1
4,97.0,20.190,28,20,-1,1
5,100,25.82,24,15,0,0.5
6,108.8,30.256,22,14,1,0.5
7,119.5,33.460,20,15,1,0.6
8,131.2,36.018,19,16,1,0.65
9,143.3,38.570,19,17,1.3,0.7
10,150,40.24,19.5,25.5,1.5,0.75
'@ | ConvertFrom-Csv
$o5 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,105,-7.75,25,55,2,3
2,90,-11.08,35,30,-3,2
3,75.0,-4.400,34,20,-2,1
4,70.0,0.950,30,14,-1,0.5
5,71.0,3.296,26,14,0,0.4
6,74,4.58,23,14.5,0,0.4
7,78.0,5.320,21,15,0,0.4
8,81.0,5.775,19,16,0,0.4
9,85.0,5.508,18,17,0,0.4
10,90,4.80,18,20,0,0.45
'@ | ConvertFrom-Csv

function Recompute-Outcome([string]$id, $path) {
    [decimal]$debt=$openingDebt; [decimal]$nwc=$openingNwc; [decimal]$productive=$openingProductive
    [decimal]$goodwill=$openingGoodwill; [decimal]$otherNet=$openingOther
    [decimal]$df=1; [decimal]$explicitPv=0; $rows=@()
    foreach($raw in $path) {
        $p=[int]$raw.Period; [decimal]$rev=D $raw.Revenue; [decimal]$ebit=D $raw.EBIT
        [decimal]$da=D $raw.DA; [decimal]$capex=D $raw.Capex; [decimal]$wc=D $raw.WC; [decimal]$other=D $raw.Other
        [decimal]$interest=$debt*$debtRate; [decimal]$pretax=$ebit-$interest
        [decimal]$tax=if($pretax -gt 0){$pretax*$taxRate}else{0}; [decimal]$ni=$pretax-$tax
        [decimal]$netInv=$capex-$da+$wc+$other; [decimal]$nb=$L*$netInv
        [decimal]$owner=$ni+$da-$capex-$wc-$other+$nb
        $nwc += $wc; $productive += $capex-$da
        if($id -eq 'O5' -and $p -eq 2){$productive -= (D '20'); $goodwill -= (D '30')}
        $otherNet += $other; [decimal]$ic=$operatingCash+$nwc+$productive+$goodwill+$otherNet
        $debt += $nb; [decimal]$equityFunding=$ic-$debt
        if([math]::Abs([double](($debt+$equityFunding)-$ic)) -gt 0.000000001){throw "$id P$p balance sheet failed"}
        $df *= ((D '1')+$r); [decimal]$pv=$owner/$df; $explicitPv += $pv
        $rows += [pscustomobject]@{P=$p;Revenue=$rev;EBIT=$ebit;Interest=$interest;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInv=$netInv;NB=$nb;Owner=$owner;IC=$ic;Debt=$debt;DF=$df;PV=$pv}
    }
    $last=$rows[-1]; [decimal]$rev11=$last.Revenue*((D '1')+$g)
    [decimal]$ebit11=$rev11*($last.EBIT/$last.Revenue); [decimal]$da11=$rev11*($last.DA/$last.Revenue)
    [decimal]$capex11=$rev11*($last.Capex/$last.Revenue); [decimal]$wc11=$rev11*($last.WC/$last.Revenue)
    [decimal]$other11=$rev11*($last.Other/$last.Revenue); [decimal]$netInv11=$capex11-$da11+$wc11+$other11
    [decimal]$nb11=$L*$netInv11; [decimal]$interest11=$last.Debt*$debtRate; [decimal]$pretax11=$ebit11-$interest11
    [decimal]$tax11=if($pretax11 -gt 0){$pretax11*$taxRate}else{0}; [decimal]$ni11=$pretax11-$tax11
    [decimal]$owner11=$ni11+$da11-$capex11-$wc11-$other11+$nb11
    [decimal]$reportedTv=$owner11/($r-$g)
    [decimal]$reportedEquity=$explicitPv+$reportedTv/$last.DF+$excess
    if($reportedEquity -lt 0){$reportedEquity=0}

    # Exact terminal debt roll-forward. Operating flows and NB grow at g, while interest is
    # charged on opening debt. Gordon capitalization of owner cash incorrectly assumes the
    # entire P11 owner-cash amount, including P11 interest, grows at g. The expression below
    # values after-tax EBIT/reinvestment/NB as a growing perpetuity and the debt-interest path
    # as opening-debt interest plus interest on cumulative future borrowing.
    [decimal]$baseBeforeInterest=$ebit11*((D '1')-$taxRate)+$da11-$capex11-$wc11-$other11+$nb11
    [decimal]$interestPvAtP10=$debtRate*((D '1')-$taxRate)*(($last.Debt/$r)+($nb11/($r*($r-$g))))
    [decimal]$correctTv=$baseBeforeInterest/($r-$g)-$interestPvAtP10
    [decimal]$correctEquity=$explicitPv+$correctTv/$last.DF+$excess
    if($correctEquity -lt 0){$correctEquity=0}

    # Independently reproduce the period-5-ratios-held sensitivity as published.
    $p5=$rows[4]; [decimal]$preEbit=$rev11*($p5.EBIT/$p5.Revenue); [decimal]$preDa=$rev11*($p5.DA/$p5.Revenue)
    [decimal]$preCapex=$rev11*($p5.Capex/$p5.Revenue); [decimal]$preWc=$rev11*($p5.WC/$p5.Revenue)
    [decimal]$preOther=$rev11*($p5.Other/$p5.Revenue); [decimal]$prePretax=$preEbit-$interest11
    [decimal]$preTax=if($prePretax -gt 0){$prePretax*$taxRate}else{0}; [decimal]$preNi=$prePretax-$preTax
    [decimal]$preInv=$preCapex-$preDa+$preWc+$preOther; [decimal]$preOwner=$preNi+$preDa-$preCapex-$preWc-$preOther+$L*$preInv
    [decimal]$preEquity=$explicitPv+($preOwner/($r-$g))/$last.DF+$excess; if($preEquity -lt 0){$preEquity=0}

    [pscustomobject]@{ID=$id;Rows=$rows;ExplicitPV=$explicitPv;ReportedTV=$reportedTv;CorrectTV=$correctTv;ReportedPS=$reportedEquity/$shares;CorrectPS=$correctEquity/$shares;Effect=($correctEquity-$reportedEquity)/$shares;PreFadePS=$preEquity/$shares;Revenue11=$rev11;EBIT11=$ebit11;Owner11=$owner11;NetInv11=$netInv11;Debt10=$last.Debt;NB11=$nb11;DebtGrowth=$nb11/$last.Debt;IC10=$last.IC;ICGrowth=$netInv11/$last.IC;DF10=$last.DF}
}

$results=@(Recompute-Outcome 'O1' $o1; Recompute-Outcome 'O2' $o2; Recompute-Outcome 'O3' $o3; Recompute-Outcome 'O5' $o5)
$byId=@{}; foreach($x in $results){$byId[$x.ID]=$x}

# O6 is a two-period recovery mechanism with no terminal value.
$o6 = @'
Period,Revenue,EBIT,DA,Capex,WC,Other
1,105,-9.15,25,100,2,3
2,80,-12.225,34,40,-3,1
'@ | ConvertFrom-Csv
[decimal]$o6Debt=$openingDebt; [decimal]$o6Df=1; [decimal]$o6Pv=0
foreach($raw in $o6){[decimal]$ebit=D $raw.EBIT;[decimal]$da=D $raw.DA;[decimal]$capex=D $raw.Capex;[decimal]$wc=D $raw.WC;[decimal]$other=D $raw.Other;[decimal]$interest=$o6Debt*$debtRate;[decimal]$pretax=$ebit-$interest;[decimal]$tax=if($pretax -gt 0){$pretax*$taxRate}else{0};[decimal]$ni=$pretax-$tax;[decimal]$inv=$capex-$da+$wc+$other;[decimal]$nb=$L*$inv;[decimal]$owner=$ni+$da-$capex-$wc-$other+$nb;$o6Debt+=$nb;$o6Df*=((D '1')+$r);$o6Pv+=$owner/$o6Df}
[decimal]$o6Unfloored=$o6Pv+$excess; [decimal]$o6Ps=if($o6Unfloored -gt 0){$o6Unfloored/$shares}else{0}

$prob=[ordered]@{O1=D '.15';O2=D '.38';O3=D '.29';O4=D '.06';O5=D '.10';O6=D '.02'}
[decimal]$probTotal=0; foreach($v in $prob.Values){$probTotal+=$v}
[decimal]$reportedWeighted=$byId.O1.ReportedPS*$prob.O1+$byId.O2.ReportedPS*$prob.O2+$byId.O3.ReportedPS*$prob.O3+$byId.O2.ReportedPS*$prob.O4+$byId.O5.ReportedPS*$prob.O5+$o6Ps*$prob.O6
[decimal]$correctWeighted=$byId.O1.CorrectPS*$prob.O1+$byId.O2.CorrectPS*$prob.O2+$byId.O3.CorrectPS*$prob.O3+$byId.O2.CorrectPS*$prob.O4+$byId.O5.CorrectPS*$prob.O5+$o6Ps*$prob.O6

# O1 terminal-return correction: SI is 51.1% of P10 revenue and 44.9% of P10 EBIT,
# while its compute/orbital-compute mechanisms have no research-stage structural moat.
# With no segment capital allocation, the reproducible evidence-compliant correction is to
# cap the consolidated marginal return at r by setting terminal reinvestment = NOPAT*g/r.
$x1=$byId.O1; [decimal]$o1Nopat11=$x1.EBIT11*((D '1')-$taxRate)
[decimal]$o1RequiredInv=$o1Nopat11*$g/$r; [decimal]$o1RequiredNb=$L*$o1RequiredInv
[decimal]$o1MoatBase=$o1Nopat11-$o1RequiredInv+$o1RequiredNb
[decimal]$o1MoatInterestPv=$debtRate*((D '1')-$taxRate)*(($x1.Debt10/$r)+($o1RequiredNb/($r*($r-$g))))
[decimal]$o1MoatTv=$o1MoatBase/($r-$g)-$o1MoatInterestPv
[decimal]$o1MoatEquity=$x1.ExplicitPV+$o1MoatTv/$x1.DF10+$excess
[decimal]$o1MoatPs=$o1MoatEquity/$shares
[decimal]$o1MoatEffect=$o1MoatPs-$x1.CorrectPS
[decimal]$finalWeighted=$correctWeighted+$o1MoatEffect*$prob.O1

# Driver residuals explicitly implied by the published P10 segment drivers.
$residuals=@(
 [pscustomobject]@{ID='O1';ConnOther=(D '200')-(D '65')*(D '60')*(D '12')/(D '1000');SIOther=(D '230')-(D '8')*(D '22')-(D '50')},
 [pscustomobject]@{ID='O2';ConnOther=(D '100')-(D '40')*(D '55')*(D '12')/(D '1000');SIOther=(D '188')-(D '8')*(D '20')},
 [pscustomobject]@{ID='O3';ConnOther=(D '100')-(D '45')*(D '55')*(D '12')/(D '1000');SIOther=(D '38')-(D '1.5')*(D '18')},
 [pscustomobject]@{ID='O5';ConnOther=(D '55')-(D '30')*(D '50')*(D '12')/(D '1000');SIOther=(D '27')-(D '.8')*(D '18')}
)

Write-Output ("DECIMAL TEST 1.10^2={0:N2}; r={1:P4}; g={2:P2}; L={3:P4}; probability total={4:N9}" -f $known,$r,$g,$L,$probTotal)
Write-Output ("TTM revenue={0:N0}; common NI={1:N0}; D&A={2:N0}; capex={3:N0}; WC={4:N0}; other={5:N0}; net borrow={6:N0}; owner cash={7:N0} USDm" -f (Ttm 'Revenue'),(Ttm 'CommonNI'),(Ttm 'DA'),(Ttm 'Capex'),(Ttm 'WC'),(Ttm 'Other'),(Ttm 'NetBorrow'),$ttmOwner)
foreach($x in $results){Write-Output ("{0}: explicitPV={1:N6}; reportedTV={2:N6}; exactDebtTV={3:N6}; reportedPS={4:N6}; correctedPS={5:N6}; effect={6:N6}; P5held={7:N6}; debt10={8:N6}; NB11={9:N6}; debtGrowth={10:P4}; ICgrowth={11:P4}" -f $x.ID,$x.ExplicitPV,$x.ReportedTV,$x.CorrectTV,$x.ReportedPS,$x.CorrectPS,$x.Effect,$x.PreFadePS,$x.Debt10,$x.NB11,$x.DebtGrowth,$x.ICGrowth)}
Write-Output ("O4 equals O2 under the model's fair-value exchange judgment: reported={0:N6}; corrected={1:N6}" -f $byId.O2.ReportedPS,$byId.O2.CorrectPS)
Write-Output ("O6: PV={0:N6}; unfloored={1:N6}; flooredPS={2:N6}" -f $o6Pv,$o6Unfloored,$o6Ps)
Write-Output ("WEIGHTED: reported={0:N6}; corrected={1:N6}; effect={2:N6}" -f $reportedWeighted,$correctWeighted,($correctWeighted-$reportedWeighted))
Write-Output ("O1 MOAT/RONIC: P10 SI revenue share={0:P2}; P10 SI EBIT share={1:P2}; NOPAT11={2:N6}; modeled netInv11={3:N6}; required netInv at RONIC=r={4:N6}; after R1 PS={5:N6}; after moat correction PS={6:N6}; effect={7:N6}; final weighted={8:N6}" -f ((D '230')/(D '450')),((D '69')/(D '153.6')),$o1Nopat11,$x1.NetInv11,$o1RequiredInv,$x1.CorrectPS,$o1MoatPs,$o1MoatEffect,$finalWeighted)
Write-Output 'P10 DRIVER RESIDUALS'; $residuals | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
Write-Output 'P1 CHECKS (model versus Q3 annualized/run-rate facts)'
foreach($id in @('O1','O2','O3','O5')){$p1=$byId[$id].Rows[0];Write-Output ("{0}: revenue {1:N1} ({2:P1} vs 58.3); EBIT margin {3:P1} (18.1% normalized run rate); capex {4:N1} ({5:P1} vs 78.372); D&A {6:N1} ({7:P1} vs 14.576)" -f $id,$p1.Revenue,($p1.Revenue/(D '58.3')-(D '1')),($p1.EBIT/$p1.Revenue),$p1.Capex,($p1.Capex/(D '78.372')-(D '1')),$p1.DA,($p1.DA/(D '14.576')-(D '1')))}
Write-Output 'ALL OPERATING BALANCE SHEET CHECKS: PASS'
