# CHTR Stage 03 model: outcome DCFs, partition tests, and sensitivities.
# All monetary amounts are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Arr([string]$x) { return @($x.Split(',') | ForEach-Object { D $_.Trim() }) }
function F([decimal]$x, [int]$n = 1) { return $x.ToString("N$n", [Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$x, [int]$n = 2) { return ($x * 100).ToString("N$n", [Globalization.CultureInfo]::InvariantCulture) + '%' }
function MaxD([decimal]$a,[decimal]$b){if($a -ge $b){return $a}else{return $b}}
function MinD([decimal]$a,[decimal]$b){if($a -le $b){return $a}else{return $b}}

# Smoke test required by the analytical policy.
$smoke = ((D '2') + (D '3')) * (D '4')
if ($smoke -ne (D '20')) { throw 'Decimal arithmetic smoke test failed.' }

# Common constants.
$Treasury10Y = D '0.0486'
$ImpliedERP = D '0.0441'
$R = $Treasury10Y + $ImpliedERP
$Shares = D '177.382160'
$ExcessAssets = D '73'
$ReportedDebt = D '107052'
$DeferredPaymentDebt = D '1180'
$MandatoryPreferredLiability = D '159'
$OpeningDebt = $ReportedDebt + $DeferredPaymentDebt + $MandatoryPreferredLiability
$BookEquityAllEconomicClaims = D '29820'
$OpeningInvestedCapital = $OpeningDebt + $BookEquityAllEconomicClaims - $ExcessAssets
$L = $OpeningDebt / $OpeningInvestedCapital
$TaxRate = D '0.25'
$EipGrossOpening = D '2400'
$EipFacilityOpening = D '1696'
$EipFundedShare = $EipFacilityOpening / $EipGrossOpening
$OpeningFixedIntangibles = D '166540'
$OpeningOperatingNetOther = $OpeningInvestedCapital - $OpeningFixedIntangibles

# Q3 2026 pro-forma combined operating anchors.
$StartInternet = D '34.314'
$StartMobile = D '13.452'
$StartVideo = D '13.801'
$StartVoice = D '6.143'
$StartPassings = D '70.706'
$InternetAnnualArpu = (D '7097') * (D '4') / $StartInternet
$MobileAnnualArpu = (D '1158') * (D '4') / $StartMobile
$VideoAnnualArpu = (D '3609') * (D '4') / $StartVideo
$VoiceAnnualArpu = (D '366') * (D '4') / $StartVoice
$CommercialRevenue = D '10764'
$AdsOtherRevenue = D '5943' # LTM advertising 1,834 + other 4,109.

$Periods = 1..10
$EndDates = @('2027-11-09','2028-11-09','2029-11-09','2030-11-09','2031-11-09','2032-11-09','2033-11-09','2034-11-09','2035-11-09','2036-11-09')

$OutcomeInputs = @{
    O1 = @{
        Name='Converged Revival'; Probability=D '0.24'; TerminalGrowth=D '0.020'; DefaultPeriod=0
        InternetAdds=Arr '-0.45,-0.10,0.10,0.20,0.25,0.30,0.30,0.25,0.20,0.15'
        InternetArpu=Arr '-0.005,0.000,0.005,0.010,0.015,0.018,0.020,0.020,0.020,0.020'
        MobileAdds=Arr '1.60,1.50,1.30,1.10,0.90,0.75,0.60,0.50,0.40,0.30'
        MobileArpu=Arr '0.010,0.012,0.015,0.018,0.020,0.020,0.020,0.020,0.020,0.020'
        VideoAdds=Arr '-1.60,-1.45,-1.30,-1.15,-1.00,-0.85,-0.70,-0.60,-0.50,-0.40'
        VideoArpu=Arr '-0.010,0.000,0.005,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
        VoiceAdds=Arr '-0.80,-0.70,-0.60,-0.50,-0.40,-0.32,-0.25,-0.20,-0.15,-0.10'
        VoiceArpu=Arr '-0.010,0.000,0.005,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
        CommercialGrowth=Arr '0.010,0.015,0.020,0.025,0.025,0.025,0.025,0.025,0.022,0.020'
        AdsOtherGrowth=Arr '0.025,0.030,0.035,0.040,0.040,0.035,0.030,0.028,0.025,0.022'
        PassingAdds=Arr '1.50,1.35,1.20,1.05,0.90,0.80,0.70,0.60,0.50,0.40'
        AdjEbitdaMargin=Arr '0.413,0.430,0.443,0.452,0.455,0.454,0.452,0.450,0.448,0.446'
        SbcPct=Arr '0.0100,0.0098,0.0095,0.0093,0.0090,0.0088,0.0086,0.0084,0.0082,0.0080'
        DaPct=Arr '0.183,0.180,0.176,0.171,0.166,0.162,0.158,0.153,0.149,0.145'
        CapexPct=Arr '0.172,0.166,0.162,0.160,0.159,0.160,0.161,0.162,0.164,0.165'
        WcPct=Arr '0.0050,0.0050,0.0050,0.0048,0.0045,0.0042,0.0040,0.0038,0.0035,0.0032'
        Integration=Arr '1000,600,250,100,50,0,0,0,0,0'
        InterestRate=Arr '0.0535,0.0540,0.0550,0.0560,0.0570,0.0580,0.0585,0.0590,0.0595,0.0600'
        TerminalInterest=D '0.0600'
    }
    O2 = @{
        Name='Cash Harvest'; Probability=D '0.49'; TerminalGrowth=D '0.010'; DefaultPeriod=0
        InternetAdds=Arr '-0.65,-0.60,-0.55,-0.50,-0.45,-0.40,-0.35,-0.30,-0.25,-0.20'
        InternetArpu=Arr '-0.005,0.000,0.005,0.008,0.010,0.010,0.010,0.010,0.010,0.010'
        MobileAdds=Arr '1.30,1.15,1.00,0.85,0.70,0.55,0.45,0.35,0.25,0.20'
        MobileArpu=Arr '0.005,0.008,0.010,0.010,0.012,0.012,0.012,0.012,0.012,0.012'
        VideoAdds=Arr '-1.80,-1.65,-1.50,-1.35,-1.20,-1.05,-0.90,-0.75,-0.60,-0.45'
        VideoArpu=Arr '-0.015,-0.005,0.000,0.005,0.008,0.008,0.008,0.008,0.008,0.008'
        VoiceAdds=Arr '-0.85,-0.75,-0.65,-0.55,-0.45,-0.36,-0.28,-0.22,-0.16,-0.12'
        VoiceArpu=Arr '-0.010,0.000,0.005,0.008,0.008,0.008,0.008,0.008,0.008,0.008'
        CommercialGrowth=Arr '0.005,0.010,0.012,0.015,0.015,0.015,0.015,0.015,0.012,0.010'
        AdsOtherGrowth=Arr '0.015,0.020,0.020,0.020,0.018,0.015,0.012,0.010,0.010,0.010'
        PassingAdds=Arr '1.40,1.20,1.05,0.90,0.75,0.65,0.55,0.45,0.35,0.30'
        AdjEbitdaMargin=Arr '0.408,0.420,0.428,0.430,0.428,0.425,0.422,0.420,0.418,0.416'
        SbcPct=Arr '0.0100,0.0098,0.0096,0.0095,0.0094,0.0093,0.0092,0.0091,0.0090,0.0090'
        DaPct=Arr '0.183,0.180,0.177,0.174,0.171,0.169,0.167,0.165,0.163,0.160'
        CapexPct=Arr '0.173,0.166,0.162,0.161,0.161,0.162,0.164,0.166,0.169,0.172'
        WcPct=Arr '0.0045,0.0045,0.0043,0.0042,0.0040,0.0040,0.0040,0.0040,0.0040,0.0040'
        Integration=Arr '1200,800,400,200,100,50,0,0,0,0'
        InterestRate=Arr '0.0535,0.0550,0.0570,0.0590,0.0600,0.0610,0.0615,0.0620,0.0620,0.0620'
        TerminalInterest=D '0.0620'
    }
    O3 = @{
        Name='Access Erosion'; Probability=D '0.22'; TerminalGrowth=D '-0.015'; DefaultPeriod=0
        InternetAdds=Arr '-1.00,-1.10,-1.20,-1.25,-1.30,-1.25,-1.15,-1.05,-0.95,-0.85'
        InternetArpu=Arr '-0.010,-0.010,-0.008,-0.005,0.000,0.000,0.002,0.003,0.004,0.005'
        MobileAdds=Arr '0.80,0.65,0.50,0.35,0.20,0.10,0.05,0.00,-0.05,-0.05'
        MobileArpu=Arr '-0.010,-0.010,-0.005,0.000,0.000,0.000,0.000,0.000,0.000,0.000'
        VideoAdds=Arr '-2.00,-1.90,-1.80,-1.65,-1.50,-1.30,-1.10,-0.90,-0.70,-0.50'
        VideoArpu=Arr '-0.020,-0.015,-0.010,-0.005,0.000,0.000,0.000,0.000,0.000,0.000'
        VoiceAdds=Arr '-0.95,-0.85,-0.75,-0.65,-0.55,-0.45,-0.35,-0.25,-0.18,-0.12'
        VoiceArpu=Arr '-0.015,-0.010,-0.005,0.000,0.000,0.000,0.000,0.000,0.000,0.000'
        CommercialGrowth=Arr '0.000,0.000,-0.005,-0.005,-0.010,-0.010,-0.010,-0.010,-0.008,-0.005'
        AdsOtherGrowth=Arr '0.000,-0.005,-0.010,-0.015,-0.020,-0.020,-0.020,-0.015,-0.010,-0.005'
        PassingAdds=Arr '1.20,1.00,0.85,0.70,0.55,0.45,0.35,0.30,0.25,0.20'
        AdjEbitdaMargin=Arr '0.395,0.395,0.390,0.388,0.385,0.385,0.384,0.383,0.382,0.380'
        SbcPct=Arr '0.0100,0.0100,0.0100,0.0100,0.0100,0.0100,0.0100,0.0100,0.0100,0.0100'
        DaPct=Arr '0.185,0.187,0.189,0.191,0.193,0.195,0.196,0.196,0.195,0.190'
        CapexPct=Arr '0.180,0.181,0.183,0.185,0.187,0.189,0.190,0.190,0.188,0.185'
        WcPct=Arr '0.0030,0.0025,0.0020,0.0015,0.0010,0.0005,0.0000,-0.0005,-0.0010,-0.0010'
        Integration=Arr '1400,1000,700,500,300,200,100,50,0,0'
        InterestRate=Arr '0.0550,0.0570,0.0590,0.0610,0.0620,0.0630,0.0640,0.0650,0.0650,0.0650'
        TerminalInterest=D '0.0650'
    }
    O4 = @{
        Name='Credit Break'; Probability=D '0.05'; TerminalGrowth=D '0'; DefaultPeriod=4
        InternetAdds=Arr '-1.10,-1.30,-1.50,-1.60,-1.60,-1.60,-1.60,-1.60,-1.60,-1.60'
        InternetArpu=Arr '-0.010,-0.015,-0.020,-0.025,-0.025,-0.025,-0.025,-0.025,-0.025,-0.025'
        MobileAdds=Arr '0.60,0.35,0.10,-0.10,-0.20,-0.30,-0.30,-0.30,-0.30,-0.30'
        MobileArpu=Arr '-0.015,-0.020,-0.025,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030'
        VideoAdds=Arr '-2.10,-2.10,-2.00,-1.80,-1.50,-1.20,-1.00,-0.80,-0.60,-0.40'
        VideoArpu=Arr '-0.025,-0.025,-0.025,-0.025,-0.025,-0.025,-0.025,-0.025,-0.025,-0.025'
        VoiceAdds=Arr '-1.00,-0.90,-0.80,-0.70,-0.60,-0.50,-0.40,-0.30,-0.20,-0.10'
        VoiceArpu=Arr '-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020'
        CommercialGrowth=Arr '-0.005,-0.010,-0.020,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030'
        AdsOtherGrowth=Arr '-0.010,-0.020,-0.030,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050,-0.050'
        PassingAdds=Arr '1.00,0.80,0.60,0.40,0.20,0.10,0.10,0.10,0.10,0.10'
        AdjEbitdaMargin=Arr '0.380,0.350,0.300,0.240,0.200,0.180,0.160,0.140,0.120,0.100'
        SbcPct=Arr '0.0100,0.0100,0.0100,0.0100,0.0100,0.0100,0.0100,0.0100,0.0100,0.0100'
        DaPct=Arr '0.185,0.190,0.200,0.210,0.220,0.230,0.240,0.250,0.260,0.270'
        CapexPct=Arr '0.185,0.190,0.200,0.220,0.220,0.220,0.220,0.220,0.220,0.220'
        WcPct=Arr '0.0030,0.0020,0.0010,0.0000,0,0,0,0,0,0'
        Integration=Arr '1600,1200,900,3000,0,0,0,0,0,0'
        InterestRate=Arr '0.0550,0.0650,0.0950,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200'
        TerminalInterest=D '0.1200'
    }
}

function Build-Outcome([string]$id, [decimal]$borrowShare, [bool]$freezePostP5) {
    $x = $OutcomeInputs[$id]
    $rows = @()
    $internet=$StartInternet; $mobile=$StartMobile; $video=$StartVideo; $voice=$StartVoice; $passings=$StartPassings
    $internetArpu=$InternetAnnualArpu; $mobileArpu=$MobileAnnualArpu; $videoArpu=$VideoAnnualArpu; $voiceArpu=$VoiceAnnualArpu
    $commercial=$CommercialRevenue; $adsOther=$AdsOtherRevenue; $eipGross=$EipGrossOpening
    $debt=$OpeningDebt; $ic=$OpeningInvestedCapital; $fixed=$OpeningFixedIntangibles; $netOther=$OpeningOperatingNetOther
    $discountFactor=D '1'; $pv=D '0'; $priorConnectivityPerPassing=$null; $declineStreak=0; $lowOcfStreak=0
    for ($i=0; $i -lt 10; $i++) {
        $defaulted = ($x.DefaultPeriod -gt 0 -and ($i+1) -ge $x.DefaultPeriod)
        $internetStart=$internet; $mobileStart=$mobile; $videoStart=$video; $voiceStart=$voice
        $internet += $x.InternetAdds[$i]; $mobile += $x.MobileAdds[$i]; $video = MaxD (D '0') ($video + $x.VideoAdds[$i]); $voice=MaxD (D '0') ($voice+$x.VoiceAdds[$i]); $passings += $x.PassingAdds[$i]
        $internetArpu *= ((D '1')+$x.InternetArpu[$i]); $mobileArpu *= ((D '1')+$x.MobileArpu[$i]); $videoArpu *= ((D '1')+$x.VideoArpu[$i]); $voiceArpu *= ((D '1')+$x.VoiceArpu[$i])
        $internetRev=(($internetStart+$internet)/(D '2'))*$internetArpu
        $mobileRev=(($mobileStart+$mobile)/(D '2'))*$mobileArpu
        $videoRev=(($videoStart+$video)/(D '2'))*$videoArpu
        $voiceRev=(($voiceStart+$voice)/(D '2'))*$voiceArpu
        $commercial *= ((D '1')+$x.CommercialGrowth[$i]); $adsOther *= ((D '1')+$x.AdsOtherGrowth[$i])
        $revenue=$internetRev+$mobileRev+$videoRev+$voiceRev+$commercial+$adsOther
        $connPerPassing=($internetRev+$mobileRev)/$passings
        if ($null -ne $priorConnectivityPerPassing -and $connPerPassing -lt $priorConnectivityPerPassing) { $declineStreak++ } else { $declineStreak=0 }
        $priorConnectivityPerPassing=$connPerPassing

        $mIndex = if ($freezePostP5 -and $i -ge 5) { 4 } else { $i }
        $adjMargin=$x.AdjEbitdaMargin[$mIndex]; $sbcPct=$x.SbcPct[$mIndex]; $daPct=$x.DaPct[$mIndex]; $capexPct=$x.CapexPct[$mIndex]; $wcPct=$x.WcPct[$mIndex]
        $adjEbitda=$revenue*$adjMargin; $sbc=$revenue*$sbcPct; $cashEbitda=$adjEbitda-$sbc; $da=$revenue*$daPct; $ebit=$cashEbitda-$da
        $interest=$debt*$x.InterestRate[$i]; $pretax=$ebit-$interest; $tax=if($pretax -gt 0){$pretax*$TaxRate}else{D '0'}; $netIncome=$pretax-$tax
        $capex=$revenue*$capexPct
        $wcInv=$revenue*$wcPct
        $newEipGross=$EipGrossOpening*($mobile/$StartMobile)
        $eipOwnerInv=($newEipGross-$eipGross)*((D '1')-$EipFundedShare)
        $eipGross=$newEipGross
        $integration=if($freezePostP5 -and $i -ge 5){D '0'}else{$x.Integration[$i]}
        $otherInv=$eipOwnerInv+$integration
        $netInvestment=$capex-$da+$wcInv+$otherInv
        $netBorrowing=$borrowShare*$netInvestment
        $ownerCash=$netIncome+$da-$capex-$wcInv-$otherInv+$netBorrowing
        $normalizedOwnerCash=$ownerCash+$integration*((D '1')-$borrowShare)
        $debtEnd=$debt+$netBorrowing; $icEnd=$ic+$netInvestment; $fixedEnd=$fixed+$capex-$da; $netOtherEnd=$icEnd-$fixedEnd
        $netLeverage=if($adjEbitda -ne 0){$debtEnd/$adjEbitda}else{D '99'}
        if (($i+1) -ge 4 -and $normalizedOwnerCash/$revenue -le (D '0.02')) {$lowOcfStreak++} else {$lowOcfStreak=0}
        $discountFactor *= ((D '1')+$R)
        $receipt=$ownerCash
        if($id -eq 'O4' -and $receipt -gt 0){$receipt=D '0'} # trapped for creditors in the credit-break path.
        if($id -eq 'O4' -and ($i+1) -gt $x.DefaultPeriod){$receipt=D '0'}
        $pv += $receipt/$discountFactor
        $rows += [pscustomobject]@{
            P=$i+1; End=$EndDates[$i]; Default=[int]$defaulted; Revenue=$revenue; InternetRev=$internetRev; MobileRev=$mobileRev; VideoRev=$videoRev; VoiceRev=$voiceRev; CommercialRev=$commercial; AdsOtherRev=$adsOther
            Internet=$internet; InternetAdd=$x.InternetAdds[$i]; Mobile=$mobile; Video=$video; Voice=$voice; Passings=$passings; ConnPerPassing=$connPerPassing; ConnDecline3=[int]($declineStreak -ge 3)
            AdjEbitda=$adjEbitda; AdjMargin=$adjMargin; SBC=$sbc; CashEbitda=$cashEbitda; DA=$da; EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            Capex=$capex; WCInv=$wcInv; EipOwnerInv=$eipOwnerInv; Integration=$integration; OtherInv=$otherInv; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; NormOwnerCash=$normalizedOwnerCash; NormOcfMargin=$normalizedOwnerCash/$revenue
            FixedAssets=$fixedEnd; NetOtherOperating=$netOtherEnd; InvestedCapital=$icEnd; Debt=$debtEnd; EipGross=$eipGross; EipFacility=$eipGross*$EipFundedShare; NetLeverage=$netLeverage; LowOcf2=[int]($lowOcfStreak -ge 2); Receipt=$receipt; DF=$discountFactor
        }
        $debt=$debtEnd; $ic=$icEnd; $fixed=$fixedEnd; $netOther=$netOtherEnd
    }
    $explicitPV=$pv; $terminal=$null; $tv=D '0'; $terminalPV=D '0'
    if($id -ne 'O4') {
        $last=$rows[-1]; $g=$x.TerminalGrowth; $terminalRevenue=$last.Revenue*((D '1')+$g)
        $adjEbitda=$terminalRevenue*$last.AdjMargin; $sbc=$terminalRevenue*($x.SbcPct[9]); $cashEbitda=$adjEbitda-$sbc; $da=$terminalRevenue*($x.DaPct[9]); $ebit=$cashEbitda-$da
        $interest=$last.Debt*$x.TerminalInterest; $pretax=$ebit-$interest; $tax=if($pretax -gt 0){$pretax*$TaxRate}else{D '0'}; $ni=$pretax-$tax
        $capex=$terminalRevenue*($x.CapexPct[9]); $wc=$terminalRevenue*($x.WcPct[9]); $eipOwner=$last.EipGross*((D '1')-$EipFundedShare)*$g; $other=$eipOwner
        $netInv=$capex-$da+$wc+$other; $nb=$borrowShare*$netInv; $ocf=$ni+$da-$capex-$wc-$other+$nb
        $nopat=$ebit*((D '1')-$TaxRate); $reinvRate=if($nopat -ne 0){$netInv/$nopat}else{D '0'}; $ronic=if($reinvRate -ne 0){$g/$reinvRate}else{D '0'}
        $icEnd=$last.InvestedCapital+$netInv; $debtEnd=$last.Debt+$nb
        $terminal=[pscustomobject]@{Revenue=$terminalRevenue; Growth=$g; AdjMargin=$last.AdjMargin; SBC=$sbc; DA=$da; Capex=$capex; WCInv=$wc; OtherInv=$other; NetInvestment=$netInv; NetBorrowing=$nb; NetIncome=$ni; OwnerCash=$ocf; NOPAT=$nopat; ReinvestmentRate=$reinvRate; RONIC=$ronic; InvestedCapital=$icEnd; Debt=$debtEnd; BookROIC=$nopat/$icEnd}
        $tv=$ocf/($R-$g)
        $terminalPV=$tv/$rows[-1].DF
        $pv += $terminalPV
    }
    $unfloored=$pv+$ExcessAssets
    $equity=MaxD (D '0') $unfloored
    $perShare=$equity/$Shares
    return [pscustomobject]@{ID=$id; Name=$x.Name; Probability=$x.Probability; Rows=$rows; Terminal=$terminal; ExplicitPV=$explicitPV; TerminalPV=$terminalPV; PV=$pv; TV=$tv; UnflooredEquity=$unfloored; Equity=$equity; PerShare=$perShare; BorrowShare=$borrowShare; Frozen=$freezePostP5}
}

function Value-AtRate($model,[decimal]$rate) {
    $pv=D '0'
    $df=D '1'
    foreach($row in $model.Rows) {
        $df*=((D '1')+$rate)
        $pv += $row.Receipt/$df
    }
    if($null -ne $model.Terminal) {
        $tv=$model.Terminal.OwnerCash/($rate-$model.Terminal.Growth)
        $pv += $tv/$df
    }
    return (MaxD (D '0') ($pv+$ExcessAssets))/$Shares
}

$Models=@{}; $NoBorrowModels=@{}; $FrozenModels=@{}
foreach($id in @('O1','O2','O3','O4')) {
    $Models[$id]=Build-Outcome $id $L $false
    $NoBorrowModels[$id]=Build-Outcome $id (D '0') $false
    $FrozenModels[$id]=Build-Outcome $id $L $true
}

# Partition checks.
function Partition-Result($model) {
    $rows=$model.Rows
    if(@($rows | Where-Object {$_.Default -eq 1}).Count -gt 0){return 'O4'}
    $p5=$rows[4]; $p10=$rows[9]
    $twoNonNegByP5=$false
    for($j=1;$j -le 4;$j++){if($rows[$j-1].InternetAdd -ge 0 -and $rows[$j].InternetAdd -ge 0){$twoNonNegByP5=$true}}
    $p8p10NonNeg=@($rows[7..9] | Where-Object {$_.InternetAdd -ge 0}).Count
    $lateAvg=(($rows[7].NormOcfMargin+$rows[8].NormOcfMargin+$rows[9].NormOcfMargin)/(D '3'))
    $lateMin=MinD $rows[7].NormOcfMargin (MinD $rows[8].NormOcfMargin $rows[9].NormOcfMargin)
    $o1=$twoNonNegByP5 -and $p10.Internet -ge $p5.Internet -and $p8p10NonNeg -ge 2 -and $lateAvg -ge (D '0.06') -and $lateMin -ge (D '0.04')
    if($o1){return 'O1'}
    $threeDeclines=(@($rows | Where-Object {$_.ConnDecline3 -eq 1}).Count -gt 0)
    $customerThreshold=(($p5.Internet -le (D '29.167')) -or ($p10.Internet -le (D '27.451')))
    $lowCash=(@($rows | Where-Object {$_.LowOcf2 -eq 1}).Count -gt 0)
    $niLev=($p10.NetIncome -le 0 -and $p10.NetLeverage -gt (D '4.5'))
    if(($customerThreshold -and $threeDeclines) -or $lowCash -or $niLev){return 'O3'}
    return 'O2'
}

Write-Output "SMOKE_TEST=$smoke"
Write-Output "RISK_FREE=$(P $Treasury10Y 2) ERP=$(P $ImpliedERP 2) R=$(P $R 2)"
Write-Output "OPENING_DEBT=$(F $OpeningDebt 1) OPENING_IC=$(F $OpeningInvestedCapital 1) L=$(P $L 6) EIP_FUNDED=$(P $EipFundedShare 4)"
foreach($id in @('O1','O2','O3','O4')) {
    $m=$Models[$id]; $nb=$NoBorrowModels[$id]; $fr=$FrozenModels[$id]
    Write-Output "RESULT $id $($m.Name): PER_SHARE=$(F $m.PerShare 2) UNFLOORED_EQUITY=$(F $m.UnflooredEquity 1) EXPLICIT_PV=$(F $m.ExplicitPV 1) TERMINAL_PV=$(F $m.TerminalPV 1) TV_END_P10=$(F $m.TV 1) NO_BORROW=$(F $nb.PerShare 2) FREEZE_P5=$(F $fr.PerShare 2) RATE_MINUS100=$(F (Value-AtRate $m ($R-(D '0.01'))) 2) RATE_PLUS100=$(F (Value-AtRate $m ($R+(D '0.01'))) 2) PARTITION=$(Partition-Result $m)"
    if($null -ne $m.Terminal){Write-Output "TERMINAL ${id}: REV=$(F $m.Terminal.Revenue 1) G=$(P $m.Terminal.Growth 2) MARGIN=$(P $m.Terminal.AdjMargin 2) DA=$(F $m.Terminal.DA 1) CAPEX=$(F $m.Terminal.Capex 1) WC=$(F $m.Terminal.WCInv 1) OTHER=$(F $m.Terminal.OtherInv 1) NETINV=$(F $m.Terminal.NetInvestment 1) OCF=$(F $m.Terminal.OwnerCash 1) REINV=$(P $m.Terminal.ReinvestmentRate 2) RONIC=$(P $m.Terminal.RONIC 2) IC=$(F $m.Terminal.InvestedCapital 1) BOOKROIC=$(P $m.Terminal.BookROIC 2)"}
    Write-Output 'P|END|REV|INT_REV|MOB_REV|VID_REV|VOICE_REV|COMM|ADS_OTHER|INT_CUST|INT_ADD|MOBILE|VIDEO|PASSINGS|CONN_PER_PASS|ADJ_EBITDA|ADJ_M|SBC|DA|EBIT|INTEREST|PRETAX|TAX|NI|CAPEX|WC|EIP_INV|INTEGRATION|OTHER_INV|NET_INV|NET_BORROW|OCF|NORM_OCF_M|FIXED|NET_OTHER|IC|DEBT|NET_LEV|DEFAULT|DECLINE3|LOW_OCF2'
    foreach($z in $m.Rows){
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}|{22}|{23}|{24}|{25}|{26}|{27}|{28}|{29}|{30}|{31}|{32}|{33}|{34}|{35}|{36}|{37}|{38}|{39}|{40}" -f $z.P,$z.End,(F $z.Revenue),(F $z.InternetRev),(F $z.MobileRev),(F $z.VideoRev),(F $z.VoiceRev),(F $z.CommercialRev),(F $z.AdsOtherRev),(F $z.Internet 3),(F $z.InternetAdd 3),(F $z.Mobile 3),(F $z.Video 3),(F $z.Passings 3),(F $z.ConnPerPassing 2),(F $z.AdjEbitda),(P $z.AdjMargin 2),(F $z.SBC),(F $z.DA),(F $z.EBIT),(F $z.Interest),(F $z.Pretax),(F $z.Tax),(F $z.NetIncome),(F $z.Capex),(F $z.WCInv),(F $z.EipOwnerInv),(F $z.Integration),(F $z.OtherInv),(F $z.NetInvestment),(F $z.NetBorrowing),(F $z.OwnerCash),(P $z.NormOcfMargin 2),(F $z.FixedAssets),(F $z.NetOtherOperating),(F $z.InvestedCapital),(F $z.Debt),(F $z.NetLeverage 2),$z.Default,$z.ConnDecline3,$z.LowOcf2)
    }
}

$weighted=D '0'; foreach($id in @('O1','O2','O3','O4')){$weighted += $Models[$id].Probability*$Models[$id].PerShare}
Write-Output "WEIGHTED_PER_SHARE=$(F $weighted 2) PROB_SUM=$(F (($Models.Values | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum) 9)"
