$ErrorActionPreference = 'Stop'

# Applied Materials (AMAT) model-stage calculations.
# All monetary inputs and outputs are USD millions except per-share values.
# All calculations use [decimal] arithmetic. Arrays are percentages expressed
# as decimals (for example, 0.35 means 35%).

function Ds([string]$Csv) {
    $culture = [System.Globalization.CultureInfo]::InvariantCulture
    return @($Csv.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), $culture) })
}

function F0([decimal]$Value) { return $Value.ToString('0') }
function F1([decimal]$Value) { return $Value.ToString('0.0') }
function F2([decimal]$Value) { return $Value.ToString('0.00') }
function P1([decimal]$Value) { return ([decimal]100 * $Value).ToString('0.0') + '%' }
function P2([decimal]$Value) { return ([decimal]100 * $Value).ToString('0.00') + '%' }

# Required known-value check.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic check failed' }
Write-Output "Decimal check: 10 / 4 = $known"

# Common valuation constants.
$treasury10 = [decimal]'0.0515'       # 2026-11-13 Daily Treasury Par Yield Curve
$impliedErp = [decimal]'0.0441'       # Damodaran, 2026-11-01 TTM adjusted payout
$r = $treasury10 + $impliedErp
$valuationDate = [datetime]'2026-11-14'
$shares = [decimal]798
$excessAssets = [decimal]11095       # 14,095 cash/investments less 3,000 operating cash
$openingDebt = [decimal]6532

# Operating balance sheet at 2026-10-25. Operating cash is the research-stage
# minimum. Net working capital and other net operating assets are reconstructed
# from the reported balance sheet, excluding debt and excess financial assets.
$openingOperatingCash = [decimal]3000
$openingNwc = ([decimal]8998 + [decimal]6889 + [decimal]1913) -
    ([decimal]6696 + [decimal]3585)
$openingPpe = [decimal]5854
$openingOtherNetOperatingAssets = ([decimal]3875 + [decimal]339 + [decimal]3437) -
    ([decimal]1080 + [decimal]1401)
$openingInvestedCapital = $openingOperatingCash + $openingNwc + $openingPpe +
    $openingOtherNetOperatingAssets
$L = $openingDebt / $openingInvestedCapital

# FY2026 segment baseline and Q1 FY2027 management guidance.
$baseSemi = [decimal]26142
$baseAgs = [decimal]6901
$baseOther = [decimal]1403
$q1GuideSemi = [decimal]8700
$q1GuideAgs = [decimal]2000
$q1GuideOther = [decimal]400

# Q1 FY2027 has 98 days (14 weeks). Twenty days elapsed between the FY2026
# balance-sheet date and valuation date. FY2027 is a 53-week year, so the period
# ending 2027-11-14 consists of 78/98 of Q1, all later FY2027 quarters, and 14/91
# of an estimated Q1 FY2028.
$q1Days = [decimal]98
$elapsedDays = [decimal]20
$remainingQ1Days = $q1Days - $elapsedDays
$fy28StubDays = [decimal]14
$normalQuarterDays = [decimal]91

# Interest rates charged to opening debt. The first-year 4.2% is the FY2026
# interest expense / year-end debt cross-check. Later rates reflect scheduled
# refinancing of the 2027, 2029, 2030 and 2031 notes toward a 6.0% new-issue
# judgment, within the 1.792%-5.879% effective-rate range disclosed on extant notes.
$interestRates = Ds '0.0420,0.0455,0.0470,0.0500,0.0520,0.0530,0.0535,0.0540,0.0545,0.0550'

# Each outcome provides segment growth drivers and consolidated statement/cash
# ratios. SBC is a memo ratio embedded in operating expense and is never added
# back. P2Semi/P2Ags/P2Other contain growth for periods 2 through 10.
$outcomes = @(
    [pscustomobject]@{
        ID='W1'; Name='Co-innovation leadership'; Probability=[decimal]'0.28'; G=[decimal]'0.035'
        FY27Semi=[decimal]'0.35'; FY27Ags=[decimal]'0.25'; FY27Other=[decimal]'0.00'
        FY28Semi=[decimal]'0.12'; FY28Ags=[decimal]'0.15'; FY28Other=[decimal]'0.05'
        P2Semi=(Ds '0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.040')
        P2Ags=(Ds '0.15,0.14,0.13,0.12,0.10,0.08,0.07,0.055,0.045')
        P2Other=(Ds '0.05,0.04,0.04,0.035,0.035,0.035,0.030,0.030,0.030')
        OpMargin=(Ds '0.365,0.380,0.390,0.395,0.400,0.400,0.395,0.390,0.385,0.380')
        Tax=(Ds '0.130,0.135,0.140,0.150,0.160,0.165,0.170,0.170,0.170,0.170')
        DA=(Ds '0.017,0.020,0.022,0.024,0.025,0.025,0.025,0.025,0.025,0.025')
        Capex=(Ds '0.080,0.080,0.070,0.060,0.050,0.045,0.042,0.040,0.038,0.037')
        WC=(Ds '0.015,0.015,0.014,0.013,0.012,0.011,0.010,0.009,0.008,0.008')
        OtherReinv=(Ds '0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003')
        SBC=(Ds '0.021,0.020,0.019,0.019,0.018,0.018,0.018,0.018,0.017,0.017')
    },
    [pscustomobject]@{
        ID='W2'; Name='Durable incumbency'; Probability=[decimal]'0.47'; G=[decimal]'0.030'
        FY27Semi=[decimal]'0.26'; FY27Ags=[decimal]'0.20'; FY27Other=[decimal]'0.00'
        FY28Semi=[decimal]'0.07'; FY28Ags=[decimal]'0.09'; FY28Other=[decimal]'0.03'
        P2Semi=(Ds '0.07,0.05,-0.02,0.08,0.05,0.04,0.038,0.035,0.032')
        P2Ags=(Ds '0.09,0.08,0.06,0.08,0.07,0.06,0.05,0.045,0.038')
        P2Other=(Ds '0.03,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02')
        OpMargin=(Ds '0.340,0.345,0.340,0.330,0.340,0.335,0.330,0.325,0.320,0.315')
        Tax=(Ds '0.130,0.135,0.140,0.150,0.160,0.165,0.170,0.170,0.170,0.170')
        DA=(Ds '0.017,0.019,0.021,0.022,0.022,0.022,0.022,0.022,0.022,0.022')
        Capex=(Ds '0.070,0.065,0.055,0.045,0.040,0.038,0.037,0.036,0.035,0.035')
        WC=(Ds '0.015,0.012,0.008,-0.002,0.010,0.008,0.008,0.007,0.006,0.006')
        OtherReinv=(Ds '0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003')
        SBC=(Ds '0.021,0.021,0.021,0.021,0.020,0.020,0.020,0.020,0.020,0.020')
    },
    [pscustomobject]@{
        ID='W3'; Name='China localization'; Probability=[decimal]'0.16'; G=[decimal]'0.030'
        FY27Semi=[decimal]'0.22'; FY27Ags=[decimal]'0.18'; FY27Other=[decimal]'0.00'
        FY28Semi=[decimal]'-0.01'; FY28Ags=[decimal]'0.05'; FY28Other=[decimal]'0.02'
        P2Semi=(Ds '-0.01,-0.04,-0.03,-0.01,0.01,0.02,0.03,0.03,0.03')
        P2Ags=(Ds '0.05,0.02,0.00,0.01,0.02,0.03,0.04,0.04,0.035')
        P2Other=(Ds '0.02,0.01,0.01,0.01,0.01,0.02,0.02,0.02,0.02')
        OpMargin=(Ds '0.310,0.240,0.235,0.240,0.250,0.260,0.270,0.275,0.275,0.270')
        Tax=(Ds '0.135,0.140,0.145,0.150,0.160,0.165,0.170,0.170,0.170,0.170')
        DA=(Ds '0.017,0.019,0.020,0.021,0.021,0.021,0.021,0.021,0.021,0.021')
        Capex=(Ds '0.060,0.050,0.045,0.040,0.038,0.036,0.035,0.034,0.034,0.034')
        WC=(Ds '0.000,0.000,-0.005,0.000,0.003,0.005,0.006,0.006,0.005,0.005')
        OtherReinv=(Ds '0.010,0.010,0.008,0.005,0.003,0.003,0.003,0.003,0.003,0.003')
        SBC=(Ds '0.022,0.023,0.023,0.023,0.022,0.022,0.022,0.022,0.022,0.022')
    },
    [pscustomobject]@{
        ID='W4'; Name='Global displacement'; Probability=[decimal]'0.07'; G=[decimal]'0.025'
        FY27Semi=[decimal]'0.26'; FY27Ags=[decimal]'0.16'; FY27Other=[decimal]'0.00'
        FY28Semi=[decimal]'-0.06'; FY28Ags=[decimal]'0.02'; FY28Other=[decimal]'0.00'
        P2Semi=(Ds '-0.06,-0.08,-0.05,-0.02,0.00,0.01,0.02,0.025,0.03')
        P2Ags=(Ds '0.02,-0.03,-0.03,-0.01,0.00,0.01,0.02,0.025,0.03')
        P2Other=(Ds '0.00,-0.02,-0.02,0.00,0.01,0.01,0.02,0.02,0.02')
        OpMargin=(Ds '0.330,0.250,0.220,0.210,0.210,0.215,0.220,0.220,0.225,0.225')
        Tax=(Ds '0.135,0.140,0.145,0.150,0.160,0.165,0.170,0.170,0.170,0.170')
        DA=(Ds '0.017,0.019,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020')
        Capex=(Ds '0.070,0.060,0.045,0.035,0.032,0.032,0.033,0.034,0.034,0.034')
        WC=(Ds '0.010,-0.020,-0.010,-0.005,0.000,0.002,0.003,0.004,0.004,0.004')
        OtherReinv=(Ds '0.005,0.010,0.010,0.008,0.005,0.004,0.003,0.003,0.003,0.003')
        SBC=(Ds '0.022,0.024,0.025,0.025,0.024,0.024,0.023,0.023,0.023,0.023')
    },
    [pscustomobject]@{
        ID='W5'; Name='Compliance exclusion'; Probability=[decimal]'0.02'; G=[decimal]'0.025'
        FY27Semi=[decimal]'0.15'; FY27Ags=[decimal]'0.12'; FY27Other=[decimal]'-0.05'
        FY28Semi=[decimal]'-0.22'; FY28Ags=[decimal]'-0.15'; FY28Other=[decimal]'-0.05'
        P2Semi=(Ds '-0.22,-0.05,0.02,0.05,0.05,0.04,0.04,0.035,0.03')
        P2Ags=(Ds '-0.15,-0.03,0.01,0.04,0.05,0.05,0.04,0.035,0.03')
        P2Other=(Ds '-0.05,-0.02,0.00,0.01,0.02,0.02,0.02,0.02,0.02')
        OpMargin=(Ds '0.240,0.150,0.120,0.140,0.160,0.170,0.175,0.180,0.180,0.180')
        Tax=(Ds '0.150,0.150,0.150,0.155,0.160,0.165,0.170,0.170,0.170,0.170')
        DA=(Ds '0.017,0.019,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020')
        Capex=(Ds '0.050,0.040,0.030,0.028,0.030,0.032,0.033,0.034,0.034,0.034')
        WC=(Ds '-0.010,-0.040,-0.020,-0.010,0.005,0.008,0.006,0.005,0.004,0.004')
        OtherReinv=(Ds '0.010,0.020,0.020,0.015,0.010,0.008,0.005,0.004,0.003,0.003')
        SBC=(Ds '0.024,0.030,0.032,0.030,0.028,0.027,0.026,0.025,0.024,0.024')
    }
)

function Build-Outcome($o) {
    $fy27Semi = $baseSemi * ([decimal]1 + $o.FY27Semi)
    $fy27Ags = $baseAgs * ([decimal]1 + $o.FY27Ags)
    $fy27Other = $baseOther * ([decimal]1 + $o.FY27Other)
    $fy28Semi = $fy27Semi * ([decimal]1 + $o.FY28Semi)
    $fy28Ags = $fy27Ags * ([decimal]1 + $o.FY28Ags)
    $fy28Other = $fy27Other * ([decimal]1 + $o.FY28Other)

    [decimal]$semi = $q1GuideSemi * $remainingQ1Days / $q1Days +
        ($fy27Semi - $q1GuideSemi) + ($fy28Semi / [decimal]4) * $fy28StubDays / $normalQuarterDays
    [decimal]$ags = $q1GuideAgs * $remainingQ1Days / $q1Days +
        ($fy27Ags - $q1GuideAgs) + ($fy28Ags / [decimal]4) * $fy28StubDays / $normalQuarterDays
    [decimal]$other = $q1GuideOther * $remainingQ1Days / $q1Days +
        ($fy27Other - $q1GuideOther) + ($fy28Other / [decimal]4) * $fy28StubDays / $normalQuarterDays

    [decimal]$debt = $openingDebt
    [decimal]$debtZeroBorrow = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$ppe = $openingPpe
    [decimal]$otherNetAssets = $openingOtherNetOperatingAssets
    [decimal]$discountAccumulator = [decimal]1
    [decimal]$pv = 0
    [decimal]$pvZeroBorrow = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $j = $i - 1
            $semi = $semi * ([decimal]1 + $o.P2Semi[$j])
            $ags = $ags * ([decimal]1 + $o.P2Ags[$j])
            $other = $other * ([decimal]1 + $o.P2Other[$j])
        }
        $revenue = $semi + $ags + $other
        $ebit = $revenue * $o.OpMargin[$i]
        $interest = $debt * $interestRates[$i]
        $pretax = $ebit - $interest
        $taxExpense = if ($pretax -gt 0) { $pretax * $o.Tax[$i] } else { [decimal]0 }
        $netIncome = $pretax - $taxExpense
        $da = $revenue * $o.DA[$i]
        $capex = $revenue * $o.Capex[$i]
        $wcInvestment = $revenue * $o.WC[$i]
        $otherReinvestment = $revenue * $o.OtherReinv[$i]
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        # Zero-net-borrowing variant: existing debt remains outstanding, interest
        # is charged on its fixed opening amount, and the borrowing flow is zero.
        $interestZeroBorrow = $debtZeroBorrow * $interestRates[$i]
        $pretaxZeroBorrow = $ebit - $interestZeroBorrow
        $taxZeroBorrow = if ($pretaxZeroBorrow -gt 0) { $pretaxZeroBorrow * $o.Tax[$i] } else { [decimal]0 }
        $netIncomeZeroBorrow = $pretaxZeroBorrow - $taxZeroBorrow
        $ownerCashZeroBorrow = $netIncomeZeroBorrow + $da - $capex - $wcInvestment - $otherReinvestment

        $nwc += $wcInvestment
        $ppe += ($capex - $da)
        $otherNetAssets += $otherReinvestment
        $investedCapital = $openingOperatingCash + $nwc + $ppe + $otherNetAssets
        $debt += $netBorrowing
        $operatingEquity = $investedCapital - $debt

        $discountAccumulator = $discountAccumulator * ([decimal]1 + $r)
        $discountFactor = [decimal]1 / $discountAccumulator
        $presentValue = $ownerCash * $discountFactor
        $presentValueZeroBorrow = $ownerCashZeroBorrow * $discountFactor
        $pv += $presentValue
        $pvZeroBorrow += $presentValueZeroBorrow

        $previousRevenue = if ($i -eq 0) { $baseSemi + $baseAgs + $baseOther } else { $rows[$i-1].Revenue }
        $growth = $revenue / $previousRevenue - [decimal]1
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Semi=$semi; Ags=$ags; Other=$other; Revenue=$revenue; Growth=$growth
            OpMargin=$o.OpMargin[$i]; EBIT=$ebit; Interest=$interest; TaxRate=$o.Tax[$i]
            NetIncome=$netIncome; SBC=$revenue*$o.SBC[$i]; DA=$da; Capex=$capex
            WC=$wcInvestment; OtherReinv=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashZeroBorrow=$ownerCashZeroBorrow
            OperatingCash=$openingOperatingCash; NWCBalance=$nwc; PPE=$ppe
            OtherNetAssets=$otherNetAssets; InvestedCapital=$investedCapital; Debt=$debt
            OperatingEquity=$operatingEquity; DiscountFactor=$discountFactor; PV=$presentValue
        }
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $o.G)
    $terminalEbit = $terminalRevenue * $o.OpMargin[9]
    $terminalInterest = $last.Debt * $interestRates[9]
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $o.Tax[9] } else { [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDA = $terminalRevenue * $o.DA[9]
    $terminalCapex = $terminalRevenue * $o.Capex[9]
    $terminalWC = $terminalRevenue * $o.WC[9]
    $terminalOther = $terminalRevenue * $o.OtherReinv[9]
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex -
        $terminalWC - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $o.G)
    $pvTerminal = $terminalValue * $last.DiscountFactor
    $equityValue = $pv + $pvTerminal + $excessAssets
    $perShare = $equityValue / $shares

    $terminalInterestZeroBorrow = $openingDebt * $interestRates[9]
    $terminalPretaxZeroBorrow = $terminalEbit - $terminalInterestZeroBorrow
    $terminalTaxZeroBorrow = if ($terminalPretaxZeroBorrow -gt 0) {
        $terminalPretaxZeroBorrow * $o.Tax[9]
    } else { [decimal]0 }
    $terminalNiZeroBorrow = $terminalPretaxZeroBorrow - $terminalTaxZeroBorrow
    $terminalOwnerCashZeroBorrow = $terminalNiZeroBorrow + $terminalDA -
        $terminalCapex - $terminalWC - $terminalOther
    $terminalValueZeroBorrow = $terminalOwnerCashZeroBorrow / ($r - $o.G)
    $equityValueZeroBorrow = $pvZeroBorrow +
        $terminalValueZeroBorrow * $last.DiscountFactor + $excessAssets
    $perShareZeroBorrow = $equityValueZeroBorrow / $shares

    $rateValues = @{}
    foreach ($rate in @(($r - [decimal]'0.01'), $r, ($r + [decimal]'0.01'))) {
        [decimal]$dfAccum = 1
        [decimal]$pvAtRate = 0
        foreach ($row in $rows) {
            $dfAccum = $dfAccum * ([decimal]1 + $rate)
            $pvAtRate += $row.OwnerCash / $dfAccum
        }
        $tvAtRate = $terminalOwnerCash / ($rate - $o.G)
        $totalAtRate = $pvAtRate + $tvAtRate / $dfAccum + $excessAssets
        $rateValues[$rate.ToString()] = $totalAtRate / $shares
    }

    # Mechanical no-fade sensitivity: from period 6 onward, hold period 5 total
    # growth and operating/cash ratios instead of using the faded path.
    $preFadeGrowth = $rows[4].Revenue / $rows[3].Revenue - [decimal]1
    [decimal]$preFadePv = 0
    for ($i=0; $i -lt 5; $i++) { $preFadePv += $rows[$i].PV }
    [decimal]$preFadeRevenue = $rows[4].Revenue
    [decimal]$preFadeDebt = $rows[4].Debt
    for ($i=5; $i -lt 10; $i++) {
        $preFadeRevenue = $preFadeRevenue * ([decimal]1 + $preFadeGrowth)
        $preFadeEbit = $preFadeRevenue * $o.OpMargin[4]
        $preFadeInterest = $preFadeDebt * $interestRates[$i]
        $preFadePretax = $preFadeEbit - $preFadeInterest
        $preFadeTax = if ($preFadePretax -gt 0) { $preFadePretax * $o.Tax[4] } else { [decimal]0 }
        $preFadeNi = $preFadePretax - $preFadeTax
        $preFadeDA = $preFadeRevenue * $o.DA[4]
        $preFadeCapex = $preFadeRevenue * $o.Capex[4]
        $preFadeWC = $preFadeRevenue * $o.WC[4]
        $preFadeOther = $preFadeRevenue * $o.OtherReinv[4]
        $preFadeNetInvestment = $preFadeCapex-$preFadeDA+$preFadeWC+$preFadeOther
        $preFadeNetBorrowing = $L*$preFadeNetInvestment
        $preFadeOwnerCash = $preFadeNi+$preFadeDA-$preFadeCapex-$preFadeWC-
            $preFadeOther+$preFadeNetBorrowing
        $preFadeDebt += $preFadeNetBorrowing
        $preFadePv += $preFadeOwnerCash * $rows[$i].DiscountFactor
    }
    $preFadeRevenue = $preFadeRevenue * ([decimal]1 + $preFadeGrowth)
    $preFadeEbit = $preFadeRevenue * $o.OpMargin[4]
    $preFadeInterest = $preFadeDebt * $interestRates[9]
    $preFadePretax = $preFadeEbit - $preFadeInterest
    $preFadeTax = if ($preFadePretax -gt 0) { $preFadePretax * $o.Tax[4] } else { [decimal]0 }
    $preFadeNi = $preFadePretax - $preFadeTax
    $preFadeDA = $preFadeRevenue * $o.DA[4]
    $preFadeCapex = $preFadeRevenue * $o.Capex[4]
    $preFadeWC = $preFadeRevenue * $o.WC[4]
    $preFadeOther = $preFadeRevenue * $o.OtherReinv[4]
    $preFadeNetInvestment = $preFadeCapex-$preFadeDA+$preFadeWC+$preFadeOther
    $preFadeNetBorrowing = $L*$preFadeNetInvestment
    $preFadeOwnerCash = $preFadeNi+$preFadeDA-$preFadeCapex-$preFadeWC-
        $preFadeOther+$preFadeNetBorrowing
    $preFadeTV = $preFadeOwnerCash / ($r - $preFadeGrowth)
    $preFadePerShare = ($preFadePv + $preFadeTV*$last.DiscountFactor + $excessAssets) / $shares

    $terminalNopat = $terminalEbit * ([decimal]1 - $o.Tax[9])
    $period10Nopat = $last.EBIT * ([decimal]1 - $o.Tax[9])
    $reinvestmentRate = $terminalNetInvestment / $terminalNopat
    $impliedRonic = $o.G / $reinvestmentRate
    $incrementalCapitalReturn = ($terminalNopat - $period10Nopat) / $terminalNetInvestment
    $terminalClosingIC = $last.InvestedCapital + $terminalNetInvestment
    $balanceSheetRoic = $terminalNopat / (($last.InvestedCapital + $terminalClosingIC)/[decimal]2)

    return [pscustomobject]@{
        Config=$o; Rows=$rows; PVExplicit=$pv; TerminalRevenue=$terminalRevenue
        TerminalEbit=$terminalEbit; TerminalNetIncome=$terminalNetIncome
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC
        TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue
        PerShare=$perShare; PerShareZeroBorrow=$perShareZeroBorrow
        RateMinus=$rateValues[(($r - [decimal]'0.01').ToString())]
        RateBase=$rateValues[$r.ToString()]
        RatePlus=$rateValues[(($r + [decimal]'0.01').ToString())]
        PreFadeGrowth=$preFadeGrowth; PreFadePerShare=$preFadePerShare
        ReinvestmentRate=$reinvestmentRate; ImpliedRonic=$impliedRonic
        IncrementalCapitalReturn=$incrementalCapitalReturn; BalanceSheetRoic=$balanceSheetRoic
        TerminalClosingIC=$terminalClosingIC
        FY27Revenue=($fy27Semi+$fy27Ags+$fy27Other)
    }
}

$models = @($outcomes | ForEach-Object { Build-Outcome $_ })

Write-Output "`nConstants:"
Write-Output ("r={0} + {1} = {2}; invested capital={3}; L={4}/{3}={5}; excess assets={6}; shares={7}" -f
    (P2 $treasury10),(P2 $impliedErp),(P2 $r),(F0 $openingInvestedCapital),(F0 $openingDebt),(P2 $L),(F0 $excessAssets),(F0 $shares))
Write-Output ("Opening operating balance sheet: cash={0}; NWC={1}; PP&E={2}; other net operating assets={3}; invested capital={4}" -f
    (F0 $openingOperatingCash),(F0 $openingNwc),(F0 $openingPpe),(F0 $openingOtherNetOperatingAssets),(F0 $openingInvestedCapital))

$q4RevenueRunRate = [decimal]10409 * [decimal]4
$q4NormalizedOpMargin = ([decimal]3658 - [decimal]4) / [decimal]10409
$q4CapexRunRate = [decimal]684 * [decimal]4
$q4DaRunRate = [decimal]158 * [decimal]4
$q4NormalizedTaxRate = [decimal]409 / [decimal]3730
$q1RevenueSimpleAnnualized = [decimal]11100 * [decimal]4
$q1GuidedOpMargin = ([decimal]11100*[decimal]'0.508' - [decimal]1700) / [decimal]11100
Write-Output ("Period-1 benchmarks: Q1 revenue simple annualized={0}; derived guided operating margin={1}; guided tax=13.00%; Q4 revenue annualized={2}; Q4 normalized operating margin={3}; Q4 capex annualized={4}; Q4 D&A annualized={5}; Q4 normalized tax={6}" -f
    (F0 $q1RevenueSimpleAnnualized),(P2 $q1GuidedOpMargin),(F0 $q4RevenueRunRate),(P2 $q4NormalizedOpMargin),
    (F0 $q4CapexRunRate),(F0 $q4DaRunRate),(P2 $q4NormalizedTaxRate))

foreach ($m in $models) {
    Write-Output ("`n## {0} {1}" -f $m.Config.ID,$m.Config.Name)
    Write-Output '|P|End|Semi|AGS|Other|Revenue|Growth|Op mgn|EBIT|Interest|Tax|Net income|SBC memo|D&A|Capex|WC inv.|Other reinv.|Net borrow|Owner cash|'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $m.Rows) {
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|" -f
            $x.Period,$x.EndDate,(F0 $x.Semi),(F0 $x.Ags),(F0 $x.Other),(F0 $x.Revenue),(P1 $x.Growth),(P1 $x.OpMargin),
            (F0 $x.EBIT),(F0 $x.Interest),(P1 $x.TaxRate),(F0 $x.NetIncome),(F0 $x.SBC),(F0 $x.DA),(F0 $x.Capex),
            (F0 $x.WC),(F0 $x.OtherReinv),(F0 $x.NetBorrowing),(F0 $x.OwnerCash))
    }
    Write-Output '|P|Operating cash|NWC|PP&E|Other net op assets|Invested capital|Debt|Operating equity|Discount factor|PV owner cash|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $m.Rows) {
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|" -f
            $x.Period,(F0 $x.OperatingCash),(F0 $x.NWCBalance),(F0 $x.PPE),(F0 $x.OtherNetAssets),
            (F0 $x.InvestedCapital),(F0 $x.Debt),(F0 $x.OperatingEquity),(F2 $x.DiscountFactor),(F0 $x.PV))
    }
    Write-Output ("Terminal: g={0}; revenue={1}; op margin={2}; EBIT={3}; net income={4}; D&A={5}; capex={6}; WC={7}; other={8}; net investment={9}; net borrowing={10}; owner cash={11}; TV={12}; PV(TV)={13}" -f
        (P2 $m.Config.G),(F0 $m.TerminalRevenue),(P1 $m.Config.OpMargin[9]),(F0 $m.TerminalEbit),(F0 $m.TerminalNetIncome),
        (F0 $m.TerminalDA),(F0 $m.TerminalCapex),(F0 $m.TerminalWC),(F0 $m.TerminalOther),(F0 $m.TerminalNetInvestment),
        (F0 $m.TerminalNetBorrowing),(F0 $m.TerminalOwnerCash),(F0 $m.TerminalValue),(F0 $m.PVTerminal))
    Write-Output ("Value: explicit PV={0}; operating equity PV incl TV={1}; plus excess assets={2}; total equity={3}; per share={4}; zero-net-borrowing per share={5}" -f
        (F0 $m.PVExplicit),(F0 ($m.PVExplicit+$m.PVTerminal)),(F0 $excessAssets),(F0 $m.EquityValue),(F2 $m.PerShare),(F2 $m.PerShareZeroBorrow))
    Write-Output ("Sensitivity: r-100bp={0}; base={1}; r+100bp={2}; period-5 ratios/growth held={3} (period-5 growth={4})" -f
        (F2 $m.RateMinus),(F2 $m.RateBase),(F2 $m.RatePlus),(F2 $m.PreFadePerShare),(P2 $m.PreFadeGrowth))
    Write-Output ("Terminal returns: reinvestment rate={0}; g/reinvestment={1}; incremental NOPAT/delta IC={2}; NOPAT/average IC={3}" -f
        (P2 $m.ReinvestmentRate),(P2 $m.ImpliedRonic),(P2 $m.IncrementalCapitalReturn),(P2 $m.BalanceSheetRoic))
}

[decimal]$weighted = 0
[decimal]$weightedZero = 0
[decimal]$weightedMinus = 0
[decimal]$weightedPlus = 0
[decimal]$probabilityTotal = 0
Write-Output "`nOutcome values:"
foreach ($m in $models) {
    $probabilityTotal += $m.Config.Probability
    $weighted += $m.Config.Probability * $m.PerShare
    $weightedZero += $m.Config.Probability * $m.PerShareZeroBorrow
    $weightedMinus += $m.Config.Probability * $m.RateMinus
    $weightedPlus += $m.Config.Probability * $m.RatePlus
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $m.Config.ID,$m.Config.Name,(P1 $m.Config.Probability),(F2 $m.PerShare),(F2 $m.PerShareZeroBorrow))
}
if ([math]::Abs([double]($probabilityTotal-[decimal]1)) -gt 0.000000001) {
    throw 'Probabilities do not sum to one within 1e-9'
}
Write-Output ("Weighted per share={0}; weighted zero-net-borrowing={1}; weighted r-100bp={2}; weighted r+100bp={3}; probability={4}" -f
    (F2 $weighted),(F2 $weightedZero),(F2 $weightedMinus),(F2 $weightedPlus),(F2 $probabilityTotal))
