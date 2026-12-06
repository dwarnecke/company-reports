$ErrorActionPreference = 'Stop'

# Adient model-stage DCF. USD millions except per-share amounts and ratios.
# Period t is the twelve months ending November 12 in the displayed year.
# The September 30, 2026 balance sheet is carried to the November 12, 2026
# valuation date because no post-balance-sheet transaction balances are filed.
# Cash flows from October 1 through November 12, 2026 are excluded.

$decimalTest = [decimal]2 + [decimal]3
if ($decimalTest -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

function D([string]$value) { return [decimal]$value }
function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return [decimal]0 }
    return [math]::Round(($numerator / $denominator) * [decimal]100, 2)
}
function R2([decimal]$value) { return [math]::Round($value, 2) }

# Common constants.
$treasury10Y = D '0.0510'       # 11/12/2026 Daily Treasury Par Yield Curve
$impliedERP = D '0.0441'        # 11/1/2026 Damodaran TTM adjusted payout
$hurdle = $treasury10Y + $impliedERP
$terminalRateLow = $hurdle - (D '0.01')
$terminalRateHigh = $hurdle + (D '0.01')
$shares = D '76.1'
$excessCash = D '86'

# September 30, 2026 opening operating balance sheet.
$openingDebt = D '2352'
$openingOperatingCash = D '800'
$openingNetPPE = D '1401'
$openingOperatingNWC = (D '1975') + (D '690') + (D '495') - (D '3058') - (D '656')
$openingOtherNetOperatingAssets = D '2634'
$openingInvestedCapital = $openingOperatingCash + $openingNetPPE + $openingOperatingNWC + $openingOtherNetOperatingAssets
$leverageShare = $openingDebt / $openingInvestedCapital

if ($openingInvestedCapital -ne (D '4281')) { throw "Opening invested capital check failed: $openingInvestedCapital" }

$fy26Segments = [ordered]@{
    Americas = D '7369'
    EMEA = D '4742'
    Asia = D '3148'
    CorporateRevenue = D '-91'
}

$fy27Days = D '322'
$fy28StubDays = D '43'
$days = D '365'

# FY2027 company guidance and latest-quarter annualized comparison inputs.
$guidanceRevenueLow=D '14800'; $guidanceRevenueHigh=D '15000'
$guidanceEbitdaLow=D '900'; $guidanceEbitdaHigh=D '925'
$guidanceCapexLow=D '300'; $guidanceCapexHigh=D '325'
$guidanceCashTaxLow=D '105'; $guidanceCashTaxHigh=D '115'
$q4Revenue=D '3730'; $q4AdjustedEbitda=D '229'; $q4Capex=D '106'
$q4DA=(D '75')+(D '12'); $q4CashTax=D '23'

function DecimalArray([string[]]$items) {
    $a = @()
    foreach ($item in $items) { $a += (D $item) }
    return $a
}

function New-OutcomeConfig {
    param(
        [string]$ID,
        [string]$Name,
        [decimal]$Probability,
        [hashtable]$Growth,
        [hashtable]$SegmentMargins,
        [object[]]$CorporateEbitda,
        [object[]]$DAPct,
        [object[]]$CapexPct,
        [object[]]$WCPct,
        [object[]]$OtherPct,
        [object[]]$SBCPct,
        [object[]]$NCIPctAsia,
        [object[]]$TaxRate,
        [object[]]$TaxFloor,
        [object[]]$InterestRate,
        [decimal]$TerminalGrowth,
        [int]$DefaultPeriod
    )
        return [pscustomobject]@{
            ID=$ID; Name=$Name; Probability=$Probability; Growth=$Growth;
            SegmentMargins=$SegmentMargins; CorporateEbitda=$CorporateEbitda;
            DAPct=$DAPct; CapexPct=$CapexPct; WCPct=$WCPct;
            OtherPct=$OtherPct; SBCPct=$SBCPct; NCIPctAsia=$NCIPctAsia;
            TaxRate=$TaxRate; TaxFloor=$TaxFloor; InterestRate=$InterestRate;
            TerminalGrowth=$TerminalGrowth; DefaultPeriod=$DefaultPeriod
        }
    }

# Fiscal-year assumptions FY2027-FY2037. Periods are weighted 322/365 of one
# fiscal year plus 43/365 of the next fiscal year.
$o1 = New-OutcomeConfig -ID 'O1' -Name 'Localized renewal' -Probability (D '0.27') `
    -Growth @{
        Americas=DecimalArray @('-0.008','0.030','0.032','0.030','0.025','0.020','0.018','0.016','0.015','0.014','0.013');
        EMEA=DecimalArray @('-0.020','-0.005','0.000','0.005','0.010','0.010','0.012','0.012','0.013','0.013','0.012');
        Asia=DecimalArray @('0.030','0.070','0.070','0.060','0.050','0.040','0.035','0.030','0.025','0.022','0.020');
        CorporateRevenue=DecimalArray @('0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
    } `
    -SegmentMargins @{
        Americas=DecimalArray @('0.058','0.061','0.063','0.065','0.066','0.067','0.066','0.065','0.065','0.064','0.064');
        EMEA=DecimalArray @('0.030','0.036','0.041','0.046','0.049','0.050','0.050','0.050','0.049','0.049','0.048');
        Asia=DecimalArray @('0.140','0.138','0.133','0.127','0.122','0.120','0.118','0.117','0.116','0.115','0.115')
    } `
    -CorporateEbitda (DecimalArray @('-92','-94','-96','-98','-100','-102','-104','-106','-108','-110','-112')) `
    -DAPct (DecimalArray @('0.0220','0.0218','0.0216','0.0214','0.0212','0.0210','0.0210','0.0210','0.0210','0.0210','0.0210')) `
    -CapexPct (DecimalArray @('0.0210','0.0210','0.0210','0.0210','0.0210','0.0210','0.0212','0.0214','0.0216','0.0218','0.0220')) `
    -WCPct (DecimalArray @('0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010')) `
    -OtherPct (DecimalArray @('0.0065','0.0055','0.0045','0.0038','0.0033','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030')) `
    -SBCPct (DecimalArray @('0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022')) `
    -NCIPctAsia (DecimalArray @('0.026','0.025','0.024','0.023','0.022','0.021','0.020','0.020','0.020','0.020','0.020')) `
    -TaxRate (DecimalArray @('0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25')) `
    -TaxFloor (DecimalArray @('110','105','100','95','90','85','80','75','70','65','60')) `
    -InterestRate (DecimalArray @('0.0775','0.0775','0.0775','0.0775','0.0750','0.0750','0.0750','0.0750','0.0750','0.0750')) `
    -TerminalGrowth (D '0.015') -DefaultPeriod 0

$o2 = New-OutcomeConfig -ID 'O2' -Name 'Managed stagnation' -Probability (D '0.48') `
    -Growth @{
        Americas=DecimalArray @('-0.015','0.000','0.005','0.005','0.007','0.008','0.008','0.009','0.010','0.011','0.011');
        EMEA=DecimalArray @('-0.020','-0.010','-0.005','0.000','0.003','0.005','0.007','0.008','0.009','0.010','0.010');
        Asia=DecimalArray @('0.020','0.030','0.025','0.025','0.023','0.020','0.020','0.018','0.017','0.016','0.015');
        CorporateRevenue=DecimalArray @('0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
    } `
    -SegmentMargins @{
        Americas=DecimalArray @('0.055','0.056','0.057','0.058','0.059','0.059','0.059','0.058','0.058','0.057','0.057');
        EMEA=DecimalArray @('0.027','0.028','0.029','0.030','0.031','0.031','0.030','0.030','0.029','0.029','0.028');
        Asia=DecimalArray @('0.137','0.135','0.133','0.132','0.131','0.130','0.129','0.128','0.127','0.126','0.125')
    } `
    -CorporateEbitda (DecimalArray @('-92','-94','-96','-98','-100','-102','-104','-106','-108','-110','-112')) `
    -DAPct (DecimalArray @('0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220')) `
    -CapexPct (DecimalArray @('0.0205','0.0200','0.0195','0.0192','0.0190','0.0190','0.0192','0.0194','0.0196','0.0198','0.0200')) `
    -WCPct (DecimalArray @('0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010','0.0010')) `
    -OtherPct (DecimalArray @('0.0070','0.0065','0.0060','0.0055','0.0050','0.0045','0.0043','0.0042','0.0041','0.0040','0.0040')) `
    -SBCPct (DecimalArray @('0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022')) `
    -NCIPctAsia (DecimalArray @('0.026','0.026','0.026','0.026','0.026','0.026','0.026','0.026','0.026','0.026','0.026')) `
    -TaxRate (DecimalArray @('0.28','0.28','0.28','0.28','0.28','0.28','0.28','0.28','0.28','0.28','0.28')) `
    -TaxFloor (DecimalArray @('110','105','100','95','90','85','80','75','70','65','60')) `
    -InterestRate (DecimalArray @('0.0775','0.0775','0.0775','0.0775','0.0800','0.0800','0.0800','0.0800','0.0800','0.0800')) `
    -TerminalGrowth (D '0.010') -DefaultPeriod 0

$o3 = New-OutcomeConfig -ID 'O3' -Name 'Customer squeeze' -Probability (D '0.22') `
    -Growth @{
        Americas=DecimalArray @('-0.030','-0.060','-0.050','-0.040','-0.020','-0.010','0.000','0.005','0.007','0.008','0.009');
        EMEA=DecimalArray @('-0.040','-0.070','-0.060','-0.050','-0.030','-0.020','-0.010','0.000','0.005','0.008','0.010');
        Asia=DecimalArray @('0.000','-0.040','-0.040','-0.020','0.000','0.010','0.015','0.015','0.015','0.015','0.015');
        CorporateRevenue=DecimalArray @('0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
    } `
    -SegmentMargins @{
        Americas=DecimalArray @('0.050','0.045','0.042','0.040','0.039','0.040','0.041','0.042','0.043','0.044','0.045');
        EMEA=DecimalArray @('0.018','0.012','0.008','0.005','0.005','0.007','0.010','0.012','0.014','0.015','0.016');
        Asia=DecimalArray @('0.125','0.120','0.115','0.110','0.105','0.103','0.103','0.103','0.102','0.102','0.102')
    } `
    -CorporateEbitda (DecimalArray @('-92','-93','-94','-95','-96','-97','-98','-99','-100','-101','-102')) `
    -DAPct (DecimalArray @('0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220','0.0220')) `
    -CapexPct (DecimalArray @('0.0185','0.0180','0.0175','0.0170','0.0170','0.0172','0.0174','0.0176','0.0178','0.0180','0.0180')) `
    -WCPct (DecimalArray @('-0.0020','-0.0010','0.0000','0.0000','0.0000','0.0000','0.0000','0.0000','0.0000','0.0000','0.0000')) `
    -OtherPct (DecimalArray @('0.0090','0.0090','0.0085','0.0080','0.0075','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')) `
    -SBCPct (DecimalArray @('0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022','0.0022')) `
    -NCIPctAsia (DecimalArray @('0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025')) `
    -TaxRate (DecimalArray @('0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25')) `
    -TaxFloor (DecimalArray @('90','75','60','50','50','50','50','50','50','50','50')) `
    -InterestRate (DecimalArray @('0.0800','0.0825','0.0850','0.0875','0.0950','0.0950','0.0950','0.0950','0.0950','0.0950')) `
    -TerminalGrowth (D '0.000') -DefaultPeriod 0

$o4 = New-OutcomeConfig -ID 'O4' -Name 'Refinancing failure' -Probability (D '0.03') `
    -Growth @{
        Americas=DecimalArray @('-0.050','-0.100','-0.100','-0.080','-0.050','0','0','0','0','0','0');
        EMEA=DecimalArray @('-0.060','-0.100','-0.100','-0.080','-0.050','0','0','0','0','0','0');
        Asia=DecimalArray @('-0.020','-0.080','-0.080','-0.060','-0.040','0','0','0','0','0','0');
        CorporateRevenue=DecimalArray @('0.010','0.010','0.010','0.010','0.010','0','0','0','0','0','0')
    } `
    -SegmentMargins @{
        Americas=DecimalArray @('0.045','0.030','0.015','0.000','-0.010','0','0','0','0','0','0');
        EMEA=DecimalArray @('0.010','0.000','-0.010','-0.020','-0.030','0','0','0','0','0','0');
        Asia=DecimalArray @('0.110','0.080','0.050','0.030','0.020','0','0','0','0','0','0')
    } `
    -CorporateEbitda (DecimalArray @('-92','-93','-94','-95','-96','0','0','0','0','0','0')) `
    -DAPct (DecimalArray @('0.0220','0.0220','0.0220','0.0220','0.0220','0','0','0','0','0','0')) `
    -CapexPct (DecimalArray @('0.0180','0.0160','0.0140','0.0120','0.0100','0','0','0','0','0','0')) `
    -WCPct (DecimalArray @('-0.0030','-0.0040','-0.0040','-0.0030','-0.0020','0','0','0','0','0','0')) `
    -OtherPct (DecimalArray @('0.0100','0.0120','0.0140','0.0160','0.0180','0','0','0','0','0','0')) `
    -SBCPct (DecimalArray @('0.0022','0.0022','0.0022','0.0022','0.0022','0','0','0','0','0','0')) `
    -NCIPctAsia (DecimalArray @('0.025','0.025','0.025','0.025','0.025','0','0','0','0','0','0')) `
    -TaxRate (DecimalArray @('0.25','0.25','0.25','0.25','0.25','0','0','0','0','0','0')) `
    -TaxFloor (DecimalArray @('80','60','40','30','20','0','0','0','0','0','0')) `
    -InterestRate (DecimalArray @('0.0825','0.0900','0.1000','0.1150','0.1300','0','0','0','0','0')) `
    -TerminalGrowth (D '0.000') -DefaultPeriod 5

$configs = @($o1,$o2,$o3,$o4)

function Build-FiscalSeries($config) {
    $series = @{}
    foreach ($segment in @('Americas','EMEA','Asia','CorporateRevenue')) {
        $values = @()
        $opening = $fy26Segments[$segment]
        foreach ($g in $config.Growth[$segment]) {
            $opening = $opening * ((D '1') + $g)
            $values += $opening
        }
        $series[$segment] = $values
    }
    return $series
}

function Weighted-Line($fiscalValues, [int]$index) {
    return ($fiscalValues[$index] * $fy27Days / $days) + ($fiscalValues[$index + 1] * $fy28StubDays / $days)
}

function Build-DCF($config, [decimal]$fundingShare, [decimal]$discountRate) {
    $fiscal = Build-FiscalSeries $config
    $rows = @()
    $debt = $openingDebt
    $netPPE = $openingNetPPE
    $nwc = $openingOperatingNWC
    $otherNOA = $openingOtherNetOperatingAssets
    $discountFactor = D '1'
    $pvExplicit = D '0'

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $periodEnd = ([datetime]'2026-11-12').AddYears($period).ToString('yyyy-MM-dd')
        $isPostDefault = ($config.DefaultPeriod -gt 0 -and $period -ge $config.DefaultPeriod)

        if ($isPostDefault) {
            $discountFactor = $discountFactor * ((D '1') + $discountRate)
            $rows += [pscustomobject]@{
                Period=$period; EndDate=$periodEnd; Americas=D '0'; EMEA=D '0'; Asia=D '0';
                CorpRevenue=D '0'; Revenue=D '0'; AdjustedEBITDA=D '0'; EbitdaMargin=D '0';
                DA=D '0'; SBC=D '0'; EBIT=D '0'; Interest=D '0'; Pretax=D '0'; Tax=D '0';
                NCI=D '0'; NetIncomeCommon=D '0'; Capex=D '0'; WCInvestment=D '0';
                OtherReinvestment=D '0'; NetInvestment=D '0'; NetBorrowing=D '0';
                OwnerCash=D '0'; DiscountFactor=$discountFactor; PVOwnerCash=D '0';
                OperatingCash=D '0'; NetPPE=D '0'; OperatingNWC=D '0'; OtherNOA=D '0';
                InvestedCapital=D '0'; Debt=D '0'; OwnerCapital=D '0'; Event='Default/restructuring; common recovery $0'
            }
            continue
        }

        $americas = Weighted-Line $fiscal.Americas $i
        $emea = Weighted-Line $fiscal.EMEA $i
        $asia = Weighted-Line $fiscal.Asia $i
        $corpRevenue = Weighted-Line $fiscal.CorporateRevenue $i
        $revenue = $americas + $emea + $asia + $corpRevenue

        $americasEbitdaFiscal = @()
        $emeaEbitdaFiscal = @()
        $asiaEbitdaFiscal = @()
        for ($j=0; $j -lt 11; $j++) {
            $americasEbitdaFiscal += $fiscal.Americas[$j] * $config.SegmentMargins.Americas[$j]
            $emeaEbitdaFiscal += $fiscal.EMEA[$j] * $config.SegmentMargins.EMEA[$j]
            $asiaEbitdaFiscal += $fiscal.Asia[$j] * $config.SegmentMargins.Asia[$j]
        }
        $adjustedEbitda = (Weighted-Line $americasEbitdaFiscal $i) +
            (Weighted-Line $emeaEbitdaFiscal $i) + (Weighted-Line $asiaEbitdaFiscal $i) +
            (Weighted-Line $config.CorporateEbitda $i)

        $daFiscal = @(); $capexFiscal=@(); $wcFiscal=@(); $otherFiscal=@(); $sbcFiscal=@(); $nciFiscal=@()
        for ($j=0; $j -lt 11; $j++) {
            $fyRevenue = $fiscal.Americas[$j] + $fiscal.EMEA[$j] + $fiscal.Asia[$j] + $fiscal.CorporateRevenue[$j]
            $daFiscal += $fyRevenue * $config.DAPct[$j]
            $capexFiscal += $fyRevenue * $config.CapexPct[$j]
            $wcFiscal += $fyRevenue * $config.WCPct[$j]
            $otherFiscal += $fyRevenue * $config.OtherPct[$j]
            $sbcFiscal += $fyRevenue * $config.SBCPct[$j]
            $nciFiscal += $fiscal.Asia[$j] * $config.NCIPctAsia[$j]
        }
        $da = Weighted-Line $daFiscal $i
        $capex = Weighted-Line $capexFiscal $i
        $wcInvestment = Weighted-Line $wcFiscal $i
        $otherReinvestment = Weighted-Line $otherFiscal $i
        $sbc = Weighted-Line $sbcFiscal $i
        $nci = Weighted-Line $nciFiscal $i
        $interest = $debt * $config.InterestRate[$i]
        $ebit = $adjustedEbitda - $da - $sbc
        $pretax = $ebit - $interest
        $tax = $config.TaxFloor[$i]
        if ($pretax -gt 0) {
            $percentTax = $pretax * $config.TaxRate[$i]
            if ($percentTax -gt $tax) { $tax = $percentTax }
        }
        $netIncomeCommon = $pretax - $tax - $nci
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $fundingShare * $netInvestment
        $ownerCash = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $debt = $debt + $netBorrowing
        $netPPE = $netPPE + $capex - $da
        $nwc = $nwc + $wcInvestment
        $otherNOA = $otherNOA + $otherReinvestment
        $investedCapital = $openingOperatingCash + $netPPE + $nwc + $otherNOA
        $ownerCapital = $investedCapital - $debt

        $discountFactor = $discountFactor * ((D '1') + $discountRate)
        $pvOwnerCash = $ownerCash / $discountFactor
        $pvExplicit += $pvOwnerCash
        $rows += [pscustomobject]@{
            Period=$period; EndDate=$periodEnd; Americas=$americas; EMEA=$emea; Asia=$asia;
            CorpRevenue=$corpRevenue; Revenue=$revenue; AdjustedEBITDA=$adjustedEbitda;
            EbitdaMargin=$adjustedEbitda/$revenue; DA=$da; SBC=$sbc; EBIT=$ebit;
            Interest=$interest; Pretax=$pretax; Tax=$tax; NCI=$nci; NetIncomeCommon=$netIncomeCommon;
            Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment;
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash;
            DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash; OperatingCash=$openingOperatingCash;
            NetPPE=$netPPE; OperatingNWC=$nwc; OtherNOA=$otherNOA; InvestedCapital=$investedCapital;
            Debt=$debt; OwnerCapital=$ownerCapital; Event='Operating'
        }
    }

    $terminalValue = D '0'; $pvTerminal=D '0'; $terminal=@{}; $unfloored=D '0'
    if ($config.DefaultPeriod -eq 0) {
        $last = $rows[9]
        $g = $config.TerminalGrowth
        $terminalRevenue = $last.Revenue * ((D '1') + $g)
        $terminalEbitda = $last.AdjustedEBITDA * ((D '1') + $g)
        $terminalDA = $last.DA * ((D '1') + $g)
        $terminalCapex = $last.Capex * ((D '1') + $g)
        $terminalWC = $last.WCInvestment * ((D '1') + $g)
        $terminalOther = $last.OtherReinvestment * ((D '1') + $g)
        $terminalNI = $last.NetIncomeCommon * ((D '1') + $g)
        $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
        $terminalNetBorrowing = $fundingShare * $terminalNetInvestment
        $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
        $terminalValue = $terminalOwnerCash / ($discountRate - $g)
        $pvTerminal = $terminalValue / $rows[9].DiscountFactor
        $terminalIC = $last.InvestedCapital + $terminalNetInvestment
        $reinvestmentRate = D '0'
        $gOverReinvestment = D '0'
        $balanceSheetReturn = D '0'
        if ($terminalNI -ne 0) { $reinvestmentRate = $terminalNetInvestment / $terminalNI }
        if ($reinvestmentRate -ne 0) { $gOverReinvestment = $g / $reinvestmentRate }
        if ($terminalNetInvestment -ne 0) { $balanceSheetReturn = ($terminalNI - $last.NetIncomeCommon) / $terminalNetInvestment }
        $terminal = [ordered]@{
            Revenue=$terminalRevenue; Ebitda=$terminalEbitda; EbitdaMargin=$terminalEbitda/$terminalRevenue;
            NetIncomeCommon=$terminalNI; DA=$terminalDA; Capex=$terminalCapex; WCInvestment=$terminalWC;
            OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestment;
            NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash;
            InvestedCapital=$terminalIC; ReinvestmentRate=$reinvestmentRate;
            GOverReinvestment=$gOverReinvestment; BalanceSheetIncrementalReturn=$balanceSheetReturn
        }
    }
    $unfloored = $pvExplicit + $pvTerminal + $excessCash
    $equityValue = $unfloored
    if ($equityValue -lt 0) { $equityValue = D '0' }
    $perShare = $equityValue / $shares
    return [pscustomobject]@{
        Config=$config; Rows=$rows; PVExplicit=$pvExplicit; Terminal=$terminal;
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; UnflooredEquity=$unfloored;
        EquityValue=$equityValue; PerShare=$perShare; FundingShare=$fundingShare;
        DiscountRate=$discountRate
    }
}

function Copy-HoldPreFade($config) {
    # Hold FY2032 (array index 5) growth, margins and reinvestment ratios through FY2037.
    $copy = $config.PSObject.Copy()
    $growth = @{}
    foreach ($segment in @('Americas','EMEA','Asia','CorporateRevenue')) {
        $a=@(); for($i=0;$i -lt 11;$i++){ if($i -le 5){$a += $config.Growth[$segment][$i]}else{$a += $config.Growth[$segment][5]} }
        $growth[$segment]=$a
    }
    $margins=@{}
    foreach ($segment in @('Americas','EMEA','Asia')) {
        $a=@(); for($i=0;$i -lt 11;$i++){ if($i -le 5){$a += $config.SegmentMargins[$segment][$i]}else{$a += $config.SegmentMargins[$segment][5]} }
        $margins[$segment]=$a
    }
    $copy.Growth=$growth; $copy.SegmentMargins=$margins
    foreach($property in @('CorporateEbitda','DAPct','CapexPct','WCPct','OtherPct','SBCPct','NCIPctAsia','TaxRate','TaxFloor','InterestRate')){
        $source=$config.$property; $a=@(); for($i=0;$i -lt $source.Count;$i++){ if($i -le 5){$a += $source[$i]}else{$a += $source[5]} }; $copy.$property=$a
    }
    return $copy
}

$results=@{}; $zeroBorrowResults=@{}; $lowRateResults=@{}; $highRateResults=@{}; $preFadeResults=@{}
foreach($config in $configs){
    $results[$config.ID]=Build-DCF $config $leverageShare $hurdle
    $zeroBorrowResults[$config.ID]=Build-DCF $config (D '0') $hurdle
    $lowRateResults[$config.ID]=Build-DCF $config $leverageShare $terminalRateLow
    $highRateResults[$config.ID]=Build-DCF $config $leverageShare $terminalRateHigh
    if($config.DefaultPeriod -eq 0){ $preFadeResults[$config.ID]=Build-DCF (Copy-HoldPreFade $config) $leverageShare $hurdle }
}

$probabilitySum=($configs | Measure-Object -Property Probability -Sum).Sum
if([math]::Abs([double]($probabilitySum-(D '1'))) -gt 1e-9){ throw "Probability sum failed: $probabilitySum" }
$weightedPerShare=D '0'
$weightedZeroBorrow=D '0'; $weightedLowRate=D '0'; $weightedHighRate=D '0'; $weightedPreFade=D '0'
foreach($config in $configs){
    $weightedPerShare += $config.Probability * $results[$config.ID].PerShare
    $weightedZeroBorrow += $config.Probability * $zeroBorrowResults[$config.ID].PerShare
    $weightedLowRate += $config.Probability * $lowRateResults[$config.ID].PerShare
    $weightedHighRate += $config.Probability * $highRateResults[$config.ID].PerShare
    if($config.DefaultPeriod -eq 0){ $weightedPreFade += $config.Probability * $preFadeResults[$config.ID].PerShare }
}

Write-Output 'COMMON CONSTANTS'
[pscustomobject]@{
    DecimalTest=$decimalTest; Treasury10Y=$treasury10Y; ImpliedERP=$impliedERP; Hurdle=$hurdle;
    Shares=$shares; ExcessCash=$excessCash; OpeningDebt=$openingDebt;
    OpeningInvestedCapital=$openingInvestedCapital; LeverageShare=$leverageShare;
    OpeningOperatingCash=$openingOperatingCash; OpeningNetPPE=$openingNetPPE;
    OpeningOperatingNWC=$openingOperatingNWC; OpeningOtherNOA=$openingOtherNetOperatingAssets
} | Format-List | Out-String | Write-Output

Write-Output 'PERIOD 1 COMPARISON INPUTS'
[pscustomobject]@{
    GuidanceRevenueMid=($guidanceRevenueLow+$guidanceRevenueHigh)/(D '2');
    GuidanceEbitdaMarginMid=(($guidanceEbitdaLow+$guidanceEbitdaHigh)/(D '2'))/(($guidanceRevenueLow+$guidanceRevenueHigh)/(D '2'));
    GuidanceCapexMid=($guidanceCapexLow+$guidanceCapexHigh)/(D '2');
    GuidanceCashTaxMid=($guidanceCashTaxLow+$guidanceCashTaxHigh)/(D '2');
    Q4AnnualizedRevenue=$q4Revenue*(D '4'); Q4EbitdaMargin=$q4AdjustedEbitda/$q4Revenue;
    Q4AnnualizedCapex=$q4Capex*(D '4'); Q4AnnualizedDA=$q4DA*(D '4');
    Q4AnnualizedCashTax=$q4CashTax*(D '4'); FutureFY27Days=$fy27Days; FY28StubDays=$fy28StubDays
} | Format-List | Out-String | Write-Output

foreach($config in $configs){
    $result=$results[$config.ID]
    Write-Output "OUTCOME $($config.ID) $($config.Name)"
    $result.Rows | Select-Object Period,EndDate,
        @{N='Americas';E={R2 $_.Americas}},@{N='EMEA';E={R2 $_.EMEA}},@{N='Asia';E={R2 $_.Asia}},
        @{N='Revenue';E={R2 $_.Revenue}},@{N='AdjEBITDA';E={R2 $_.AdjustedEBITDA}},
        @{N='EBITDAMarginPct';E={Pct $_.AdjustedEBITDA $_.Revenue}},@{N='DA';E={R2 $_.DA}},
        @{N='SBC';E={R2 $_.SBC}},@{N='EBIT';E={R2 $_.EBIT}} |
        Format-Table -AutoSize | Out-String -Width 240 | Write-Output

    Write-Output "OWNER CASH BRIDGE $($config.ID)"
    $result.Rows | Select-Object Period,EndDate,@{N='Interest';E={R2 $_.Interest}},
        @{N='Pretax';E={R2 $_.Pretax}},@{N='Tax';E={R2 $_.Tax}},@{N='NCI';E={R2 $_.NCI}},
        @{N='NICommon';E={R2 $_.NetIncomeCommon}},@{N='Capex';E={R2 $_.Capex}},
        @{N='WCInv';E={R2 $_.WCInvestment}},@{N='OtherReinv';E={R2 $_.OtherReinvestment}},
        @{N='NetBorrow';E={R2 $_.NetBorrowing}},@{N='OwnerCash';E={R2 $_.OwnerCash}},
        @{N='PVOwnerCash';E={R2 $_.PVOwnerCash}} | Format-Table -AutoSize | Out-String -Width 240 | Write-Output

    Write-Output "OPERATING BALANCE SHEET $($config.ID)"
    $result.Rows | Select-Object Period,EndDate,
        @{N='OperatingCash';E={R2 $_.OperatingCash}},@{N='NetPPE';E={R2 $_.NetPPE}},
        @{N='OperatingNWC';E={R2 $_.OperatingNWC}},@{N='OtherNOA';E={R2 $_.OtherNOA}},
        @{N='InvestedCapital';E={R2 $_.InvestedCapital}},@{N='Debt';E={R2 $_.Debt}},
        @{N='OwnerCapital';E={R2 $_.OwnerCapital}},Event | Format-Table -AutoSize | Out-String -Width 240 | Write-Output

    if($config.DefaultPeriod -eq 0){
        Write-Output "TERMINAL $($config.ID)"
        [pscustomobject]@{
            Growth=$config.TerminalGrowth; Revenue=R2 $result.Terminal.Revenue;
            EbitdaMarginPct=Pct $result.Terminal.Ebitda $result.Terminal.Revenue;
            NICommon=R2 $result.Terminal.NetIncomeCommon; DA=R2 $result.Terminal.DA;
            Capex=R2 $result.Terminal.Capex; WCInvestment=R2 $result.Terminal.WCInvestment;
            OtherReinvestment=R2 $result.Terminal.OtherReinvestment;
            NetInvestment=R2 $result.Terminal.NetInvestment; NetBorrowing=R2 $result.Terminal.NetBorrowing;
            OwnerCash=R2 $result.Terminal.OwnerCash; InvestedCapital=R2 $result.Terminal.InvestedCapital;
            ReinvestmentRatePct=Pct $result.Terminal.NetInvestment $result.Terminal.NetIncomeCommon;
            GOverReinvestmentPct=Pct $result.Terminal.GOverReinvestment (D '1');
            BalanceSheetIncrementalReturnPct=Pct $result.Terminal.BalanceSheetIncrementalReturn (D '1')
        } | Format-List | Out-String | Write-Output
    }
    Write-Output "VALUATION $($config.ID)"
    [pscustomobject]@{
        PVExplicit=R2 $result.PVExplicit; TerminalValue=R2 $result.TerminalValue;
        PVTerminal=R2 $result.PVTerminal; ExcessCash=$excessCash;
        UnflooredEquity=R2 $result.UnflooredEquity; EquityValue=R2 $result.EquityValue;
        PerShare=R2 $result.PerShare; ZeroBorrowPerShare=R2 $zeroBorrowResults[$config.ID].PerShare;
        RateMinus100bpPerShare=R2 $lowRateResults[$config.ID].PerShare;
        RatePlus100bpPerShare=R2 $highRateResults[$config.ID].PerShare;
        HoldPreFadePerShare=$(if($config.DefaultPeriod -eq 0){R2 $preFadeResults[$config.ID].PerShare}else{'N/A'})
    } | Format-List | Out-String | Write-Output
}

Write-Output 'WEIGHTED VALUE'
[pscustomobject]@{
    ProbabilitySum=$probabilitySum; WeightedPerShare=R2 $weightedPerShare;
    WeightedZeroBorrowPerShare=R2 $weightedZeroBorrow;
    WeightedRateMinus100bpPerShare=R2 $weightedLowRate;
    WeightedRatePlus100bpPerShare=R2 $weightedHighRate;
    WeightedHoldPreFadePerShare=R2 $weightedPreFade
} | Format-List | Out-String | Write-Output
