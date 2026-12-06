Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NBIS Stage 3 model. Currency is USD millions except per-share values and ratios.
# Known arithmetic test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

# Constants and opening balances
$valuationDate = [datetime]'2026-11-11'
$treasury10Y = [decimal]0.0498
$impliedERP = [decimal]0.0441
$r = $treasury10Y + $impliedERP
$taxRate = [decimal]0.258
$shares = [decimal]314.955245
$excessCash = [decimal]7042.1
$nonMarketableInvestments = [decimal]1606.7
$equityMethodInvestments = [decimal]13.8
$excessAssets = $excessCash + $nonMarketableInvestments + $equityMethodInvestments

$latestDebt = [decimal]46.7 + [decimal]8499.0
$latestCommonEquity = [decimal]10339.5
$latestInvestedCapital = $latestDebt + $latestCommonEquity - $excessAssets
$L = $latestDebt / $latestInvestedCapital

# Valuation-date pro forma carrying debt: June carrying debt less estimated carrying
# value of exchanged June notes, plus the $5.68bn approximate net August proceeds.
$exchanged2029Carrying = [decimal]504.1 * ([decimal]400.0 / [decimal]587.5)
$exchanged2031Carrying = [decimal]498.4 * ([decimal]400.0 / [decimal]612.5)
$openingDebt = [decimal]8499.0 - $exchanged2029Carrying - $exchanged2031Carrying + [decimal]5680.0
$openingInvestedCapital = $latestInvestedCapital + ($openingDebt - $latestDebt)
$openingNWC = [decimal]-5761.7

$periodDates = 1..10 | ForEach-Object { $valuationDate.AddYears($_).ToString('yyyy-MM-dd') }
$scheduledMW = @([decimal]600,[decimal]1100,[decimal]1700,[decimal]2500,[decimal]3800,[decimal]4300,[decimal]4700,[decimal]5000,[decimal]5200,[decimal]5400)
$avrideRevenue = @([decimal]20,[decimal]50,[decimal]100,[decimal]175,[decimal]250,[decimal]325,[decimal]400,[decimal]475,[decimal]550,[decimal]625)
$tripleTenRevenue = @([decimal]50,[decimal]60,[decimal]70,[decimal]80,[decimal]90,[decimal]100,[decimal]110,[decimal]120,[decimal]130,[decimal]140)
$eliminationRate = [decimal]0.007

function DArray([double[]]$v) { return @($v | ForEach-Object { [decimal]$_ }) }

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Platform scale'; Probability=[decimal]0.18; G=[decimal]0.038; LenderShare=$L
        OwnedMW=DArray @(500,800,1100,1400,1600,1700,1750,1800,1850,1900)
        PartnerMW=DArray @(100,300,700,1200,1700,2200,2700,3100,3400,3700)
        RevenuePerOwnedMW=DArray @(15.0,15.0,14.5,14.0,13.0,12.0,11.5,11.0,10.5,10.0)
        PlatformRevenue=DArray @(500,1400,3000,5500,8500,11500,14500,17000,19000,21000)
        EBITMargin=DArray @(0.02,0.08,0.15,0.27,0.32,0.36,0.36,0.35,0.33,0.31)
        DA=DArray @(4000,6500,9000,11000,12000,12000,11500,10500,9500,9000)
        Capex=DArray @(15000,14000,13000,11000,10000,8000,7500,7000,7000,7000)
        EndNWC=DArray @(-8000,-8000,-7000,-5000,-3000,-1000,0,1000,2000,3000)
        InterestRate=DArray @(0.055,0.0575,0.060,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
        SBCMargin=DArray @(0.08,0.06,0.05,0.04,0.035,0.03,0.025,0.025,0.025,0.025)
        ContractShare=DArray @(0.78,0.72,0.66,0.60,0.54,0.50,0.48,0.46,0.44,0.42)
        MaxCustomer=DArray @(0.26,0.23,0.19,0.16,0.14,0.13,0.12,0.11,0.10,0.10)
        MultiTenant=DArray @(0.32,0.38,0.45,0.51,0.56,0.60,0.63,0.65,0.67,0.68)
        RefundShare=DArray @(0.00,0.01,0.01,0.01,0.02,0.02,0.02,0.02,0.02,0.02)
    },
    [pscustomobject]@{
        ID='O2'; Name='Contracted scale'; Probability=[decimal]0.42; G=[decimal]0.038; LenderShare=$L
        OwnedMW=DArray @(570,1050,1650,2400,3650,4150,4550,4850,5050,5250)
        PartnerMW=DArray @(0,0,0,0,0,0,0,0,0,0)
        RevenuePerOwnedMW=DArray @(14.5,13.5,12.0,10.5,8.3,7.8,7.3,6.9,6.6,6.46)
        PlatformRevenue=DArray @(100,200,300,400,500,600,700,800,900,1000)
        EBITMargin=DArray @(0.04,0.08,0.12,0.16,0.18,0.20,0.20,0.20,0.20,0.20)
        DA=DArray @(4000,7000,10000,12000,13000,14000,14000,13000,12000,11500)
        Capex=DArray @(16000,15000,14000,13000,12000,11000,11000,11000,11000,11000)
        EndNWC=DArray @(-9000,-10000,-9000,-7000,-5000,-3000,-1000,0,1000,2000)
        InterestRate=DArray @(0.055,0.0575,0.060,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
        SBCMargin=DArray @(0.08,0.06,0.05,0.04,0.035,0.03,0.025,0.025,0.025,0.025)
        ContractShare=DArray @(0.86,0.84,0.82,0.80,0.78,0.75,0.72,0.70,0.68,0.65)
        MaxCustomer=DArray @(0.26,0.24,0.22,0.20,0.19,0.18,0.17,0.17,0.16,0.16)
        MultiTenant=DArray @(0.28,0.30,0.32,0.34,0.36,0.38,0.40,0.42,0.44,0.46)
        RefundShare=DArray @(0.00,0.01,0.01,0.02,0.02,0.02,0.02,0.02,0.02,0.02)
    },
    [pscustomobject]@{
        ID='O3'; Name='Delivery drag'; Probability=[decimal]0.14; G=[decimal]0.020; LenderShare=[decimal]0.60
        OwnedMW=DArray @(400,700,1050,1500,2400,2800,3150,3400,3600,3800)
        PartnerMW=DArray @(0,0,0,0,0,0,0,0,0,0)
        RevenuePerOwnedMW=DArray @(15.0,14.0,13.0,12.0,11.0,10.5,10.0,9.5,9.0,8.5)
        PlatformRevenue=DArray @(50,100,150,200,250,300,350,400,450,500)
        EBITMargin=DArray @(-0.04,-0.02,0.02,0.08,0.10,0.10,0.11,0.11,0.11,0.11)
        DA=DArray @(3500,5500,7500,9000,10000,10500,10500,10500,10000,9500)
        Capex=DArray @(10000,8500,8000,7500,7500,8000,8000,8000,8000,8000)
        EndNWC=DArray @(-8000,-7000,-5000,-3000,-1000,0,1000,2000,3000,4000)
        InterestRate=DArray @(0.070,0.075,0.080,0.080,0.080,0.080,0.080,0.080,0.080,0.080)
        SBCMargin=DArray @(0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.03,0.03,0.03)
        ContractShare=DArray @(0.80,0.76,0.72,0.68,0.64,0.60,0.58,0.56,0.54,0.52)
        MaxCustomer=DArray @(0.28,0.28,0.27,0.26,0.24,0.22,0.20,0.19,0.18,0.18)
        MultiTenant=DArray @(0.25,0.27,0.30,0.32,0.35,0.38,0.40,0.42,0.44,0.45)
        RefundShare=DArray @(0.02,0.04,0.06,0.08,0.09,0.09,0.09,0.09,0.09,0.09)
    },
    [pscustomobject]@{
        ID='O4'; Name='Competitive squeeze'; Probability=[decimal]0.18; G=[decimal]0.000; LenderShare=$L
        OwnedMW=DArray @(560,1030,1600,2300,3500,4000,4400,4700,4900,5000)
        PartnerMW=DArray @(0,0,0,0,0,0,0,0,0,0)
        RevenuePerOwnedMW=DArray @(14.0,12.0,10.0,8.5,7.0,6.2,5.7,5.2,4.8,4.68)
        PlatformRevenue=DArray @(50,100,150,200,250,300,350,400,450,500)
        EBITMargin=DArray @(0.08,0.10,0.11,0.12,0.12,0.12,0.12,0.12,0.12,0.12)
        DA=DArray @(4000,6500,8500,10000,11000,11000,10500,10000,9500,9000)
        Capex=DArray @(15000,13000,11000,10000,9000,8500,8500,8500,8500,8500)
        EndNWC=DArray @(-7500,-7000,-6000,-4000,-2000,0,1000,2000,3000,4000)
        InterestRate=DArray @(0.060,0.065,0.070,0.075,0.075,0.075,0.075,0.075,0.075,0.075)
        SBCMargin=DArray @(0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.03,0.03,0.03)
        ContractShare=DArray @(0.74,0.68,0.60,0.52,0.46,0.42,0.40,0.38,0.36,0.34)
        MaxCustomer=DArray @(0.26,0.25,0.24,0.23,0.22,0.21,0.20,0.20,0.19,0.19)
        MultiTenant=DArray @(0.30,0.32,0.34,0.36,0.38,0.40,0.42,0.44,0.46,0.48)
        RefundShare=DArray @(0.00,0.01,0.01,0.02,0.02,0.02,0.02,0.02,0.02,0.02)
    }
)

function Get-DiscountFactors([decimal]$rate) {
    $f = [decimal]1
    $out = @()
    foreach ($t in 1..10) {
        $f = $f * ([decimal]1 + $rate)
        $out += ([decimal]1 / $f)
    }
    return $out
}

function Build-Outcome($o, [decimal]$discountRate, [bool]$zeroNetBorrowing) {
    $df = Get-DiscountFactors $discountRate
    $rows = @()
    $debt = $openingDebt
    $ic = $openingInvestedCapital
    $nwc = $openingNWC
    $pvExplicit = [decimal]0
    foreach ($i in 0..9) {
        $ownedRevenue = $o.OwnedMW[$i] * $o.RevenuePerOwnedMW[$i]
        $aiRevenue = $ownedRevenue + $o.PlatformRevenue[$i]
        $grossSegmentRevenue = $aiRevenue + $avrideRevenue[$i] + $tripleTenRevenue[$i]
        $eliminations = -$grossSegmentRevenue * $eliminationRate
        $revenue = $grossSegmentRevenue + $eliminations
        $ebit = $revenue * $o.EBITMargin[$i]
        $interest = $debt * $o.InterestRate[$i]
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $wcInvestment = $o.EndNWC[$i] - $nwc
        $netInvestment = $o.Capex[$i] - $o.DA[$i] + $wcInvestment
        $netBorrowing = if ($zeroNetBorrowing) { [decimal]0 } else { $o.LenderShare * $netInvestment }
        $ownerCash = $netIncome + $o.DA[$i] - $o.Capex[$i] - $wcInvestment + $netBorrowing
        $endDebt = $debt + $netBorrowing
        $endIC = $ic + $netInvestment
        $pv = $ownerCash * $df[$i]
        $pvExplicit += $pv
        $platformShare = if ($aiRevenue -ne 0) { $o.PlatformRevenue[$i] / $aiRevenue } else { [decimal]0 }
        $deliveryRatio = ($o.OwnedMW[$i] + $o.PartnerMW[$i]) / $scheduledMW[$i]
        $rows += [pscustomobject]@{
            Period=$i+1; Date=$periodDates[$i]; OwnedMW=$o.OwnedMW[$i]; PartnerMW=$o.PartnerMW[$i]
            AcceptedMW=$o.OwnedMW[$i]+$o.PartnerMW[$i]; ScheduledMW=$scheduledMW[$i]; DeliveryRatio=$deliveryRatio
            OwnedCloudRevenue=$ownedRevenue; PlatformRevenue=$o.PlatformRevenue[$i]; AIRevenue=$aiRevenue
            AvrideRevenue=$avrideRevenue[$i]; TripleTenRevenue=$tripleTenRevenue[$i]; Eliminations=$eliminations; Revenue=$revenue
            EBITMargin=$o.EBITMargin[$i]; EBIT=$ebit; SBC=$revenue*$o.SBCMargin[$i]; Interest=$interest
            Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; DA=$o.DA[$i]; Capex=$o.Capex[$i]
            BeginNWC=$nwc; EndNWC=$o.EndNWC[$i]; WCInvestment=$wcInvestment; OtherReinvestment=[decimal]0
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue
            BeginDebt=$debt; EndDebt=$endDebt; BeginIC=$ic; EndIC=$endIC; PV=$pv
            PlatformShare=$platformShare; ContractShare=$o.ContractShare[$i]; MaxCustomer=$o.MaxCustomer[$i]
            MultiTenant=$o.MultiTenant[$i]; RefundShare=$o.RefundShare[$i]
        }
        $debt = $endDebt
        $ic = $endIC
        $nwc = $o.EndNWC[$i]
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $o.G)
    $p10NOPAT = $last.EBIT * ([decimal]1 - $taxRate)
    $p10RONIC = if ($last.BeginIC -gt 0) { $p10NOPAT / $last.BeginIC } else { [decimal]0 }
    $terminalRONIC = if ($p10RONIC -gt $r) { $r } else { $p10RONIC }
    if ($terminalRONIC -le 0) { $terminalRONIC = $r }
    $terminalNOPAT = $terminalRONIC * $last.EndIC
    $terminalEBIT = $terminalNOPAT / ([decimal]1 - $taxRate)
    $terminalMargin = $terminalEBIT / $terminalRevenue
    $terminalReinvestmentRate = if ($terminalRONIC -ne 0) { $o.G / $terminalRONIC } else { [decimal]0 }
    $terminalNetInvestment = $terminalNOPAT * $terminalReinvestmentRate
    $terminalDA = $last.DA * ([decimal]1 + $o.G)
    $terminalDeltaRevenue = $terminalRevenue - $last.Revenue
    $terminalWCInvestment = if ($last.Revenue -ne 0) { ($last.EndNWC / $last.Revenue) * $terminalDeltaRevenue } else { [decimal]0 }
    $terminalCapex = $terminalDA + $terminalNetInvestment - $terminalWCInvestment
    $terminalInterest = $last.EndDebt * $o.InterestRate[-1]
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { [decimal]0 }
    $terminalNI = $terminalPretax - $terminalTax
    $terminalBorrowing = if ($zeroNetBorrowing) { [decimal]0 } else { $o.LenderShare * $terminalNetInvestment }
    $terminalOwnerCash = $terminalNI - $terminalNetInvestment + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($discountRate - $o.G)
    $pvTerminal = $terminalValue * $df[-1]
    $unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }

    # Hold P10 operating ratios in the terminal year as the requested pre-fade sensitivity.
    $preFadeEBIT = $terminalRevenue * $last.EBITMargin
    $preFadePretax = $preFadeEBIT - $terminalInterest
    $preFadeTax = if ($preFadePretax -gt 0) { $preFadePretax * $taxRate } else { [decimal]0 }
    $preFadeNI = $preFadePretax - $preFadeTax
    $preFadeDA = $terminalRevenue * ($last.DA / $last.Revenue)
    $preFadeCapex = $terminalRevenue * ($last.Capex / $last.Revenue)
    $preFadeNetInvestment = $preFadeCapex - $preFadeDA + $terminalWCInvestment
    $preFadeBorrowing = if ($zeroNetBorrowing) { [decimal]0 } else { $o.LenderShare * $preFadeNetInvestment }
    $preFadeOwnerCash = $preFadeNI - $preFadeNetInvestment + $preFadeBorrowing
    $preFadeTV = $preFadeOwnerCash / ($discountRate - $o.G)
    $preFadeEquity = $pvExplicit + ($preFadeTV * $df[-1]) + $excessAssets
    $preFadePerShare = if ($preFadeEquity -gt 0) { $preFadeEquity/$shares } else { [decimal]0 }

    return [pscustomobject]@{
        Outcome=$o; Rows=$rows; PVExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT
        TerminalMargin=$terminalMargin; TerminalNOPAT=$terminalNOPAT; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex
        TerminalWCInvestment=$terminalWCInvestment; TerminalNetInvestment=$terminalNetInvestment
        TerminalReinvestmentRate=$terminalReinvestmentRate; TerminalRONIC=$terminalRONIC
        TerminalBSRONIC=$terminalNOPAT/$last.EndIC; TerminalNI=$terminalNI; TerminalBorrowing=$terminalBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$equity/$shares
        PreFadePerShare=$preFadePerShare
    }
}

function Get-RateSensitivity($o, [decimal]$rate) {
    return (Build-Outcome $o $rate $false).PerShare
}

$models = @()
foreach ($o in $outcomes) {
    $base = Build-Outcome $o $r $false
    $zero = Build-Outcome $o $r $true
    $models += [pscustomobject]@{
        ID=$o.ID; Base=$base; ZeroBorrow=$zero
        Minus100bp=Get-RateSensitivity $o ($r-[decimal]0.01)
        Plus100bp=Get-RateSensitivity $o ($r+[decimal]0.01)
    }
}

# O5 is a restructuring mechanism: two pre-event years and zero common recovery.
$o5P1Revenue=[decimal]6000
$o5P1EBIT=-$o5P1Revenue*[decimal]0.10
$o5P1Interest=$openingDebt*[decimal]0.085
$o5P1NI=$o5P1EBIT-$o5P1Interest
$o5P1DA=[decimal]3000
$o5P1Capex=[decimal]10000
$o5P1WC=[decimal]2500
$o5P1Borrow=[decimal]1000
$o5P1OCF=$o5P1NI+$o5P1DA-$o5P1Capex-$o5P1WC+$o5P1Borrow
$o5P2Revenue=[decimal]3500
$o5P2EBIT=-$o5P2Revenue*[decimal]0.20
$o5P2Interest=($openingDebt+$o5P1Borrow)*[decimal]0.10
$o5P2NI=$o5P2EBIT-$o5P2Interest
$o5P2DA=[decimal]2500
$o5P2Capex=[decimal]5000
$o5P2WC=[decimal]3000
$o5P2Borrow=[decimal]0
$o5P2OCF=$o5P2NI+$o5P2DA-$o5P2Capex-$o5P2WC+$o5P2Borrow
$dfBase=Get-DiscountFactors $r
$o5PV=$o5P1OCF*$dfBase[0]+$o5P2OCF*$dfBase[1]
$o5Unfloored=$o5PV+$excessAssets
$o5Equity=if($o5Unfloored -gt 0){$o5Unfloored}else{[decimal]0}
$o5PerShare=$o5Equity/$shares

$weighted=[decimal]0
foreach($m in $models){$weighted += $m.Base.Outcome.Probability*$m.Base.PerShare}
$weighted += [decimal]0.08*$o5PerShare

Write-Output ('KNOWN_TEST={0}' -f $known)
Write-Output ('CONSTANTS r={0:P4}; Treasury={1:P2}; ERP={2:P2}; excess={3:N1}; shares={4:N6}; IC={5:N1}; L={6:P4}; openingDebt={7:N1}; openingIC={8:N1}' -f $r,$treasury10Y,$impliedERP,$excessAssets,$shares,$latestInvestedCapital,$L,$openingDebt,$openingInvestedCapital)
foreach($m in $models){
    $b=$m.Base
    $rev15=[decimal]0; $ocf15=[decimal]0; $rev610=[decimal]0; $ocf610=[decimal]0
    foreach($i in 0..4){$rev15+=$b.Rows[$i].Revenue;$ocf15+=$b.Rows[$i].OwnerCash}
    foreach($i in 5..9){$rev610+=$b.Rows[$i].Revenue;$ocf610+=$b.Rows[$i].OwnerCash}
    Write-Output ('VALUE {0} {1}: explicitPV={2:N1}; terminalOCF={3:N1}; terminalPV={4:N1}; unfloored={5:N1}; perShare={6:N2}; noBorrow={7:N2}; -100bp={8:N2}; +100bp={9:N2}; prefade={10:N2}' -f $m.ID,$b.Outcome.Name,$b.PVExplicit,$b.TerminalOwnerCash,$b.PVTerminal,$b.UnflooredEquity,$b.PerShare,$m.ZeroBorrow.PerShare,$m.Minus100bp,$m.Plus100bp,$b.PreFadePerShare)
    Write-Output ('CUMULATIVE {0}: P1-P5 OCFmargin={1:P2}; P6-P10 OCFmargin={2:P2}' -f $m.ID,($ocf15/$rev15),($ocf610/$rev610))
    Write-Output ('TERMINAL {0}: revenue={1:N1}; margin={2:P2}; DA={3:N1}; capex={4:N1}; WC={5:N1}; reinvest={6:N1}; reinvestRate={7:P2}; RONIC={8:P2}; BS_RONIC={9:P2}' -f $m.ID,$b.TerminalRevenue,$b.TerminalMargin,$b.TerminalDA,$b.TerminalCapex,$b.TerminalWCInvestment,$b.TerminalNetInvestment,$b.TerminalReinvestmentRate,$b.TerminalRONIC,$b.TerminalBSRONIC)
    $b.Rows | ForEach-Object {
        Write-Output ('ROW {0} P{1} {2}: ownMW={3:N0}; partnerMW={4:N0}; AIrev={5:N1}; Avride={6:N1}; TT={7:N1}; rev={8:N1}; EBITm={9:P2}; interest={10:N1}; tax={11:N1}; NI={12:N1}; DA={13:N1}; capex={14:N1}; WC={15:N1}; borrow={16:N1}; OCF={17:N1}; debt={18:N1}; IC={19:N1}; PV={20:N1}' -f $m.ID,$_.Period,$_.Date,$_.OwnedMW,$_.PartnerMW,$_.AIRevenue,$_.AvrideRevenue,$_.TripleTenRevenue,$_.Revenue,$_.EBITMargin,$_.Interest,$_.Tax,$_.NetIncome,$_.DA,$_.Capex,$_.WCInvestment,$_.NetBorrowing,$_.OwnerCash,$_.EndDebt,$_.EndIC,$_.PV)
    }
    foreach($i in 0..9){
        $row=$b.Rows[$i]
        if($i -eq 0){
            $ocf24=$row.OwnerCashMargin
            $nb24=$row.NetBorrowing/$row.Revenue
        } else {
            $ocf24=($b.Rows[$i-1].OwnerCash+$row.OwnerCash)/($b.Rows[$i-1].Revenue+$row.Revenue)
            $nb24=($b.Rows[$i-1].NetBorrowing+$row.NetBorrowing)/($b.Rows[$i-1].Revenue+$row.Revenue)
        }
        $deliveryPass=if(($row.DeliveryRatio -ge [decimal]0.70) -and ($row.RefundShare -lt [decimal]0.10)){1}else{0}
        $o1Pass=if(($i -ge 4) -and ($row.PlatformShare -ge [decimal]0.25) -and ($row.MaxCustomer -le [decimal]0.15) -and ($row.MultiTenant -ge [decimal]0.50) -and ($ocf24 -ge [decimal]0.15) -and ($nb24 -le [decimal]0.05)){1}else{0}
        $p5=$b.Rows[4]
        $growthPass=if(($b.Rows[9].AcceptedMW -gt $p5.AcceptedMW) -and ($b.Rows[9].AIRevenue -gt $p5.AIRevenue)){1}else{0}
        $o2Pass=if(($i -ge 4) -and ($row.ContractShare -ge [decimal]0.50) -and ($ocf24 -ge [decimal]0.05) -and ($growthPass -eq 1)){1}else{0}
        Write-Output ('TEST {0} P{1}: noDistress=1; delivered={2:P1}; refund={3:P1}; deliveryPass={4}; platform={5:P1}; maxCust={6:P1}; multi={7:P1}; OCF24={8:P1}; NB24={9:P1}; O1Pass={10}; LTcontract={11:P1}; growthP10vsP5={12}; O2Pass={13}' -f $m.ID,$row.Period,$row.DeliveryRatio,$row.RefundShare,$deliveryPass,$row.PlatformShare,$row.MaxCustomer,$row.MultiTenant,$ocf24,$nb24,$o1Pass,$row.ContractShare,$growthPass,$o2Pass)
    }
}
Write-Output ('O5 P1 OCF={0:N1}; P2 OCF={1:N1}; PV={2:N1}; excess={3:N1}; unfloored={4:N1}; perShare={5:N2}' -f $o5P1OCF,$o5P2OCF,$o5PV,$excessAssets,$o5Unfloored,$o5PerShare)
Write-Output ('WEIGHTED_PER_SHARE={0:N2}' -f $weighted)
