# INTU Stage 05 outside-comparison diagnostics.
# All money is USD millions except per-share values. Inputs are stated here rather than imported.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function Arr([string[]]$x) { [decimal[]]$z=@(); foreach($v in $x){$z+=(D $v)}; $z }
function N([decimal]$x) { '{0:N2}' -f [double]$x }

# Known decimal check: 100 / 1.10 = 90.90909090...
[decimal]$test=(D '100')/((D '1')+(D '0.10'))
if ([math]::Abs([double]($test-(D '90.90909090909090909090909091'))) -gt 0.000000001){throw 'decimal test failed'}

# Corrected stage-04 constants and model results.
[decimal]$modelRate=D '0.0951'
[decimal]$shares=D '268.236'
[decimal]$excessAssets=D '3298.21432'
$model=@(
 [pscustomobject]@{ID='O1';Name='Platform flywheel';Prob=D '0.25';G=D '0.038';Value=D '604.06666202158339082488651337';P1Rev=D '24105.820810258661723513880983';P1NI=D '5697.3125045022962798881875037';P2Rev=D '26757.461099387114513100407891';P2NI=D '6583.0103557861743310927952415';Cash=Arr @('5862.1859697842673639061935438','6688.9632511068515382433138599','7602.4790124846454080810728464','8627.958141878170100846593414','9692.397237847785201477720667','10577.766285981986396189599230','11539.934236612717485323627505','12336.349240638533961847838082','13026.508799831251628691336357','13695.809840697938377000187466');TermCash=D '14217.694684652873118689448720'},
 [pscustomobject]@{ID='O2';Name='Business-led growth';Prob=D '0.30';G=D '0.035';Value=D '463.42686532833184376559145834';P1Rev=D '23802.901880561129423263927662';P1NI=D '5539.7370206657043423590982714';P2Rev=D '25707.134031006019777125041875';P2NI=D '6120.5812798041897332155657934';Cash=Arr @('5728.2441710199067171363605982','6259.3910905195569364606407795','6858.3167146793041140350796037','7483.5656300613418581104777267','8105.766289503652513348711863','8607.377642247480084578330531','9138.100099836604424356079415','9574.822110739358486401254744','9985.427728899237725462115604','10360.302940784032468560531630');TermCash=D '10725.232159289280362276499493'},
 [pscustomobject]@{ID='O3';Name='Consumer-led recovery';Prob=D '0.12';G=D '0.030';Value=D '389.74865905569417326814758843';P1Rev=D '23733.710730840798753040252570';P1NI=D '5407.5531004969702003209046894';P2Rev=D '25157.733374691246678222667724';P2NI=D '5794.5792036970810674765748393';Cash=Arr @('5655.3174884272742088823350679','5984.7597304325489030137279504','6394.5586383836348479410958771','6826.0578638644097360021884854','7277.0151546017243015418763984','7654.3686151553770853976022212','8049.746523825142767511174094','8353.029340865550683628659313','8626.970278253588296797360042','8890.005009838515254058619971');TermCash=D '9159.937810550857480594676527'},
 [pscustomobject]@{ID='O4';Name='Installed-base harvest';Prob=D '0.25';G=D '0.020';Value=D '353.32365371661436231062699406';P1Rev=D '23565.408958676745155337209543';P1NI=D '5421.3745167072127901877279646';P2Rev=D '24625.852361817198687327383972';P2NI=D '5855.9205018007637454138600629';Cash=Arr @('5769.1781214046210601268801229','6148.4572654102789695321932866','6570.5070757015355833143818779','7012.6140310574594872161666202','7408.3618337758645854131095843','7684.8996524746274981727132836','7947.617589590283192017972410','8168.339342292549788162340273','8348.296706707060928453308232','8536.423764670831494174358872');TermCash=D '8710.325516330002119298475438'},
 [pscustomobject]@{ID='O5';Name='Workflow displacement';Prob=D '0.08';G=D '0.015';Value=D '123.90150000629307315897228056';P1Rev=D '22348.546238270840950101423330';P1NI=D '4026.0393972714597805192704327';P2Rev=D '22236.803507079486745350916213';P2NI=D '3151.8366824337368963329120013';Cash=Arr @('4275.4335188929713722486962723','3319.9363653783009192098911277','2560.4438549206756400232311184','1986.6143447255322087906784802','1726.9412421991323598697656206','1842.6775475296214176702911520','2063.5065402487634112022936882','2294.7345541601119666917542447','2452.1207048374801967748859573','2630.0271925207773546094381248');TermCash=D '2667.0709290832673952539525680'}
)

# Outside annual GAAP consensus from MarketScreener, retrieved 2026-11-12.
# EPS below is recomputed from consensus net income on this run's fixed diluted share count.
[decimal]$fy27Revenue=D '23408'
[decimal]$fy28Revenue=D '25570'
[decimal]$fy29Revenue=D '27725'
[decimal]$fy27NI=D '5388'
[decimal]$fy28NI=D '6179'
[decimal]$fy29NI=D '6873'

# Rebase July fiscal years to Nov-12 periods with the actual FY2026 Aug-1-to-Nov-12 revenue share:
# Q1 revenue plus 12/92 of Q2, divided by FY2026 revenue.
[decimal]$stubDays=D '12'
[decimal]$q2Days=D '92'
[decimal]$earlyShare=((D '3885')+($stubDays/$q2Days)*(D '4651'))/(D '21448')
[decimal]$consP1Revenue=$fy27Revenue+$earlyShare*($fy28Revenue-$fy27Revenue)
[decimal]$consP2Revenue=$fy28Revenue+$earlyShare*($fy29Revenue-$fy28Revenue)
[decimal]$consP1NI=$fy27NI+$earlyShare*($fy28NI-$fy27NI)
[decimal]$consP2NI=$fy28NI+$earlyShare*($fy29NI-$fy28NI)
[decimal]$consP1Eps=$consP1NI/$shares
[decimal]$consP2Eps=$consP2NI/$shares

# Probability-weighted model P1/P2 and probability check.
[decimal]$prob=D '0';[decimal]$weightedValue=D '0';[decimal]$p1Rev=D '0';[decimal]$p1NI=D '0';[decimal]$p2Rev=D '0';[decimal]$p2NI=D '0'
foreach($o in $model){$prob+=$o.Prob;$weightedValue+=$o.Prob*$o.Value;$p1Rev+=$o.Prob*$o.P1Rev;$p1NI+=$o.Prob*$o.P1NI;$p2Rev+=$o.Prob*$o.P2Rev;$p2NI+=$o.Prob*$o.P2NI}
if($prob-ne(D '1')){throw "probability=$prob"}

# Highest-probability outcome gap decomposition.
$o2=$model|Where-Object ID -eq 'O2'
[decimal]$o2P1Margin=$o2.P1NI/$o2.P1Rev
[decimal]$o2P2Margin=$o2.P2NI/$o2.P2Rev
[decimal]$p1Gap=$consP1NI-$o2.P1NI
[decimal]$p1Basis=D '0' # Both the selected consensus series and model are GAAP.
[decimal]$p1Scale=($consP1Revenue-$o2.P1Rev)*$o2P1Margin
[decimal]$p1Margin=$p1Gap-$p1Basis-$p1Scale
[decimal]$p2Gap=$consP2NI-$o2.P2NI
[decimal]$p2Basis=D '0' # Both the selected consensus series and model are GAAP.
[decimal]$p2Scale=($consP2Revenue-$o2.P2Rev)*$o2P2Margin
[decimal]$p2Margin=$p2Gap-$p2Basis-$p2Scale

# Revalue the corrected owner-cash schedules at an outside discount convention, changing rate only.
function Get-ValueAtRate([object]$o,[decimal]$rate){
 [decimal]$factor=D '1';[decimal]$pv=D '0'
 foreach($cash in $o.Cash){$factor*=((D '1')+$rate);$pv+=$cash/$factor}
 ($pv+($o.TermCash/($rate-$o.G))/$factor+$excessAssets)/$shares
}
$outsideRates=@(
 [pscustomobject]@{Name='Stockoscope';Rate=D '0.091'},
 [pscustomobject]@{Name='GuruFocus';Rate=D '0.11'},
 [pscustomobject]@{Name='DeepValues';Rate=D '0.10'}
)

Write-Output "DECIMAL_TEST=$test PROBABILITY=$prob MODEL_RATE=$modelRate SHARES=$shares EARLY_SHARE=$earlyShare"
Write-Output "CONSENSUS P1 revenue=$(N $consP1Revenue) GAAP_NI=$(N $consP1NI) EPS_REBASED=$(N $consP1Eps)"
Write-Output "CONSENSUS P2 revenue=$(N $consP2Revenue) GAAP_NI=$(N $consP2NI) EPS_REBASED=$(N $consP2Eps)"
Write-Output "WEIGHTED P1 revenue=$(N $p1Rev) GAAP_NI=$(N $p1NI) EPS=$(N ($p1NI/$shares))"
Write-Output "WEIGHTED P2 revenue=$(N $p2Rev) GAAP_NI=$(N $p2NI) EPS=$(N ($p2NI/$shares))"
Write-Output "O2 P1 revenue=$(N $o2.P1Rev) GAAP_NI=$(N $o2.P1NI) EPS=$(N ($o2.P1NI/$shares)) margin=$(N (100*$o2P1Margin))%"
Write-Output "O2 P2 revenue=$(N $o2.P2Rev) GAAP_NI=$(N $o2.P2NI) EPS=$(N ($o2.P2NI/$shares)) margin=$(N (100*$o2P2Margin))%"
Write-Output "P1 GAP=$(N $p1Gap) BASIS=$(N $p1Basis) SCALE=$(N $p1Scale) MARGIN=$(N $p1Margin) CHECK=$(N ($p1Basis+$p1Scale+$p1Margin))"
Write-Output "P2 GAP=$(N $p2Gap) BASIS=$(N $p2Basis) SCALE=$(N $p2Scale) MARGIN=$(N $p2Margin) CHECK=$(N ($p2Basis+$p2Scale+$p2Margin))"
Write-Output "WEIGHTED_VALUE=$(N $weightedValue)"
foreach($x in $outsideRates){
 [decimal]$w=D '0';Write-Output "RATE_ONLY $($x.Name) rate=$($x.Rate)"
 foreach($o in $model){[decimal]$v=Get-ValueAtRate $o $x.Rate;$w+=$o.Prob*$v;Write-Output " $($o.ID) value=$(N $v) effect=$(N ($v-$o.Value))"}
 Write-Output " weighted=$(N $w) effect=$(N ($w-$weightedValue))"
}
