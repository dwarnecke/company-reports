$ErrorActionPreference = 'Stop'

# LULU stage 03 DCF. Monetary inputs and outputs are USD millions except per-share values.
# Percentages are decimals. Period-end cash-flow timing is used throughout.

[decimal]$KnownTest = [decimal]1 / [decimal]8
if ($KnownTest -ne [decimal]0.125) { throw 'Decimal arithmetic test failed.' }

# Common constants
[decimal]$Treasury10Y = [decimal]0.0486       # 2026-11-06 Treasury par yield
[decimal]$ImpliedERP = [decimal]0.0441        # 2026-11-01 Damodaran TTM adjusted-payout ERP
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$G = [decimal]0.0300
[decimal]$Shares = [decimal]110.731025
[decimal]$ExcessAssets = [decimal]681.837     # 800.637 research amount less known 118.800 post-Q2 repurchase
[decimal]$Debt0 = [decimal]0
[decimal]$InvestedCapitalLatest = [decimal]3021.314
[decimal]$L = $Debt0 / $InvestedCapitalLatest

# Latest filed operating balance sheet (2026-08-02) and estimated PP&E at valuation date.
[decimal]$OpeningNWC = [decimal]708.275
[decimal]$LatestPPE = [decimal]2046.363
[decimal]$OpeningNetLease = [decimal]-194.050
[decimal]$OtherNetOperatingAssets = [decimal]460.726
[decimal]$FY26CapexGuideMid = [decimal]690.000  # CFO's Q2 call update, range 680-700
[decimal]$H1Capex = [decimal]277.056
[decimal]$Q2DARunRateAnnual = [decimal]569.328  # (H1 277.667 - Q1 135.335) * 4
[decimal]$PostBalanceDays = [decimal]99         # 2026-08-02 to 2026-11-09
[decimal]$OpeningPPE = $LatestPPE + (($FY26CapexGuideMid - $H1Capex) * $PostBalanceDays / [decimal]182) - ($Q2DARunRateAnnual * $PostBalanceDays / [decimal]365)
[decimal]$OpeningIC = $OpeningNWC + $OpeningPPE + $OpeningNetLease + $OtherNetOperatingAssets

# Period-one construction: remaining 84/91 of guided FY26 Q4, next Q1-Q3, and 7/91 of next Q4.
[decimal]$FY26RevenueMid = [decimal]10425.000
[decimal]$Q1Revenue = [decimal]2471.603
[decimal]$Q2Revenue = [decimal]2415.631
[decimal]$Q3RevenueMid = [decimal]2305.000
[decimal]$Q4RevenueImplied = $FY26RevenueMid - $Q1Revenue - $Q2Revenue - $Q3RevenueMid

$Q1Seg = @{ A=[decimal]1621.210; C=[decimal]478.395; W=[decimal]371.998 }
$Q2Seg = @{ A=[decimal]1616.772; C=[decimal]407.095; W=[decimal]391.764 }
[decimal]$H1A = $Q1Seg.A + $Q2Seg.A
[decimal]$H1C = $Q1Seg.C + $Q2Seg.C
[decimal]$H1W = $Q1Seg.W + $Q2Seg.W
$Q3Seg = @{
    A=$Q3RevenueMid * $H1A / ($H1A + $H1C + $H1W)
    C=$Q3RevenueMid * $H1C / ($H1A + $H1C + $H1W)
    W=$Q3RevenueMid * $H1W / ($H1A + $H1C + $H1W)
}
[decimal]$FY25A = [decimal]7846.100
[decimal]$FY25C = [decimal]1754.537
[decimal]$FY25W = [decimal]1501.963
$Q4Seg = @{
    A=$Q4RevenueImplied * $FY25A / ($FY25A + $FY25C + $FY25W)
    C=$Q4RevenueImplied * $FY25C / ($FY25A + $FY25C + $FY25W)
    W=$Q4RevenueImplied * $FY25W / ($FY25A + $FY25C + $FY25W)
}

function D([string]$s) { return [decimal]::Parse($s, [System.Globalization.CultureInfo]::InvariantCulture) }
function DA([string[]]$values) { return @($values | ForEach-Object { D $_ }) }

$Scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='Product Renewal'; Probability=D '0.30'; EventPeriod=0
        GA=DA @('0.00','0.03','0.05','0.05','0.045','0.04','0.037','0.034','0.032','0.030')
        GC=DA @('0.08','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.035','0.030')
        GW=DA @('0.06','0.08','0.07','0.06','0.05','0.045','0.04','0.037','0.034','0.030')
        MA=DA @('0.28','0.29','0.30','0.31','0.32','0.325','0.33','0.33','0.33','0.33')
        MC=DA @('0.385','0.385','0.382','0.38','0.378','0.376','0.374','0.372','0.37','0.37')
        MW=DA @('0.205','0.21','0.22','0.225','0.23','0.23','0.228','0.225','0.222','0.22')
        Corp=DA @('0.14','0.137','0.134','0.13','0.127','0.124','0.120','0.117','0.114','0.112')
        Gross=DA @('0.55','0.56','0.57','0.58','0.585','0.585','0.584','0.583','0.582','0.58')
        Tax=DA @('0.30','0.30','0.295','0.29','0.285','0.28','0.28','0.28','0.28','0.28')
        DA=DA @('0.051','0.051','0.050','0.049','0.048','0.047','0.046','0.045','0.044','0.043')
        Capex=DA @('0.065','0.065','0.063','0.061','0.060','0.065','0.072','0.079','0.086','0.092')
        NWC=DA @('0.063','0.062','0.060','0.058','0.056','0.055','0.054','0.053','0.052','0.050')
        Lease=DA @('-0.0175','-0.0175','-0.0173','-0.0170','-0.0167','-0.0164','-0.0161','-0.0158','-0.0155','-0.0150')
        SBC=DA @('0.008','0.008','0.008','0.008','0.0075','0.0075','0.007','0.007','0.007','0.007')
        AmerComp=DA @('-0.04','0.01','0.03','0.04','0.04','0.035','0.032','0.030','0.030','0.030')
        IntlComp=DA @('0.00','0.04','0.05','0.05','0.045','0.04','0.035','0.03','0.03','0.03')
        Product=@(0,1,1,1,1,1,1,1,1,1)
    },
    [pscustomobject]@{
        Id='O2'; Name='International Pivot'; Probability=D '0.42'; EventPeriod=0
        GA=DA @('-0.04','-0.02','-0.01','0','0','0.005','0.01','0.015','0.02','0.025')
        GC=DA @('0.15','0.14','0.12','0.10','0.08','0.07','0.06','0.05','0.04','0.03')
        GW=DA @('0.10','0.12','0.10','0.09','0.08','0.07','0.06','0.05','0.04','0.03')
        MA=DA @('0.27','0.265','0.26','0.255','0.25','0.25','0.25','0.25','0.25','0.25')
        MC=DA @('0.39','0.39','0.388','0.385','0.38','0.375','0.37','0.365','0.36','0.36')
        MW=DA @('0.20','0.205','0.21','0.22','0.225','0.23','0.23','0.23','0.23','0.23')
        Corp=DA @('0.142','0.14','0.137','0.135','0.132','0.127','0.122','0.118','0.114','0.110')
        Gross=DA @('0.545','0.545','0.55','0.552','0.555','0.555','0.555','0.553','0.552','0.55')
        Tax=DA @('0.30','0.295','0.29','0.285','0.28','0.275','0.27','0.27','0.27','0.27')
        DA=DA @('0.052','0.052','0.051','0.050','0.049','0.048','0.047','0.046','0.045','0.045')
        Capex=DA @('0.070','0.070','0.068','0.066','0.064','0.068','0.074','0.080','0.085','0.088')
        NWC=DA @('0.068','0.070','0.072','0.073','0.073','0.072','0.070','0.068','0.065','0.060')
        Lease=DA @('-0.018','-0.0185','-0.019','-0.0195','-0.020','-0.020','-0.020','-0.020','-0.020','-0.020')
        SBC=DA @('0.008','0.008','0.008','0.008','0.008','0.0075','0.0075','0.0075','0.007','0.007')
        AmerComp=DA @('-0.06','-0.04','-0.03','-0.02','-0.01','-0.01','0','0','0.005','0.01')
        IntlComp=DA @('-0.02','0.02','0.04','0.05','0.05','0.04','0.04','0.03','0.03','0.025')
        Product=@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id='O3'; Name='Managed Retreat'; Probability=D '0.26'; EventPeriod=0
        GA=DA @('-0.08','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.01','0.02')
        GC=DA @('0','0','0.01','0.01','0.01','0.015','0.02','0.025','0.03','0.03')
        GW=DA @('-0.02','-0.01','0','0','0.01','0.015','0.02','0.025','0.03','0.03')
        MA=DA @('0.25','0.23','0.21','0.20','0.19','0.18','0.17','0.165','0.16','0.16')
        MC=DA @('0.36','0.34','0.32','0.31','0.30','0.29','0.28','0.28','0.28','0.28')
        MW=DA @('0.18','0.16','0.14','0.13','0.12','0.12','0.12','0.12','0.12','0.12')
        Corp=DA @('0.15','0.145','0.14','0.135','0.13','0.125','0.12','0.118','0.116','0.115')
        Gross=DA @('0.52','0.50','0.49','0.48','0.48','0.48','0.485','0.49','0.495','0.50')
        Tax=DA @('0.30','0.30','0.30','0.29','0.29','0.28','0.28','0.28','0.28','0.28')
        DA=DA @('0.052','0.053','0.054','0.054','0.053','0.052','0.050','0.048','0.046','0.044')
        Capex=DA @('0.045','0.040','0.035','0.032','0.030','0.032','0.038','0.045','0.053','0.062')
        NWC=DA @('0.055','0.045','0.040','0.038','0.037','0.036','0.037','0.038','0.039','0.040')
        Lease=DA @('-0.015','-0.012','-0.010','-0.008','-0.007','-0.006','-0.005','-0.005','-0.005','-0.005')
        SBC=DA @('0.007','0.007','0.007','0.007','0.0065','0.0065','0.006','0.006','0.006','0.006')
        AmerComp=DA @('-0.10','-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01','0')
        IntlComp=DA @('-0.04','-0.03','-0.02','-0.02','-0.01','-0.01','0','0','0.01','0.01')
        Product=@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id='O4'; Name='Financial Restructuring'; Probability=D '0.02'; EventPeriod=2
        GA=DA @('-0.15','-0.25','0','0','0','0','0','0','0','0')
        GC=DA @('-0.10','-0.25','0','0','0','0','0','0','0','0')
        GW=DA @('-0.10','-0.25','0','0','0','0','0','0','0','0')
        MA=DA @('0.10','-0.10','0','0','0','0','0','0','0','0')
        MC=DA @('0.15','0','0','0','0','0','0','0','0','0')
        MW=DA @('0','-0.15','0','0','0','0','0','0','0','0')
        Corp=DA @('0.20','0.22','0','0','0','0','0','0','0','0')
        Gross=DA @('0.42','0.30','0','0','0','0','0','0','0','0')
        Tax=DA @('0','0','0','0','0','0','0','0','0','0')
        DA=DA @('0.055','0.060','0','0','0','0','0','0','0','0')
        Capex=DA @('0.030','0.010','0','0','0','0','0','0','0','0')
        NWC=DA @('0.040','0','0','0','0','0','0','0','0','0')
        Lease=DA @('-0.010','0','0','0','0','0','0','0','0','0')
        SBC=DA @('0.005','0.003','0','0','0','0','0','0','0','0')
        AmerComp=DA @('-0.18','-0.30','0','0','0','0','0','0','0','0')
        IntlComp=DA @('-0.12','-0.25','0','0','0','0','0','0','0','0')
        Product=@(0,0,0,0,0,0,0,0,0,0)
    }
)

function Get-P1Segment([string]$segment, [decimal]$growth) {
    [decimal]$q1 = $Q1Seg[$segment]
    [decimal]$q2 = $Q2Seg[$segment]
    [decimal]$q3 = $Q3Seg[$segment]
    [decimal]$q4 = $Q4Seg[$segment]
    return ($q4 * [decimal]84 / [decimal]91) + (($q1 + $q2 + $q3 + ($q4 * [decimal]7 / [decimal]91)) * ([decimal]1 + $growth))
}

function Get-DiscountFactors([decimal]$rate) {
    $factors = @()
    [decimal]$factor = [decimal]1
    1..10 | ForEach-Object {
        $factor = $factor * ([decimal]1 + $rate)
        $factors += ([decimal]1 / $factor)
    }
    return $factors
}

function Copy-PreFadeScenario($s) {
    $copy = $s.PSObject.Copy()
    foreach ($prop in @('GA','GC','GW','MA','MC','MW','Corp','Gross','Tax','DA','Capex','NWC','Lease','SBC','AmerComp','IntlComp')) {
        $arr = @($s.$prop)
        for ($i=5; $i -lt 10; $i++) { $arr[$i] = $arr[4] }
        $copy.$prop = $arr
    }
    return $copy
}

function Build-Scenario($s, [decimal]$rate) {
    $df = Get-DiscountFactors $rate
    $rows = @()
    [decimal]$prevA = Get-P1Segment 'A' $s.GA[0]
    [decimal]$prevC = Get-P1Segment 'C' $s.GC[0]
    [decimal]$prevW = Get-P1Segment 'W' $s.GW[0]
    [decimal]$prevNWC = $OpeningNWC
    [decimal]$prevPPE = $OpeningPPE
    [decimal]$prevLease = $OpeningNetLease
    [decimal]$prevDebt = $Debt0
    [decimal]$pv = [decimal]0
    [int]$positiveOCFCount = 0

    for ($i=0; $i -lt 10; $i++) {
        [int]$t = $i + 1
        if ($i -gt 0) {
            if (($s.EventPeriod -gt 0) -and ($t -gt $s.EventPeriod)) {
                $prevA=[decimal]0; $prevC=[decimal]0; $prevW=[decimal]0
            } else {
                $prevA = $prevA * ([decimal]1 + $s.GA[$i])
                $prevC = $prevC * ([decimal]1 + $s.GC[$i])
                $prevW = $prevW * ([decimal]1 + $s.GW[$i])
            }
        }
        [decimal]$rev = $prevA + $prevC + $prevW
        [decimal]$segAOp = $prevA * $s.MA[$i]
        [decimal]$segCOp = $prevC * $s.MC[$i]
        [decimal]$segWOp = $prevW * $s.MW[$i]
        [decimal]$grossProfit = $rev * $s.Gross[$i]
        [decimal]$corp = $rev * $s.Corp[$i]
        [decimal]$opIncome = $segAOp + $segCOp + $segWOp - $corp
        [decimal]$interest = $prevDebt * [decimal]0.05
        [decimal]$pretax = $opIncome - $interest
        [decimal]$taxExpense = if ($pretax -gt 0) { $pretax * $s.Tax[$i] } else { [decimal]0 }
        [decimal]$netIncome = $pretax - $taxExpense
        [decimal]$da = $rev * $s.DA[$i]
        [decimal]$capex = $rev * $s.Capex[$i]
        [decimal]$nwc = $rev * $s.NWC[$i]
        [decimal]$wcInvestment = $nwc - $prevNWC
        [decimal]$netLease = $rev * $s.Lease[$i]
        [decimal]$otherReinvestment = $netLease - $prevLease
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ocf = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$ppe = $prevPPE + $capex - $da
        [decimal]$debt = $prevDebt + $netBorrowing
        [decimal]$rowOtherNetAssets = $OtherNetOperatingAssets
        [decimal]$ic = $nwc + $ppe + $netLease + $rowOtherNetAssets
        if (($s.EventPeriod -gt 0) -and ($t -ge $s.EventPeriod)) {
            # At the restructuring event the remaining operating estate transfers to creditors.
            # No asset-sale proceeds are available to common; common recovery is modeled separately as zero.
            $nwc=[decimal]0; $ppe=[decimal]0; $netLease=[decimal]0; $rowOtherNetAssets=[decimal]0; $ic=[decimal]0
        }
        [decimal]$opMargin = if ($rev -ne 0) { $opIncome / $rev } else { [decimal]0 }
        [decimal]$ocfMargin = if ($rev -ne 0) { $ocf / $rev } else { [decimal]0 }
        [decimal]$intlShare = if ($rev -ne 0) { ($prevC + $prevW) / $rev } else { [decimal]0 }
        [decimal]$sbc = $rev * $s.SBC[$i]
        if ($ocf -gt 0) { $positiveOCFCount++ }

        $row = [pscustomobject]@{
            T=$t; EndDate=('{0}-11-09' -f (2026+$t)); A=$prevA; C=$prevC; W=$prevW; Revenue=$rev
            GrossProfit=$grossProfit; GrossMargin=$s.Gross[$i]; AOp=$segAOp; COp=$segCOp; WOp=$segWOp
            Corp=$corp; OpIncome=$opIncome; OpMargin=$opMargin; Interest=$interest; Tax=$taxExpense
            TaxRate=$s.Tax[$i]; NetIncome=$netIncome; SBC=$sbc; DA=$da; Capex=$capex
            NWC=$nwc; WCInvestment=$wcInvestment; NetLease=$netLease; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ocf; OwnerCashMargin=$ocfMargin
            PPE=$ppe; OtherNetAssets=$rowOtherNetAssets; InvestedCapital=$ic; Debt=$debt
            DiscountFactor=$df[$i]; PV=$ocf*$df[$i]; AmerComp=$s.AmerComp[$i]; IntlComp=$s.IntlComp[$i]
            Product=$s.Product[$i]; IntlShare=$intlShare; PositiveOCFCount=$positiveOCFCount
        }
        $rows += $row
        $pv += $row.PV
        $prevNWC=$nwc; $prevPPE=$ppe; $prevLease=$netLease; $prevDebt=$debt
    }

    [decimal]$terminalValue = [decimal]0
    $terminal = $null
    if ($s.EventPeriod -eq 0) {
        $last = $rows[9]
        [decimal]$a11 = $last.A * ([decimal]1 + $G)
        [decimal]$c11 = $last.C * ([decimal]1 + $G)
        [decimal]$w11 = $last.W * ([decimal]1 + $G)
        [decimal]$rev11 = $a11+$c11+$w11
        [decimal]$op11 = ($a11*$s.MA[9])+($c11*$s.MC[9])+($w11*$s.MW[9])-($rev11*$s.Corp[9])
        [decimal]$tax11 = if ($op11 -gt 0) { $op11*$s.Tax[9] } else { [decimal]0 }
        [decimal]$ni11 = $op11-$tax11
        [decimal]$da11 = $rev11*$s.DA[9]
        [decimal]$capex11 = $rev11*$s.Capex[9]
        [decimal]$nwc11 = $rev11*$s.NWC[9]
        [decimal]$wc11 = $nwc11-$last.NWC
        [decimal]$lease11 = $rev11*$s.Lease[9]
        [decimal]$other11 = $lease11-$last.NetLease
        [decimal]$netInv11 = $capex11-$da11+$wc11+$other11
        [decimal]$borrow11 = $L*$netInv11
        [decimal]$ocf11 = $ni11+$da11-$capex11-$wc11-$other11+$borrow11
        [decimal]$ppe11 = $last.PPE+$capex11-$da11
        [decimal]$ic11 = $nwc11+$ppe11+$lease11+$OtherNetOperatingAssets
        [decimal]$reinvRate = if ($ni11 -ne 0) { $netInv11/$ni11 } else { [decimal]0 }
        [decimal]$impliedRONC = if ($reinvRate -ne 0) { $G/$reinvRate } else { [decimal]0 }
        [decimal]$bsRONC = if (($ic11-$last.InvestedCapital) -ne 0) { ($ni11-$last.NetIncome)/($ic11-$last.InvestedCapital) } else { [decimal]0 }
        $terminalValue = $ocf11/($rate-$G)
        $terminal = [pscustomobject]@{
            Revenue=$rev11; GrossMargin=$s.Gross[9]; OpMargin=$op11/$rev11; NetIncome=$ni11
            DA=$da11; Capex=$capex11; NWC=$nwc11; WCInvestment=$wc11; OtherReinvestment=$other11
            NetInvestment=$netInv11; NetBorrowing=$borrow11; OwnerCash=$ocf11; PPE=$ppe11
            NetLease=$lease11; InvestedCapital=$ic11; ReinvestmentRate=$reinvRate
            ImpliedRONC=$impliedRONC; BalanceSheetRONC=$bsRONC; TerminalValue=$terminalValue
        }
        $pv += $terminalValue*$df[9]
    }

    [decimal]$unflooredEquity = $ExcessAssets + $pv
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    [decimal]$perShare = $equity/$Shares
    [decimal]$unflooredPerShare = $unflooredEquity/$Shares
    return [pscustomobject]@{ Scenario=$s; Rows=$rows; Terminal=$terminal; PVFuture=$pv; UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$perShare; UnflooredPerShare=$unflooredPerShare }
}

function Add-PartitionTests($model) {
    $rows=$model.Rows
    [decimal]$baseIntlOp=$rows[0].COp+$rows[0].WOp
    [decimal]$baseAmerOp=$rows[0].AOp
    foreach ($row in $rows) {
        [int]$i=$row.T-1
        [int]$distress = if (($model.Scenario.EventPeriod -gt 0) -and ($row.T -ge $model.Scenario.EventPeriod)) {1}else{0}
        [int]$amer2 = if (($i -ge 1) -and ($row.AmerComp -gt 0) -and ($rows[$i-1].AmerComp -gt 0)) {1}else{0}
        [int]$gm2 = if (($i -ge 1) -and ($row.GrossMargin -ge [decimal]0.57) -and ($rows[$i-1].GrossMargin -ge [decimal]0.57)) {1}else{0}
        [int]$renewal = if (($distress -eq 0) -and ($amer2 -eq 1) -and ($row.Product -eq 1) -and ($gm2 -eq 1) -and ($row.OwnerCashMargin -ge [decimal]0.10)) {1}else{0}
        [int]$intl2 = if (($i -ge 1) -and ($row.IntlComp -gt 0) -and ($rows[$i-1].IntlComp -gt 0)) {1}else{0}
        [int]$segProf = if (($row.COp -gt 0) -and ($row.WOp -gt 0)) {1}else{0}
        [decimal]$intlIncrease=($row.COp+$row.WOp)-$baseIntlOp
        [decimal]$amerDecline=if (($baseAmerOp-$row.AOp) -gt 0) { $baseAmerOp-$row.AOp } else { [decimal]0 }
        [int]$offset = if ($intlIncrease -ge $amerDecline) {1}else{0}
        [int]$pivotGate = if (($distress -eq 0) -and ($renewal -eq 0) -and ($row.T -ge 5) -and ($row.IntlShare -ge [decimal]0.40) -and ($intl2 -eq 1) -and ($segProf -eq 1)) {1}else{0}
        [int]$pivotFinal = if (($pivotGate -eq 1) -and ($row.T -eq 10) -and ($offset -eq 1) -and ($row.OwnerCashMargin -ge [decimal]0.08) -and ($row.PositiveOCFCount -ge 8)) {1}else{0}
        [string]$assigned = if ($distress -eq 1) {'O4'} elseif (($row.T -ge 5) -and ($renewal -eq 1)) {'O1'} elseif ($pivotGate -eq 1) {'O2-candidate'} else {'O3-residual'}
        if (($row.T -eq 10) -and ($pivotFinal -eq 1)) {$assigned='O2'}
        Add-Member -InputObject $row -NotePropertyName Distress -NotePropertyValue $distress
        Add-Member -InputObject $row -NotePropertyName Amer2 -NotePropertyValue $amer2
        Add-Member -InputObject $row -NotePropertyName GM2 -NotePropertyValue $gm2
        Add-Member -InputObject $row -NotePropertyName RenewalPass -NotePropertyValue $renewal
        Add-Member -InputObject $row -NotePropertyName Intl2 -NotePropertyValue $intl2
        Add-Member -InputObject $row -NotePropertyName SegProf -NotePropertyValue $segProf
        Add-Member -InputObject $row -NotePropertyName IntlOpIncrease -NotePropertyValue $intlIncrease
        Add-Member -InputObject $row -NotePropertyName AmerOpDecline -NotePropertyValue $amerDecline
        Add-Member -InputObject $row -NotePropertyName Offset -NotePropertyValue $offset
        Add-Member -InputObject $row -NotePropertyName PivotGate -NotePropertyValue $pivotGate
        Add-Member -InputObject $row -NotePropertyName PivotFinal -NotePropertyValue $pivotFinal
        Add-Member -InputObject $row -NotePropertyName Assigned -NotePropertyValue $assigned
    }
}

function N([decimal]$v) { return $v.ToString('0.0',[System.Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$v) { return ($v*[decimal]100).ToString('0.0',[System.Globalization.CultureInfo]::InvariantCulture)+'%' }
function F([decimal]$v) { return $v.ToString('0.0000',[System.Globalization.CultureInfo]::InvariantCulture) }

$Models=@()
foreach($s in $Scenarios){
    $m=Build-Scenario $s $R
    Add-PartitionTests $m
    $low=Build-Scenario $s ($R-[decimal]0.01)
    $high=Build-Scenario $s ($R+[decimal]0.01)
    $prefade=if($s.EventPeriod -eq 0){Build-Scenario (Copy-PreFadeScenario $s) $R}else{$null}
    Add-Member -InputObject $m -NotePropertyName LowRateValue -NotePropertyValue $low.PerShare
    Add-Member -InputObject $m -NotePropertyName HighRateValue -NotePropertyValue $high.PerShare
    Add-Member -InputObject $m -NotePropertyName PreFadeValue -NotePropertyValue $(if($null -ne $prefade){$prefade.PerShare}else{[decimal]0})
    $Models+=$m
}

Write-Output ('TEST|1/8={0}' -f $KnownTest)
Write-Output ('CONSTANTS|Treasury={0}|ERP={1}|r={2}|g={3}|Shares={4}|ExcessAssets={5}|LatestIC={6}|L={7}|OpeningPPE={8}|OpeningIC={9}|Q4Implied={10}' -f (F $Treasury10Y),(F $ImpliedERP),(F $R),(F $G),(N $Shares),(N $ExcessAssets),(N $InvestedCapitalLatest),(F $L),(N $OpeningPPE),(N $OpeningIC),(N $Q4RevenueImplied))
Write-Output ('RUNRATE|Revenue={0}|NormOpMargin={1}|Capex={2}|DA={3}|Tax={4}' -f (N ([decimal]2415.631*4)),(P (([decimal]453.653-[decimal]134.500)/[decimal]2415.631)),(N (([decimal]277.056-[decimal]127.380)*4)),(N $Q2DARunRateAnnual),(P ([decimal]0.296)))

foreach($m in $Models){
    $s=$m.Scenario
    Write-Output ('SCENARIO|{0}|{1}|Prob={2}|PerShare={3}|Unfloored={4}|Equity={5}|PVFuture={6}|LowRate={7}|HighRate={8}|PreFade={9}' -f $s.Id,$s.Name,(P $s.Probability),($m.PerShare.ToString('0.00')),($m.UnflooredPerShare.ToString('0.00')),(N $m.Equity),(N $m.PVFuture),($m.LowRateValue.ToString('0.00')),($m.HighRateValue.ToString('0.00')),($m.PreFadeValue.ToString('0.00')))
    Write-Output 'OPERATING|T|End|Americas|China|ROW|Revenue|GrossProfit|GrossM|OpIncome|OpM|Interest|TaxExpense|TaxRate|NetIncome|SBC|DA|Capex|dNWC|OtherReinv|NetBorrow|OwnerCash|OwnerCashM|DF|PV'
    foreach($x in $m.Rows){
        Write-Output ('OPERATING|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}|{22}|{23}' -f $x.T,$x.EndDate,(N $x.A),(N $x.C),(N $x.W),(N $x.Revenue),(N $x.GrossProfit),(P $x.GrossMargin),(N $x.OpIncome),(P $x.OpMargin),(N $x.Interest),(N $x.Tax),(P $x.TaxRate),(N $x.NetIncome),(N $x.SBC),(N $x.DA),(N $x.Capex),(N $x.WCInvestment),(N $x.OtherReinvestment),(N $x.NetBorrowing),(N $x.OwnerCash),(P $x.OwnerCashMargin),(F $x.DiscountFactor),(N $x.PV))
    }
    Write-Output 'BALANCE|T|EndNWC|EndPPE|NetLease|OtherNetOpAssets|InvestedCapital|Debt'
    foreach($x in $m.Rows){Write-Output ('BALANCE|{0}|{1}|{2}|{3}|{4}|{5}|{6}' -f $x.T,(N $x.NWC),(N $x.PPE),(N $x.NetLease),(N $x.OtherNetAssets),(N $x.InvestedCapital),(N $x.Debt))}
    Write-Output 'TESTS_A|T|Distress|AmerComp|Amer2+|Product|GrossM|Gross2>=57|OwnerCashM|RenewalPass'
    foreach($x in $m.Rows){Write-Output ('TESTS_A|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}' -f $x.T,$x.Distress,(P $x.AmerComp),$x.Amer2,$x.Product,(P $x.GrossMargin),$x.GM2,(P $x.OwnerCashMargin),$x.RenewalPass)}
    Write-Output 'TESTS_B|T|IntlShare|IntlComp|Intl2+|ChinaROWProfit|IntlOpIncrease|AmerOpDecline|Offset|PositiveOCFCount|PivotGate|PivotFinal|Assigned'
    foreach($x in $m.Rows){Write-Output ('TESTS_B|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}' -f $x.T,(P $x.IntlShare),(P $x.IntlComp),$x.Intl2,$x.SegProf,(N $x.IntlOpIncrease),(N $x.AmerOpDecline),$x.Offset,$x.PositiveOCFCount,$x.PivotGate,$x.PivotFinal,$x.Assigned)}
    if($null -ne $m.Terminal){
        $z=$m.Terminal
        Write-Output ('TERMINAL|Revenue={0}|GrossM={1}|OpM={2}|NI={3}|DA={4}|Capex={5}|NWC={6}|dNWC={7}|OtherReinv={8}|NetInv={9}|Borrow={10}|OwnerCash={11}|PPE={12}|NetLease={13}|IC={14}|ReinvRate={15}|gOverReinv={16}|BSRONC={17}|TV={18}' -f (N $z.Revenue),(P $z.GrossMargin),(P $z.OpMargin),(N $z.NetIncome),(N $z.DA),(N $z.Capex),(N $z.NWC),(N $z.WCInvestment),(N $z.OtherReinvestment),(N $z.NetInvestment),(N $z.NetBorrowing),(N $z.OwnerCash),(N $z.PPE),(N $z.NetLease),(N $z.InvestedCapital),(P $z.ReinvestmentRate),(P $z.ImpliedRONC),(P $z.BalanceSheetRONC),(N $z.TerminalValue))
    } else {
        Write-Output 'TERMINAL|Common recovery=0.0|TerminalValue=0.0'
    }
}

[decimal]$probSum=($Scenarios | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
[decimal]$weighted=($Models | ForEach-Object {$_.PerShare*$_.Scenario.Probability} | Measure-Object -Sum).Sum
if ($probSum -ne [decimal]1) { throw "Probabilities do not sum to one: $probSum" }
foreach ($m in $Models) {
    foreach ($x in $m.Rows) {
        if (($x.A+$x.C+$x.W) -ne $x.Revenue) { throw "$($m.Scenario.Id) P$($x.T) revenue identity failed" }
        [decimal]$bridge = $x.NetIncome+$x.DA-$x.Capex-$x.WCInvestment-$x.OtherReinvestment+$x.NetBorrowing
        if ($bridge -ne $x.OwnerCash) { throw "$($m.Scenario.Id) P$($x.T) owner-cash bridge failed" }
        if ($x.NetBorrowing -ne [decimal]0) { throw "$($m.Scenario.Id) P$($x.T) L=0 borrowing check failed" }
    }
    if (($null -ne $m.Terminal) -and (($m.Terminal.ImpliedRONC -gt $R) -or ($m.Terminal.BalanceSheetRONC -gt $R))) {
        throw "$($m.Scenario.Id) terminal return exceeds hurdle without structural-moat support"
    }
}
Write-Output 'CHECKS|probability=1|revenue identities=pass|owner-cash bridges=pass|L=0 borrowing=pass|terminal return<=r=pass'
Write-Output ('TOTAL|Probability={0}|WeightedPerShare={1}' -f (F $probSum),($weighted.ToString('0.00')))
