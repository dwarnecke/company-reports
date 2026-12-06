param([string]$Only = "ALL")

$known = [decimal]1 / [decimal]4
Write-Output ("DECIMAL_TEST|1/4|{0}" -f $known)

function Root-Decimal($x, $n) {
    [decimal]$low = 0
    [decimal]$high = 1
    if ($x -gt 1) { $high = $x }
    for ($iteration = 0; $iteration -lt 120; $iteration++) {
        [decimal]$mid = ($low + $high) / 2
        [decimal]$power = 1
        for ($j = 0; $j -lt $n; $j++) { $power = $power * $mid }
        if ($power -lt $x) { $low = $mid } else { $high = $mid }
    }
    return (($low + $high) / 2)
}

function CAGR-Decimal($ending, $beginning, $years) {
    [decimal]$ratio = $ending / $beginning
    [decimal]$root = Root-Decimal $ratio $years
    return ($root - 1)
}

function N0($v) { return ("{0:N0}" -f $v) }
function N1($v) { return ("{0:N1}" -f $v) }
function N2($v) { return ("{0:N2}" -f $v) }
function P1($v) { return ("{0:P1}" -f $v) }
function Bit($v) { if ($v) { return 1 } else { return 0 } }

[decimal]$baseRevenue = 35182
[decimal]$baseCommerce = 19782
[decimal]$baseFintech = 15400
[decimal]$baseGMV = 77326
[decimal]$baseTPV = 343056
[decimal]$baseCommerceMon = $baseCommerce / $baseGMV
[decimal]$baseFintechMon = $baseFintech / $baseTPV
[decimal]$shares = 50.696925
[decimal]$excessAssets = 3751
[decimal]$rate = 0.0919
[decimal]$growth = 0.03
[decimal]$terminalRR = $growth / $rate

$dates = @("2027-10-27","2028-10-27","2029-10-27","2030-10-27","2031-10-27","2032-10-27","2033-10-27","2034-10-27","2035-10-27","2036-10-27")
$historicalAnchors = @([decimal]20777, [decimal]28893, [decimal]35182)

$specs = @(
    @{
        ID="EC"; Name="Ecosystem Compounding"; Probability=[decimal]0.28
        GMVG=@([decimal]0.30,.25,.22,.19,.17,.15,.14,.14,.12,.05)
        CMon=@([decimal]0.255,.254,.254,.255,.257,.259,.260,.260,.259,.258)
        TPVG=@([decimal]0.35,.30,.26,.22,.19,.17,.15,.14,.12,.055)
        FMon=@([decimal]0.0400,.0395,.0395,.0400,.0410,.0420,.0430,.0435,.0435,.0430)
        OpM=@([decimal]0.085,.100,.115,.130,.140,.150,.160,.170,.175,.175)
        OtherM=@([decimal]-0.0135,-.0130,-.0125,-.0120,-.0115,-.0110,-.0105,-.0100,-.0100,-.0100)
        TaxR=@([decimal]0.27,.28,.28,.28,.28,.28,.28,.28,.28,.28)
        DAR=@([decimal]0.030,.030,.030,.030,.030,.030,.030,.030,.030,.030)
        CapexR=@([decimal]0.050,.048,.046,.044,.042,.040,.038,.037,.036,.035)
        WCR=@([decimal]0.020,.018,.016,.014,.012,.010,.009,.008,.007,.005)
        CreditR=@([decimal]0.100,.080,.060,.040,.030,.020,.015,.010,.008,0)
        NIMAL=@([decimal]0.190,.180,.170,.170,.165,.160,.160,.160,.155,.155)
        DPD=@([decimal]0.070,.070,.070,.070,.070,.070,.070,.070,.075,.080)
        Exposure=@([decimal]39,50,62,75,89,104,119,134,149,164)
        Engagement=@(0,0,0,0,1,1,2,3,3,3)
        Competition=@(0,0,0,0,0,0,0,0,0,0)
        CreditPrimary=@(0,0,0,0,0,0,0,0,0,0)
        RegOrder=@(0,0,0,0,0,0,0,0,0,0)
        EquityLoss=@([decimal]0,0,0,0,0,0,0,0,0,0)
    },
    @{
        ID="BA"; Name="Balanced Adaptation"; Probability=[decimal]0.40
        GMVG=@([decimal]0.25,.20,.17,.14,.12,.10,.09,.08,.07,.045)
        CMon=@([decimal]0.255,.253,.251,.250,.250,.250,.249,.248,.247,.246)
        TPVG=@([decimal]0.30,.25,.21,.17,.14,.12,.10,.09,.08,.05)
        FMon=@([decimal]0.0407,.0402,.0400,.0400,.0402,.0404,.0404,.0403,.0400,.0398)
        OpM=@([decimal]0.070,.080,.090,.100,.110,.120,.125,.130,.130,.130)
        OtherM=@([decimal]-0.0140,-.0135,-.0130,-.0125,-.0120,-.0115,-.0110,-.0110,-.0110,-.0110)
        TaxR=@([decimal]0.28,.29,.29,.29,.29,.29,.29,.29,.29,.29)
        DAR=@([decimal]0.029,.029,.029,.029,.030,.030,.030,.030,.030,.030)
        CapexR=@([decimal]0.048,.046,.044,.042,.040,.038,.037,.036,.035,.035)
        WCR=@([decimal]0.020,.018,.016,.014,.012,.010,.009,.008,.007,.005)
        CreditR=@([decimal]0.080,.060,.045,.030,.025,.020,.015,.013,.012,0)
        NIMAL=@([decimal]0.185,.175,.165,.160,.158,.155,.152,.150,.150,.150)
        DPD=@([decimal]0.075,.075,.078,.080,.082,.085,.087,.088,.090,.090)
        Exposure=@([decimal]37,45,53,62,71,80,89,98,107,116)
        Engagement=@(0,0,0,0,1,1,1,2,2,2)
        Competition=@(0,0,0,0,0,0,0,0,0,0)
        CreditPrimary=@(0,0,0,0,0,0,0,0,0,0)
        RegOrder=@(0,0,0,0,0,0,0,0,0,0)
        EquityLoss=@([decimal]0,0,0,0,0,0,0,0,0,0)
    },
    @{
        ID="PS"; Name="Platform Squeeze"; Probability=[decimal]0.19
        GMVG=@([decimal]0.15,.12,.10,.08,.07,.06,.055,.05,.045,.04)
        CMon=@([decimal]0.248,.240,.235,.232,.230,.228,.226,.224,.222,.220)
        TPVG=@([decimal]0.20,.16,.13,.10,.08,.07,.06,.055,.05,.04)
        FMon=@([decimal]0.0430,.0415,.0400,.0390,.0385,.0380,.0375,.0370,.0365,.0360)
        OpM=@([decimal]0.045,.040,.040,.045,.050,.055,.060,.060,.065,.070)
        OtherM=@([decimal]-0.0150,-.0145,-.0140,-.0135,-.0130,-.0125,-.0120,-.0120,-.0120,-.0120)
        TaxR=@([decimal]0.28,.29,.29,.29,.29,.29,.29,.29,.29,.29)
        DAR=@([decimal]0.028,.028,.028,.028,.029,.029,.029,.029,.029,.029)
        CapexR=@([decimal]0.040,.038,.037,.036,.035,.035,.034,.033,.032,.032)
        WCR=@([decimal]0.015,.013,.011,.010,.009,.008,.007,.006,.005,.003)
        CreditR=@([decimal]0.070,.050,.035,.025,.020,.015,.013,.011,.010,0)
        NIMAL=@([decimal]0.180,.170,.165,.160,.158,.155,.152,.150,.150,.150)
        DPD=@([decimal]0.075,.078,.080,.082,.085,.087,.090,.092,.095,.095)
        Exposure=@([decimal]35,40,44,48,52,56,60,64,68,72)
        Engagement=@(0,0,0,0,0,0,0,0,0,0)
        Competition=@(1,1,1,1,1,1,1,1,1,1)
        CreditPrimary=@(0,0,0,0,0,0,0,0,0,0)
        RegOrder=@(0,0,0,0,0,0,0,0,0,0)
        EquityLoss=@([decimal]0,0,0,0,0,0,0,0,0,0)
    },
    @{
        ID="CR"; Name="Credit Retrenchment"; Probability=[decimal]0.11
        GMVG=@([decimal]0.10,.08,.08,.08,.08,.07,.06,.055,.05,.04)
        CMon=@([decimal]0.250,.247,.245,.244,.244,.244,.243,.242,.241,.240)
        TPVG=@([decimal]0.05,-.05,.05,.08,.10,.10,.09,.08,.07,.04)
        FMon=@([decimal]0.0350,.0320,.0325,.0330,.0340,.0350,.0355,.0360,.0360,.0360)
        OpM=@([decimal]-0.020,.010,.040,.060,.070,.080,.085,.090,.090,.090)
        OtherM=@([decimal]-0.0200,-.0180,-.0160,-.0140,-.0135,-.0130,-.0130,-.0130,-.0130,-.0130)
        TaxR=@([decimal]0,.29,.29,.29,.29,.29,.29,.29,.29,.29)
        DAR=@([decimal]0.028,.028,.028,.028,.029,.029,.029,.029,.029,.029)
        CapexR=@([decimal]0.030,.025,.028,.030,.031,.032,.032,.032,.032,.032)
        WCR=@([decimal]0,-.005,0,.005,.007,.008,.008,.007,.006,.004)
        CreditR=@([decimal]-0.060,-.015,0,.005,.010,.012,.012,.012,.012,0)
        NIMAL=@([decimal]-0.050,.050,.100,.120,.130,.140,.140,.145,.145,.145)
        DPD=@([decimal]0.150,.130,.110,.100,.095,.090,.088,.087,.085,.085)
        Exposure=@([decimal]22,20,21,22,23.5,25,26.5,28,29.5,31)
        Engagement=@(0,0,0,0,0,0,1,1,1,1)
        Competition=@(0,0,0,0,0,0,0,0,0,0)
        CreditPrimary=@(1,1,1,1,1,1,1,1,1,1)
        RegOrder=@(0,0,0,0,0,0,0,0,0,0)
        EquityLoss=@([decimal]0.08,.09,.06,.03,.01,0,0,0,0,0)
    }
)

function Calculate-Outcome($sp) {
    [decimal]$gmv = $baseGMV
    [decimal]$tpv = $baseTPV
    [decimal]$nwc = -6169
    [decimal]$ppe = 2725
    [decimal]$creditCapital = 2781
    [decimal]$operatingCash = 3000
    [decimal]$otherNetOperating = 2049
    [decimal]$peakExposure = 30.422
    $rows = @()
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    $crAssigned = $false
    $ecCount = 0
    $psCount = 0

    for ($i = 0; $i -lt 10; $i++) {
        $gmv = $gmv * (1 + $sp.GMVG[$i])
        $tpv = $tpv * (1 + $sp.TPVG[$i])
        [decimal]$commerce = $gmv * $sp.CMon[$i]
        [decimal]$fintech = $tpv * $sp.FMon[$i]
        [decimal]$revenue = $commerce + $fintech
        [decimal]$operatingIncome = $revenue * $sp.OpM[$i]
        [decimal]$otherPretax = $revenue * $sp.OtherM[$i]
        [decimal]$pretax = $operatingIncome + $otherPretax
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $sp.TaxR[$i] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $sp.DAR[$i]
        [decimal]$capex = $revenue * $sp.CapexR[$i]
        [decimal]$wc = $revenue * $sp.WCR[$i]
        [decimal]$credit = 0
        if ($i -eq 9) {
            [decimal]$terminalNetReinvestment = $netIncome * $terminalRR
            $credit = $terminalNetReinvestment - ($capex - $da) - $wc
        } else {
            $credit = $revenue * $sp.CreditR[$i]
        }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $credit
        [decimal]$ownerCashMargin = $ownerCash / $revenue
        [decimal]$netReinvestment = ($capex - $da) + $wc + $credit

        $nwc = $nwc + $wc
        $ppe = $ppe + $capex - $da
        $creditCapital = $creditCapital + $credit
        [decimal]$investedCapital = $operatingCash + $nwc + $ppe + $creditCapital + $otherNetOperating
        [decimal]$ownerFunding = 0
        [decimal]$distribution = 0
        if ($ownerCash -lt 0) { $ownerFunding = -$ownerCash } else { $distribution = $ownerCash }

        $discountFactor = $discountFactor * (1 + $rate)
        [decimal]$pvOwnerCash = $ownerCash / $discountFactor
        $pvExplicit = $pvExplicit + $pvOwnerCash

        [decimal]$cagrBase = 0
        if ($i -eq 0) { $cagrBase = $historicalAnchors[0] }
        elseif ($i -eq 1) { $cagrBase = $historicalAnchors[1] }
        elseif ($i -eq 2) { $cagrBase = $historicalAnchors[2] }
        else { $cagrBase = $rows[$i-3].Revenue }
        [decimal]$threeYearCAGR = CAGR-Decimal $revenue $cagrBase 3

        [decimal]$exposure = $sp.Exposure[$i]
        if ($exposure -gt $peakExposure) { $peakExposure = $exposure }
        [decimal]$exposureDecline = $exposure / $peakExposure - 1
        $below25 = ($exposureDecline -le [decimal]-0.25)
        $prevBelow25 = $false
        if ($i -gt 0) {
            [decimal]$priorExposure = $sp.Exposure[$i-1]
            [decimal]$priorPeak = 30.422
            for ($p = 0; $p -le ($i-1); $p++) { if ($sp.Exposure[$p] -gt $priorPeak) { $priorPeak = $sp.Exposure[$p] } }
            $prevBelow25 = (($priorExposure / $priorPeak - 1) -le [decimal]-0.25)
        }
        $crTrigger = (($sp.CreditPrimary[$i] -eq 1) -and (($sp.RegOrder[$i] -eq 1) -or ($below25 -and $prevBelow25) -or ($sp.EquityLoss[$i] -ge [decimal]0.10)))
        if ($crTrigger) { $crAssigned = $true }

        $psYear = $false
        if (($i -ge 6) -and ($sp.Competition[$i] -eq 1) -and ($sp.OpM[$i] -lt [decimal]0.08) -and ($ownerCashMargin -lt [decimal]0.03)) {
            $psYear = $true
            $psCount++
        }
        $ecYear = $false
        if (($i -ge 6) -and ($threeYearCAGR -ge [decimal]0.12) -and ($sp.OpM[$i] -ge [decimal]0.13) -and ($ownerCashMargin -ge [decimal]0.07) -and ($sp.NIMAL[$i] -ge [decimal]0.15) -and ($sp.DPD[$i] -le [decimal]0.10) -and ($sp.Engagement[$i] -ge 2)) {
            $ecYear = $true
            $ecCount++
        }

        $rows += @{
            Period=$i+1; Date=$dates[$i]; GMV=$gmv; CommerceMon=$sp.CMon[$i]; Commerce=$commerce
            TPV=$tpv; FintechMon=$sp.FMon[$i]; Fintech=$fintech; Revenue=$revenue
            OpMargin=$sp.OpM[$i]; OperatingIncome=$operatingIncome; OtherPretax=$otherPretax; Pretax=$pretax
            TaxRate=$sp.TaxR[$i]; Tax=$tax; NetIncome=$netIncome; DAR=$sp.DAR[$i]; DA=$da
            CapexR=$sp.CapexR[$i]; Capex=$capex; WCR=$sp.WCR[$i]; WC=$wc; Credit=$credit
            NetReinvestment=$netReinvestment; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin
            PVOwnerCash=$pvOwnerCash; CoreNWC=$nwc; PPE=$ppe; CreditCapital=$creditCapital
            InvestedCapital=$investedCapital; OwnerFunding=$ownerFunding; Distribution=$distribution
            CAGR=$threeYearCAGR; NIMAL=$sp.NIMAL[$i]; DPD=$sp.DPD[$i]; Exposure=$exposure
            ExposureDecline=$exposureDecline; Engagement=$sp.Engagement[$i]; Competition=$sp.Competition[$i]
            CreditPrimary=$sp.CreditPrimary[$i]; RegOrder=$sp.RegOrder[$i]; EquityLoss=$sp.EquityLoss[$i]
            CRTrigger=(Bit $crTrigger); CRAssigned=(Bit $crAssigned); PSYear=(Bit $psYear); ECYear=(Bit $ecYear)
        }
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $growth)
    [decimal]$terminalOpIncome = $terminalRevenue * $last.OpMargin
    [decimal]$terminalOther = $terminalRevenue * $sp.OtherM[9]
    [decimal]$terminalPretax = $terminalOpIncome + $terminalOther
    [decimal]$terminalTax = $terminalPretax * $sp.TaxR[9]
    [decimal]$terminalNI = $terminalPretax - $terminalTax
    [decimal]$terminalDA = $terminalRevenue * $sp.DAR[9]
    [decimal]$terminalCapex = $terminalRevenue * $sp.CapexR[9]
    [decimal]$terminalWC = $terminalRevenue * $sp.WCR[9]
    [decimal]$terminalReinvestment = $terminalNI * $terminalRR
    [decimal]$terminalCredit = $terminalReinvestment - ($terminalCapex - $terminalDA) - $terminalWC
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalCredit
    [decimal]$terminalValue = $terminalOwnerCash / ($rate - $growth)
    [decimal]$pvTerminal = $terminalValue / $discountFactor
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$perShare = $equityValue / $shares

    $p7 = $rows[6]
    [decimal]$p7NIMargin = $p7.NetIncome / $p7.Revenue
    [decimal]$p7ReinvestmentMargin = $p7.NetReinvestment / $p7.Revenue
    [decimal]$preFadeTerminalOwnerCash = $terminalRevenue * ($p7NIMargin - $p7ReinvestmentMargin)
    [decimal]$preFadeTV = $preFadeTerminalOwnerCash / ($rate - $growth)
    [decimal]$preFadeValue = $pvExplicit + ($preFadeTV / $discountFactor) + $excessAssets
    [decimal]$preFadePerShare = $preFadeValue / $shares

    $rateValues = @()
    foreach ($sensitivityRate in @([decimal]0.0819,[decimal]0.0919,[decimal]0.1019)) {
        [decimal]$sDF = 1
        [decimal]$sPV = 0
        foreach ($row in $rows) {
            $sDF = $sDF * (1 + $sensitivityRate)
            $sPV = $sPV + $row.OwnerCash / $sDF
        }
        [decimal]$sTV = $terminalOwnerCash / ($sensitivityRate - $growth)
        [decimal]$sEquity = $sPV + $sTV / $sDF + $excessAssets
        $rateValues += @{Rate=$sensitivityRate; PerShare=$sEquity/$shares}
    }

    [decimal]$balanceRONIC = ($growth * $terminalNI) / $terminalReinvestment
    return @{
        Spec=$sp; Rows=$rows; PVExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue
        TerminalNI=$terminalNI; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC
        TerminalCredit=$terminalCredit; TerminalReinvestment=$terminalReinvestment; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare
        PreFadeTerminalOwnerCash=$preFadeTerminalOwnerCash; PreFadePerShare=$preFadePerShare
        RateValues=$rateValues; BalanceRONIC=$balanceRONIC; ECCount=$ecCount; PSCount=$psCount
    }
}

$results = @()
foreach ($spec in $specs) { $results += Calculate-Outcome $spec }

Write-Output ("BASE|CommerceMon|{0}|FintechMon|{1}|TerminalRR|{2}" -f (P1 $baseCommerceMon),(P1 $baseFintechMon),(P1 $terminalRR))
Write-Output "P1_COMPONENTS|ID|Oct28-Dec31_2026|2027Q1|2027Q2|2027Q3|Oct1-27_2027|Total"
foreach ($result in $results) {
    $v = $result.Rows[0].Revenue
    Write-Output ("P1_COMPONENTS|{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f $result.Spec.ID,(N1 ($v*65/365)),(N1 ($v*90/365)),(N1 ($v*91/365)),(N1 ($v*92/365)),(N1 ($v*27/365)),(N1 $v))
}

foreach ($result in $results) {
    if (($Only -ne "ALL") -and ($Only -ne $result.Spec.ID) -and ($Only -ne "SUMMARY")) { continue }
    if ($Only -ne "SUMMARY") {
        Write-Output ("OUTCOME|{0}|{1}" -f $result.Spec.ID,$result.Spec.Name)
        Write-Output "DRIVERS|P|End|GMV|GMVg|CommerceMon|CommerceRev|TPV|TPVg|FintechMon|FintechRev|Revenue|RevenueGrowth"
        [decimal]$priorRev = $baseRevenue
        foreach ($row in $result.Rows) {
            $i = $row.Period - 1
            Write-Output ("DRIVERS|P{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}" -f $row.Period,$row.Date,(N1 $row.GMV),(P1 $result.Spec.GMVG[$i]),(P1 $row.CommerceMon),(N1 $row.Commerce),(N1 $row.TPV),(P1 $result.Spec.TPVG[$i]),(P1 $row.FintechMon),(N1 $row.Fintech),(N1 $row.Revenue),(P1 ($row.Revenue/$priorRev-1)))
            $priorRev = $row.Revenue
        }
        Write-Output "INCOME|P|Revenue|OpMargin|OpIncome|OtherPretax|Pretax|TaxRate|Tax|NetIncome"
        foreach ($row in $result.Rows) {
            Write-Output ("INCOME|P{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $row.Period,(N1 $row.Revenue),(P1 $row.OpMargin),(N1 $row.OperatingIncome),(N1 $row.OtherPretax),(N1 $row.Pretax),(P1 $row.TaxRate),(N1 $row.Tax),(N1 $row.NetIncome))
        }
        Write-Output "OWNER|P|NetIncome|DA|Capex|WCInvestment|CreditReinvestment|OwnerCash|OCMargin|PVOwnerCash"
        foreach ($row in $result.Rows) {
            Write-Output ("OWNER|P{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $row.Period,(N1 $row.NetIncome),(N1 $row.DA),(N1 $row.Capex),(N1 $row.WC),(N1 $row.Credit),(N1 $row.OwnerCash),(P1 $row.OwnerCashMargin),(N1 $row.PVOwnerCash))
        }
        Write-Output "BALANCE|P|OperatingCash|CoreNWC|NetPPE|NetCreditCapital|OtherNetOpAssets|InvestedCapital|OwnerFunding|Distribution"
        foreach ($row in $result.Rows) {
            Write-Output ("BALANCE|P{0}|3,000.0|{1}|{2}|{3}|2,049.0|{4}|{5}|{6}" -f $row.Period,(N1 $row.CoreNWC),(N1 $row.PPE),(N1 $row.CreditCapital),(N1 $row.InvestedCapital),(N1 $row.OwnerFunding),(N1 $row.Distribution))
        }
        Write-Output "TESTS|P|3yrCAGR|OpMargin|OCMargin|NIMAL|15-90DPD|EngagementCount|CompetitionPrimary|CreditPrimary|ExposureBn|DeclineFromPeak|EquityLoss|CRTrigger|CRAssigned|PSYear|ECYear"
        foreach ($row in $result.Rows) {
            Write-Output ("TESTS|P{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}" -f $row.Period,(P1 $row.CAGR),(P1 $row.OpMargin),(P1 $row.OwnerCashMargin),(P1 $row.NIMAL),(P1 $row.DPD),$row.Engagement,$row.Competition,$row.CreditPrimary,(N1 $row.Exposure),(P1 $row.ExposureDecline),(P1 $row.EquityLoss),$row.CRTrigger,$row.CRAssigned,$row.PSYear,$row.ECYear)
        }
        Write-Output ("TERMINAL|Revenue|NI|DA|Capex|WC|CreditReinvest|TotalReinvest|OwnerCash|RR|RONIC|TV" )
        Write-Output ("TERMINAL|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}" -f (N1 $result.TerminalRevenue),(N1 $result.TerminalNI),(N1 $result.TerminalDA),(N1 $result.TerminalCapex),(N1 $result.TerminalWC),(N1 $result.TerminalCredit),(N1 $result.TerminalReinvestment),(N1 $result.TerminalOwnerCash),(P1 $terminalRR),(P1 $result.BalanceRONIC),(N1 $result.TerminalValue))
    }
    Write-Output ("VALUE|{0}|PVExplicit|{1}|PVTerminal|{2}|Excess|{3}|Equity|{4}|PerShare|{5}|P7RatiosHeldPerShare|{6}|ECCount|{7}|PSCount|{8}" -f $result.Spec.ID,(N1 $result.PVExplicit),(N1 $result.PVTerminal),(N1 $excessAssets),(N1 $result.EquityValue),(N2 $result.PerShare),(N2 $result.PreFadePerShare),$result.ECCount,$result.PSCount)
    foreach ($rv in $result.RateValues) { Write-Output ("RATE|{0}|{1}|{2}" -f $result.Spec.ID,(P1 $rv.Rate),(N2 $rv.PerShare)) }
}

[decimal]$weighted = 0
foreach ($result in $results) { $weighted = $weighted + $result.Spec.Probability * $result.PerShare }

[decimal]$ffRevenue = 38000
[decimal]$ffOpIncome = $ffRevenue * [decimal]0.01
[decimal]$ffOther = $ffRevenue * [decimal]-0.03
[decimal]$ffNI = $ffOpIncome + $ffOther
[decimal]$ffDA = $ffRevenue * [decimal]0.028
[decimal]$ffCapex = $ffRevenue * [decimal]0.04
[decimal]$ffWC = $ffRevenue * [decimal]0.01
[decimal]$ffCredit = $ffRevenue * [decimal]0.08
[decimal]$ffOCF = $ffNI + $ffDA - $ffCapex - $ffWC - $ffCredit
[decimal]$ffDF = 1 + $rate
[decimal]$ffPV = $ffOCF / $ffDF
[decimal]$ffRecovery = 0
[decimal]$ffUnflooredEquity = $ffPV + $ffRecovery + $excessAssets
[decimal]$ffUnflooredPS = $ffUnflooredEquity / $shares
[decimal]$ffFlooredPS = $ffUnflooredPS
if ($ffFlooredPS -lt 0) { $ffFlooredPS = 0 }
$weighted = $weighted + [decimal]0.02 * $ffFlooredPS

Write-Output ("FF|RevenueP1|{0}|OpIncome|{1}|Other|{2}|NI|{3}|DA|{4}|Capex|{5}|WC|{6}|Credit|{7}|OCF|{8}|PV|{9}|Recovery|{10}|Excess|{11}|UnflooredEquity|{12}|UnflooredPS|{13}|FlooredPS|{14}" -f (N1 $ffRevenue),(N1 $ffOpIncome),(N1 $ffOther),(N1 $ffNI),(N1 $ffDA),(N1 $ffCapex),(N1 $ffWC),(N1 $ffCredit),(N1 $ffOCF),(N1 $ffPV),(N1 $ffRecovery),(N1 $excessAssets),(N1 $ffUnflooredEquity),(N2 $ffUnflooredPS),(N2 $ffFlooredPS))
foreach ($ffRate in @([decimal]0.0819,[decimal]0.0919,[decimal]0.1019)) {
    [decimal]$ffSensEquity = $excessAssets + $ffOCF / (1 + $ffRate)
    [decimal]$ffSensUnfloored = $ffSensEquity / $shares
    [decimal]$ffSensFloored = $ffSensUnfloored
    if ($ffSensFloored -lt 0) { $ffSensFloored = 0 }
    Write-Output ("RATE|FF|{0}|Unfloored|{1}|Floored|{2}" -f (P1 $ffRate),(N2 $ffSensUnfloored),(N2 $ffSensFloored))
}
Write-Output ("WEIGHTED|PerShare|{0}" -f (N2 $weighted))

[decimal]$hist2024Reinvest = 860 - 617 + 1438 + 2982
[decimal]$hist2025Reinvest = 1327 - 818 + 602 + 4307
[decimal]$hist2024RONIC = (1911 - 987) / $hist2024Reinvest
[decimal]$hist2025RONIC = (1997 - 1911) / $hist2025Reinvest
Write-Output ("HISTORY_RONIC|2024|{0}|2025|{1}" -f (P1 $hist2024RONIC),(P1 $hist2025RONIC))

