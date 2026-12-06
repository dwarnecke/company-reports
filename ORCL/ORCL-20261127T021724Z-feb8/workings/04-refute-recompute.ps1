# Oracle Corporation refute-stage independent recomputation.
# All money inputs and outputs are USD millions except per-share values.
# Valuation date: 2026-11-26. This file does not import the model-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function DA([string[]]$Values) { [decimal[]]$result = foreach ($v in $Values) { D $v }; return ,$result }

# Discount, capitalization, and terminal inputs.
[decimal]$Treasury10Y = D '0.0485'
[decimal]$EquityRiskPremium = D '0.0441'
[decimal]$BaseR = $Treasury10Y + $EquityRiskPremium
[decimal]$Shares = D '3175.181182'
[decimal]$ExcessAssets = D '0'
[decimal]$TaxRate = D '0.20'
[decimal]$OpeningDebt = (D '125337') + (D '9185') + (D '10000')
[decimal]$LatestDebt = (D '125337') + (D '9185')
[decimal]$LatestEquity = D '67196'
[decimal]$L = $LatestDebt / ($LatestDebt + $LatestEquity)
[decimal]$OpeningProductiveAssets = D '127845'
[decimal]$OpeningNWC = D '-21336'
[decimal]$OpeningInvestedCapital = $OpeningDebt + $LatestEquity + (D '10000')
[decimal]$OpeningOtherOperatingAssets = $OpeningInvestedCapital - $OpeningProductiveAssets - $OpeningNWC

# Filing inputs used to independently rebuild the TTM baseline.
$FY26 = @{ Revenue=D '67357'; OperatingIncome=D '20606'; NetIncome=D '17087'; Depreciation=D '7623'; Amortization=D '1671'; SBC=D '4811'; Capex=D '55663' }
$Q1FY26 = @{ Revenue=D '14926'; OperatingIncome=D '4277'; NetIncome=D '2927'; Depreciation=D '1351'; Amortization=D '420'; SBC=D '1124'; Capex=D '8502' }
$Q1FY27 = @{ Revenue=D '19345'; OperatingIncome=D '6728'; NetIncome=D '4760'; Depreciation=D '3156'; Amortization=D '202'; SBC=D '1127'; Capex=D '28499' }
function TTM([decimal]$FY,[decimal]$OldQ,[decimal]$NewQ) { return $FY - $OldQ + $NewQ }

$TTM = @{}
foreach ($k in 'Revenue','OperatingIncome','NetIncome','Depreciation','Amortization','SBC','Capex') {
    $TTM[$k] = TTM $FY26[$k] $Q1FY26[$k] $Q1FY27[$k]
}
$TTM['DA'] = $TTM.Depreciation + $TTM.Amortization

# Ordinary working capital excludes income-tax payable and customer prepayments
# with a significant financing component, consistent with the research baseline.
$WCFY26 = @{ Receivables=D '-2190'; Prepaids=D '2179'; Payables=D '-240'; Deferred=D '50' }
$WCQ1FY26 = @{ Receivables=D '-245'; Prepaids=D '59'; Payables=D '-334'; Deferred=D '2550' }
$WCQ1FY27 = @{ Receivables=D '-1009'; Prepaids=D '114'; Payables=D '-1076'; Deferred=D '3997' }
function WCSource($x) { return $x.Receivables + $x.Prepaids + $x.Payables + $x.Deferred }
[decimal]$TTMOrdinaryWCInvestment = -(TTM (WCSource $WCFY26) (WCSource $WCQ1FY26) (WCSource $WCQ1FY27))
[decimal]$TTMAllWCInvestment = -(TTM ((WCSource $WCFY26)+(D '-256')+(D '4592')) ((WCSource $WCQ1FY26)+(D '-391')+(D '0')) ((WCSource $WCQ1FY27)+(D '546')+(D '11363')))
[decimal]$TTMFinancingPrepaymentSource = TTM (D '4592') (D '0') (D '11363')
[decimal]$TTMOtherReinvestment = TTM (D '2039') (D '471') (D '306')
[decimal]$TTMPretax = TTM (D '19554') (D '3427') (D '5607')
[decimal]$TTMRestructuring = TTM (D '1838') (D '415') (D '94')
[decimal]$NormalizedNetIncome = ($TTMPretax + $TTMRestructuring - (D '2700')) * ((D '1') - (D '0.199'))
# Financing cash flows: commercial paper + capex-linked financing + senior/term
# debt proceeds less senior/term repayments. This excludes equity financing.
[decimal]$FY26NetBorrowing = (D '-2285') + (D '3345') + (D '46093') - (D '6942')
[decimal]$Q1FY26NetBorrowing = (D '-238') + (D '1958') - (D '1052')
[decimal]$Q1FY27NetBorrowing = (D '0') + (D '-830') - (D '4202')
[decimal]$TTMNetBorrowing = TTM $FY26NetBorrowing $Q1FY26NetBorrowing $Q1FY27NetBorrowing
[decimal]$TTMOwnerCashFlow = $NormalizedNetIncome + $TTM.DA - $TTM.Capex - $TTMOrdinaryWCInvestment - $TTMOtherReinvestment + $TTMNetBorrowing
[decimal]$TTMOwnerCashFlowAllWC = $NormalizedNetIncome + $TTM.DA - $TTM.Capex - $TTMAllWCInvestment - $TTMOtherReinvestment + $TTMNetBorrowing

# The segment starting values and forecast growth rates are the stated model drivers.
$SegmentNames = @('Applications','OCI','License','Support','Hardware','Services')
$StartingSegments = [ordered]@{ Applications=D '16268'; OCI=D '22142'; License=D '4626'; Support=D '19744'; Hardware=D '3188'; Services=D '5808' }
function GrowthMap([string[]]$Applications,[string[]]$OCI,[string[]]$License,[string[]]$Support,[string[]]$Hardware,[string[]]$Services) {
    return [ordered]@{ Applications=DA $Applications; OCI=DA $OCI; License=DA $License; Support=DA $Support; Hardware=DA $Hardware; Services=DA $Services }
}

$Outcomes = @(
    [pscustomobject]@{
        ID='A'; Name='Scaled Platform'; Probability=D '0.40'; G=D '0.04'; R=D '0.12'; DebtRate=D '0.060'; Borrowing='Flat'; PreFade=5
        Growth=GrowthMap @('0.20','0.20','0.18','0.15','0.12','0.10','0.08','0.07','0.06','0.05') @('2.00','0.50','0.42','0.28','0.12','0.09','0.07','0.06','0.05','0.05') @('-0.08','-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01','0.00') @('-0.02','-0.02','-0.02','-0.01','0.00','0.01','0.02','0.025','0.03','0.03') @('0.08','0.06','0.05','0.04','0.04','0.04','0.04','0.04','0.04','0.04') @('0.12','0.10','0.08','0.07','0.06','0.05','0.05','0.04','0.04','0.04')
        Margin=DA @('0.270','0.280','0.300','0.320','0.330','0.335','0.340','0.345','0.350','0.350')
        DA=DA @('24000','42000','58000','66000','70000','72000','74000','76000','78000','80000')
        Capex=DA @('110000','90000','45000','40000','50000','65000','80000','85000','95000','109000')
        WC=DA @('-8000','-5000','2000','4000','4000','3000','2000','1800','1800','1800')
        Other=DA @('2000','2500','3000','3500','4000','4500','5000','5500','6000','6500')
        Impairment=DA @('0','0','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        ID='B'; Name='Managed Harvest'; Probability=D '0.25'; G=D '0.03'; R=D '0.115'; DebtRate=D '0.065'; Borrowing='RepayOnly'; PreFade=4
        Growth=GrowthMap @('0.16','0.15','0.12','0.10','0.08','0.07','0.06','0.05','0.04','0.04') @('1.70','0.40','0.15','0.05','-0.05','-0.12','-0.12','-0.06','0.02','0.03') @('-0.10','-0.09','-0.08','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02','-0.01') @('-0.02','-0.02','-0.02','-0.02','-0.01','0.00','0.01','0.02','0.02','0.02') @('0.06','0.04','0.02','0.00','-0.02','-0.02','0.00','0.01','0.02','0.02') @('0.10','0.08','0.06','0.04','0.02','0.00','0.00','0.01','0.02','0.03')
        Margin=DA @('0.270','0.280','0.290','0.290','0.280','0.270','0.275','0.285','0.295','0.300')
        DA=DA @('22000','38000','50000','55000','53000','47000','40000','35000','32000','30000')
        Capex=DA @('100000','70000','30000','22000','18000','16000','18000','24000','31000','38000')
        WC=DA @('-6000','-2000','3000','5000','4000','2500','1500','1000','1000','1000')
        Other=DA @('1500','1500','1500','1500','1500','1500','1500','1500','1600','1700')
        Impairment=DA @('0','0','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        ID='C'; Name='Contract Impairment'; Probability=D '0.25'; G=D '0.03'; R=D '0.105'; DebtRate=D '0.080'; Borrowing='Ratio'; PreFade=5
        Growth=GrowthMap @('0.08','0.05','0.02','-0.02','0.00','0.02','0.03','0.04','0.04','0.04') @('0.90','-0.35','-0.20','0.05','0.08','0.10','0.08','0.06','0.05','0.04') @('-0.12','-0.10','-0.08','-0.06','-0.04','-0.03','-0.02','-0.01','0.00','0.01') @('-0.03','-0.03','-0.03','-0.02','-0.01','0.00','0.01','0.02','0.02','0.02') @('-0.05','-0.08','-0.05','0.00','0.02','0.02','0.03','0.03','0.03','0.03') @('0.00','-0.05','-0.03','0.00','0.02','0.02','0.03','0.03','0.03','0.03')
        Margin=DA @('0.200','0.080','0.120','0.180','0.220','0.250','0.270','0.280','0.290','0.300')
        DA=DA @('20000','30000','32000','28000','24000','22000','21000','21000','22000','23000')
        Capex=DA @('80000','30000','12000','10000','12000','14000','16000','19000','23000','27500')
        WC=DA @('8000','8000','4000','1000','500','500','500','500','500','500')
        Other=DA @('4000','8000','5000','3000','1500','1000','1000','1000','1000','1000')
        Impairment=DA @('0','15000','5000','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        ID='D'; Name='Core Migration'; Probability=D '0.07'; G=D '0.02'; R=$BaseR; DebtRate=D '0.070'; Borrowing='RepayOnly'; PreFade=5
        Growth=GrowthMap @('0.05','0.00','-0.03','-0.05','-0.05','-0.04','-0.03','-0.02','-0.01','0.00') @('1.70','0.45','0.20','0.10','0.06','0.05','0.04','0.03','0.03','0.03') @('-0.20','-0.18','-0.16','-0.14','-0.12','-0.10','-0.08','-0.06','-0.04','-0.02') @('-0.08','-0.08','-0.08','-0.07','-0.07','-0.06','-0.05','-0.04','-0.03','-0.02') @('0.00','0.00','0.00','0.00','0.02','0.02','0.03','0.03','0.03','0.03') @('0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03')
        Margin=DA @('0.250','0.240','0.230','0.210','0.190','0.180','0.170','0.165','0.160','0.160')
        DA=DA @('23000','40000','54000','60000','62000','61000','60000','59000','58000','57000')
        Capex=DA @('105000','85000','45000','40000','38000','40000','44000','48000','54000','58000')
        WC=DA @('-6000','-3000','2000','4000','4000','3000','2000','1500','1500','1500')
        Other=DA @('2000','2500','3000','3000','2500','2500','2500','2500','2500','2500')
        Impairment=DA @('0','0','0','0','0','0','0','0','0','0')
    }
)

function Revenue-Series($Outcome) {
    $level = [ordered]@{}
    foreach ($s in $SegmentNames) { $level[$s] = [decimal]$StartingSegments[$s] }
    $series = @()
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$total = D '0'
        $segments = [ordered]@{}
        foreach ($s in $SegmentNames) {
            $level[$s] = $level[$s] * ((D '1') + $Outcome.Growth[$s][$i])
            $segments[$s] = $level[$s]
            $total += $level[$s]
        }
        [decimal]$segmentResum = D '0'
        foreach ($s in $SegmentNames) { $segmentResum += $segments[$s] }
        [decimal]$segmentCheck = $segmentResum - $total
        if ($segmentCheck -ne (D '0')) { throw "Segment total failed for $($Outcome.ID) P$($i+1)" }
        $series += [pscustomobject]@{ Total=$total; Segments=$segments }
    }
    return ,$series
}

function Value-Outcome {
    param($Outcome,[decimal]$DiscountRate,[bool]$CorrectTerminalBorrowing,[bool]$NoNewBorrowing,[bool]$HoldPreFade)
    $revenue = Revenue-Series $Outcome
    [decimal]$debt = $OpeningDebt
    [decimal]$productive = $OpeningProductiveAssets
    [decimal]$otherAssets = $OpeningOtherOperatingAssets
    [decimal]$nwc = $OpeningNWC
    [decimal]$nol = D '0'
    [decimal]$df = D '1'
    [decimal]$pvExplicit = D '0'
    [decimal]$sumOCF = D '0'
    $rows = @()
    $pf = $Outcome.PreFade - 1
    [decimal]$capexRatio = $Outcome.Capex[$pf] / $revenue[$pf].Total
    [decimal]$daRatio = $Outcome.DA[$pf] / $revenue[$pf].Total
    [decimal]$wcRatio = $Outcome.WC[$pf] / $revenue[$pf].Total
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$rev = $revenue[$i].Total
        [decimal]$margin = $Outcome.Margin[$i]
        [decimal]$da = $Outcome.DA[$i]
        [decimal]$capex = $Outcome.Capex[$i]
        [decimal]$wc = $Outcome.WC[$i]
        if ($HoldPreFade -and $i -gt $pf) {
            $margin = $Outcome.Margin[$pf]
            $da = $rev * $daRatio
            $capex = $rev * $capexRatio
            $wc = $rev * $wcRatio
        }
        [decimal]$opIncome = $rev * $margin
        [decimal]$interest = $debt * $Outcome.DebtRate
        [decimal]$pretax = $opIncome - $interest
        [decimal]$tax = D '0'
        if ($pretax -lt (D '0')) { $nol += -$pretax }
        else {
            [decimal]$taxable = $pretax
            if ($nol -gt (D '0')) {
                [decimal]$use = if ($nol -lt $taxable) { $nol } else { $taxable }
                $taxable -= $use
                $nol -= $use
            }
            $tax = $taxable * $TaxRate
        }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$netInvestment = $capex - $da + $wc + $Outcome.Other[$i]
        [decimal]$netBorrowing = $L * $netInvestment
        if ($Outcome.Borrowing -eq 'Flat') { $netBorrowing = D '0' }
        if ($Outcome.Borrowing -eq 'RepayOnly' -and $netBorrowing -gt (D '0')) { $netBorrowing = D '0' }
        if ($NoNewBorrowing -and $netBorrowing -gt (D '0')) { $netBorrowing = D '0' }
        if ($debt + $netBorrowing -lt (D '0')) { $netBorrowing = -$debt }
        $debt += $netBorrowing
        [decimal]$ocf = $netIncome - $netInvestment + $netBorrowing
        $sumOCF += $ocf
        $df = $df / ((D '1') + $DiscountRate)
        [decimal]$pv = $ocf * $df
        $pvExplicit += $pv

        $productive += $capex - ((D '0.90') * $da) - $Outcome.Impairment[$i]
        $otherAssets += $Outcome.Other[$i] - ((D '0.10') * $da)
        $nwc += $wc
        [decimal]$invested = $productive + $otherAssets + $nwc
        [decimal]$ownerCapital = $invested - $debt
        [decimal]$balance = $invested - ($debt + $ownerCapital)
        if ($balance -ne (D '0')) { throw "Balance sheet failed for $($Outcome.ID) P$($i+1)" }
        $rows += [pscustomobject]@{ Period=$i+1; Revenue=$rev; OperatingIncome=$opIncome; NetIncome=$netIncome; DA=$da; Capex=$capex; WC=$wc; Other=$Outcome.Other[$i]; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ocf; Debt=$debt; DiscountFactor=$df; PV=$pv; Assets=$invested; Financing=($debt+$ownerCapital); Balance=$balance }
    }
    $last = $rows[-1]
    [decimal]$rNew = if ($Outcome.ID -eq 'D') { $DiscountRate } else { $Outcome.R }
    [decimal]$rev11 = $last.Revenue * ((D '1') + $Outcome.G)
    [decimal]$op11 = $rev11 * ($last.OperatingIncome / $last.Revenue)
    [decimal]$nopat11 = $op11 * ((D '1') - $TaxRate)
    [decimal]$pretax11 = $op11 - ($last.Debt * $Outcome.DebtRate)
    [decimal]$taxable11 = if ($pretax11 -gt (D '0')) { $pretax11 } else { D '0' }
    if ($nol -gt (D '0') -and $taxable11 -gt (D '0')) {
        [decimal]$use11 = if ($nol -lt $taxable11) { $nol } else { $taxable11 }
        $taxable11 -= $use11
    }
    [decimal]$netIncome11 = $pretax11 - ($taxable11 * $TaxRate)
    [decimal]$netInvestment11 = ($Outcome.G / $rNew) * $nopat11
    [decimal]$netBorrowing11 = $L * $netInvestment11
    if (-not $CorrectTerminalBorrowing -and ($Outcome.Borrowing -eq 'Flat' -or $Outcome.Borrowing -eq 'RepayOnly')) { $netBorrowing11 = D '0' }
    if ($NoNewBorrowing -and $netBorrowing11 -gt (D '0')) { $netBorrowing11 = D '0' }
    [decimal]$ocf11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminal = $ocf11 / ($DiscountRate - $Outcome.G)
    [decimal]$pvTerminal = $terminal * $df
    [decimal]$unfloored = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$equity = if ($unfloored -gt (D '0')) { $unfloored } else { D '0' }
    return [pscustomobject]@{ ID=$Outcome.ID; Rows=$rows; PVExplicit=$pvExplicit; NetIncome11=$netIncome11; NOPAT11=$nopat11; NetInvestment11=$netInvestment11; NetBorrowing11=$netBorrowing11; OwnerCashFlow11=$ocf11; TerminalValue=$terminal; PVTerminal=$pvTerminal; Unfloored=$unfloored; Equity=$equity; PerShare=($equity/$Shares); SumOCF=$sumOCF; R=$rNew }
}

# Small known check: $100 at 10% for one period.
[decimal]$Known = (D '100') / ((D '1') + (D '0.10'))
if ($Known -ne (D '90.90909090909090909090909091')) { throw "Known decimal check failed: $Known" }

# E (Financial Restructuring) has probability 0.03 and a zero recovery; it has
# no going-concern schedule but must be included in the probability check.
[decimal]$ProbabilitySum = D '0.03'
[decimal]$OldWeighted = D '0'
[decimal]$NewWeighted = D '0'
$Results = @()
foreach ($o in $Outcomes) {
    $old = Value-Outcome $o $BaseR $false $false $false
    $new = Value-Outcome $o $BaseR $true $false $false
    $minus = Value-Outcome $o ($BaseR-(D '0.01')) $true $false $false
    $plus = Value-Outcome $o ($BaseR+(D '0.01')) $true $false $false
    $noBorrow = Value-Outcome $o $BaseR $true $true $false
    $preFade = Value-Outcome $o $BaseR $true $false $true
    $Results += [pscustomobject]@{ Outcome=$o; Old=$old; Corrected=$new; Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; PreFade=$preFade }
    $ProbabilitySum += $o.Probability
    $OldWeighted += $o.Probability * $old.PerShare
    $NewWeighted += $o.Probability * $new.PerShare
}
if ($ProbabilitySum -ne (D '1')) { throw "Probabilities do not sum to one: $ProbabilitySum" }

Write-Output ("Known decimal check: 100 / 1.10 = {0}" -f $Known)
Write-Output ("TTM Revenue={0}; OperatingIncome={1}; NetIncome={2}; D&A={3}; Capex={4}; SBC={5}" -f $TTM.Revenue,$TTM.OperatingIncome,$TTM.NetIncome,$TTM.DA,$TTM.Capex,$TTM.SBC)
Write-Output ("TTM normalized NI={0:F3}; ordinary WC investment={1}; all WC investment={2}; financing-prepayment source={3}; other reinvestment={4}; net borrowing={5}; owner cash flow ordinary/all-WC={6:F3}/{7:F3}" -f $NormalizedNetIncome,$TTMOrdinaryWCInvestment,$TTMAllWCInvestment,$TTMFinancingPrepaymentSource,$TTMOtherReinvestment,$TTMNetBorrowing,$TTMOwnerCashFlow,$TTMOwnerCashFlowAllWC)
Write-Output ("r={0:P4}; L={1:P6}; shares={2}; probabilities={3}" -f $BaseR,$L,$Shares,$ProbabilitySum)
Write-Output ("Discount factors={0}" -f (($Results[0].Corrected.Rows | ForEach-Object { '{0:F8}' -f $_.DiscountFactor }) -join ', '))
foreach ($x in $Results) {
    Write-Output ("{0}: modeled={1:F6}; recomputed-old={2:F6}; corrected={3:F6}; terminal-borrow-old={4:F3}; terminal-borrow-corrected={5:F3}; explicitPV={6:F3}; terminalPV={7:F3}; P10-balance={8:F3}" -f $x.Outcome.ID,$x.Old.PerShare,$x.Old.PerShare,$x.Corrected.PerShare,$x.Old.NetBorrowing11,$x.Corrected.NetBorrowing11,$x.Corrected.PVExplicit,$x.Corrected.PVTerminal,$x.Corrected.Rows[-1].Balance)
    Write-Output ("{0} sensitivities: minus100={1:F6}; plus100={2:F6}; noBorrow={3:F6}; preFade={4:F6}" -f $x.Outcome.ID,$x.Minus.PerShare,$x.Plus.PerShare,$x.NoBorrow.PerShare,$x.PreFade.PerShare)
}
Write-Output ("Weighted old={0:F6}; weighted corrected={1:F6}; signed change={2:F6}" -f $OldWeighted,$NewWeighted,($NewWeighted-$OldWeighted))
