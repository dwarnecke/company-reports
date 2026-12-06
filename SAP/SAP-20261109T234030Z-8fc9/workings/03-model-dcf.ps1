# SAP model-stage owner-cash DCF
# Valuation date: 2026-11-09. Periods end each November 8, 2027-2036.
# Financial amounts are EUR millions; per-share values are EUR per ADS.
# This model uses decimal arithmetic and repeated multiplication for discounting.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$test = [decimal]1 + [decimal]2 * [decimal]3
if ($test -ne [decimal]7) { throw "Decimal arithmetic test failed: $test" }

function D([string]$value) { return [decimal]::Parse($value,[Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$value,[int]$places=2) { return $value.ToString("N$places") }
function P([decimal]$value,[int]$places=2) { return ([decimal]100*$value).ToString("N$places") + '%' }

# Common constants required by the policy.
$treasury10Y = D '0.0486' # US Treasury, 2026-11-06, Daily Treasury Par Yield Curve Rates
$impliedErp = D '0.0420'  # Damodaran, 2026-10-01, TTM adjusted payout
$r = $treasury10Y + $impliedErp
$shares = D '1157'        # diluted million ADS/ordinary shares, Q3 2026
$excessLiquidity = D '6763'
$equitySecurities = D '6574'
$excessAssets = $excessLiquidity + $equitySecurities
$openingDebt = D '8550'
$openingInvestedCapital = D '44248'
$L = $openingDebt / $openingInvestedCapital
$nciShare = D '0.01'

# TTM revenue-stream baselines through 2026-09-30.
$baseCloud = D '24521'
$baseSoftwareSupport = D '10745'
$baseServices = D '4121'
$baseRevenue = $baseCloud + $baseSoftwareSupport + $baseServices
$ttmReportedEbit = D '10654'
$ttmSettledTeradata = D '416'
$ttmRestructuring = D '19'
$ttmNormalizedEbit = $ttmReportedEbit+$ttmSettledTeradata+$ttmRestructuring
$ttmNormalizedOperatingMargin = $ttmNormalizedEbit/$baseRevenue

# Latest-quarter annualized reference points for the period-1 checks.
$q3AnnualRevenue = (D '10270') * (D '4')
$q3CapexAnnual = ((D '521') - (D '354')) * (D '4')
$q3DaAnnual = ((D '954') - (D '621')) * (D '4')
$q3NormalizedOperatingMargin = D '0.295'
$q3NormalizedTaxRate = D '0.258'
$fy26ImpliedRevenue = (D '36800') * ((D '1') + (D '0.106'))
$fy26OperatingProfitMid = ((D '11800') + (D '12200')) / (D '2')
$fy26GuidedMargin = $fy26OperatingProfitMid / $fy26ImpliedRevenue
$fy26YtdRevenue = D '29703'
$fy26Q4Revenue = $fy26ImpliedRevenue-$fy26YtdRevenue
$q4DaysRemaining = D '53'
$q4Days = D '92'
$nextYearDaysInPeriod1 = D '312'
$daysInYear = D '365'
$remainingQ4Revenue = $fy26Q4Revenue*$q4DaysRemaining/$q4Days

# Existing effective debt rate was 3.23% in 2025. It fades toward a sustainable
# refinancing rate as the 2027-2033 maturity wall is refinanced.
$interestRates = @((D '0.0323'),(D '0.0350'),(D '0.0400'),(D '0.0450'),(D '0.0450'),(D '0.0450'),(D '0.0450'),(D '0.0450'),(D '0.0450'),(D '0.0450'))

function A([string[]]$values) { return @($values | ForEach-Object { D $_ }) }

$configs = @(
    [pscustomobject]@{
        Id='O1'; Name='AI Data Flywheel'; Probability=D '0.24'; TerminalGrowth=D '0.030'; DefaultPeriod=0;
        CloudGrowth=A @('0.220','0.200','0.170','0.140','0.120','0.100','0.090','0.080','0.070','0.050');
        SoftwareGrowth=A @('-0.080','-0.100','-0.090','-0.070','-0.050','-0.040','-0.030','-0.020','-0.020','-0.020');
        ServicesGrowth=A @('-0.030','-0.020','0.000','0.020','0.030','0.030','0.030','0.030','0.020','0.010');
        OperatingMargin=A @('0.295','0.305','0.315','0.325','0.335','0.340','0.345','0.350','0.350','0.350');
        TaxRate=A @('0.285','0.280','0.275','0.270','0.270','0.270','0.270','0.270','0.270','0.270');
        DaRatio=A @('0.032','0.031','0.030','0.029','0.028','0.027','0.026','0.025','0.025','0.025');
        CapexRatio=A @('0.023','0.023','0.022','0.022','0.021','0.021','0.020','0.020','0.020','0.020');
        WcOnGrowth=A @('0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050');
        OtherReinvestRatio=A @('0.040','0.039','0.038','0.036','0.034','0.033','0.032','0.031','0.030','0.030');
        SbcRatio=A @('0.040','0.039','0.038','0.037','0.036','0.035','0.034','0.033','0.032','0.030');
        PaidAiShare=A @('0.020','0.050','0.080','0.100','0.120','0.140','0.160','0.180','0.200','0.220');
        RetentionProof=@(0,0,0,1,1,1,1,1,1,1); ExternalInterface=@(0,0,0,0,0,0,0,0,0,0); CostCause=@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id='O2'; Name='Suite Migration Harvest'; Probability=D '0.47'; TerminalGrowth=D '0.025'; DefaultPeriod=0;
        CloudGrowth=A @('0.190','0.170','0.140','0.110','0.090','0.080','0.070','0.060','0.050','0.040');
        SoftwareGrowth=A @('-0.090','-0.110','-0.100','-0.080','-0.060','-0.050','-0.040','-0.030','-0.020','-0.020');
        ServicesGrowth=A @('-0.040','-0.030','-0.020','0.000','0.010','0.020','0.020','0.020','0.020','0.010');
        OperatingMargin=A @('0.285','0.292','0.300','0.305','0.310','0.312','0.314','0.315','0.315','0.315');
        TaxRate=A @('0.290','0.285','0.280','0.280','0.280','0.280','0.280','0.280','0.280','0.280');
        DaRatio=A @('0.032','0.031','0.030','0.029','0.028','0.027','0.027','0.026','0.026','0.026');
        CapexRatio=A @('0.020','0.020','0.019','0.019','0.018','0.018','0.018','0.018','0.018','0.018');
        WcOnGrowth=A @('0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050');
        OtherReinvestRatio=A @('0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030');
        SbcRatio=A @('0.040','0.039','0.038','0.037','0.036','0.035','0.034','0.033','0.032','0.032');
        PaidAiShare=A @('0.010','0.020','0.030','0.040','0.050','0.060','0.070','0.080','0.080','0.090');
        RetentionProof=@(0,0,0,0,0,0,0,0,0,0); ExternalInterface=@(0,0,0,0,0,0,0,0,0,0); CostCause=@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        Id='O3'; Name='Costly Cloud Conversion'; Probability=D '0.17'; TerminalGrowth=D '0.020'; DefaultPeriod=0;
        CloudGrowth=A @('0.180','0.160','0.130','0.100','0.080','0.070','0.060','0.050','0.040','0.035');
        SoftwareGrowth=A @('-0.100','-0.120','-0.110','-0.090','-0.070','-0.060','-0.050','-0.040','-0.030','-0.020');
        ServicesGrowth=A @('-0.060','-0.050','-0.040','-0.030','-0.020','-0.010','0.000','0.010','0.010','0.010');
        OperatingMargin=A @('0.265','0.250','0.240','0.230','0.230','0.235','0.240','0.240','0.240','0.240');
        TaxRate=A @('0.290','0.290','0.290','0.290','0.290','0.290','0.290','0.290','0.290','0.290');
        DaRatio=A @('0.034','0.034','0.033','0.033','0.032','0.032','0.031','0.030','0.030','0.030');
        CapexRatio=A @('0.028','0.029','0.029','0.028','0.027','0.027','0.026','0.026','0.025','0.025');
        WcOnGrowth=A @('0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100','0.100');
        OtherReinvestRatio=A @('0.050','0.050','0.050','0.048','0.046','0.045','0.044','0.042','0.040','0.040');
        SbcRatio=A @('0.045','0.045','0.044','0.044','0.043','0.043','0.042','0.041','0.040','0.040');
        PaidAiShare=A @('0.020','0.040','0.060','0.080','0.100','0.110','0.120','0.130','0.140','0.150');
        RetentionProof=@(0,0,0,1,1,1,1,1,1,1); ExternalInterface=@(0,0,0,0,0,0,0,0,0,0); CostCause=@(1,1,1,1,1,1,1,1,1,1)
    },
    [pscustomobject]@{
        Id='O4'; Name='Agent Interface Erosion'; Probability=D '0.11'; TerminalGrowth=D '0.000'; DefaultPeriod=0;
        CloudGrowth=A @('0.140','0.120','0.100','0.000','-0.020','-0.010','0.000','0.010','0.020','0.020');
        SoftwareGrowth=A @('-0.080','-0.100','-0.120','-0.180','-0.150','-0.120','-0.100','-0.080','-0.060','-0.050');
        ServicesGrowth=A @('-0.040','-0.050','-0.060','-0.080','-0.060','-0.040','-0.020','0.000','0.010','0.010');
        OperatingMargin=A @('0.250','0.225','0.200','0.175','0.155','0.145','0.140','0.140','0.140','0.140');
        TaxRate=A @('0.290','0.290','0.290','0.295','0.300','0.300','0.300','0.300','0.300','0.300');
        DaRatio=A @('0.032','0.031','0.030','0.029','0.028','0.027','0.026','0.025','0.025','0.025');
        CapexRatio=A @('0.018','0.018','0.017','0.017','0.016','0.016','0.015','0.015','0.015','0.015');
        WcOnGrowth=A @('0.080','0.080','0.080','0.080','0.080','0.080','0.080','0.080','0.080','0.080');
        OtherReinvestRatio=A @('0.015','0.015','0.014','0.013','0.012','0.011','0.010','0.010','0.010','0.010');
        SbcRatio=A @('0.050','0.050','0.050','0.049','0.048','0.047','0.046','0.045','0.045','0.045');
        PaidAiShare=A @('0.010','0.020','0.030','0.030','0.030','0.030','0.020','0.020','0.020','0.020');
        RetentionProof=@(0,0,0,0,0,0,0,0,0,0); ExternalInterface=@(0,0,0,1,1,1,1,1,1,1); CostCause=@(0,0,1,1,1,1,1,1,1,1)
    },
    [pscustomobject]@{
        Id='O5'; Name='Terminal Distress'; Probability=D '0.01'; TerminalGrowth=D '0.000'; DefaultPeriod=3;
        CloudGrowth=A @('0.050','-0.150','-0.600','0','0','0','0','0','0','0');
        SoftwareGrowth=A @('-0.050','-0.200','-0.700','0','0','0','0','0','0','0');
        ServicesGrowth=A @('-0.050','-0.200','-0.800','0','0','0','0','0','0','0');
        OperatingMargin=A @('0.200','0.050','-0.300','0','0','0','0','0','0','0');
        TaxRate=A @('0.290','0.290','0.000','0','0','0','0','0','0','0');
        DaRatio=A @('0.032','0.032','0.030','0','0','0','0','0','0','0');
        CapexRatio=A @('0.030','0.020','0.005','0','0','0','0','0','0','0');
        WcOnGrowth=A @('0.200','0.200','0.000','0','0','0','0','0','0','0');
        OtherReinvestRatio=A @('0.060','0.040','0.000','0','0','0','0','0','0','0');
        SbcRatio=A @('0.050','0.050','0.000','0','0','0','0','0','0','0');
        PaidAiShare=A @('0.010','0.010','0.000','0','0','0','0','0','0','0');
        RetentionProof=@(0,0,0,0,0,0,0,0,0,0); ExternalInterface=@(0,1,1,0,0,0,0,0,0,0); CostCause=@(1,1,1,0,0,0,0,0,0,0)
    }
)

function Get-Rate($array,[int]$index,[bool]$preFade) {
    if ($preFade -and $index -ge 5) { return [decimal]$array[4] }
    return [decimal]$array[$index]
}

# Price is separated from the net stream-growth assumptions; the residual is
# workload/seat/migration volume (or attrition). This makes each revenue line
# reproducible from price x volume rather than applying an unexplained total.
function Get-PriceRate([string]$id,[string]$stream,[int]$index,[bool]$preFade) {
    $j = if ($preFade -and $index -ge 5) {4} else {$index}
    if ($id -eq 'O1') {
        if ($stream -eq 'Cloud') { return $(if ($j -le 4) {(D '0.040')} else {(D '0.030')}) }
        if ($stream -eq 'Software') { return (D '0.020') }
        return (D '0.030')
    }
    if ($id -eq 'O2') {
        if ($stream -eq 'Cloud') { return $(if ($j -le 4) {(D '0.035')} else {(D '0.030')}) }
        if ($stream -eq 'Software') { return (D '0.020') }
        return (D '0.025')
    }
    if ($id -eq 'O3') {
        if ($stream -eq 'Cloud') { return (D '0.030') }
        return (D '0.020')
    }
    if ($id -eq 'O4') {
        if ($stream -eq 'Cloud') { return $(if ($j -le 2) {(D '0.020')} else {(D '0.010')}) }
        return (D '0.010')
    }
    if ($stream -eq 'Services') { return [decimal]0 }
    return (D '0.010')
}

function Discount-Value($rows,[decimal]$discountRate,[decimal]$terminalGrowth,[decimal]$terminalOwnerCash,[bool]$includeTerminal) {
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $rows) {
        $factor = $factor * ([decimal]1 + $discountRate)
        $pv += [decimal]$row.OwnerCash / $factor
    }
    $terminalValue = [decimal]0
    $terminalPv = [decimal]0
    if ($includeTerminal) {
        $terminalValue = $terminalOwnerCash / ($discountRate - $terminalGrowth)
        $terminalPv = $terminalValue / $factor
        $pv += $terminalPv
    }
    return [pscustomobject]@{PvCash=$pv-$terminalPv; TerminalValue=$terminalValue; PvTerminal=$terminalPv; PvTotal=$pv}
}

function Model-Outcome($cfg,[bool]$zeroNetBorrowing=$false,[bool]$preFade=$false) {
    $rows = @()
    $cloud = $baseCloud; $software = $baseSoftwareSupport; $services = $baseServices
    $debt = $openingDebt; $investedCapital = $openingInvestedCapital; $priorRevenue = $baseRevenue
    $priorRecurring = $baseCloud + $baseSoftwareSupport
    $erosionTriggered = 0; $costTriggered = 0; $aiTriggered = 0
    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        if ($cfg.DefaultPeriod -gt 0 -and $period -gt $cfg.DefaultPeriod) {
            $rows += [pscustomobject]@{Period=$period;EndDate=([datetime]'2026-11-08').AddYears($period).ToString('yyyy-MM-dd');Cloud=[decimal]0;Software=[decimal]0;Services=[decimal]0;Revenue=[decimal]0;RecurringGrowth=[decimal]-1;OperatingMargin=[decimal]0;EBIT=[decimal]0;Interest=[decimal]0;Tax=[decimal]0;NetIncomeCommon=[decimal]0;SBC=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WorkingCapital=[decimal]0;OtherReinvestment=[decimal]0;NetInvestment=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;OwnerCashMargin=[decimal]0;Debt=$debt;OwnerInvestedCapital=$investedCapital-$debt;InvestedCapital=$investedCapital;PaidAiShare=[decimal]0;RetentionProof=0;ExternalInterface=0;CostCause=0;DistressPass=1;ErosionPass=0;CostPass=0;AiPass=0}
            continue
        }
        $cloudGrowth = Get-Rate $cfg.CloudGrowth $i $preFade
        $softwareGrowth = Get-Rate $cfg.SoftwareGrowth $i $preFade
        $servicesGrowth = Get-Rate $cfg.ServicesGrowth $i $preFade
        $cloudPrice = Get-PriceRate $cfg.Id 'Cloud' $i $preFade
        $softwarePrice = Get-PriceRate $cfg.Id 'Software' $i $preFade
        $servicesPrice = Get-PriceRate $cfg.Id 'Services' $i $preFade
        $cloudVolume = ([decimal]1+$cloudGrowth)/([decimal]1+$cloudPrice)-[decimal]1
        $softwareVolume = ([decimal]1+$softwareGrowth)/([decimal]1+$softwarePrice)-[decimal]1
        $servicesVolume = ([decimal]1+$servicesGrowth)/([decimal]1+$servicesPrice)-[decimal]1
        $cloud *= ([decimal]1+$cloudPrice)*([decimal]1+$cloudVolume)
        $software *= ([decimal]1+$softwarePrice)*([decimal]1+$softwareVolume)
        $services *= ([decimal]1+$servicesPrice)*([decimal]1+$servicesVolume)
        $revenue = $cloud + $software + $services
        $recurring = $cloud + $software
        $recurringGrowth = $recurring / $priorRecurring - [decimal]1
        $opMargin = Get-Rate $cfg.OperatingMargin $i $preFade
        $taxRate = Get-Rate $cfg.TaxRate $i $preFade
        $daRatio = Get-Rate $cfg.DaRatio $i $preFade
        $capexRatio = Get-Rate $cfg.CapexRatio $i $preFade
        $wcOnGrowth = Get-Rate $cfg.WcOnGrowth $i $preFade
        $otherRatio = Get-Rate $cfg.OtherReinvestRatio $i $preFade
        $sbcRatio = Get-Rate $cfg.SbcRatio $i $preFade
        $ebit = $revenue * $opMargin
        $interest = $debt * $interestRates[$i]
        $pbt = $ebit - $interest
        $tax = if ($pbt -gt [decimal]0) { $pbt * $taxRate } else { [decimal]0 }
        $netIncome = ($pbt - $tax) * ([decimal]1 - $nciShare)
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $workingCapital = ($revenue - $priorRevenue) * $wcOnGrowth
        $otherReinvestment = $revenue * $otherRatio
        $netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        if ($cfg.Id -eq 'O5' -and $period -eq $cfg.DefaultPeriod) {
            $netBorrowing = [decimal]0
        } elseif ($zeroNetBorrowing) {
            $netBorrowing = [decimal]0
        } else {
            $netBorrowing = $L * $netInvestment
        }
        $ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing
        $ownerCashMargin = if ($revenue -ne [decimal]0) { $ownerCash / $revenue } else { [decimal]0 }
        $endDebt = $debt + $netBorrowing
        $endInvestedCapital = $investedCapital + $netInvestment
        $distressPass = if ($cfg.DefaultPeriod -gt 0 -and $period -ge $cfg.DefaultPeriod) {1} else {0}
        $retention = [int]$cfg.RetentionProof[$i]
        $external = [int]$cfg.ExternalInterface[$i]
        $costCause = [int]$cfg.CostCause[$i]
        $erosionPass = 0; $costPass = 0; $aiPass = 0
        if ($i -ge 1) {
            $prior = $rows[$rows.Count-1]
            if ($external -eq 1 -and $prior.ExternalInterface -eq 1 -and $recurringGrowth -le [decimal]0 -and $prior.RecurringGrowth -le [decimal]0) { $erosionTriggered = 1 }
            # "Two consecutive period ends from P3 onward" makes P4 the first
            # possible trigger because both P3 and P4 must satisfy the test.
            if ($period -ge 4 -and $costCause -eq 1 -and $prior.CostCause -eq 1 -and $ownerCashMargin -le (D '0.16') -and $prior.OwnerCashMargin -le (D '0.16')) { $costTriggered = 1 }
            $paidAi = Get-Rate $cfg.PaidAiShare $i $preFade
            if ($paidAi -ge (D '0.10') -and $prior.PaidAiShare -ge (D '0.10') -and $retention -eq 1 -and $prior.RetentionProof -eq 1 -and $ownerCashMargin -ge (D '0.21') -and $prior.OwnerCashMargin -ge (D '0.21')) { $aiTriggered = 1 }
        }
        $erosionPass = $erosionTriggered; $costPass = $costTriggered; $aiPass = $aiTriggered
        $row = [pscustomobject]@{Period=$period;EndDate=([datetime]'2026-11-08').AddYears($period).ToString('yyyy-MM-dd');Cloud=$cloud;Software=$software;Services=$services;Revenue=$revenue;CloudPrice=$cloudPrice;CloudVolume=$cloudVolume;SoftwarePrice=$softwarePrice;SoftwareVolume=$softwareVolume;ServicesPrice=$servicesPrice;ServicesVolume=$servicesVolume;RecurringGrowth=$recurringGrowth;OperatingMargin=$opMargin;EBIT=$ebit;Interest=$interest;Tax=$tax;NetIncomeCommon=$netIncome;SBC=$revenue*$sbcRatio;DA=$da;Capex=$capex;WorkingCapital=$workingCapital;OtherReinvestment=$otherReinvestment;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;OwnerCashMargin=$ownerCashMargin;Debt=$endDebt;OwnerInvestedCapital=$endInvestedCapital-$endDebt;InvestedCapital=$endInvestedCapital;PaidAiShare=(Get-Rate $cfg.PaidAiShare $i $preFade);RetentionProof=$retention;ExternalInterface=$external;CostCause=$costCause;DistressPass=$distressPass;ErosionPass=$erosionPass;CostPass=$costPass;AiPass=$aiPass}
        $rows += $row
        $debt = $endDebt; $investedCapital = $endInvestedCapital; $priorRevenue = $revenue; $priorRecurring = $recurring
    }

    if ($cfg.DefaultPeriod -gt 0) {
        $pv = Discount-Value $rows $r ([decimal]0) ([decimal]0) $false
        # Common recovery is zero; excess assets are consumed before default.
        $unfloored = $pv.PvTotal
        $equityValue = if ($unfloored -gt [decimal]0) { $unfloored } else { [decimal]0 }
        return [pscustomobject]@{Config=$cfg;Rows=$rows;Terminal=$null;PV=$pv;OperatingEquityValue=$pv.PvTotal;ExcessAssetsAdded=[decimal]0;UnflooredEquityValue=$unfloored;EquityValue=$equityValue;PerShare=$equityValue/$shares;PreFadePerShare=$null;RateDownPerShare=$null;RateUpPerShare=$null;ZeroBorrowingPerShare=$null}
    }

    $last = $rows[9]
    $g = [decimal]$cfg.TerminalGrowth
    $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    $terminalMargin = Get-Rate $cfg.OperatingMargin 9 $preFade
    $terminalTaxRate = Get-Rate $cfg.TaxRate 9 $preFade
    $terminalDaRatio = Get-Rate $cfg.DaRatio 9 $preFade
    $terminalCapexRatio = Get-Rate $cfg.CapexRatio 9 $preFade
    $terminalWcRate = Get-Rate $cfg.WcOnGrowth 9 $preFade
    $terminalOtherRatio = Get-Rate $cfg.OtherReinvestRatio 9 $preFade
    $terminalEbit = $terminalRevenue * $terminalMargin
    $terminalInterest = $last.Debt * $interestRates[9]
    $terminalPbt = $terminalEbit - $terminalInterest
    $terminalTax = if ($terminalPbt -gt [decimal]0) { $terminalPbt*$terminalTaxRate } else {[decimal]0}
    $terminalNetIncome = ($terminalPbt-$terminalTax)*([decimal]1-$nciShare)
    $terminalDa = $terminalRevenue*$terminalDaRatio
    $terminalCapex = $terminalRevenue*$terminalCapexRatio
    $terminalWc = ($terminalRevenue-$last.Revenue)*$terminalWcRate
    $terminalOther = $terminalRevenue*$terminalOtherRatio
    $terminalNetInvestment = $terminalCapex-$terminalDa+$terminalWc+$terminalOther
    $terminalNetBorrowing = if ($zeroNetBorrowing) {[decimal]0} else {$L*$terminalNetInvestment}
    $terminalOwnerCash = $terminalNetIncome+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalNetBorrowing
    $nopat = $terminalEbit*([decimal]1-$terminalTaxRate)
    $reinvestmentRate = if ($nopat -ne [decimal]0) {$terminalNetInvestment/$nopat} else {[decimal]0}
    $impliedReturn = if ($reinvestmentRate -ne [decimal]0) {$g/$reinvestmentRate} else {[decimal]0}
    $balanceSheetRoic = $last.EBIT*([decimal]1-(Get-Rate $cfg.TaxRate 9 $preFade))/$rows[8].InvestedCapital
    $terminal = [pscustomobject]@{Revenue=$terminalRevenue;Growth=$g;Margin=$terminalMargin;EBIT=$terminalEbit;TaxRate=$terminalTaxRate;NetIncomeCommon=$terminalNetIncome;DA=$terminalDa;Capex=$terminalCapex;WorkingCapital=$terminalWc;OtherReinvestment=$terminalOther;NetInvestment=$terminalNetInvestment;NetBorrowing=$terminalNetBorrowing;OwnerCash=$terminalOwnerCash;ReinvestmentRate=$reinvestmentRate;ImpliedReturn=$impliedReturn;BalanceSheetRoic=$balanceSheetRoic}
    $pv = Discount-Value $rows $r $g $terminalOwnerCash $true
    $operatingValue = $pv.PvTotal
    $unfloored = $operatingValue + $excessAssets
    $equityValue = if ($unfloored -gt [decimal]0) {$unfloored} else {[decimal]0}
    $result = [pscustomobject]@{Config=$cfg;Rows=$rows;Terminal=$terminal;PV=$pv;OperatingEquityValue=$operatingValue;ExcessAssetsAdded=$excessAssets;UnflooredEquityValue=$unfloored;EquityValue=$equityValue;PerShare=$equityValue/$shares;PreFadePerShare=$null;RateDownPerShare=$null;RateUpPerShare=$null;ZeroBorrowingPerShare=$null}
    return $result
}

$results = @()
foreach ($cfg in $configs) {
    $res = Model-Outcome $cfg $false $false
    $zero = Model-Outcome $cfg $true $false
    if ($cfg.Id -ne 'O5') {
        $prefade = Model-Outcome $cfg $false $true
        $pvDown = Discount-Value $res.Rows ($r-(D '0.01')) $cfg.TerminalGrowth $res.Terminal.OwnerCash $true
        $pvUp = Discount-Value $res.Rows ($r+(D '0.01')) $cfg.TerminalGrowth $res.Terminal.OwnerCash $true
        $res.ZeroBorrowingPerShare = ($zero.PV.PvTotal+$excessAssets)/$shares
        $res.PreFadePerShare = $prefade.PerShare
        $res.RateDownPerShare = ($pvDown.PvTotal+$excessAssets)/$shares
        $res.RateUpPerShare = ($pvUp.PvTotal+$excessAssets)/$shares
    } else {
        $res.ZeroBorrowingPerShare = $zero.PerShare
        $pvDown = Discount-Value $res.Rows ($r-(D '0.01')) ([decimal]0) ([decimal]0) $false
        $pvUp = Discount-Value $res.Rows ($r+(D '0.01')) ([decimal]0) ([decimal]0) $false
        $res.RateDownPerShare = $(if ($pvDown.PvTotal -gt [decimal]0) {$pvDown.PvTotal/$shares} else {[decimal]0})
        $res.RateUpPerShare = $(if ($pvUp.PvTotal -gt [decimal]0) {$pvUp.PvTotal/$shares} else {[decimal]0})
    }
    $results += $res
}

$probabilitySum = [decimal]0; $weightedValue = [decimal]0
foreach ($res in $results) { $probabilitySum += $res.Config.Probability; $weightedValue += $res.Config.Probability*$res.PerShare }
$difference = $probabilitySum-[decimal]1; if ($difference -lt 0) {$difference=-$difference}
if ($difference -gt (D '0.000000001')) { throw "Probability sum failed: $probabilitySum" }

Write-Output "Decimal arithmetic test: $test"
Write-Output ("r: {0} + {1} = {2}" -f (P $treasury10Y 4),(P $impliedErp 4),(P $r 4))
Write-Output ("L: {0} / {1} = {2}" -f $openingDebt,$openingInvestedCapital,(P $L 6))
Write-Output ("Excess assets: {0} + {1} = {2}; diluted shares: {3}m" -f $excessLiquidity,$equitySecurities,$excessAssets,$shares)
Write-Output ("Normalized TTM operating reference: ({0} EBIT + {1} settled Teradata + {2} restructuring) / {3} revenue = {4}; SBC and recurring acquisition charges remain expensed" -f $ttmReportedEbit,$ttmSettledTeradata,$ttmRestructuring,$baseRevenue,(P $ttmNormalizedOperatingMargin))
Write-Output ("Period-1 references: FY26 implied revenue {0}; Q3 annual revenue {1}; FY26 guided non-IFRS margin {2}; Q3 non-IFRS margin {3}; Q3 annual capex {4}; Q3 annual D&A {5}; tax guide {6}; Q3 tax {7}" -f (F $fy26ImpliedRevenue),(F $q3AnnualRevenue),(P $fy26GuidedMargin),(P $q3NormalizedOperatingMargin),(F $q3CapexAnnual),(F $q3DaAnnual),(P (D '0.29')),(P $q3NormalizedTaxRate))
Write-Output ("Period-1 common Q4 stub: ({0} implied FY26 - {1} YTD) x {2}/{3} days = {4}" -f (F $fy26ImpliedRevenue),(F $fy26YtdRevenue),$q4DaysRemaining,$q4Days,(F $remainingQ4Revenue))
foreach ($res in $results) {
    $nextYearPortion = $res.Rows[0].Revenue-$remainingQ4Revenue
    $annualized2027 = $nextYearPortion*$daysInYear/$nextYearDaysInPeriod1
    Write-Output ("{0} P1 components | Q4-2026 remaining {1} | Jan 1-Nov 8 2027 {2} | implied 2027 annual rate {3} | P1 {4}" -f $res.Config.Id,(F $remainingQ4Revenue),(F $nextYearPortion),(F $annualized2027),(F $res.Rows[0].Revenue))
}
Write-Output "Period-1 comparison checks (relative deviations)"
foreach ($res in $results) {
    $x = $res.Rows[0]
    Write-Output ("{0} | revenue vs FY26 implied {1}, vs Q3 run rate {2} | margin vs guided midpoint {3}, vs Q3 {4} | capex vs Q3 {5} | D&A vs Q3 {6} | tax vs guide {7}, vs Q3 {8}" -f $res.Config.Id,
        (P ($x.Revenue/$fy26ImpliedRevenue-[decimal]1)),(P ($x.Revenue/$q3AnnualRevenue-[decimal]1)),
        (P ($x.OperatingMargin/$fy26GuidedMargin-[decimal]1)),(P ($x.OperatingMargin/$q3NormalizedOperatingMargin-[decimal]1)),
        (P ($x.Capex/$q3CapexAnnual-[decimal]1)),(P ($x.DA/$q3DaAnnual-[decimal]1)),
        (P ((Get-Rate $res.Config.TaxRate 0 $false)/(D '0.29')-[decimal]1)),(P ((Get-Rate $res.Config.TaxRate 0 $false)/$q3NormalizedTaxRate-[decimal]1)))
}
Write-Output ""

foreach ($res in $results) {
    Write-Output ("{0} {1}" -f $res.Config.Id,$res.Config.Name)
    Write-Output "Revenue drivers"
    Write-Output "P | Cloud price | Cloud volume/migration | Software price | Software attrition | Services price | Services volume"
    foreach ($row in $res.Rows | Where-Object {$_.Revenue -ne [decimal]0}) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6}" -f $row.Period,(P $row.CloudPrice),(P $row.CloudVolume),(P $row.SoftwarePrice),(P $row.SoftwareVolume),(P $row.ServicesPrice),(P $row.ServicesVolume))
    }
    Write-Output "P | End | Cloud | Software/support | Services | Revenue | OpM | EBIT | Interest | Tax | NI common | SBC | D&A | Capex | WC inv | Other reinvest | Net borrow | Owner cash | OCFM | Debt | Owner invested capital | Invested capital"
    foreach ($row in $res.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15} | {16} | {17} | {18} | {19} | {20} | {21}" -f $row.Period,$row.EndDate,(F $row.Cloud),(F $row.Software),(F $row.Services),(F $row.Revenue),(P $row.OperatingMargin),(F $row.EBIT),(F $row.Interest),(F $row.Tax),(F $row.NetIncomeCommon),(F $row.SBC),(F $row.DA),(F $row.Capex),(F $row.WorkingCapital),(F $row.OtherReinvestment),(F $row.NetBorrowing),(F $row.OwnerCash),(P $row.OwnerCashMargin),(F $row.Debt),(F $row.OwnerInvestedCapital),(F $row.InvestedCapital))
    }
    Write-Output "Partition tests"
    Write-Output "P | Distress | Ext interface | Recurring growth | Erosion pass | Cost cause | OCFM | Cost pass | Paid AI | Retention | AI pass"
    foreach ($row in $res.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10}" -f $row.Period,$row.DistressPass,$row.ExternalInterface,(P $row.RecurringGrowth),$row.ErosionPass,$row.CostCause,(P $row.OwnerCashMargin),$row.CostPass,(P $row.PaidAiShare),$row.RetentionProof,$row.AiPass)
    }
    if ($res.Config.Id -ne 'O5') {
        Write-Output ("Terminal | revenue {0} | g {1} | margin {2} | D&A {3} | capex {4} | WC {5} | other reinvest {6} | net investment {7} | net borrowing {8} | owner cash {9} | reinvestment rate {10} | implied return {11} | balance-sheet ROIC {12}" -f (F $res.Terminal.Revenue),(P $res.Terminal.Growth),(P $res.Terminal.Margin),(F $res.Terminal.DA),(F $res.Terminal.Capex),(F $res.Terminal.WorkingCapital),(F $res.Terminal.OtherReinvestment),(F $res.Terminal.NetInvestment),(F $res.Terminal.NetBorrowing),(F $res.Terminal.OwnerCash),(P $res.Terminal.ReinvestmentRate),(P $res.Terminal.ImpliedReturn),(P $res.Terminal.BalanceSheetRoic))
        Write-Output ("Valuation | PV explicit {0} | PV terminal {1} | operating equity {2} | excess assets {3} | equity {4} | per share {5} | zero net borrowing/share {6} | pre-fade/share {7} | r-100bp/share {8} | r+100bp/share {9}" -f (F $res.PV.PvCash),(F $res.PV.PvTerminal),(F $res.OperatingEquityValue),(F $res.ExcessAssetsAdded),(F $res.EquityValue),(F $res.PerShare),(F $res.ZeroBorrowingPerShare),(F $res.PreFadePerShare),(F $res.RateDownPerShare),(F $res.RateUpPerShare))
    } else {
        Write-Output ("Default valuation | PV pre-event owner cash {0} | common recovery 0 | excess assets added 0 (consumed) | unfloored equity {1} | floored equity {2} | per share {3} | zero net borrowing/share {4} | r-100bp/share {5} | r+100bp/share {6}" -f (F $res.PV.PvCash),(F $res.UnflooredEquityValue),(F $res.EquityValue),(F $res.PerShare),(F $res.ZeroBorrowingPerShare),(F $res.RateDownPerShare),(F $res.RateUpPerShare))
    }
    Write-Output ""
}
Write-Output ("Probability sum: {0}; probability-weighted scenario value: {1} EUR/ADS" -f $probabilitySum,(F $weightedValue))
