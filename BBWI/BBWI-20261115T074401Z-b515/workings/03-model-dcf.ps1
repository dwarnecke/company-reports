# BBWI stage 03 model. All monetary figures are USD millions except per-share data.
# The script deliberately uses [decimal] arithmetic and repeated multiplication for discounting.

$treasury10y = [decimal]0.0515
$impliedErp = [decimal]0.0441
$r = $treasury10y + $impliedErp
$rDown = $r - [decimal]0.0100
$rUp = $r + [decimal]0.0100
$valuationDate = [datetime]'2026-11-15'
$shares = [decimal]202.645313
$excessAssets = [decimal]266
$fy26RevenueMid = [decimal]7054.025

# L is fixed from the latest filed balance sheet, as the policy requires.
# Gross operating invested capital: AR 154 + inventory 883 + other current 138 + PP&E 1,106
# + operating-lease asset 1,012 + goodwill 628 + trade name 165 + other operating assets 53.
$latestFiledDebt = [decimal]3614
$grossOperatingInvestedCapital = [decimal]4139
$L = $latestFiledDebt / $grossOperatingInvestedCapital

# Valuation-date opening debt reflects the documented $250m post-quarter redemption.
$openingDebt = [decimal]3382
$openingWeightedCoupon = (([decimal]444*[decimal]0.0525) + ([decimal]232*[decimal]0.075) + ([decimal]844*[decimal]0.06625) + ([decimal]284*[decimal]0.0695) + ([decimal]802*[decimal]0.06875) + ([decimal]575*[decimal]0.0675) + ([decimal]201*[decimal]0.076)) / $openingDebt
$openingPpe = [decimal]1106
$openingWorkingCapital = [decimal]-195
$openingInvestedCapital = $grossOperatingInvestedCapital

# Period-1 reconciliation inputs.
$q2RevenueAnnualized = [decimal]1514 * 4
$q2CleanOperatingIncome = [decimal]225 - [decimal]80
$q2CleanOperatingMargin = $q2CleanOperatingIncome / [decimal]1514
$q2CapexAnnualized = ([decimal]98 - [decimal]49) * 4
$q2DaAnnualized = ([decimal]120 - [decimal]61) * 4
$q2CleanTaxRate = [decimal]0.280
$fy25Q3Revenue = [decimal]1594
$fy26Q3GuideMidRevenue = $fy25Q3Revenue * (1 - [decimal]0.0375)
$fy26H1Revenue = [decimal]2892
$fy26ImpliedQ4Revenue = $fy26RevenueMid - $fy26H1Revenue - $fy26Q3GuideMidRevenue
$futureQ4Fraction = [decimal]0.90
$futureFy26Q4Revenue = $fy26ImpliedQ4Revenue * $futureQ4Fraction
$fy27ComponentAtFy26RunRate = $fy26H1Revenue + $fy26Q3GuideMidRevenue + ($fy26ImpliedQ4Revenue * (1 - $futureQ4Fraction))

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function DA([string[]]$xs) { return [decimal[]]($xs | ForEach-Object { D $_ }) }
function F1([decimal]$x) { return $x.ToString('N1', [Globalization.CultureInfo]::InvariantCulture) }
function F2([decimal]$x) { return $x.ToString('N2', [Globalization.CultureInfo]::InvariantCulture) }
function FP([decimal]$x) { return ($x * 100).ToString('N2', [Globalization.CultureInfo]::InvariantCulture) + '%' }

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    for ($i = 1; $i -le $period; $i++) { $factor = $factor * (1 + $rate) }
    return $factor
}

function Get-LinearShares([decimal]$start, [decimal]$end) {
    [decimal[]]$out = @()
    for ($i = 0; $i -lt 10; $i++) {
        $out += $start + (($end - $start) * [decimal]$i / [decimal]9)
    }
    return $out
}

function New-Outcome(
    [string]$id, [string]$name, [decimal]$probability, [decimal]$startRevenue,
    [decimal[]]$growth, [decimal[]]$margin, [decimal[]]$capex, [decimal[]]$da,
    [decimal[]]$wc, [decimal[]]$other, [decimal[]]$tax, [decimal[]]$interest,
    [decimal]$terminalGrowth, [decimal]$storeStart, [decimal]$storeEnd,
    [decimal]$directStart, [decimal]$directEnd
) {
    $store = Get-LinearShares $storeStart $storeEnd
    $direct = Get-LinearShares $directStart $directEnd
    [decimal[]]$intl = @()
    for ($i = 0; $i -lt 10; $i++) { $intl += 1 - $store[$i] - $direct[$i] }
    return [pscustomobject]@{
        Id=$id; Name=$name; Probability=$probability; StartRevenue=$startRevenue;
        Growth=$growth; Margin=$margin; Capex=$capex; DA=$da; WC=$wc; Other=$other;
        Tax=$tax; Interest=$interest; G=$terminalGrowth; StoreShare=$store;
        DirectShare=$direct; IntlShare=$intl
    }
}

$taxPath = DA @('0.268','0.267','0.265','0.265','0.265','0.265','0.265','0.265','0.265','0.265')

$o1 = New-Outcome 'O1' 'Marketplace Renewal' (D '0.25') (D '7160') `
    (DA @('0.015024','0.035','0.040','0.035','0.030','0.030','0.028','0.027','0.026','0.025')) `
    (DA @('0.150','0.160','0.167','0.172','0.175','0.175','0.174','0.173','0.172','0.170')) `
    (DA @('0.036','0.036','0.036','0.035','0.035','0.038','0.041','0.043','0.046','0.050')) `
    (DA @('0.034','0.034','0.034','0.034','0.034','0.034','0.034','0.0335','0.033','0.033')) `
    (DA @('0.004','0.004','0.003','0.003','0.003','0.002','0.002','0.002','0.001','0.001')) `
    (DA @('0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003')) `
    $taxPath `
    (DA @('0.067','0.067','0.068','0.069','0.070','0.070','0.071','0.071','0.072','0.072')) `
    (D '0.025') (D '0.745') (D '0.720') (D '0.183') (D '0.190')

$o2 = New-Outcome 'O2' 'Cost-Led Plateau' (D '0.44') (D '7054.025') `
    (DA @('0.000','-0.005','0.000','0.0025','0.005','0.0075','0.010','0.012','0.014','0.015')) `
    (DA @('0.140','0.142','0.144','0.145','0.145','0.145','0.145','0.145','0.145','0.145')) `
    (DA @('0.033','0.033','0.033','0.033','0.033','0.035','0.037','0.039','0.0415','0.0437')) `
    (DA @('0.035','0.035','0.0345','0.034','0.034','0.034','0.0335','0.0335','0.033','0.033')) `
    (DA @('0.002','0.002','0.002','0.002','0.002','0.0015','0.001','0.0008','0.0005','0.0005')) `
    (DA @('0.003','0.003','0.003','0.003','0.003','0.002','0.0015','0.001','0.0005','0.000')) `
    $taxPath `
    (DA @('0.067','0.067','0.068','0.069','0.070','0.070','0.071','0.071','0.072','0.072')) `
    (D '0.010') (D '0.745') (D '0.730') (D '0.183') (D '0.185')

$o3 = New-Outcome 'O3' 'Channel Dilution' (D '0.21') (D '6912.945') `
    (DA @('-0.020','-0.020','-0.020','-0.015','-0.010','-0.005','0.000','0.0025','0.005','0.0075')) `
    (DA @('0.120','0.115','0.110','0.108','0.108','0.109','0.110','0.112','0.114','0.115')) `
    (DA @('0.029','0.029','0.029','0.030','0.030','0.032','0.036','0.039','0.042','0.0447')) `
    (DA @('0.037','0.036','0.035','0.034','0.033','0.033','0.032','0.032','0.032','0.032')) `
    (DA @('0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000')) `
    (DA @('0.005','0.005','0.005','0.005','0.005','0.004','0.003','0.002','0.001','0.000')) `
    $taxPath `
    (DA @('0.067','0.070','0.076','0.080','0.0825','0.085','0.085','0.085','0.085','0.085')) `
    (D '0.010') (D '0.730') (D '0.600') (D '0.190') (D '0.250')

$o4 = New-Outcome 'O4' 'Brand Rejection' (D '0.08') (D '6630.784') `
    (DA @('-0.060','-0.060','-0.050','-0.040','-0.030','-0.020','-0.010','0.000','0.000','0.000')) `
    (DA @('0.080','0.070','0.060','0.055','0.055','0.058','0.060','0.065','0.070','0.075')) `
    (DA @('0.024','0.022','0.020','0.020','0.022','0.024','0.026','0.028','0.030','0.030')) `
    (DA @('0.0356','0.035','0.034','0.033','0.032','0.031','0.030','0.030','0.030','0.030')) `
    (DA @('-0.005','-0.005','-0.005','-0.003','-0.002','0.000','0.000','0.000','0.000','0.000')) `
    (DA @('0.010','0.010','0.010','0.008','0.006','0.004','0.002','0.000','0.000','0.000')) `
    $taxPath `
    (DA @('0.067','0.075','0.090','0.100','0.100','0.100','0.100','0.100','0.100','0.100')) `
    (D '0.000') (D '0.750') (D '0.700') (D '0.180') (D '0.210')

$outcomes = @($o1,$o2,$o3,$o4)

function Get-Dcf([object]$o, [decimal]$discountRate, [bool]$useBorrowing) {
    [decimal[]]$revenue=@(); [decimal[]]$storeRev=@(); [decimal[]]$directRev=@(); [decimal[]]$intlRev=@()
    [decimal[]]$opIncome=@(); [decimal[]]$interest=@(); [decimal[]]$pretax=@(); [decimal[]]$netIncome=@()
    [decimal[]]$da=@(); [decimal[]]$capex=@(); [decimal[]]$wcInv=@(); [decimal[]]$other=@(); [decimal[]]$netInv=@()
    [decimal[]]$netBorrow=@(); [decimal[]]$ownerCash=@(); [decimal[]]$debt=@(); [decimal[]]$ppe=@()
    [decimal[]]$workingCapital=@(); [decimal[]]$investedCapital=@(); [decimal[]]$pv=@(); [decimal[]]$nopat=@()
    [decimal]$openDebt=$openingDebt; [decimal]$openPpe=$openingPpe; [decimal]$openWc=$openingWorkingCapital
    [decimal]$openIc=$openingInvestedCapital

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$rev = if ($i -eq 0) { $o.StartRevenue } else { $revenue[$i-1] * (1 + $o.Growth[$i]) }
        $revenue += $rev
        $storeRev += $rev * $o.StoreShare[$i]
        $directRev += $rev * $o.DirectShare[$i]
        $intlRev += $rev * $o.IntlShare[$i]
        [decimal]$op = $rev * $o.Margin[$i]; $opIncome += $op
        [decimal]$int = $openDebt * $o.Interest[$i]; $interest += $int
        [decimal]$pt = $op - $int; $pretax += $pt
        [decimal]$ni = if ($pt -gt 0) { $pt * (1 - $o.Tax[$i]) } else { $pt }
        $netIncome += $ni
        $nopat += $op * (1 - $o.Tax[$i])
        [decimal]$d = $rev * $o.DA[$i]; $da += $d
        [decimal]$c = $rev * $o.Capex[$i]; $capex += $c
        [decimal]$w = $rev * $o.WC[$i]; $wcInv += $w
        [decimal]$oth = $rev * $o.Other[$i]; $other += $oth
        [decimal]$investment = $c - $d + $w + $oth; $netInv += $investment
        [decimal]$nb = if ($useBorrowing) { $L * $investment } else { 0 }; $netBorrow += $nb
        [decimal]$ocf = $ni + $d - $c - $w - $oth + $nb; $ownerCash += $ocf
        [decimal]$endDebt = $openDebt + $nb; $debt += $endDebt
        [decimal]$endPpe = $openPpe + $c - $d; $ppe += $endPpe
        [decimal]$endWc = $openWc + $w; $workingCapital += $endWc
        [decimal]$endIc = $openIc + $investment; $investedCapital += $endIc
        [decimal]$df = Get-DiscountFactor $discountRate ($i+1)
        $pv += $ocf / $df
        $openDebt=$endDebt; $openPpe=$endPpe; $openWc=$endWc; $openIc=$endIc
    }

    [decimal]$rev11 = $revenue[9] * (1 + $o.G)
    [decimal]$op11 = $rev11 * $o.Margin[9]
    [decimal]$int11 = $debt[9] * $o.Interest[9]
    [decimal]$pt11 = $op11 - $int11
    [decimal]$ni11 = if ($pt11 -gt 0) { $pt11 * (1 - $o.Tax[9]) } else { $pt11 }
    [decimal]$d11 = $rev11 * $o.DA[9]
    [decimal]$c11 = $rev11 * $o.Capex[9]
    [decimal]$w11 = $rev11 * $o.WC[9]
    [decimal]$oth11 = $rev11 * $o.Other[9]
    [decimal]$netInv11 = $c11 - $d11 + $w11 + $oth11
    [decimal]$nb11 = if ($useBorrowing) { $L * $netInv11 } else { 0 }
    [decimal]$ownerCash11 = $ni11 + $d11 - $c11 - $w11 - $oth11 + $nb11
    [decimal]$terminal = $ownerCash11 / ($discountRate - $o.G)
    [decimal]$terminalDf = Get-DiscountFactor $discountRate 10
    [decimal]$pvExplicit = ($pv | Measure-Object -Sum).Sum
    [decimal]$equity = $pvExplicit + ($terminal / $terminalDf) + $excessAssets
    [decimal]$perShare = $equity / $shares
    [decimal]$nopat11 = $op11 * (1 - $o.Tax[9])
    [decimal]$reinvRate = if ($nopat11 -ne 0) { $netInv11 / $nopat11 } else { 0 }
    [decimal]$ronic = if ($reinvRate -ne 0) { $o.G / $reinvRate } else { 0 }
    [decimal]$incrementalRoic = if ($netInv11 -ne 0) { ($nopat11 - $nopat[9]) / $netInv11 } else { 0 }
    [decimal]$avgIc10 = ($investedCapital[8] + $investedCapital[9]) / 2
    [decimal]$balanceRoic = $nopat[9] / $avgIc10

    return [pscustomobject]@{
        Revenue=$revenue; StoreRevenue=$storeRev; DirectRevenue=$directRev; IntlRevenue=$intlRev;
        OperatingIncome=$opIncome; Interest=$interest; Pretax=$pretax; NetIncome=$netIncome;
        DA=$da; Capex=$capex; WCInvestment=$wcInv; OtherReinvestment=$other; NetInvestment=$netInv;
        NetBorrowing=$netBorrow; OwnerCash=$ownerCash; Debt=$debt; PPE=$ppe;
        WorkingCapital=$workingCapital; InvestedCapital=$investedCapital; PV=$pv; NOPAT=$nopat;
        Revenue11=$rev11; OperatingIncome11=$op11; NetIncome11=$ni11; DA11=$d11; Capex11=$c11;
        WC11=$w11; Other11=$oth11; NetInvestment11=$netInv11; NetBorrowing11=$nb11;
        OwnerCash11=$ownerCash11; Terminal=$terminal; PVExplicit=$pvExplicit; Equity=$equity;
        PerShare=$perShare; ReinvestmentRate=$reinvRate; RONIC=$ronic;
        IncrementalROIC=$incrementalRoic; BalanceROIC=$balanceRoic
    }
}

function Get-NoFadeOutcome([object]$o) {
    $copy = $o.PSObject.Copy()
    foreach ($field in @('Growth','Margin','Capex','DA','WC','Other')) {
        [decimal[]]$a = @($o.$field)
        for ($i=5; $i -lt 10; $i++) { $a[$i] = $a[4] }
        $copy.$field = $a
    }
    return $copy
}

function Row([string]$label, [decimal[]]$xs, [string]$format='number') {
    $parts = @($label)
    foreach ($x in $xs) {
        $parts += if ($format -eq 'percent') { FP $x } else { F1 $x }
    }
    return '| ' + ($parts -join ' | ') + ' |'
}

Write-Output ('RATE_TEST: 0.0515 + 0.0441 = ' + $r.ToString('0.0000'))
Write-Output ('L_TEST: 3614 / 4139 = ' + $L.ToString('0.0000000000'))
Write-Output ('OPENING_WEIGHTED_COUPON=' + (FP $openingWeightedCoupon))
Write-Output ('P1_RUN_RATE: revenue=' + (F1 $q2RevenueAnnualized) + '; clean operating income=' + (F1 $q2CleanOperatingIncome) + '; clean margin=' + (FP $q2CleanOperatingMargin) + '; capex=' + (F1 $q2CapexAnnualized) + '; D&A=' + (F1 $q2DaAnnualized) + '; tax=' + (FP $q2CleanTaxRate))
Write-Output ('P1_COMPONENTS: FY26 midpoint=' + (F1 $fy26RevenueMid) + '; H1 actual=' + (F1 $fy26H1Revenue) + '; Q3 guide midpoint=' + (F1 $fy26Q3GuideMidRevenue) + '; implied Q4=' + (F1 $fy26ImpliedQ4Revenue) + '; post-valuation Q4=' + (F1 $futureFy26Q4Revenue) + '; next-fiscal-year component at current run rate=' + (F1 $fy27ComponentAtFy26RunRate))
Write-Output ''

$results=@{}
foreach ($o in $outcomes) {
    $central = Get-Dcf $o $r $true
    $zeroBorrow = Get-Dcf $o $r $false
    $lowRate = Get-Dcf $o $rDown $true
    $highRate = Get-Dcf $o $rUp $true
    $noFade = Get-Dcf (Get-NoFadeOutcome $o) $r $true
    $results[$o.Id] = [pscustomobject]@{ Central=$central; ZeroBorrow=$zeroBorrow; LowRate=$lowRate; HighRate=$highRate; NoFade=$noFade }
    Write-Output ('## ' + $o.Id + ' ' + $o.Name)
    Write-Output '| Line | P1 2027-11-15 | P2 2028-11-15 | P3 2029-11-15 | P4 2030-11-15 | P5 2031-11-15 | P6 2032-11-15 | P7 2033-11-15 | P8 2034-11-15 | P9 2035-11-15 | P10 2036-11-15 |'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    Write-Output (Row 'Revenue' $central.Revenue)
    Write-Output (Row 'Store revenue' $central.StoreRevenue)
    Write-Output (Row 'Direct revenue' $central.DirectRevenue)
    Write-Output (Row 'International/other revenue' $central.IntlRevenue)
    Write-Output (Row 'Revenue growth' $o.Growth 'percent')
    Write-Output (Row 'Operating margin' $o.Margin 'percent')
    Write-Output (Row 'Operating income' $central.OperatingIncome)
    Write-Output (Row 'Interest on opening debt' $central.Interest)
    Write-Output (Row 'Interest rate on opening debt' $o.Interest 'percent')
    Write-Output (Row 'Tax rate' $o.Tax 'percent')
    Write-Output (Row 'Net income attributable to common' $central.NetIncome)
    Write-Output (Row 'D&A' $central.DA)
    Write-Output (Row 'Capex' $central.Capex)
    Write-Output (Row 'Working-capital investment' $central.WCInvestment)
    Write-Output (Row 'Other identified reinvestment' $central.OtherReinvestment)
    Write-Output (Row 'Net investment' $central.NetInvestment)
    Write-Output (Row 'Net borrowing' $central.NetBorrowing)
    Write-Output (Row 'Owner cash flow' $central.OwnerCash)
    Write-Output (Row 'Ending debt' $central.Debt)
    Write-Output (Row 'Ending net PP&E' $central.PPE)
    Write-Output (Row 'Ending working capital' $central.WorkingCapital)
    Write-Output (Row 'Ending operating invested capital' $central.InvestedCapital)
    Write-Output ''
    Write-Output ('VALUATION: central/share=' + (F2 $central.PerShare) + '; zero-borrow/share=' + (F2 $zeroBorrow.PerShare) + '; r-100bp=' + (F2 $lowRate.PerShare) + '; r+100bp=' + (F2 $highRate.PerShare) + '; no-fade=' + (F2 $noFade.PerShare))
    Write-Output ('TERMINAL: revenue11=' + (F1 $central.Revenue11) + '; margin=' + (FP $o.Margin[9]) + '; D&A=' + (F1 $central.DA11) + '; capex=' + (F1 $central.Capex11) + '; WC investment=' + (F1 $central.WC11) + '; other reinvestment=' + (F1 $central.Other11) + '; net investment=' + (F1 $central.NetInvestment11) + '; reinvestment rate=' + (FP $central.ReinvestmentRate) + '; g/RR=' + (FP $central.RONIC) + '; incremental balance-sheet ROIC=' + (FP $central.IncrementalROIC) + '; total book ROIC=' + (FP $central.BalanceROIC) + '; owner cash11=' + (F1 $central.OwnerCash11) + '; TV=' + (F1 $central.Terminal))
    Write-Output ''
}

# O5 is a three-period failure path followed by a restructuring; no terminal going-concern value.
$o5Revenue = DA @('6348.623','5586.788','4748.770')
$o5Margin = DA @('0.030','0.000','-0.030')
$o5CapexRatio = DA @('0.018','0.015','0.010')
$o5DaRatio = DA @('0.03718','0.03580','0.03159')
$o5WcRatio = DA @('0.035','0.040','0.050')
$o5OtherRatio = DA @('0.020','0.020','0.015')
$o5InterestRate = DA @('0.070','0.100','0.120')
[decimal[]]$o5Interest=@(); [decimal[]]$o5Ni=@(); [decimal[]]$o5Da=@(); [decimal[]]$o5Capex=@(); [decimal[]]$o5Wc=@(); [decimal[]]$o5Other=@(); [decimal[]]$o5Owner=@(); [decimal[]]$o5Debt=@(); [decimal[]]$o5Ic=@()
[decimal]$o5OpenDebt=$openingDebt; [decimal]$o5OpenIc=$openingInvestedCapital; [decimal]$o5Pv=0; [decimal]$o5PvDown=0; [decimal]$o5PvUp=0
for ($i=0; $i -lt 3; $i++) {
    [decimal]$op=$o5Revenue[$i]*$o5Margin[$i]
    [decimal]$int=$o5OpenDebt*$o5InterestRate[$i]; $o5Interest += $int
    [decimal]$ni=$op-$int; $o5Ni += $ni
    [decimal]$d=$o5Revenue[$i]*$o5DaRatio[$i]; $o5Da += $d
    [decimal]$c=$o5Revenue[$i]*$o5CapexRatio[$i]; $o5Capex += $c
    [decimal]$w=$o5Revenue[$i]*$o5WcRatio[$i]; $o5Wc += $w
    [decimal]$oth=$o5Revenue[$i]*$o5OtherRatio[$i]; $o5Other += $oth
    [decimal]$inv=$c-$d+$w+$oth
    [decimal]$ocf=$ni+$d-$c-$w-$oth; $o5Owner += $ocf
    $o5Debt += $o5OpenDebt
    $o5OpenIc += $inv; $o5Ic += $o5OpenIc
    $o5Pv += $ocf/(Get-DiscountFactor $r ($i+1))
    $o5PvDown += $ocf/(Get-DiscountFactor $rDown ($i+1))
    $o5PvUp += $ocf/(Get-DiscountFactor $rUp ($i+1))
}
[decimal]$o5UnflooredEquity=$excessAssets+$o5Pv
[decimal]$o5UnflooredPerShare=$o5UnflooredEquity/$shares
[decimal]$o5PerShare=if($o5UnflooredPerShare -gt 0){$o5UnflooredPerShare}else{0}
[decimal]$o5Low=($excessAssets+$o5PvDown)/$shares; if($o5Low -lt 0){$o5Low=0}
[decimal]$o5High=($excessAssets+$o5PvUp)/$shares; if($o5High -lt 0){$o5High=0}
Write-Output '## O5 Debt Restructuring'
Write-Output '| Line | P1 2027-11-15 | P2 2028-11-15 | P3 2029-11-15 / event |'
Write-Output '|---|---:|---:|---:|'
Write-Output (Row 'Revenue' $o5Revenue)
Write-Output (Row 'Operating margin' $o5Margin 'percent')
Write-Output (Row 'Interest on opening debt' $o5Interest)
Write-Output (Row 'Net income attributable to common' $o5Ni)
Write-Output (Row 'D&A' $o5Da)
Write-Output (Row 'Capex' $o5Capex)
Write-Output (Row 'Working-capital investment / supplier-finance unwind' $o5Wc)
Write-Output (Row 'Other identified reinvestment' $o5Other)
Write-Output (Row 'Net borrowing (failed access)' (DA @('0','0','0')))
Write-Output (Row 'Owner cash flow / owner funding' $o5Owner)
Write-Output (Row 'Ending debt before event' $o5Debt)
Write-Output (Row 'Ending operating invested capital' $o5Ic)
Write-Output ('VALUATION: unfloored equity=' + (F1 $o5UnflooredEquity) + '; unfloored/share=' + (F2 $o5UnflooredPerShare) + '; reported/share=' + (F2 $o5PerShare) + '; zero-borrow/share=' + (F2 $o5PerShare) + '; r-100bp=' + (F2 $o5Low) + '; r+100bp=' + (F2 $o5High) + '; common recovery=0.0')

[decimal]$weighted = $o1.Probability*$results['O1'].Central.PerShare + $o2.Probability*$results['O2'].Central.PerShare + $o3.Probability*$results['O3'].Central.PerShare + $o4.Probability*$results['O4'].Central.PerShare + (D '0.02')*$o5PerShare
[decimal]$weightedZero = $o1.Probability*$results['O1'].ZeroBorrow.PerShare + $o2.Probability*$results['O2'].ZeroBorrow.PerShare + $o3.Probability*$results['O3'].ZeroBorrow.PerShare + $o4.Probability*$results['O4'].ZeroBorrow.PerShare + (D '0.02')*$o5PerShare
[decimal]$weightedLow = $o1.Probability*$results['O1'].LowRate.PerShare + $o2.Probability*$results['O2'].LowRate.PerShare + $o3.Probability*$results['O3'].LowRate.PerShare + $o4.Probability*$results['O4'].LowRate.PerShare + (D '0.02')*$o5Low
[decimal]$weightedHigh = $o1.Probability*$results['O1'].HighRate.PerShare + $o2.Probability*$results['O2'].HighRate.PerShare + $o3.Probability*$results['O3'].HighRate.PerShare + $o4.Probability*$results['O4'].HighRate.PerShare + (D '0.02')*$o5High
[decimal]$weightedNoFade = $o1.Probability*$results['O1'].NoFade.PerShare + $o2.Probability*$results['O2'].NoFade.PerShare + $o3.Probability*$results['O3'].NoFade.PerShare + $o4.Probability*$results['O4'].NoFade.PerShare + (D '0.02')*$o5PerShare
Write-Output ''
Write-Output ('WEIGHTED_VALUE_PER_SHARE=' + (F2 $weighted))
Write-Output ('WEIGHTED_ZERO_BORROW=' + (F2 $weightedZero) + '; WEIGHTED_R_MINUS_100BP=' + (F2 $weightedLow) + '; WEIGHTED_R_PLUS_100BP=' + (F2 $weightedHigh) + '; WEIGHTED_NO_FADE=' + (F2 $weightedNoFade))
