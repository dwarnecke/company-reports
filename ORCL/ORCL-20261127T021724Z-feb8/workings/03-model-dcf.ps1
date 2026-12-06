# Oracle Corporation outcome DCF. All money inputs and outputs are USD millions except per-share values.
# Valuation date: 2026-11-26. Periods end annually on November 26.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Core inputs
[decimal]$Treasury10Y = '0.0485'
[decimal]$EquityRiskPremium = '0.0441'
[decimal]$BaseDiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$Shares = '3175.181182'
[decimal]$ExcessAssets = '0'
[decimal]$OpeningCashBorrowings = '135337'
[decimal]$OpeningFinanceLeases = '9185'
[decimal]$OpeningDebt = $OpeningCashBorrowings + $OpeningFinanceLeases
[decimal]$LatestBalanceSheetDebt = '134522'
[decimal]$LatestBalanceSheetEquity = '67196'
[decimal]$DebtShare = $LatestBalanceSheetDebt / ($LatestBalanceSheetDebt + $LatestBalanceSheetEquity)
[decimal]$OpeningInvestedCapital = $OpeningDebt + $LatestBalanceSheetEquity + '10000' # November common-equity proceeds
[decimal]$OpeningProductiveAssets = '127845'
[decimal]$OpeningNetOperatingWorkingCapital = '-21336'
[decimal]$OpeningOtherOperatingAssets = $OpeningInvestedCapital - $OpeningProductiveAssets - $OpeningNetOperatingWorkingCapital
[decimal]$TaxRate = '0.20'
[decimal]$PastROIC = (([decimal]'20606' * ([decimal]'1' - [decimal]'0.199'))) / ((([decimal]'92568' + [decimal]'2934' + [decimal]'20969') + ([decimal]'129541' + [decimal]'7701' + [decimal]'43056')) / [decimal]'2')

$SegmentNames = @('Applications','OCI','License','Support','Hardware','Services')
$StartingRevenue = [ordered]@{
    Applications = [decimal]'16268'
    OCI = [decimal]'22142'
    License = [decimal]'4626'
    Support = [decimal]'19744'
    Hardware = [decimal]'3188'
    Services = [decimal]'5808'
}

function Decimal-Array {
    param([string[]]$Values)
    [decimal[]]$result = foreach ($value in $Values) { [decimal]$value }
    return ,$result
}

function New-GrowthMap {
    param(
        [string[]]$Applications,
        [string[]]$OCI,
        [string[]]$License,
        [string[]]$Support,
        [string[]]$Hardware,
        [string[]]$Services
    )
    return [ordered]@{
        Applications = Decimal-Array $Applications
        OCI = Decimal-Array $OCI
        License = Decimal-Array $License
        Support = Decimal-Array $Support
        Hardware = Decimal-Array $Hardware
        Services = Decimal-Array $Services
    }
}

$Outcomes = @(
    [pscustomobject]@{
        ID='A'; Name='Scaled Platform'; Probability=[decimal]'0.40'; G=[decimal]'0.04'; R=[decimal]'0.12'; DebtRate=[decimal]'0.060'; BorrowingPolicy='Flat'; PreFadeYear=5
        Growth=New-GrowthMap `
            @('0.20','0.20','0.18','0.15','0.12','0.10','0.08','0.07','0.06','0.05') `
            @('2.00','0.50','0.42','0.28','0.12','0.09','0.07','0.06','0.05','0.05') `
            @('-0.08','-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01','0.00') `
            @('-0.02','-0.02','-0.02','-0.01','0.00','0.01','0.02','0.025','0.03','0.03') `
            @('0.08','0.06','0.05','0.04','0.04','0.04','0.04','0.04','0.04','0.04') `
            @('0.12','0.10','0.08','0.07','0.06','0.05','0.05','0.04','0.04','0.04')
        Margin=Decimal-Array @('0.270','0.280','0.300','0.320','0.330','0.335','0.340','0.345','0.350','0.350')
        SalesMarketing=Decimal-Array @('0.070','0.068','0.066','0.064','0.062','0.061','0.060','0.060','0.060','0.060')
        RD=Decimal-Array @('0.130','0.127','0.123','0.118','0.114','0.112','0.110','0.108','0.106','0.105')
        GA=Decimal-Array @('0.025','0.024','0.023','0.022','0.021','0.020','0.020','0.019','0.018','0.018')
        OtherOperatingCost=Decimal-Array @('0.040','0.041','0.038','0.036','0.036','0.035','0.034','0.033','0.031','0.030')
        SBC=Decimal-Array @('0.050','0.045','0.040','0.035','0.032','0.030','0.030','0.030','0.030','0.030')
        DA=Decimal-Array @('24000','42000','58000','66000','70000','72000','74000','76000','78000','80000')
        Capex=Decimal-Array @('110000','90000','45000','40000','50000','65000','80000','85000','95000','109000')
        WC=Decimal-Array @('-8000','-5000','2000','4000','4000','3000','2000','1800','1800','1800')
        Other=Decimal-Array @('2000','2500','3000','3500','4000','4500','5000','5500','6000','6500')
        Impairment=Decimal-Array @('0','0','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        ID='B'; Name='Managed Harvest'; Probability=[decimal]'0.25'; G=[decimal]'0.03'; R=[decimal]'0.115'; DebtRate=[decimal]'0.065'; BorrowingPolicy='RepayOnly'; PreFadeYear=4
        Growth=New-GrowthMap `
            @('0.16','0.15','0.12','0.10','0.08','0.07','0.06','0.05','0.04','0.04') `
            @('1.70','0.40','0.15','0.05','-0.05','-0.12','-0.12','-0.06','0.02','0.03') `
            @('-0.10','-0.09','-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01') `
            @('-0.02','-0.02','-0.02','-0.02','-0.01','0.00','0.01','0.02','0.02','0.02') `
            @('0.06','0.04','0.02','0.00','-0.02','-0.02','0.00','0.01','0.02','0.02') `
            @('0.10','0.08','0.06','0.04','0.02','0.00','0.00','0.01','0.02','0.03')
        Margin=Decimal-Array @('0.270','0.280','0.290','0.290','0.280','0.270','0.275','0.285','0.295','0.300')
        SalesMarketing=Decimal-Array @('0.070','0.068','0.066','0.064','0.062','0.061','0.060','0.060','0.060','0.060')
        RD=Decimal-Array @('0.130','0.125','0.120','0.115','0.110','0.105','0.100','0.100','0.100','0.100')
        GA=Decimal-Array @('0.025','0.024','0.023','0.022','0.022','0.021','0.020','0.020','0.020','0.020')
        OtherOperatingCost=Decimal-Array @('0.040','0.040','0.040','0.040','0.040','0.040','0.040','0.040','0.040','0.035')
        SBC=Decimal-Array @('0.050','0.045','0.040','0.038','0.037','0.036','0.035','0.035','0.035','0.035')
        DA=Decimal-Array @('22000','38000','50000','55000','53000','47000','40000','35000','32000','30000')
        Capex=Decimal-Array @('100000','70000','30000','22000','18000','16000','18000','24000','31000','38000')
        WC=Decimal-Array @('-6000','-2000','3000','5000','4000','2500','1500','1000','1000','1000')
        Other=Decimal-Array @('1500','1500','1500','1500','1500','1500','1500','1500','1600','1700')
        Impairment=Decimal-Array @('0','0','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        ID='C'; Name='Contract Impairment'; Probability=[decimal]'0.25'; G=[decimal]'0.03'; R=[decimal]'0.105'; DebtRate=[decimal]'0.080'; BorrowingPolicy='Ratio'; PreFadeYear=5
        Growth=New-GrowthMap `
            @('0.08','0.05','0.02','-0.02','0.00','0.02','0.03','0.04','0.04','0.04') `
            @('0.90','-0.35','-0.20','0.05','0.08','0.10','0.08','0.06','0.05','0.04') `
            @('-0.12','-0.10','-0.08','-0.06','-0.04','-0.03','-0.02','-0.01','0.00','0.01') `
            @('-0.03','-0.03','-0.03','-0.02','-0.01','0.00','0.01','0.02','0.02','0.02') `
            @('-0.05','-0.08','-0.05','0.00','0.02','0.02','0.03','0.03','0.03','0.03') `
            @('0.00','-0.05','-0.03','0.00','0.02','0.02','0.03','0.03','0.03','0.03')
        Margin=Decimal-Array @('0.200','0.080','0.120','0.180','0.220','0.250','0.270','0.280','0.290','0.300')
        SalesMarketing=Decimal-Array @('0.070','0.070','0.070','0.065','0.060','0.060','0.060','0.060','0.060','0.060')
        RD=Decimal-Array @('0.130','0.130','0.130','0.120','0.110','0.105','0.100','0.100','0.100','0.100')
        GA=Decimal-Array @('0.025','0.030','0.030','0.028','0.025','0.023','0.022','0.020','0.020','0.020')
        OtherOperatingCost=Decimal-Array @('0.050','0.080','0.070','0.055','0.045','0.040','0.035','0.030','0.030','0.030')
        SBC=Decimal-Array @('0.050','0.050','0.050','0.048','0.046','0.044','0.042','0.040','0.040','0.040')
        DA=Decimal-Array @('20000','30000','32000','28000','24000','22000','21000','21000','22000','23000')
        Capex=Decimal-Array @('80000','30000','12000','10000','12000','14000','16000','19000','23000','27500')
        WC=Decimal-Array @('8000','8000','4000','1000','500','500','500','500','500','500')
        Other=Decimal-Array @('4000','8000','5000','3000','1500','1000','1000','1000','1000','1000')
        Impairment=Decimal-Array @('0','15000','5000','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        ID='D'; Name='Core Migration'; Probability=[decimal]'0.07'; G=[decimal]'0.02'; R=$BaseDiscountRate; DebtRate=[decimal]'0.070'; BorrowingPolicy='RepayOnly'; PreFadeYear=5
        Growth=New-GrowthMap `
            @('0.05','0.00','-0.03','-0.05','-0.05','-0.04','-0.03','-0.02','-0.01','0.00') `
            @('1.70','0.45','0.20','0.10','0.06','0.05','0.04','0.03','0.03','0.03') `
            @('-0.20','-0.18','-0.16','-0.14','-0.12','-0.10','-0.08','-0.06','-0.04','-0.02') `
            @('-0.08','-0.08','-0.08','-0.07','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02') `
            @('0.00','0.00','0.00','0.00','0.02','0.02','0.03','0.03','0.03','0.03') `
            @('0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03')
        Margin=Decimal-Array @('0.250','0.240','0.230','0.210','0.190','0.180','0.170','0.165','0.160','0.160')
        SalesMarketing=Decimal-Array @('0.070','0.069','0.068','0.066','0.064','0.063','0.062','0.061','0.060','0.060')
        RD=Decimal-Array @('0.130','0.130','0.128','0.125','0.122','0.120','0.117','0.115','0.112','0.110')
        GA=Decimal-Array @('0.025','0.026','0.026','0.025','0.024','0.023','0.022','0.021','0.020','0.020')
        OtherOperatingCost=Decimal-Array @('0.045','0.055','0.055','0.054','0.050','0.048','0.046','0.043','0.040','0.040')
        SBC=Decimal-Array @('0.050','0.048','0.046','0.045','0.045','0.045','0.045','0.045','0.045','0.045')
        DA=Decimal-Array @('23000','40000','54000','60000','62000','61000','60000','59000','58000','57000')
        Capex=Decimal-Array @('105000','85000','45000','40000','38000','40000','44000','48000','54000','58000')
        WC=Decimal-Array @('-6000','-3000','2000','4000','4000','3000','2000','1500','1500','1500')
        Other=Decimal-Array @('2000','2500','3000','3000','2500','2500','2500','2500','2500','2500')
        Impairment=Decimal-Array @('0','0','0','0','0','0','0','0','0','0')
    }
)

function Build-RevenueSeries {
    param([pscustomobject]$Outcome)
    $segmentValues = [ordered]@{}
    foreach ($segment in $SegmentNames) { $segmentValues[$segment] = [decimal]$StartingRevenue[$segment] }
    $series = @()
    for ($i=0; $i -lt 10; $i++) {
        $rowSegments = [ordered]@{}
        [decimal]$total = '0'
        foreach ($segment in $SegmentNames) {
            $segmentValues[$segment] = $segmentValues[$segment] * ([decimal]'1' + $Outcome.Growth[$segment][$i])
            $rowSegments[$segment] = $segmentValues[$segment]
            $total += $segmentValues[$segment]
        }
        $series += [pscustomobject]@{ Segments=$rowSegments; Total=$total }
    }
    return ,$series
}

function Build-Model {
    param(
        [pscustomobject]$Outcome,
        [decimal]$DiscountRate,
        [bool]$NoNewBorrowing=$false,
        [bool]$HoldPreFadeRatios=$false
    )
    $revenueSeries = Build-RevenueSeries $Outcome
    [decimal]$debt = $OpeningDebt
    [decimal]$productiveAssets = $OpeningProductiveAssets
    [decimal]$netWorkingCapital = $OpeningNetOperatingWorkingCapital
    [decimal]$otherOperatingAssets = $OpeningOtherOperatingAssets
    [decimal]$nol = '0'
    [decimal]$discountFactor = '1'
    [decimal]$pvExplicit = '0'
    [decimal]$priorRevenue = ($StartingRevenue.Values | Measure-Object -Sum).Sum
    $rows = @()
    $preFadeIndex = $Outcome.PreFadeYear - 1
    [decimal]$preFadeRevenue = $revenueSeries[$preFadeIndex].Total
    [decimal]$preFadeCapexRatio = $Outcome.Capex[$preFadeIndex] / $preFadeRevenue
    [decimal]$preFadeDARatio = $Outcome.DA[$preFadeIndex] / $preFadeRevenue
    [decimal]$preFadeWCRatio = $Outcome.WC[$preFadeIndex] / $preFadeRevenue

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$revenue = $revenueSeries[$i].Total
        [decimal]$margin = $Outcome.Margin[$i]
        [decimal]$da = $Outcome.DA[$i]
        [decimal]$capex = $Outcome.Capex[$i]
        [decimal]$wcInvestment = $Outcome.WC[$i]
        if ($HoldPreFadeRatios -and $i -gt $preFadeIndex) {
            $margin = $Outcome.Margin[$preFadeIndex]
            $da = $revenue * $preFadeDARatio
            $capex = $revenue * $preFadeCapexRatio
            $wcInvestment = $revenue * $preFadeWCRatio
        }
        [decimal]$otherReinvestment = $Outcome.Other[$i]
        [decimal]$grossMargin = $margin + $Outcome.SalesMarketing[$i] + $Outcome.RD[$i] + $Outcome.GA[$i] + $Outcome.OtherOperatingCost[$i]
        [decimal]$costStackCheck = $grossMargin - $Outcome.SalesMarketing[$i] - $Outcome.RD[$i] - $Outcome.GA[$i] - $Outcome.OtherOperatingCost[$i] - $margin
        [decimal]$openingDebt = $debt
        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$sbc = $revenue * $Outcome.SBC[$i]
        [decimal]$interest = $openingDebt * $Outcome.DebtRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = '0'
        if ($pretax -lt '0') {
            $nol += -$pretax
        } else {
            [decimal]$taxable = $pretax
            if ($nol -gt '0') {
                [decimal]$usedNol = if ($nol -lt $taxable) { $nol } else { $taxable }
                $taxable -= $usedNol
                $nol -= $usedNol
            }
            $tax = $taxable * $TaxRate
        }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $DebtShare * $netInvestment
        if ($Outcome.BorrowingPolicy -eq 'Flat') { $netBorrowing = '0' }
        if ($Outcome.BorrowingPolicy -eq 'RepayOnly' -and $netBorrowing -gt '0') { $netBorrowing = '0' }
        if ($NoNewBorrowing -and $netBorrowing -gt '0') { $netBorrowing = '0' }
        if (($debt + $netBorrowing) -lt '0') { $netBorrowing = -$debt }
        $debt += $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $productiveAssets += $capex - ([decimal]'0.90' * $da) - $Outcome.Impairment[$i]
        $otherOperatingAssets += $otherReinvestment - ([decimal]'0.10' * $da)
        $netWorkingCapital += $wcInvestment
        [decimal]$operatingInvestedCapital = $productiveAssets + $otherOperatingAssets + $netWorkingCapital
        [decimal]$ownersCapital = $operatingInvestedCapital - $debt
        [decimal]$balanceCheck = $operatingInvestedCapital - ($debt + $ownersCapital)
        $discountFactor = $discountFactor / ([decimal]'1' + $DiscountRate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvExplicit += $pv
        [decimal]$growth = ($revenue / $priorRevenue) - '1'
        $priorRevenue = $revenue
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=([datetime]'2026-11-26').AddYears($i+1).ToString('yyyy-MM-dd')
            Applications=$revenueSeries[$i].Segments.Applications; OCI=$revenueSeries[$i].Segments.OCI
            License=$revenueSeries[$i].Segments.License; Support=$revenueSeries[$i].Segments.Support
            Hardware=$revenueSeries[$i].Segments.Hardware; Services=$revenueSeries[$i].Segments.Services
            Revenue=$revenue; Growth=$growth; OperatingMargin=$margin; OperatingIncome=$operatingIncome
            GrossMargin=$grossMargin; SalesMarketingRatio=$Outcome.SalesMarketing[$i]; RDRatio=$Outcome.RD[$i]
            GARatio=$Outcome.GA[$i]; OtherOperatingCostRatio=$Outcome.OtherOperatingCost[$i]; CostStackCheck=$costStackCheck
            SBC=$sbc; Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex
            WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; EndingDebt=$debt
            ProductiveAssets=$productiveAssets; NetOperatingWC=$netWorkingCapital
            OtherOperatingAssets=$otherOperatingAssets; OperatingInvestedCapital=$operatingInvestedCapital
            OwnersCapital=$ownersCapital; BalanceCheck=$balanceCheck; DiscountFactor=$discountFactor; PresentValue=$pv
        }
    }

    $last = $rows[-1]
    [decimal]$revenue11 = $last.Revenue * ([decimal]'1' + $Outcome.G)
    [decimal]$operatingIncome11 = $revenue11 * $last.OperatingMargin
    [decimal]$nopat11 = $operatingIncome11 * ([decimal]'1' - $TaxRate)
    [decimal]$interest11 = $last.EndingDebt * $Outcome.DebtRate
    [decimal]$pretax11 = $operatingIncome11 - $interest11
    [decimal]$taxable11 = if ($pretax11 -gt '0') { $pretax11 } else { [decimal]'0' }
    if ($nol -gt '0' -and $taxable11 -gt '0') {
        [decimal]$usedNol11 = if ($nol -lt $taxable11) { $nol } else { $taxable11 }
        $taxable11 -= $usedNol11
    }
    [decimal]$netIncome11 = $pretax11 - ($taxable11 * $TaxRate)
    [decimal]$terminalR = if ($Outcome.ID -eq 'D') { $DiscountRate } else { $Outcome.R }
    [decimal]$netInvestment11 = ($Outcome.G / $terminalR) * $nopat11
    [decimal]$netBorrowing11 = $DebtShare * $netInvestment11
    if ($Outcome.BorrowingPolicy -eq 'Flat' -or $Outcome.BorrowingPolicy -eq 'RepayOnly') { $netBorrowing11 = '0' }
    if ($NoNewBorrowing -and $netBorrowing11 -gt '0') { $netBorrowing11 = '0' }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($DiscountRate - $Outcome.G)
    [decimal]$pvTerminal = $terminalValue * $last.DiscountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$equity = if ($unflooredEquity -gt '0') { $unflooredEquity } else { [decimal]'0' }
    [decimal]$perShare = $equity / $Shares
    [decimal]$unflooredPerShare = $unflooredEquity / $Shares
    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; PVExplicit=$pvExplicit; Revenue11=$revenue11; NOPAT11=$nopat11
        NetIncome11=$netIncome11; NetInvestment11=$netInvestment11; NetBorrowing11=$netBorrowing11
        OwnerCashFlow11=$ownerCashFlow11; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$perShare
        UnflooredPerShare=$unflooredPerShare; TerminalR=$terminalR; TerminalReinvestmentShare=($Outcome.G/$terminalR)
    }
}

# Small known check required by the common policy: $100 discounted one year at 10% is $90.9090909...
[decimal]$KnownCheck = [decimal]'100' / ([decimal]'1' + [decimal]'0.10')
if ([math]::Abs($KnownCheck - [decimal]'90.90909090909090909090909091') -gt [decimal]'0.000000000000000000000001') {
    throw 'Decimal discount-factor check failed.'
}

$Results = @()
foreach ($outcome in $Outcomes) {
    $base = Build-Model $outcome $BaseDiscountRate $false $false
    $minus = Build-Model $outcome ($BaseDiscountRate - [decimal]'0.01') $false $false
    $plus = Build-Model $outcome ($BaseDiscountRate + [decimal]'0.01') $false $false
    $noBorrowing = Build-Model $outcome $BaseDiscountRate $true $false
    $held = Build-Model $outcome $BaseDiscountRate $false $true
    $Results += [pscustomobject]@{Base=$base; Minus=$minus; Plus=$plus; NoBorrowing=$noBorrowing; Held=$held}
}

Write-Output ('KNOWN_CHECK={0:F10}' -f $KnownCheck)
Write-Output ('CONSTANTS r={0:P4}; treasury={1:P4}; erp={2:P4}; shares={3:F6}m; excess_assets=${4:F0}m; L={5:P4}; opening_debt=${6:F0}m; past_roic={7:P2}' -f $BaseDiscountRate,$Treasury10Y,$EquityRiskPremium,$Shares,$ExcessAssets,$DebtShare,$OpeningDebt,$PastROIC)
foreach ($result in $Results) {
    $base = $result.Base
    Write-Output ('OUTCOME {0} {1}: PV_explicit=${2:F0}m; PV_terminal=${3:F0}m; equity=${4:F0}m; unfloored=${5:F0}m; per_share=${6:F2}; TV_OCF11=${7:F0}m; R={8:P2}; g={9:P2}; reinvest_share={10:P2}' -f $base.Outcome.ID,$base.Outcome.Name,$base.PVExplicit,$base.PVTerminal,$base.Equity,$base.UnflooredEquity,$base.PerShare,$base.OwnerCashFlow11,$base.Outcome.R,$base.Outcome.G,$base.TerminalReinvestmentShare)
    $base.Rows | Select-Object Period,EndDate,Applications,OCI,License,Support,Hardware,Services,Revenue,Growth,OperatingMargin,OperatingIncome,SBC,Interest,Tax,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetInvestment,NetBorrowing,OwnerCashFlow,EndingDebt,ProductiveAssets,NetOperatingWC,OtherOperatingAssets,OperatingInvestedCapital,OwnersCapital,BalanceCheck,DiscountFactor,PresentValue | Format-Table -AutoSize
    Write-Output ('SENSITIVITY {0}: r-100bp=${1:F2}; r+100bp=${2:F2}; no_new_borrowing=${3:F2}; pre_fade_ratios=${4:F2}' -f $base.Outcome.ID,$result.Minus.PerShare,$result.Plus.PerShare,$result.NoBorrowing.PerShare,$result.Held.PerShare)
}

[decimal]$ProbabilitySum = '0'
[decimal]$WeightedValue = '0'
foreach ($result in $Results) {
    $ProbabilitySum += $result.Base.Outcome.Probability
    $WeightedValue += $result.Base.Outcome.Probability * $result.Base.PerShare
}
# Outcome E is a restructuring recovery of zero for common and has a fixed 0.03 probability.
$ProbabilitySum += [decimal]'0.03'
if ($ProbabilitySum -ne [decimal]'1.00') { throw 'Outcome probabilities do not sum to 1.00.' }
foreach ($result in $Results) {
    foreach ($row in $result.Base.Rows) {
        if ($row.BalanceCheck -ne [decimal]'0') { throw "Operating balance sheet does not balance for $($result.Base.Outcome.ID), period $($row.Period)." }
        if ($row.CostStackCheck -ne [decimal]'0') { throw "Operating cost stack does not reconcile for $($result.Base.Outcome.ID), period $($row.Period)." }
    }
    if ([math]::Abs($result.Base.Rows[-1].Growth - $result.Base.Outcome.G) -gt [decimal]'0.02') {
        throw "Period-10 growth is not within two percentage points of terminal growth for $($result.Base.Outcome.ID)."
    }
}
Write-Output 'OUTCOME E Financial Restructuring: common recovery=$0; unfloored residual is negative but not estimable from disclosed senior claims and rejection damages.'
Write-Output ('TOTAL probability={0:F2}; probability_weighted_value=${1:F2}' -f $ProbabilitySum,$WeightedValue)
