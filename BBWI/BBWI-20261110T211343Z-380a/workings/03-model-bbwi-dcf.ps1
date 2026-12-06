# BBWI model-stage scenario DCF.
# All monetary amounts are USD millions, except per-share values. Rates are decimals.
# Inputs are transcribed from the filings and primary sources cited in the model report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]$x }
function DA([string]$csv) { @($csv.Split(',') | ForEach-Object { D $_.Trim() }) }
function F([decimal]$x, [int]$n = 1) { $x.ToString("N$n") }
function FP([decimal]$x, [int]$n = 1) { $x.ToString("P$n") }

# Required known-value test.
$known = (D '10') / (D '4')
if ($known -ne (D '2.5')) { throw 'Decimal arithmetic test failed.' }

# Constants.
$valuationDate = [datetime]'2026-11-10'
$treasury10y = D '0.0488'       # Treasury, 2026-11-09
$impliedErp = D '0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10y + $impliedErp
$shares = D '202.645'
$excessCash = D '110.671'
$eastonAssets = D '115'
$excessAssets = $excessCash + $eastonAssets
$taxRate = D '0.268'
$supplierFinanceBase = D '208'

# TTM channel revenue, derived as FY2025 + YTD2026 - YTD2025.
$baseStore = D '5469'
$baseDirect = D '1399'
$baseOther = D '341'
$baseRevenue = $baseStore + $baseDirect + $baseOther

# Latest operating balance sheet, adjusted for separately valued assets.
$minimumOperatingCash = D '350'
$ar = D '154'
$inventory = D '883'
$otherCurrentOperating = D '138'
$netPpe = D '1106'
$leaseAssets = D '1012'
$goodwill = D '628'
$tradeName = D '165'
$deferredTaxAssets = D '108'
$otherOperatingAssets = D '53' # $87 other assets less $34 Easton.
$grossOperatingInvestedCapital = $minimumOperatingCash + $ar + $inventory + $otherCurrentOperating +
    $netPpe + $leaseAssets + $goodwill + $tradeName + $deferredTaxAssets + $otherOperatingAssets
$openingDebt = D '3366'         # Pro-forma carrying debt after August redemption.
$L = $openingDebt / $grossOperatingInvestedCapital

# Net operating-capital balance-sheet starting values.
$reportedOperatingNwc = ($ar + $inventory + $otherCurrentOperating) - ((D '676') + (D '556')) # -57
$underlyingNwc = $reportedOperatingNwc + $supplierFinanceBase                          # 151
$underlyingNwcRatio = $underlyingNwc / $baseRevenue
$otherNetOperatingCapital = D '602' # Lease/intangible/deferred/other operating assets net of related liabilities.
$openingNetOperatingCapital = $minimumOperatingCash + $reportedOperatingNwc + $netPpe + $otherNetOperatingCapital

# Historical gross-capital return anchor. TTM operating income is normalized for
# the settlement benefit, tariff refund and transformation expense identified in
# the research stage. This is deliberately compared with the same gross operating
# capital definition used to establish L.
$ttmOperatingIncome = D '1206'
$normalizedTtmOperatingIncome = $ttmOperatingIncome - (D '88') - (D '80') + (D '32')
$normalizedTtmNopat = $normalizedTtmOperatingIncome * ((D '1') - $taxRate)
$normalizedTtmGrossReturn = $normalizedTtmNopat / $grossOperatingInvestedCapital

# Period-1 comparison anchors from the latest quarter and current company guidance.
$q2RevenueAnnualized = (D '1514') * (D '4')
$q2NormalizedOperatingIncome = (D '216') + (D '9') - (D '80') # Add transformation cost, remove tariff refund.
$q2NormalizedOperatingMargin = $q2NormalizedOperatingIncome / (D '1514')
$q2CapexAnnualized = ((D '98') - (D '49')) * (D '4')
$q2DaAnnualized = (D '59') * (D '4')
$q2EffectiveTaxRate = (D '46') / (D '164')
$fy2026GuideLow = (D '7291') * ((D '1')-(D '0.040'))
$fy2026GuideHigh = (D '7291') * ((D '1')-(D '0.025'))
$fy2026GuideMid = ($fy2026GuideLow + $fy2026GuideHigh) / (D '2')

# Outcome data. Channel growth is decomposed into price and volume in the calculations.
$outcomes = @(
    [ordered]@{
        ID='O1'; Name='Brand Renewal'; Probability=D '0.27'; TerminalGrowth=D '0.020';
        StoreGrowth=DA '-0.04,-0.01,0.01,0.02,0.025,0.025,0.025,0.023,0.022,0.020';
        DirectGrowth=DA '0.03,0.05,0.05,0.04,0.04,0.035,0.03,0.028,0.025,0.022';
        OtherGrowth=DA '0.15,0.12,0.10,0.08,0.06,0.05,0.04,0.03,0.025,0.020';
        StorePrice=DA '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020';
        DirectPrice=DA '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015';
        OtherPrice=DA '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020';
        StoreCountGrowth=DA '0.010,0.005,0.005,0.005,0.005,0.005,0.003,0.002,0.002,0.000';
        GrossMargin=DA '0.420,0.425,0.430,0.435,0.440,0.440,0.440,0.435,0.430,0.425';
        OperatingMargin=DA '0.125,0.135,0.143,0.150,0.155,0.158,0.155,0.150,0.142,0.135';
        DaRatio=DA '0.0345,0.0340,0.0335,0.0330,0.0325,0.0320,0.0315,0.0310,0.0305,0.0300';
        CapexRatio=DA '0.0350,0.0380,0.0400,0.0420,0.0440,0.0450,0.0460,0.0480,0.0500,0.0510';
        NwcRatio=DA '0.020946,0.020946,0.020946,0.020946,0.020946,0.020946,0.020946,0.020946,0.020946,0.020946';
        SupplierFinance=DA '208,208,208,208,208,208,208,208,208,208';
        SbcRatio=DA '0.0045,0.0045,0.0045,0.0045,0.0045,0.0045,0.0045,0.0045,0.0045,0.0045';
        InterestRate=DA '0.070,0.069,0.068,0.067,0.066,0.065,0.065,0.065,0.065,0.065';
        CustomerEvidence=DA '0,1,1,1,1,1,1,1,1,1'; ImpairmentFlag=DA '0,0,0,0,0,0,0,0,0,0'
    },
    [ordered]@{
        ID='O2'; Name='Channel Migration'; Probability=D '0.18'; TerminalGrowth=D '0.015';
        StoreGrowth=DA '-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0.00,0.005,0.005,0.005';
        DirectGrowth=DA '0.06,0.08,0.08,0.07,0.06,0.05,0.04,0.03,0.025,0.020';
        OtherGrowth=DA '0.30,0.25,0.20,0.15,0.12,0.10,0.08,0.06,0.04,0.03';
        StorePrice=DA '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020';
        DirectPrice=DA '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015';
        OtherPrice=DA '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020';
        StoreCountGrowth=DA '-0.010,-0.015,-0.015,-0.010,-0.010,-0.005,-0.005,-0.005,-0.005,-0.005';
        GrossMargin=DA '0.415,0.414,0.412,0.410,0.408,0.405,0.403,0.400,0.398,0.395';
        OperatingMargin=DA '0.115,0.118,0.120,0.122,0.123,0.122,0.120,0.118,0.116,0.115';
        DaRatio=DA '0.0340,0.0335,0.0330,0.0325,0.0320,0.0315,0.0310,0.0305,0.0300,0.0280';
        CapexRatio=DA '0.0320,0.0300,0.0280,0.0270,0.0270,0.0280,0.0300,0.0340,0.0380,0.0415';
        NwcRatio=DA '0.020946,0.0200,0.0190,0.0180,0.0170,0.0165,0.0160,0.0155,0.0150,0.0150';
        SupplierFinance=DA '208,208,208,208,208,208,208,208,208,208';
        SbcRatio=DA '0.0040,0.0040,0.0040,0.0040,0.0040,0.0040,0.0040,0.0040,0.0040,0.0040';
        InterestRate=DA '0.070,0.071,0.072,0.073,0.074,0.075,0.075,0.075,0.075,0.075';
        CustomerEvidence=DA '0,0,0,0,0,0,0,0,0,0'; ImpairmentFlag=DA '0,0,0,0,0,0,0,0,0,0'
    },
    [ordered]@{
        ID='O3'; Name='Managed Plateau'; Probability=D '0.36'; TerminalGrowth=D '0.010';
        StoreGrowth=DA '-0.07,-0.02,-0.01,-0.01,-0.01,-0.01,-0.01,-0.005,0.00,0.00';
        DirectGrowth=DA '0.03,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01';
        OtherGrowth=DA '0.20,0.05,0.04,0.03,0.02,0.02,0.01,0.01,0.01,0.01';
        StorePrice=DA '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020';
        DirectPrice=DA '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015';
        OtherPrice=DA '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020';
        StoreCountGrowth=DA '-0.020,-0.015,-0.010,-0.005,0.000,0.000,-0.005,0.000,0.000,0.000';
        GrossMargin=DA '0.415,0.415,0.414,0.412,0.410,0.408,0.405,0.403,0.400,0.398';
        OperatingMargin=DA '0.110,0.112,0.113,0.113,0.112,0.110,0.108,0.107,0.106,0.105';
        DaRatio=DA '0.0340,0.0340,0.0335,0.0330,0.0325,0.0320,0.0315,0.0310,0.0305,0.0300';
        CapexRatio=DA '0.0320,0.0300,0.0280,0.0270,0.0270,0.0280,0.0300,0.0330,0.0360,0.0385';
        NwcRatio=DA '0.020946,0.020946,0.020946,0.020946,0.020946,0.020946,0.020946,0.020946,0.020946,0.020946';
        SupplierFinance=DA '208,208,208,208,208,208,208,208,208,208';
        SbcRatio=DA '0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035';
        InterestRate=DA '0.070,0.072,0.074,0.076,0.078,0.080,0.080,0.080,0.080,0.080';
        CustomerEvidence=DA '0,0,0,0,0,0,0,0,0,0'; ImpairmentFlag=DA '0,0,0,0,0,0,0,0,0,0'
    },
    [ordered]@{
        ID='O4'; Name='Brand Impairment'; Probability=D '0.16'; TerminalGrowth=D '0.000';
        StoreGrowth=DA '-0.11,-0.08,-0.07,-0.06,-0.05,-0.05,-0.04,-0.04,-0.03,-0.03';
        DirectGrowth=DA '-0.04,-0.03,-0.02,-0.02,-0.02,-0.01,-0.01,-0.01,-0.01,-0.01';
        OtherGrowth=DA '0.10,0.05,0.03,0.02,0.01,0.00,0.00,-0.01,-0.01,-0.01';
        StorePrice=DA '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010';
        DirectPrice=DA '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010';
        OtherPrice=DA '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015';
        StoreCountGrowth=DA '-0.030,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040,-0.030,-0.030,-0.030';
        GrossMargin=DA '0.390,0.380,0.370,0.365,0.360,0.355,0.350,0.350,0.350,0.350';
        OperatingMargin=DA '0.080,0.070,0.060,0.055,0.050,0.050,0.055,0.060,0.065,0.070';
        DaRatio=DA '0.0340,0.0330,0.0320,0.0310,0.0300,0.0290,0.0280,0.0270,0.0260,0.0250';
        CapexRatio=DA '0.0280,0.0250,0.0220,0.0200,0.0180,0.0180,0.0200,0.0220,0.0240,0.0250';
        NwcRatio=DA '0.0250,0.0270,0.0290,0.0310,0.0330,0.0350,0.0370,0.0390,0.0400,0.0400';
        SupplierFinance=DA '190,175,160,145,130,115,100,90,80,70';
        SbcRatio=DA '0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030';
        InterestRate=DA '0.080,0.085,0.090,0.095,0.100,0.100,0.100,0.095,0.090,0.090';
        CustomerEvidence=DA '0,0,0,0,0,0,0,0,0,0'; ImpairmentFlag=DA '0,0,0,1,1,1,1,1,1,1'
    }
)

function DiscountFactors([decimal]$rate, [int]$years) {
    $result = @(); $factor = D '1'
    1..$years | ForEach-Object { $factor = $factor * ((D '1') + $rate); $result += ((D '1') / $factor) }
    return ,$result
}

function Model-OperatingOutcome($o) {
    $rows = @()
    $store = $baseStore; $direct = $baseDirect; $other = $baseOther
    $debt = $openingDebt; $ppe = $netPpe; $previousNwc = $reportedOperatingNwc
    $pv = D '0'; $pvZero = D '0'
    $dfs = DiscountFactors $r 10
    for ($i=0; $i -lt 10; $i++) {
        $storeVolume = (((D '1') + $o.StoreGrowth[$i]) / ((D '1') + $o.StorePrice[$i])) - (D '1')
        $directVolume = (((D '1') + $o.DirectGrowth[$i]) / ((D '1') + $o.DirectPrice[$i])) - (D '1')
        $otherVolume = (((D '1') + $o.OtherGrowth[$i]) / ((D '1') + $o.OtherPrice[$i])) - (D '1')
        $store = $store * ((D '1') + $o.StorePrice[$i]) * ((D '1') + $storeVolume)
        $direct = $direct * ((D '1') + $o.DirectPrice[$i]) * ((D '1') + $directVolume)
        $other = $other * ((D '1') + $o.OtherPrice[$i]) * ((D '1') + $otherVolume)
        $revenue = $store + $direct + $other
        $grossProfit = $revenue * $o.GrossMargin[$i]
        $operatingIncome = $revenue * $o.OperatingMargin[$i]
        $operatingExpense = $grossProfit - $operatingIncome
        $openingDebtThisPeriod = $debt
        $interest = $openingDebtThisPeriod * $o.InterestRate[$i]
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
        $netIncome = $pretax - $tax
        $da = $revenue * $o.DaRatio[$i]
        $capex = $revenue * $o.CapexRatio[$i]
        $nwc = ($revenue * $o.NwcRatio[$i]) - $o.SupplierFinance[$i]
        $wcInvestment = $nwc - $previousNwc
        $otherReinvestment = D '0'
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $debt = $openingDebtThisPeriod + $netBorrowing
        $ppe = $ppe + $capex - $da
        $investedCapital = $minimumOperatingCash + $nwc + $ppe + $otherNetOperatingCapital
        $ownerCapital = $investedCapital - $debt
        $sbc = $revenue * $o.SbcRatio[$i]
        $nopat = $operatingIncome * ((D '1') - $taxRate)
        $storeProductivityGrowth = (((D '1') + $o.StoreGrowth[$i]) / ((D '1') + $o.StoreCountGrowth[$i])) - (D '1')

        # Zero-net-borrowing comparison keeps debt principal constant but applies the same refinancing rate path.
        $interestZero = $openingDebt * $o.InterestRate[$i]
        $pretaxZero = $operatingIncome - $interestZero
        $taxZero = if ($pretaxZero -gt 0) { $pretaxZero * $taxRate } else { D '0' }
        $netIncomeZero = $pretaxZero - $taxZero
        $ownerCashZero = $netIncomeZero + $da - $capex - $wcInvestment - $otherReinvestment

        $discounted = $ownerCash * $dfs[$i]
        $discountedZero = $ownerCashZero * $dfs[$i]
        $pv += $discounted; $pvZero += $discountedZero
        $rows += [pscustomobject]@{
            Period=$i+1; Date=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');
            Store=$store; Direct=$direct; Other=$other; Revenue=$revenue;
            StorePrice=$o.StorePrice[$i]; StoreVolume=$storeVolume; StoreCountGrowth=$o.StoreCountGrowth[$i]; StoreProductivityGrowth=$storeProductivityGrowth;
            GrossMargin=$o.GrossMargin[$i]; GrossProfit=$grossProfit; OperatingExpense=$operatingExpense; OperatingMargin=$o.OperatingMargin[$i]; OperatingIncome=$operatingIncome;
            Sbc=$sbc; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome;
            Da=$da; Capex=$capex; Nwc=$nwc; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment;
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue; Debt=$debt; NetPpe=$ppe; InvestedCapital=$investedCapital; OwnerCapital=$ownerCapital;
            Nopat=$nopat; OwnerCashZero=$ownerCashZero; CustomerEvidence=$o.CustomerEvidence[$i]; ImpairmentFlag=$o.ImpairmentFlag[$i]
        }
        $previousNwc = $nwc
    }

    # Terminal year from P10.
    $last = $rows[-1]
    $termRevenue = $last.Revenue * ((D '1') + $o.TerminalGrowth)
    $termOperatingIncome = $termRevenue * $o.OperatingMargin[9]
    $termNopat = $termOperatingIncome * ((D '1') - $taxRate)
    $termInterest = $last.Debt * $o.InterestRate[9]
    $termPretax = $termOperatingIncome - $termInterest
    $termTax = if ($termPretax -gt 0) { $termPretax * $taxRate } else { D '0' }
    $termNi = $termPretax - $termTax
    $termDa = $termRevenue * $o.DaRatio[9]
    $termCapex = $termRevenue * $o.CapexRatio[9]
    $termNwc = ($termRevenue * $o.NwcRatio[9]) - $o.SupplierFinance[9]
    $termWcInvestment = $termNwc - $last.Nwc
    $termNetInvestment = $termCapex - $termDa + $termWcInvestment
    $termNetBorrowing = $L * $termNetInvestment
    $termOwnerCash = $termNi + $termDa - $termCapex - $termWcInvestment + $termNetBorrowing
    $terminalValue = $termOwnerCash / ($r - $o.TerminalGrowth)
    $pvTerminal = $terminalValue * $dfs[9]
    $unflooredEquity = $pv + $pvTerminal + $excessAssets
    $equity = [decimal][math]::Max([double]$unflooredEquity,0)
    $perShare = $equity / $shares

    # Zero-net-borrowing terminal comparison.
    $termInterestZero = $openingDebt * $o.InterestRate[9]
    $termPretaxZero = $termOperatingIncome - $termInterestZero
    $termTaxZero = if ($termPretaxZero -gt 0) { $termPretaxZero * $taxRate } else { D '0' }
    $termNiZero = $termPretaxZero - $termTaxZero
    $termOwnerCashZero = $termNiZero + $termDa - $termCapex - $termWcInvestment
    $terminalValueZero = $termOwnerCashZero / ($r - $o.TerminalGrowth)
    $unflooredZero = $pvZero + ($terminalValueZero * $dfs[9]) + $excessAssets
    $equityZero = [decimal][math]::Max([double]$unflooredZero,0)
    $perShareZero = $equityZero / $shares

    # Terminal sensitivity with P5 operating/capital ratios held rather than the P6-P10 fade.
    $pre = $rows[4]
    $preOpIncome = $termRevenue * $o.OperatingMargin[4]
    $preInterest = $last.Debt * $o.InterestRate[4]
    $prePretax = $preOpIncome - $preInterest
    $preTax = if ($prePretax -gt 0) { $prePretax * $taxRate } else { D '0' }
    $preNi = $prePretax - $preTax
    $preDa = $termRevenue * $o.DaRatio[4]
    $preCapex = $termRevenue * $o.CapexRatio[4]
    $preWcInvestment = ($termRevenue - $last.Revenue) * $o.NwcRatio[4]
    $preNetInvestment = $preCapex - $preDa + $preWcInvestment
    $preNetBorrowing = $L * $preNetInvestment
    $preOwnerCash = $preNi + $preDa - $preCapex - $preWcInvestment + $preNetBorrowing
    $preTerminalValue = $preOwnerCash / ($r - $o.TerminalGrowth)
    $preFadePerShare = ($pv + $preTerminalValue * $dfs[9] + $excessAssets) / $shares

    # Rate sensitivities, cash flows unchanged.
    $lowRate = $r - (D '0.01'); $highRate = $r + (D '0.01')
    $dfLow = DiscountFactors $lowRate 10; $dfHigh = DiscountFactors $highRate 10
    $pvLow = D '0'; $pvHigh = D '0'
    for ($i=0; $i -lt 10; $i++) { $pvLow += $rows[$i].OwnerCash*$dfLow[$i]; $pvHigh += $rows[$i].OwnerCash*$dfHigh[$i] }
    $valueLowRate = ($pvLow + ($termOwnerCash/($lowRate-$o.TerminalGrowth))*$dfLow[9] + $excessAssets) / $shares
    $valueHighRate = ($pvHigh + ($termOwnerCash/($highRate-$o.TerminalGrowth))*$dfHigh[9] + $excessAssets) / $shares

    $reinvestmentRate = if ($termNopat -ne 0) { $termNetInvestment / $termNopat } else { D '0' }
    $flowRonic = if ($reinvestmentRate -ne 0) { $o.TerminalGrowth / $reinvestmentRate } else { D '0' }
    $termPpe = $last.NetPpe + $termCapex - $termDa
    $termIc = $minimumOperatingCash + $termNwc + $termPpe + $otherNetOperatingCapital
    $balanceRonic = if (($termIc-$last.InvestedCapital) -ne 0) { ($termNopat-$last.Nopat)/($termIc-$last.InvestedCapital) } else { D '0' }

    return [pscustomobject]@{
        Outcome=$o; Rows=$rows; TermRevenue=$termRevenue; TermOperatingIncome=$termOperatingIncome; TermNopat=$termNopat; TermDa=$termDa; TermCapex=$termCapex;
        TermNwc=$termNwc; TermWcInvestment=$termWcInvestment; TermNetInvestment=$termNetInvestment; TermNetBorrowing=$termNetBorrowing; TermOwnerCash=$termOwnerCash;
        TerminalValue=$terminalValue; PvExplicit=$pv; PvTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity; PerShare=$perShare;
        PerShareZero=$perShareZero; UnflooredZero=$unflooredZero; PreFadePerShare=$preFadePerShare; LowRatePerShare=$valueLowRate; HighRatePerShare=$valueHighRate;
        ReinvestmentRate=$reinvestmentRate; FlowRonic=$flowRonic; BalanceRonic=$balanceRonic; TermInvestedCapital=$termIc
    }
}

$models = @()
foreach ($o in $outcomes) { $models += Model-OperatingOutcome $o }

# P1 is the twelve months after the valuation date, not a fiscal year. The
# seasonal allocation is a presentation bridge: 34% for the unelapsed portion
# of the current holiday quarter, 19%/21%/22% for the next three full fiscal
# quarters, and 4% for the opening days of the next holiday quarter. The weights
# sum to one, and no pre-valuation-date receipt is included.
$p1ComponentNames = @('Remainder FY26 Q4','FY27 Q1','FY27 Q2','FY27 Q3','Opening FY27 Q4')
$p1ComponentWeights = DA '0.34,0.19,0.21,0.22,0.04'
if (($p1ComponentWeights | Measure-Object -Sum).Sum -ne (D '1')) { throw 'P1 component weights do not sum to one.' }

# O5: representative distress at P2. No ordinary new borrowing; common receives the
# P1 owner shortfall and then an optimistic liquidation residual, floored at zero.
$o5 = [ordered]@{ ID='O5'; Name='Financial Restructuring'; Probability=D '0.03' }
$o5Store = $baseStore*(D '0.82'); $o5Direct=$baseDirect*(D '0.88'); $o5Other=$baseOther
$o5Revenue=$o5Store+$o5Direct+$o5Other
$o5OpIncome=$o5Revenue*(D '0.02'); $o5Interest=$openingDebt*(D '0.10'); $o5Pretax=$o5OpIncome-$o5Interest; $o5Tax=D '0'; $o5Ni=$o5Pretax
$o5Da=$o5Revenue*(D '0.03'); $o5Capex=$o5Revenue*(D '0.02')
$o5Nwc=$o5Revenue*(D '0.04')-(D '100'); $o5WcInvestment=$o5Nwc-$reportedOperatingNwc
$o5NetInvestment=$o5Capex-$o5Da+$o5WcInvestment; $o5NetBorrowing=D '0'
$o5OwnerCash=$o5Ni+$o5Da-$o5Capex-$o5WcInvestment
$liquidationAssets=$minimumOperatingCash+$excessCash+$eastonAssets+($ar*(D '0.80'))+($inventory*(D '0.50'))+($otherCurrentOperating*(D '0.25'))+($netPpe*(D '0.25'))+($otherOperatingAssets*(D '0.25'))
$seniorClaims=$openingDebt+(D '1130')
$liquidationResidual=$liquidationAssets-$seniorClaims # Ignores AP/accruals, so is an optimistic bound.
$dfO5=DiscountFactors $r 2
$o5Unfloored=$o5OwnerCash*$dfO5[0]+$liquidationResidual*$dfO5[1]
$o5UnflooredPerShare=$o5Unfloored/$shares
$o5PerShare=[decimal][math]::Max([double]$o5UnflooredPerShare,0)

# Outputs.
Write-Output ("Known decimal check: 10 / 4 = {0}" -f $known)
Write-Output ("r = {0} + {1} = {2}" -f $treasury10y,$impliedErp,$r)
Write-Output ("Gross operating invested capital = {0}; debt = {1}; L = {2}" -f (F $grossOperatingInvestedCapital 3),(F $openingDebt 3),(FP $L 6))
Write-Output ("Net operating capital = {0}; underlying NWC ratio = {1}; excess assets = {2}; shares = {3}" -f (F $openingNetOperatingCapital 3),(FP $underlyingNwcRatio 6),(F $excessAssets 3),(F $shares 3))
Write-Output ("Normalized TTM operating income {0}; normalized NOPAT {1}; gross-capital return {2}" -f (F $normalizedTtmOperatingIncome 3),(F $normalizedTtmNopat 3),(FP $normalizedTtmGrossReturn 3))
Write-Output ("P1 anchors: FY2026 revenue guide {0}-{1}, midpoint {2}; Q2 annualized revenue {3}; normalized Q2 operating margin {4}; Q2 annualized capex {5}; D&A {6}; Q2 tax rate {7}; tax target {8}" -f
    (F $fy2026GuideLow 3),(F $fy2026GuideHigh 3),(F $fy2026GuideMid 3),(F $q2RevenueAnnualized 3),(FP $q2NormalizedOperatingMargin 3),(F $q2CapexAnnualized 3),(F $q2DaAnnualized 3),(FP $q2EffectiveTaxRate 1),(FP $taxRate 1))
Write-Output "P1 seasonal component bridge: ID|Component|Weight|Revenue|Operating income|Owner cash"
foreach($m in $models) {
    for($i=0;$i -lt $p1ComponentWeights.Count;$i++) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $m.Outcome.ID,$p1ComponentNames[$i],(FP $p1ComponentWeights[$i] 1),(F ($m.Rows[0].Revenue*$p1ComponentWeights[$i])),(F ($m.Rows[0].OperatingIncome*$p1ComponentWeights[$i])),(F ($m.Rows[0].OwnerCash*$p1ComponentWeights[$i])))
    }
}
for($i=0;$i -lt $p1ComponentWeights.Count;$i++) {
    Write-Output ("O5|{0}|{1}|{2}|{3}|{4}" -f $p1ComponentNames[$i],(FP $p1ComponentWeights[$i] 1),(F ($o5Revenue*$p1ComponentWeights[$i])),(F ($o5OpIncome*$p1ComponentWeights[$i])),(F ($o5OwnerCash*$p1ComponentWeights[$i])))
}

Write-Output "Segment driver endpoints: ID|Channel|P1 price|P1 volume|P10 price|P10 volume"
foreach($o in $outcomes) {
    $sv1=((D '1')+$o.StoreGrowth[0])/((D '1')+$o.StorePrice[0])-(D '1'); $sv10=((D '1')+$o.StoreGrowth[9])/((D '1')+$o.StorePrice[9])-(D '1')
    $dv1=((D '1')+$o.DirectGrowth[0])/((D '1')+$o.DirectPrice[0])-(D '1'); $dv10=((D '1')+$o.DirectGrowth[9])/((D '1')+$o.DirectPrice[9])-(D '1')
    $ov1=((D '1')+$o.OtherGrowth[0])/((D '1')+$o.OtherPrice[0])-(D '1'); $ov10=((D '1')+$o.OtherGrowth[9])/((D '1')+$o.OtherPrice[9])-(D '1')
    Write-Output ("{0}|Store|{1}|{2}|{3}|{4}" -f $o.ID,(FP $o.StorePrice[0] 2),(FP $sv1 2),(FP $o.StorePrice[9] 2),(FP $sv10 2))
    Write-Output ("{0}|Direct|{1}|{2}|{3}|{4}" -f $o.ID,(FP $o.DirectPrice[0] 2),(FP $dv1 2),(FP $o.DirectPrice[9] 2),(FP $dv10 2))
    Write-Output ("{0}|Other|{1}|{2}|{3}|{4}" -f $o.ID,(FP $o.OtherPrice[0] 2),(FP $ov1 2),(FP $o.OtherPrice[9] 2),(FP $ov10 2))
}

foreach ($m in $models) {
    Write-Output ""
    Write-Output ("===== {0} {1} =====" -f $m.Outcome.ID,$m.Outcome.Name)
    Write-Output "P|End|Store|Direct|Other|Revenue|Gross%|GrossProfit|OperatingExpense|OpInc|Op%|Interest|Pretax|Tax|NI|D&A|Capex|NWC|WCInv|NetInv|NetBorrow|OwnerCF|OCF%|Debt|NetPPE|InvestedCap"
    foreach($x in $m.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}|{22}|{23}|{24}|{25}" -f
            $x.Period,$x.Date,(F $x.Store),(F $x.Direct),(F $x.Other),(F $x.Revenue),(FP $x.GrossMargin),(F $x.GrossProfit),(F $x.OperatingExpense),(F $x.OperatingIncome),(FP $x.OperatingMargin),(F $x.Interest),(F $x.Pretax),(F $x.Tax),(F $x.NetIncome),(F $x.Da),(F $x.Capex),(F $x.Nwc),(F $x.WcInvestment),(F $x.NetInvestment),(F $x.NetBorrowing),(F $x.OwnerCash),(FP $x.OwnerCashMargin),(F $x.Debt),(F $x.NetPpe),(F $x.InvestedCapital))
    }
    Write-Output ("Terminal: Revenue {0}; OpInc {1}; D&A {2}; Capex {3}; WCInv {4}; NetInv {5}; NetBorrow {6}; OwnerCF {7}; TV {8}" -f
        (F $m.TermRevenue),(F $m.TermOperatingIncome),(F $m.TermDa),(F $m.TermCapex),(F $m.TermWcInvestment),(F $m.TermNetInvestment),(F $m.TermNetBorrowing),(F $m.TermOwnerCash),(F $m.TerminalValue))
    Write-Output ("PV explicit {0}; PV terminal {1}; unfloored equity {2}; value/share {3}; zero-NB/share {4}" -f
        (F $m.PvExplicit),(F $m.PvTerminal),(F $m.UnflooredEquity),(F $m.PerShare 2),(F $m.PerShareZero 2))
    Write-Output ("Sensitivities: r-100bp {0}; r+100bp {1}; P5 ratios held {2}" -f (F $m.LowRatePerShare 2),(F $m.HighRatePerShare 2),(F $m.PreFadePerShare 2))
    Write-Output ("Terminal reinvestment rate {0}; flow RONIC {1}; balance-sheet RONIC {2}; r {3}" -f (FP $m.ReinvestmentRate 3),(FP $m.FlowRonic 3),(FP $m.BalanceRonic 3),(FP $r 3))
    Write-Output "Partition values: P|RevenueGrowth|StoreProductivityGrowth|StorePlusDirect|NonStore|OpMargin|OwnerCFMargin|CustomerEvidence|ImpairmentFlag|Distress"
    for($i=0;$i -lt 10;$i++) {
        $x=$m.Rows[$i]
        $growth=if($i -eq 0){$x.Revenue/$baseRevenue-(D '1')}else{$x.Revenue/$m.Rows[$i-1].Revenue-(D '1')}
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|0" -f $x.Period,(FP $growth 2),(FP $x.StoreProductivityGrowth 2),(F ($x.Store+$x.Direct)),(F ($x.Direct+$x.Other)),(FP $x.OperatingMargin 2),(FP $x.OwnerCashMargin 2),[int]$x.CustomerEvidence,[int]$x.ImpairmentFlag)
    }
}

Write-Output ""
Write-Output "===== O5 Financial Restructuring ====="
Write-Output ("P1 revenue {0}; OpInc {1}; Interest {2}; NI {3}; D&A {4}; Capex {5}; WCInv {6}; OwnerCF/common receipt {7}" -f (F $o5Revenue),(F $o5OpIncome),(F $o5Interest),(F $o5Ni),(F $o5Da),(F $o5Capex),(F $o5WcInvestment),(F $o5OwnerCash))
Write-Output ("P2 optimistic liquidation assets {0}; debt+lease claims {1}; common residual {2}" -f (F $liquidationAssets),(F $seniorClaims),(F $liquidationResidual))
Write-Output ("Unfloored PV/share {0}; reported floored value/share {1}; zero-NB/share {1}" -f (F $o5UnflooredPerShare 2),(F $o5PerShare 2))

$weighted = D '0'
foreach($m in $models){$weighted += $m.Outcome.Probability*$m.PerShare}
$weighted += $o5.Probability*$o5PerShare
Write-Output ""
Write-Output ("Probability-weighted scenario value/share = {0}" -f (F $weighted 2))
Write-Output "Outcome values:"
foreach($m in $models){Write-Output ("{0}|{1}|{2}|{3}" -f $m.Outcome.ID,(FP $m.Outcome.Probability 2),(F $m.PerShare 2),(F $m.PerShareZero 2))}
Write-Output ("O5|{0}|{1}|{1}" -f (FP $o5.Probability 2),(F $o5PerShare 2))
