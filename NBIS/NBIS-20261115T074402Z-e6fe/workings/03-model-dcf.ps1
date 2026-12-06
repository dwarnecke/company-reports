# NBIS model-stage DCF. All monetary values are USD millions except per-share values.
# Period 1 ends 2027-11-15; period 10 ends 2036-11-15.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$x) { return ('{0:N2}%' -f ($x * (D '100'))) }
function Num([decimal]$x) { return ('{0:N1}' -f $x) }
function PerShare([decimal]$equity, [decimal]$shares) { return ('{0:N2}' -f ($equity / $shares)) }
function SqrtD([decimal]$x) {
    $guess = D '1'
    1..30 | ForEach-Object { $guess = ($guess + $x / $guess) / (D '2') }
    return $guess
}

# Required decimal-arithmetic check.
$known = (D '10') / (D '4')
if ($known -ne (D '2.5')) { throw 'Decimal arithmetic test failed.' }

# Common constants.
$valuationDate = [datetime]'2026-11-15'
$treasury10Y = D '0.0515'          # 2026-11-13 Treasury nominal 10-year par yield
$impliedERP = D '0.0441'           # 2026-11-01 Damodaran TTM adjusted-payout ERP
$r = $treasury10Y + $impliedERP
$shares = D '326.197152'
$sepExcessCash = D '5425.6'
$separateInvestments = D '1603.9'

# September 30, 2026 financing-side invested capital.
$openingDebt = D '14190.8'         # balance-sheet carrying amount, current + non-current
$openingEquity = D '12299.2'       # total shareholders' equity including $1.0m NCI
$sepExcessAssets = $sepExcessCash + $separateInvestments
$openingInvestedCapital = $openingDebt + $openingEquity - $sepExcessAssets
$L = $openingDebt / $openingInvestedCapital

# Operating-balance-sheet decomposition at September 30, then a 46-day stub to valuation.
$sepPPENet = D '19341.9'
$sepNWC = (D '4039.9') + (D '152.0') + (D '162.4') + (D '1380.5') -
    (D '779.0') - (D '68.4') - (D '1445.5') - (D '7963.7')
$sepOtherInvested = $openingInvestedCapital - $sepPPENet - $sepNWC

$stubFraction = (D '46') / (D '92')
$fy2026CapexGuide = D '27000'
$nineMonth2026Capex = D '15430.7'
$q4CapexImplied = $fy2026CapexGuide - $nineMonth2026Capex
$stubCapex = $q4CapexImplied * $stubFraction
$stubDA = (D '354.7') * $stubFraction  # half of Q3 D&A as a 46-day proxy
$stubFixedNetInvestment = $stubCapex - $stubDA
$stubOtherReinvestment = D '230.6' # October 1 construction advance disclosed in Note 4
$stubRevenue = ((D '3000') - (D '1962.1')) * $stubFraction
$stubAdjEBITDA = $stubRevenue * (D '0.40')
$stubSBC = $stubRevenue * (D '0.04')
$stubInterest = $openingDebt * (D '0.045') * ((D '46') / (D '365'))
$stubNetIncome = $stubAdjEBITDA - $stubSBC - $stubDA - $stubInterest
$stubWCInvestment = -($stubCapex + $stubOtherReinvestment) # Q3 deals prepaid >100% of related capex
$stubNetInvestment = $stubCapex - $stubDA + $stubWCInvestment + $stubOtherReinvestment
$stubOwnerCash = $stubNetIncome + $stubDA - $stubCapex - $stubWCInvestment - $stubOtherReinvestment
$excessAssets = $sepExcessAssets + $stubOwnerCash

$openingPPE = $sepPPENet + $stubFixedNetInvestment
$openingNWC = $sepNWC + $stubWCInvestment
$openingOtherInvested = $sepOtherInvested + $stubOtherReinvestment
$valuationInvestedCapital = $openingInvestedCapital + $stubNetInvestment
if (($openingPPE + $openingNWC + $openingOtherInvested) -ne $valuationInvestedCapital) {
    throw 'Opening operating balance sheet does not reconcile.'
}

# Period-1 guidance bridge.
$fy2026RevenueLowEnd = D '3000'
$nineMonth2026Revenue = D '1962.1'
$q4RevenueImplied = $fy2026RevenueLowEnd - $nineMonth2026Revenue
$remainingQ4Fraction = (D '46') / (D '92')
$fy2027RevenueMid = D '12500'
$fy2027FutureFraction = (D '319') / (D '365')
$period1GuidanceRevenue = $q4RevenueImplied * $remainingQ4Fraction + $fy2027RevenueMid * $fy2027FutureFraction
$period1GuidanceCapex = $q4CapexImplied * $remainingQ4Fraction + (D '42500') * $fy2027FutureFraction
$q3AnnualizedRevenueExOneOff = ((D '980.8') - (D '325.0')) * (D '4')
$q3RecurringAdjEBITDAMargin = ((D '465.8') - (D '325.0')) / ((D '980.8') - (D '325.0'))
$q3AnnualizedCapex = (D '7300') * (D '4')
$q3AnnualizedDA = (D '354.7') * (D '4')

$periodEnds = @()
for ($i = 1; $i -le 10; $i++) { $periodEnds += $valuationDate.AddYears($i) }

function New-Spec {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$AverageMW,
        [decimal[]]$RevenuePerMW,
        [decimal[]]$PlatformRevenue,
        [decimal[]]$OtherSegmentRevenue,
        [decimal[]]$AdjustedEBITDAMargin,
        [decimal[]]$SBCMargin,
        [decimal[]]$DAMargin,
        [decimal[]]$Capex,
        [decimal[]]$WCMargin,
        [decimal[]]$OtherReinvestmentMargin,
        [decimal[]]$TaxRate,
        [decimal[]]$InterestRate,
        [decimal]$TerminalGrowth,
        [decimal]$TerminalRONIC
    )
    foreach ($a in @($AverageMW,$RevenuePerMW,$PlatformRevenue,$OtherSegmentRevenue,$AdjustedEBITDAMargin,
            $SBCMargin,$DAMargin,$Capex,$WCMargin,$OtherReinvestmentMargin,$TaxRate,$InterestRate)) {
        if ($a.Count -ne 10) { throw "$Id has an input array that is not ten periods long." }
    }
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; AverageMW=$AverageMW; RevenuePerMW=$RevenuePerMW;
        PlatformRevenue=$PlatformRevenue; OtherSegmentRevenue=$OtherSegmentRevenue;
        AdjustedEBITDAMargin=$AdjustedEBITDAMargin; SBCMargin=$SBCMargin; DAMargin=$DAMargin;
        Capex=$Capex; WCMargin=$WCMargin; OtherReinvestmentMargin=$OtherReinvestmentMargin;
        TaxRate=$TaxRate; InterestRate=$InterestRate; TerminalGrowth=$TerminalGrowth; TerminalRONIC=$TerminalRONIC
    }
}

$interestPath = @('0.045','0.0525','0.0575','0.0600','0.0625','0.0640','0.0640','0.0640','0.0640','0.0640') | ForEach-Object { D $_ }
$taxPathFast = @('0','0.10','0.20','0.258','0.258','0.258','0.258','0.258','0.258','0.258') | ForEach-Object { D $_ }
$taxPathCore = @('0','0.05','0.15','0.22','0.258','0.258','0.258','0.258','0.258','0.258') | ForEach-Object { D $_ }
$taxPathTrap = @('0','0','0','0','0','0','0','0.10','0.20','0.258') | ForEach-Object { D $_ }

$o1 = New-Spec -Id 'O1' -Name 'Platform scale' -Probability (D '0.24') `
    -AverageMW (@('440','900','1500','2100','2700','3150','3450','3650','3800','3920') | ForEach-Object { D $_ }) `
    -RevenuePerMW (@('25.5','25.0','24.0','23.0','22.0','21.0','20.0','19.2','18.7','18.4') | ForEach-Object { D $_ }) `
    -PlatformRevenue (@('550','1800','4500','8500','14000','20000','27000','34000','40000','45000') | ForEach-Object { D $_ }) `
    -OtherSegmentRevenue (@('80','100','130','170','220','280','350','430','520','620') | ForEach-Object { D $_ }) `
    -AdjustedEBITDAMargin (@('0.42','0.46','0.49','0.51','0.52','0.52','0.52','0.52','0.515','0.51') | ForEach-Object { D $_ }) `
    -SBCMargin (@('0.04','0.035','0.030','0.027','0.025','0.023','0.021','0.020','0.019','0.018') | ForEach-Object { D $_ }) `
    -DAMargin (@('0.32','0.29','0.26','0.23','0.20','0.18','0.165','0.155','0.148','0.143') | ForEach-Object { D $_ }) `
    -Capex (@('43000','48000','45000','42000','38000','36000','38000','40000','42000','45500') | ForEach-Object { D $_ }) `
    -WCMargin (@('-0.80','-0.30','-0.10','-0.03','0.10','0.08','0.06','0.04','0.02','0.005') | ForEach-Object { D $_ }) `
    -OtherReinvestmentMargin (@('0.030','0.030','0.025','0.020','0.015','0.012','0.010','0.009','0.008','0.008') | ForEach-Object { D $_ }) `
    -TaxRate $taxPathFast -InterestRate $interestPath -TerminalGrowth (D '0.04') -TerminalRONIC $r

$o2 = New-Spec -Id 'O2' -Name 'Contracted build' -Probability (D '0.46') `
    -AverageMW (@('430','850','1350','1800','2200','2450','2600','2725','2825','2925') | ForEach-Object { D $_ }) `
    -RevenuePerMW (@('25.2','24.5','23.5','22.0','20.5','19.0','18.0','17.3','16.7','16.3') | ForEach-Object { D $_ }) `
    -PlatformRevenue (@('450','800','1200','1600','2000','2300','2600','2900','3200','3500') | ForEach-Object { D $_ }) `
    -OtherSegmentRevenue (@('80','90','100','110','120','130','140','150','160','170') | ForEach-Object { D $_ }) `
    -AdjustedEBITDAMargin (@('0.40','0.43','0.45','0.46','0.46','0.45','0.44','0.435','0.43','0.43') | ForEach-Object { D $_ }) `
    -SBCMargin (@('0.04','0.035','0.030','0.028','0.026','0.024','0.022','0.020','0.019','0.018') | ForEach-Object { D $_ }) `
    -DAMargin (@('0.34','0.31','0.28','0.26','0.24','0.23','0.22','0.21','0.20','0.19') | ForEach-Object { D $_ }) `
    -Capex (@('42500','44000','38000','30000','24000','18000','17000','17000','18500','19100') | ForEach-Object { D $_ }) `
    -WCMargin (@('-0.75','-0.20','-0.05','0','0.15','0.12','0.08','0.06','0.06','0.005') | ForEach-Object { D $_ }) `
    -OtherReinvestmentMargin (@('0.025','0.020','0.015','0.012','0.010','0.008','0.007','0.006','0.005','0.005') | ForEach-Object { D $_ }) `
    -TaxRate $taxPathCore -InterestRate $interestPath -TerminalGrowth (D '0.03') -TerminalRONIC $r

$o3 = New-Spec -Id 'O3' -Name 'Capacity trap' -Probability (D '0.22') `
    -AverageMW (@('400','800','1300','1700','1900','2000','2000','2000','2050','2100') | ForEach-Object { D $_ }) `
    -RevenuePerMW (@('23.5','23.0','22.0','20.5','19.0','17.5','16.5','16.0','15.8','15.7') | ForEach-Object { D $_ }) `
    -PlatformRevenue (@('250','450','700','900','1000','1000','1000','1000','1000','1000') | ForEach-Object { D $_ }) `
    -OtherSegmentRevenue (@('70','90','90','90','100','100','100','100','110','120') | ForEach-Object { D $_ }) `
    -AdjustedEBITDAMargin (@('0.28','0.30','0.30','0.28','0.26','0.25','0.25','0.26','0.265','0.27') | ForEach-Object { D $_ }) `
    -SBCMargin (@('0.05','0.045','0.040','0.035','0.032','0.030','0.028','0.026','0.024','0.022') | ForEach-Object { D $_ }) `
    -DAMargin (@('0.38','0.34','0.30','0.27','0.24','0.21','0.19','0.17','0.15','0.14') | ForEach-Object { D $_ }) `
    -Capex (@('35000','32000','25000','18000','12000','6000','6000','7000','7500','8100') | ForEach-Object { D $_ }) `
    -WCMargin (@('-0.90','-0.30','-0.10','-0.02','0.22','0.20','0.16','0.12','0.05','0.001') | ForEach-Object { D $_ }) `
    -OtherReinvestmentMargin (@('0.020','0.020','0.020','0.018','0.015','0.012','0.010','0.007','0.005','0.003') | ForEach-Object { D $_ }) `
    -TaxRate $taxPathTrap -InterestRate $interestPath -TerminalGrowth (D '0.01') -TerminalRONIC (D '0.06')

function Run-DCF {
    param([pscustomobject]$Spec, [decimal]$FinancingShare, [decimal]$DiscountRate, [bool]$AddExcessAssets=$true)
    $rows = @()
    $debt = $openingDebt
    $ppe = $openingPPE
    $nwc = $openingNWC
    $otherInvested = $openingOtherInvested
    $discountFactor = D '1'
    $pvOwnerCash = D '0'

    for ($i=0; $i -lt 10; $i++) {
        $infraRevenue = $Spec.AverageMW[$i] * $Spec.RevenuePerMW[$i]
        $revenue = $infraRevenue + $Spec.PlatformRevenue[$i] + $Spec.OtherSegmentRevenue[$i]
        $adjEBITDA = $revenue * $Spec.AdjustedEBITDAMargin[$i]
        $sbc = $revenue * $Spec.SBCMargin[$i]
        $ebitda = $adjEBITDA - $sbc
        # Central useful-life judgment: 80% compute depreciated over five years
        # and 20% facilities/power over fifteen years, both half-year convention.
        # The filing discloses the five-year compute life but not forecast capex mix.
        $da = D '0'
        if ($i -lt 5) { $da += $openingPPE * (D '0.80') / (D '5') }
        if ($i -lt 15) { $da += $openingPPE * (D '0.20') / (D '15') }
        for ($j=0; $j -le $i; $j++) {
            $age = $i - $j
            if (($age -eq 0) -or ($age -eq 5)) { $da += $Spec.Capex[$j] * (D '0.80') * (D '0.10') }
            elseif (($age -ge 1) -and ($age -le 4)) { $da += $Spec.Capex[$j] * (D '0.80') * (D '0.20') }
            if (($age -eq 0) -or ($age -eq 15)) { $da += $Spec.Capex[$j] * (D '0.20') / (D '30') }
            elseif (($age -ge 1) -and ($age -le 14)) { $da += $Spec.Capex[$j] * (D '0.20') / (D '15') }
        }
        $ebit = $ebitda - $da
        $interest = $debt * $Spec.InterestRate[$i]
        $pretax = $ebit - $interest
        $tax = D '0'
        if ($pretax -gt (D '0')) { $tax = $pretax * $Spec.TaxRate[$i] }
        $netIncome = $pretax - $tax
        $wcInvestment = $revenue * $Spec.WCMargin[$i]
        $otherReinvestment = $revenue * $Spec.OtherReinvestmentMargin[$i]
        $netInvestment = $Spec.Capex[$i] - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $FinancingShare * $netInvestment
        $ownerCash = $netIncome + $da - $Spec.Capex[$i] - $wcInvestment - $otherReinvestment + $netBorrowing

        $openingIC = $ppe + $nwc + $otherInvested
        $ppeEnd = $ppe + $Spec.Capex[$i] - $da
        $nwcEnd = $nwc + $wcInvestment
        $otherEnd = $otherInvested + $otherReinvestment
        $icEnd = $ppeEnd + $nwcEnd + $otherEnd
        $debtEnd = $debt + $netBorrowing

        $discountFactor = $discountFactor * ((D '1') + $DiscountRate)
        $pv = $ownerCash / $discountFactor
        $pvOwnerCash += $pv
        $growth = D '0'
        if ($i -gt 0) { $growth = $revenue / $rows[$i-1].Revenue - (D '1') }

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i].ToString('yyyy-MM-dd'); AverageMW=$Spec.AverageMW[$i];
            RevenuePerMW=$Spec.RevenuePerMW[$i]; InfrastructureRevenue=$infraRevenue;
            PlatformRevenue=$Spec.PlatformRevenue[$i]; OtherRevenue=$Spec.OtherSegmentRevenue[$i]; Revenue=$revenue; Growth=$growth;
            AdjEBITDA=$adjEBITDA; AdjEBITDAMargin=$Spec.AdjustedEBITDAMargin[$i]; SBC=$sbc; SBCMargin=$Spec.SBCMargin[$i];
            EBITDA=$ebitda; DA=$da; DAMargin=$da/$revenue; EBIT=$ebit; Interest=$interest;
            Pretax=$pretax; Tax=$tax; TaxRate=$Spec.TaxRate[$i]; NetIncome=$netIncome;
            Capex=$Spec.Capex[$i]; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment;
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue;
            OpeningPPE=$ppe; EndingPPE=$ppeEnd; OpeningNWC=$nwc; EndingNWC=$nwcEnd;
            OpeningOther=$otherInvested; EndingOther=$otherEnd; OpeningIC=$openingIC; EndingIC=$icEnd;
            OpeningDebt=$debt; EndingDebt=$debtEnd; Leverage=$debtEnd/$icEnd; DiscountFactor=$discountFactor; PV=$pv
        }
        $ppe=$ppeEnd; $nwc=$nwcEnd; $otherInvested=$otherEnd; $debt=$debtEnd
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ((D '1') + $Spec.TerminalGrowth)
    $terminalAdjEBITDA = $terminalRevenue * $Spec.AdjustedEBITDAMargin[9]
    $terminalSBC = $terminalRevenue * $Spec.SBCMargin[9]
    # Period 11 holds period 10's D&A/revenue ratio, the stable terminal ratio.
    $terminalDA = $terminalRevenue * $last.DAMargin
    $terminalEBIT = $terminalAdjEBITDA - $terminalSBC - $terminalDA
    $terminalTaxRate = D '0.258'
    $terminalNOPAT = $terminalEBIT * ((D '1') - $terminalTaxRate)
    $terminalReinvestmentRate = $Spec.TerminalGrowth / $Spec.TerminalRONIC
    $terminalNetInvestment = $terminalNOPAT * $terminalReinvestmentRate
    $terminalWC = $terminalRevenue * $Spec.WCMargin[9]
    $terminalOther = $terminalRevenue * $Spec.OtherReinvestmentMargin[9]
    $terminalCapex = $terminalDA + $terminalNetInvestment - $terminalWC - $terminalOther
    $terminalNetBorrowing = $FinancingShare * $terminalNetInvestment
    $terminalInterest = $last.EndingDebt * $Spec.InterestRate[9]
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = D '0'
    if ($terminalPretax -gt (D '0')) { $terminalTax = $terminalPretax * $terminalTaxRate }
    $terminalNI = $terminalPretax - $terminalTax
    $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $Spec.TerminalGrowth)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $operatingEquity = $pvOwnerCash + $pvTerminal
    $unflooredEquityValue = $operatingEquity
    if ($AddExcessAssets) { $unflooredEquityValue += $excessAssets }
    $equityValue = D '0'
    if ($unflooredEquityValue -gt (D '0')) { $equityValue = $unflooredEquityValue }
    $terminalEndingIC = $last.EndingIC + $terminalNetInvestment
    $aggregateROIC = $terminalNOPAT / $terminalEndingIC
    $balanceSheetRONIC = D '0'
    if ($terminalNetInvestment -ne (D '0')) {
        # Terminal-year investment supports the following year's NOPAT growth.
        $balanceSheetRONIC = ($terminalNOPAT * $Spec.TerminalGrowth) / $terminalNetInvestment
    }

    return [pscustomobject]@{
        Spec=$Spec; Rows=$rows; PVExplicit=$pvOwnerCash; TerminalRevenue=$terminalRevenue;
        TerminalAdjEBITDA=$terminalAdjEBITDA; TerminalSBC=$terminalSBC; TerminalDA=$terminalDA;
        TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalWC=$terminalWC;
        TerminalOther=$terminalOther; TerminalCapex=$terminalCapex; TerminalNetInvestment=$terminalNetInvestment;
        TerminalReinvestmentRate=$terminalReinvestmentRate; TerminalRONIC=$Spec.TerminalRONIC;
        AggregateROIC=$aggregateROIC; BalanceSheetRONIC=$balanceSheetRONIC; TerminalEndingIC=$terminalEndingIC; TerminalNI=$terminalNI; TerminalNetBorrowing=$terminalNetBorrowing;
        TerminalOwnerCash=$terminalOwnerCash; TerminalOwnerCashMargin=$terminalOwnerCash/$terminalRevenue;
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; OperatingEquity=$operatingEquity;
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue; PerShare=$equityValue/$shares
    }
}

function New-NoFadeSpec([pscustomobject]$Spec) {
    $base = Run-DCF -Spec $Spec -FinancingShare $L -DiscountRate $r
    $rev = @(); foreach ($row in $base.Rows) { $rev += $row.Revenue }
    $growth5 = $rev[4] / $rev[3] - (D '1')
    for ($i=5; $i -lt 10; $i++) { $rev[$i] = $rev[$i-1] * ((D '1') + $growth5) }
    $mw = @(1..10 | ForEach-Object { D '0' })
    $rpmw = @(1..10 | ForEach-Object { D '0' })
    $platform = @(); for ($i=0;$i -lt 10;$i++) { $platform += $rev[$i] }
    $other = @(1..10 | ForEach-Object { D '0' })
    $adj=@();$sbc=@();$da=@();$capex=@();$wc=@();$oth=@();$tax=@();$int=@()
    $capexRatio5 = $Spec.Capex[4] / $base.Rows[4].Revenue
    for ($i=0;$i -lt 10;$i++) {
        if ($i -lt 5) {
            $adj += $Spec.AdjustedEBITDAMargin[$i]; $sbc += $Spec.SBCMargin[$i]; $da += $Spec.DAMargin[$i]
            $capex += $Spec.Capex[$i]; $wc += $Spec.WCMargin[$i]; $oth += $Spec.OtherReinvestmentMargin[$i]
            $tax += $Spec.TaxRate[$i]; $int += $Spec.InterestRate[$i]
        } else {
            $adj += $Spec.AdjustedEBITDAMargin[4]; $sbc += $Spec.SBCMargin[4]; $da += $Spec.DAMargin[4]
            $capex += $rev[$i] * $capexRatio5; $wc += $Spec.WCMargin[4]; $oth += $Spec.OtherReinvestmentMargin[4]
            $tax += $Spec.TaxRate[4]; $int += $Spec.InterestRate[$i]
        }
    }
    return New-Spec -Id ($Spec.Id + 'NF') -Name ($Spec.Name + ' no fade') -Probability $Spec.Probability `
        -AverageMW $mw -RevenuePerMW $rpmw -PlatformRevenue $platform -OtherSegmentRevenue $other `
        -AdjustedEBITDAMargin $adj -SBCMargin $sbc -DAMargin $da -Capex $capex -WCMargin $wc `
        -OtherReinvestmentMargin $oth -TaxRate $tax -InterestRate $int `
        -TerminalGrowth $Spec.TerminalGrowth -TerminalRONIC $Spec.TerminalRONIC
}

$results = @()
foreach ($spec in @($o1,$o2,$o3)) {
    $base = Run-DCF -Spec $spec -FinancingShare $L -DiscountRate $r
    $zeroBorrow = Run-DCF -Spec $spec -FinancingShare (D '0') -DiscountRate $r
    $lowRate = Run-DCF -Spec $spec -FinancingShare $L -DiscountRate ($r - (D '0.01'))
    $highRate = Run-DCF -Spec $spec -FinancingShare $L -DiscountRate ($r + (D '0.01'))
    $noFadeSpec = New-NoFadeSpec $spec
    $noFade = Run-DCF -Spec $noFadeSpec -FinancingShare $L -DiscountRate $r
    $results += [pscustomobject]@{ Base=$base; ZeroBorrow=$zeroBorrow; LowRate=$lowRate; HighRate=$highRate; NoFade=$noFade }
}

# O4 default/restructuring mechanism, with event at six months.
$o4Probability = D '0.08'
$o4EventYears = D '0.5'
$o4Revenue = D '3000'
$o4AdjEBITDA = D '-600'
$o4SBC = D '180'
$o4DA = D '1000'
$o4EBIT = $o4AdjEBITDA - $o4SBC - $o4DA
$o4Interest = $openingDebt * (D '0.045') * $o4EventYears
$o4NetIncome = $o4EBIT - $o4Interest
$o4Capex = D '6000'
$o4WCInvestment = D '-2000'
$o4OtherReinvestment = D '300'
$o4NetBorrowing = D '0'
$o4OwnerCash = $o4NetIncome + $o4DA - $o4Capex - $o4WCInvestment - $o4OtherReinvestment

$liquidationPPE = $openingPPE + $o4Capex - $o4DA
$liqCashRestricted = (D '7425.6') + $stubOwnerCash + (D '1215.5')
$liqAR = (D '4039.9') * (D '0.75')
$liqPPE = $liquidationPPE * (D '0.45')
$liqInvestments = (D '1603.9') * (D '0.70')
$otherAssetBase = (D '38744.1') - (D '7425.6') - (D '1215.5') - (D '4039.9') - (D '19341.9') - (D '1603.9')
$liqOtherAssets = ($otherAssetBase + $o4OtherReinvestment) * (D '0.30')
$grossRecovery = $liqCashRestricted + $liqAR + $liqPPE + $liqInvestments + $liqOtherAssets
$windDownCosts = $grossRecovery * (D '0.10')
$claims = (D '16478.0') + ((D '9409.2') - $o4WCInvestment) + (D '1768.8') + (D '779.0') + (D '228.7') + (D '68.4') + $windDownCosts
$commonResidualUnfloored = $grossRecovery - $claims
$eventDiscountFactor = SqrtD ((D '1') + $r)
$o4UnflooredEquity = ($o4OwnerCash + $commonResidualUnfloored) / $eventDiscountFactor
$o4FlooredEquity = D '0'; if ($o4UnflooredEquity -gt (D '0')) { $o4FlooredEquity = $o4UnflooredEquity }
$o4PerShare = $o4FlooredEquity / $shares
$o4UnflooredPerShare = $o4UnflooredEquity / $shares
$o4LowRateUnfloored = ($o4OwnerCash + $commonResidualUnfloored) / (SqrtD ((D '1') + $r - (D '0.01')))
$o4HighRateUnfloored = ($o4OwnerCash + $commonResidualUnfloored) / (SqrtD ((D '1') + $r + (D '0.01')))

# Probability-weighted scenario value.
$weightedPerShare = D '0'
foreach ($result in $results) { $weightedPerShare += $result.Base.PerShare * $result.Base.Spec.Probability }
$weightedPerShare += $o4PerShare * $o4Probability

# Checks.
$probSum = $o1.Probability + $o2.Probability + $o3.Probability + $o4Probability
if ($probSum -ne (D '1')) { throw "Probabilities sum to $probSum" }
foreach ($result in $results) {
    foreach ($row in $result.Base.Rows) {
        $bridge = $row.NetIncome + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
        if ($bridge -ne $row.OwnerCash) { throw "Owner-cash bridge failed for $($result.Base.Spec.Id) period $($row.Period)" }
        if ($row.EndingIC -ne ($row.EndingPPE + $row.EndingNWC + $row.EndingOther)) { throw 'Balance-sheet roll-forward failed.' }
    }
}

"Decimal test: 10 / 4 = $known"
"r = $r ($(Pct $treasury10Y) + $(Pct $impliedERP))"
"Opening invested capital = $(Num $openingInvestedCapital); debt = $(Num $openingDebt); L = $(Pct $L)"
"Excess assets = $(Num $excessAssets); diluted shares = $(Num $shares)m"
"Period-1 guidance revenue bridge = $(Num $period1GuidanceRevenue); capex bridge = $(Num $period1GuidanceCapex)"
"Latest-quarter annualized ex-one-off revenue = $(Num $q3AnnualizedRevenueExOneOff); recurring adjusted EBITDA margin = $(Pct $q3RecurringAdjEBITDAMargin)"
"Valuation-date stub: revenue $(Num $stubRevenue), net income $(Num $stubNetIncome), capex $(Num $stubCapex), D&A $(Num $stubDA), WC source $(Num $stubWCInvestment), other reinvestment $(Num $stubOtherReinvestment), net investment $(Num $stubNetInvestment), owner cash $(Num $stubOwnerCash)"
''

foreach ($result in $results) {
    $b=$result.Base
    "## $($b.Spec.Id) $($b.Spec.Name)"
    '|End date|MW|$/MW|Infra rev|Platform rev|Other rev|Revenue|Growth|Adj EBITDA %|SBC|D&A|EBIT|Interest|Tax|Net income|'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $b.Rows) {
        "|$($x.EndDate)|$(Num $x.AverageMW)|$(Num $x.RevenuePerMW)|$(Num $x.InfrastructureRevenue)|$(Num $x.PlatformRevenue)|$(Num $x.OtherRevenue)|$(Num $x.Revenue)|$(Pct $x.Growth)|$(Pct $x.AdjEBITDAMargin)|$(Num $x.SBC)|$(Num $x.DA)|$(Num $x.EBIT)|$(Num $x.Interest)|$(Num $x.Tax)|$(Num $x.NetIncome)|"
    }
    ''
    '|End date|Net income|+D&A|-Capex|-WC investment|-Other reinvestment|+Net borrowing|Owner cash|OC margin|'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $b.Rows) {
        "|$($x.EndDate)|$(Num $x.NetIncome)|$(Num $x.DA)|$(Num (-$x.Capex))|$(Num (-$x.WCInvestment))|$(Num (-$x.OtherReinvestment))|$(Num $x.NetBorrowing)|$(Num $x.OwnerCash)|$(Pct $x.OwnerCashMargin)|"
    }
    ''
    '|End date|PP&E end|NWC end|Other invested end|Invested capital end|Debt end|L|PV owner cash|'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $b.Rows) {
        "|$($x.EndDate)|$(Num $x.EndingPPE)|$(Num $x.EndingNWC)|$(Num $x.EndingOther)|$(Num $x.EndingIC)|$(Num $x.EndingDebt)|$(Pct $x.Leverage)|$(Num $x.PV)|"
    }
    ''
    "Terminal: revenue $(Num $b.TerminalRevenue); D&A $(Num $b.TerminalDA); capex $(Num $b.TerminalCapex); WC investment $(Num $b.TerminalWC); other reinvestment $(Num $b.TerminalOther); net investment $(Num $b.TerminalNetInvestment); reinvestment rate $(Pct $b.TerminalReinvestmentRate); g/RR $(Pct $b.TerminalRONIC); balance-sheet RONIC $(Pct $b.BalanceSheetRONIC); aggregate ROIC $(Pct $b.AggregateROIC); owner cash $(Num $b.TerminalOwnerCash) ($(Pct $b.TerminalOwnerCashMargin))."
    "Value: explicit PV $(Num $b.PVExplicit); terminal PV $(Num $b.PVTerminal); excess assets $(Num $excessAssets); unfloored equity $(Num $b.UnflooredEquityValue); reported equity $(Num $b.EquityValue); per share `$$(PerShare $b.EquityValue $shares)."
    "Sensitivities (reported/unfloored per share): zero net borrowing `$$(PerShare $result.ZeroBorrow.EquityValue $shares)/`$$(PerShare $result.ZeroBorrow.UnflooredEquityValue $shares); r-100bp `$$(PerShare $result.LowRate.EquityValue $shares)/`$$(PerShare $result.LowRate.UnflooredEquityValue $shares); r+100bp `$$(PerShare $result.HighRate.EquityValue $shares)/`$$(PerShare $result.HighRate.UnflooredEquityValue $shares); no-fade `$$(PerShare $result.NoFade.EquityValue $shares)/`$$(PerShare $result.NoFade.UnflooredEquityValue $shares)."
    ''
}

'## O4 Delivery break'
"Event at $o4EventYears years: revenue $(Num $o4Revenue); adjusted EBITDA $(Num $o4AdjEBITDA); D&A $(Num $o4DA); capex $(Num $o4Capex); WC investment $(Num $o4WCInvestment); other reinvestment $(Num $o4OtherReinvestment); owner cash $(Num $o4OwnerCash)."
"Liquidation: gross recovery $(Num $grossRecovery); wind-down costs $(Num $windDownCosts); total claims $(Num $claims); common residual before floor $(Num $commonResidualUnfloored)."
"Unfloored equity PV $(Num $o4UnflooredEquity), unfloored per share `$$(PerShare $o4UnflooredEquity $shares); reported equity and per-share value are `$0."
"Sensitivities: zero net borrowing is unchanged at `$0 reported / `$$(PerShare $o4UnflooredEquity $shares) unfloored; r-100bp `$0 / `$$(PerShare $o4LowRateUnfloored $shares); r+100bp `$0 / `$$(PerShare $o4HighRateUnfloored $shares)."
''
"Probability sum = $probSum; weighted per-share scenario value = `$$(('{0:N2}' -f $weightedPerShare))"
