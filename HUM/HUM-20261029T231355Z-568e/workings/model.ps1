$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 3

# Humana outcome DCF. All monetary amounts are USD millions except PMPM and per-share values.
# The script deliberately uses decimal arithmetic and repeated multiplication; it does not call Pow.

[decimal]$r = 0.0918
[decimal]$shares = 121.149308
[decimal]$excessAssets = 40
[decimal]$debt = 14247
[decimal]$beginEquity = 19213
[decimal]$beginInvestedCapital = $beginEquity + $debt - $excessAssets
[decimal]$beginNowc = -4524
[decimal]$beginFixedOther = $beginInvestedCapital - $beginNowc

[decimal]$beginMembers = 6.4537
[decimal]$beginPmpm = [decimal]28875 / ([decimal]6.4537 * [decimal]3)
[decimal]$beginOtherInsurance = ([decimal]39140 * [decimal]4) - ([decimal]28875 * [decimal]4)
[decimal]$beginHome = ([decimal]360 + [decimal]629) * [decimal]4
[decimal]$beginPharmacy = ([decimal]382 + [decimal]3411) * [decimal]4
[decimal]$beginPrimary = ([decimal]839 + [decimal]1169) * [decimal]4
[decimal]$homeExternalShare = [decimal]360 / ([decimal]360 + [decimal]629)
[decimal]$pharmacyExternalShare = [decimal]382 / ([decimal]382 + [decimal]3411)
[decimal]$primaryExternalShare = [decimal]839 / ([decimal]839 + [decimal]1169)
[decimal]$beginCorporateRevenue = ([decimal]148 * [decimal]4) - ($excessAssets * [decimal]0.0498)

$periodEnds = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function D([object[]]$values) {
    $answer = @()
    foreach ($value in $values) { $answer += [decimal]$value }
    return $answer
}

$configs = @{}
$configs['O1'] = @{
    Name='Integrated Flywheel'; Probability=[decimal]0.28; G=[decimal]0.025
    MemberGrowth=(D @(-0.03,0.00,0.02,0.025,0.025,0.02,0.018,0.015,0.012,0.01))
    PmpmGrowth=(D @(0.04,0.045,0.05,0.045,0.04,0.035,0.032,0.03,0.028,0.025))
    OtherInsuranceGrowth=(D @(0.04,0.04,0.04,0.04,0.035,0.03,0.03,0.028,0.027,0.025))
    HomeGrowth=(D @(0.05,0.05,0.05,0.045,0.04,0.035,0.03,0.03,0.027,0.025))
    PharmacyGrowth=(D @(0.07,0.07,0.065,0.06,0.05,0.045,0.04,0.035,0.032,0.03))
    PrimaryGrowth=(D @(0.10,0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.045,0.04))
    InsuranceMargin=(D @(0.013,0.020,0.025,0.027,0.028,0.0275,0.0265,0.0255,0.0245,0.024))
    IndividualMargin=(D @(0.012,0.026,0.0305,0.032,0.0325,0.032,0.031,0.030,0.029,0.028))
    CenterWellMargin=(D @(0.065,0.070,0.075,0.078,0.080,0.078,0.076,0.074,0.072,0.070))
    DaRatio=(D @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005))
    CapexRatio=(D @(0.005,0.0055,0.006,0.006,0.0058,0.0056,0.0054,0.0052,0.005,0.005))
    WcRatio=(D @(0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001))
    OtherReinvestmentRatio=(D @(0.002,0.0025,0.003,0.003,0.0025,0.0022,0.002,0.0018,0.0015,0))
    SbcRatio=(D @(0.0018,0.0018,0.0018,0.0018,0.0018,0.0018,0.0017,0.0017,0.0017,0.0017))
    AdvantageCount=(D @(1,2,2,3,3,3,3,3,3,3))
    DefaultFlag=(D @(0,0,0,0,0,0,0,0,0,0))
}
$configs['O2'] = @{
    Name='Bid Recovery'; Probability=[decimal]0.47; G=[decimal]0.0225
    MemberGrowth=(D @(-0.055,-0.015,0,0.005,0.01,0.01,0.01,0.008,0.008,0.005))
    PmpmGrowth=(D @(0.04,0.04,0.05,0.04,0.035,0.03,0.028,0.025,0.023,0.0225))
    OtherInsuranceGrowth=(D @(0.03,0.025,0.025,0.025,0.023,0.022,0.022,0.022,0.022,0.0225))
    HomeGrowth=(D @(0.03,0.03,0.03,0.028,0.026,0.024,0.022,0.022,0.021,0.02))
    PharmacyGrowth=(D @(0.05,0.05,0.045,0.04,0.035,0.032,0.03,0.028,0.026,0.025))
    PrimaryGrowth=(D @(0.06,0.06,0.055,0.05,0.045,0.04,0.037,0.034,0.032,0.03))
    InsuranceMargin=(D @(0.010,0.014,0.0175,0.0185,0.019,0.0185,0.018,0.0178,0.0175,0.017))
    IndividualMargin=(D @(0.011,0.021,0.026,0.027,0.0265,0.024,0.023,0.022,0.021,0.020))
    CenterWellMargin=(D @(0.062,0.064,0.065,0.066,0.066,0.065,0.065,0.065,0.065,0.065))
    DaRatio=(D @(0.0048,0.0048,0.0048,0.0047,0.0047,0.0046,0.0046,0.0045,0.0045,0.0045))
    CapexRatio=(D @(0.0045,0.0047,0.0048,0.0048,0.0047,0.0046,0.0046,0.0045,0.0045,0.0045))
    WcRatio=(D @(0.0008,0.0008,0.0008,0.0008,0.0008,0.0008,0.0008,0.0008,0.0008,0.0008))
    OtherReinvestmentRatio=(D @(0.001,0.0012,0.0012,0.001,0.001,0.0008,0.0008,0.0008,0.0008,0))
    SbcRatio=(D @(0.0018,0.0018,0.0018,0.0018,0.0018,0.0018,0.0017,0.0017,0.0017,0.0017))
    AdvantageCount=(D @(1,1,1,1,1,1,1,1,1,1))
    DefaultFlag=(D @(0,0,0,0,0,0,0,0,0,0))
}
$configs['O3'] = @{
    Name='Repricing Loop'; Probability=[decimal]0.23; G=[decimal]0.015
    MemberGrowth=(D @(-0.10,-0.06,-0.04,-0.03,-0.02,-0.01,0,0.005,0.005,0.005))
    PmpmGrowth=(D @(0.025,0.03,0.03,0.025,0.02,0.02,0.018,0.018,0.016,0.015))
    OtherInsuranceGrowth=(D @(0,-0.01,0,0.01,0.01,0.012,0.012,0.013,0.014,0.015))
    HomeGrowth=(D @(0,0,0.005,0.005,0.008,0.01,0.012,0.013,0.014,0.015))
    PharmacyGrowth=(D @(0.02,0.02,0.018,0.018,0.016,0.016,0.015,0.015,0.015,0.015))
    PrimaryGrowth=(D @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02))
    InsuranceMargin=(D @(-0.003,-0.005,-0.004,-0.008,-0.007,-0.004,-0.005,-0.002,-0.001,0.0015))
    IndividualMargin=(D @(0.005,0.008,0.011,0.009,0.010,0.012,0.010,0.013,0.014,0.013))
    CenterWellMargin=(D @(0.050,0.048,0.050,0.052,0.053,0.054,0.055,0.055,0.055,0.055))
    DaRatio=(D @(0.0045,0.0043,0.0042,0.004,0.004,0.004,0.004,0.004,0.004,0.004))
    CapexRatio=(D @(0.0035,0.0032,0.003,0.003,0.0032,0.0034,0.0036,0.0038,0.004,0.004))
    WcRatio=(D @(0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005))
    OtherReinvestmentRatio=(D @(0.0005,0.0003,0,0,0,0,0,0,0,0))
    SbcRatio=(D @(0.0018,0.0018,0.0017,0.0017,0.0017,0.0017,0.0016,0.0016,0.0016,0.0016))
    AdvantageCount=(D @(0,0,0,0,0,0,0,0,0,0))
    DefaultFlag=(D @(0,0,0,0,0,0,0,0,0,0))
}
$configs['O4'] = @{
    Name='Capital Break'; Probability=[decimal]0.02; G=[decimal]0
    MemberGrowth=(D @(-0.12,-0.20,-0.25,0,0,0,0,0,0,0))
    PmpmGrowth=(D @(0.02,0.01,0,0,0,0,0,0,0,0))
    OtherInsuranceGrowth=(D @(-0.08,-0.15,-0.25,0,0,0,0,0,0,0))
    HomeGrowth=(D @(-0.05,-0.15,-0.25,0,0,0,0,0,0,0))
    PharmacyGrowth=(D @(-0.05,-0.15,-0.25,0,0,0,0,0,0,0))
    PrimaryGrowth=(D @(-0.05,-0.15,-0.25,0,0,0,0,0,0,0))
    InsuranceMargin=(D @(-0.02,-0.05,-0.10,0,0,0,0,0,0,0))
    IndividualMargin=(D @(-0.02,-0.05,-0.10,0,0,0,0,0,0,0))
    CenterWellMargin=(D @(0,-0.03,-0.10,0,0,0,0,0,0,0))
    DaRatio=(D @(0.0035,0.003,0.002,0,0,0,0,0,0,0))
    CapexRatio=(D @(0.002,0.001,0,0,0,0,0,0,0,0))
    WcRatio=(D @(-0.003,-0.005,-0.005,0,0,0,0,0,0,0))
    OtherReinvestmentRatio=(D @(0,0,0,0,0,0,0,0,0,0))
    SbcRatio=(D @(0.0015,0.001,0,0,0,0,0,0,0,0))
    AdvantageCount=(D @(0,0,0,0,0,0,0,0,0,0))
    DefaultFlag=(D @(0,0,1,1,1,1,1,1,1,1))
}

function Forecast([string]$id, [hashtable]$cfg) {
    [decimal]$members = $beginMembers
    [decimal]$pmpm = $beginPmpm
    [decimal]$otherInsurance = $beginOtherInsurance
    [decimal]$homeRevenue = $beginHome
    [decimal]$pharmacy = $beginPharmacy
    [decimal]$primary = $beginPrimary
    [decimal]$corporateRevenue = $beginCorporateRevenue
    [decimal]$netBurden = 300
    [decimal]$discountFactor = 1
    [decimal]$nowc = $beginNowc
    [decimal]$fixedOther = $beginFixedOther
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$beginPeriodMembers = $members
        $members = $members * (1 + $cfg.MemberGrowth[$i])
        [decimal]$averageMembers = ($beginPeriodMembers + $members) / 2
        $pmpm = $pmpm * (1 + $cfg.PmpmGrowth[$i])
        [decimal]$individualRevenue = $averageMembers * 12 * $pmpm
        $otherInsurance = $otherInsurance * (1 + $cfg.OtherInsuranceGrowth[$i])
        [decimal]$insuranceRevenue = $individualRevenue + $otherInsurance
        $homeRevenue = $homeRevenue * (1 + $cfg.HomeGrowth[$i])
        $pharmacy = $pharmacy * (1 + $cfg.PharmacyGrowth[$i])
        $primary = $primary * (1 + $cfg.PrimaryGrowth[$i])
        [decimal]$centerWellRevenue = $homeRevenue + $pharmacy + $primary
        [decimal]$centerWellExternal = ($homeRevenue * $homeExternalShare) + ($pharmacy * $pharmacyExternalShare) + ($primary * $primaryExternalShare)
        [decimal]$eliminations = $centerWellRevenue - $centerWellExternal
        $corporateRevenue = $corporateRevenue * 1.02
        [decimal]$revenue = $insuranceRevenue + $centerWellRevenue + $corporateRevenue - $eliminations

        [decimal]$insuranceOi = $insuranceRevenue * $cfg.InsuranceMargin[$i]
        [decimal]$centerWellOi = $centerWellRevenue * $cfg.CenterWellMargin[$i]
        if ($i -gt 0) { $netBurden = $netBurden * 1.02 }
        [decimal]$interest = 780
        [decimal]$corporatePreInterest = $interest - $netBurden
        [decimal]$pretax = $insuranceOi + $centerWellOi + $corporatePreInterest - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * [decimal]0.255 }
        [decimal]$netIncome = $pretax - $tax

        [decimal]$da = $revenue * $cfg.DaRatio[$i]
        [decimal]$capex = $revenue * $cfg.CapexRatio[$i]
        [decimal]$wcInvestment = $revenue * $cfg.WcRatio[$i]
        [decimal]$otherReinvestment = $revenue * $cfg.OtherReinvestmentRatio[$i]
        if (($i -eq 9) -and ($id -ne 'O4')) {
            [decimal]$requiredNetReinvestment = $netIncome * $cfg.G / $r
            $otherReinvestment = $requiredNetReinvestment - ($capex - $da + $wcInvestment)
            if ($otherReinvestment -lt 0) { $otherReinvestment = 0 }
        }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        [decimal]$valuationCash = $ownerCash
        if (($id -eq 'O4') -and ($i -ge 2)) { $valuationCash = 0 }
        [decimal]$sbc = $revenue * $cfg.SbcRatio[$i]
        [decimal]$debtBalance = $debt

        if (($id -eq 'O4') -and ($i -ge 3)) {
            # The restructuring mechanism replaces post-event statements; old common has no claim.
            $members=0; $pmpm=0; $individualRevenue=0; $otherInsurance=0; $insuranceRevenue=0
            $homeRevenue=0; $pharmacy=0; $primary=0; $centerWellRevenue=0; $centerWellExternal=0; $eliminations=0
            $corporateRevenue=0; $revenue=0; $insuranceOi=0; $centerWellOi=0; $corporatePreInterest=0; $interest=0
            $pretax=0; $tax=0; $netIncome=0; $da=0; $capex=0; $wcInvestment=0; $otherReinvestment=0
            $ownerCash=0; $valuationCash=0; $sbc=0; $nowc=0; $fixedOther=0; $debtBalance=0
        }
        else {
            $nowc = $nowc + $wcInvestment
            $fixedOther = $fixedOther + $capex - $da + $otherReinvestment
        }
        [decimal]$investedCapital = $nowc + $fixedOther
        [decimal]$commonOperatingCapital = $investedCapital - $debtBalance
        [decimal]$ownerCashMargin = 0
        if ($revenue -ne 0) { $ownerCashMargin = $ownerCash / $revenue }

        $discountFactor = $discountFactor * (1 + $r)
        [decimal]$pvCash = $valuationCash / $discountFactor

        $rows += [pscustomobject]@{
            Period=($i+1); End=$periodEnds[$i]; Members=$members; Pmpm=$pmpm
            IndividualRevenue=$individualRevenue; OtherInsurance=$otherInsurance; InsuranceRevenue=$insuranceRevenue
            Home=$homeRevenue; Pharmacy=$pharmacy; Primary=$primary; CenterWellRevenue=$centerWellRevenue
            CenterWellExternal=$centerWellExternal; Eliminations=$eliminations; CorporateRevenue=$corporateRevenue; Revenue=$revenue
            InsuranceMargin=$cfg.InsuranceMargin[$i]; IndividualMargin=$cfg.IndividualMargin[$i]; CenterWellMargin=$cfg.CenterWellMargin[$i]
            InsuranceOi=$insuranceOi; CenterWellOi=$centerWellOi; CorporatePreInterest=$corporatePreInterest; Interest=$interest
            Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            Da=$da; Capex=$capex; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin; ValuationCash=$valuationCash; Sbc=$sbc
            Nowc=$nowc; FixedOther=$fixedOther; InvestedCapital=$investedCapital; Debt=$debtBalance; CommonOperatingCapital=$commonOperatingCapital
            DiscountFactor=$discountFactor; PvCash=$pvCash; AdvantageCount=$cfg.AdvantageCount[$i]; DefaultFlag=$cfg.DefaultFlag[$i]
        }
    }

    [decimal]$pvExplicit = 0
    foreach ($row in $rows) { $pvExplicit += $row.PvCash }
    [decimal]$terminalOcF = 0
    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    [decimal]$terminalReinvestment = 0
    [decimal]$terminalReinvestmentRate = 0
    [decimal]$impliedRonic = 0
    [decimal]$icRonic = 0
    [decimal]$prefadeValue = 0
    if ($id -ne 'O4') {
        $last = $rows[9]
        $prior = $rows[8]
        [decimal]$terminalNetIncome = $last.NetIncome * (1 + $cfg.G)
        $terminalReinvestment = $terminalNetIncome * $cfg.G / $r
        $terminalOcF = $terminalNetIncome - $terminalReinvestment
        $terminalValue = $terminalOcF / ($r - $cfg.G)
        $pvTerminal = $terminalValue / $last.DiscountFactor
        $terminalReinvestmentRate = $terminalReinvestment / $terminalNetIncome
        $impliedRonic = $cfg.G / $terminalReinvestmentRate
        [decimal]$terminalNopat = $terminalNetIncome + ($last.Interest * (1 - [decimal]0.255))
        [decimal]$priorNopat = $prior.NetIncome + ($prior.Interest * (1 - [decimal]0.255))
        [decimal]$terminalIc = $last.InvestedCapital + $terminalReinvestment
        [decimal]$deltaIc = $terminalIc - $last.InvestedCapital
        if ($deltaIc -ne 0) { $icRonic = ($terminalNopat - ($last.NetIncome + ($last.Interest * (1 - [decimal]0.255)))) / $deltaIc }

        # Mechanical sensitivity: hold period-8 margins and reinvestment ratios in the terminal year.
        $prefade = $rows[7]
        [decimal]$terminalRevenue = $last.Revenue * (1 + $cfg.G)
        [decimal]$prefadeNi = $terminalRevenue * ($prefade.NetIncome / $prefade.Revenue)
        [decimal]$prefadeDa = $terminalRevenue * ($prefade.Da / $prefade.Revenue)
        [decimal]$prefadeCapex = $terminalRevenue * ($prefade.Capex / $prefade.Revenue)
        [decimal]$prefadeWc = $terminalRevenue * ($prefade.WcInvestment / $prefade.Revenue)
        [decimal]$prefadeOther = $terminalRevenue * ($prefade.OtherReinvestment / $prefade.Revenue)
        [decimal]$prefadeOcf = $prefadeNi + $prefadeDa - $prefadeCapex - $prefadeWc - $prefadeOther
        [decimal]$prefadeTv = $prefadeOcf / ($r - $cfg.G)
        [decimal]$prefadeEquity = $pvExplicit + ($prefadeTv / $last.DiscountFactor) + $excessAssets
        $prefadeValue = $prefadeEquity / $shares
    }
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$unflooredPerShare = $equityValue / $shares
    [decimal]$perShare = $unflooredPerShare
    if ($perShare -lt 0) { $perShare = 0 }

    return [pscustomobject]@{
        Id=$id; Name=$cfg.Name; Probability=$cfg.Probability; G=$cfg.G; Rows=$rows
        PvExplicit=$pvExplicit; TerminalOcf=$terminalOcF; TerminalReinvestment=$terminalReinvestment
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare; PrefadePerShare=$prefadeValue
        TerminalReinvestmentRate=$terminalReinvestmentRate; ImpliedRonic=$impliedRonic; IcRonic=$icRonic
    }
}

function ValueAtRate([pscustomobject]$result, [decimal]$rate) {
    [decimal]$factor = 1
    [decimal]$pv = 0
    foreach ($row in $result.Rows) {
        $factor = $factor * (1 + $rate)
        $pv += $row.ValuationCash / $factor
    }
    if ($result.Id -ne 'O4') {
        $pv += ($result.TerminalOcf / ($rate - $result.G)) / $factor
    }
    $pv += $excessAssets
    [decimal]$perShare = $pv / $shares
    if ($perShare -lt 0) { $perShare = 0 }
    return $perShare
}

function F0([decimal]$value) { return ('{0:N0}' -f $value) }
function F1([decimal]$value) { return ('{0:N1}' -f $value) }
function FP([decimal]$value) { return ('{0:P2}' -f $value) }
function FD([decimal]$value) { return ('{0:N3}' -f $value) }
function FS([decimal]$value) { return ('$' + ('{0:N2}' -f $value)) }

function HeaderRow([object[]]$rows) {
    $line = '| Line |'
    foreach ($row in $rows) { $line += ' P' + $row.Period + '<br>' + $row.End + ' |' }
    Write-Output $line
    $sep = '|---|'
    foreach ($row in $rows) { $sep += '---:|' }
    Write-Output $sep
}

function DataRow([string]$label, [object[]]$rows, [string]$field, [string]$format) {
    $line = '| ' + $label + ' |'
    foreach ($row in $rows) {
        [decimal]$value = $row.$field
        if ($format -eq 'pct') { $shown = FP $value }
        elseif ($format -eq 'one') { $shown = F1 $value }
        elseif ($format -eq 'three') { $shown = FD $value }
        else { $shown = F0 $value }
        $line += ' ' + $shown + ' |'
    }
    Write-Output $line
}

$results = @{}
foreach ($id in @('O1','O2','O3','O4')) { $results[$id] = Forecast $id $configs[$id] }

Write-Output '# Calculation output'
Write-Output ''
Write-Output ('Starting PMPM check: ' + (F1 $beginPmpm))
Write-Output ('Starting invested capital check: ' + (F0 $beginInvestedCapital))
Write-Output ''

foreach ($id in @('O1','O2','O3','O4')) {
    $result = $results[$id]
    $rows = $result.Rows
    Write-Output ('## ' + $id + ' — ' + $result.Name)
    Write-Output ''
    Write-Output '### Drivers and revenue ($m except members and PMPM)'
    HeaderRow $rows
    DataRow 'Individual MA members (m)' $rows 'Members' 'three'
    DataRow 'Individual MA PMPM ($)' $rows 'Pmpm' 'one'
    DataRow 'Individual MA revenue' $rows 'IndividualRevenue' 'zero'
    DataRow 'Other Insurance revenue' $rows 'OtherInsurance' 'zero'
    DataRow 'Insurance segment revenue' $rows 'InsuranceRevenue' 'zero'
    DataRow 'CenterWell home revenue' $rows 'Home' 'zero'
    DataRow 'CenterWell pharmacy revenue' $rows 'Pharmacy' 'zero'
    DataRow 'CenterWell primary revenue' $rows 'Primary' 'zero'
    DataRow 'CenterWell segment revenue' $rows 'CenterWellRevenue' 'zero'
    DataRow 'CenterWell intersegment eliminated' $rows 'Eliminations' 'zero'
    DataRow 'Corporate investment/other revenue' $rows 'CorporateRevenue' 'zero'
    DataRow 'Consolidated revenue' $rows 'Revenue' 'zero'
    Write-Output ''
    Write-Output '### Income statement ($m)'
    HeaderRow $rows
    DataRow 'Insurance operating margin' $rows 'InsuranceMargin' 'pct'
    DataRow 'Insurance operating income' $rows 'InsuranceOi' 'zero'
    DataRow 'CenterWell operating margin' $rows 'CenterWellMargin' 'pct'
    DataRow 'CenterWell operating income' $rows 'CenterWellOi' 'zero'
    DataRow 'Corporate/investment income net of unallocated cost' $rows 'CorporatePreInterest' 'zero'
    DataRow 'Interest expense' $rows 'Interest' 'zero'
    DataRow 'Pretax income before equity/NCI' $rows 'Pretax' 'zero'
    DataRow 'Tax provision' $rows 'Tax' 'zero'
    DataRow 'Net income attributable to common' $rows 'NetIncome' 'zero'
    Write-Output ''
    Write-Output '### Owner cash bridge ($m)'
    HeaderRow $rows
    DataRow 'Net income attributable to common' $rows 'NetIncome' 'zero'
    DataRow 'Plus: D&A' $rows 'Da' 'zero'
    DataRow 'Less: capex' $rows 'Capex' 'zero'
    DataRow 'Less: working-capital investment' $rows 'WcInvestment' 'zero'
    DataRow 'Less: other identified reinvestment' $rows 'OtherReinvestment' 'zero'
    DataRow 'Owner cash flow' $rows 'OwnerCash' 'zero'
    DataRow 'Owner-cash margin' $rows 'OwnerCashMargin' 'pct'
    DataRow 'SBC expense (already in net income; no add-back)' $rows 'Sbc' 'zero'
    Write-Output ''
    Write-Output '### Operating balance sheet ($m)'
    HeaderRow $rows
    DataRow 'Net operating working capital' $rows 'Nowc' 'zero'
    DataRow 'Fixed and other operating capital' $rows 'FixedOther' 'zero'
    DataRow 'Operating invested capital' $rows 'InvestedCapital' 'zero'
    DataRow 'Debt (constant/refinanced)' $rows 'Debt' 'zero'
    DataRow 'Common operating capital' $rows 'CommonOperatingCapital' 'zero'
    Write-Output ''
    Write-Output '### Discounting ($m)'
    HeaderRow $rows
    DataRow 'Cash valued for old common' $rows 'ValuationCash' 'zero'
    DataRow 'Discount factor' $rows 'DiscountFactor' 'three'
    DataRow 'Present value' $rows 'PvCash' 'zero'
    Write-Output ''
    Write-Output ('PV explicit cash: ' + (F0 $result.PvExplicit) + '; terminal owner cash: ' + (F0 $result.TerminalOcf) + '; terminal value: ' + (F0 $result.TerminalValue) + '; PV terminal: ' + (F0 $result.PvTerminal) + '; equity value incl. $40m excess assets: ' + (F0 $result.EquityValue) + '.')
    Write-Output ('Unfloored / floored per share: ' + (FS $result.UnflooredPerShare) + ' / ' + (FS $result.PerShare) + '; r -100bp / base / r +100bp: ' + (FS (ValueAtRate $result ($r-[decimal]0.01))) + ' / ' + (FS $result.PerShare) + ' / ' + (FS (ValueAtRate $result ($r+[decimal]0.01))) + '; pre-fade period-8 ratios: ' + (FS $result.PrefadePerShare) + '.')
    if ($id -ne 'O4') {
        Write-Output ('Terminal reinvestment: ' + (F0 $result.TerminalReinvestment) + '; reinvestment rate: ' + (FP $result.TerminalReinvestmentRate) + '; g/reinvestment rate: ' + (FP $result.ImpliedRonic) + '; invested-capital incremental return: ' + (FP $result.IcRonic) + '.')
    }
    Write-Output ''
}

[decimal]$probabilitySum = 0
[decimal]$scenarioValue = 0
foreach ($id in @('O1','O2','O3','O4')) {
    $probabilitySum += $results[$id].Probability
    $scenarioValue += $results[$id].Probability * $results[$id].PerShare
}
Write-Output '## Validation'
Write-Output ('Probability sum: ' + (FD $probabilitySum))
Write-Output ('Scenario value: ' + (FS $scenarioValue))
foreach ($id in @('O1','O2','O3','O4')) {
    $result = $results[$id]
    Write-Output ($id + ': probability ' + (FP $result.Probability) + ', per share ' + (FS $result.PerShare) + ', contribution ' + (FS ($result.Probability*$result.PerShare)))
}
