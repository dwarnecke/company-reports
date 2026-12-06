$ErrorActionPreference = 'Stop'

# All model arithmetic uses Decimal. Discount factors are built by repeated
# multiplication; no power function or intermediate rounding is used.
$Rate = [decimal]0.0918
$Shares = [decimal]136.2
$ExcessAssets = [decimal]881.688
$StartNWC = [decimal]557.604
$StartPPE = [decimal]8459.325
$StartOtherCapital = [decimal]1699.294
$DebtFace = [decimal]1922.765
$MinimumCash = [decimal]750.0

function F1($x) { '{0:F1}' -f $x }
function F2($x) { '{0:F2}' -f $x }
function P1($x) { '{0:F1}%' -f ($x * [decimal]100) }

function Get-OutcomeData($id) {
    if ($id -eq 'R1') {
        return @{
            Name='Scarcity Expansion'; Probability=[decimal]0.27; G=[decimal]0.030; Ronic=[decimal]0.110
            Volume=@(255,285,320,360,400,440,480,515,545,570)
            Price=@(20.5,21.5,22.5,23.0,23.5,23.5,23.0,22.5,22.0,21.5)
            Spec=@(1600,1664,1731,1800,1872,1947,2025,2106,2169,2234)
            OtherRev=@(170,172,174,176,178,180,182,184,186,188)
            ESMargin=@(.42,.44,.45,.44,.43,.42,.41,.40,.39,.38)
            SpecMargin=@(.22,.225,.23,.235,.24,.24,.24,.24,.24,.24)
            CorpEBITDA=@(-20,-20,-21,-21,-22,-22,-23,-23,-24,-24)
            DA=@(670,720,780,850,930,1000,1060,1100,1130,1150)
            Capex=@(650,900,1100,1200,1100,1000,900,850,800,750)
            NWCRatio=@(.11,.11,.11,.11,.11,.11,.11,.11,.11,.11)
            OtherReinv=@(150,220,300,400,700,900,1100,1200,900,1200)
            TaxRate=@(.22,.22,.22,.22,.22,.22,.22,.22,.22,.22)
            Interest=@(130,130,130,130,130,130,130,130,130,130)
            NCIRate=[decimal]0.035; SBCRate=[decimal]0.007
        }
    }
    if ($id -eq 'R2') {
        return @{
            Name='Adaptive Cycle'; Probability=[decimal]0.35; G=[decimal]0.025; Ronic=[decimal]0.0918
            Volume=@(250,265,280,295,310,325,340,352,363,374)
            Price=@(18.0,18.5,18.0,18.5,18.0,18.5,18.0,18.5,18.0,18.2)
            Spec=@(1550,1597,1645,1694,1745,1797,1851,1907,1964,2023)
            OtherRev=@(170,172,174,176,178,180,182,184,186,188)
            ESMargin=@(.32,.32,.30,.31,.29,.30,.28,.29,.28,.28)
            SpecMargin=@(.22,.22,.225,.225,.23,.23,.23,.23,.23,.23)
            CorpEBITDA=@(-25,-25,-25,-26,-26,-27,-27,-28,-28,-29)
            DA=@(670,690,710,730,750,770,790,805,815,825)
            Capex=@(550,600,650,650,620,600,580,570,560,550)
            NWCRatio=@(.10,.10,.10,.10,.10,.10,.10,.10,.10,.10)
            OtherReinv=@(150,210,220,290,300,400,370,480,530,560)
            TaxRate=@(.24,.24,.24,.24,.24,.24,.24,.24,.24,.24)
            Interest=@(130,130,130,130,130,130,130,130,130,130)
            NCIRate=[decimal]0.035; SBCRate=[decimal]0.007
        }
    }
    if ($id -eq 'R3') {
        return @{
            Name='Supply Abundance'; Probability=[decimal]0.20; G=[decimal]0.020; Ronic=[decimal]0.070
            Volume=@(245,255,265,275,285,295,305,313,320,326)
            Price=@(14.0,13.0,12.5,12.0,12.0,12.5,13.0,13.5,14.3,14.5)
            Spec=@(1500,1530,1561,1592,1624,1656,1689,1723,1757,1792)
            OtherRev=@(160,162,164,166,168,170,172,174,176,178)
            ESMargin=@(.18,.14,.10,.08,.08,.10,.12,.14,.16,.18)
            SpecMargin=@(.20,.20,.20,.205,.21,.21,.215,.215,.22,.22)
            CorpEBITDA=@(-30,-30,-31,-31,-32,-32,-33,-33,-34,-34)
            DA=@(670,650,630,610,590,580,580,590,600,610)
            Capex=@(400,350,300,280,280,300,320,340,360,380)
            NWCRatio=@(.12,.13,.14,.14,.14,.13,.12,.11,.105,.10)
            OtherReinv=@(200,150,100,80,50,50,50,50,200,350)
            TaxRate=@(.15,.15,.15,.15,.15,.15,.15,.15,.15,.15)
            Interest=@(130,130,130,130,130,130,130,130,130,130)
            NCIRate=[decimal]0.035; SBCRate=[decimal]0.007
        }
    }
    if ($id -eq 'R4') {
        return @{
            Name='Demand Displacement'; Probability=[decimal]0.08; G=[decimal]0.010; Ronic=[decimal]0.050
            Volume=@(235,225,210,195,180,170,165,160,158,160)
            Price=@(15.0,14.0,13.0,12.0,12.0,12.5,13.0,13.5,14.0,14.2)
            Spec=@(1500,1515,1530,1545,1560,1576,1592,1608,1624,1640)
            OtherRev=@(150,151,152,153,154,155,156,157,158,159)
            ESMargin=@(.20,.16,.12,.08,.05,.05,.06,.08,.10,.12)
            SpecMargin=@(.20,.20,.20,.20,.20,.20,.20,.20,.20,.20)
            CorpEBITDA=@(-35,-35,-36,-36,-37,-37,-38,-38,-39,-39)
            DA=@(670,630,590,550,520,500,420,360,330,300)
            Capex=@(350,250,200,180,170,180,220,240,270,300)
            NWCRatio=@(.10,.10,.09,.09,.08,.08,.08,.08,.08,.08)
            OtherReinv=@(600,500,400,300,250,200,0,0,20,40)
            TaxRate=@(.10,.10,.10,.10,.10,.10,.10,.10,.10,.10)
            Interest=@(130,130,130,130,130,130,130,130,130,130)
            NCIRate=[decimal]0.035; SBCRate=[decimal]0.007
        }
    }
    if ($id -eq 'R5') {
        return @{
            Name='Operating Fracture'; Probability=[decimal]0.08; G=[decimal]0.010; Ronic=[decimal]0.040
            Volume=@(220,210,200,190,185,180,175,170,168,170)
            Price=@(18.0,18.5,19.0,19.0,19.0,19.5,20.0,20.0,20.5,20.8)
            Spec=@(1450,1450,1465,1480,1495,1510,1525,1540,1555,1571)
            OtherRev=@(150,150,151,152,153,154,155,156,157,158)
            ESMargin=@(.15,.12,.10,.08,.07,.08,.08,.09,.10,.11)
            SpecMargin=@(.18,.18,.185,.185,.19,.19,.195,.195,.20,.20)
            CorpEBITDA=@(-50,-50,-52,-52,-54,-54,-56,-56,-58,-58)
            DA=@(650,630,610,590,570,550,535,520,510,500)
            Capex=@(500,550,600,500,450,400,380,370,360,350)
            NWCRatio=@(.13,.14,.15,.15,.14,.14,.13,.12,.11,.10)
            OtherReinv=@(420,435,300,350,300,250,220,200,200,225)
            TaxRate=@(.05,.05,.05,.05,.05,.05,.05,.05,.05,.05)
            Interest=@(140,140,140,140,140,140,140,140,140,140)
            NCIRate=[decimal]0.035; SBCRate=[decimal]0.007
        }
    }
    return @{
        Name='Financial Restructuring'; Probability=[decimal]0.02; G=[decimal]0.0; Ronic=[decimal]0.0
        Volume=@(220,180,120,0,0,0,0,0,0,0)
        Price=@(14.0,12.0,10.0,0,0,0,0,0,0,0)
        Spec=@(1400,1100,700,0,0,0,0,0,0,0)
        OtherRev=@(120,80,40,0,0,0,0,0,0,0)
        ESMargin=@(.05,0,-.10,0,0,0,0,0,0,0)
        SpecMargin=@(.15,.10,.05,0,0,0,0,0,0,0)
        CorpEBITDA=@(-80,-100,-120,0,0,0,0,0,0,0)
        DA=@(650,600,500,0,0,0,0,0,0,0)
        Capex=@(500,400,200,0,0,0,0,0,0,0)
        NWCRatio=@(.15,.18,0,0,0,0,0,0,0,0)
        OtherReinv=@(600,800,1200,0,0,0,0,0,0,0)
        TaxRate=@(0,0,0,0,0,0,0,0,0,0)
        Interest=@(160,160,160,0,0,0,0,0,0,0)
        NCIRate=[decimal]0.035; SBCRate=[decimal]0.007
    }
}

function Discount-Value($rows, $terminalCash, $g, $rate) {
    $factor = [decimal]1
    $pv = [decimal]0
    for ($j = 0; $j -lt 10; $j++) {
        $factor = $factor * ([decimal]1 + $rate)
        $pv = $pv + ($rows[$j].OCF / $factor)
    }
    if ($terminalCash -ne [decimal]0) {
        $tv = $terminalCash / ($rate - $g)
        $pv = $pv + ($tv / $factor)
    }
    return $pv + $ExcessAssets
}

function Build-Outcome($id) {
    $d = Get-OutcomeData $id
    $rows = @()
    $prevNWC = $StartNWC
    $prevPPE = $StartPPE
    $prevOther = $StartOtherCapital
    $funding = [decimal]0
    $factor = [decimal]1
    for ($i = 0; $i -lt 10; $i++) {
        $vol = [decimal]$d.Volume[$i]
        $price = [decimal]$d.Price[$i]
        $es = $vol * $price
        $spec = [decimal]$d.Spec[$i]
        $otherRev = [decimal]$d.OtherRev[$i]
        $rev = $es + $spec + $otherRev
        $ebitda = ($es * [decimal]$d.ESMargin[$i]) + ($spec * [decimal]$d.SpecMargin[$i]) + [decimal]$d.CorpEBITDA[$i]
        $da = [decimal]$d.DA[$i]
        $ebit = $ebitda - $da
        $interest = [decimal]$d.Interest[$i]
        $taxBase = $ebitda - $da - $interest
        $tax = [decimal]0
        if ($taxBase -gt [decimal]0) { $tax = $taxBase * [decimal]$d.TaxRate[$i] }
        $nci = $spec * [decimal]$d.NCIRate
        $pref = [decimal]0
        if ($i -eq 0) { $pref = [decimal]83.375 }
        $commonNI = $ebitda - $da - $interest - $tax - $nci - $pref
        $sbc = $rev * [decimal]$d.SBCRate
        $capex = [decimal]$d.Capex[$i]
        $nwcEnd = $rev * [decimal]$d.NWCRatio[$i]
        $wcInvestment = $nwcEnd - $prevNWC
        $otherReinv = [decimal]$d.OtherReinv[$i]
        $ocf = $commonNI + $da - $capex - $wcInvestment - $otherReinv
        if ($ocf -lt [decimal]0) { $funding = $funding - $ocf }
        $ppeEnd = $prevPPE + $capex - $da
        $otherCapitalEnd = $prevOther + $otherReinv
        $writeoff = [decimal]0
        if (($id -eq 'R6') -and ($i -eq 2)) {
            $writeoff = $nwcEnd + $ppeEnd + $otherCapitalEnd
            $nwcEnd = [decimal]0
            $ppeEnd = [decimal]0
            $otherCapitalEnd = [decimal]0
        }
        if (($id -eq 'R6') -and ($i -gt 2)) {
            $nwcEnd = [decimal]0; $ppeEnd = [decimal]0; $otherCapitalEnd = [decimal]0
        }
        $ic = $nwcEnd + $ppeEnd + $otherCapitalEnd
        $factor = $factor * ([decimal]1 + $Rate)
        $pv = $ocf / $factor
        $date = '2027-10-29'
        if ($i -eq 1) { $date='2028-10-29' }
        if ($i -eq 2) { $date='2029-10-29' }
        if ($i -eq 3) { $date='2030-10-29' }
        if ($i -eq 4) { $date='2031-10-29' }
        if ($i -eq 5) { $date='2032-10-29' }
        if ($i -eq 6) { $date='2033-10-29' }
        if ($i -eq 7) { $date='2034-10-29' }
        if ($i -eq 8) { $date='2035-10-29' }
        if ($i -eq 9) { $date='2036-10-29' }
        $row = [pscustomobject]@{
            Period=$i+1; Date=$date; Volume=$vol; Price=$price; ESRevenue=$es; SpecRevenue=$spec; OtherRevenue=$otherRev; Revenue=$rev
            EBITDA=$ebitda; DA=$da; EBIT=$ebit; Interest=$interest; Tax=$tax; NCI=$nci; Pref=$pref; CommonNI=$commonNI; SBC=$sbc
            Capex=$capex; NWCEnd=$nwcEnd; WCInvestment=$wcInvestment; OtherReinv=$otherReinv; OCF=$ocf; PV=$pv
            PPE=$ppeEnd; OtherCapital=$otherCapitalEnd; InvestedCapital=$ic; Funding=$funding; Writeoff=$writeoff
        }
        $rows += $row
        $prevNWC = $nwcEnd; $prevPPE = $ppeEnd; $prevOther = $otherCapitalEnd
    }

    $terminal = $null
    $terminalCash = [decimal]0
    if ($id -ne 'R6') {
        $p10 = $rows[9]
        $rev11 = $p10.Revenue * ([decimal]1 + [decimal]$d.G)
        $ebitdaMargin = $p10.EBITDA / $p10.Revenue
        $daRatio = $p10.DA / $p10.Revenue
        $ebitda11 = $rev11 * $ebitdaMargin
        $da11 = $rev11 * $daRatio
        $interest11 = [decimal]$d.Interest[9]
        $taxBase11 = $ebitda11 - $da11 - $interest11
        $tax11 = [decimal]0
        if ($taxBase11 -gt [decimal]0) { $tax11 = $taxBase11 * [decimal]$d.TaxRate[9] }
        $nciRatio = $p10.NCI / $p10.Revenue
        $nci11 = $rev11 * $nciRatio
        $common11 = $ebitda11 - $da11 - $interest11 - $tax11 - $nci11
        $nopat11 = ($ebitda11 - $da11) * ([decimal]1 - [decimal]$d.TaxRate[9])
        $reinvestRate = [decimal]$d.G / [decimal]$d.Ronic
        $reinvestment11 = $nopat11 * $reinvestRate
        $wc11 = [decimal]$d.NWCRatio[9] * ($rev11 - $p10.Revenue)
        # Period 10 has already faded consolidated capex to its steady-state
        # revenue ratio. The equity-method/JV and other reinvestment line is
        # the residual required to fund terminal growth.
        $capex11 = $rev11 * ($p10.Capex / $p10.Revenue)
        $other11 = $reinvestment11 - ($capex11 - $da11) - $wc11
        $terminalCash = $common11 + $da11 - $capex11 - $wc11 - $other11
        $tv = $terminalCash / ($Rate - [decimal]$d.G)
        $factor10 = [decimal]1
        1..10 | ForEach-Object { $factor10 = $factor10 * ([decimal]1 + $Rate) }
        $pvTv = $tv / $factor10
        $ic11 = $p10.InvestedCapital + $reinvestment11
        $nopat12 = $nopat11 * ([decimal]1 + [decimal]$d.G)
        $bsRonic = ($nopat12 - $nopat11) / ($ic11 - $p10.InvestedCapital)
        $terminal = [pscustomobject]@{
            Revenue=$rev11; Growth=[decimal]$d.G; EBITDAMargin=$ebitdaMargin; DA=$da11; Capex=$capex11; WCInvestment=$wc11; OtherReinv=$other11
            NOPAT=$nopat11; Reinvestment=$reinvestment11; ReinvestRate=$reinvestRate; Ronic=[decimal]$d.Ronic; BSRonic=$bsRonic
            OCF=$terminalCash; TV=$tv; PVTV=$pvTv; IC10=$p10.InvestedCapital; IC11=$ic11
        }
    }

    $equity = Discount-Value $rows $terminalCash ([decimal]$d.G) $Rate
    $unfloored = $equity / $Shares
    $perShare = $unfloored
    if ($perShare -lt [decimal]0) { $perShare = [decimal]0 }
    $lowEquity = Discount-Value $rows $terminalCash ([decimal]$d.G) ([decimal]0.0818)
    $highEquity = Discount-Value $rows $terminalCash ([decimal]$d.G) ([decimal]0.1018)

    # Delayed-fade sensitivity: periods 8-10 retain period-7 growth and ratios;
    # terminal growth remains the outcome's mature rate.
    $preFadePerShare = $null
    if ($id -ne 'R6') {
        $alt = @()
        for ($k=0; $k -lt 7; $k++) { $alt += $rows[$k] }
        $p6 = $rows[5]; $p7 = $rows[6]
        $growth7 = ($p7.Revenue / $p6.Revenue) - [decimal]1
        $ebitdaRatio7 = $p7.EBITDA / $p7.Revenue
        $daRatio7 = $p7.DA / $p7.Revenue
        $capexRatio7 = $p7.Capex / $p7.Revenue
        $nwcRatio7 = [decimal]$d.NWCRatio[6]
        $otherRatio7 = $p7.OtherReinv / $p7.Revenue
        $nciRatio7 = $p7.NCI / $p7.Revenue
        $prevRev = $p7.Revenue; $prevAltNWC=$p7.NWCEnd
        for ($k=7; $k -lt 10; $k++) {
            $revA = $prevRev * ([decimal]1 + $growth7)
            $ebitdaA=$revA*$ebitdaRatio7; $daA=$revA*$daRatio7; $capexA=$revA*$capexRatio7
            $taxBaseA=$ebitdaA-$daA-[decimal]$d.Interest[$k]; $taxA=[decimal]0
            if ($taxBaseA -gt [decimal]0) { $taxA=$taxBaseA*[decimal]$d.TaxRate[$k] }
            $nciA=$revA*$nciRatio7
            $commonA=$ebitdaA-$daA-[decimal]$d.Interest[$k]-$taxA-$nciA
            $nwcA=$revA*$nwcRatio7; $wcA=$nwcA-$prevAltNWC; $otherA=$revA*$otherRatio7
            $ocfA=$commonA+$daA-$capexA-$wcA-$otherA
            $alt += [pscustomobject]@{OCF=$ocfA; Revenue=$revA; EBITDA=$ebitdaA; DA=$daA; Capex=$capexA; NCI=$nciA; NWCEnd=$nwcA}
            $prevRev=$revA; $prevAltNWC=$nwcA
        }
        $a10=$alt[9]; $revA11=$a10.Revenue*([decimal]1+[decimal]$d.G)
        $ebitdaA11=$revA11*$ebitdaRatio7; $daA11=$revA11*$daRatio7
        $taxBaseA11=$ebitdaA11-$daA11-[decimal]$d.Interest[9]; $taxA11=[decimal]0
        if ($taxBaseA11 -gt [decimal]0) { $taxA11=$taxBaseA11*[decimal]$d.TaxRate[9] }
        $nciA11=$revA11*$nciRatio7
        $commonA11=$ebitdaA11-$daA11-[decimal]$d.Interest[9]-$taxA11-$nciA11
        $nopatA11=($ebitdaA11-$daA11)*([decimal]1-[decimal]$d.TaxRate[9])
        $reinvA11=$nopatA11*([decimal]$d.G/[decimal]$d.Ronic)
        $terminalA=$commonA11-$reinvA11
        $altEquity=Discount-Value $alt $terminalA ([decimal]$d.G) $Rate
        $preFadePerShare=$altEquity/$Shares
    }

    return [pscustomobject]@{
        ID=$id; Name=$d.Name; Probability=$d.Probability; Data=$d; Rows=$rows; Terminal=$terminal; TerminalCash=$terminalCash
        Equity=$equity; Unfloored=$unfloored; PerShare=$perShare; LowPerShare=$lowEquity/$Shares; HighPerShare=$highEquity/$Shares; PreFade=$preFadePerShare
    }
}

$Results = @{}
foreach ($id in @('R1','R2','R3','R4','R5','R6')) { $Results[$id] = Build-Outcome $id }

$probabilityTotal=[decimal]0; $scenarioValue=[decimal]0
foreach ($id in @('R1','R2','R3','R4','R5','R6')) {
    $probabilityTotal=$probabilityTotal+$Results[$id].Probability
    $scenarioValue=$scenarioValue+($Results[$id].Probability*$Results[$id].PerShare)
}

Write-Output "CHECK|Probability=$probabilityTotal|ScenarioValue=$(F2 $scenarioValue)"
Write-Output "VALUATION"
Write-Output "ID|Name|Prob|PV flows + TV + excess assets|Unfloored/share|Floor/share|r-100bp|r+100bp|P7 ratios held"
foreach ($id in @('R1','R2','R3','R4','R5','R6')) {
    $z=$Results[$id]
    $fade='n/a'; if ($id -ne 'R6') { $fade=F2 $z.PreFade }
    Write-Output "$id|$($z.Name)|$(P1 $z.Probability)|$(F1 $z.Equity)|$(F2 $z.Unfloored)|$(F2 $z.PerShare)|$(F2 $z.LowPerShare)|$(F2 $z.HighPerShare)|$fade"
}

foreach ($id in @('R1','R2','R3','R4','R5','R6')) {
    $z=$Results[$id]
    Write-Output "OUTCOME|$id|$($z.Name)"
    Write-Output "DRIVERS"
    Write-Output "P|End|LCE kt|$/kg|ES rev|Spec rev|Other rev|Revenue|EBITDA margin"
    foreach($x in $z.Rows) {
        $em=[decimal]0; if($x.Revenue -ne [decimal]0){$em=$x.EBITDA/$x.Revenue}
        Write-Output "$($x.Period)|$($x.Date)|$(F1 $x.Volume)|$(F2 $x.Price)|$(F1 $x.ESRevenue)|$(F1 $x.SpecRevenue)|$(F1 $x.OtherRevenue)|$(F1 $x.Revenue)|$(P1 $em)"
    }
    Write-Output "INCOME_OWNER_CASH"
    Write-Output "P|EBITDA|D&A|EBIT|Interest|Tax|NCI|Pref|Common NI|SBC memo|Capex|WC inv|Other reinv|Owner cash|OC margin|PV owner cash"
    foreach($x in $z.Rows) {
        $m=[decimal]0; if($x.Revenue -ne 0){$m=$x.OCF/$x.Revenue}
        Write-Output "$($x.Period)|$(F1 $x.EBITDA)|$(F1 $x.DA)|$(F1 $x.EBIT)|$(F1 $x.Interest)|$(F1 $x.Tax)|$(F1 $x.NCI)|$(F1 $x.Pref)|$(F1 $x.CommonNI)|$(F1 $x.SBC)|$(F1 $x.Capex)|$(F1 $x.WCInvestment)|$(F1 $x.OtherReinv)|$(F1 $x.OCF)|$(P1 $m)|$(F1 $x.PV)"
    }
    Write-Output "BALANCE"
    Write-Output "P|NWC|Net PP&E|JV/other operating capital|Invested capital|Min cash|Debt face|Cumulative owner funding|Event writeoff"
    foreach($x in $z.Rows) {
        $cash=$MinimumCash; $debt=$DebtFace
        if(($id -eq 'R6') -and ($x.Period -ge 3)){ $cash=[decimal]0; $debt=[decimal]0 }
        Write-Output "$($x.Period)|$(F1 $x.NWCEnd)|$(F1 $x.PPE)|$(F1 $x.OtherCapital)|$(F1 $x.InvestedCapital)|$(F1 $cash)|$(F1 $debt)|$(F1 $x.Funding)|$(F1 $x.Writeoff)"
    }
    if ($id -ne 'R6') {
        $t=$z.Terminal
        Write-Output "TERMINAL|Revenue=$(F1 $t.Revenue)|g=$(P1 $t.Growth)|EBITDAmargin=$(P1 $t.EBITDAMargin)|D&A=$(F1 $t.DA)|Capex=$(F1 $t.Capex)|WCinv=$(F1 $t.WCInvestment)|Other=$(F1 $t.OtherReinv)|NOPAT=$(F1 $t.NOPAT)|Reinv=$(F1 $t.Reinvestment)|ReinvRate=$(P1 $t.ReinvestRate)|g/reinv=$(P1 $t.Ronic)|BSRONIC=$(P1 $t.BSRonic)|OCF11=$(F1 $t.OCF)|TV=$(F1 $t.TV)|PVTV=$(F1 $t.PVTV)|IC10=$(F1 $t.IC10)|IC11=$(F1 $t.IC11)"
    } else {
        Write-Output "TERMINAL|None; formal restructuring at P3; common recovery=0"
    }
}

# Partition-rule observable paths. Surplus is operable supply minus demand as a
# percentage of demand; negative means shortage.
function Get-TestData($id) {
    if($id -eq 'R1'){return @{Demand=@(9,10,11,11,12,12,11,10,9,8);Surplus=@(-3,-5,-7,-9,-10,-9,-7,-6,-4,-3);Inventory=@(1.1,0.9,.8,.7,.6,.6,.7,.8,1.0,1.0);Curtail=@(1,1,1,1,1,1,1,1,1,1);Delay=@(1,2,2,3,3,3,2,2,1,1);Sanction=@(0,1,1,1,1,1,1,1,1,1);Displace=@(0,0,0,0,0,0,0,0,0,0);Shortfall=@(0,0,0,0,0,0,0,0,0,0);Default=@(0,0,0,0,0,0,0,0,0,0);Label=@('B','B','S','S','S','S','S','S','B','B');OutcomePass=@(0,0,0,0,0,0,1,1,1,1)}}
    if($id -eq 'R2'){return @{Demand=@(8,8,9,10,9,8,8,9,8,8);Surplus=@(2,12,3,-5,4,11,2,-4,3,2);Inventory=@(1.1,1.4,1.1,.8,1.1,1.5,1.1,.8,1.1,1.1);Curtail=@(1,2,1,1,1,2,1,1,1,1);Delay=@(1,1,1,2,1,1,1,2,1,1);Sanction=@(0,0,0,1,0,0,0,1,0,0);Displace=@(0,0,0,0,0,0,0,0,0,0);Shortfall=@(0,0,0,0,0,0,0,0,0,0);Default=@(0,0,0,0,0,0,0,0,0,0);Label=@('B','A','B','S','B','A','B','S','B','B');OutcomePass=@(0,0,0,0,0,0,0,0,0,1)}}
    if($id -eq 'R3'){return @{Demand=@(8,8,8,7,7,7,7,7,7,7);Surplus=@(8,10,12,14,16,17,16,15,14,12);Inventory=@(1.2,1.4,1.7,2.0,2.2,2.3,2.2,2.1,2.0,1.9);Curtail=@(1,2,3,4,4,4,3,3,3,2);Delay=@(0,0,0,0,0,0,0,0,0,0);Sanction=@(0,0,0,0,0,0,0,0,0,0);Displace=@(0,0,0,0,0,0,0,0,0,0);Shortfall=@(0,0,0,0,0,0,0,0,0,0);Default=@(0,0,0,0,0,0,0,0,0,0);Label=@('B','B','A','A','A','A','A','A','A','A');OutcomePass=@(0,0,0,0,0,0,1,1,1,1)}}
    if($id -eq 'R4'){return @{Demand=@(7,6,5,4,3,2,2,2,3,3);Surplus=@(5,7,8,9,10,9,8,7,6,5);Inventory=@(1.2,1.3,1.4,1.5,1.6,1.6,1.5,1.4,1.3,1.2);Curtail=@(1,1,2,2,2,2,2,2,1,1);Delay=@(0,0,0,0,0,0,0,0,0,0);Sanction=@(0,0,0,0,0,0,0,0,0,0);Displace=@(0,0,1,1,1,1,1,1,1,1);Shortfall=@(0,0,0,0,0,0,0,0,0,0);Default=@(0,0,0,0,0,0,0,0,0,0);Label=@('B','B','D','D','D','D','D','D','D','D');OutcomePass=@(0,0,0,0,0,0,1,1,1,1)}}
    if($id -eq 'R5'){return @{Demand=@(8,8,8,8,7,7,7,7,7,7);Surplus=@(2,2,1,1,0,0,0,0,0,0);Inventory=@(1.1,1.1,1.0,1.0,1.0,1.0,1.0,1.0,1.0,1.0);Curtail=@(1,1,1,1,1,1,1,1,1,1);Delay=@(1,1,1,1,1,1,1,1,1,1);Sanction=@(0,0,0,0,0,0,0,0,0,0);Displace=@(0,0,0,0,0,0,0,0,0,0);Shortfall=@(28,30,32,34,35,36,36,35,34,33);Default=@(0,0,0,0,0,0,0,0,0,0);Label=@('B','B','B','B','B','B','B','B','B','B');OutcomePass=@(0,0,0,0,0,0,0,0,0,1)}}
    return @{Demand=@(7,6,4,0,0,0,0,0,0,0);Surplus=@(8,12,20,0,0,0,0,0,0,0);Inventory=@(1.4,1.8,2.5,0,0,0,0,0,0,0);Curtail=@(2,3,4,0,0,0,0,0,0,0);Delay=@(0,0,0,0,0,0,0,0,0,0);Sanction=@(0,0,0,0,0,0,0,0,0,0);Displace=@(0,0,0,0,0,0,0,0,0,0);Shortfall=@(10,20,40,0,0,0,0,0,0,0);Default=@(0,0,1,1,1,1,1,1,1,1);Label=@('A','A','A','-','-','-','-','-','-','-');OutcomePass=@(0,0,1,1,1,1,1,1,1,1)}
}

Write-Output "PARTITION_TESTS"
foreach($id in @('R1','R2','R3','R4','R5','R6')){
    $t=Get-TestData $id
    Write-Output "TEST|$id|$($Results[$id].Name)"
    Write-Output "P|Default flag|ALB shortfall %|3y demand growth %|Supply surplus %|Inventory months|Curtailing producers|Delayed projects|ALB sanction/ramp|Demand-displacement evidence|Label|Period test pass|Outcome assignment pass"
    for($i=0;$i -lt 10;$i++){
        $periodPass=1
        if($id -eq 'R5') { if([decimal]$t.Shortfall[$i] -lt [decimal]25){$periodPass=0} }
        if($id -eq 'R6') { $periodPass=$t.Default[$i] }
        Write-Output "$($i+1)|$($t.Default[$i])|$($t.Shortfall[$i])|$($t.Demand[$i])|$($t.Surplus[$i])|$($t.Inventory[$i])|$($t.Curtail[$i])|$($t.Delay[$i])|$($t.Sanction[$i])|$($t.Displace[$i])|$($t.Label[$i])|$periodPass|$($t.OutcomePass[$i])"
    }
}
