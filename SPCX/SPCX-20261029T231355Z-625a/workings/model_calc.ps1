$ErrorActionPreference = 'Stop'

# Common valuation inputs, $ billions unless stated.
[decimal]$r = 0.0918
[decimal]$g = 0.038
[decimal]$shares = 14.114063709
[decimal]$reportedExcessAssets = 77.378
[decimal]$operatingCash = 15.000
[decimal]$goodwill = 48.423
[decimal]$debt = 38.006
[decimal]$interestExpense = 2.28036

# Roll the September 30 filing balances to the October 29 valuation date.
[decimal]$stubDays = 29
[decimal]$q4Days = 92
[decimal]$stubRevenue = 23.500 * $stubDays / $q4Days
[decimal]$stubOperatingIncome = $stubRevenue * 0.05
[decimal]$stubInterest = $interestExpense * $stubDays / 365
[decimal]$stubNetIncome = $stubOperatingIncome - $stubInterest
[decimal]$stubDA = 3.644 * $stubDays / $q4Days
[decimal]$stubCapex = 37.500 * $stubDays / $q4Days
[decimal]$stubWC = $stubRevenue * -0.04
[decimal]$stubOther = 0.100
[decimal]$stubOwnerCash = $stubNetIncome + $stubDA - $stubCapex - $stubWC - $stubOther
[decimal]$excessAssets = $reportedExcessAssets + $stubOwnerCash
[decimal]$startFixed = 96.877 + $stubCapex - $stubDA
[decimal]$startOtherAssets = $stubOther
[decimal]$startNWC = -25.656 + $stubWC

$periodEnds = 1..10 | ForEach-Object { (Get-Date '2026-10-29').AddYears($_).ToString('yyyy-MM-dd') }
$taxRates = @([decimal]0.05,[decimal]0.10,[decimal]0.15,[decimal]0.18,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21)

function D([string]$s) { return [decimal]$s }

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$Launches,
        [decimal[]]$LaunchPrice,
        [decimal[]]$DevelopmentRevenue,
        [decimal[]]$Subscribers,
        [decimal[]]$Arpu,
        [decimal[]]$EnterpriseRevenue,
        [decimal[]]$AverageGW,
        [decimal[]]$ExternalShare,
        [decimal[]]$ComputePrice,
        [decimal[]]$SoftwareRevenue,
        [decimal[]]$SpaceMargin,
        [decimal[]]$ConnectivityMargin,
        [decimal[]]$SIMargin,
        [decimal[]]$SbcRate,
        [decimal[]]$CapexFirstNine,
        [decimal]$DepRate,
        [decimal[]]$WcRate,
        [decimal[]]$OtherReinvestment,
        [decimal[]]$OtherAssetAddition,
        [decimal[]]$SICapexShare,
        [decimal[]]$SIDAShare,
        [decimal]$TerminalRonic,
        [int]$DistressPeriod = 0
    )

    $rows = @()
    [decimal]$fixedOpen = $startFixed
    [decimal]$otherAssetsOpen = $startOtherAssets
    [decimal]$nwcOpen = $startNWC
    [decimal]$fundingBalance = 0

    for ($i=0; $i -lt 10; $i++) {
        $t = $i + 1
        if ($DistressPeriod -gt 0 -and $t -gt $DistressPeriod) {
            $rows += [PSCustomObject]@{
                Id=$Id; Name=$Name; T=$t; End=$periodEnds[$i]; Launches=0; LaunchPrice=0; DevRevenue=0;
                Subscribers=0; Arpu=0; EnterpriseRevenue=0; AverageGW=0; ExternalShare=0; ComputePrice=0; SoftwareRevenue=0;
                SpaceRevenue=0; ConnectivityRevenue=0; SIRevenue=0; Revenue=0; OperatingIncome=0; OperatingMargin=0;
                SBC=0; Interest=0; Tax=0; NetIncome=0; DA=0; Capex=0; WCInvestment=0; OtherReinvestment=0;
                OwnerCash=0; SIContribution=0; SCContribution=0; FixedAssets=0; OtherOperatingAssets=0; NWC=0; InvestedCapital=0; NOPAT=0; FundingBalance=$fundingBalance
            }
            continue
        }

        [decimal]$spaceRevenue = $Launches[$i] * $LaunchPrice[$i] + $DevelopmentRevenue[$i]
        [decimal]$consumerRevenue = $Subscribers[$i] * $Arpu[$i] * 12 / 1000
        [decimal]$connectivityRevenue = $consumerRevenue + $EnterpriseRevenue[$i]
        [decimal]$siRevenue = $AverageGW[$i] * $ExternalShare[$i] * $ComputePrice[$i] + $SoftwareRevenue[$i]
        [decimal]$revenue = $spaceRevenue + $connectivityRevenue + $siRevenue
        [decimal]$operatingIncome = $spaceRevenue*$SpaceMargin[$i] + $connectivityRevenue*$ConnectivityMargin[$i] + $siRevenue*$SIMargin[$i]
        [decimal]$nopat = $operatingIncome * (1-$taxRates[$i])
        [decimal]$wcInvestment = $revenue * $WcRate[$i]
        [decimal]$other = $OtherReinvestment[$i]

        [decimal]$capex = 0
        if ($i -lt 9) {
            $capex = $CapexFirstNine[$i]
        } else {
            [decimal]$terminalReinvestment = ($g / $TerminalRonic) * $nopat
            $capex = ($terminalReinvestment - $wcInvestment - $other + $DepRate*$fixedOpen) / (1 - 0.5*$DepRate)
        }

        [decimal]$da = $DepRate * ($fixedOpen + 0.5*$capex)
        [decimal]$pretax = $operatingIncome - $interestExpense
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $taxRates[$i] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $other
        [decimal]$siWcInvestment = $wcInvestment * ($siRevenue/$revenue)
        [decimal]$siContribution = $siRevenue*$SIMargin[$i] + $da*$SIDAShare[$i] - $capex*$SICapexShare[$i] - $siWcInvestment
        [decimal]$scContribution = ($spaceRevenue*$SpaceMargin[$i] + $connectivityRevenue*$ConnectivityMargin[$i]) + $da*(1-$SIDAShare[$i]) - $capex*(1-$SICapexShare[$i]) - ($wcInvestment-$siWcInvestment) - $other
        [decimal]$fixedEnd = $fixedOpen + $capex - $da
        [decimal]$otherAssetsEnd = $otherAssetsOpen + $OtherAssetAddition[$i]
        [decimal]$nwcEnd = $nwcOpen + $wcInvestment
        [decimal]$investedCapital = $fixedEnd + $otherAssetsEnd + $goodwill + $nwcEnd + $operatingCash
        [decimal]$fundingNeed = -$ownerCash
        $fundingBalance = $fundingBalance * (1+$r) + $fundingNeed
        if ($fundingBalance -lt 0) { $fundingBalance = 0 }

        $rows += [PSCustomObject]@{
            Id=$Id; Name=$Name; T=$t; End=$periodEnds[$i]; Launches=$Launches[$i]; LaunchPrice=$LaunchPrice[$i]; DevRevenue=$DevelopmentRevenue[$i];
            Subscribers=$Subscribers[$i]; Arpu=$Arpu[$i]; EnterpriseRevenue=$EnterpriseRevenue[$i]; AverageGW=$AverageGW[$i]; ExternalShare=$ExternalShare[$i]; ComputePrice=$ComputePrice[$i]; SoftwareRevenue=$SoftwareRevenue[$i];
            SpaceRevenue=$spaceRevenue; ConnectivityRevenue=$connectivityRevenue; SIRevenue=$siRevenue; Revenue=$revenue; OperatingIncome=$operatingIncome; OperatingMargin=($operatingIncome/$revenue);
            SBC=($revenue*$SbcRate[$i]); Interest=$interestExpense; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$other;
            OwnerCash=$ownerCash; SIContribution=$siContribution; SCContribution=$scContribution; FixedAssets=$fixedEnd; OtherOperatingAssets=$otherAssetsEnd; NWC=$nwcEnd; InvestedCapital=$investedCapital; NOPAT=$nopat; FundingBalance=$fundingBalance
        }

        $fixedOpen = $fixedEnd
        $otherAssetsOpen = $otherAssetsEnd
        $nwcOpen = $nwcEnd
    }

    [decimal]$pvFlows = 0
    [decimal]$factor = 1
    foreach ($row in $rows) {
        $factor = $factor * (1+$r)
        $pvFlows += $row.OwnerCash / $factor
    }

    [decimal]$terminalValue = 0
    [decimal]$terminalOwnerCash11 = 0
    [decimal]$terminalReinvestmentRate = 0
    [decimal]$impliedRonic = 0
    [decimal]$balanceSheetRonic = 0
    [decimal]$preFadeValuePerShare = 0
    if ($DistressPeriod -eq 0) {
        $r10 = $rows[9]
        [decimal]$opMargin10 = $r10.OperatingIncome / $r10.Revenue
        [decimal]$revenue11 = $r10.Revenue * (1+$g)
        [decimal]$oi11 = $revenue11 * $opMargin10
        [decimal]$pretax11 = $oi11 - $interestExpense
        [decimal]$tax11 = 0
        if ($pretax11 -gt 0) { $tax11 = $pretax11 * $taxRates[9] }
        [decimal]$ni11 = $pretax11 - $tax11
        [decimal]$da11 = $r10.DA * (1+$g)
        [decimal]$capex11 = $r10.Capex * (1+$g)
        [decimal]$wc11 = $r10.WCInvestment * (1+$g)
        [decimal]$other11 = $r10.OtherReinvestment * (1+$g)
        $terminalOwnerCash11 = $ni11 + $da11 - $capex11 - $wc11 - $other11
        $terminalValue = $terminalOwnerCash11 / ($r-$g)
        [decimal]$terminalReinvestment = $r10.Capex - $r10.DA + $r10.WCInvestment + $r10.OtherReinvestment
        if ($r10.NOPAT -ne 0) { $terminalReinvestmentRate = $terminalReinvestment / $r10.NOPAT }
        if ($terminalReinvestmentRate -ne 0) { $impliedRonic = $g / $terminalReinvestmentRate }
        # Reconcile terminal new-capital return through the operating balance sheet:
        # period-10 reinvestment increases year-11 invested capital, and year-11
        # NOPAT grows at g with the terminal margin held constant.
        [decimal]$terminalInvestedCapital11 = $rows[9].InvestedCapital + $terminalReinvestment
        [decimal]$terminalNopat11 = $rows[9].NOPAT * (1+$g)
        [decimal]$deltaIC = $terminalInvestedCapital11 - $rows[9].InvestedCapital
        if ($deltaIC -ne 0) { $balanceSheetRonic = ($terminalNopat11-$rows[9].NOPAT)/$deltaIC }

        # Sensitivity: hold period-6 operating and reinvestment ratios through terminal.
        $r6 = $rows[5]
        [decimal]$pfPvFlows = 0
        [decimal]$pfFactor = 1
        [decimal]$pfOwnerCash10 = 0
        for($pfIndex=0; $pfIndex -lt 10; $pfIndex++){
            $pfFactor = $pfFactor*(1+$r)
            [decimal]$pfOwnerCash = $rows[$pfIndex].OwnerCash
            if($pfIndex -ge 6){
                [decimal]$pfRevenue = $rows[$pfIndex].Revenue
                [decimal]$pfOi = $pfRevenue*($r6.OperatingIncome/$r6.Revenue)
                [decimal]$pfPretax = $pfOi-$interestExpense
                [decimal]$pfTax = 0
                if($pfPretax -gt 0){$pfTax=$pfPretax*$taxRates[$pfIndex]}
                [decimal]$pfNi = $pfPretax-$pfTax
                [decimal]$pfDa = $pfRevenue*($r6.DA/$r6.Revenue)
                [decimal]$pfCapex = $pfRevenue*($r6.Capex/$r6.Revenue)
                [decimal]$pfWc = $pfRevenue*($r6.WCInvestment/$r6.Revenue)
                [decimal]$pfOther = $pfRevenue*($r6.OtherReinvestment/$r6.Revenue)
                $pfOwnerCash=$pfNi+$pfDa-$pfCapex-$pfWc-$pfOther
            }
            if($pfIndex -eq 9){$pfOwnerCash10=$pfOwnerCash}
            $pfPvFlows += $pfOwnerCash/$pfFactor
        }
        [decimal]$pfOc11 = $pfOwnerCash10*(1+$g)
        [decimal]$pfTv = $pfOc11/($r-$g)
        [decimal]$pfEquity = $pfPvFlows + $pfTv/$pfFactor + $excessAssets
        $preFadeValuePerShare = $pfEquity/$shares
    }

    [decimal]$unflooredEquity = $pvFlows + $terminalValue/$factor + $excessAssets
    [decimal]$flooredEquity = $unflooredEquity
    if ($flooredEquity -lt 0) { $flooredEquity = 0 }
    [decimal]$perShare = $flooredEquity/$shares
    [decimal]$unflooredPerShare = $unflooredEquity/$shares

    $rateValues = @{}
    foreach ($rate in @(($r-0.01),$r,($r+0.01))) {
        [decimal]$pv=0
        [decimal]$f=1
        foreach($row in $rows) { $f=$f*(1+$rate); $pv += $row.OwnerCash/$f }
        [decimal]$tv=0
        if ($DistressPeriod -eq 0) { $tv=$terminalOwnerCash11/($rate-$g) }
        [decimal]$eq=$pv+$tv/$f+$excessAssets
        if($eq -lt 0){$eq=0}
        $rateValues[$rate.ToString('0.0000')]=$eq/$shares
    }

    return [PSCustomObject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Rows=$rows; PVFlows=$pvFlows; TerminalOwnerCash11=$terminalOwnerCash11;
        TerminalValue=$terminalValue; ExcessAssets=$excessAssets; UnflooredEquity=$unflooredEquity; Equity=$flooredEquity;
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare; RateValues=$rateValues;
        TerminalReinvestmentRate=$terminalReinvestmentRate; ImpliedRonic=$impliedRonic; BalanceSheetRonic=$balanceSheetRonic;
        PreFadeValuePerShare=$preFadeValuePerShare
    }
}

# Common driver vectors.
$tax = $taxRates
$successSbc = @('0.10','0.07','0.05','0.04','0.035','0.03','0.028','0.026','0.025','0.025') | ForEach-Object {D $_}
$failSbc = @('0.10','0.08','0.06','0.05','0.04','0.035','0.03','0.03','0.03','0.03') | ForEach-Object {D $_}
$successWC = @('-0.04','-0.03','-0.02','-0.01','0','0.002','0.004','0.006','0.008','0.01') | ForEach-Object {D $_}
$orbitalWC = @('-0.04','-0.02','0','0.002','0.004','0.006','0.008','0.01','0.01','0.01') | ForEach-Object {D $_}
$coreWC = @('-0.03','0.02','0.03','0.02','0.01','0.01','0.01','0.01','0.01','0.01') | ForEach-Object {D $_}
$commonOther = @('1.2','18.0','0','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$combinationOther = @('1.2','21.0','0','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$commonAssetOther = @('1.2','18.0','0','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$combinationAssetOther = @('1.2','18.0','0','0','0','0','0','0','0','0') | ForEach-Object {D $_}

# Segment allocations used only to reproduce the partition-rule contribution tests.
# SBC is already an expense in segment operating income. Spectrum and transaction
# outlays are assigned to Space-plus-Connectivity, while working capital follows revenue.
$cpSICapex = @('0.85','0.85','0.83','0.82','0.80','0.78','0.76','0.74','0.72','0.70') | ForEach-Object {D $_}
$cpSIDA = @('0.68','0.75','0.78','0.80','0.80','0.80','0.78','0.76','0.74','0.72') | ForEach-Object {D $_}
$duSICapex = @('0.80','0.75','0.70','0.65','0.60','0.58','0.56','0.55','0.54','0.52') | ForEach-Object {D $_}
$duSIDA = @('0.68','0.70','0.70','0.68','0.65','0.62','0.58','0.55','0.52','0.50') | ForEach-Object {D $_}
$orSICapex = @('0.75','0.35','0.15','0.08','0.05','0.04','0.03','0.03','0.03','0.03') | ForEach-Object {D $_}
$orSIDA = @('0.68','0.55','0.40','0.30','0.22','0.15','0.10','0.08','0.06','0.05') | ForEach-Object {D $_}
$coSICapex = @('0.80','0.25','0.10','0.05','0.03','0.02','0.02','0.02','0.02','0.02') | ForEach-Object {D $_}
$coSIDA = @('0.68','0.45','0.25','0.15','0.10','0.08','0.06','0.05','0.04','0.03') | ForEach-Object {D $_}
$dsSICapex = @('0.85','0.85','0.80','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$dsSIDA = @('0.68','0.75','0.75','0','0','0','0','0','0','0') | ForEach-Object {D $_}

# Compute Pivot drivers, also used as neutral operating continuity for Combination Deal.
$cpLaunches = @(50,50,50,48,48,48,48,48,48,48) | ForEach-Object {[decimal]$_}
$cpLaunchPrice = @('0.095','0.097','0.099','0.101','0.103','0.105','0.107','0.109','0.111','0.113') | ForEach-Object {D $_}
$cpDev = @(3,3.1,3.2,3.3,3.4,3.5,3.6,3.7,3.8,3.9) | ForEach-Object {[decimal]$_}
$cpSubs = @(18,24,29,33,37,41,45,49,53,57) | ForEach-Object {[decimal]$_}
$cpArpu = @(72,70,68,66,64,62,60,59,58,57) | ForEach-Object {[decimal]$_}
$cpEnt = @(16,22,28,34,40,46,52,58,64,70) | ForEach-Object {[decimal]$_}
$cpGw = @(6,12,18,23,27,30,32,34,35,36) | ForEach-Object {[decimal]$_}
$cpExt = @('0.50','0.50','0.50','0.48','0.47','0.46','0.45','0.44','0.43','0.42') | ForEach-Object {D $_}
$cpPrice = @(40,35,30,27,25,23,21,20,19,18) | ForEach-Object {[decimal]$_}
$cpSoft = @(10,25,45,65,85,105,125,145,165,185) | ForEach-Object {[decimal]$_}
$cpSpaceM = @('-0.15','-0.12','-0.08','-0.05','-0.02','0','0.02','0.03','0.04','0.05') | ForEach-Object {D $_}
$cpConnM = @('0.42','0.41','0.40','0.39','0.38','0.37','0.36','0.35','0.34','0.33') | ForEach-Object {D $_}
$cpSiM = @('0.10','0.18','0.24','0.28','0.30','0.30','0.29','0.28','0.27','0.26') | ForEach-Object {D $_}
$cpCapex = @(155,175,110,80,115,125,130,135,140) | ForEach-Object {[decimal]$_}

# Dual Engines.
$duLaunches = @(52,60,75,95,120,150,175,195,210,220) | ForEach-Object {[decimal]$_}
$duLaunchPrice = @('0.095','0.097','0.100','0.103','0.106','0.109','0.112','0.115','0.118','0.120') | ForEach-Object {D $_}
$duDev = @(3,3.4,3.9,4.5,5.1,5.8,6.4,7.0,7.5,8.0) | ForEach-Object {[decimal]$_}
$duSubs = @(19,28,38,50,63,76,88,99,109,118) | ForEach-Object {[decimal]$_}
$duArpu = @(72,71,70,69,68,67,66,64,61,60) | ForEach-Object {[decimal]$_}
$duEnt = @(17,30,48,70,95,120,145,165,180,190) | ForEach-Object {[decimal]$_}
$duGw = @(6,13,20,27,33,38,42,45,47,49) | ForEach-Object {[decimal]$_}
$duExt = @('0.50','0.50','0.50','0.49','0.48','0.46','0.44','0.42','0.41','0.40') | ForEach-Object {D $_}
$duPrice = @(40,35,31,28,25,23,21,20,19,18) | ForEach-Object {[decimal]$_}
$duSoft = @(10,25,50,80,110,140,165,185,200,212) | ForEach-Object {[decimal]$_}
$duSpaceM = @('-0.15','-0.10','-0.05','0.05','0.12','0.18','0.22','0.24','0.25','0.25') | ForEach-Object {D $_}
$duConnM = @('0.42','0.42','0.41','0.40','0.39','0.38','0.37','0.36','0.35','0.34') | ForEach-Object {D $_}
$duSiM = @('0.10','0.18','0.24','0.28','0.30','0.31','0.31','0.30','0.29','0.28') | ForEach-Object {D $_}
$duCapex = @(170,200,135,100,100,120,130,140,150) | ForEach-Object {[decimal]$_}

# Orbital Network.
$orLaunches = @(50,58,70,85,105,125,145,160,170,178) | ForEach-Object {[decimal]$_}
$orLaunchPrice = @('0.095','0.097','0.100','0.103','0.106','0.109','0.111','0.112','0.113','0.115') | ForEach-Object {D $_}
$orDev = @(3,3.2,3.5,3.8,4.2,4.6,5.0,5.4,6.0,6.5) | ForEach-Object {[decimal]$_}
$orSubs = @(18,26,36,48,60,72,83,93,102,108) | ForEach-Object {[decimal]$_}
$orArpu = @(72,71,70,69,68,67,66,65,64,63) | ForEach-Object {[decimal]$_}
$orEnt = @(16,27,43,62,82,104,127,145,160,166) | ForEach-Object {[decimal]$_}
$orGw = @('5.5','4','2','1','1','1','1','1','1','1') | ForEach-Object {D $_}
$orExt = @('0.50','0.35','0.20','0.10','0.10','0.10','0.10','0.10','0.10','0.10') | ForEach-Object {D $_}
$orPrice = @(35,25,18,15,15,15,15,15,15,15) | ForEach-Object {[decimal]$_}
$orSoft = @(8,10,12,14,16,18,20,22,24,25) | ForEach-Object {[decimal]$_}
$orSpaceM = @('-0.15','-0.10','-0.03','0.08','0.15','0.20','0.24','0.26','0.27','0.27') | ForEach-Object {D $_}
$orConnM = @('0.42','0.42','0.41','0.40','0.39','0.38','0.37','0.36','0.35','0.34') | ForEach-Object {D $_}
$orSiM = @('-0.10','-0.20','-0.25','-0.20','-0.10','0','0.05','0.08','0.10','0.12') | ForEach-Object {D $_}
$orCapex = @(110,65,80,45,42,57,65,70,75) | ForEach-Object {[decimal]$_}

# Core Retrenchment.
$coLaunches = @(50,48,45,43,42,42,42,42,42,42) | ForEach-Object {[decimal]$_}
$coLaunchPrice = @('0.095','0.097','0.099','0.101','0.103','0.105','0.106','0.107','0.108','0.110') | ForEach-Object {D $_}
$coDev = @(3,2.9,2.8,2.7,2.6,2.5,2.5,2.5,2.5,2.5) | ForEach-Object {[decimal]$_}
$coSubs = @(18,22,25,27,29,31,33,35,37,39) | ForEach-Object {[decimal]$_}
$coArpu = @(72,68,64,61,59,57,56,55,54,53) | ForEach-Object {[decimal]$_}
$coEnt = @(15,18,20,22,24,26,28,30,32,33) | ForEach-Object {[decimal]$_}
$coGw = @('5.5','3','1.5','0.8','0.7','0.6','0.5','0.5','0.5','0.5') | ForEach-Object {D $_}
$coExt = @('0.50','0.35','0.20','0.15','0.15','0.15','0.10','0.10','0.10','0.10') | ForEach-Object {D $_}
$coPrice = @(35,25,18,15,14,13,12,12,12,11) | ForEach-Object {[decimal]$_}
$coSoft = @(8,8,9,10,11,12,14,16,18,19) | ForEach-Object {[decimal]$_}
$coSpaceM = @('-0.15','-0.15','-0.12','-0.10','-0.08','-0.05','-0.03','-0.02','0','0.02') | ForEach-Object {D $_}
$coConnM = @('0.40','0.38','0.36','0.35','0.34','0.33','0.32','0.31','0.30','0.30') | ForEach-Object {D $_}
$coSiM = @('-0.10','-0.30','-0.40','-0.30','-0.20','-0.10','0','0.05','0.08','0.10') | ForEach-Object {D $_}
$coCapex = @(95,35,45,38,39,41,43,45,46) | ForEach-Object {[decimal]$_}

# Capital Spiral uses Compute Pivot drivers in P1, then demand and financing deteriorate before end-P3 distress.
$dsLaunches = @(50,45,35,0,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
$dsLaunchPrice = @('0.095','0.095','0.090','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$dsDev = @(3,2.5,2,0,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
$dsSubs = @(18,21,20,0,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
$dsArpu = @(72,65,55,0,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
$dsEnt = @(16,17,14,0,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
$dsGw = @(6,8,5,0,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
$dsExt = @('0.50','0.45','0.30','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$dsPrice = @(40,30,20,0,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
$dsSoft = @(10,12,10,0,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
$dsSpaceM = @('-0.15','-0.20','-0.30','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$dsConnM = @('0.40','0.35','0.25','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$dsSiM = @('0.05','-0.05','-0.25','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$dsSbc = @('0.10','0.08','0.06','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$dsCapex = @(170,140,80,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
$dsWC = @('-0.04','0.03','0.05','0','0','0','0','0','0','0') | ForEach-Object {D $_}
$dsOther = @('1.2','18','0','0','0','0','0','0','0','0') | ForEach-Object {D $_}

$outcomes = @()
$outcomes += New-Outcome -Id 'O1' -Name 'Combination Deal' -Probability 0.12 -Launches $cpLaunches -LaunchPrice $cpLaunchPrice -DevelopmentRevenue $cpDev -Subscribers $cpSubs -Arpu $cpArpu -EnterpriseRevenue $cpEnt -AverageGW $cpGw -ExternalShare $cpExt -ComputePrice $cpPrice -SoftwareRevenue $cpSoft -SpaceMargin $cpSpaceM -ConnectivityMargin $cpConnM -SIMargin $cpSiM -SbcRate $successSbc -CapexFirstNine $cpCapex -DepRate 0.20 -WcRate $successWC -OtherReinvestment $combinationOther -OtherAssetAddition $combinationAssetOther -SICapexShare $cpSICapex -SIDAShare $cpSIDA -TerminalRonic 0.0918
$outcomes += New-Outcome -Id 'O2' -Name 'Dual Engines' -Probability 0.20 -Launches $duLaunches -LaunchPrice $duLaunchPrice -DevelopmentRevenue $duDev -Subscribers $duSubs -Arpu $duArpu -EnterpriseRevenue $duEnt -AverageGW $duGw -ExternalShare $duExt -ComputePrice $duPrice -SoftwareRevenue $duSoft -SpaceMargin $duSpaceM -ConnectivityMargin $duConnM -SIMargin $duSiM -SbcRate $successSbc -CapexFirstNine $duCapex -DepRate 0.20 -WcRate $successWC -OtherReinvestment $commonOther -OtherAssetAddition $commonAssetOther -SICapexShare $duSICapex -SIDAShare $duSIDA -TerminalRonic 0.105
$outcomes += New-Outcome -Id 'O3' -Name 'Compute Pivot' -Probability 0.29 -Launches $cpLaunches -LaunchPrice $cpLaunchPrice -DevelopmentRevenue $cpDev -Subscribers $cpSubs -Arpu $cpArpu -EnterpriseRevenue $cpEnt -AverageGW $cpGw -ExternalShare $cpExt -ComputePrice $cpPrice -SoftwareRevenue $cpSoft -SpaceMargin $cpSpaceM -ConnectivityMargin $cpConnM -SIMargin $cpSiM -SbcRate $successSbc -CapexFirstNine $cpCapex -DepRate 0.20 -WcRate $successWC -OtherReinvestment $commonOther -OtherAssetAddition $commonAssetOther -SICapexShare $cpSICapex -SIDAShare $cpSIDA -TerminalRonic 0.0918
$outcomes += New-Outcome -Id 'O4' -Name 'Orbital Network' -Probability 0.14 -Launches $orLaunches -LaunchPrice $orLaunchPrice -DevelopmentRevenue $orDev -Subscribers $orSubs -Arpu $orArpu -EnterpriseRevenue $orEnt -AverageGW $orGw -ExternalShare $orExt -ComputePrice $orPrice -SoftwareRevenue $orSoft -SpaceMargin $orSpaceM -ConnectivityMargin $orConnM -SIMargin $orSiM -SbcRate $failSbc -CapexFirstNine $orCapex -DepRate 0.18 -WcRate $orbitalWC -OtherReinvestment $commonOther -OtherAssetAddition $commonAssetOther -SICapexShare $orSICapex -SIDAShare $orSIDA -TerminalRonic 0.12
$outcomes += New-Outcome -Id 'O5' -Name 'Core Retrenchment' -Probability 0.20 -Launches $coLaunches -LaunchPrice $coLaunchPrice -DevelopmentRevenue $coDev -Subscribers $coSubs -Arpu $coArpu -EnterpriseRevenue $coEnt -AverageGW $coGw -ExternalShare $coExt -ComputePrice $coPrice -SoftwareRevenue $coSoft -SpaceMargin $coSpaceM -ConnectivityMargin $coConnM -SIMargin $coSiM -SbcRate $failSbc -CapexFirstNine $coCapex -DepRate 0.18 -WcRate $coreWC -OtherReinvestment $commonOther -OtherAssetAddition $commonAssetOther -SICapexShare $coSICapex -SIDAShare $coSIDA -TerminalRonic 0.086
$outcomes += New-Outcome -Id 'O6' -Name 'Capital Spiral' -Probability 0.05 -Launches $dsLaunches -LaunchPrice $dsLaunchPrice -DevelopmentRevenue $dsDev -Subscribers $dsSubs -Arpu $dsArpu -EnterpriseRevenue $dsEnt -AverageGW $dsGw -ExternalShare $dsExt -ComputePrice $dsPrice -SoftwareRevenue $dsSoft -SpaceMargin $dsSpaceM -ConnectivityMargin $dsConnM -SIMargin $dsSiM -SbcRate $dsSbc -CapexFirstNine $dsCapex -DepRate 0.20 -WcRate $dsWC -OtherReinvestment $dsOther -OtherAssetAddition $commonAssetOther -SICapexShare $dsSICapex -SIDAShare $dsSIDA -TerminalRonic 0.0918 -DistressPeriod 3

"STUB"
[PSCustomObject]@{Revenue=$stubRevenue;OperatingIncome=$stubOperatingIncome;NetIncome=$stubNetIncome;DA=$stubDA;Capex=$stubCapex;WC=$stubWC;Other=$stubOther;OwnerCash=$stubOwnerCash;ExcessAssetsAtValuation=$excessAssets;StartFixed=$startFixed;StartOtherOperatingAssets=$startOtherAssets;StartNWC=$startNWC} | Format-List

foreach($o in $outcomes){
    "SCHEDULE $($o.Id) $($o.Name)"
    $o.Rows | Select-Object T,End,SpaceRevenue,ConnectivityRevenue,SIRevenue,Revenue,OperatingMargin,SBC,Interest,Tax,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,OwnerCash,FixedAssets,NWC,InvestedCapital,FundingBalance | Format-Table -AutoSize
    "DRIVERS $($o.Id)"
    $o.Rows | Select-Object T,Launches,LaunchPrice,DevRevenue,Subscribers,Arpu,EnterpriseRevenue,AverageGW,ExternalShare,ComputePrice,SoftwareRevenue | Format-Table -AutoSize
    "VALUATION $($o.Id)"
    [PSCustomObject]@{PVFlows=$o.PVFlows;TerminalOwnerCash11=$o.TerminalOwnerCash11;TerminalValue=$o.TerminalValue;ExcessAssets=$o.ExcessAssets;UnflooredEquity=$o.UnflooredEquity;Equity=$o.Equity;UnflooredPerShare=$o.UnflooredPerShare;PerShare=$o.PerShare;LowRatePerShare=$o.RateValues['0.0818'];HighRatePerShare=$o.RateValues['0.1018'];TerminalReinvestmentRate=$o.TerminalReinvestmentRate;ImpliedRonic=$o.ImpliedRonic;BalanceSheetRonic=$o.BalanceSheetRonic;PreFadeValuePerShare=$o.PreFadeValuePerShare} | Format-List
}

[decimal]$scenarioValue=0
foreach($o in $outcomes){$scenarioValue += $o.Probability*$o.PerShare}
"SUMMARY"
$outcomes | ForEach-Object {[PSCustomObject]@{Id=$_.Id;Name=$_.Name;Probability=$_.Probability;PerShare=$_.PerShare;Weighted=$_.Probability*$_.PerShare;Unfloored=$_.UnflooredPerShare;LowRate=$_.RateValues['0.0818'];HighRate=$_.RateValues['0.1018'];PreFade=$_.PreFadeValuePerShare}} | Format-Table -AutoSize
"Scenario value per share=$scenarioValue"
"CBO nominal GDP growth 2035-2036=$(([decimal]47147/[decimal]45431)-1)"
"PARTITION METRICS"
$outcomes | ForEach-Object {
    $metricOutcome = $_
    [decimal]$cumSI5 = 0
    [decimal]$cumSC6 = 0
    0..4 | ForEach-Object { $cumSI5 += $metricOutcome.Rows[$_].SIContribution }
    0..5 | ForEach-Object { $cumSC6 += $metricOutcome.Rows[$_].SCContribution }
    [PSCustomObject]@{Id=$metricOutcome.Id;SI_P4=$metricOutcome.Rows[3].SIContribution;SI_P5=$metricOutcome.Rows[4].SIContribution;SI_CumP1P5=$cumSI5;SC_P5=$metricOutcome.Rows[4].SCContribution;SC_P6=$metricOutcome.Rows[5].SCContribution;SC_CumP1P6=$cumSC6;OwnerCashP5=$metricOutcome.Rows[4].OwnerCash;OwnerCashP6=$metricOutcome.Rows[5].OwnerCash}
} | Format-Table -AutoSize

"COMPACT OUTPUT"
foreach($compactOutcome in $outcomes){
    foreach($compactRow in $compactOutcome.Rows){
        "FIN|$($compactOutcome.Id)|$($compactRow.T)|$($compactRow.End)|$($compactRow.SpaceRevenue.ToString('0.000'))|$($compactRow.ConnectivityRevenue.ToString('0.000'))|$($compactRow.SIRevenue.ToString('0.000'))|$($compactRow.Revenue.ToString('0.000'))|$($compactRow.OperatingIncome.ToString('0.000'))|$(($compactRow.OperatingMargin*100).ToString('0.00'))|$($compactRow.SBC.ToString('0.000'))|$($compactRow.Interest.ToString('0.000'))|$($compactRow.Tax.ToString('0.000'))|$($compactRow.NetIncome.ToString('0.000'))|$($compactRow.DA.ToString('0.000'))|$($compactRow.Capex.ToString('0.000'))|$($compactRow.WCInvestment.ToString('0.000'))|$($compactRow.OtherReinvestment.ToString('0.000'))|$($compactRow.OwnerCash.ToString('0.000'))|$($compactRow.FixedAssets.ToString('0.000'))|$($compactRow.OtherOperatingAssets.ToString('0.000'))|$($compactRow.NWC.ToString('0.000'))|$($compactRow.InvestedCapital.ToString('0.000'))|$($compactRow.FundingBalance.ToString('0.000'))|$($compactRow.SIContribution.ToString('0.000'))|$($compactRow.SCContribution.ToString('0.000'))"
        "DRV|$($compactOutcome.Id)|$($compactRow.T)|$($compactRow.Launches.ToString('0.0'))|$($compactRow.LaunchPrice.ToString('0.000'))|$($compactRow.DevRevenue.ToString('0.000'))|$($compactRow.Subscribers.ToString('0.000'))|$($compactRow.Arpu.ToString('0.0'))|$($compactRow.EnterpriseRevenue.ToString('0.000'))|$($compactRow.AverageGW.ToString('0.000'))|$(($compactRow.ExternalShare*100).ToString('0.0'))|$($compactRow.ComputePrice.ToString('0.0'))|$($compactRow.SoftwareRevenue.ToString('0.000'))"
    }
    "VAL|$($compactOutcome.Id)|$($compactOutcome.PVFlows.ToString('0.000'))|$($compactOutcome.TerminalOwnerCash11.ToString('0.000'))|$($compactOutcome.TerminalValue.ToString('0.000'))|$($compactOutcome.ExcessAssets.ToString('0.000'))|$($compactOutcome.UnflooredEquity.ToString('0.000'))|$($compactOutcome.PerShare.ToString('0.00'))|$($compactOutcome.RateValues['0.0818'].ToString('0.00'))|$($compactOutcome.RateValues['0.1018'].ToString('0.00'))|$(($compactOutcome.TerminalReinvestmentRate*100).ToString('0.00'))|$(($compactOutcome.ImpliedRonic*100).ToString('0.00'))|$(($compactOutcome.BalanceSheetRonic*100).ToString('0.00'))|$($compactOutcome.PreFadeValuePerShare.ToString('0.00'))"
}

"PARTITION OUTPUT"
$successConcentration = @(60,50,40,32,25,22,20,18,16,15)
$failedConcentration = @(68,72,75,78,80,82,84,85,85,85)
foreach($testOutcome in $outcomes){
    [decimal]$cumSI = 0
    [decimal]$cumSC = 0
    for($testIndex=0; $testIndex -lt 10; $testIndex++){
        $testRow=$testOutcome.Rows[$testIndex]
        $cumSI += $testRow.SIContribution
        $cumSC += $testRow.SCContribution
        [int]$combination=0
        [int]$distress=0
        if($testOutcome.Id -eq 'O1' -and $testIndex -ge 1){$combination=1}
        if($testOutcome.Id -eq 'O6' -and $testIndex -ge 2){$distress=1}
        [int]$renewal=0
        if(($testOutcome.Id -eq 'O2' -or $testOutcome.Id -eq 'O3') -and $testIndex -ge 3){$renewal=1}
        [int]$reuse=0
        [int]$payload=0
        if(($testOutcome.Id -eq 'O2' -or $testOutcome.Id -eq 'O4') -and $testIndex -ge 3){$reuse=1;$payload=1}
        [int]$customerB=$failedConcentration[$testIndex]
        if($testOutcome.Id -eq 'O1' -or $testOutcome.Id -eq 'O2' -or $testOutcome.Id -eq 'O3'){$customerB=$successConcentration[$testIndex]}
        [int]$cPass=-1
        [int]$oPass=-1
        if($testIndex -ge 4){
            $cPass=0
            if($renewal -eq 1 -and $testOutcome.Rows[3].SIContribution -gt 0 -and $testOutcome.Rows[4].SIContribution -gt 0 -and $cumSI -ge 0 -and $customerB -lt 50 -and $testOutcome.Rows[4].OwnerCash -gt 0){$cPass=1}
        }
        if($testIndex -ge 5){
            $oPass=0
            if($reuse -eq 1 -and $payload -eq 1 -and $testOutcome.Rows[4].SCContribution -gt 0 -and $testOutcome.Rows[5].SCContribution -gt 0 -and $cumSC -ge 0 -and $testOutcome.Rows[5].OwnerCash -gt 0){$oPass=1}
        }
        if($combination -eq 1 -or $distress -eq 1){$cPass=-1;$oPass=-1}
        "TEST|$($testOutcome.Id)|$($testIndex+1)|$combination|$distress|$renewal|$($testRow.SIContribution.ToString('0.0'))|$($cumSI.ToString('0.0'))|$customerB|$($testRow.OwnerCash.ToString('0.0'))|$cPass|$reuse|$payload|$($testRow.SCContribution.ToString('0.0'))|$($cumSC.ToString('0.0'))|$oPass"
    }
}
