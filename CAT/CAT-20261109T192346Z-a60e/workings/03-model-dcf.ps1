# Caterpillar (CAT) model-stage DCF calculations
# Units: USD millions except per-share amounts, percentages, multiples and dates.

$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]$value }
function A([string]$csv) { return @($csv.Split(',') | ForEach-Object { D $_.Trim() }) }
function F([decimal]$value, [int]$digits = 1) {
    $format = '{0:N' + $digits + '}'
    return ($format -f $value)
}
function P([decimal]$value, [int]$digits = 1) {
    $format = '{0:N' + $digits + '}%'
    return ($format -f ($value * (D '100')))
}

# Decimal arithmetic self-test required by the analytical policy.
$selfTest = (D '100') / (D '4')
if ($selfTest -ne (D '25')) { throw 'Decimal arithmetic self-test failed.' }
"Decimal self-test: 100 / 4 = $selfTest"

# Common valuation constants.
$valuationDate = [datetime]'2026-11-09'
$treasury10Y = D '0.0486'  # U.S. Treasury, 2026-11-06
$impliedErp = D '0.0441'   # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10Y + $impliedErp
$shares = D '459.394174'
$excessAssets = D '2269'

# Opening financing view at 2026-09-30. Financial Products debt is an operating
# funding liability against its loan and lease book, not unsupported enterprise debt.
$openingEquity = D '21482'
$openingIndustrialDebt = D '10650'
$openingInvestedCapital = $openingEquity + $openingIndustrialDebt - $excessAssets
$L = $openingIndustrialDebt / $openingInvestedCapital

# Financial Products' asset-backed funding share.
$openingFinanceReceivables = D '35971'
$openingLeaseAssets = D '2993'
$openingFpDebt = D '34551'
$fpFundedShare = $openingFpDebt / ($openingFinanceReceivables + $openingLeaseAssets)
$openingNetFinanceBook = ($openingFinanceReceivables + $openingLeaseAssets) - $openingFpDebt

# Operating-balance-sheet components. The residual makes the operating-asset
# presentation reconcile to the financing-view invested capital above.
$openingNwc = D '4031'
$openingIndustrialNetPpe = D '11728'
$openingOtherNetOperatingAssets = $openingInvestedCapital - $openingNwc - $openingIndustrialNetPpe - $openingNetFinanceBook

# Latest-quarter annualized segment bases from 3Q26. Segment sales include
# intersegment amounts; eliminations reconcile them to consolidated revenue.
$baseCi = D '31932'    # 7,983 * 4
$baseRi = D '18460'    # 4,615 * 4
$basePe = D '35136'    # 8,784 * 4
$baseFp = D '4708'     # 1,177 * 4
$industrialEliminationRate = (D '6912') / (D '85528')
$fpEliminationRate = (D '596') / (D '4708')
$baseRevenue = ($baseCi + $baseRi + $basePe) * ((D '1') - $industrialEliminationRate) + $baseFp * ((D '1') - $fpEliminationRate)

"`nConstants"
"Treasury 10Y = $(P $treasury10Y 2); implied ERP = $(P $impliedErp 2); r = $(P $r 2)"
"Shares = $(F $shares 6); excess assets = $(F $excessAssets 0)"
"Opening invested capital = $openingEquity + $openingIndustrialDebt - $excessAssets = $(F $openingInvestedCapital 0)"
"L = $openingIndustrialDebt / $openingInvestedCapital = $(P $L 4)"
"FP funded share = $openingFpDebt / $($openingFinanceReceivables + $openingLeaseAssets) = $(P $fpFundedShare 4)"
"Latest-quarter annualized consolidated revenue check = $(F $baseRevenue 0)"

$probabilities = [ordered]@{ O1=D '0.32'; O2=D '0.37'; O3=D '0.16'; O4=D '0.14'; O5=D '0.01' }
$probabilitySum = ($probabilities.Values | Measure-Object -Sum).Sum
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 1e-9) { throw 'Probability sum failed.' }

# Scenario arrays have ten annual values. Growth applies to the preceding run-rate
# or period. Segment margins are profit/sales. Corporate cost is a percent of
# consolidated revenue. Industrial capex is a percent of MP&E external sales;
# leased capex is a percent of Financial Products segment revenue.
$scenarios = [ordered]@{
    O1 = [ordered]@{
        Name='Power Platform'; Probability=D '0.32'; TerminalGrowth=D '0.030'
        CiGrowth=A '0.05,0.055,0.05,0.045,0.04,0.04,0.04,0.04,0.035,0.035'
        RiGrowth=A '0.06,0.06,0.055,0.05,0.045,0.04,0.04,0.04,0.035,0.035'
        PeGrowth=A '0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.05,0.045,0.04'
        FpGrowth=A '0.08,0.07,0.06,0.055,0.05,0.045,0.04,0.04,0.035,0.035'
        CiMargin=A '0.200,0.205,0.210,0.215,0.215,0.215,0.214,0.213,0.212,0.210'
        RiMargin=A '0.125,0.140,0.155,0.165,0.170,0.175,0.175,0.175,0.175,0.175'
        PeMargin=A '0.220,0.225,0.230,0.235,0.235,0.235,0.232,0.230,0.228,0.225'
        FpMargin=A '0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220'
        CorpCost=A '0.031,0.030,0.029,0.028,0.027,0.027,0.027,0.027,0.027,0.027'
        IndCapex=A '0.046,0.047,0.047,0.045,0.042,0.039,0.037,0.036,0.035,0.035'
        LeaseCapex=A '0.36,0.36,0.35,0.34,0.33,0.32,0.31,0.30,0.30,0.30'
        DaPct=A '0.032,0.032,0.032,0.032,0.032,0.032,0.032,0.032,0.032,0.032'
        WcRate=A '0.18,0.17,0.16,0.15,0.14,0.13,0.12,0.12,0.12,0.12'
        InterestRate=A '0.0485,0.0490,0.0495,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500'
        PowerGenMultiple=A '1.40,1.80,2.40,2.90,3.30,3.60,3.80,4.00,4.20,4.40'
        Services=A '24000,25500,27000,29000,31000,32500,34000,35500,37000,38500'
        CapacityOperating=A '0.65,0.75,0.85,0.92,0.96,0.97,0.97,0.97,0.97,0.97'
        Cancellation=A '0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05'
        CapacityCancelled=A '0,0,0,0,0,0,0,0,0,0'; Impairment=A '0,0,0,0,0,0,0,0,0,0'; TargetWithdrawn=A '0,0,0,0,0,0,0,0,0,0'
        DealerInventoryReduction=A '0,0,0,0,0,0,0,0,0,0'; PastDues=A '0.013,0.014,0.014,0.015,0.015,0.015,0.015,0.015,0.015,0.015'; Writeoffs=A '0.0015,0.0017,0.0018,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020'; DemandRestructuring=A '200,200,200,200,200,200,200,200,200,200'; DefaultFlag=A '0,0,0,0,0,0,0,0,0,0'
    }
    O2 = [ordered]@{
        Name='Diversified Conversion'; Probability=D '0.37'; TerminalGrowth=D '0.025'
        CiGrowth=A '0.03,0.04,0.035,0.03,0.03,0.03,0.03,0.03,0.025,0.025'
        RiGrowth=A '0.04,0.045,0.04,0.035,0.03,0.03,0.03,0.03,0.025,0.025'
        PeGrowth=A '0.08,0.07,0.06,0.05,0.04,0.04,0.035,0.035,0.03,0.03'
        FpGrowth=A '0.04,0.04,0.04,0.035,0.035,0.03,0.03,0.03,0.025,0.025'
        CiMargin=A '0.195,0.200,0.205,0.207,0.205,0.203,0.202,0.201,0.200,0.200'
        RiMargin=A '0.125,0.140,0.150,0.160,0.165,0.165,0.165,0.165,0.165,0.165'
        PeMargin=A '0.215,0.220,0.220,0.220,0.218,0.216,0.214,0.212,0.210,0.210'
        FpMargin=A '0.215,0.215,0.215,0.215,0.215,0.215,0.215,0.215,0.215,0.215'
        CorpCost=A '0.031,0.0305,0.030,0.0295,0.029,0.029,0.029,0.029,0.029,0.029'
        IndCapex=A '0.045,0.045,0.044,0.042,0.040,0.038,0.037,0.036,0.035,0.035'
        LeaseCapex=A '0.35,0.35,0.34,0.33,0.32,0.31,0.30,0.30,0.30,0.30'
        DaPct=A '0.032,0.032,0.032,0.032,0.032,0.032,0.032,0.032,0.032,0.032'
        WcRate=A '0.14,0.14,0.13,0.13,0.12,0.12,0.11,0.11,0.11,0.11'
        InterestRate=A '0.0485,0.0490,0.0495,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500,0.0500'
        PowerGenMultiple=A '1.35,1.60,1.85,2.05,2.25,2.40,2.50,2.60,2.70,2.80'
        Services=A '23500,24800,26000,27300,28500,29800,31000,32200,33400,34600'
        CapacityOperating=A '0.62,0.70,0.76,0.80,0.82,0.84,0.85,0.85,0.85,0.85'
        Cancellation=A '0.08,0.08,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10'
        CapacityCancelled=A '0,0,0,0,0,0,0,0,0,0'; Impairment=A '0,0,0,0,0,0,0,0,0,0'; TargetWithdrawn=A '0,0,0,0,0,0,0,0,0,0'
        DealerInventoryReduction=A '0,0,0,0,0,0,0,0,0,0'; PastDues=A '0.014,0.015,0.016,0.017,0.017,0.017,0.017,0.017,0.017,0.017'; Writeoffs=A '0.0018,0.0020,0.0022,0.0024,0.0024,0.0024,0.0024,0.0024,0.0024,0.0024'; DemandRestructuring=A '250,250,250,250,250,250,250,250,250,250'; DefaultFlag=A '0,0,0,0,0,0,0,0,0,0'
    }
    O3 = [ordered]@{
        Name='Capacity Overhang'; Probability=D '0.16'; TerminalGrowth=D '0.020'
        CiGrowth=A '0.02,0.02,0.00,-0.02,-0.03,0.00,0.01,0.02,0.02,0.02'
        RiGrowth=A '0.03,0.03,0.00,-0.02,-0.03,-0.01,0.01,0.02,0.02,0.02'
        PeGrowth=A '0.08,0.05,-0.05,-0.12,-0.08,-0.02,0.01,0.02,0.02,0.02'
        FpGrowth=A '0.03,0.03,0.00,-0.03,-0.04,-0.02,0.00,0.01,0.02,0.02'
        CiMargin=A '0.195,0.200,0.195,0.185,0.180,0.182,0.185,0.188,0.190,0.190'
        RiMargin=A '0.125,0.140,0.140,0.130,0.125,0.130,0.135,0.140,0.145,0.150'
        PeMargin=A '0.215,0.205,0.160,0.135,0.115,0.125,0.145,0.160,0.170,0.180'
        FpMargin=A '0.210,0.205,0.190,0.175,0.170,0.175,0.180,0.185,0.190,0.195'
        CorpCost=A '0.031,0.031,0.033,0.036,0.038,0.037,0.035,0.034,0.033,0.032'
        IndCapex=A '0.046,0.048,0.040,0.028,0.022,0.024,0.027,0.029,0.031,0.032'
        LeaseCapex=A '0.35,0.35,0.30,0.25,0.22,0.23,0.25,0.27,0.28,0.29'
        DaPct=A '0.032,0.033,0.035,0.038,0.040,0.040,0.039,0.038,0.037,0.036'
        WcRate=A '0.16,0.16,0.20,0.20,0.20,0.18,0.16,0.14,0.13,0.12'
        InterestRate=A '0.0485,0.0500,0.0520,0.0560,0.0600,0.0600,0.0580,0.0560,0.0540,0.0520'
        PowerGenMultiple=A '1.35,1.65,1.80,1.75,1.65,1.65,1.70,1.75,1.80,1.90'
        Services=A '23500,24800,25000,24500,24000,24200,24600,25200,25800,26400'
        CapacityOperating=A '0.62,0.72,0.68,0.55,0.48,0.52,0.58,0.63,0.67,0.70'
        Cancellation=A '0.08,0.15,0.25,0.32,0.35,0.35,0.32,0.30,0.28,0.25'
        CapacityCancelled=A '0,0,0.10,0.28,0.30,0.30,0.30,0.30,0.30,0.30'; Impairment=A '0,0,0,1200,300,0,0,0,0,0'; TargetWithdrawn=A '0,0,0,1,1,1,1,1,1,1'
        DealerInventoryReduction=A '0,0,500,800,800,300,0,0,0,0'; PastDues=A '0.015,0.017,0.020,0.024,0.026,0.025,0.023,0.021,0.020,0.019'; Writeoffs=A '0.0020,0.0024,0.0030,0.0038,0.0042,0.0040,0.0035,0.0030,0.0028,0.0025'; DemandRestructuring=A '250,250,400,450,450,350,300,250,250,250'; DefaultFlag=A '0,0,0,0,0,0,0,0,0,0'
    }
    O4 = [ordered]@{
        Name='Industrial Retrenchment'; Probability=D '0.14'; TerminalGrowth=D '0.020'
        CiGrowth=A '-0.05,-0.12,-0.10,-0.03,0.05,0.07,0.05,0.04,0.03,0.025'
        RiGrowth=A '-0.04,-0.10,-0.12,-0.04,0.05,0.08,0.06,0.04,0.03,0.025'
        PeGrowth=A '0.05,0.04,0.03,0.02,0.03,0.04,0.04,0.03,0.03,0.025'
        FpGrowth=A '-0.02,-0.05,-0.05,-0.02,0.02,0.04,0.04,0.03,0.03,0.025'
        CiMargin=A '0.160,0.120,0.080,0.100,0.140,0.170,0.185,0.195,0.200,0.200'
        RiMargin=A '0.100,0.065,0.040,0.060,0.100,0.135,0.150,0.160,0.165,0.165'
        PeMargin=A '0.210,0.210,0.205,0.205,0.208,0.210,0.210,0.210,0.210,0.210'
        FpMargin=A '0.190,0.140,0.080,0.100,0.150,0.180,0.195,0.205,0.210,0.210'
        CorpCost=A '0.033,0.038,0.045,0.043,0.039,0.035,0.032,0.031,0.030,0.030'
        IndCapex=A '0.032,0.024,0.018,0.020,0.025,0.029,0.032,0.033,0.034,0.034'
        LeaseCapex=A '0.28,0.22,0.18,0.18,0.20,0.23,0.26,0.28,0.29,0.29'
        DaPct=A '0.033,0.036,0.040,0.041,0.040,0.038,0.036,0.035,0.034,0.034'
        WcRate=A '0.25,0.25,0.25,0.20,0.18,0.16,0.14,0.13,0.12,0.12'
        InterestRate=A '0.0485,0.0520,0.0580,0.0600,0.0580,0.0550,0.0530,0.0520,0.0510,0.0500'
        PowerGenMultiple=A '1.25,1.45,1.65,1.85,2.05,2.25,2.45,2.60,2.75,2.90'
        Services=A '23000,23800,24500,25200,26000,27000,28000,29000,30000,31000'
        CapacityOperating=A '0.60,0.65,0.70,0.73,0.76,0.80,0.82,0.84,0.85,0.85'
        Cancellation=A '0.08,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10'
        CapacityCancelled=A '0,0,0,0,0,0,0,0,0,0'; Impairment=A '0,0,0,0,0,0,0,0,0,0'; TargetWithdrawn=A '0,0,0,0,0,0,0,0,0,0'
        DealerInventoryReduction=A '800,1600,2600,2200,800,0,0,0,0,0'; PastDues=A '0.020,0.032,0.045,0.050,0.043,0.035,0.028,0.024,0.022,0.020'; Writeoffs=A '0.0030,0.0055,0.0080,0.0090,0.0070,0.0050,0.0040,0.0035,0.0030,0.0028'; DemandRestructuring=A '350,500,700,650,400,300,250,250,250,250'; DefaultFlag=A '0,0,0,0,0,0,0,0,0,0'
    }
    O5 = [ordered]@{
        Name='Financial Distress'; Probability=D '0.01'; TerminalGrowth=D '0'
        CiGrowth=A '-0.15,-0.20,-0.25,0,0,0,0,0,0,0'; RiGrowth=A '-0.12,-0.20,-0.25,0,0,0,0,0,0,0'; PeGrowth=A '-0.05,-0.15,-0.25,0,0,0,0,0,0,0'; FpGrowth=A '-0.08,-0.15,-0.25,0,0,0,0,0,0,0'
        CiMargin=A '0.120,0.020,-0.050,0,0,0,0,0,0,0'; RiMargin=A '0.080,0.000,-0.050,0,0,0,0,0,0,0'; PeMargin=A '0.140,0.050,-0.020,0,0,0,0,0,0,0'; FpMargin=A '0.120,0.000,-0.100,0,0,0,0,0,0,0'
        CorpCost=A '0.050,0.070,0.090,0,0,0,0,0,0,0'; IndCapex=A '0.020,0.012,0.008,0,0,0,0,0,0,0'; LeaseCapex=A '0.20,0.10,0.05,0,0,0,0,0,0,0'; DaPct=A '0.034,0.038,0.042,0,0,0,0,0,0,0'; WcRate=A '0.08,0.08,0.05,0,0,0,0,0,0,0'; InterestRate=A '0.055,0.080,0.120,0,0,0,0,0,0,0'
        PowerGenMultiple=A '1.15,1.05,0.80,0,0,0,0,0,0,0'; Services=A '22000,20500,17000,0,0,0,0,0,0,0'; CapacityOperating=A '0.50,0.35,0.20,0,0,0,0,0,0,0'; Cancellation=A '0.15,0.30,0.50,0,0,0,0,0,0,0'; CapacityCancelled=A '0.10,0.30,0.60,0,0,0,0,0,0,0'; Impairment=A '0,1500,4000,0,0,0,0,0,0,0'; TargetWithdrawn=A '0,1,1,0,0,0,0,0,0,0'; DealerInventoryReduction=A '1500,3000,5000,0,0,0,0,0,0,0'; PastDues=A '0.035,0.060,0.100,0,0,0,0,0,0,0'; Writeoffs=A '0.006,0.012,0.030,0,0,0,0,0,0,0'; DemandRestructuring=A '500,1200,3000,0,0,0,0,0,0,0'; DefaultFlag=A '0,0,1,1,1,1,1,1,1,1'
    }
}

function Get-Ratio([object]$array, [int]$index, [bool]$preFade) {
    if ($preFade -and $index -ge 5) { return [decimal]$array[4] }
    return [decimal]$array[$index]
}

function Build-OperatingCase([string]$id, [bool]$zeroBorrowing = $false, [bool]$preFade = $false) {
    $s = $scenarios[$id]
    $ci=$baseCi; $ri=$baseRi; $pe=$basePe; $fp=$baseFp
    $previousRevenue=$baseRevenue
    $financeReceivables=$openingFinanceReceivables
    $leaseAssets=$openingLeaseAssets
    $nwc=$openingNwc; $industrialPpe=$openingIndustrialNetPpe; $netFinanceBook=$openingNetFinanceBook
    $otherNetAssets=$openingOtherNetOperatingAssets
    $debt=$openingIndustrialDebt
    $rows=@()

    for ($t=1; $t -le 11; $t++) {
        $i=$t-1
        if ($t -le 10) {
            $ciGrowth=[decimal]$s.CiGrowth[$i]; $riGrowth=[decimal]$s.RiGrowth[$i]; $peGrowth=[decimal]$s.PeGrowth[$i]; $fpGrowth=[decimal]$s.FpGrowth[$i]
            $ratioIndex=$i
        } else {
            $ciGrowth=[decimal]$s.TerminalGrowth; $riGrowth=[decimal]$s.TerminalGrowth; $peGrowth=[decimal]$s.TerminalGrowth; $fpGrowth=[decimal]$s.TerminalGrowth
            $ratioIndex=9
        }
        $ci=$ci*((D '1')+$ciGrowth); $ri=$ri*((D '1')+$riGrowth); $pe=$pe*((D '1')+$peGrowth); $fp=$fp*((D '1')+$fpGrowth)
        $indGross=$ci+$ri+$pe
        $mpeExternal=$indGross*((D '1')-$industrialEliminationRate)
        $fpExternal=$fp*((D '1')-$fpEliminationRate)
        $revenue=$mpeExternal+$fpExternal

        $ciMargin=Get-Ratio $s.CiMargin $ratioIndex $preFade
        $riMargin=Get-Ratio $s.RiMargin $ratioIndex $preFade
        $peMargin=Get-Ratio $s.PeMargin $ratioIndex $preFade
        $fpMargin=Get-Ratio $s.FpMargin $ratioIndex $preFade
        $corpCostRate=Get-Ratio $s.CorpCost $ratioIndex $preFade
        $segmentProfit=$ci*$ciMargin+$ri*$riMargin+$pe*$peMargin+$fp*$fpMargin
        $corporateCost=$revenue*$corpCostRate
        $operatingProfit=$segmentProfit-$corporateCost
        $openingDebt=$debt
        $interestRate=Get-Ratio $s.InterestRate $ratioIndex $preFade
        $interest=$openingDebt*$interestRate
        $pretax=$operatingProfit-$interest
        $tax=if ($pretax -gt 0) { $pretax*(D '0.23') } else { D '0' }
        $netIncome=$pretax-$tax

        $daPct=Get-Ratio $s.DaPct $ratioIndex $preFade
        $da=$revenue*$daPct
        $financeDa=$da*(D '0.25')
        $industrialDa=$da-$financeDa
        $indCapexRate=Get-Ratio $s.IndCapex $ratioIndex $preFade
        $leaseCapexRate=Get-Ratio $s.LeaseCapex $ratioIndex $preFade
        $industrialCapex=$mpeExternal*$indCapexRate
        $leaseCapex=$fp*$leaseCapexRate
        $capex=$industrialCapex+$leaseCapex

        $financeReceivableGrowth=$financeReceivables*$fpGrowth
        $leaseAssetGrowth=$leaseCapex-$financeDa
        $fpFundingGrowth=$fpFundedShare*($financeReceivableGrowth+$leaseAssetGrowth)
        $otherReinvestment=$financeReceivableGrowth-$fpFundingGrowth
        $wcRate=Get-Ratio $s.WcRate $ratioIndex $preFade
        $wcInvestment=($revenue-$previousRevenue)*$wcRate
        $netInvestment=$capex-$da+$wcInvestment+$otherReinvestment
        if ($zeroBorrowing -or $id -eq 'O5') { $netBorrowing=D '0' } else { $netBorrowing=$L*$netInvestment }
        $ownerCash=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing

        $nwc+=$wcInvestment
        $industrialPpe+=$industrialCapex-$industrialDa
        $netFinanceBook+=((D '1')-$fpFundedShare)*($financeReceivableGrowth+$leaseAssetGrowth)
        $investedCapital=$nwc+$industrialPpe+$netFinanceBook+$otherNetAssets
        $debt+=$netBorrowing
        $financeReceivables+=$financeReceivableGrowth
        $leaseAssets+=$leaseAssetGrowth
        $rollCheck=$investedCapital-($openingInvestedCapital+($rows.NetInvestment | Measure-Object -Sum).Sum)-$netInvestment

        $rows += [pscustomobject]@{
            ID=$id; Period=$t; EndDate=$valuationDate.AddYears($t).ToString('yyyy-MM-dd')
            CI=$ci; RI=$ri; PE=$pe; FP=$fp; MPEExternal=$mpeExternal; FPExternal=$fpExternal; Revenue=$revenue
            CIGrowth=$ciGrowth; RIGrowth=$riGrowth; PEGrowth=$peGrowth; FPGrowth=$fpGrowth
            CIMargin=$ciMargin; RIMargin=$riMargin; PEMargin=$peMargin; FPMargin=$fpMargin
            SegmentProfit=$segmentProfit; CorporateCost=$corporateCost; OperatingProfit=$operatingProfit
            OpeningDebt=$openingDebt; InterestRate=$interestRate; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            DA=$da; IndustrialCapex=$industrialCapex; LeaseCapex=$leaseCapex; Capex=$capex
            WCInvestment=$wcInvestment; FinanceReceivableGrowth=$financeReceivableGrowth; FPFundingGrowth=$fpFundingGrowth
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            NWC=$nwc; IndustrialNetPPE=$industrialPpe; NetFinanceBook=$netFinanceBook; OtherNetOperatingAssets=$otherNetAssets
            InvestedCapital=$investedCapital; ClosingDebt=$debt; RollCheck=$rollCheck
        }
        $previousRevenue=$revenue
    }
    return ,$rows
}

function Get-PresentValue([object[]]$rows, [decimal]$discountRate, [decimal]$terminalGrowth, [bool]$distress = $false) {
    if ($distress) {
        # No pre-default distribution is assumed. Any negative owner cash is a common
        # contribution; common recovery at the P3 default is zero. The unfloored value
        # therefore records only required contributions and has no terminal value.
        $factor=D '1'; $pv=D '0'
        1..3 | ForEach-Object {
            $factor=$factor*((D '1')+$discountRate)
            $flow=[decimal]$rows[$_-1].OwnerCash
            if ($flow -gt 0) { $flow=D '0' }
            $pv+=$flow/$factor
        }
        return [pscustomobject]@{ PVExplicit=$pv; PVTerminal=D '0'; PVOperations=$pv; EquityUnfloored=$pv+$excessAssets; Equity=[math]::Max([double]($pv+$excessAssets),0); PerShare=[math]::Max([double]($pv+$excessAssets),0)/[double]$shares; TerminalCash=D '0'; TerminalValue=D '0' }
    }
    $factor=D '1'; $pvExplicit=D '0'
    1..10 | ForEach-Object {
        $factor=$factor*((D '1')+$discountRate)
        $pvExplicit+=[decimal]$rows[$_-1].OwnerCash/$factor
    }
    $terminalCash=[decimal]$rows[10].OwnerCash
    $terminalValue=$terminalCash/($discountRate-$terminalGrowth)
    $pvTerminal=$terminalValue/$factor
    $pvOperations=$pvExplicit+$pvTerminal
    $equityUnfloored=$pvOperations+$excessAssets
    $equity=[decimal]([math]::Max([double]$equityUnfloored,0))
    return [pscustomobject]@{ PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; PVOperations=$pvOperations; EquityUnfloored=$equityUnfloored; Equity=$equity; PerShare=$equity/$shares; TerminalCash=$terminalCash; TerminalValue=$terminalValue }
}

function Get-PartitionTests([string]$id, [object[]]$rows) {
    $s=$scenarios[$id]
    $tests=@(); $priorPePeak=$basePe; $priorCiRiPeak=$baseCi+$baseRi
    for ($t=1; $t -le 10; $t++) {
        $i=$t-1; $row=$rows[$i]
        $peDecline=if ($priorPePeak -gt 0) { ($row.PE/$priorPePeak)-(D '1') } else { D '0' }
        $ciRi=$row.CI+$row.RI
        $ciRiDecline=if ($priorCiRiPeak -gt 0) { ($ciRi/$priorCiRiPeak)-(D '1') } else { D '0' }
        $nextPersistent=$false
        if ($t -lt 10) {
            $nextCiRi=$rows[$i+1].CI+$rows[$i+1].RI
            $nextPersistent=(($nextCiRi/$priorCiRiPeak)-(D '1')) -le (D '-0.15')
        }
        $peSalesPersistent=$false; $peMarginPersistent=$false
        if ($t -gt 1) {
            $previous=$tests[$i-1]
            $peSalesPersistent=($peDecline -le (D '-0.15')) -and ($previous.PEDecline -le (D '-0.15'))
            $peMarginPersistent=([decimal]$row.PEMargin -lt (D '0.15')) -and ([decimal]$rows[$i-1].PEMargin -lt (D '0.15'))
        }
        $c1=([decimal]$s.Cancellation[$i] -ge (D '0.25'))
        $c2=$peSalesPersistent -or $peMarginPersistent
        $c3=([decimal]$s.CapacityCancelled[$i] -ge (D '0.25')) -or ([decimal]$s.Impairment[$i] -ge (D '1000'))
        $c4=($t -ge 5) -and ([decimal]$s.PowerGenMultiple[$i] -lt (D '2')) -and ([decimal]$s.TargetWithdrawn[$i] -eq (D '1'))
        $o3Count=@($c1,$c2,$c3,$c4 | Where-Object { $_ }).Count
        $o3Pass=($t -ge 3) -and ($o3Count -ge 2)
        $corroboration=([decimal]$s.DealerInventoryReduction[$i] -ge (D '2000')) -or ([decimal]$s.PastDues[$i] -ge (D '0.04')) -or ([decimal]$s.Writeoffs[$i] -ge (D '0.0075')) -or ([decimal]$s.DemandRestructuring[$i] -ge (D '500'))
        $o4Pass=($ciRiDecline -le (D '-0.20')) -and $nextPersistent -and $corroboration
        $o1Pass=(($t -eq 5) -or ($t -eq 10)) -and ([decimal]$s.PowerGenMultiple[$i] -ge (D '3')) -and ([decimal]$s.Services[$i] -ge (D '30000')) -and ([decimal]$row.PEMargin -ge (D '0.20')) -and ([decimal]$s.CapacityOperating[$i] -ge (D '0.90')) -and ([decimal]$s.Impairment[$i] -lt (D '1000'))
        $defaultPass=([decimal]$s.DefaultFlag[$i] -eq (D '1'))
        $tests += [pscustomobject]@{
            Period=$t; EndDate=$row.EndDate; DefaultPass=[int]$defaultPass
            Cancellation=[decimal]$s.Cancellation[$i]; PEDecline=$peDecline; PEMargin=[decimal]$row.PEMargin
            CapacityCancelled=[decimal]$s.CapacityCancelled[$i]; Impairment=[decimal]$s.Impairment[$i]
            PowerGenMultiple=[decimal]$s.PowerGenMultiple[$i]; TargetWithdrawn=[int]$s.TargetWithdrawn[$i]
            O3Count=$o3Count; O3Pass=[int]$o3Pass; CIRI=$ciRi; CIRIDecline=$ciRiDecline; Persistent=[int]$nextPersistent
            DealerInventoryReduction=[decimal]$s.DealerInventoryReduction[$i]; PastDues=[decimal]$s.PastDues[$i]; Writeoffs=[decimal]$s.Writeoffs[$i]; DemandRestructuring=[decimal]$s.DemandRestructuring[$i]; O4Pass=[int]$o4Pass
            Services=[decimal]$s.Services[$i]; CapacityOperating=[decimal]$s.CapacityOperating[$i]; O1Pass=[int]$o1Pass
        }
        if ($row.PE -gt $priorPePeak) { $priorPePeak=$row.PE }
        if ($ciRi -gt $priorCiRiPeak) { $priorCiRiPeak=$ciRi }
    }
    return ,$tests
}

$results=[ordered]@{}
foreach ($id in $scenarios.Keys) {
    $rows=Build-OperatingCase $id
    $distress=($id -eq 'O5')
    $pv=Get-PresentValue $rows $r ([decimal]$scenarios[$id].TerminalGrowth) $distress
    if (!$distress) {
        $zeroRows=Build-OperatingCase $id $true
        $zeroPv=Get-PresentValue $zeroRows $r ([decimal]$scenarios[$id].TerminalGrowth) $false
        $preFadeRows=Build-OperatingCase $id $false $true
        $preFadePv=Get-PresentValue $preFadeRows $r ([decimal]$scenarios[$id].TerminalGrowth) $false
        $lowPv=Get-PresentValue $rows ($r-(D '0.01')) ([decimal]$scenarios[$id].TerminalGrowth) $false
        $highPv=Get-PresentValue $rows ($r+(D '0.01')) ([decimal]$scenarios[$id].TerminalGrowth) $false
    } else {
        $zeroPv=$pv; $preFadePv=$pv; $lowPv=Get-PresentValue $rows ($r-(D '0.01')) (D '0') $true; $highPv=Get-PresentValue $rows ($r+(D '0.01')) (D '0') $true
    }
    $tests=Get-PartitionTests $id $rows
    $results[$id]=[pscustomobject]@{ Rows=$rows; PV=$pv; ZeroPV=$zeroPv; PreFadePV=$preFadePv; LowRatePV=$lowPv; HighRatePV=$highPv; Tests=$tests }

    "`n==== $id $($scenarios[$id].Name) ===="
    "Period | End | Revenue | Op profit | Interest | PBT | Tax | Net income | D&A | Capex | WC inv | Other reinv | Net borrow | Owner cash | OCF margin"
    $maxPeriod=if ($distress) {3} else {10}
    1..$maxPeriod | ForEach-Object {
        $x=$rows[$_-1]
        "$($x.Period) | $($x.EndDate) | $(F $x.Revenue 0) | $(F $x.OperatingProfit 0) | $(F $x.Interest 0) | $(F $x.Pretax 0) | $(F $x.Tax 0) | $(F $x.NetIncome 0) | $(F $x.DA 0) | $(F $x.Capex 0) | $(F $x.WCInvestment 0) | $(F $x.OtherReinvestment 0) | $(F $x.NetBorrowing 0) | $(F $x.OwnerCash 0) | $(P ($x.OwnerCash/$x.Revenue) 2)"
    }
    "Segment schedule: Period | CI sales/margin | RI sales/margin | P&E sales/margin | FP revenue/margin"
    1..$maxPeriod | ForEach-Object {
        $x=$rows[$_-1]
        "$($x.Period) | $(F $x.CI 0)/$(P $x.CIMargin 1) | $(F $x.RI 0)/$(P $x.RIMargin 1) | $(F $x.PE 0)/$(P $x.PEMargin 1) | $(F $x.FP 0)/$(P $x.FPMargin 1)"
    }
    "Operating balance sheet: Period | NWC | Industrial net PPE | Net finance book | Other net operating assets | Invested capital | Industrial debt | roll check"
    1..$maxPeriod | ForEach-Object {
        $x=$rows[$_-1]
        "$($x.Period) | $(F $x.NWC 0) | $(F $x.IndustrialNetPPE 0) | $(F $x.NetFinanceBook 0) | $(F $x.OtherNetOperatingAssets 0) | $(F $x.InvestedCapital 0) | $(F $x.ClosingDebt 0) | $(F $x.RollCheck 6)"
    }
    if (!$distress) {
        $t10=$rows[9]; $t11=$rows[10]
        $equityReinvestment=($t11.NetInvestment-$t11.NetBorrowing)/$t11.NetIncome
        $equityImpliedReturn=[decimal]$scenarios[$id].TerminalGrowth/$equityReinvestment
        $nopat10=$t10.OperatingProfit*((D '1')-(D '0.23'))
        $nopat11=$t11.OperatingProfit*((D '1')-(D '0.23'))
        $operatingReinvestment=$t11.NetInvestment/$nopat11
        $operatingImpliedReturn=[decimal]$scenarios[$id].TerminalGrowth/$operatingReinvestment
        $balanceSheetIncrementalReturn=($nopat11-$nopat10)/($t11.InvestedCapital-$t10.InvestedCapital)
        "Terminal: P10 revenue=$(F $t10.Revenue 0), margin=$(P ($t10.OperatingProfit/$t10.Revenue) 2), D&A=$(F $t10.DA 0), capex=$(F $t10.Capex 0), WC=$(F $t10.WCInvestment 0), other reinvestment=$(F $t10.OtherReinvestment 0), net investment=$(F $t10.NetInvestment 0)"
        "Terminal P11 cash=$(F $pv.TerminalCash 0), g=$(P ([decimal]$scenarios[$id].TerminalGrowth) 2), equity reinvestment rate=$(P $equityReinvestment 2), equity g/reinvestment=$(P $equityImpliedReturn 2), operating reinvestment rate=$(P $operatingReinvestment 2), operating g/reinvestment=$(P $operatingImpliedReturn 2), incremental NOPAT/delta IC=$(P $balanceSheetIncrementalReturn 2)"
    }
    "Valuation: explicit PV=$(F $pv.PVExplicit 0), terminal PV=$(F $pv.PVTerminal 0), excess assets=$(F $excessAssets 0), unfloored equity=$(F ([decimal]$pv.EquityUnfloored) 0), per share=$(F ([decimal]$pv.PerShare) 2)"
    "Sensitivities per share: r-100bp=$(F ([decimal]$lowPv.PerShare) 2), r+100bp=$(F ([decimal]$highPv.PerShare) 2), net borrowing zero=$(F ([decimal]$zeroPv.PerShare) 2), P5 ratios held=$(F ([decimal]$preFadePv.PerShare) 2)"
    "Partition: P | Default | cancel% | PE decline peak | PE margin | cap cancel% | impairment | PG multiple/withdraw | O3 count/pass | CI+RI decline/persist | dealer cut | dues | writeoffs | restructure | O4 pass | services | capacity op | O1 pass"
    foreach ($x in $tests) {
        "$($x.Period) | $($x.DefaultPass) | $(P $x.Cancellation 0) | $(P $x.PEDecline 1) | $(P $x.PEMargin 1) | $(P $x.CapacityCancelled 0) | $(F $x.Impairment 0) | $(F $x.PowerGenMultiple 2)/$($x.TargetWithdrawn) | $($x.O3Count)/$($x.O3Pass) | $(P $x.CIRIDecline 1)/$($x.Persistent) | $(F $x.DealerInventoryReduction 0) | $(P $x.PastDues 2) | $(P $x.Writeoffs 2) | $(F $x.DemandRestructuring 0) | $($x.O4Pass) | $(F $x.Services 0) | $(P $x.CapacityOperating 0) | $($x.O1Pass)"
    }
}

$weighted=D '0'
foreach ($id in $scenarios.Keys) { $weighted += [decimal]$scenarios[$id].Probability * [decimal]$results[$id].PV.PerShare }
"`nOutcome values"
"ID | Name | Probability | Per-share value | Probability-weighted contribution"
foreach ($id in $scenarios.Keys) {
    $value=[decimal]$results[$id].PV.PerShare; $prob=[decimal]$scenarios[$id].Probability
    "$id | $($scenarios[$id].Name) | $(P $prob 0) | $(F $value 2) | $(F ($prob*$value) 2)"
}
"Weighted scenario value per share = $(F $weighted 2)"
"Probability sum = $(F $probabilitySum 9)"
