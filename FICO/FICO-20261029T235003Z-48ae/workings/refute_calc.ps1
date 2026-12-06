$ErrorActionPreference = 'Stop'

# Independent refutation recomputation. All values are USD millions except per-share data.
# Decimal arithmetic only; discount factors are built by repeated multiplication.
$r = [decimal]0.0498 + [decimal]0.0420
$shares = [decimal]21.630635
$excess = [decimal]98.444
$interest = [decimal]316.5103
$baseScores = [decimal]1675.300
$baseSoftware = [decimal]854.700

$scenarios = @(
    @{
        Id='O1'; P=[decimal]0.29; G=[decimal]0.035; OldRONIC=[decimal]0.20
        SG=@([decimal].075,.070,.065,.060,.055,.050,.045,.040,.030,.030)
        WG=@([decimal].100,.100,.090,.080,.070,.060,.050,.040,.030,.030)
        SM=@([decimal].900,.900,.895,.890,.885,.880,.875,.870,.860,.860)
        WM=@([decimal].290,.300,.310,.320,.330,.340,.350,.355,.360,.360)
        Corp=@([decimal].065,.062,.059,.056,.053,.050,.047,.045,.040,.040)
        SBC=@([decimal].075,.072,.069,.066,.063,.060,.058,.055,.050,.050)
        DA=@([decimal].0065,.0066,.0067,.0068,.0069,.0070,.0070,.0070,.0070,.0070)
        Capex=@([decimal].0160,.0160,.0158,.0157,.0156,.0155,.0154,.0153,.0150,.0150)
        WC=@([decimal].0090,.0085,.0080,.0075,.0070,.0068,.0066,.0064,.0060,.0060)
    },
    @{
        Id='O2'; P=[decimal]0.24; G=[decimal]0.030; OldRONIC=[decimal]0.15
        SG=@([decimal].060,.055,.050,.045,.040,.035,.035,.030,.030,.030)
        WG=@([decimal].010,.010,.010,.015,.015,.020,.020,.020,.020,.020)
        SM=@([decimal].895,.890,.885,.880,.875,.870,.865,.860,.850,.850)
        WM=@([decimal].280,.285,.290,.290,.290,.290,.290,.290,.290,.290)
        Corp=@([decimal].065,.063,.061,.059,.057,.055,.053,.050,.045,.045)
        SBC=@([decimal].075,.073,.071,.069,.067,.065,.063,.060,.055,.055)
        DA=@([decimal].0065,.0066,.0067,.0068,.0069,.0070,.0070,.0070,.0070,.0070)
        Capex=@([decimal].0160,.0160,.0158,.0157,.0156,.0155,.0154,.0153,.0150,.0150)
        WC=@([decimal].0090,.0085,.0080,.0075,.0070,.0068,.0066,.0064,.0060,.0060)
    },
    @{
        Id='O3'; P=[decimal]0.18; G=[decimal]0.030; OldRONIC=$r
        SG=@([decimal]-.070,-.070,-.060,-.050,-.040,-.030,-.020,-.010,.010,.010)
        WG=@([decimal].120,.120,.110,.100,.090,.080,.070,.060,.040,.040)
        SM=@([decimal].880,.860,.830,.800,.780,.760,.740,.720,.700,.700)
        WM=@([decimal].290,.300,.310,.320,.330,.340,.350,.350,.350,.350)
        Corp=@([decimal].070,.068,.066,.064,.062,.060,.058,.055,.050,.050)
        SBC=@([decimal].075,.073,.071,.069,.067,.065,.063,.060,.055,.055)
        DA=@([decimal].0065,.0070,.0080,.0090,.0100,.0110,.0110,.0105,.0100,.0100)
        Capex=@([decimal].0160,.0180,.0190,.0200,.0200,.0200,.0195,.0190,.0180,.0180)
        WC=@([decimal].0090,.0090,.0085,.0080,.0080,.0078,.0076,.0074,.0070,.0070)
    },
    @{
        Id='O4'; P=[decimal]0.24; G=[decimal]0.015; OldRONIC=[decimal]0.07
        SG=@([decimal]-.090,-.080,-.070,-.060,-.040,-.020,-.010,.000,.020,.020)
        WG=@([decimal]-.020,-.020,-.010,.000,.010,.010,.015,.020,.020,.020)
        SM=@([decimal].860,.820,.760,.700,.660,.620,.600,.580,.550,.550)
        WM=@([decimal].260,.240,.220,.210,.210,.220,.230,.240,.250,.250)
        Corp=@([decimal].065,.062,.059,.056,.053,.050,.048,.047,.045,.045)
        SBC=@([decimal].070,.068,.065,.062,.058,.055,.052,.050,.045,.045)
        DA=@([decimal].0065,.0070,.0075,.0080,.0080,.0078,.0076,.0074,.0070,.0070)
        Capex=@([decimal].0160,.0150,.0140,.0130,.0120,.0115,.0110,.0105,.0100,.0100)
        WC=@([decimal].0040,.0030,.0020,.0020,.0030,.0040,.0045,.0050,.0050,.0050)
    }
)

# PowerShell requires a leading zero on the first explicitly cast decimal in each array.
$first=@{
    O1=@{SG=[decimal]0.075;WG=[decimal]0.100;SM=[decimal]0.900;WM=[decimal]0.290;Corp=[decimal]0.065;SBC=[decimal]0.075;DA=[decimal]0.0065;Capex=[decimal]0.0160;WC=[decimal]0.0090}
    O2=@{SG=[decimal]0.060;WG=[decimal]0.010;SM=[decimal]0.895;WM=[decimal]0.280;Corp=[decimal]0.065;SBC=[decimal]0.075;DA=[decimal]0.0065;Capex=[decimal]0.0160;WC=[decimal]0.0090}
    O3=@{SG=[decimal]-0.070;WG=[decimal]0.120;SM=[decimal]0.880;WM=[decimal]0.290;Corp=[decimal]0.070;SBC=[decimal]0.075;DA=[decimal]0.0065;Capex=[decimal]0.0160;WC=[decimal]0.0090}
    O4=@{SG=[decimal]-0.090;WG=[decimal]-0.020;SM=[decimal]0.860;WM=[decimal]0.260;Corp=[decimal]0.065;SBC=[decimal]0.070;DA=[decimal]0.0065;Capex=[decimal]0.0160;WC=[decimal]0.0040}
}
foreach ($s in $scenarios) { foreach ($key in @('SG','WG','SM','WM','Corp','SBC','DA','Capex','WC')) { $s[$key][0]=$first[$s.Id][$key] } }

function Get-Value($s, [string]$mode, [decimal]$discountRate) {
    $scores=$baseScores; $software=$baseSoftware; $df=[decimal]1; $pv=[decimal]0; $rows=@()
    $targetRONIC=$s.OldRONIC
    if ((($mode -eq 'corrected') -or ($mode -eq 'final') -or ($mode -eq 'joint')) -and (($s.Id -eq 'O1') -or ($s.Id -eq 'O2'))) { $targetRONIC=$r }
    for ($i=0; $i -lt 10; $i++) {
        $scores=$scores*([decimal]1+$s.SG[$i])
        $software=$software*([decimal]1+$s.WG[$i])
        $revenue=$scores+$software
        $corpRate=$s.Corp[$i]; $sbcRate=$s.SBC[$i]
        if (($mode -eq 'joint') -and ($i -ge 1)) { $corpRate=$s.Corp[0]; $sbcRate=$s.SBC[0] }
        $opIncome=($scores*$s.SM[$i])+($software*$s.WM[$i])-($revenue*$corpRate)-($revenue*$sbcRate)
        $taxRate=[decimal]0.25; if ($i -eq 0) { $taxRate=[decimal]0.245 }
        $pretax=$opIncome-$interest
        $tax=$pretax*$taxRate
        $ni=$pretax-$tax
        $nopat=$opIncome*([decimal]1-$taxRate)
        $da=$revenue*$s.DA[$i]
        $capex=$revenue*$s.Capex[$i]
        $wc=$revenue*$s.WC[$i]
        $physical=$capex-$da+$wc
        $other=[decimal]0
        if ($i -eq 0) { $other=[decimal]27 }
        if ($i -ge 5) {
            $baseForReinvestment=$ni
            if (($mode -eq 'nopat') -or ($mode -eq 'corrected') -or ($mode -eq 'final') -or ($mode -eq 'joint')) { $baseForReinvestment=$nopat }
            $needed=($s.G/$targetRONIC)*$baseForReinvestment-$physical
            if ($needed -lt 0) { $needed=[decimal]0 }
            $fade=[decimal]($i-4)/[decimal]5
            $other=$needed*$fade
        }
        $reinvestment=$physical+$other
        $ocf=$ni-$reinvestment
        $df=$df*([decimal]1+$discountRate)
        $pv=$pv+($ocf/$df)
        $rows+=@{Revenue=$revenue; OpIncome=$opIncome; NI=$ni; NOPAT=$nopat; DA=$da; Capex=$capex; WC=$wc; Other=$other; Reinvestment=$reinvestment; OCF=$ocf; DF=$df}
    }
    $last=$rows[9]
    $tv=$last.OCF*([decimal]1+$s.G)/($discountRate-$s.G)
    if (($mode -eq 'final') -or ($mode -eq 'joint')) {
        $afterTaxInterest=$interest*([decimal]1-[decimal]0.25)
        $operatingOwnerCash=$last.OCF+$afterTaxInterest
        $tv=($operatingOwnerCash*([decimal]1+$s.G)/($discountRate-$s.G))-($afterTaxInterest/$discountRate)
    }
    $pvtv=$tv/$last.DF
    $equity=$pv+$pvtv+$excess
    $shareDenominator=$shares
    if ($mode -eq 'joint') { $shareDenominator=$shares-(([decimal]1.055103/[decimal]0.80)-[decimal]1.055103) }
    return @{Rows=$rows; PV=$pv; TV=$tv; PVTV=$pvtv; Equity=$equity; PerShare=$equity/$shareDenominator; TargetRONIC=$targetRONIC; Shares=$shareDenominator}
}

"CHECK|Rate={0:P2}|Probability={1:F12}" -f $r,([decimal]0.29+[decimal]0.24+[decimal]0.18+[decimal]0.24+[decimal]0.05)

# TTM = FY2025 + 9M2026 - 9M2025. Working capital is the operating cash-flow-line investment definition.
$ttmRevenue=[decimal]1990.869+[decimal]1877.824-[decimal]1475.118
$ttmNI=[decimal]651.946+[decimal]660.003-[decimal]496.932
$ttmDA=[decimal]14.952+[decimal]12.123-[decimal]10.931
$ttmCapex=[decimal]39.407+[decimal]27.846-[decimal]26.582
$ttmWC=[decimal]18.547+[decimal]66.268-[decimal]64.961
$ttmOCF=$ttmNI+$ttmDA-$ttmCapex-$ttmWC
"BASELINE|Revenue={0:F3}|NI={1:F3}|DA={2:F3}|Capex={3:F3}|WC={4:F3}|OCF={5:F3}" -f $ttmRevenue,$ttmNI,$ttmDA,$ttmCapex,$ttmWC,$ttmOCF

$oldWeighted=[decimal]0; $nopatWeighted=[decimal]0; $preInterestWeighted=[decimal]0; $finalWeighted=[decimal]0; $jointWeighted=[decimal]0
foreach ($s in $scenarios) {
    $old=Get-Value $s 'old' $r
    $nopat=Get-Value $s 'nopat' $r
    $corrected=Get-Value $s 'corrected' $r
    $final=Get-Value $s 'final' $r
    $joint=Get-Value $s 'joint' $r
    $low=Get-Value $s 'final' ([decimal]0.0818)
    $high=Get-Value $s 'final' ([decimal]0.1018)
    $oldWeighted+=$s.P*$old.PerShare
    $nopatWeighted+=$s.P*$nopat.PerShare
    $preInterestWeighted+=$s.P*$corrected.PerShare
    $finalWeighted+=$s.P*$final.PerShare
    $jointWeighted+=$s.P*$joint.PerShare
    "VALUE|{0}|Old={1:F6}|NOPAT={2:F6}|PreInterest={3:F6}|Final={4:F6}|NOPATEffect={5:F6}|MoatEffect={6:F6}|InterestEffect={7:F6}|LowRate={8:F6}|HighRate={9:F6}" -f $s.Id,$old.PerShare,$nopat.PerShare,$corrected.PerShare,$final.PerShare,($nopat.PerShare-$old.PerShare),($corrected.PerShare-$nopat.PerShare),($final.PerShare-$corrected.PerShare),$low.PerShare,$high.PerShare
    $last=$final.Rows[9]
    $riRate=$last.Reinvestment/$last.NOPAT
    $implied=$s.G/$riRate
    "TERMINAL|{0}|Revenue={1:F3}|NOPAT={2:F3}|NI={3:F3}|DA={4:F3}|Capex={5:F3}|WC={6:F3}|Other={7:F3}|Reinvest={8:F3}|OCF={9:F3}|RIRate={10:P4}|ImpliedRONIC={11:P4}|TargetRONIC={12:P4}|PVExplicit={13:F3}|PVTV={14:F3}" -f $s.Id,$last.Revenue,$last.NOPAT,$last.NI,$last.DA,$last.Capex,$last.WC,$last.Other,$last.Reinvestment,$last.OCF,$riRate,$implied,$final.TargetRONIC,$final.PV,$final.PVTV
    "SCHEDULE|{0}|Period|Other|OCF|NOPAT|Reinvestment" -f $s.Id
    for ($i=0; $i -lt 10; $i++) {
        $x=$final.Rows[$i]
        "SCHEDULE|{0}|P{1}|{2:F3}|{3:F3}|{4:F3}|{5:F3}" -f $s.Id,($i+1),$x.Other,$x.OCF,$x.NOPAT,$x.Reinvestment
    }
    "JOINT|{0}|Value={1:F6}|Effect={2:F6}|Shares={3:F6}" -f $s.Id,$joint.PerShare,($joint.PerShare-$final.PerShare),$joint.Shares
}

# O5: generated cash retained inside a company that then restructures is not a pre-event common receipt.
$o5Old=([decimal]2362.129*[decimal]0.02/([decimal]1+$r))/$shares
$o5Corrected=[decimal]0
$oldWeighted+=[decimal]0.05*$o5Old
$nopatWeighted+=[decimal]0.05*$o5Old
$preInterestWeighted+=[decimal]0.05*$o5Corrected
$finalWeighted+=[decimal]0.05*$o5Corrected
$jointWeighted+=[decimal]0.05*$o5Corrected
"VALUE|O5|Old={0:F6}|NOPAT={0:F6}|Corrected={1:F6}|ReceiptEffect={2:F6}" -f $o5Old,$o5Corrected,($o5Corrected-$o5Old)
"WEIGHTED|Old={0:F6}|NOPAT={1:F6}|PreInterest={2:F6}|Final={3:F6}|NOPATEffect={4:F6}|MoatEffect={5:F6}|InterestEffect={6:F6}|O5Effect={7:F6}" -f $oldWeighted,$nopatWeighted,$preInterestWeighted,$finalWeighted,($nopatWeighted-$oldWeighted),($preInterestWeighted-$nopatWeighted-[decimal]0.05*($o5Corrected-$o5Old)),($finalWeighted-$preInterestWeighted),(([decimal]0.05)*($o5Corrected-$o5Old))
"JOINTWEIGHTED|Value={0:F6}|Effect={1:F6}" -f $jointWeighted,($jointWeighted-$finalWeighted)
