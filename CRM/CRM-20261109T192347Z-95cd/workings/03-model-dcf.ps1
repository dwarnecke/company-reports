Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Salesforce (CRM) outcome DCF. All currency amounts are USD millions unless noted.
# Valuation date and market-wide inputs
$valuationDate = [datetime]'2026-11-09'
$treasury10Y = [decimal]0.0486       # US Treasury, 2026-11-06
$impliedERP = [decimal]0.0441        # Damodaran, 2026-11-01, T12M adjusted payout
$r = $treasury10Y + $impliedERP
$shares = [decimal]789.6             # million diluted shares

# Opening operating balance sheet, pro forma for the completed Contentful and Fin cash uses.
$debt0 = [decimal]39288
$equity0 = [decimal]38378
$excessCash = [decimal]303
$strategicInvestments = [decimal]11324
$excessAssets = $excessCash + $strategicInvestments
$investedCapital0 = $debt0 + $equity0 - $excessCash - $strategicInvestments
$L = $debt0 / $investedCapital0
$operatingCash0 = [decimal]6000
$accountsReceivable0 = [decimal]6320
$prepaidsAndOtherCurrentAssets0 = [decimal]2286
$accountsPayableAndAccruals0 = [decimal]7018
$unearnedRevenue0 = [decimal]18787
$operatingLeaseLiabilities0 = [decimal]531 + [decimal]1924
$operatingNWC0 = $operatingCash0 + $accountsReceivable0 + $prepaidsAndOtherCurrentAssets0 - $accountsPayableAndAccruals0 - $unearnedRevenue0 - $operatingLeaseLiabilities0
$otherOperatingAssets0 = $investedCapital0 - $operatingNWC0

# Latest-quarter annualized segment run rate at 2026-07-31.
$apps0 = [decimal]7193 * [decimal]4
$data0 = [decimal]3618 * [decimal]4
$services0 = [decimal]525 * [decimal]4 + [decimal]36 # reconciles to $45,380 total
$revenue0 = $apps0 + $data0 + $services0

# The filing's debt amounts/coupons. This check is an evidence-based starting coupon.
$debtPieces = @(
    @([decimal]3500,[decimal]0.0450), @([decimal]1500,[decimal]0.0370),
    @([decimal]1000,[decimal]0.0150), @([decimal]4250,[decimal]0.0465),
    @([decimal]6000,[decimal]0.0424), @([decimal]1500,[decimal]0.0195),
    @([decimal]3750,[decimal]0.0490), @([decimal]2750,[decimal]0.0520),
    @([decimal]4500,[decimal]0.0555), @([decimal]1250,[decimal]0.0270),
    @([decimal]1500,[decimal]0.0640), @([decimal]2000,[decimal]0.0290),
    @([decimal]3750,[decimal]0.0655), @([decimal]1250,[decimal]0.0305),
    @([decimal]1000,[decimal]0.0670)
)
$couponDollars = [decimal]0
foreach ($piece in $debtPieces) { $couponDollars += $piece[0] * $piece[1] }
$weightedCoupon = $couponDollars / [decimal]39500

# Required decimal-arithmetic smoke test.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic smoke test failed.' }

function DArray([string]$values) {
    return @($values.Split(',') | ForEach-Object { [decimal]($_.Trim()) })
}

function Pow-Decimal([decimal]$base, [int]$exponent) {
    $result = [decimal]1
    if ($exponent -gt 0) { 1..$exponent | ForEach-Object { $result *= $base } }
    return $result
}

function Pct([decimal]$x) { return ('{0:N2}%' -f ($x * [decimal]100)) }
function Num([decimal]$x) { return ('{0:N1}' -f $x) }
function PerShare([decimal]$x) { return ('$' + ('{0:N2}' -f $x)) }

$commonInterest = DArray '0.0480,0.0500,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525,0.0525'

$configs = @(
    [pscustomobject]@{
        ID='O1'; Name='Agentic Control'; Probability=[decimal]0.23
        AppsGrowth=DArray '0.10,0.11,0.11,0.10,0.09,0.085,0.08,0.075,0.072,0.072'
        DataGrowth=DArray '0.20,0.18,0.17,0.15,0.13,0.11,0.095,0.085,0.080,0.076'
        ServicesGrowth=DArray '0,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.03,0.03'
        AcquiredRevenue=DArray '650,950,1050,1150,1250,1350,1460,1580,1700,1820'
        AcquisitionSpend=DArray '5660,0,0,0,0,0,0,0,0,0'
        OpMargin=DArray '0.21,0.225,0.24,0.255,0.27,0.285,0.295,0.305,0.315,0.325'
        SubGM=DArray '0.825,0.830,0.835,0.840,0.842,0.844,0.846,0.848,0.849,0.850'
        ServiceGM=DArray '-0.15,-0.12,-0.10,-0.08,-0.06,-0.04,-0.02,0,0,0'
        DnaPct=DArray '0.082,0.078,0.073,0.068,0.063,0.058,0.054,0.051,0.048,0.045'
        CapexPct=DArray '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015'
        WcPct=DArray '-0.010,-0.010,-0.009,-0.009,-0.008,-0.008,-0.007,-0.007,-0.006,-0.006'
        ContractPct=DArray '0.065,0.063,0.061,0.059,0.057,0.055,0.053,0.052,0.051,0.050'
        SbcPct=DArray '0.085,0.082,0.079,0.076,0.073,0.070,0.068,0.066,0.063,0.060'
        TaxRate=DArray '0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230'
        InterestRate=$commonInterest
        Attrition=DArray '0.080,0.078,0.075,0.072,0.070,0.068,0.066,0.064,0.062,0.060'
        OrganicCrpo=DArray '0.10,0.105,0.11,0.11,0.105,0.10,0.095,0.095,0.09,0.09'
        ExternalDisplacement=DArray '0,0,0,0,0,0,0,0,0,0'
        DefaultFlag=DArray '0,0,0,0,0,0,0,0,0,0'; LiquidationFlag=DArray '0,0,0,0,0,0,0,0,0,0'
        TerminalGrowth=[decimal]0.05; TerminalOpMargin=[decimal]0.325; TerminalDnaPct=[decimal]0.045
        TerminalCapexPct=[decimal]0.015; TerminalWcPct=[decimal]-0.005; TerminalOtherPct=[decimal]0.055
    },
    [pscustomobject]@{
        ID='O2'; Name='Workflow Incumbent'; Probability=[decimal]0.45
        AppsGrowth=DArray '0.07,0.07,0.06,0.06,0.05,0.05,0.045,0.042,0.04,0.04'
        DataGrowth=DArray '0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.04'
        ServicesGrowth=DArray '0,0,0,0,0,0,0,0,0,0'
        AcquiredRevenue=DArray '650,900,1000,1080,1160,1240,1320,1400,1470,1540'
        AcquisitionSpend=DArray '5660,0,0,0,0,0,0,0,0,0'
        OpMargin=DArray '0.205,0.215,0.225,0.235,0.245,0.250,0.255,0.260,0.265,0.270'
        SubGM=DArray '0.820,0.821,0.822,0.823,0.824,0.825,0.826,0.827,0.828,0.830'
        ServiceGM=DArray '-0.16,-0.14,-0.12,-0.10,-0.08,-0.06,-0.04,-0.02,0,0'
        DnaPct=DArray '0.085,0.081,0.077,0.073,0.069,0.065,0.061,0.057,0.052,0.048'
        CapexPct=DArray '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015'
        WcPct=DArray '-0.008,-0.008,-0.008,-0.007,-0.007,-0.006,-0.006,-0.005,-0.005,-0.005'
        ContractPct=DArray '0.063,0.062,0.060,0.058,0.057,0.056,0.055,0.053,0.052,0.050'
        SbcPct=DArray '0.088,0.086,0.083,0.080,0.078,0.076,0.074,0.072,0.071,0.070'
        TaxRate=DArray '0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230'
        InterestRate=$commonInterest
        Attrition=DArray '0.080,0.080,0.082,0.083,0.083,0.084,0.084,0.085,0.085,0.085'
        OrganicCrpo=DArray '0.09,0.085,0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.05'
        ExternalDisplacement=DArray '0,0,0,0,0,0,0,0,0,0'
        DefaultFlag=DArray '0,0,0,0,0,0,0,0,0,0'; LiquidationFlag=DArray '0,0,0,0,0,0,0,0,0,0'
        TerminalGrowth=[decimal]0.035; TerminalOpMargin=[decimal]0.270; TerminalDnaPct=[decimal]0.045
        TerminalCapexPct=[decimal]0.015; TerminalWcPct=[decimal]-0.004; TerminalOtherPct=[decimal]0.055
    },
    [pscustomobject]@{
        ID='O3'; Name='Acquisition Treadmill'; Probability=[decimal]0.18
        AppsGrowth=DArray '0.04,0.03,0.025,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
        DataGrowth=DArray '0.06,0.04,0.03,0.025,0.02,0.02,0.02,0.02,0.02,0.02'
        ServicesGrowth=DArray '-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01'
        AcquiredRevenue=DArray '1200,3000,5500,8500,12000,16000,20500,25500,28500,31500'
        AcquisitionSpend=DArray '5660,6000,7000,8000,9000,10000,11000,12000,13000,14000'
        OpMargin=DArray '0.190,0.180,0.180,0.185,0.190,0.195,0.200,0.205,0.210,0.215'
        SubGM=DArray '0.810,0.805,0.800,0.798,0.797,0.797,0.798,0.799,0.800,0.800'
        ServiceGM=DArray '-0.18,-0.18,-0.16,-0.14,-0.12,-0.10,-0.08,-0.06,-0.04,-0.02'
        DnaPct=DArray '0.090,0.095,0.098,0.098,0.095,0.090,0.085,0.080,0.075,0.070'
        CapexPct=DArray '0.015,0.016,0.016,0.017,0.017,0.017,0.018,0.018,0.018,0.018'
        WcPct=DArray '-0.005,-0.005,-0.004,-0.004,-0.003,-0.003,-0.002,-0.002,-0.002,-0.002'
        ContractPct=DArray '0.065,0.065,0.065,0.064,0.064,0.063,0.062,0.061,0.060,0.060'
        SbcPct=DArray '0.095,0.098,0.100,0.100,0.098,0.096,0.094,0.092,0.091,0.090'
        TaxRate=DArray '0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230'
        InterestRate=DArray '0.048,0.052,0.055,0.057,0.058,0.060,0.060,0.060,0.060,0.060'
        Attrition=DArray '0.080,0.085,0.088,0.090,0.092,0.094,0.095,0.096,0.097,0.098'
        OrganicCrpo=DArray '0.07,0.06,0.05,0.04,0.035,0.03,0.025,0.02,0.02,0.02'
        ExternalDisplacement=DArray '0,0,0,0,0,0,0,0,0,0'
        DefaultFlag=DArray '0,0,0,0,0,0,0,0,0,0'; LiquidationFlag=DArray '0,0,0,0,0,0,0,0,0,0'
        TerminalGrowth=[decimal]0.03; TerminalOpMargin=[decimal]0.215; TerminalDnaPct=[decimal]0.065
        TerminalCapexPct=[decimal]0.018; TerminalWcPct=[decimal]-0.002; TerminalOtherPct=[decimal]0.10225
    },
    [pscustomobject]@{
        ID='O4'; Name='Platform Bypass'; Probability=[decimal]0.12
        AppsGrowth=DArray '0.01,0,-0.02,-0.03,-0.04,-0.05,-0.05,-0.04,-0.03,-0.02'
        DataGrowth=DArray '0.04,0.03,0.01,0,-0.01,-0.02,-0.02,-0.01,0,0.01'
        ServicesGrowth=DArray '-0.02,-0.02,-0.03,-0.04,-0.05,-0.05,-0.05,-0.04,-0.03,-0.02'
        AcquiredRevenue=DArray '800,900,800,700,600,500,400,300,200,100'
        AcquisitionSpend=DArray '5660,0,0,0,0,0,0,0,0,0'
        OpMargin=DArray '0.180,0.150,0.110,0.070,0.060,0.080,0.100,0.120,0.130,0.140'
        SubGM=DArray '0.810,0.790,0.760,0.740,0.720,0.710,0.700,0.700,0.700,0.700'
        ServiceGM=DArray '-0.18,-0.20,-0.22,-0.25,-0.25,-0.22,-0.20,-0.18,-0.15,-0.12'
        DnaPct=DArray '0.085,0.082,0.078,0.073,0.068,0.063,0.058,0.053,0.048,0.045'
        CapexPct=DArray '0.015,0.015,0.014,0.014,0.013,0.013,0.013,0.013,0.013,0.013'
        WcPct=DArray '0,0.005,0.010,0.020,0.020,0.015,0.010,0.008,0.006,0.005'
        ContractPct=DArray '0.060,0.058,0.055,0.052,0.049,0.046,0.044,0.042,0.041,0.040'
        SbcPct=DArray '0.090,0.092,0.095,0.098,0.100,0.100,0.100,0.100,0.100,0.100'
        TaxRate=DArray '0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230,0.230'
        InterestRate=$commonInterest
        Attrition=DArray '0.08,0.09,0.10,0.12,0.13,0.14,0.15,0.15,0.14,0.14'
        OrganicCrpo=DArray '0.08,0.05,0.02,-0.02,-0.04,-0.05,-0.06,-0.05,-0.04,-0.03'
        ExternalDisplacement=DArray '0,0,1,1,1,1,1,1,1,1'
        DefaultFlag=DArray '0,0,0,0,0,0,0,0,0,0'; LiquidationFlag=DArray '0,0,0,0,0,0,0,0,0,0'
        TerminalGrowth=[decimal]0.01; TerminalOpMargin=[decimal]0.14; TerminalDnaPct=[decimal]0.04
        TerminalCapexPct=[decimal]0.015; TerminalWcPct=[decimal]0.003; TerminalOtherPct=[decimal]0.03355
    }
)

function Build-OperatingOutcome($config, [decimal]$discountRate, [bool]$zeroBorrowing) {
    $rows = @()
    $apps = $apps0; $data = $data0; $services = $services0
    $debt = $debt0; $nwc = $operatingNWC0; $otherAssets = $otherOperatingAssets0
    $cumulativeAcqSpend = [decimal]0; $pv = [decimal]0; $discountFactor = [decimal]1
    $priorCore = $apps0 + $data0 + $services0

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $endDate = $valuationDate.AddYears($period)
        $appsOpen = $apps; $dataOpen = $data; $servicesOpen = $services
        $apps = $appsOpen * ([decimal]1 + $config.AppsGrowth[$i])
        $data = $dataOpen * ([decimal]1 + $config.DataGrowth[$i])
        $services = $servicesOpen * ([decimal]1 + $config.ServicesGrowth[$i])
        $core = $apps + $data + $services
        $acquired = $config.AcquiredRevenue[$i]
        $revenue = $core + $acquired
        $organicGrowth = ($core / $priorCore) - [decimal]1
        $appsOrganicGrowth = ($apps / $appsOpen) - [decimal]1
        $totalGrowth = if ($i -eq 0) { ($revenue / $revenue0) - [decimal]1 } else { ($revenue / $rows[$i-1].Revenue) - [decimal]1 }
        $subRevenue = $apps + $data + $acquired
        $grossProfit = $subRevenue * $config.SubGM[$i] + $services * $config.ServiceGM[$i]
        $operatingIncome = $revenue * $config.OpMargin[$i]
        $operatingExpenses = $grossProfit - $operatingIncome
        $dna = $revenue * $config.DnaPct[$i]
        $capex = $revenue * $config.CapexPct[$i]
        $wcInvestment = $revenue * $config.WcPct[$i]
        $contractReinvestment = $revenue * $config.ContractPct[$i]
        $acquisitionSpend = $config.AcquisitionSpend[$i]
        $otherReinvestment = $contractReinvestment + $acquisitionSpend
        $openingDebt = $debt
        $interest = $openingDebt * $config.InterestRate[$i]
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt [decimal]0) { $pretax * $config.TaxRate[$i] } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $netInvestment = $capex - $dna + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $L * $netInvestment }
        $ownerCash = $netIncome + $dna - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $debt = $openingDebt + $netBorrowing
        $nwc += $wcInvestment
        $otherAssets += $capex - $dna + $otherReinvestment
        $investedCapital = $nwc + $otherAssets
        $ownerCapital = $investedCapital - $debt
        $cumulativeAcqSpend += $acquisitionSpend
        $growthDenominator = $revenue - $revenue0
        $acquiredGrowthShare = if ($growthDenominator -gt [decimal]0) { $acquired / $growthDenominator } else { [decimal]0 }
        $acqSpendToP1 = if ($i -eq 0) { [decimal]0 } else { $cumulativeAcqSpend / $rows[0].Revenue }
        if ($i -eq 0) { $acqSpendToP1 = $cumulativeAcqSpend / $revenue }
        $aiCumulativeGrowth = ($data / $data0) - [decimal]1
        $nopat = $operatingIncome * ([decimal]1 - $config.TaxRate[$i])
        $discountFactor *= ([decimal]1 + $discountRate)
        $pvCash = $ownerCash / $discountFactor
        $pv += $pvCash
        $rows += [pscustomobject]@{
            Period=$period; EndDate=$endDate.ToString('yyyy-MM-dd'); Apps=$apps; Data=$data; Services=$services
            AcquiredRevenue=$acquired; CoreRevenue=$core; Revenue=$revenue; TotalGrowth=$totalGrowth
            OrganicGrowth=$organicGrowth; AppsOrganicGrowth=$appsOrganicGrowth; AICumulativeGrowth=$aiCumulativeGrowth
            SubscriptionGM=$config.SubGM[$i]; ServiceGM=$config.ServiceGM[$i]; GrossProfit=$grossProfit
            OperatingExpenses=$operatingExpenses; OperatingIncome=$operatingIncome; OpMargin=$config.OpMargin[$i]
            SBC=($revenue*$config.SbcPct[$i]); DandA=$dna; Capex=$capex; WCInvestment=$wcInvestment
            ContractReinvestment=$contractReinvestment; AcquisitionSpend=$acquisitionSpend
            OtherReinvestment=$otherReinvestment; OpeningDebt=$openingDebt; Interest=$interest; Pretax=$pretax
            Tax=$tax; TaxRate=$config.TaxRate[$i]; NetIncome=$netIncome; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; PVCash=$pvCash; OperatingNWC=$nwc
            OtherOperatingAssets=$otherAssets; InvestedCapital=$investedCapital; EndingDebt=$debt; OwnerCapital=$ownerCapital
            NOPAT=$nopat; Attrition=$config.Attrition[$i]; OrganicCrpo=$config.OrganicCrpo[$i]
            ExternalDisplacement=$config.ExternalDisplacement[$i]; DefaultFlag=$config.DefaultFlag[$i]
            LiquidationFlag=$config.LiquidationFlag[$i]; AcquiredGrowthShare=$acquiredGrowthShare
            CumulativeAcqSpendToP1=$acqSpendToP1
        }
        $priorCore = $core
    }

    $p10 = $rows[9]
    $terminalRevenue = $p10.Revenue * ([decimal]1 + $config.TerminalGrowth)
    $terminalOperatingIncome = $terminalRevenue * $config.TerminalOpMargin
    $terminalNOPAT = $terminalOperatingIncome * ([decimal]1 - $p10.TaxRate)
    $terminalDna = $terminalRevenue * $config.TerminalDnaPct
    $terminalCapex = $terminalRevenue * $config.TerminalCapexPct
    $terminalWC = $terminalRevenue * $config.TerminalWcPct
    $terminalOther = $terminalRevenue * $config.TerminalOtherPct
    $terminalNetInvestment = $terminalCapex - $terminalDna + $terminalWC + $terminalOther
    $terminalBorrowing = if ($zeroBorrowing) { [decimal]0 } else { $L * $terminalNetInvestment }
    $terminalInterest = $p10.EndingDebt * $config.InterestRate[9]
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    $terminalTax = if ($terminalPretax -gt [decimal]0) { $terminalPretax * $p10.TaxRate } else { [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalOwnerCash = $terminalNetIncome + $terminalDna - $terminalCapex - $terminalWC - $terminalOther + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($discountRate - $config.TerminalGrowth)
    $pvTerminal = $terminalValue / $discountFactor
    $operatingEquity = $pv + $pvTerminal
    $equityValue = $operatingEquity + $excessAssets
    $unflooredPerShare = $equityValue / $shares
    $reportedPerShare = if ($unflooredPerShare -lt [decimal]0) { [decimal]0 } else { $unflooredPerShare }
    $reinvestmentRate = $terminalNetInvestment / $terminalNOPAT
    $growthOverReinvestment = $config.TerminalGrowth / $reinvestmentRate
    $balanceSheetIncrementalReturn = ($terminalNOPAT - $p10.NOPAT) / $terminalNetInvestment
    $terminalInvestedCapital = $p10.InvestedCapital + $terminalNetInvestment
    $totalReturnOnCapital = $terminalNOPAT / (($p10.InvestedCapital + $terminalInvestedCapital)/[decimal]2)

    return [pscustomobject]@{
        Config=$config; Rows=$rows; PVCash=$pv; TerminalRevenue=$terminalRevenue
        TerminalOperatingIncome=$terminalOperatingIncome; TerminalNOPAT=$terminalNOPAT; TerminalDandA=$terminalDna
        TerminalCapex=$terminalCapex; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalBorrowing=$terminalBorrowing
        TerminalNetIncome=$terminalNetIncome; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; OperatingEquity=$operatingEquity
        ExcessAssets=$excessAssets; EquityValue=$equityValue; UnflooredPerShare=$unflooredPerShare
        PerShare=$reportedPerShare; ReinvestmentRate=$reinvestmentRate
        GrowthOverReinvestment=$growthOverReinvestment; BalanceSheetIncrementalReturn=$balanceSheetIncrementalReturn
        TotalReturnOnCapital=$totalReturnOnCapital; TerminalInvestedCapital=$terminalInvestedCapital
    }
}

function Get-PreFadeValue($model, [decimal]$discountRate) {
    # P1-P5 use the detailed schedule. P6-P10 hold P5 total growth, profitability and capital-intensity ratios.
    $rows = $model.Rows
    $pv = [decimal]0; $factor=[decimal]1
    for ($i=0; $i -lt 5; $i++) { $factor *= ([decimal]1+$discountRate); $pv += $rows[$i].OwnerCash/$factor }
    $p5=$rows[4]; $revenue=$p5.Revenue; $debt=$p5.EndingDebt
    $growth=$p5.TotalGrowth; $opMargin=$p5.OpMargin; $dnaPct=$p5.DandA/$p5.Revenue
    $capexPct=$p5.Capex/$p5.Revenue; $wcPct=$p5.WCInvestment/$p5.Revenue
    $otherPct=$p5.OtherReinvestment/$p5.Revenue; $taxRate=$p5.TaxRate
    for ($period=6; $period -le 10; $period++) {
        $revenue *= ([decimal]1+$growth)
        $opIncome=$revenue*$opMargin; $dna=$revenue*$dnaPct; $capex=$revenue*$capexPct
        $wc=$revenue*$wcPct; $other=$revenue*$otherPct; $interest=$debt*$model.Config.InterestRate[$period-1]
        $pretax=$opIncome-$interest; $tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0}
        $ni=$pretax-$tax; $netInv=$capex-$dna+$wc+$other; $borrow=$L*$netInv
        $fcfe=$ni+$dna-$capex-$wc-$other+$borrow; $debt += $borrow
        $factor *= ([decimal]1+$discountRate); $pv += $fcfe/$factor
    }
    $termRevenue=$revenue*([decimal]1+$model.Config.TerminalGrowth)
    $opIncome=$termRevenue*$opMargin; $dna=$termRevenue*$dnaPct; $capex=$termRevenue*$capexPct
    $wc=$termRevenue*$wcPct; $other=$termRevenue*$otherPct; $interest=$debt*$model.Config.InterestRate[9]
    $pretax=$opIncome-$interest; $tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0}
    $ni=$pretax-$tax; $netInv=$capex-$dna+$wc+$other; $borrow=$L*$netInv
    $fcfe=$ni+$dna-$capex-$wc-$other+$borrow
    $tv=$fcfe/($discountRate-$model.Config.TerminalGrowth)
    return ($pv+$tv/$factor+$excessAssets)/$shares
}

function Build-DistressOutcome([string]$id, [decimal]$discountRate=$r, [bool]$zeroBorrowing=$false) {
    $rows=@(); $factor=[decimal]1; $pv=[decimal]0
    if($id -eq 'O5') {
        $name='Debt Restructuring'; $prob=[decimal]0.015
        $revenues=DArray '46300,43000,38000,0,0,0,0,0,0,0'
        $margins=DArray '0.12,0.05,-0.05,0,0,0,0,0,0,0'
        $dnaPct=DArray '0.09,0.09,0.08,0,0,0,0,0,0,0'
        $capexPct=DArray '0.01,0.01,0.005,0,0,0,0,0,0,0'
        $wcPct=DArray '0.02,0.03,0.04,0,0,0,0,0,0,0'
        $otherPct=DArray '0.055,0.05,0.03,0,0,0,0,0,0,0'
        $acqSpend=DArray '5660,0,0,0,0,0,0,0,0,0'
        $eventPeriod=3; $winddown=[decimal]0; $commonRecovery=[decimal]0
    } else {
        $name='Liquidation'; $prob=[decimal]0.005
        $revenues=DArray '20000,0,0,0,0,0,0,0,0,0'
        $margins=DArray '-0.10,0,0,0,0,0,0,0,0,0'
        $dnaPct=DArray '0.04,0,0,0,0,0,0,0,0,0'
        $capexPct=DArray '0,0,0,0,0,0,0,0,0,0'
        $wcPct=DArray '0.05,0,0,0,0,0,0,0,0,0'
        $otherPct=DArray '0,0,0,0,0,0,0,0,0,0'
        $acqSpend=DArray '0,0,0,0,0,0,0,0,0,0'
        $eventPeriod=1; $winddown=[decimal]-5000; $commonRecovery=[decimal]0
    }
    $debt=$debt0
    for($i=0;$i -lt 10;$i++) {
        $period=$i+1; $revenue=$revenues[$i]
        if($period -le $eventPeriod) {
            $opIncome=$revenue*$margins[$i]; $dna=$revenue*$dnaPct[$i]; $capex=$revenue*$capexPct[$i]
            $wc=$revenue*$wcPct[$i]; $other=$revenue*$otherPct[$i]+$acqSpend[$i]
            $interest=$debt*([decimal]0.06); $pretax=$opIncome-$interest
            $tax=if($pretax -gt 0){$pretax*[decimal]0.23}else{[decimal]0}; $ni=$pretax-$tax
            $netInv=$capex-$dna+$wc+$other; $borrow=if(($period -lt $eventPeriod) -and (-not $zeroBorrowing)){$L*$netInv}else{[decimal]0}
            $fcfe=$ni+$dna-$capex-$wc-$other+$borrow
            if($period -eq $eventPeriod){$fcfe += $winddown+$commonRecovery}
            $debt += $borrow
        } else {
            $opIncome=[decimal]0;$dna=[decimal]0;$capex=[decimal]0;$wc=[decimal]0;$other=[decimal]0
            $interest=[decimal]0;$pretax=[decimal]0;$tax=[decimal]0;$ni=[decimal]0;$netInv=[decimal]0;$borrow=[decimal]0;$fcfe=[decimal]0
        }
        $factor *= ([decimal]1+$discountRate); $pvCash=$fcfe/$factor; $pv += $pvCash
        $rows += [pscustomobject]@{Period=$period;EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd');Revenue=$revenue
            OperatingIncome=$opIncome;OpMargin=$margins[$i];Interest=$interest;Tax=$tax;NetIncome=$ni;DandA=$dna
            Capex=$capex;WCInvestment=$wc;OtherReinvestment=$other;NetBorrowing=$borrow;OwnerCash=$fcfe;PVCash=$pvCash
            EventFlag=if($period -eq $eventPeriod){[decimal]1}else{[decimal]0};EndingDebt=$debt}
    }
    $unfloored=$pv/$shares; $perShare=if($unfloored -lt 0){[decimal]0}else{$unfloored}
    return [pscustomobject]@{ID=$id;Name=$name;Probability=$prob;Rows=$rows;PVCash=$pv;CommonRecovery=$commonRecovery
        ExcessAssetsAdded=[decimal]0;UnflooredPerShare=$unfloored;PerShare=$perShare}
}

$models=@{}
foreach($config in $configs) {
    $base=Build-OperatingOutcome $config $r $false
    $zero=Build-OperatingOutcome $config $r $true
    $lowRate=Build-OperatingOutcome $config ($r-[decimal]0.01) $false
    $highRate=Build-OperatingOutcome $config ($r+[decimal]0.01) $false
    $models[$config.ID]=[pscustomobject]@{Base=$base;Zero=$zero;LowRate=$lowRate;HighRate=$highRate
        PreFade=(Get-PreFadeValue $base $r)}
}
$models['O5']=Build-DistressOutcome 'O5'
$models['O6']=Build-DistressOutcome 'O6'
$distressSens=@{}
foreach($id in @('O5','O6')) {
    $distressSens[$id]=[pscustomobject]@{
        Zero=(Build-DistressOutcome $id $r $true)
        LowRate=(Build-DistressOutcome $id ($r-[decimal]0.01) $false)
        HighRate=(Build-DistressOutcome $id ($r+[decimal]0.01) $false)
    }
}

# Assertions central to the assignment.
$probabilitySum=($configs | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum + [decimal]0.015 + [decimal]0.005
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 1e-9) { throw 'Probabilities do not sum to one.' }
if ($models['O1'].Base.Rows[8].OrganicGrowth -lt [decimal]0.07 -or $models['O1'].Base.Rows[9].OrganicGrowth -lt [decimal]0.07) { throw 'O1 partition test failed.' }
if ($models['O3'].Base.Rows[9].AcquiredGrowthShare -lt [decimal]0.50 -or $models['O3'].Base.Rows[9].CumulativeAcqSpendToP1 -lt [decimal]0.40) { throw 'O3 partition test failed.' }
if ($models['O4'].Base.Rows[9].CoreRevenue -ge $revenue0) { throw 'O4 P10 core-revenue test failed.' }
if ($r -ne [decimal]0.0927) { throw 'Hurdle-rate sum failed.' }
foreach($config in $configs) {
    $priorIC=$investedCapital0
    foreach($row in $models[$config.ID].Base.Rows) {
        $bridgeCheck=$row.NetIncome+$row.DandA-$row.Capex-$row.WCInvestment-$row.OtherReinvestment+$row.NetBorrowing
        if([math]::Abs([double]($bridgeCheck-$row.OwnerCash)) -gt 0.000001){throw "Owner-cash bridge failed for $($config.ID) P$($row.Period)."}
        if([math]::Abs([double](($priorIC+$row.NetInvestment)-$row.InvestedCapital)) -gt 0.000001){throw "Balance-sheet roll failed for $($config.ID) P$($row.Period)."}
        $priorIC=$row.InvestedCapital
    }
}

Write-Output ('DECIMAL_TEST 10/4={0}' -f $known)
Write-Output ('CONSTANTS treasury={0} erp={1} r={2} shares={3} excess_assets={4} invested_capital={5} debt={6} L={7} weighted_coupon={8}' -f (Pct $treasury10Y),(Pct $impliedERP),(Pct $r),(Num $shares),(Num $excessAssets),(Num $investedCapital0),(Num $debt0),(Pct $L),(Pct $weightedCoupon))
Write-Output ''

# Period 1 spans the 83-day remainder of FY27 Q4, FY28 Q1 and Q2, and 101 days of FY28 Q3.
# Full FY27 Q4 midpoint is full-year midpoint less H1 actual and Q3 midpoint.
$fy27Q4Midpoint=[decimal]46250-[decimal]22478-[decimal]11460
$fy27Q4Stub=$fy27Q4Midpoint*[decimal]83/[decimal]92
Write-Output '|Outcome|FY27 Q4 stub (83 days)|FY28 Q1 (89 days)|FY28 Q2 (92 days)|FY28 Q3 stub (101 days)|P1 revenue|'
Write-Output '|---|---:|---:|---:|---:|---:|'
foreach($id in @('O1','O2','O3','O4','O5')) {
    $p1Revenue=if($id -eq 'O5'){$models[$id].Rows[0].Revenue}else{$models[$id].Base.Rows[0].Revenue}
    $remainder=$p1Revenue-$fy27Q4Stub
    $fy28Q1=$remainder*[decimal]89/[decimal]282
    $fy28Q2=$remainder*[decimal]92/[decimal]282
    $fy28Q3Stub=$remainder*[decimal]101/[decimal]282
    Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|' -f $id,(Num $fy27Q4Stub),(Num $fy28Q1),(Num $fy28Q2),(Num $fy28Q3Stub),(Num $p1Revenue))
}
Write-Output ('|O6|{0}|{1}|{2}|{3}|{4}|' -f (Num ([decimal]8000)),(Num ([decimal]5000)),(Num ([decimal]4000)),(Num ([decimal]3000)),(Num $models['O6'].Rows[0].Revenue))
Write-Output ''

foreach($config in $configs) {
    $bundle=$models[$config.ID]; $m=$bundle.Base
    Write-Output ('## {0} {1}' -f $config.ID,$config.Name)
    Write-Output '|P|End|Apps|Data|Services|Acquired|Revenue|Growth|Organic growth|Op margin|Net income|D&A|Capex|WC inv.|Other reinv.|Net borrowing|Owner cash|PV cash|'
    Write-Output '|--:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows) { Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|' -f $x.Period,$x.EndDate,(Num $x.Apps),(Num $x.Data),(Num $x.Services),(Num $x.AcquiredRevenue),(Num $x.Revenue),(Pct $x.TotalGrowth),(Pct $x.OrganicGrowth),(Pct $x.OpMargin),(Num $x.NetIncome),(Num $x.DandA),(Num $x.Capex),(Num $x.WCInvestment),(Num $x.OtherReinvestment),(Num $x.NetBorrowing),(Num $x.OwnerCash),(Num $x.PVCash)) }
    Write-Output '|P|Revenue|Gross profit|Operating expenses|Operating income|Interest|Pretax income|Tax|Net income|'
    Write-Output '|--:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows) { Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|' -f $x.Period,(Num $x.Revenue),(Num $x.GrossProfit),(Num $x.OperatingExpenses),(Num $x.OperatingIncome),(Num $x.Interest),(Num $x.Pretax),(Num $x.Tax),(Num $x.NetIncome)) }
    Write-Output '|P|Operating NWC|Other op. assets|Invested capital|Debt|Owner capital|SBC expense|Interest|Tax|NOPAT|'
    Write-Output '|--:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows) { Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|' -f $x.Period,(Num $x.OperatingNWC),(Num $x.OtherOperatingAssets),(Num $x.InvestedCapital),(Num $x.EndingDebt),(Num $x.OwnerCapital),(Num $x.SBC),(Num $x.Interest),(Num $x.Tax),(Num $x.NOPAT)) }
    Write-Output ('TERMINAL revenue={0} op_margin={1} D&A={2} capex={3} WC={4} other_reinvestment={5} net_investment={6} borrowing={7} owner_cash={8} reinvestment_rate={9} g/reinvestment={10} balance_sheet_incremental_RONIC={11} total_ROIC={12}' -f (Num $m.TerminalRevenue),(Pct $config.TerminalOpMargin),(Num $m.TerminalDandA),(Num $m.TerminalCapex),(Num $m.TerminalWC),(Num $m.TerminalOther),(Num $m.TerminalNetInvestment),(Num $m.TerminalBorrowing),(Num $m.TerminalOwnerCash),(Pct $m.ReinvestmentRate),(Pct $m.GrowthOverReinvestment),(Pct $m.BalanceSheetIncrementalReturn),(Pct $m.TotalReturnOnCapital))
    Write-Output ('VALUE pv_explicit={0} pv_terminal={1} excess_assets={2} equity={3} per_share={4} zero_borrowing={5} r_minus100bp={6} r_plus100bp={7} prefade_hold={8}' -f (Num $m.PVCash),(Num $m.PVTerminal),(Num $m.ExcessAssets),(Num $m.EquityValue),(PerShare $m.PerShare),(PerShare $bundle.Zero.PerShare),(PerShare $bundle.LowRate.PerShare),(PerShare $bundle.HighRate.PerShare),(PerShare $bundle.PreFade))
    Write-Output ('PARTITION P1..P10 organic_growth={0}' -f (($m.Rows|ForEach-Object{Pct $_.OrganicGrowth}) -join ','))
    Write-Output ('PARTITION P1..P10 apps_organic_growth={0}' -f (($m.Rows|ForEach-Object{Pct $_.AppsOrganicGrowth}) -join ','))
    Write-Output ('PARTITION P1..P10 AI_cumulative_growth={0}' -f (($m.Rows|ForEach-Object{Pct $_.AICumulativeGrowth}) -join ','))
    Write-Output ('PARTITION P1..P10 attrition={0}' -f (($m.Rows|ForEach-Object{Pct $_.Attrition}) -join ','))
    Write-Output ('PARTITION P1..P10 organic_cRPO={0}' -f (($m.Rows|ForEach-Object{Pct $_.OrganicCrpo}) -join ','))
    Write-Output ('PARTITION P1..P10 subscription_GM={0}' -f (($m.Rows|ForEach-Object{Pct $_.SubscriptionGM}) -join ','))
    Write-Output ('PARTITION P1..P10 external_displacement={0}' -f (($m.Rows|ForEach-Object{$_.ExternalDisplacement}) -join ','))
    Write-Output ('PARTITION P1..P10 core_revenue={0}' -f (($m.Rows|ForEach-Object{Num $_.CoreRevenue}) -join ','))
    Write-Output ('PARTITION P1..P10 acquired_growth_share={0}' -f (($m.Rows|ForEach-Object{Pct $_.AcquiredGrowthShare}) -join ','))
    Write-Output ('PARTITION P1..P10 cumulative_acq_spend/P1={0}' -f (($m.Rows|ForEach-Object{Pct $_.CumulativeAcqSpendToP1}) -join ','))
    Write-Output ''
}

foreach($id in @('O5','O6')) {
    $m=$models[$id]
    Write-Output ('## {0} {1}' -f $m.ID,$m.Name)
    Write-Output '|P|End|Revenue|Op margin|Net income|D&A|Capex|WC inv.|Other reinv.|Net borrowing|Owner cash|PV cash|Event|'
    Write-Output '|--:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows){Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|' -f $x.Period,$x.EndDate,(Num $x.Revenue),(Pct $x.OpMargin),(Num $x.NetIncome),(Num $x.DandA),(Num $x.Capex),(Num $x.WCInvestment),(Num $x.OtherReinvestment),(Num $x.NetBorrowing),(Num $x.OwnerCash),(Num $x.PVCash),$x.EventFlag)}
    Write-Output ('VALUE pv_receipts={0} common_recovery={1} excess_assets_added={2} unfloored_per_share={3} reported_per_share={4} zero_borrowing={5} r_minus100bp={6} r_plus100bp={7}' -f (Num $m.PVCash),(Num $m.CommonRecovery),(Num $m.ExcessAssetsAdded),(PerShare $m.UnflooredPerShare),(PerShare $m.PerShare),(PerShare $distressSens[$id].Zero.PerShare),(PerShare $distressSens[$id].LowRate.PerShare),(PerShare $distressSens[$id].HighRate.PerShare))
    Write-Output ''
}

$weighted=[decimal]0
foreach($config in $configs){$weighted += $config.Probability*$models[$config.ID].Base.PerShare}
$weighted += [decimal]0.015*$models['O5'].PerShare + [decimal]0.005*$models['O6'].PerShare
Write-Output ('OUTCOME_VALUES O1={0} O2={1} O3={2} O4={3} O5={4} O6={5} weighted={6} probability_sum={7}' -f (PerShare $models['O1'].Base.PerShare),(PerShare $models['O2'].Base.PerShare),(PerShare $models['O3'].Base.PerShare),(PerShare $models['O4'].Base.PerShare),(PerShare $models['O5'].PerShare),(PerShare $models['O6'].PerShare),(PerShare $weighted),$probabilitySum)
