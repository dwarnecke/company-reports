$ErrorActionPreference = 'Stop'

# All calculations use Decimal arithmetic. Values are USD millions unless noted.
$r = [decimal]0.0918
$shares = [decimal]21.630635
$excess = [decimal]98.444
$interest = [decimal]316.5103
$openingIC = [decimal]1281.000
$debtFace = [decimal]5610.000
$minCash = [decimal]150.000
$baseScores = [decimal]1675.300
$baseSoftware = [decimal]854.700
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

$scenarios = @(
    @{
        Id='O1'; Name='Dual-engine renewal'; Probability=[decimal]0.29; G=[decimal]0.035; TerminalRONIC=[decimal]0.20
        ScoresGrowth=@([decimal]0.075,.070,.065,.060,.055,.050,.045,.040,.030,.030)
        SoftwareGrowth=@([decimal]0.100,.100,.090,.080,.070,.060,.050,.040,.030,.030)
        ScoresMargin=@([decimal]0.900,.900,.895,.890,.885,.880,.875,.870,.860,.860)
        SoftwareMargin=@([decimal]0.290,.300,.310,.320,.330,.340,.350,.355,.360,.360)
        Corp=@([decimal]0.065,.062,.059,.056,.053,.050,.047,.045,.040,.040)
        SBC=@([decimal]0.075,.072,.069,.066,.063,.060,.058,.055,.050,.050)
        DA=@([decimal]0.0065,.0066,.0067,.0068,.0069,.0070,.0070,.0070,.0070,.0070)
        Capex=@([decimal]0.0160,.0160,.0158,.0157,.0156,.0155,.0154,.0153,.0150,.0150)
        WC=@([decimal]0.0090,.0085,.0080,.0075,.0070,.0068,.0066,.0064,.0060,.0060)
        MortgageShare=@([decimal]80,78,76,74,72,70,68,66,64,62)
        MortgageTake=@([decimal]9.50,9.25,9.00,8.75,8.50,8.25,8.00,7.75,7.50,7.25)
        PlatformShare=@([decimal]58,65,72,78,82,85,87,89,91,92)
    },
    @{
        Id='O2'; Name='Score-funded plateau'; Probability=[decimal]0.24; G=[decimal]0.030; TerminalRONIC=[decimal]0.15
        ScoresGrowth=@([decimal]0.060,.055,.050,.045,.040,.035,.035,.030,.030,.030)
        SoftwareGrowth=@([decimal]0.010,.010,.010,.015,.015,.020,.020,.020,.020,.020)
        ScoresMargin=@([decimal]0.895,.890,.885,.880,.875,.870,.865,.860,.850,.850)
        SoftwareMargin=@([decimal]0.280,.285,.290,.290,.290,.290,.290,.290,.290,.290)
        Corp=@([decimal]0.065,.063,.061,.059,.057,.055,.053,.050,.045,.045)
        SBC=@([decimal]0.075,.073,.071,.069,.067,.065,.063,.060,.055,.055)
        DA=@([decimal]0.0065,.0066,.0067,.0068,.0069,.0070,.0070,.0070,.0070,.0070)
        Capex=@([decimal]0.0160,.0160,.0158,.0157,.0156,.0155,.0154,.0153,.0150,.0150)
        WC=@([decimal]0.0090,.0085,.0080,.0075,.0070,.0068,.0066,.0064,.0060,.0060)
        MortgageShare=@([decimal]78,75,72,69,66,63,60,58,56,54)
        MortgageTake=@([decimal]9.00,8.50,8.00,7.50,7.00,6.50,6.20,6.00,5.80,5.50)
        PlatformShare=@([decimal]58,62,66,69,71,72,73,74,74,74)
    },
    @{
        Id='O3'; Name='Software-led pivot'; Probability=[decimal]0.18; G=[decimal]0.030; TerminalRONIC=$r
        ScoresGrowth=@([decimal]-0.070,-.070,-.060,-.050,-.040,-.030,-.020,-.010,.010,.010)
        SoftwareGrowth=@([decimal]0.120,.120,.110,.100,.090,.080,.070,.060,.040,.040)
        ScoresMargin=@([decimal]0.880,.860,.830,.800,.780,.760,.740,.720,.700,.700)
        SoftwareMargin=@([decimal]0.290,.300,.310,.320,.330,.340,.350,.350,.350,.350)
        Corp=@([decimal]0.070,.068,.066,.064,.062,.060,.058,.055,.050,.050)
        SBC=@([decimal]0.075,.073,.071,.069,.067,.065,.063,.060,.055,.055)
        DA=@([decimal]0.0065,.0070,.0080,.0090,.0100,.0110,.0110,.0105,.0100,.0100)
        Capex=@([decimal]0.0160,.0180,.0190,.0200,.0200,.0200,.0195,.0190,.0180,.0180)
        WC=@([decimal]0.0090,.0090,.0085,.0080,.0080,.0078,.0076,.0074,.0070,.0070)
        MortgageShare=@([decimal]65,58,50,44,38,33,29,26,23,20)
        MortgageTake=@([decimal]8.00,7.00,6.00,5.00,4.50,4.00,3.50,3.25,3.00,2.75)
        PlatformShare=@([decimal]60,68,75,80,84,87,89,91,92,93)
    },
    @{
        Id='O4'; Name='Franchise contraction'; Probability=[decimal]0.24; G=[decimal]0.015; TerminalRONIC=[decimal]0.07
        ScoresGrowth=@([decimal]-0.090,-.080,-.070,-.060,-.040,-.020,-.010,.000,.020,.020)
        SoftwareGrowth=@([decimal]-0.020,-.020,-.010,.000,.010,.010,.015,.020,.020,.020)
        ScoresMargin=@([decimal]0.860,.820,.760,.700,.660,.620,.600,.580,.550,.550)
        SoftwareMargin=@([decimal]0.260,.240,.220,.210,.210,.220,.230,.240,.250,.250)
        Corp=@([decimal]0.065,.062,.059,.056,.053,.050,.048,.047,.045,.045)
        SBC=@([decimal]0.070,.068,.065,.062,.058,.055,.052,.050,.045,.045)
        DA=@([decimal]0.0065,.0070,.0075,.0080,.0080,.0078,.0076,.0074,.0070,.0070)
        Capex=@([decimal]0.0160,.0150,.0140,.0130,.0120,.0115,.0110,.0105,.0100,.0100)
        WC=@([decimal]0.0040,.0030,.0020,.0020,.0030,.0040,.0045,.0050,.0050,.0050)
        MortgageShare=@([decimal]60,50,42,35,29,24,20,17,15,13)
        MortgageTake=@([decimal]7.00,5.50,4.50,3.50,2.80,2.30,2.00,1.80,1.60,1.50)
        PlatformShare=@([decimal]55,59,62,65,67,69,70,71,72,72)
    }
)

function Get-ScenarioResult($s, [decimal]$discountRate, [bool]$preFade) {
    $scores = $baseScores
    $software = $baseSoftware
    $ic = $openingIC
    $inflationFactor = [decimal]1
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $rows = @()
    for ($i=0; $i -lt 10; $i++) {
        $j = $i
        if ($preFade -and $i -ge 5) { $j = 4 }
        $scores = $scores * ([decimal]1 + $s.ScoresGrowth[$j])
        $software = $software * ([decimal]1 + $s.SoftwareGrowth[$j])
        $revenue = $scores + $software
        $scoreOI = $scores * $s.ScoresMargin[$j]
        $softwareOI = $software * $s.SoftwareMargin[$j]
        $corp = $revenue * $s.Corp[$j]
        $sbc = $revenue * $s.SBC[$j]
        $opIncome = $scoreOI + $softwareOI - $corp - $sbc
        $pretax = $opIncome - $interest
        $taxRate = [decimal]0.25
        if ($i -eq 0) { $taxRate = [decimal]0.245 }
        $tax = $pretax * $taxRate
        $ni = $pretax - $tax
        $da = $revenue * $s.DA[$j]
        $capex = $revenue * $s.Capex[$j]
        $wc = $revenue * $s.WC[$j]
        $physicalReinvestment = $capex - $da + $wc
        $other = [decimal]0
        if ($i -eq 0) { $other = [decimal]27 }
        if ((-not $preFade) -and $i -ge 5) {
            $terminalRate = $s.G / $s.TerminalRONIC
            $neededOther = ($terminalRate * $ni) - $physicalReinvestment
            if ($neededOther -lt 0) { $neededOther = [decimal]0 }
            $fadeFraction = [decimal]($i - 4) / [decimal]5
            $other = $neededOther * $fadeFraction
        }
        $ocf = $ni + $da - $capex - $wc - $other
        $reinvestment = $capex - $da + $wc + $other
        $ic = $ic + $reinvestment
        $discountFactor = $discountFactor * ([decimal]1 + $discountRate)
        $pv = $ocf / $discountFactor
        $pvExplicit = $pvExplicit + $pv
        $inflationFactor = $inflationFactor * [decimal]1.02
        $realSoftware = $software / $inflationFactor
        $mortgagePass = [decimal]0
        if (($s.MortgageShare[$i] -ge 50) -and ($s.MortgageTake[$i] -ge [decimal]5)) { $mortgagePass = [decimal]1 }
        $platformPass = [decimal]0
        if (($s.PlatformShare[$i] -ge 75) -and ($realSoftware -ge [decimal]1065.700) -and ($s.SoftwareMargin[$j] -ge [decimal].30)) { $platformPass = [decimal]1 }
        $rows += @{
            Scores=$scores; Software=$software; Revenue=$revenue; ScoreOI=$scoreOI; SoftwareOI=$softwareOI
            Corp=$corp; SBC=$sbc; OpIncome=$opIncome; Interest=$interest; Pretax=$pretax; Tax=$tax; TaxRate=$taxRate
            NI=$ni; DA=$da; Capex=$capex; WC=$wc; Other=$other; OCF=$ocf; Reinvestment=$reinvestment; IC=$ic
            DF=$discountFactor; PV=$pv; RealSoftware=$realSoftware; MortgagePass=$mortgagePass; PlatformPass=$platformPass
        }
    }
    $last = $rows[9]
    $tv = $last.OCF * ([decimal]1 + $s.G) / ($discountRate - $s.G)
    $pvTV = $tv / $last.DF
    $equity = $pvExplicit + $pvTV + $excess
    $perShare = $equity / $shares
    return @{Rows=$rows; PVExplicit=$pvExplicit; TV=$tv; PVTV=$pvTV; Equity=$equity; PerShare=$perShare}
}

foreach ($s in $scenarios) {
    $result = Get-ScenarioResult $s $r $false
    $low = Get-ScenarioResult $s ([decimal]0.0818) $false
    $high = Get-ScenarioResult $s ([decimal]0.1018) $false
    $pre = Get-ScenarioResult $s $r $true
    "SCENARIO|$($s.Id)|$($s.Name)|$($s.Probability)"
    "Period|End|ScoresRev|SoftwareRev|Revenue|ScoreMargin|SoftwareMargin|ScoreOI|SoftwareOI|Corp|SBC|OpIncome|Interest|Pretax|Tax|NI|DA|Capex|WC|OtherReinv|OCF|OCFMargin|InvestedCapital|DiscountFactor|PV_OCF"
    for ($i=0; $i -lt 10; $i++) {
        $x=$result.Rows[$i]
        "P$($i+1)|$($dates[$i])|{0:F1}|{1:F1}|{2:F1}|{3:P1}|{4:P1}|{5:F1}|{6:F1}|{7:F1}|{8:F1}|{9:F1}|{10:F1}|{11:F1}|{12:F1}|{13:F1}|{14:F1}|{15:F1}|{16:F1}|{17:F1}|{18:F1}|{19:P1}|{20:F1}|{21:F4}|{22:F1}" -f $x.Scores,$x.Software,$x.Revenue,$s.ScoresMargin[$i],$s.SoftwareMargin[$i],$x.ScoreOI,$x.SoftwareOI,$x.Corp,$x.SBC,$x.OpIncome,$x.Interest,$x.Pretax,$x.Tax,$x.NI,$x.DA,$x.Capex,$x.WC,$x.Other,$x.OCF,($x.OCF/$x.Revenue),$x.IC,$x.DF,$x.PV
    }
    "TESTS"
    "Period|MortgageShare|RealTake|MortgagePass|PlatformShare|RealSoftwareRev|SoftwareMargin|PlatformPass|CapitalBreak"
    for ($i=0; $i -lt 10; $i++) {
        $x=$result.Rows[$i]
        "P$($i+1)|{0:F1}%|{1:F2}|{2:F0}|{3:F1}%|{4:F1}|{5:P1}|{6:F0}|0" -f $s.MortgageShare[$i],$s.MortgageTake[$i],$x.MortgagePass,$s.PlatformShare[$i],$x.RealSoftware,$s.SoftwareMargin[$i],$x.PlatformPass
    }
    $last=$result.Rows[9]
    $prior=$result.Rows[8]
    $terminalRate=$s.G/$s.TerminalRONIC
    $actualRate=$last.Reinvestment/$last.NI
    $gOverReinvest=$s.G/$actualRate
    $bsRonic=($last.NI-$prior.NI)/($last.IC-$prior.IC)
    "VALUATION|PVExplicit={0:F3}|TV={1:F3}|PVTV={2:F3}|Excess={3:F3}|Equity={4:F3}|PerShare={5:F2}|RateMinus100={6:F2}|RatePlus100={7:F2}|PreFade={8:F2}" -f $result.PVExplicit,$result.TV,$result.PVTV,$excess,$result.Equity,$result.PerShare,$low.PerShare,$high.PerShare,$pre.PerShare
    "TERMINAL|g={0:P2}|TargetRONIC={1:P2}|TargetReinvestRate={2:P2}|ActualReinvestRate={3:P2}|gOverReinvest={4:P2}|BSIncrementalRONIC={5:P2}|Revenue={6:F1}|NIMargin={7:P1}|DA={8:F1}|Capex={9:F1}|WC={10:F1}|Other={11:F1}|OCF={12:F1}|IC={13:F1}" -f $s.G,$s.TerminalRONIC,$terminalRate,$actualRate,$gOverReinvest,$bsRonic,$last.Revenue,($last.NI/$last.Revenue),$last.DA,$last.Capex,$last.WC,$last.Other,$last.OCF,$last.IC
}

# O5 is valued on the restructuring mechanism, not a going-concern DCF.
$o5Revenue=[decimal]2362.129
$o5OCF=$o5Revenue*[decimal]0.02
$o5DF=[decimal]1+$r
$o5PV=$o5OCF/$o5DF
$o5PerShare=$o5PV/$shares
$bookDeficit=[decimal]-4097.135
$unflooredRecoveryPerShare=$bookDeficit/$shares
"SCENARIO|O5|Capital restructuring|0.05"
"O5VALUATION|P1Revenue={0:F3}|P1OCF={1:F3}|PVReceipt={2:F3}|BookDeficit={3:F3}|UnflooredRecoveryPerShare={4:F2}|FlooredRecovery=0|OutcomePerShare={5:F2}" -f $o5Revenue,$o5OCF,$o5PV,$bookDeficit,$unflooredRecoveryPerShare,$o5PerShare

$weighted=[decimal]0
foreach ($s in $scenarios) {
    $x=Get-ScenarioResult $s $r $false
    $weighted=$weighted+($s.Probability*$x.PerShare)
}
$weighted=$weighted+([decimal]0.05*$o5PerShare)
"WEIGHTED|{0:F2}" -f $weighted

# Reproducibility checks requested by the analytical policy.
$baselineReinvestment=[decimal]40.671-[decimal]16.144+[decimal]19.854
$baselineRate=$baselineReinvestment/[decimal]815.017
$nwc=[decimal]592.530+[decimal]40.589-[decimal]26.878-[decimal]110.863-[decimal]64.299-[decimal]205.424
$icJune=[decimal]150+$nwc+[decimal]90.988+([decimal]23.087-[decimal]15.621)+[decimal]791.815
"CHECKS|ProbabilitySum={0}|BaselineReinvestment={1:F3}|BaselineReinvestRate={2:P3}|OperatingNWC={3:F3}|ICJune={4:F3}|ICValuation={5:F3}" -f ([decimal]0.29+[decimal]0.24+[decimal]0.18+[decimal]0.24+[decimal]0.05),$baselineReinvestment,$baselineRate,$nwc,$icJune,$openingIC
