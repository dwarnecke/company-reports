$ErrorActionPreference = 'Stop'

# FICO model-stage DCF. All monetary amounts are USD millions except per-share values.
# Core sources: FY2026 Form 10-K, Q4 FY2026 investor presentation and transcript.

[decimal]$treasury10Y = 0.0488       # U.S. Treasury, 2026-11-09
[decimal]$impliedERP = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$r = $treasury10Y + $impliedERP
[decimal]$shares = 21.684871
[decimal]$excessCash = 67.599
[decimal]$saleReceivableAfterTax = 36.424
[decimal]$excessAssets = $excessCash + $saleReceivableAfterTax
[decimal]$minimumOperatingCash = 150.000
[decimal]$faceDebt = 5285.000
[decimal]$taxRate = 0.26
[decimal]$inflation = 0.02

# FY2026 income and segment starting points.
[decimal]$baseScoresRevenue = 1652.222
[decimal]$baseSoftwareProductRevenue = 808.118
[decimal]$baseServicesRevenue = 74.533
[decimal]$basePlatformARR = 452.600
[decimal]$baseLegacyARR = 398.300
[decimal]$baseTotalSoftwareARR = $basePlatformARR + $baseLegacyARR
[decimal]$basePlatformRevenue = $baseSoftwareProductRevenue * $basePlatformARR / $baseTotalSoftwareARR
[decimal]$baseLegacyRevenue = $baseSoftwareProductRevenue - $basePlatformRevenue
[decimal]$baseRevenue = $baseScoresRevenue + $baseSoftwareProductRevenue + $baseServicesRevenue
[decimal]$baseOwnerCashBeforeBorrowing = 865.211

# Operating balance sheet at 2026-09-30. The non-operating sale receivable, excess cash,
# litigation accrual, interest payable and marketable securities are excluded.
[decimal]$accountsReceivable = 602.946
[decimal]$otherOperatingCurrentAssets = 43.199
[decimal]$accountsPayable = 34.672
[decimal]$accruedCompensation = 122.267
[decimal]$otherOperatingAccruedLiabilities = 85.912
[decimal]$deferredRevenue = 222.074
[decimal]$openingNWC = $accountsReceivable + $otherOperatingCurrentAssets - $accountsPayable - $accruedCompensation - $otherOperatingAccruedLiabilities - $deferredRevenue
[decimal]$openingNetPPE = 97.142
[decimal]$netOtherOperatingAssets = (26.418 + 791.867 + 95.663 + 100.547) - (18.816 + 88.119)
[decimal]$openingInvestedCapital = $minimumOperatingCash + $openingNWC + $openingNetPPE + $netOtherOperatingAssets
[decimal]$L = $faceDebt / $openingInvestedCapital

function D([string[]]$values) {
    $result = @()
    foreach ($value in $values) { $result += [decimal]$value }
    return ,$result
}

function Pct([decimal]$value) { return [decimal]100 * $value }

$configs = [ordered]@{}

$configs['O1'] = @{
    Name='Direct expansion'; Probability=[decimal]0.18; G=[decimal]0.03
    ScoreVol=D @('0.00','0.03','0.05','0.04','0.03','0.025','0.02','0.015','0.015','0.015')
    ScorePrice=D @('0.05','0.06','0.06','0.05','0.04','0.035','0.03','0.025','0.02','0.015')
    PlatformGrowth=D @('0.35','0.30','0.25','0.20','0.18','0.15','0.12','0.10','0.08','0.05')
    LegacyGrowth=D @('-0.18','-0.15','-0.12','-0.10','-0.08','-0.06','-0.04','-0.03','-0.02','-0.01')
    ServicesGrowth=D @('-0.20','-0.10','-0.05','0.00','0.02','0.02','0.02','0.02','0.02','0.02')
    ScoreMargin=D @('0.90','0.905','0.91','0.91','0.91','0.905','0.90','0.895','0.89','0.885')
    SoftwareMargin=D @('0.30','0.32','0.34','0.36','0.38','0.39','0.40','0.40','0.39','0.38')
    CorpRatio=D @('0.145','0.14','0.135','0.13','0.125','0.12','0.12','0.12','0.115','0.11')
    DARatio=D @('0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007')
    CapexRatio=D @('0.018','0.019','0.019','0.018','0.017','0.016','0.015','0.015','0.015','0.015')
    NWCRatio=D @('0.070','0.068','0.066','0.064','0.062','0.061','0.060','0.060','0.060','0.060')
    SBCRatio=D @('0.070','0.067','0.064','0.061','0.058','0.056','0.054','0.052','0.050','0.050')
    InterestRate=D @('0.0564','0.058','0.059','0.060','0.060','0.060','0.060','0.060','0.060','0.060')
    FicoShare=D @('0.65','0.70','0.75','0.78','0.80','0.81','0.82','0.83','0.84','0.85')
    DirectEnabled=@(0,0,1,1,1,1,1,1,1,1)
}

$configs['O2'] = @{
    Name='Contracted durability'; Probability=[decimal]0.44; G=[decimal]0.03
    ScoreVol=D @('-0.04','0.00','0.01','0.01','0.015','0.015','0.015','0.01','0.01','0.01')
    ScorePrice=D @('0.02','0.02','0.025','0.025','0.025','0.02','0.02','0.02','0.015','0.015')
    PlatformGrowth=D @('0.25','0.22','0.18','0.15','0.12','0.10','0.08','0.07','0.06','0.04')
    LegacyGrowth=D @('-0.18','-0.15','-0.12','-0.10','-0.08','-0.06','-0.04','-0.03','-0.02','-0.01')
    ServicesGrowth=D @('-0.25','-0.10','-0.05','0.00','0.02','0.02','0.02','0.02','0.02','0.02')
    ScoreMargin=D @('0.89','0.885','0.88','0.875','0.87','0.87','0.865','0.865','0.86','0.86')
    SoftwareMargin=D @('0.29','0.31','0.33','0.35','0.36','0.36','0.36','0.35','0.35','0.34')
    CorpRatio=D @('0.15','0.145','0.14','0.135','0.13','0.128','0.126','0.125','0.125','0.125')
    DARatio=D @('0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007')
    CapexRatio=D @('0.017','0.017','0.017','0.016','0.016','0.015','0.015','0.014','0.014','0.014')
    NWCRatio=D @('0.072','0.071','0.070','0.069','0.068','0.067','0.066','0.065','0.065','0.065')
    SBCRatio=D @('0.072','0.070','0.068','0.065','0.062','0.060','0.058','0.056','0.055','0.055')
    InterestRate=D @('0.0564','0.059','0.061','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625')
    FicoShare=D @('0.62','0.59','0.58','0.57','0.56','0.55','0.54','0.53','0.52','0.52')
    DirectEnabled=@(0,0,0,0,0,0,0,0,0,0)
}

$configs['O3'] = @{
    Name='Software pivot'; Probability=[decimal]0.18; G=[decimal]0.03
    ScoreVol=D @('-0.10','-0.12','-0.10','-0.08','-0.05','-0.02','0.00','0.00','0.005','0.005')
    ScorePrice=D @('-0.02','-0.03','-0.02','0.00','0.01','0.01','0.01','0.01','0.01','0.01')
    PlatformGrowth=D @('0.40','0.35','0.30','0.25','0.22','0.18','0.15','0.12','0.09','0.05')
    LegacyGrowth=D @('-0.20','-0.18','-0.15','-0.12','-0.10','-0.08','-0.06','-0.05','-0.04','-0.02')
    ServicesGrowth=D @('-0.30','-0.15','-0.10','-0.05','0.00','0.01','0.01','0.01','0.01','0.01')
    ScoreMargin=D @('0.87','0.84','0.82','0.80','0.78','0.76','0.75','0.74','0.73','0.72')
    SoftwareMargin=D @('0.30','0.33','0.36','0.39','0.42','0.44','0.45','0.46','0.48','0.51')
    CorpRatio=D @('0.15','0.145','0.14','0.13','0.12','0.115','0.11','0.11','0.11','0.105')
    DARatio=D @('0.008','0.008','0.009','0.009','0.010','0.010','0.010','0.010','0.010','0.010')
    CapexRatio=D @('0.022','0.023','0.023','0.022','0.021','0.020','0.019','0.018','0.017','0.016')
    NWCRatio=D @('0.080','0.080','0.079','0.078','0.076','0.074','0.072','0.070','0.070','0.070')
    SBCRatio=D @('0.075','0.075','0.073','0.070','0.067','0.064','0.060','0.058','0.056','0.055')
    InterestRate=D @('0.0564','0.061','0.064','0.066','0.067','0.068','0.068','0.068','0.068','0.068')
    FicoShare=D @('0.55','0.45','0.38','0.32','0.28','0.25','0.22','0.20','0.18','0.15')
    DirectEnabled=@(0,0,0,0,0,0,0,0,0,0)
}

$configs['O4'] = @{
    Name='Core erosion'; Probability=[decimal]0.17; G=[decimal]0.02
    ScoreVol=D @('-0.15','-0.18','-0.15','-0.10','-0.08','-0.03','0.00','0.00','0.01','0.00')
    ScorePrice=D @('-0.08','-0.10','-0.08','-0.05','-0.03','0.00','0.01','0.01','0.01','0.01')
    PlatformGrowth=D @('0.15','0.10','0.08','0.06','0.05','0.04','0.03','0.03','0.025','0.02')
    LegacyGrowth=D @('-0.22','-0.20','-0.18','-0.15','-0.12','-0.10','-0.08','-0.06','-0.05','-0.03')
    ServicesGrowth=D @('-0.35','-0.20','-0.10','-0.05','0.00','0.00','0.00','0.00','0.00','0.00')
    ScoreMargin=D @('0.85','0.82','0.78','0.76','0.74','0.72','0.71','0.70','0.70','0.70')
    SoftwareMargin=D @('0.24','0.24','0.25','0.27','0.29','0.31','0.33','0.34','0.35','0.36')
    CorpRatio=D @('0.17','0.17','0.16','0.15','0.145','0.14','0.135','0.13','0.13','0.13')
    DARatio=D @('0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007')
    CapexRatio=D @('0.012','0.012','0.011','0.011','0.010','0.010','0.010','0.010','0.010','0.010')
    NWCRatio=D @('0.090','0.092','0.092','0.090','0.088','0.086','0.084','0.082','0.081','0.080')
    SBCRatio=D @('0.080','0.085','0.085','0.080','0.075','0.070','0.065','0.060','0.058','0.055')
    InterestRate=D @('0.060','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625')
    FicoShare=D @('0.50','0.35','0.25','0.18','0.15','0.12','0.10','0.08','0.07','0.05')
    DirectEnabled=@(0,0,0,0,0,0,0,0,0,0)
}

function Clone-ConfigForPreFade($config) {
    $copy = @{}
    foreach ($key in $config.Keys) { $copy[$key] = $config[$key] }
    $arrayKeys = @('ScoreVol','ScorePrice','PlatformGrowth','LegacyGrowth','ServicesGrowth','ScoreMargin','SoftwareMargin','CorpRatio','DARatio','CapexRatio','NWCRatio','SBCRatio','InterestRate')
    foreach ($key in $arrayKeys) {
        $array = @($config[$key])
        for ($i=5; $i -lt 10; $i++) { $array[$i] = $array[4] }
        $copy[$key] = $array
    }
    return $copy
}

function Build-Outcome($config, [decimal]$discountRate, [bool]$zeroBorrowing, [bool]$preFade) {
    if ($preFade) { $config = Clone-ConfigForPreFade $config }
    $rows = @()
    [decimal]$scores = $baseScoresRevenue
    [decimal]$platformRevenue = $basePlatformRevenue
    [decimal]$legacyRevenue = $baseLegacyRevenue
    [decimal]$servicesRevenue = $baseServicesRevenue
    [decimal]$platformARR = $basePlatformARR
    [decimal]$legacyARR = $baseLegacyARR
    [decimal]$openingDebt = $faceDebt
    [decimal]$priorNWC = $openingNWC
    [decimal]$priorNetPPE = $openingNetPPE
    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    [decimal]$inflationFactor = 1

    for ($i=0; $i -lt 10; $i++) {
        $scores = $scores * (1 + $config.ScoreVol[$i]) * (1 + $config.ScorePrice[$i])
        $platformRevenue = $platformRevenue * (1 + $config.PlatformGrowth[$i])
        $legacyRevenue = $legacyRevenue * (1 + $config.LegacyGrowth[$i])
        $servicesRevenue = $servicesRevenue * (1 + $config.ServicesGrowth[$i])
        $softwareRevenue = $platformRevenue + $legacyRevenue + $servicesRevenue
        $revenue = $scores + $softwareRevenue
        $scoreOI = $scores * $config.ScoreMargin[$i]
        $softwareOI = $softwareRevenue * $config.SoftwareMargin[$i]
        $corporateExpense = $revenue * $config.CorpRatio[$i]
        $operatingIncome = $scoreOI + $softwareOI - $corporateExpense
        $interest = $openingDebt * $config.InterestRate[$i]
        $pretax = $operatingIncome - $interest
        if ($pretax -gt 0) { $tax = $pretax * $taxRate } else { $tax = [decimal]0 }
        $netIncome = $pretax - $tax
        $da = $revenue * $config.DARatio[$i]
        $capex = $revenue * $config.CapexRatio[$i]
        $nwc = $revenue * $config.NWCRatio[$i]
        $wcInvestment = $nwc - $priorNWC
        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        if ($zeroBorrowing) { $netBorrowing = [decimal]0 } else { $netBorrowing = $L * $netInvestment }
        $ownerCashPreBorrow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        $ownerCash = $ownerCashPreBorrow + $netBorrowing
        $endingDebt = $openingDebt + $netBorrowing
        $netPPE = $priorNetPPE + $capex - $da
        $investedCapital = $minimumOperatingCash + $nwc + $netPPE + $netOtherOperatingAssets
        $operatingEquity = $investedCapital - $endingDebt
        $sbc = $revenue * $config.SBCRatio[$i]
        $nopat = $operatingIncome * (1 - $taxRate)
        $platformARR = $platformARR * (1 + $config.PlatformGrowth[$i])
        $legacyARR = $legacyARR * (1 + $config.LegacyGrowth[$i])
        $platformARRShare = $platformARR / ($platformARR + $legacyARR)
        $inflationFactor = $inflationFactor * (1 + $inflation)
        $realScoresIndex = ($scores / $inflationFactor) / $baseScoresRevenue
        $realOwnerCashIndex = ($ownerCashPreBorrow / $inflationFactor) / $baseOwnerCashBeforeBorrowing
        $discountFactor = $discountFactor * (1 + $discountRate)
        $pv = $ownerCash / $discountFactor
        $pvFlows += $pv
        $endDate = ([datetime]'2027-11-08').AddYears($i)
        $revenueGrowth = if ($i -eq 0) { $revenue / $baseRevenue - 1 } else { $revenue / $rows[$i-1].Revenue - 1 }

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$endDate.ToString('yyyy-MM-dd'); Scores=$scores; PlatformRevenue=$platformRevenue
            LegacyRevenue=$legacyRevenue; ServicesRevenue=$servicesRevenue; SoftwareRevenue=$softwareRevenue; Revenue=$revenue
            RevenueGrowth=$revenueGrowth; ScoreOI=$scoreOI; SoftwareOI=$softwareOI; CorporateExpense=$corporateExpense
            OperatingIncome=$operatingIncome; OperatingMargin=$operatingIncome/$revenue; Interest=$interest; Pretax=$pretax
            Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; NWC=$nwc; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashPreBorrow=$ownerCashPreBorrow; OwnerCash=$ownerCash; PV=$pv; NetPPE=$netPPE
            InvestedCapital=$investedCapital; Debt=$endingDebt; OperatingEquity=$operatingEquity; SBC=$sbc; NOPAT=$nopat
            PlatformARR=$platformARR; LegacyARR=$legacyARR; PlatformARRShare=$platformARRShare
            FicoShare=$config.FicoShare[$i]; DirectEnabled=$config.DirectEnabled[$i]
            RealScoresIndex=$realScoresIndex; RealOwnerCashIndex=$realOwnerCashIndex; Distress=0
        }
        $openingDebt = $endingDebt
        $priorNWC = $nwc
        $priorNetPPE = $netPPE
    }

    $last = $rows[9]
    $g = [decimal]$config.G
    $terminalScores = $last.Scores * (1 + $g)
    $terminalPlatform = $last.PlatformRevenue * (1 + $g)
    $terminalLegacy = $last.LegacyRevenue * (1 + $g)
    $terminalServices = $last.ServicesRevenue * (1 + $g)
    $terminalSoftware = $terminalPlatform + $terminalLegacy + $terminalServices
    $terminalRevenue = $terminalScores + $terminalSoftware
    $terminalScoreOI = $terminalScores * $config.ScoreMargin[9]
    $terminalSoftwareOI = $terminalSoftware * $config.SoftwareMargin[9]
    $terminalOperatingIncome = $terminalScoreOI + $terminalSoftwareOI - $terminalRevenue * $config.CorpRatio[9]
    $terminalInterest = $last.Debt * $config.InterestRate[9]
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $taxRate } else { $terminalTax = [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDA = $terminalRevenue * $config.DARatio[9]
    $terminalCapex = $terminalRevenue * $config.CapexRatio[9]
    $terminalNWC = $terminalRevenue * $config.NWCRatio[9]
    $terminalWCInvestment = $terminalNWC - $last.NWC
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment
    if ($zeroBorrowing) { $terminalNetBorrowing = [decimal]0 } else { $terminalNetBorrowing = $L * $terminalNetInvestment }
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($discountRate - $g)
    $pvTerminal = $terminalValue / $discountFactor
    $unflooredEquityValue = $pvFlows + $pvTerminal + $excessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { 0 }
    $perShare = $equityValue / $shares
    $terminalNOPAT = $terminalOperatingIncome * (1 - $taxRate)
    $terminalInvestedCapital = $minimumOperatingCash + $terminalNWC + ($last.NetPPE + $terminalCapex - $terminalDA) + $netOtherOperatingAssets
    $reinvestmentRate = $terminalNetInvestment / $terminalNOPAT
    $impliedRONIC = $g / $reinvestmentRate
    $balanceSheetRONIC = ($terminalNOPAT - $last.NOPAT) / ($terminalInvestedCapital - $last.InvestedCapital)

    return [pscustomobject]@{
        Rows=$rows; PVFlows=$pvFlows; TerminalRevenue=$terminalRevenue; TerminalOperatingIncome=$terminalOperatingIncome
        TerminalNetIncome=$terminalNetIncome; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex
        TerminalWCInvestment=$terminalWCInvestment; TerminalNetInvestment=$terminalNetInvestment
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue
        PVTerminal=$pvTerminal; UnflooredEquityValue=$unflooredEquityValue; EquityValue=[decimal]$equityValue; PerShare=$perShare
        TerminalNOPAT=$terminalNOPAT; TerminalInvestedCapital=$terminalInvestedCapital
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRONIC; BalanceSheetRONIC=$balanceSheetRONIC
    }
}

function Build-Distress([decimal]$discountRate) {
    $rows = @()
    [decimal]$debt = $faceDebt
    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    [decimal]$priorNWC = $openingNWC
    [decimal]$priorPPE = $openingNetPPE
    $revenues = D @('1832','1177')
    $scores = D @('1053','505')
    $platform = D @('451','451')
    $legacy = D @('284','199')
    $services = D @('44','22')
    $opMargins = D @('0.15','-0.065')
    $interestRates = D @('0.08','0.10')
    $nwcRatios = D @('0.118','0.15')
    $capexRatios = D @('0.01','0.005')
    $daRatios = D @('0.01','0.01')
    [decimal]$distressInflationFactor = 1
    for ($i=0; $i -lt 2; $i++) {
        $revenue=$revenues[$i]; $opIncome=$revenue*$opMargins[$i]; $interest=$debt*$interestRates[$i]
        $pretax=$opIncome-$interest; $tax=[decimal]0; $netIncome=$pretax
        $da=$revenue*$daRatios[$i]; $capex=$revenue*$capexRatios[$i]
        $nwc=$revenue*$nwcRatios[$i]; $wcInvestment=$nwc-$priorNWC
        $netInvestment=$capex-$da+$wcInvestment; $netBorrowing=[decimal]0
        $ownerCash=$netIncome+$da-$capex-$wcInvestment
        $netPPE=$priorPPE+$capex-$da
        $ic=$minimumOperatingCash+$nwc+$netPPE+$netOtherOperatingAssets
        $discountFactor=$discountFactor*(1+$discountRate); $pv=$ownerCash/$discountFactor; $pvFlows+=$pv
        $distressInflationFactor=$distressInflationFactor*(1+[decimal]0.02)
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=(([datetime]'2027-11-08').AddYears($i)).ToString('yyyy-MM-dd')
            Scores=$scores[$i]; PlatformRevenue=$platform[$i]; LegacyRevenue=$legacy[$i]; ServicesRevenue=$services[$i]
            SoftwareRevenue=$platform[$i]+$legacy[$i]+$services[$i]; Revenue=$revenue; RevenueGrowth=if($i-eq0){$revenue/$baseRevenue-1}else{$revenue/$revenues[$i-1]-1}
            ScoreOI=[decimal]0; SoftwareOI=[decimal]0; CorporateExpense=[decimal]0; OperatingIncome=$opIncome; OperatingMargin=$opMargins[$i]
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; NWC=$nwc
            WCInvestment=$wcInvestment; OtherReinvestment=[decimal]0; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashPreBorrow=$ownerCash; OwnerCash=$ownerCash; PV=$pv; NetPPE=$netPPE; InvestedCapital=$ic
            Debt=$debt; OperatingEquity=$ic-$debt; SBC=$revenue*[decimal]0.08; NOPAT=$opIncome*(1-$taxRate)
            PlatformARR=if($i-eq0){$basePlatformARR*[decimal]1.05}else{$basePlatformARR*[decimal]1.05}
            LegacyARR=if($i-eq0){$baseLegacyARR*[decimal]0.75}else{$baseLegacyARR*[decimal]0.525}
            PlatformARRShare=if($i-eq0){[decimal]0.614}else{[decimal]0.684}; FicoShare=if($i-eq0){[decimal]0.40}else{[decimal]0.20}
            DirectEnabled=0; RealScoresIndex=($scores[$i]/$distressInflationFactor)/$baseScoresRevenue
            RealOwnerCashIndex=($ownerCash/$distressInflationFactor)/$baseOwnerCashBeforeBorrowing; Distress=if($i-eq1){1}else{0}
        }
        $priorNWC=$nwc; $priorPPE=$netPPE
    }
    # Common recovery is zero; excess assets are added at valuation and then consumed by the negative owner flows.
    [decimal]$commonRecovery=0
    $unfloored=$pvFlows+$excessAssets+$commonRecovery
    [decimal]$floored=if($unfloored-gt0){$unfloored}else{0}
    return [pscustomobject]@{Rows=$rows; PVFlows=$pvFlows; PVTerminal=0; UnflooredEquityValue=$unfloored; EquityValue=$floored; PerShare=($floored/$shares); CommonRecovery=$commonRecovery}
}

Write-Output "Arithmetic control: 2 + 3 = $([decimal]2 + [decimal]3) (expected 5)"
Write-Output ('r = {0:N4} + {1:N4} = {2:N4}' -f $treasury10Y,$impliedERP,$r)
Write-Output ('Opening adjusted NWC {0:N3}; net other operating assets {1:N3}; invested capital {2:N3}; debt {3:N3}; L {4:N6}' -f $openingNWC,$netOtherOperatingAssets,$openingInvestedCapital,$faceDebt,$L)
Write-Output ('Shares {0:N6}; excess assets {1:N3}' -f $shares,$excessAssets)

$results = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $config=$configs[$id]
    $main=Build-Outcome $config $r $false $false
    $zero=Build-Outcome $config $r $true $false
    $lowRate=Build-Outcome $config ($r-[decimal]0.01) $false $false
    $highRate=Build-Outcome $config ($r+[decimal]0.01) $false $false
    $preFade=Build-Outcome $config $r $false $true
    $results[$id]=[pscustomobject]@{Main=$main;Zero=$zero;LowRate=$lowRate;HighRate=$highRate;PreFade=$preFade}
}
$distress=Build-Distress $r
$results['O5']=[pscustomobject]@{Main=$distress;Zero=$distress;LowRate=(Build-Distress ($r-[decimal]0.01));HighRate=(Build-Distress ($r+[decimal]0.01));PreFade=$distress}

foreach ($id in @('O1','O2','O3','O4','O5')) {
    $name=if($id-eq'O5'){'Financing distress'}else{$configs[$id].Name}
    $res=$results[$id]
    Write-Output ''
    Write-Output ("===== {0} {1} =====" -f $id,$name)
    Write-Output 'Income schedule:'
    Write-Output 'P | End | Scores | Platform | Legacy | Services | Revenue | Growth | OpInc | OpMargin | Interest | Tax | NetIncome'
    foreach($x in $res.Main.Rows){
        Write-Output ('{0} | {1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1}% | {8:N1} | {9:N1}% | {10:N1} | {11:N1} | {12:N1}' -f $x.Period,$x.EndDate,$x.Scores,$x.PlatformRevenue,$x.LegacyRevenue,$x.ServicesRevenue,$x.Revenue,(Pct $x.RevenueGrowth),$x.OperatingIncome,(Pct $x.OperatingMargin),$x.Interest,$x.Tax,$x.NetIncome)
    }
    Write-Output 'Owner-cash schedule:'
    Write-Output 'P | NetIncome | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | PV'
    foreach($x in $res.Main.Rows){
        Write-Output ('{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1}' -f $x.Period,$x.NetIncome,$x.DA,$x.Capex,$x.WCInvestment,$x.OtherReinvestment,$x.NetInvestment,$x.NetBorrowing,$x.OwnerCash,$x.PV)
    }
    Write-Output 'Operating balance sheet:'
    Write-Output 'P | NWC | Net PPE | Invested capital | Debt | Operating equity | SBC expense'
    foreach($x in $res.Main.Rows){
        Write-Output ('{0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1}' -f $x.Period,$x.NWC,$x.NetPPE,$x.InvestedCapital,$x.Debt,$x.OperatingEquity,$x.SBC)
    }
    Write-Output 'Partition variables:'
    Write-Output 'P | FICO GSE share | Direct enabled | Real Scores index | Real pre-borrow owner-cash index | Platform ARR share | Software OI / Scores OI | Distress'
    foreach($x in $res.Main.Rows){
        $oiRatio=if($x.ScoreOI-ne0){$x.SoftwareOI/$x.ScoreOI}else{[decimal]0}
        Write-Output ('{0} | {1:N1}% | {2} | {3:N3} | {4:N3} | {5:N1}% | {6:N3} | {7}' -f $x.Period,(Pct $x.FicoShare),$x.DirectEnabled,$x.RealScoresIndex,$x.RealOwnerCashIndex,(Pct $x.PlatformARRShare),$oiRatio,$x.Distress)
    }
    if($id-ne'O5'){
        $m=$res.Main
        Write-Output ('Terminal: Revenue {0:N1}; OpInc {1:N1}; NetIncome {2:N1}; D&A {3:N1}; Capex {4:N1}; WC investment {5:N1}; net investment {6:N1}; net borrowing {7:N1}; owner cash {8:N1}; terminal value {9:N1}' -f $m.TerminalRevenue,$m.TerminalOperatingIncome,$m.TerminalNetIncome,$m.TerminalDA,$m.TerminalCapex,$m.TerminalWCInvestment,$m.TerminalNetInvestment,$m.TerminalNetBorrowing,$m.TerminalOwnerCash,$m.TerminalValue)
        Write-Output ('Terminal reinvestment rate {0:N2}%; implied RONIC {1:N2}%; balance-sheet RONIC {2:N2}%' -f (Pct $m.ReinvestmentRate),(Pct $m.ImpliedRONIC),(Pct $m.BalanceSheetRONIC))
    }
    Write-Output ('Valuation: PV flows {0:N1}; PV terminal {1:N1}; excess assets {2:N1}; unfloored equity {3:N1}; per share {4:N2}' -f $res.Main.PVFlows,$res.Main.PVTerminal,$excessAssets,$res.Main.UnflooredEquityValue,$res.Main.PerShare)
    Write-Output ('Sensitivities per share: r-100bp {0:N2}; r+100bp {1:N2}; net borrowing zero {2:N2}; pre-fade ratios held {3:N2}' -f $res.LowRate.PerShare,$res.HighRate.PerShare,$res.Zero.PerShare,$res.PreFade.PerShare)
}

[decimal]$weightedValue=0
foreach($id in @('O1','O2','O3','O4')){$weightedValue += $configs[$id].Probability*$results[$id].Main.PerShare}
$weightedValue += [decimal]0.03*$results['O5'].Main.PerShare
Write-Output ''
Write-Output ('Probability-weighted scenario value per share: {0:N2}' -f $weightedValue)

# Period-1 audit and the explicit 365-day construction from valuation date.
[decimal]$q4RevenueAnnualized = [decimal]657.0 * 4
[decimal]$q4NormalizedOperatingMargin = ([decimal]657.0 - ([decimal]390.0 - [decimal]92.0)) / [decimal]657.0
[decimal]$q4CapexAnnualized = ([decimal]37.690 - [decimal]27.846) * 4
[decimal]$q4DAAnnualized = ([decimal]16.718 - [decimal]12.123) * 4
[decimal]$q4EffectiveTaxRate = [decimal]0.263
[decimal]$managementTaxTarget = [decimal]0.26
$components = @(
    [pscustomobject]@{Label='2026-11-09 to 2026-12-31';Days=[decimal]53},
    [pscustomobject]@{Label='FY27 Q2';Days=[decimal]90},
    [pscustomobject]@{Label='FY27 Q3';Days=[decimal]91},
    [pscustomobject]@{Label='FY27 Q4';Days=[decimal]92},
    [pscustomobject]@{Label='2027-10-01 to 2027-11-08';Days=[decimal]39}
)
Write-Output ''
Write-Output 'Period-1 run-rate audit:'
Write-Output 'ID | Revenue | delta vs Q4 annualized | Op margin | delta vs normalized Q4 | Capex | delta | D&A | delta | tax rate'
foreach($id in @('O1','O2','O3','O4','O5')){
    $p1=$results[$id].Main.Rows[0]
    $effectiveTax=if($p1.Pretax-gt0){$p1.Tax/$p1.Pretax}else{[decimal]0}
    Write-Output ('{0} | {1:N1} | {2:N1}% | {3:N1}% | {4:N1}% | {5:N1} | {6:N1}% | {7:N1} | {8:N1}% | {9:N1}%' -f $id,$p1.Revenue,(Pct($p1.Revenue/$q4RevenueAnnualized-1)),(Pct $p1.OperatingMargin),(Pct($p1.OperatingMargin/$q4NormalizedOperatingMargin-1)),$p1.Capex,(Pct($p1.Capex/$q4CapexAnnualized-1)),$p1.DA,(Pct($p1.DA/$q4DAAnnualized-1)),(Pct $effectiveTax))
}
Write-Output ('Run-rate inputs: revenue {0:N1}; normalized margin {1:N2}%; capex {2:N3}; D&A {3:N3}; Q4 tax rate {4:N1}%; management tax target {5:N1}%' -f $q4RevenueAnnualized,(Pct $q4NormalizedOperatingMargin),$q4CapexAnnualized,$q4DAAnnualized,(Pct $q4EffectiveTaxRate),(Pct $managementTaxTarget))

Write-Output ''
Write-Output 'Period-1 component construction (uniform daily accrual because no quarterly quantitative guidance was issued):'
foreach($id in @('O1','O2','O3','O4','O5')){
    $p1=$results[$id].Main.Rows[0]
    Write-Output ("$id | Component | Revenue | OpInc | Capex | D&A | Tax")
    foreach($component in $components){
        $weight=$component.Days/[decimal]365
        Write-Output ('{0} | {1} days | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1}' -f $component.Label,$component.Days,($p1.Revenue*$weight),($p1.OperatingIncome*$weight),($p1.Capex*$weight),($p1.DA*$weight),($p1.Tax*$weight))
    }
    Write-Output ('Total | 365 days | {0:N1} | {1:N1} | {2:N1} | {3:N1} | {4:N1}' -f $p1.Revenue,$p1.OperatingIncome,$p1.Capex,$p1.DA,$p1.Tax)
}
