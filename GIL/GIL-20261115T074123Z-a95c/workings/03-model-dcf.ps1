$ErrorActionPreference = 'Stop'

# Gildan Activewear Inc. outcome DCF, valuation date 2026-11-15.
# All monetary inputs and outputs are USD millions except per-share values.
# Decimal arithmetic is used throughout; discount factors are built iteratively.

function Dec([string]$Value) { return [decimal]$Value }
function DecArray([string]$Values) {
    return @($Values.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}
function Pct([decimal]$Value) { return ('{0:N2}%' -f ($Value * [decimal]100)) }
function Num([decimal]$Value) { return ('{0:N3}' -f $Value) }

# Decimal self-test required by the analytical policy.
$selfTest = (Dec '1.25') + (Dec '2.75')
if ($selfTest -ne (Dec '4.00')) { throw "Decimal self-test failed" }

# Constants.
$treasury10 = Dec '0.0515'       # 2026-11-13 Daily Treasury par yield
$impliedErp = Dec '0.0441'       # 2026-11-01 Damodaran TTM adjusted-payout ERP
$r = $treasury10 + $impliedErp
$g = Dec '0.0200'
$shares = Dec '186.837581'
$excessAssets = Dec '49.908'
$minimumCash = Dec '200.000'

# September 27, 2026 continuing-operation balance sheet, adjusted only for the
# October 30 $500m term-loan repayment funded by the HAA sale.
$openingOperatingNwc = (Dec '1004.899') + (Dec '3.094') + (Dec '2068.292') + (Dec '215.628') - (Dec '1156.257')
$openingLongAssetsGross = (Dec '1308.420') + (Dec '222.187') + (Dec '2983.727') + (Dec '857.264') + (Dec '35.462') + (Dec '88.676')
$openingOperatingNonCurrentLiabilities = (Dec '309.027') + (Dec '367.213') + (Dec '27.415') + (Dec '103.621') + (Dec '37.069')
$openingNetLongAssets = $openingLongAssetsGross - $openingOperatingNonCurrentLiabilities
$openingInvestedCapital = $minimumCash + $openingOperatingNwc + $openingNetLongAssets
$openingDebt = Dec '3480.813'
$L = $openingDebt / $openingInvestedCapital

# Quarter/period-one timing. FY2026 midpoint less 9M actual gives Q4 midpoint.
$fy2026GuideMid = Dec '5450.000'
$nineMonth2026Revenue = Dec '4215.100'
$q4GuideMid = $fy2026GuideMid - $nineMonth2026Revenue
$q4Days = Dec '91'
$q4DaysAfterValuation = Dec '42'
$restOf2026GuidedRevenue = $q4GuideMid * $q4DaysAfterValuation / $q4Days
$fy2027DaysInPeriodOne = Dec '323'
$fy2027FirstThreeQuartersDays = Dec '273'
$fy2027PartialQ4Days = $fy2027DaysInPeriodOne - $fy2027FirstThreeQuartersDays

# Latest-quarter annualized benchmarks, excluding identified one-offs where a
# management-normalized measure is available. Management said normalized Q3
# adjusted gross margin was approximately 37%; adjusted SG&A was $238.4m.
$q3Revenue = Dec '1466.649'
$q3AnnualizedRevenue = $q3Revenue * (Dec '4')
$q3NormalizedGrossProfit = $q3Revenue * (Dec '0.370')
$q3AdjustedSga = Dec '238.400'
$q3NormalizedOperatingIncome = $q3NormalizedGrossProfit - $q3AdjustedSga
$q3NormalizedOperatingMargin = $q3NormalizedOperatingIncome / $q3Revenue
$q3Capex = (Dec '24.910') + (Dec '2.149')
$q3CapexRatio = $q3Capex / $q3Revenue
$q3Da = Dec '56.440'
$q3DaRatio = $q3Da / $q3Revenue
$q3AdjustedPretax = Dec '335.000'
$q3AdjustedTax = Dec '49.900'
$q3TaxRate = $q3AdjustedTax / $q3AdjustedPretax

$periodEnds = @(
    '2027-11-15','2028-11-15','2029-11-15','2030-11-15','2031-11-15',
    '2032-11-15','2033-11-15','2034-11-15','2035-11-15','2036-11-15'
)

function New-Scenario {
    param(
        [string]$Id,[string]$Name,[string]$Probability,
        [string]$P1Wholesale,[string]$P1Retail,
        [string]$WholesalePrice,[string]$WholesaleVolume,
        [string]$RetailPrice,[string]$RetailVolume,
        [string]$GrossMargin,[string]$OperatingMargin,
        [string]$DaRatio,[string]$CapexRatio,[string]$NwcRatio,
        [string]$OtherRatio,[string]$SbcRatio,[string]$TaxRate,[string]$InterestRate
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=(Dec $Probability)
        P1Wholesale=(Dec $P1Wholesale); P1Retail=(Dec $P1Retail)
        WholesalePrice=(DecArray $WholesalePrice); WholesaleVolume=(DecArray $WholesaleVolume)
        RetailPrice=(DecArray $RetailPrice); RetailVolume=(DecArray $RetailVolume)
        GrossMargin=(DecArray $GrossMargin); OperatingMargin=(DecArray $OperatingMargin)
        DaRatio=(DecArray $DaRatio); CapexRatio=(DecArray $CapexRatio); NwcRatio=(DecArray $NwcRatio)
        OtherRatio=(DecArray $OtherRatio); SbcRatio=(DecArray $SbcRatio)
        TaxRate=(DecArray $TaxRate); InterestRate=(DecArray $InterestRate)
    }
}

# Index 0 is period 1. Price and volume entries in index 0 are zero because
# period-one channel revenue is built explicitly from the guidance/run-rate reset.
$scenarios = @(
    (New-Scenario -Id 'O1' -Name 'Platform conversion' -Probability '0.22' -P1Wholesale '2720' -P1Retail '2880' `
        -WholesalePrice '0,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
        -WholesaleVolume '0,0.020,0.030,0.025,0.020,0.015,0.010,0.008,0.005,0.002' `
        -RetailPrice '0,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
        -RetailVolume '0,0.030,0.040,0.035,0.030,0.020,0.015,0.010,0.006,0.002' `
        -GrossMargin '0.350,0.360,0.370,0.375,0.375,0.373,0.371,0.370,0.370,0.370' `
        -OperatingMargin '0.200,0.210,0.220,0.225,0.225,0.223,0.220,0.218,0.215,0.215' `
        -DaRatio '0.041,0.041,0.040,0.039,0.038,0.038,0.037,0.037,0.037,0.037' `
        -CapexRatio '0.040,0.045,0.043,0.041,0.040,0.039,0.038,0.038,0.038,0.038' `
        -NwcRatio '0.370,0.355,0.345,0.335,0.330,0.325,0.320,0.320,0.320,0.320' `
        -OtherRatio '0.020,0.018,0.013,0.010,0.010,0.010,0.010,0.010,0.010,0.010' `
        -SbcRatio '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015' `
        -TaxRate '0.160,0.165,0.170,0.175,0.180,0.180,0.180,0.180,0.180,0.180' `
        -InterestRate '0.0515,0.0540,0.0560,0.0580,0.0600,0.0600,0.0600,0.0600,0.0600,0.0600'),

    (New-Scenario -Id 'O2' -Name 'Cost-led plateau' -Probability '0.39' -P1Wholesale '2610' -P1Retail '2790' `
        -WholesalePrice '0,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
        -WholesaleVolume '0,-0.020,-0.005,0,0,0,0,0,0,0' `
        -RetailPrice '0,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
        -RetailVolume '0,-0.010,0,0.005,0.005,0.002,0,0,0,0' `
        -GrossMargin '0.340,0.345,0.350,0.350,0.348,0.345,0.342,0.340,0.340,0.340' `
        -OperatingMargin '0.185,0.190,0.195,0.195,0.193,0.190,0.188,0.185,0.183,0.182' `
        -DaRatio '0.041,0.041,0.040,0.039,0.038,0.038,0.037,0.037,0.037,0.037' `
        -CapexRatio '0.035,0.040,0.040,0.038,0.038,0.038,0.037,0.037,0.037,0.037' `
        -NwcRatio '0.390,0.375,0.365,0.355,0.350,0.345,0.340,0.340,0.340,0.340' `
        -OtherRatio '0.020,0.018,0.013,0.010,0.010,0.010,0.010,0.010,0.010,0.010' `
        -SbcRatio '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015' `
        -TaxRate '0.160,0.165,0.170,0.175,0.180,0.180,0.180,0.180,0.180,0.180' `
        -InterestRate '0.0515,0.0550,0.0580,0.0600,0.0600,0.0600,0.0600,0.0600,0.0600,0.0600'),

    (New-Scenario -Id 'O3' -Name 'Channel contraction' -Probability '0.18' -P1Wholesale '2350' -P1Retail '2700' `
        -WholesalePrice '0,0.010,0.015,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
        -WholesaleVolume '0,-0.060,-0.045,-0.030,-0.010,0,0,0,0,0' `
        -RetailPrice '0,0.010,0.015,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
        -RetailVolume '0,-0.040,-0.035,-0.020,-0.010,-0.005,0,0,0,0' `
        -GrossMargin '0.310,0.300,0.295,0.300,0.305,0.310,0.312,0.313,0.313,0.313' `
        -OperatingMargin '0.150,0.140,0.135,0.140,0.145,0.150,0.152,0.153,0.153,0.153' `
        -DaRatio '0.041,0.041,0.041,0.040,0.040,0.039,0.039,0.038,0.038,0.038' `
        -CapexRatio '0.030,0.025,0.028,0.030,0.032,0.034,0.035,0.036,0.036,0.036' `
        -NwcRatio '0.410,0.420,0.420,0.410,0.400,0.390,0.380,0.370,0.360,0.360' `
        -OtherRatio '0.015,0.012,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010' `
        -SbcRatio '0.014,0.014,0.014,0.014,0.014,0.014,0.014,0.014,0.014,0.014' `
        -TaxRate '0.160,0.170,0.180,0.185,0.190,0.190,0.190,0.190,0.190,0.190' `
        -InterestRate '0.0550,0.0620,0.0680,0.0700,0.0700,0.0680,0.0650,0.0650,0.0650,0.0650'),

    (New-Scenario -Id 'O4' -Name 'Integration fracture' -Probability '0.11' -P1Wholesale '2400' -P1Retail '2500' `
        -WholesalePrice '0,0.005,0.010,0.015,0.020,0.020,0.020,0.020,0.020,0.020' `
        -WholesaleVolume '0,-0.085,-0.030,0.015,0.020,0.010,0.005,0,0,0' `
        -RetailPrice '0,0.005,0.010,0.015,0.020,0.020,0.020,0.020,0.020,0.020' `
        -RetailVolume '0,-0.105,-0.040,0.025,0.030,0.020,0.010,0.005,0,0' `
        -GrossMargin '0.280,0.250,0.260,0.280,0.300,0.310,0.312,0.315,0.315,0.315' `
        -OperatingMargin '0.100,0.080,0.090,0.110,0.125,0.140,0.145,0.150,0.150,0.150' `
        -DaRatio '0.042,0.043,0.043,0.042,0.041,0.040,0.039,0.038,0.038,0.038' `
        -CapexRatio '0.030,0.020,0.030,0.040,0.045,0.040,0.038,0.037,0.037,0.037' `
        -NwcRatio '0.450,0.470,0.460,0.440,0.420,0.400,0.390,0.380,0.370,0.370' `
        -OtherRatio '0.030,0.030,0.025,0.020,0.015,0.010,0.010,0.010,0.010,0.010' `
        -SbcRatio '0.013,0.013,0.013,0.013,0.013,0.013,0.013,0.013,0.013,0.013' `
        -TaxRate '0.160,0.170,0.180,0.185,0.190,0.190,0.190,0.190,0.190,0.190' `
        -InterestRate '0.0600,0.0700,0.0800,0.0850,0.0800,0.0750,0.0700,0.0680,0.0680,0.0680'),

    (New-Scenario -Id 'O5' -Name 'Control remediation' -Probability '0.07' -P1Wholesale '2150' -P1Retail '2500' `
        -WholesalePrice '0,0,0.005,0.010,0.015,0.020,0.020,0.020,0.020,0.020' `
        -WholesaleVolume '0,-0.150,-0.055,0.020,0.035,0.020,0.010,0,0,0' `
        -RetailPrice '0,0,0.005,0.010,0.015,0.020,0.020,0.020,0.020,0.020' `
        -RetailVolume '0,-0.080,-0.035,0.010,0.025,0.010,0.005,0,0,0' `
        -GrossMargin '0.250,0.200,0.230,0.260,0.280,0.300,0.305,0.310,0.310,0.310' `
        -OperatingMargin '0.050,-0.020,0.030,0.070,0.100,0.120,0.130,0.140,0.145,0.145' `
        -DaRatio '0.042,0.044,0.044,0.043,0.042,0.041,0.040,0.039,0.038,0.038' `
        -CapexRatio '0.025,0.015,0.020,0.030,0.035,0.038,0.038,0.037,0.037,0.037' `
        -NwcRatio '0.500,0.550,0.520,0.480,0.450,0.420,0.400,0.390,0.380,0.380' `
        -OtherRatio '0.030,0.050,0.040,0.030,0.020,0.015,0.010,0.010,0.010,0.010' `
        -SbcRatio '0.010,0.010,0.010,0.011,0.012,0.012,0.013,0.013,0.013,0.013' `
        -TaxRate '0.180,0.190,0.200,0.210,0.220,0.220,0.220,0.220,0.220,0.220' `
        -InterestRate '0.0650,0.0800,0.0900,0.0850,0.0800,0.0750,0.0700,0.0700,0.0700,0.0700')
)

function Get-RatioValue($Scenario, [string]$Property, [int]$Index, [bool]$HoldPreFade) {
    $sourceIndex = $Index
    # Period 5 (index 4) is the pre-fade anchor. Sensitivity holds all operating
    # ratios and price/volume changes at that level in periods 6-10.
    if ($HoldPreFade -and $Index -ge 5) { $sourceIndex = 4 }
    return $Scenario.$Property[$sourceIndex]
}

function Discount-Factor([decimal]$Rate, [int]$Period) {
    $factor = Dec '1'
    for ($i=1; $i -le $Period; $i++) { $factor = $factor * ((Dec '1') + $Rate) }
    return $factor
}

function Run-OperatingScenario($Scenario, [bool]$HoldPreFade=$false) {
    $rows = @()
    $wholesale = Dec '0'; $retail = Dec '0'
    $debt = $openingDebt; $debtZeroBorrow = $openingDebt
    $nwc = $openingOperatingNwc; $longAssets = $openingNetLongAssets
    $pv = Dec '0'; $pvZeroBorrow = Dec '0'
    $nopatPrior = $null

    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $wholesale = $Scenario.P1Wholesale
            $retail = $Scenario.P1Retail
            $wPrice = Dec '0'; $wVolume = Dec '0'; $rPrice = Dec '0'; $rVolume = Dec '0'
        } else {
            $wPrice = Get-RatioValue $Scenario 'WholesalePrice' $i $HoldPreFade
            $wVolume = Get-RatioValue $Scenario 'WholesaleVolume' $i $HoldPreFade
            $rPrice = Get-RatioValue $Scenario 'RetailPrice' $i $HoldPreFade
            $rVolume = Get-RatioValue $Scenario 'RetailVolume' $i $HoldPreFade
            $wholesale = $wholesale * ((Dec '1') + $wPrice) * ((Dec '1') + $wVolume)
            $retail = $retail * ((Dec '1') + $rPrice) * ((Dec '1') + $rVolume)
        }
        $revenue = $wholesale + $retail
        $grossMargin = Get-RatioValue $Scenario 'GrossMargin' $i $HoldPreFade
        $opMargin = Get-RatioValue $Scenario 'OperatingMargin' $i $HoldPreFade
        $daRatio = Get-RatioValue $Scenario 'DaRatio' $i $HoldPreFade
        $capexRatio = Get-RatioValue $Scenario 'CapexRatio' $i $HoldPreFade
        $nwcRatio = Get-RatioValue $Scenario 'NwcRatio' $i $HoldPreFade
        $otherRatio = Get-RatioValue $Scenario 'OtherRatio' $i $HoldPreFade
        $sbcRatio = Get-RatioValue $Scenario 'SbcRatio' $i $HoldPreFade
        $taxRate = Get-RatioValue $Scenario 'TaxRate' $i $HoldPreFade
        $interestRate = Get-RatioValue $Scenario 'InterestRate' $i $HoldPreFade

        $grossProfit = $revenue * $grossMargin
        $operatingIncome = $revenue * $opMargin
        $operatingCostsBelowGross = $grossProfit - $operatingIncome
        $interest = $debt * $interestRate
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { Dec '0' }
        $netIncome = $pretax - $tax
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $endingNwc = $revenue * $nwcRatio
        $wcInvestment = $endingNwc - $nwc
        $otherReinvestment = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $endingDebt = $debt + $netBorrowing
        $endingLongAssets = $longAssets + $capex - $da + $otherReinvestment
        $investedCapital = $minimumCash + $endingNwc + $endingLongAssets
        $sbc = $revenue * $sbcRatio
        $nopat = $operatingIncome * ((Dec '1') - $taxRate)

        # Mechanical comparison: no new borrowing, opening debt is refinanced but
        # its principal is held constant; owners fund all net investment.
        $interestZeroBorrow = $debtZeroBorrow * $interestRate
        $pretaxZeroBorrow = $operatingIncome - $interestZeroBorrow
        $taxZeroBorrow = if ($pretaxZeroBorrow -gt 0) { $pretaxZeroBorrow * $taxRate } else { Dec '0' }
        $netIncomeZeroBorrow = $pretaxZeroBorrow - $taxZeroBorrow
        $ownerCashZeroBorrow = $netIncomeZeroBorrow + $da - $capex - $wcInvestment - $otherReinvestment

        $discountFactor = Discount-Factor $r ($i+1)
        $pvOwnerCash = $ownerCash / $discountFactor
        $pvOwnerCashZeroBorrow = $ownerCashZeroBorrow / $discountFactor
        $pv += $pvOwnerCash
        $pvZeroBorrow += $pvOwnerCashZeroBorrow

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]
            WholesalePrice=$wPrice; WholesaleVolume=$wVolume; WholesaleRevenue=$wholesale
            RetailPrice=$rPrice; RetailVolume=$rVolume; RetailRevenue=$retail; Revenue=$revenue
            GrossMargin=$grossMargin; GrossProfit=$grossProfit
            OperatingCostsBelowGross=$operatingCostsBelowGross; OperatingMargin=$opMargin; OperatingIncome=$operatingIncome
            Sbc=$sbc; OpeningDebt=$debt; InterestRate=$interestRate; Interest=$interest
            Pretax=$pretax; TaxRate=$taxRate; Tax=$tax; NetIncome=$netIncome
            Da=$da; Capex=$capex; WorkingCapitalInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OperatingNwc=$endingNwc; NetLongAssets=$endingLongAssets
            InvestedCapital=$investedCapital; EndingDebt=$endingDebt
            DiscountFactor=$discountFactor; PvOwnerCash=$pvOwnerCash
            OwnerCashZeroBorrow=$ownerCashZeroBorrow; PvOwnerCashZeroBorrow=$pvOwnerCashZeroBorrow
            Nopat=$nopat
        }
        $debt = $endingDebt; $nwc = $endingNwc; $longAssets = $endingLongAssets; $nopatPrior = $nopat
    }

    # Terminal year (period 11), grown from period 10 at the 2% perpetual rate.
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ((Dec '1') + $g)
    $terminalWholesale = $last.WholesaleRevenue * ((Dec '1') + $g)
    $terminalRetail = $last.RetailRevenue * ((Dec '1') + $g)
    $terminalOpMargin = if ($HoldPreFade) { $Scenario.OperatingMargin[4] } else { $Scenario.OperatingMargin[9] }
    $terminalGrossMargin = if ($HoldPreFade) { $Scenario.GrossMargin[4] } else { $Scenario.GrossMargin[9] }
    $terminalDaRatio = if ($HoldPreFade) { $Scenario.DaRatio[4] } else { $Scenario.DaRatio[9] }
    $terminalCapexRatio = if ($HoldPreFade) { $Scenario.CapexRatio[4] } else { $Scenario.CapexRatio[9] }
    $terminalNwcRatio = if ($HoldPreFade) { $Scenario.NwcRatio[4] } else { $Scenario.NwcRatio[9] }
    $terminalOtherRatio = if ($HoldPreFade) { $Scenario.OtherRatio[4] } else { $Scenario.OtherRatio[9] }
    $terminalTaxRate = if ($HoldPreFade) { $Scenario.TaxRate[4] } else { $Scenario.TaxRate[9] }
    $terminalInterestRate = if ($HoldPreFade) { $Scenario.InterestRate[4] } else { $Scenario.InterestRate[9] }
    $terminalOperatingIncome = $terminalRevenue * $terminalOpMargin
    $terminalInterest = $last.EndingDebt * $terminalInterestRate
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $terminalTaxRate } else { Dec '0' }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDa = $terminalRevenue * $terminalDaRatio
    $terminalCapex = $terminalRevenue * $terminalCapexRatio
    $terminalNwc = $terminalRevenue * $terminalNwcRatio
    $terminalWcInvestment = $terminalNwc - $last.OperatingNwc
    $terminalOtherReinvestment = $terminalRevenue * $terminalOtherRatio
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOtherReinvestment
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $g)
    $terminalDiscountFactor = Discount-Factor $r 10
    $pvTerminal = $terminalValue / $terminalDiscountFactor

    $terminalInterestZeroBorrow = $openingDebt * $terminalInterestRate
    $terminalPretaxZeroBorrow = $terminalOperatingIncome - $terminalInterestZeroBorrow
    $terminalTaxZeroBorrow = if ($terminalPretaxZeroBorrow -gt 0) { $terminalPretaxZeroBorrow * $terminalTaxRate } else { Dec '0' }
    $terminalNetIncomeZeroBorrow = $terminalPretaxZeroBorrow - $terminalTaxZeroBorrow
    $terminalOwnerCashZeroBorrow = $terminalNetIncomeZeroBorrow + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment
    $terminalValueZeroBorrow = $terminalOwnerCashZeroBorrow / ($r - $g)
    $pvTerminalZeroBorrow = $terminalValueZeroBorrow / $terminalDiscountFactor

    $equityValue = $pv + $pvTerminal + $excessAssets
    $equityValueZeroBorrow = $pvZeroBorrow + $pvTerminalZeroBorrow + $excessAssets
    $unflooredPerShare = $equityValue / $shares
    $perShare = if ($unflooredPerShare -lt 0) { Dec '0' } else { $unflooredPerShare }
    $unflooredPerShareZeroBorrow = $equityValueZeroBorrow / $shares
    $perShareZeroBorrow = if ($unflooredPerShareZeroBorrow -lt 0) { Dec '0' } else { $unflooredPerShareZeroBorrow }

    $terminalNopat = $terminalOperatingIncome * ((Dec '1') - $terminalTaxRate)
    $reinvestmentRate = if ($terminalNopat -ne 0) { $terminalNetInvestment / $terminalNopat } else { $null }
    $impliedRonic = if ($reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { $null }
    $terminalLongAssets = $last.NetLongAssets + $terminalCapex - $terminalDa + $terminalOtherReinvestment
    $terminalInvestedCapital = $minimumCash + $terminalNwc + $terminalLongAssets
    $deltaNopat = $terminalNopat - $last.Nopat
    $deltaInvestedCapital = $terminalInvestedCapital - $last.InvestedCapital
    $balanceSheetRonic = if ($deltaInvestedCapital -ne 0) { $deltaNopat / $deltaInvestedCapital } else { $null }

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; HoldPreFade=$HoldPreFade
        PvExplicit=$pv; PvTerminal=$pvTerminal; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        EquityValueZeroBorrow=$equityValueZeroBorrow; UnflooredPerShareZeroBorrow=$unflooredPerShareZeroBorrow
        PerShareZeroBorrow=$perShareZeroBorrow
        Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; WholesaleRevenue=$terminalWholesale; RetailRevenue=$terminalRetail
            GrossMargin=$terminalGrossMargin; OperatingMargin=$terminalOpMargin
            OperatingIncome=$terminalOperatingIncome; TaxRate=$terminalTaxRate; NetIncome=$terminalNetIncome
            Da=$terminalDa; Capex=$terminalCapex; OperatingNwc=$terminalNwc
            WorkingCapitalInvestment=$terminalWcInvestment; OtherReinvestment=$terminalOtherReinvestment
            NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash
            TerminalValue=$terminalValue; PvTerminal=$pvTerminal; Nopat=$terminalNopat
            ReinvestmentRate=$reinvestmentRate; ImpliedRonic=$impliedRonic
            InvestedCapital=$terminalInvestedCapital; DeltaInvestedCapital=$deltaInvestedCapital
            BalanceSheetRonic=$balanceSheetRonic
        }
    }
}

function Value-At-Rate($Result, [decimal]$Rate) {
    $pv = Dec '0'
    foreach ($row in $Result.Rows) {
        $pv += $row.OwnerCash / (Discount-Factor $Rate $row.Period)
    }
    $tv = $Result.Terminal.OwnerCash / ($Rate - $g)
    $pv += $tv / (Discount-Factor $Rate 10)
    $pv += $excessAssets
    return $pv / $shares
}

$results = @()
foreach ($scenario in $scenarios) {
    $result = Run-OperatingScenario $scenario $false
    $preFade = Run-OperatingScenario $scenario $true
    $result | Add-Member -NotePropertyName PreFadePerShare -NotePropertyValue $preFade.PerShare
    $result | Add-Member -NotePropertyName RateMinus100PerShare -NotePropertyValue (Value-At-Rate $result ($r-(Dec '0.0100')))
    $result | Add-Member -NotePropertyName RatePlus100PerShare -NotePropertyValue (Value-At-Rate $result ($r+(Dec '0.0100')))
    $results += $result
}

# O6 creditor restructuring is valued on its mechanism: one pre-event year and
# zero common recovery. Lenders provide no incremental debt in this outcome.
$o6Revenue = Dec '4400'
$o6OperatingMargin = Dec '0.000'
$o6OperatingIncome = $o6Revenue * $o6OperatingMargin
$o6InterestRate = Dec '0.090'
$o6Interest = $openingDebt * $o6InterestRate
$o6Pretax = $o6OperatingIncome - $o6Interest
$o6Tax = Dec '0'
$o6NetIncome = $o6Pretax
$o6Da = $o6Revenue * (Dec '0.040')
$o6Capex = $o6Revenue * (Dec '0.015')
$o6WcInvestment = Dec '300'
$o6OtherReinvestment = Dec '200'
$o6NetBorrowing = Dec '0'
$o6OwnerCash = $o6NetIncome + $o6Da - $o6Capex - $o6WcInvestment - $o6OtherReinvestment + $o6NetBorrowing
$o6PvPreEvent = $o6OwnerCash / ((Dec '1') + $r)
$o6Recovery = Dec '0'
$o6EquityValue = $o6PvPreEvent + $o6Recovery
$o6UnflooredPerShare = $o6EquityValue / $shares
$o6PerShare = if ($o6UnflooredPerShare -lt 0) { Dec '0' } else { $o6UnflooredPerShare }
$o6 = [pscustomobject]@{
    Id='O6'; Name='Creditor restructuring'; Probability=(Dec '0.03')
    Revenue=$o6Revenue; OperatingMargin=$o6OperatingMargin; OperatingIncome=$o6OperatingIncome
    InterestRate=$o6InterestRate; Interest=$o6Interest; Pretax=$o6Pretax; Tax=$o6Tax; NetIncome=$o6NetIncome
    Da=$o6Da; Capex=$o6Capex; WorkingCapitalInvestment=$o6WcInvestment
    OtherReinvestment=$o6OtherReinvestment; NetBorrowing=$o6NetBorrowing
    OwnerCash=$o6OwnerCash; PvPreEvent=$o6PvPreEvent; Recovery=$o6Recovery
    EquityValue=$o6EquityValue; UnflooredPerShare=$o6UnflooredPerShare; PerShare=$o6PerShare
}

# Exact probability test and weighted scenario value.
$probabilitySum = Dec '0'
$weightedValue = Dec '0'
$weightedZeroBorrowValue = Dec '0'
foreach ($result in $results) {
    $probabilitySum += $result.Scenario.Probability
    $weightedValue += $result.Scenario.Probability * $result.PerShare
    $weightedZeroBorrowValue += $result.Scenario.Probability * $result.PerShareZeroBorrow
}
$probabilitySum += $o6.Probability
$weightedValue += $o6.Probability * $o6.PerShare
$weightedZeroBorrowValue += $o6.Probability * $o6.PerShare
if ($probabilitySum -ne (Dec '1')) { throw "Probabilities do not sum to one: $probabilitySum" }

Write-Output "SELF_TEST|$selfTest"
Write-Output "CONSTANTS|r=$r|treasury=$treasury10|erp=$impliedErp|g=$g|shares=$shares|excessAssets=$excessAssets|openingNWC=$openingOperatingNwc|openingNetLongAssets=$openingNetLongAssets|openingIC=$openingInvestedCapital|openingDebt=$openingDebt|L=$L"
Write-Output "PERIOD1_TIMING|q4GuideMid=$q4GuideMid|rest2026=$restOf2026GuidedRevenue"
Write-Output "Q3_BENCHMARKS|annualRevenue=$(Num $q3AnnualizedRevenue)|normalizedGrossProfit=$(Num $q3NormalizedGrossProfit)|adjustedSGA=$(Num $q3AdjustedSga)|normalizedOpIncome=$(Num $q3NormalizedOperatingIncome)|normalizedOpMargin=$(Pct $q3NormalizedOperatingMargin)|capex=$(Num $q3Capex)|capexRatio=$(Pct $q3CapexRatio)|DA=$(Num $q3Da)|daRatio=$(Pct $q3DaRatio)|taxRate=$(Pct $q3TaxRate)"

foreach ($result in $results) {
    $scenario = $result.Scenario
    $p1Total = $scenario.P1Wholesale + $scenario.P1Retail
    $fy2027RunRate = ($p1Total - $restOf2026GuidedRevenue) * (Dec '365') / $fy2027DaysInPeriodOne
    $fy2027Q1toQ3 = $fy2027RunRate * $fy2027FirstThreeQuartersDays / (Dec '365')
    $fy2027Q4Partial = $fy2027RunRate * $fy2027PartialQ4Days / (Dec '365')
    Write-Output "P1_COMPONENTS|$($scenario.Id)|rest2026=$(Num $restOf2026GuidedRevenue)|2027Q1toQ3=$(Num $fy2027Q1toQ3)|2027Q4partial=$(Num $fy2027Q4Partial)|total=$(Num $p1Total)|impliedFY2027=$(Num $fy2027RunRate)"
    Write-Output "VALUATION|$($scenario.Id)|prob=$(Pct $scenario.Probability)|explicit=$(Num $result.PvExplicit)|pvTerminal=$(Num $result.PvTerminal)|equity=$(Num $result.EquityValue)|perShare=$(Num $result.PerShare)|zeroBorrowPS=$(Num $result.PerShareZeroBorrow)|preFadePS=$(Num $result.PreFadePerShare)|rateMinus100=$(Num $result.RateMinus100PerShare)|ratePlus100=$(Num $result.RatePlus100PerShare)"
    Write-Output "TERMINAL|$($scenario.Id)|revenue=$(Num $result.Terminal.Revenue)|opMargin=$(Pct $result.Terminal.OperatingMargin)|tax=$(Pct $result.Terminal.TaxRate)|NI=$(Num $result.Terminal.NetIncome)|DA=$(Num $result.Terminal.Da)|capex=$(Num $result.Terminal.Capex)|WC=$(Num $result.Terminal.OperatingNwc)|WCinv=$(Num $result.Terminal.WorkingCapitalInvestment)|other=$(Num $result.Terminal.OtherReinvestment)|netInv=$(Num $result.Terminal.NetInvestment)|netBorrow=$(Num $result.Terminal.NetBorrowing)|OCF=$(Num $result.Terminal.OwnerCash)|reinvRate=$(Pct $result.Terminal.ReinvestmentRate)|ronic=$(Pct $result.Terminal.ImpliedRonic)|bsRonic=$(Pct $result.Terminal.BalanceSheetRonic)|IC=$(Num $result.Terminal.InvestedCapital)"
    Write-Output "SCHEDULE_BEGIN|$($scenario.Id)|$($scenario.Name)"
    Write-Output "P|End|WPrice|WVol|Wholesale|RPrice|RVol|Retail|Revenue|GrossM|GrossProfit|OpM|OpIncome|SBC|OpenDebt|IntRate|Interest|Pretax|TaxRate|Tax|NI|DA|Capex|WCInv|Other|NetInv|NetBorrow|OwnerCash|NWC|NetLong|IC|EndDebt|DF|PV"
    foreach ($row in $result.Rows) {
        Write-Output ($row.Period.ToString()+'|'+$row.EndDate+'|'+(Pct $row.WholesalePrice)+'|'+(Pct $row.WholesaleVolume)+'|'+(Num $row.WholesaleRevenue)+'|'+(Pct $row.RetailPrice)+'|'+(Pct $row.RetailVolume)+'|'+(Num $row.RetailRevenue)+'|'+(Num $row.Revenue)+'|'+(Pct $row.GrossMargin)+'|'+(Num $row.GrossProfit)+'|'+(Pct $row.OperatingMargin)+'|'+(Num $row.OperatingIncome)+'|'+(Num $row.Sbc)+'|'+(Num $row.OpeningDebt)+'|'+(Pct $row.InterestRate)+'|'+(Num $row.Interest)+'|'+(Num $row.Pretax)+'|'+(Pct $row.TaxRate)+'|'+(Num $row.Tax)+'|'+(Num $row.NetIncome)+'|'+(Num $row.Da)+'|'+(Num $row.Capex)+'|'+(Num $row.WorkingCapitalInvestment)+'|'+(Num $row.OtherReinvestment)+'|'+(Num $row.NetInvestment)+'|'+(Num $row.NetBorrowing)+'|'+(Num $row.OwnerCash)+'|'+(Num $row.OperatingNwc)+'|'+(Num $row.NetLongAssets)+'|'+(Num $row.InvestedCapital)+'|'+(Num $row.EndingDebt)+'|'+(Num $row.DiscountFactor)+'|'+(Num $row.PvOwnerCash))
    }
    Write-Output "SCHEDULE_END|$($scenario.Id)"
}

Write-Output "RESTRUCTURING|O6|revenue=$(Num $o6.Revenue)|opMargin=$(Pct $o6.OperatingMargin)|interestRate=$(Pct $o6.InterestRate)|interest=$(Num $o6.Interest)|NI=$(Num $o6.NetIncome)|DA=$(Num $o6.Da)|capex=$(Num $o6.Capex)|WCInv=$(Num $o6.WorkingCapitalInvestment)|other=$(Num $o6.OtherReinvestment)|netBorrow=$(Num $o6.NetBorrowing)|OCF=$(Num $o6.OwnerCash)|pvPreEvent=$(Num $o6.PvPreEvent)|recovery=$(Num $o6.Recovery)|equity=$(Num $o6.EquityValue)|unflooredPS=$(Num $o6.UnflooredPerShare)|reportedPS=$(Num $o6.PerShare)"
$o6Fy2027RunRate = ($o6Revenue - $restOf2026GuidedRevenue) * (Dec '365') / $fy2027DaysInPeriodOne
$o6Fy2027Q1toQ3 = $o6Fy2027RunRate * $fy2027FirstThreeQuartersDays / (Dec '365')
$o6Fy2027Q4Partial = $o6Fy2027RunRate * $fy2027PartialQ4Days / (Dec '365')
Write-Output "P1_COMPONENTS|O6|rest2026=$(Num $restOf2026GuidedRevenue)|2027Q1toQ3=$(Num $o6Fy2027Q1toQ3)|2027Q4partial=$(Num $o6Fy2027Q4Partial)|total=$(Num $o6Revenue)|impliedFY2027=$(Num $o6Fy2027RunRate)"
Write-Output "O6_SENSITIVITY|rateMinus100=$(Num (($o6OwnerCash / ((Dec '1') + $r - (Dec '0.0100'))) / $shares))|ratePlus100=$(Num (($o6OwnerCash / ((Dec '1') + $r + (Dec '0.0100'))) / $shares))"
Write-Output "TOTAL|probability=$probabilitySum|weightedPerShare=$(Num $weightedValue)|weightedZeroBorrowPerShare=$(Num $weightedZeroBorrowValue)"
