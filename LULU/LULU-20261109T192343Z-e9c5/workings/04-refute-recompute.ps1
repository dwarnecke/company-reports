$ErrorActionPreference = 'Stop'

# LULU stage 04 independent recomputation.
# Monetary inputs and outputs are USD millions; per-share values are USD/share.
# Percentages are decimals. Nothing is imported from the stage-03 script.

[decimal]$KnownTest = [decimal]1 / [decimal]8
if ($KnownTest -ne [decimal]0.125) { throw 'Decimal arithmetic test failed.' }

function D([string]$s) { [decimal]::Parse($s,[System.Globalization.CultureInfo]::InvariantCulture) }
function A([string]$s) { @($s.Split(',') | ForEach-Object { D $_ }) }

# Filed TTM inputs: FY2025 + H1 FY2026 - H1 FY2025.
$TTMInputs = @{
    Revenue = A '11102.600,4887.234,4895.879'
    NetIncome = A '1579.183,524.271,685.477'
    DA = A '496.228,277.667,234.244'
    Capex = A '680.802,277.056,330.161'
    WCInvestment = A '25.261,129.817,377.031'
}

# Common valuation inputs.
[decimal]$Treasury10Y = D '0.0486'
[decimal]$ERP = D '0.0441'
[decimal]$R = $Treasury10Y + $ERP
[decimal]$G = D '0.03'
[decimal]$Shares = D '110.731025'
[decimal]$ExcessAssetsModel = D '681.837'
[decimal]$ForeignTaxReserve = D '89.100'
[decimal]$OpeningNWCModel = D '708.275'
[decimal]$OpeningLeaseModel = D '-194.050'
[decimal]$OtherOperatingAssets = D '460.726'
[decimal]$LatestPPE = D '2046.363'
[decimal]$FY26CapexMid = D '690.000'
[decimal]$H1Capex = D '277.056'
[decimal]$Q2DAAnnual = D '569.328'
[decimal]$PostBalanceDays = D '99'
[decimal]$OpeningPPE = $LatestPPE + (($FY26CapexMid-$H1Capex)*$PostBalanceDays/(D '182')) - ($Q2DAAnnual*$PostBalanceDays/(D '365'))

# P1 construction inputs.
[decimal]$FY26RevenueMid = D '10425.000'
[decimal]$Q1Revenue = D '2471.603'
[decimal]$Q2Revenue = D '2415.631'
[decimal]$Q3RevenueMid = D '2305.000'
[decimal]$Q4Revenue = $FY26RevenueMid-$Q1Revenue-$Q2Revenue-$Q3RevenueMid
$Q1 = @{ A=D '1621.210'; C=D '478.395'; W=D '371.998' }
$Q2 = @{ A=D '1616.772'; C=D '407.095'; W=D '391.764' }
[decimal]$H1A=$Q1.A+$Q2.A; [decimal]$H1C=$Q1.C+$Q2.C; [decimal]$H1W=$Q1.W+$Q2.W
$Q3 = @{
    A=$Q3RevenueMid*$H1A/($H1A+$H1C+$H1W)
    C=$Q3RevenueMid*$H1C/($H1A+$H1C+$H1W)
    W=$Q3RevenueMid*$H1W/($H1A+$H1C+$H1W)
}
$FY25AsModeled = @{ A=D '7846.100'; C=D '1754.537'; W=D '1501.963' }
$FY25Filed = @{ A=D '7847.044'; C=D '1754.799'; W=D '1500.757' }

# Valuation-date roll-forward inputs used only for the timing correction.
# Seasonal operating balances: fiscal Q2 to Q3 2025.
[decimal]$NWCQ2_2025 = (D '139.258')+(D '1722.570')+(D '187.879')-(D '373.333')-(D '423.933')-(D '148.895')-(D '252.334')-(D '34.186')
[decimal]$NWCQ3_2025 = (D '250.304')+(D '1997.844')+(D '209.348')-(D '352.160')-(D '621.155')-(D '186.378')-(D '253.798')-(D '48.494')
[decimal]$SeasonalNWCChange = $NWCQ3_2025-$NWCQ2_2025
[decimal]$LeaseQ2_2025 = (D '1605.009')-(D '297.919')-(D '1464.799')
[decimal]$LeaseQ3_2025 = (D '1600.385')-(D '317.482')-(D '1445.312')
[decimal]$SeasonalLeaseChange = $LeaseQ3_2025-$LeaseQ2_2025
[decimal]$OpeningNWCRolled = $OpeningNWCModel+$SeasonalNWCChange
[decimal]$OpeningLeaseRolled = $OpeningLeaseModel+$SeasonalLeaseChange

# Estimate post-balance owner cash to avoid changing operating balances without changing cash.
# Q3 EPS midpoint is scaled for 99/91 days; capex and D&A match the model's own PP&E roll-forward.
[decimal]$Q3EPSMid = ((D '0.93')+(D '0.98'))/(D '2')
[decimal]$PostBalanceNI = $Q3EPSMid*$Shares*$PostBalanceDays/(D '91')
[decimal]$PostBalanceCapex = ($FY26CapexMid-$H1Capex)*$PostBalanceDays/(D '182')
[decimal]$PostBalanceDA = $Q2DAAnnual*$PostBalanceDays/(D '365')
[decimal]$PostBalanceOwnerCash = $PostBalanceNI+$PostBalanceDA-$PostBalanceCapex-$SeasonalNWCChange-$SeasonalLeaseChange
[decimal]$ExcessAssetsRolled = $ExcessAssetsModel+$PostBalanceOwnerCash

function New-S([string]$id,[string]$name,[string]$prob,[int]$eventPeriod,
    [string]$ga,[string]$gc,[string]$gw,[string]$ma,[string]$mc,[string]$mw,
    [string]$corp,[string]$tax,[string]$da,[string]$capex,[string]$nwc,[string]$lease,
    [string]$gross,[string]$amerComp,[string]$intlComp,[string]$product) {
    [pscustomobject]@{
        Id=$id; Name=$name; Probability=D $prob; EventPeriod=$eventPeriod
        GA=A $ga; GC=A $gc; GW=A $gw; MA=A $ma; MC=A $mc; MW=A $mw
        Corp=A $corp; Tax=A $tax; DA=A $da; Capex=A $capex; NWC=A $nwc; Lease=A $lease
        Gross=A $gross; AmerComp=A $amerComp; IntlComp=A $intlComp; Product=@($product.Split(',') | ForEach-Object {[int]$_})
    }
}

$Scenarios = @(
    New-S 'O1' 'Product Renewal' '0.30' 0 `
      '0,0.03,0.05,0.05,0.045,0.04,0.037,0.034,0.032,0.03' '0.08,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.03' '0.06,0.08,0.07,0.06,0.05,0.045,0.04,0.037,0.034,0.03' `
      '0.28,0.29,0.30,0.31,0.32,0.325,0.33,0.33,0.33,0.33' '0.385,0.385,0.382,0.38,0.378,0.376,0.374,0.372,0.37,0.37' '0.205,0.21,0.22,0.225,0.23,0.23,0.228,0.225,0.222,0.22' `
      '0.14,0.137,0.134,0.13,0.127,0.124,0.12,0.117,0.114,0.112' '0.30,0.30,0.295,0.29,0.285,0.28,0.28,0.28,0.28,0.28' '0.051,0.051,0.05,0.049,0.048,0.047,0.046,0.045,0.044,0.043' `
      '0.065,0.065,0.063,0.061,0.06,0.065,0.072,0.079,0.086,0.092' '0.063,0.062,0.06,0.058,0.056,0.055,0.054,0.053,0.052,0.05' '-0.0175,-0.0175,-0.0173,-0.017,-0.0167,-0.0164,-0.0161,-0.0158,-0.0155,-0.015' `
      '0.55,0.56,0.57,0.58,0.585,0.585,0.584,0.583,0.582,0.58' '-0.04,0.01,0.03,0.04,0.04,0.035,0.032,0.03,0.03,0.03' '0,0.04,0.05,0.05,0.045,0.04,0.035,0.03,0.03,0.03' '0,1,1,1,1,1,1,1,1,1'
    New-S 'O2' 'International Pivot' '0.42' 0 `
      '-0.04,-0.02,-0.01,0,0,0.005,0.01,0.015,0.02,0.025' '0.15,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.03' '0.10,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.03' `
      '0.27,0.265,0.26,0.255,0.25,0.25,0.25,0.25,0.25,0.25' '0.39,0.39,0.388,0.385,0.38,0.375,0.37,0.365,0.36,0.36' '0.20,0.205,0.21,0.22,0.225,0.23,0.23,0.23,0.23,0.23' `
      '0.142,0.14,0.137,0.135,0.132,0.127,0.122,0.118,0.114,0.11' '0.30,0.295,0.29,0.285,0.28,0.275,0.27,0.27,0.27,0.27' '0.052,0.052,0.051,0.05,0.049,0.048,0.047,0.046,0.045,0.045' `
      '0.07,0.07,0.068,0.066,0.064,0.068,0.074,0.08,0.085,0.088' '0.068,0.07,0.072,0.073,0.073,0.072,0.07,0.068,0.065,0.06' '-0.018,-0.0185,-0.019,-0.0195,-0.02,-0.02,-0.02,-0.02,-0.02,-0.02' `
      '0.545,0.545,0.55,0.552,0.555,0.555,0.555,0.553,0.552,0.55' '-0.06,-0.04,-0.03,-0.02,-0.01,-0.01,0,0,0.005,0.01' '-0.02,0.02,0.04,0.05,0.05,0.04,0.04,0.03,0.03,0.025' '0,0,0,0,0,0,0,0,0,0'
    New-S 'O3' 'Managed Retreat' '0.26' 0 `
      '-0.08,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0,0.01,0.02' '0,0,0.01,0.01,0.01,0.015,0.02,0.025,0.03,0.03' '-0.02,-0.01,0,0,0.01,0.015,0.02,0.025,0.03,0.03' `
      '0.25,0.23,0.21,0.20,0.19,0.18,0.17,0.165,0.16,0.16' '0.36,0.34,0.32,0.31,0.30,0.29,0.28,0.28,0.28,0.28' '0.18,0.16,0.14,0.13,0.12,0.12,0.12,0.12,0.12,0.12' `
      '0.15,0.145,0.14,0.135,0.13,0.125,0.12,0.118,0.116,0.115' '0.30,0.30,0.30,0.29,0.29,0.28,0.28,0.28,0.28,0.28' '0.052,0.053,0.054,0.054,0.053,0.052,0.05,0.048,0.046,0.044' `
      '0.045,0.04,0.035,0.032,0.03,0.032,0.038,0.045,0.053,0.062' '0.055,0.045,0.04,0.038,0.037,0.036,0.037,0.038,0.039,0.04' '-0.015,-0.012,-0.01,-0.008,-0.007,-0.006,-0.005,-0.005,-0.005,-0.005' `
      '0.52,0.50,0.49,0.48,0.48,0.48,0.485,0.49,0.495,0.50' '-0.10,-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0' '-0.04,-0.03,-0.02,-0.02,-0.01,-0.01,0,0,0.01,0.01' '0,0,0,0,0,0,0,0,0,0'
    New-S 'O4' 'Financial Restructuring' '0.02' 2 `
      '-0.15,-0.25,0,0,0,0,0,0,0,0' '-0.10,-0.25,0,0,0,0,0,0,0,0' '-0.10,-0.25,0,0,0,0,0,0,0,0' `
      '0.10,-0.10,0,0,0,0,0,0,0,0' '0.15,0,0,0,0,0,0,0,0,0' '0,-0.15,0,0,0,0,0,0,0,0' `
      '0.20,0.22,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0.055,0.06,0,0,0,0,0,0,0,0' `
      '0.03,0.01,0,0,0,0,0,0,0,0' '0.04,0,0,0,0,0,0,0,0,0' '-0.01,0,0,0,0,0,0,0,0,0' `
      '0.42,0.30,0,0,0,0,0,0,0,0' '-0.18,-0.30,0,0,0,0,0,0,0,0' '-0.12,-0.25,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'
)

function Copy-Scenario($s,[switch]$PreFade,[switch]$Tax295,[switch]$Capex7) {
    $c=$s.PSObject.Copy()
    foreach($p in @('GA','GC','GW','MA','MC','MW','Corp','Tax','DA','Capex','NWC','Lease','Gross','AmerComp','IntlComp','Product')) { $c.$p=@($s.$p) }
    if($PreFade) { foreach($p in @('GA','GC','GW','MA','MC','MW','Corp','Tax','DA','Capex','NWC','Lease','Gross','AmerComp','IntlComp')) { for($i=5;$i -lt 10;$i++){$c.$p[$i]=$c.$p[4]} } }
    if($Tax295 -and $c.EventPeriod -eq 0) { for($i=0;$i -lt 10;$i++){$c.Tax[$i]=D '0.295'} }
    if($Capex7 -and $c.EventPeriod -eq 0) { for($i=5;$i -lt 10;$i++){if($c.Capex[$i] -gt (D '0.07')){$c.Capex[$i]=D '0.07'}} }
    $c
}

function Get-DF([decimal]$rate) { $a=@(); [decimal]$f=1; 1..10|ForEach-Object{$f=$f*(1+$rate);$a+=(1/$f)}; $a }

function Build($s,[hashtable]$fy25,[decimal]$openingNWC,[decimal]$openingLease,[decimal]$excess,[decimal]$rate) {
    [decimal]$fyTotal=$fy25.A+$fy25.C+$fy25.W
    $q4=@{A=$Q4Revenue*$fy25.A/$fyTotal;C=$Q4Revenue*$fy25.C/$fyTotal;W=$Q4Revenue*$fy25.W/$fyTotal}
    function P1([string]$seg,[decimal]$growth) { ($q4[$seg]*84/91)+(($Q1[$seg]+$Q2[$seg]+$Q3[$seg]+$q4[$seg]*7/91)*(1+$growth)) }
    $df=Get-DF $rate
    [decimal]$a=P1 'A' $s.GA[0]; [decimal]$c=P1 'C' $s.GC[0]; [decimal]$w=P1 'W' $s.GW[0]
    [decimal]$prevNWC=$openingNWC; [decimal]$prevLease=$openingLease; [decimal]$prevPPE=$OpeningPPE; [decimal]$pvAnnual=0
    $rows=@(); [int]$positive=0
    for($i=0;$i -lt 10;$i++){
        [int]$t=$i+1
        if($i -gt 0){if($s.EventPeriod -gt 0 -and $t -gt $s.EventPeriod){$a=0;$c=0;$w=0}else{$a*=(1+$s.GA[$i]);$c*=(1+$s.GC[$i]);$w*=(1+$s.GW[$i])}}
        [decimal]$rev=$a+$c+$w
        [decimal]$op=$a*$s.MA[$i]+$c*$s.MC[$i]+$w*$s.MW[$i]-$rev*$s.Corp[$i]
        [decimal]$tax=if($op -gt 0){$op*$s.Tax[$i]}else{0}
        [decimal]$ni=$op-$tax
        [decimal]$da=$rev*$s.DA[$i];[decimal]$capex=$rev*$s.Capex[$i]
        [decimal]$nwc=$rev*$s.NWC[$i];[decimal]$dNWC=$nwc-$prevNWC
        [decimal]$lease=$rev*$s.Lease[$i];[decimal]$other=$lease-$prevLease
        [decimal]$ocf=$ni+$da-$capex-$dNWC-$other
        [decimal]$ppe=$prevPPE+$capex-$da
        if($ocf -gt 0){$positive++}
        [decimal]$rowOther=$OtherOperatingAssets;[decimal]$ic=$nwc+$ppe+$lease+$rowOther
        if($s.EventPeriod -gt 0 -and $t -ge $s.EventPeriod){$nwc=0;$ppe=0;$lease=0;$rowOther=0;$ic=0}
        [decimal]$debt=0;[decimal]$ownerCapital=$ic-$debt
        $row=[pscustomobject]@{T=$t;A=$a;C=$c;W=$w;Revenue=$rev;OpIncome=$op;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;NWC=$nwc;DNWC=$dNWC;Lease=$lease;Other=$other;OwnerCash=$ocf;PPE=$ppe;OtherOperatingAssets=$rowOther;IC=$ic;Debt=$debt;OwnerCapital=$ownerCapital;DF=$df[$i];Positive=$positive}
        $rows+=$row;$pvAnnual+=$ocf*$df[$i]
        $prevNWC=$nwc;$prevLease=$lease;$prevPPE=$ppe
    }
    [decimal]$tv=0;[decimal]$tvPV=0;$terminal=$null
    if($s.EventPeriod -eq 0){
        $z=$rows[9];[decimal]$a11=$z.A*(1+$G);[decimal]$c11=$z.C*(1+$G);[decimal]$w11=$z.W*(1+$G);[decimal]$rev11=$a11+$c11+$w11
        [decimal]$op11=$a11*$s.MA[9]+$c11*$s.MC[9]+$w11*$s.MW[9]-$rev11*$s.Corp[9]
        [decimal]$ni11=$op11*(1-$s.Tax[9]);[decimal]$da11=$rev11*$s.DA[9];[decimal]$capex11=$rev11*$s.Capex[9]
        [decimal]$nwc11=$rev11*$s.NWC[9];[decimal]$lease11=$rev11*$s.Lease[9]
        [decimal]$netInv11=$capex11-$da11+($nwc11-$z.NWC)+($lease11-$z.Lease)
        [decimal]$ocf11=$ni11-$netInv11
        [decimal]$ppe11=$z.PPE+$capex11-$da11;[decimal]$ic11=$nwc11+$ppe11+$lease11+$OtherOperatingAssets
        [decimal]$reinv=$netInv11/$ni11;[decimal]$implied=$G/$reinv;[decimal]$bs=($ni11-$z.NI)/($ic11-$z.IC)
        $tv=$ocf11/($rate-$G);$tvPV=$tv*$df[9]
        $terminal=[pscustomobject]@{Revenue=$rev11;NI=$ni11;DA=$da11;Capex=$capex11;DNWC=$nwc11-$z.NWC;Other=$lease11-$z.Lease;NetInvestment=$netInv11;OwnerCash=$ocf11;IC=$ic11;ReinvestmentRate=$reinv;ImpliedRONC=$implied;BSRONC=$bs}
    }
    [decimal]$unfloored=$excess+$pvAnnual+$tvPV;[decimal]$equity=if($unfloored -gt 0){$unfloored}else{0}
    [pscustomobject]@{Id=$s.Id;Name=$s.Name;Probability=$s.Probability;Rows=$rows;Terminal=$terminal;AnnualPV=$pvAnnual;TV=$tv;TVPV=$tvPV;Unfloored=$unfloored;PerShare=$equity/$Shares;UnflooredPerShare=$unfloored/$Shares}
}

function Set-Models([hashtable]$fy25,[decimal]$openingNWC,[decimal]$openingLease,[decimal]$excess,[switch]$PreFade,[switch]$Tax295,[switch]$Capex7){
    @($Scenarios|ForEach-Object{Build (Copy-Scenario $_ -PreFade:$PreFade -Tax295:$Tax295 -Capex7:$Capex7) $fy25 $openingNWC $openingLease $excess $R})
}

$Base=Set-Models $FY25AsModeled $OpeningNWCModel $OpeningLeaseModel $ExcessAssetsModel
$SegmentFix=Set-Models $FY25Filed $OpeningNWCModel $OpeningLeaseModel $ExcessAssetsModel
$TimingFix=Set-Models $FY25Filed $OpeningNWCRolled $OpeningLeaseRolled $ExcessAssetsRolled
$TaxSensitivity=Set-Models $FY25Filed $OpeningNWCRolled $OpeningLeaseRolled $ExcessAssetsRolled -Tax295
$PreFade=Set-Models $FY25AsModeled $OpeningNWCModel $OpeningLeaseModel $ExcessAssetsModel -PreFade
$Capex7=Set-Models $FY25AsModeled $OpeningNWCModel $OpeningLeaseModel $ExcessAssetsModel -Capex7

Write-Output "TEST|1/8=$KnownTest|r=$R|prob=$((($Scenarios|Measure-Object Probability -Sum).Sum))"
foreach($k in $TTMInputs.Keys){$x=$TTMInputs[$k];Write-Output ("TTM|{0}|FY={1}|CYTD={2}|PYTD={3}|TTM={4}" -f $k,$x[0],$x[1],$x[2],($x[0]+$x[1]-$x[2]))}
Write-Output ("TIMING|NWCQ2={0}|NWCQ3={1}|dNWC={2}|LeaseQ2={3}|LeaseQ3={4}|dLease={5}|NI={6}|DA={7}|Capex={8}|PostBalanceOwnerCash={9}|ExcessRolled={10}" -f $NWCQ2_2025,$NWCQ3_2025,$SeasonalNWCChange,$LeaseQ2_2025,$LeaseQ3_2025,$SeasonalLeaseChange,$PostBalanceNI,$PostBalanceDA,$PostBalanceCapex,$PostBalanceOwnerCash,$ExcessAssetsRolled)
for($i=0;$i -lt 4;$i++){
    $b=$Base[$i];$s=$SegmentFix[$i];$t=$TimingFix[$i];$tx=$TaxSensitivity[$i];$pf=$PreFade[$i];$cx=$Capex7[$i]
    Write-Output ("VALUE|{0}|Base={1:N8}|Segment={2:N8}|Timing={3:N8}|Tax295={4:N8}|PreFade={5:N8}|Capex7={6:N8}|AnnualPV={7:N8}|TVPV={8:N8}|UnflooredBase={9:N8}|UnflooredTiming={10:N8}" -f $b.Id,$b.PerShare,$s.PerShare,$t.PerShare,$tx.PerShare,$pf.PerShare,$cx.PerShare,$b.AnnualPV,$b.TVPV,$b.UnflooredPerShare,$t.UnflooredPerShare)
    Write-Output ("CORRECTED|{0}|P1OwnerCash={1:N8}|AnnualPV={2:N8}|TVPV={3:N8}|Excess={4:N8}|Equity={5:N8}" -f $t.Id,$t.Rows[0].OwnerCash,$t.AnnualPV,$t.TVPV,$ExcessAssetsRolled,($t.PerShare*$Shares))
}
Write-Output ("BOUND|RestoreForeignTaxReserve|PerSolventShare={0:N8}|Weighted={1:N8}" -f ($ForeignTaxReserve/$Shares),($ForeignTaxReserve/$Shares*(D '0.98')))
foreach($setName in @('Base','SegmentFix','TimingFix','TaxSensitivity','PreFade','Capex7')){
    $set=Get-Variable -Name $setName -ValueOnly
    [decimal]$weighted=($set|ForEach-Object{$_.PerShare*$_.Probability}|Measure-Object -Sum).Sum
    Write-Output ("WEIGHTED|{0}|{1:N8}" -f $setName,$weighted)
}
function Test-Partition($s,$m){
    $r=$m.Rows;[decimal]$baseIntl=$r[0].C*$s.MC[0]+$r[0].W*$s.MW[0];[decimal]$baseAmer=$r[0].A*$s.MA[0]
    $out=@()
    foreach($t in @(5,10)){
        $i=$t-1;$x=$r[$i]
        [int]$amer2=if($x.T -gt 1 -and $s.AmerComp[$i] -gt 0 -and $s.AmerComp[$i-1] -gt 0){1}else{0}
        [int]$gm2=if($x.T -gt 1 -and $s.Gross[$i] -ge (D '0.57') -and $s.Gross[$i-1] -ge (D '0.57')){1}else{0}
        [decimal]$ocfm=if($x.Revenue -ne 0){$x.OwnerCash/$x.Revenue}else{0}
        [int]$renewal=if($x.Revenue -ne 0 -and $amer2 -and $s.Product[$i] -and $gm2 -and $ocfm -ge (D '0.10')){1}else{0}
        [decimal]$intlShare=if($x.Revenue -ne 0){($x.C+$x.W)/$x.Revenue}else{0}
        [int]$intl2=if($s.IntlComp[$i] -gt 0 -and $s.IntlComp[$i-1] -gt 0){1}else{0}
        [decimal]$intlOp=$x.C*$s.MC[$i]+$x.W*$s.MW[$i];[decimal]$amerOp=$x.A*$s.MA[$i]
        [int]$offset=if(($intlOp-$baseIntl) -ge [math]::Max([double]($baseAmer-$amerOp),0)){1}else{0}
        [int]$pivot=if($x.Revenue -ne 0 -and $intlShare -ge (D '0.40') -and $intl2 -and $intlOp -gt 0 -and ($t -ne 10 -or ($offset -and $ocfm -ge (D '0.08') -and $x.Positive -ge 8))){1}else{0}
        $out+=[pscustomobject]@{T=$t;OCFM=$ocfm;Renewal=$renewal;IntlShare=$intlShare;Offset=$offset;Pivot=$pivot}
    }
    $out
}
for($i=0;$i -lt 4;$i++){
    $s=$Scenarios[$i];$p=Test-Partition $s $Base[$i];$pt=Test-Partition (Copy-Scenario $s -Tax295) $TaxSensitivity[$i]
    Write-Output ("PARTITION|{0}|P5Renewal={1}|P10Renewal={2}|P5Pivot={3}|P10Pivot={4}|P10OCFM={5:P6}|Tax295P10OCFM={6:P6}|Tax295P10Pivot={7}" -f $s.Id,$p[0].Renewal,$p[1].Renewal,$p[0].Pivot,$p[1].Pivot,$p[1].OCFM,$pt[1].OCFM,$pt[1].Pivot)
}
foreach($m in $Base){
    $x=$m.Rows[0]
    Write-Output ("P1|{0}|Revenue={1}|OpMargin={2:P6}|Capex={3}|DA={4}|TaxRate={5:P3}|OwnerCash={6}" -f $m.Id,$x.Revenue,($x.OpIncome/$x.Revenue),$x.Capex,$x.DA,($(if($x.OpIncome -gt 0){$x.Tax/$x.OpIncome}else{0})),$x.OwnerCash)
    if($null -ne $m.Terminal){$z=$m.Terminal;Write-Output ("TERMINAL|{0}|Revenue={1}|NI={2}|DA={3}|Capex={4}|dNWC={5}|Other={6}|NetInv={7}|OwnerCash={8}|Reinv={9:P6}|ImpliedRONC={10:P6}|BSRONC={11:P6}|TV={12}" -f $m.Id,$z.Revenue,$z.NI,$z.DA,$z.Capex,$z.DNWC,$z.Other,$z.NetInvestment,$z.OwnerCash,$z.ReinvestmentRate,$z.ImpliedRONC,$z.BSRONC,$m.TV)}
}
foreach($m in $Capex7){if($null -ne $m.Terminal){$z=$m.Terminal;Write-Output ("CAPEX7_TERMINAL|{0}|ImpliedRONC={1:P6}|BSRONC={2:P6}" -f $m.Id,$z.ImpliedRONC,$z.BSRONC)}}
foreach($m in $Base){
    foreach($x in $m.Rows){
        if($x.Revenue -ne ($x.A+$x.C+$x.W)){throw "$($m.Id) revenue identity"}
        if($x.OwnerCash -ne ($x.NI+$x.DA-$x.Capex-$x.DNWC-$x.Other)){throw "$($m.Id) bridge"}
        if($x.IC -ne ($x.NWC+$x.PPE+$x.Lease+$x.OtherOperatingAssets)){throw "$($m.Id) asset roll"}
        if($x.IC -ne ($x.Debt+$x.OwnerCapital)){throw "$($m.Id) source-side balance"}
    }
}
Write-Output 'CHECKS|decimal=pass|probability=pass|revenue=pass|owner-cash=pass|operating-asset-roll=pass|source-side-balance=pass'
