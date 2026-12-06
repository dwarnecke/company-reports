$ErrorActionPreference = 'Stop'

# Alphabet (GOOGL) model-stage DCF. All currency amounts are USD millions,
# shares are millions, and rates are decimals unless the output says otherwise.

# Decimal arithmetic self-test required by the analytical policy.
if (([decimal]1 / [decimal]4) -ne [decimal]'0.25') {
    throw 'Decimal arithmetic self-test failed.'
}

# Common valuation constants.
$ValuationDate = [datetime]'2026-11-09'
$Treasury10Y = [decimal]'0.0486'          # 2026-11-06 Treasury par yield
$ImpliedErp = [decimal]'0.0441'           # 2026-11-01 Damodaran adjusted-payout ERP
$Hurdle = $Treasury10Y + $ImpliedErp
$Shares = [decimal]'12460.458'
$ExcessAssets = [decimal]'295128'
$OpeningDebt = [decimal]'126118'

# September 30, 2026 operating balance sheet. Investment assets, deferred tax
# balances, and debt are excluded from operating invested capital. Current debt
# of $1,016m is removed from current liabilities to avoid counting it twice.
$OperatingCurrentAssets = [decimal]'72784' + [decimal]'13308' + [decimal]'23475'
$OperatingCurrentLiabilities = [decimal]'134501' - [decimal]'1016'
$OperatingNwc = $OperatingCurrentAssets - $OperatingCurrentLiabilities
$LongLivedOperatingAssets = [decimal]'372827' + [decimal]'20273' + [decimal]'58117' + [decimal]'8817' + [decimal]'31925'
$LongTermOperatingLiabilities = [decimal]'16815' + [decimal]'9293'
$OpeningInvestedCapital = $OperatingNwc + $LongLivedOperatingAssets - $LongTermOperatingLiabilities
$LeverageShare = $OpeningDebt / $OpeningInvestedCapital

# Latest-quarter annualized starting revenue by disclosed segment/component.
$SearchRunRate = [decimal]'63350' * [decimal]4
$OtherServicesRunRate = ([decimal]'96302' - [decimal]'63350') * [decimal]4
$CloudRunRate = [decimal]'30709' * [decimal]4
$OtherBetsRunRate = [decimal]'372' * [decimal]4
$ReportedRevenueRunRate = [decimal]'127577' * [decimal]4
$AdjustedOperatingMarginRunRate = ([decimal]'40576' + [decimal]'1000') / [decimal]'127577'
$CapexRunRate = [decimal]'51400' * [decimal]4
$DandARunRate = (([decimal]'21955' - [decimal]'13586') + [decimal]'375') * [decimal]4
$TaxRunRate = [decimal]'5887' / [decimal]'32355'

# P1 is exactly the 12 months from the valuation date. It is constructed as 52
# days of a Q4-2026 annualized rate and 313 days of a 2027 annualized rate.
$P1CurrentYearDays = [decimal]52
$P1NextYearDays = [decimal]313
$DaysInPeriod = [decimal]365

# Common rates. Reported interest expense excludes capitalized interest, which
# remains in capex. The path moves toward a sustainable refinancing cost.
$TaxRates = @([decimal]'.19',[decimal]'.19',[decimal]'.20',[decimal]'.20',[decimal]'.20',[decimal]'.21',[decimal]'.21',[decimal]'.21',[decimal]'.21',[decimal]'.21')
$InterestRates = @([decimal]'.040',[decimal]'.042',[decimal]'.044',[decimal]'.046',[decimal]'.048',[decimal]'.050',[decimal]'.050',[decimal]'.050',[decimal]'.050',[decimal]'.050')
$InflationRates = @([decimal]'.024',[decimal]'.022',[decimal]'.021',[decimal]'.020',[decimal]'.020',[decimal]'.020',[decimal]'.020',[decimal]'.020',[decimal]'.020',[decimal]'.020')
$PreferredDividends = @([decimal]'1203.125',[decimal]'1203.125',[decimal]'601.5625',[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

function DArray([string]$Csv) {
    return @($Csv.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function Get-ScenarioDefinitions {
    $definitions = [ordered]@{}

    $definitions.O1 = [ordered]@{
        ID='O1'; Name='AI Expansion'; Probability=[decimal]'.42'; TerminalGrowth=[decimal]'.035'; SeparationPeriod=0
        Q4Sequential=DArray '0.04,0.04,0.12,0.05'
        SearchGrowth=DArray '0.08,0.11,0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.035'
        OtherServicesGrowth=DArray '0.10,0.14,0.13,0.12,0.11,0.10,0.09,0.08,0.07,0.055'
        CloudGrowth=DArray '0.35,0.38,0.34,0.28,0.23,0.19,0.17,0.15,0.15,0.07'
        OtherBetsGrowth=DArray '0.20,0.25,0.20,0.15,0.12,0.10,0.08,0.06,0.05,0.04'
        ServicesMargin=DArray '0.410,0.415,0.420,0.425,0.430,0.433,0.435,0.432,0.430,0.428'
        CloudMargin=DArray '0.320,0.310,0.320,0.330,0.340,0.350,0.350,0.340,0.330,0.320'
        OtherBetsMargin=DArray '-4.00,-3.00,-2.20,-1.50,-1.00,-0.60,-0.30,-0.10,0.00,0.05'
        CorporateCostRatio=DArray '0.060,0.057,0.053,0.048,0.043,0.038,0.033,0.030,0.028,0.026'
        CapexRatio=DArray '0.350,0.330,0.310,0.290,0.270,0.250,0.230,0.210,0.195,0.180'
        DandARatio=DArray '0.070,0.085,0.105,0.125,0.140,0.150,0.155,0.155,0.150,0.145'
        WorkingCapitalRatio=DArray '0.025,0.020,0.015,0.012,0.010,0.008,0.007,0.006,0.005,0.005'
        OtherReinvestmentRatio=DArray '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
    }

    $definitions.O2 = [ordered]@{
        ID='O2'; Name='Cloud Transition'; Probability=[decimal]'.18'; TerminalGrowth=[decimal]'.035'; SeparationPeriod=0
        Q4Sequential=DArray '0.01,0.03,0.12,0.04'
        SearchGrowth=DArray '0.00,0.00,-0.05,-0.08,-0.07,-0.05,-0.03,-0.02,-0.01,0.00'
        OtherServicesGrowth=DArray '0.08,0.10,0.08,0.06,0.05,0.04,0.04,0.03,0.03,0.03'
        CloudGrowth=DArray '0.30,0.35,0.30,0.24,0.20,0.18,0.16,0.15,0.15,0.07'
        OtherBetsGrowth=DArray '0.15,0.20,0.18,0.15,0.12,0.10,0.08,0.06,0.05,0.04'
        ServicesMargin=DArray '0.400,0.380,0.350,0.320,0.300,0.290,0.290,0.295,0.300,0.305'
        CloudMargin=DArray '0.310,0.300,0.310,0.320,0.330,0.340,0.340,0.330,0.320,0.310'
        OtherBetsMargin=DArray '-4.00,-3.00,-2.20,-1.50,-1.00,-0.60,-0.30,-0.10,0.00,0.05'
        CorporateCostRatio=DArray '0.062,0.060,0.057,0.052,0.047,0.042,0.038,0.035,0.033,0.031'
        CapexRatio=DArray '0.350,0.330,0.300,0.270,0.240,0.220,0.200,0.190,0.180,0.170'
        DandARatio=DArray '0.070,0.085,0.105,0.125,0.140,0.150,0.155,0.155,0.150,0.145'
        WorkingCapitalRatio=DArray '0.030,0.025,0.020,0.015,0.012,0.010,0.009,0.008,0.007,0.007'
        OtherReinvestmentRatio=DArray '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
    }

    $definitions.O3 = [ordered]@{
        ID='O3'; Name='Costly Defense'; Probability=[decimal]'.25'; TerminalGrowth=[decimal]'.030'; SeparationPeriod=0
        Q4Sequential=DArray '0.03,0.03,0.10,0.03'
        SearchGrowth=DArray '0.07,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.030,0.025'
        OtherServicesGrowth=DArray '0.08,0.10,0.08,0.07,0.06,0.05,0.04,0.035,0.030,0.025'
        CloudGrowth=DArray '0.28,0.25,0.20,0.14,0.10,0.08,0.07,0.06,0.05,0.04'
        OtherBetsGrowth=DArray '0.12,0.15,0.12,0.10,0.08,0.06,0.05,0.04,0.03,0.02'
        ServicesMargin=DArray '0.400,0.395,0.390,0.385,0.380,0.370,0.360,0.350,0.340,0.330'
        CloudMargin=DArray '0.270,0.230,0.200,0.170,0.150,0.140,0.130,0.120,0.110,0.100'
        OtherBetsMargin=DArray '-4.50,-4.00,-3.50,-3.00,-2.50,-2.00,-1.50,-1.00,-0.60,-0.30'
        CorporateCostRatio=DArray '0.065,0.065,0.060,0.055,0.052,0.050,0.048,0.046,0.044,0.042'
        CapexRatio=DArray '0.380,0.380,0.370,0.360,0.340,0.320,0.280,0.240,0.225,0.210'
        DandARatio=DArray '0.070,0.090,0.110,0.130,0.145,0.155,0.160,0.160,0.155,0.150'
        WorkingCapitalRatio=DArray '0.025,0.025,0.020,0.015,0.012,0.010,0.008,0.007,0.006,0.006'
        OtherReinvestmentRatio=DArray '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
    }

    $definitions.O4 = [ordered]@{
        ID='O4'; Name='Dual Erosion'; Probability=[decimal]'.12'; TerminalGrowth=[decimal]'.020'; SeparationPeriod=0
        Q4Sequential=DArray '-0.02,0.00,0.05,0.00'
        SearchGrowth=DArray '-0.03,-0.07,-0.10,-0.12,-0.10,-0.08,-0.06,-0.04,-0.03,-0.02'
        OtherServicesGrowth=DArray '0.04,0.02,0.00,-0.02,-0.02,-0.01,0.00,0.01,0.02,0.02'
        CloudGrowth=DArray '0.30,0.15,0.05,-0.03,-0.05,-0.03,0.00,0.02,0.03,0.03'
        OtherBetsGrowth=DArray '0.10,0.05,0.00,-0.05,-0.05,-0.03,0.00,0.02,0.02,0.02'
        ServicesMargin=DArray '0.370,0.330,0.280,0.240,0.210,0.200,0.200,0.210,0.220,0.230'
        CloudMargin=DArray '0.200,0.120,0.050,0.000,-0.050,-0.030,0.000,0.030,0.050,0.070'
        OtherBetsMargin=DArray '-5.00,-5.00,-4.50,-4.00,-3.50,-3.00,-2.50,-2.00,-1.50,-1.00'
        CorporateCostRatio=DArray '0.080,0.080,0.075,0.070,0.065,0.060,0.055,0.052,0.050,0.048'
        CapexRatio=DArray '0.350,0.340,0.330,0.320,0.300,0.280,0.240,0.190,0.170,0.150'
        DandARatio=DArray '0.070,0.090,0.110,0.130,0.140,0.145,0.145,0.140,0.130,0.120'
        WorkingCapitalRatio=DArray '0.020,0.010,0.000,-0.005,-0.005,0.000,0.003,0.004,0.005,0.005'
        OtherReinvestmentRatio=DArray '0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003'
    }

    # O5 assumes the binding separation becomes irrevocable at P3. The two
    # Services revenue rows represent Search/Ads and YouTube/Platforms successor
    # groups after that date; Cloud and Other Bets are separate successors.
    $definitions.O5 = [ordered]@{
        ID='O5'; Name='Forced Separation'; Probability=[decimal]'.025'; TerminalGrowth=[decimal]'.030'; SeparationPeriod=3
        Q4Sequential=DArray '0.02,0.03,0.10,0.03'
        SearchGrowth=DArray '0.05,0.05,0.03,0.01,0.01,0.02,0.02,0.02,0.02,0.02'
        OtherServicesGrowth=DArray '0.10,0.10,0.08,0.07,0.06,0.05,0.05,0.04,0.04,0.035'
        CloudGrowth=DArray '0.40,0.35,0.25,0.20,0.16,0.13,0.11,0.09,0.08,0.07'
        OtherBetsGrowth=DArray '0.15,0.15,0.12,0.10,0.08,0.06,0.05,0.04,0.03,0.02'
        ServicesMargin=DArray '0.400,0.390,0.350,0.330,0.320,0.320,0.325,0.330,0.330,0.330'
        CloudMargin=DArray '0.290,0.290,0.280,0.290,0.300,0.310,0.310,0.300,0.290,0.280'
        OtherBetsMargin=DArray '-4.50,-4.00,-3.50,-3.00,-2.50,-2.00,-1.50,-1.00,-0.60,-0.30'
        CorporateCostRatio=DArray '0.065,0.065,0.100,0.090,0.070,0.055,0.045,0.040,0.038,0.036'
        CapexRatio=DArray '0.350,0.340,0.320,0.300,0.270,0.240,0.220,0.200,0.185,0.170'
        DandARatio=DArray '0.070,0.090,0.110,0.130,0.145,0.150,0.150,0.145,0.140,0.135'
        WorkingCapitalRatio=DArray '0.025,0.025,0.020,0.015,0.012,0.010,0.009,0.008,0.007,0.007'
        OtherReinvestmentRatio=DArray '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
    }

    return $definitions
}

function Get-DiscountFactors([decimal]$Rate) {
    $factor = [decimal]1
    $result = @()
    1..10 | ForEach-Object {
        $factor = $factor * ([decimal]1 + $Rate)
        $result += ([decimal]1 / $factor)
    }
    return $result
}

function Get-P1Revenue([decimal]$RunRate, [decimal]$SequentialGrowth, [decimal]$NextYearGrowth) {
    $q4AnnualRate = $RunRate * ([decimal]1 + $SequentialGrowth)
    $nextYearAnnualRate = $q4AnnualRate * ([decimal]1 + $NextYearGrowth)
    return (($q4AnnualRate * $P1CurrentYearDays) + ($nextYearAnnualRate * $P1NextYearDays)) / $DaysInPeriod
}

function Build-Scenario($Definition, [decimal]$DiscountRate, [bool]$NoBorrowing, [bool]$HoldPrefade) {
    $searchGrowth = @($Definition.SearchGrowth)
    $otherServicesGrowth = @($Definition.OtherServicesGrowth)
    $cloudGrowth = @($Definition.CloudGrowth)
    $otherBetsGrowth = @($Definition.OtherBetsGrowth)
    $servicesMargin = @($Definition.ServicesMargin)
    $cloudMargin = @($Definition.CloudMargin)
    $otherBetsMargin = @($Definition.OtherBetsMargin)
    $corporateCostRatio = @($Definition.CorporateCostRatio)
    $capexRatio = @($Definition.CapexRatio)
    $dandaRatio = @($Definition.DandARatio)
    $workingCapitalRatio = @($Definition.WorkingCapitalRatio)
    $otherReinvestmentRatio = @($Definition.OtherReinvestmentRatio)

    # Required pre-fade sensitivity: hold P6 growth, margin and reinvestment
    # ratios through P10 rather than allowing the primary forecast's P7-P10 fade.
    if ($HoldPrefade) {
        6..9 | ForEach-Object {
            $searchGrowth[$_] = $searchGrowth[5]
            $otherServicesGrowth[$_] = $otherServicesGrowth[5]
            $cloudGrowth[$_] = $cloudGrowth[5]
            $otherBetsGrowth[$_] = $otherBetsGrowth[5]
            $servicesMargin[$_] = $servicesMargin[5]
            $cloudMargin[$_] = $cloudMargin[5]
            $otherBetsMargin[$_] = $otherBetsMargin[5]
            $corporateCostRatio[$_] = $corporateCostRatio[5]
            $capexRatio[$_] = $capexRatio[5]
            $dandaRatio[$_] = $dandaRatio[5]
            $workingCapitalRatio[$_] = $workingCapitalRatio[5]
            $otherReinvestmentRatio[$_] = $otherReinvestmentRatio[5]
        }
    }

    $search = @()
    $otherServices = @()
    $cloud = @()
    $otherBets = @()
    $revenue = @()
    $rows = @()

    $search += Get-P1Revenue $SearchRunRate $Definition.Q4Sequential[0] $searchGrowth[0]
    $otherServices += Get-P1Revenue $OtherServicesRunRate $Definition.Q4Sequential[1] $otherServicesGrowth[0]
    $cloud += Get-P1Revenue $CloudRunRate $Definition.Q4Sequential[2] $cloudGrowth[0]
    $otherBets += Get-P1Revenue $OtherBetsRunRate $Definition.Q4Sequential[3] $otherBetsGrowth[0]
    $revenue += $search[0] + $otherServices[0] + $cloud[0] + $otherBets[0]

    1..9 | ForEach-Object {
        $i = $_
        $search += $search[$i-1] * ([decimal]1 + $searchGrowth[$i])
        $otherServices += $otherServices[$i-1] * ([decimal]1 + $otherServicesGrowth[$i])
        $cloud += $cloud[$i-1] * ([decimal]1 + $cloudGrowth[$i])
        $otherBets += $otherBets[$i-1] * ([decimal]1 + $otherBetsGrowth[$i])
        $revenue += $search[$i] + $otherServices[$i] + $cloud[$i] + $otherBets[$i]
    }

    $openingDebt = $OpeningDebt
    $openingInvestedCapital = $OpeningInvestedCapital
    $discountFactors = Get-DiscountFactors $DiscountRate
    $pvOwnerCash = [decimal]0
    $pvOwnerCashNoBorrowing = [decimal]0
    $inflationIndex = [decimal]1

    0..9 | ForEach-Object {
        $i = $_
        $servicesRevenue = $search[$i] + $otherServices[$i]
        $servicesOi = $servicesRevenue * $servicesMargin[$i]
        $cloudOi = $cloud[$i] * $cloudMargin[$i]
        $otherBetsOi = $otherBets[$i] * $otherBetsMargin[$i]
        $corporateCost = $revenue[$i] * $corporateCostRatio[$i]
        $operatingIncome = $servicesOi + $cloudOi + $otherBetsOi - $corporateCost
        $interestExpense = $openingDebt * $InterestRates[$i]
        $pretaxIncome = $operatingIncome - $interestExpense
        $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $TaxRates[$i] } else { [decimal]0 }
        $netIncomeCommon = $pretaxIncome - $tax - $PreferredDividends[$i]
        $danda = $revenue[$i] * $dandaRatio[$i]
        $capex = $revenue[$i] * $capexRatio[$i]
        $workingCapitalInvestment = $revenue[$i] * $workingCapitalRatio[$i]
        $otherReinvestment = $revenue[$i] * $otherReinvestmentRatio[$i]
        $netInvestment = $capex - $danda + $workingCapitalInvestment + $otherReinvestment
        $netBorrowing = if ($NoBorrowing) { [decimal]0 } else { $LeverageShare * $netInvestment }
        $policyNetBorrowing = $LeverageShare * $netInvestment
        $ownerCash = $netIncomeCommon + $danda - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $ownerCashNoBorrowing = $netIncomeCommon + $danda - $capex - $workingCapitalInvestment - $otherReinvestment
        $closingDebt = $openingDebt + $netBorrowing
        $closingInvestedCapital = $openingInvestedCapital + $netInvestment
        $closingOperatingEquity = $closingInvestedCapital - $closingDebt
        $inflationIndex = $inflationIndex * ([decimal]1 + $InflationRates[$i])
        $pvOwnerCash += $ownerCash * $discountFactors[$i]
        $pvOwnerCashNoBorrowing += $ownerCashNoBorrowing * $discountFactors[$i]

        $rows += [pscustomobject][ordered]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Search=$search[$i]; OtherServices=$otherServices[$i]; ServicesRevenue=$servicesRevenue
            Cloud=$cloud[$i]; OtherBets=$otherBets[$i]; Revenue=$revenue[$i]
            ServicesMargin=$servicesMargin[$i]; CloudMargin=$cloudMargin[$i]
            ServicesOI=$servicesOi; CloudOI=$cloudOi; OtherBetsOI=$otherBetsOi; CorporateCost=$corporateCost
            OperatingIncome=$operatingIncome; OperatingMargin=$operatingIncome/$revenue[$i]
            InterestExpense=$interestExpense; PretaxIncome=$pretaxIncome; Tax=$tax; TaxRate=$TaxRates[$i]
            PreferredDividends=$PreferredDividends[$i]; NetIncomeCommon=$netIncomeCommon
            DandA=$danda; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; PolicyNetBorrowing=$policyNetBorrowing
            OwnerCash=$ownerCash; OwnerCashNoBorrowing=$ownerCashNoBorrowing; OwnerCashMargin=$ownerCash/$revenue[$i]
            OpeningDebt=$openingDebt; ClosingDebt=$closingDebt
            OpeningInvestedCapital=$openingInvestedCapital; ClosingInvestedCapital=$closingInvestedCapital
            ClosingOperatingEquity=$closingOperatingEquity; BalanceCheck=$closingInvestedCapital-$closingDebt-$closingOperatingEquity
            InflationIndex=$inflationIndex; DistressFlag=0
            SeparationFlag=if(($Definition.SeparationPeriod -gt 0) -and (($i+1) -ge $Definition.SeparationPeriod)){1}else{0}
            DiscountFactor=$discountFactors[$i]; PresentValue=$ownerCash*$discountFactors[$i]
        }
        $openingDebt = $closingDebt
        $openingInvestedCapital = $closingInvestedCapital
    }

    # Rolling three-year test variables are added for auditability at each
    # eligible period end. P10 remains the definitive partition observation.
    0..9 | ForEach-Object {
        $i=$_
        $realSearchCagr=[decimal]0
        $realCloudCagr=[decimal]0
        if($i -ge 3){
            $realSearchCagr=[decimal]([math]::Pow([double](($rows[$i].Search/$rows[$i].InflationIndex)/($rows[$i-3].Search/$rows[$i-3].InflationIndex)),1.0/3.0)-1.0)
            $realCloudCagr=[decimal]([math]::Pow([double](($rows[$i].Cloud/$rows[$i].InflationIndex)/($rows[$i-3].Cloud/$rows[$i-3].InflationIndex)),1.0/3.0)-1.0)
        }
        $rows[$i] | Add-Member -NotePropertyName RollingRealSearchCagr -NotePropertyValue $realSearchCagr
        $rows[$i] | Add-Member -NotePropertyName RollingRealCloudCagr -NotePropertyValue $realCloudCagr
    }

    # Terminal year P11 grows revenue at g while holding P10 mix, margins and
    # reinvestment ratios. It therefore starts from P10 rather than a free-standing
    # normalized cash-flow estimate.
    $g = $Definition.TerminalGrowth
    $terminalRevenue = $rows[9].Revenue * ([decimal]1 + $g)
    $terminalSearch = $rows[9].Search * ([decimal]1 + $g)
    $terminalOtherServices = $rows[9].OtherServices * ([decimal]1 + $g)
    $terminalCloud = $rows[9].Cloud * ([decimal]1 + $g)
    $terminalOtherBets = $rows[9].OtherBets * ([decimal]1 + $g)
    $terminalServicesOi = ($terminalSearch + $terminalOtherServices) * $servicesMargin[9]
    $terminalCloudOi = $terminalCloud * $cloudMargin[9]
    $terminalOtherBetsOi = $terminalOtherBets * $otherBetsMargin[9]
    $terminalCorporateCost = $terminalRevenue * $corporateCostRatio[9]
    $terminalOperatingIncome = $terminalServicesOi + $terminalCloudOi + $terminalOtherBetsOi - $terminalCorporateCost
    $terminalInterest = $rows[9].ClosingDebt * $InterestRates[9]
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $TaxRates[9] } else { [decimal]0 }
    $terminalNetIncomeCommon = $terminalPretax - $terminalTax
    $terminalDandA = $terminalRevenue * $dandaRatio[9]
    $terminalCapex = $terminalRevenue * $capexRatio[9]
    $terminalWorkingCapital = $terminalRevenue * $workingCapitalRatio[9]
    $terminalOtherReinvestment = $terminalRevenue * $otherReinvestmentRatio[9]
    $terminalNetInvestment = $terminalCapex - $terminalDandA + $terminalWorkingCapital + $terminalOtherReinvestment
    $terminalNetBorrowing = if ($NoBorrowing) { [decimal]0 } else { $LeverageShare * $terminalNetInvestment }
    $terminalOwnerCash = $terminalNetIncomeCommon + $terminalDandA - $terminalCapex - $terminalWorkingCapital - $terminalOtherReinvestment + $terminalNetBorrowing
    $terminalOwnerCashNoBorrowing = $terminalNetIncomeCommon + $terminalDandA - $terminalCapex - $terminalWorkingCapital - $terminalOtherReinvestment
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    $terminalValueNoBorrowing = $terminalOwnerCashNoBorrowing / ($DiscountRate - $g)
    $pvTerminal = $terminalValue * $discountFactors[9]
    $pvTerminalNoBorrowing = $terminalValueNoBorrowing * $discountFactors[9]
    $unflooredEquityValue = $pvOwnerCash + $pvTerminal + $ExcessAssets
    $unflooredEquityValueNoBorrowing = $pvOwnerCashNoBorrowing + $pvTerminalNoBorrowing + $ExcessAssets
    $equityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { [decimal]0 }
    $equityValueNoBorrowing = if ($unflooredEquityValueNoBorrowing -gt 0) { $unflooredEquityValueNoBorrowing } else { [decimal]0 }

    # P8-P10 partition tests. CAGR is real from P7 end through P10 end.
    $searchRealCagr = [decimal]([math]::Pow([double](($rows[9].Search/$rows[9].InflationIndex)/($rows[6].Search/$rows[6].InflationIndex)), 1.0/3.0) - 1.0)
    $cloudRealCagr = [decimal]([math]::Pow([double](($rows[9].Cloud/$rows[9].InflationIndex)/($rows[6].Cloud/$rows[6].InflationIndex)), 1.0/3.0) - 1.0)
    $averageServicesMargin = ($rows[7].ServicesMargin + $rows[8].ServicesMargin + $rows[9].ServicesMargin) / [decimal]3
    $averageCloudMargin = ($rows[7].CloudMargin + $rows[8].CloudMargin + $rows[9].CloudMargin) / [decimal]3
    $averageOwnerCashMargin = ($rows[7].OwnerCashMargin + $rows[8].OwnerCashMargin + $rows[9].OwnerCashMargin) / [decimal]3
    $averageNetBorrowingRatio = (($rows[7].PolicyNetBorrowing/$rows[7].Revenue) + ($rows[8].PolicyNetBorrowing/$rows[8].Revenue) + ($rows[9].PolicyNetBorrowing/$rows[9].Revenue)) / [decimal]3
    $searchPass = ($searchRealCagr -ge 0) -and ($averageServicesMargin -ge [decimal]'.30')
    $capitalPass = ($cloudRealCagr -ge [decimal]'.10') -and ($averageCloudMargin -ge [decimal]'.20') -and ($averageOwnerCashMargin -ge [decimal]'.12') -and ($averageNetBorrowingRatio -le [decimal]'.02')

    $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $TaxRates[9])
    $p10Nopat = $rows[9].OperatingIncome * ([decimal]1 - $TaxRates[9])
    $terminalReinvestmentRate = if ($terminalNopat -ne 0) { $terminalNetInvestment / $terminalNopat } else { [decimal]0 }
    $impliedReturnFromRate = if ($terminalReinvestmentRate -ne 0) { $g / $terminalReinvestmentRate } else { [decimal]0 }
    $impliedReturnFromBalance = if ($terminalNetInvestment -ne 0) { ($terminalNopat - $p10Nopat) / $terminalNetInvestment } else { [decimal]0 }
    $p10Roic = $p10Nopat / $rows[9].ClosingInvestedCapital

    return [pscustomobject][ordered]@{
        ID=$Definition.ID; Name=$Definition.Name; Probability=$Definition.Probability; Rows=$rows
        TerminalGrowth=$g; TerminalRevenue=$terminalRevenue; TerminalOperatingIncome=$terminalOperatingIncome
        TerminalOperatingMargin=$terminalOperatingIncome/$terminalRevenue; TerminalDandA=$terminalDandA
        TerminalCapex=$terminalCapex; TerminalWorkingCapital=$terminalWorkingCapital
        TerminalOtherReinvestment=$terminalOtherReinvestment; TerminalNetInvestment=$terminalNetInvestment
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalReinvestmentRate=$terminalReinvestmentRate; ImpliedReturnFromRate=$impliedReturnFromRate
        ImpliedReturnFromBalance=$impliedReturnFromBalance; P10Roic=$p10Roic
        PvExplicit=$pvOwnerCash; PvTerminal=$pvTerminal; UnflooredEquityValue=$unflooredEquityValue
        EquityValue=$equityValue; PerShare=$equityValue/$Shares
        PvExplicitNoBorrowing=$pvOwnerCashNoBorrowing; PvTerminalNoBorrowing=$pvTerminalNoBorrowing
        EquityValueNoBorrowing=$equityValueNoBorrowing; PerShareNoBorrowing=$equityValueNoBorrowing/$Shares
        SearchRealCagr=$searchRealCagr; AverageServicesMargin=$averageServicesMargin; SearchPass=[int]$searchPass
        CloudRealCagr=$cloudRealCagr; AverageCloudMargin=$averageCloudMargin
        AverageOwnerCashMargin=$averageOwnerCashMargin; AverageNetBorrowingRatio=$averageNetBorrowingRatio
        CapitalPass=[int]$capitalPass; SeparationPeriod=$Definition.SeparationPeriod
    }
}

function Build-Distress([decimal]$DiscountRate, [bool]$NoBorrowing) {
    # Representative O6 mechanism: a severe operating/legal/cyber shock causes
    # falling receipts and an insolvency filing at P3. Common recovery is zero
    # after secured, senior, operating and commitment claims. This is a judgment.
    $discountFactors = Get-DiscountFactors $DiscountRate
    $revenues = DArray '380000,250000,150000'
    $netIncome = DArray '-35000,-70000,-110000'
    $danda = DArray '35000,32000,25000'
    $capex = DArray '150000,90000,40000'
    $wc = DArray '15000,-10000,-20000'
    $other = DArray '5000,3000,1000'
    $rows = @()
    $pv = [decimal]0
    $pvNoBorrow = [decimal]0
    0..2 | ForEach-Object {
        $i=$_
        $netInvestment = $capex[$i]-$danda[$i]+$wc[$i]+$other[$i]
        $netBorrowing = if ($NoBorrowing) { [decimal]0 } else { $LeverageShare*$netInvestment }
        $ownerCash = $netIncome[$i]+$danda[$i]-$capex[$i]-$wc[$i]-$other[$i]+$netBorrowing
        $ownerCashNoBorrow = $netIncome[$i]+$danda[$i]-$capex[$i]-$wc[$i]-$other[$i]
        $pv += $ownerCash*$discountFactors[$i]
        $pvNoBorrow += $ownerCashNoBorrow*$discountFactors[$i]
        $rows += [pscustomobject][ordered]@{Period=$i+1;EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$revenues[$i];NetIncomeCommon=$netIncome[$i];DandA=$danda[$i];Capex=$capex[$i];WorkingCapitalInvestment=$wc[$i];OtherReinvestment=$other[$i];NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;OwnerCashNoBorrowing=$ownerCashNoBorrow;DistressFlag=if($i -eq 2){1}else{0};CommonRecovery=0;DiscountFactor=$discountFactors[$i]}
    }
    $unfloored = $pv
    $unflooredNoBorrow = $pvNoBorrow
    return [pscustomobject][ordered]@{
        ID='O6';Name='Financial Distress';Probability=[decimal]'.005';Rows=$rows
        CommonRecovery=[decimal]0;PvExplicit=$pv;PvRecovery=[decimal]0;UnflooredEquityValue=$unfloored
        EquityValue=if($unfloored -gt 0){$unfloored}else{[decimal]0};PerShare=if($unfloored -gt 0){$unfloored/$Shares}else{[decimal]0}
        EquityValueNoBorrowing=if($unflooredNoBorrow -gt 0){$unflooredNoBorrow}else{[decimal]0};PerShareNoBorrowing=if($unflooredNoBorrow -gt 0){$unflooredNoBorrow/$Shares}else{[decimal]0}
    }
}

$definitions = Get-ScenarioDefinitions
$models = [ordered]@{}
$rateDownModels = [ordered]@{}
$rateUpModels = [ordered]@{}
$prefadeModels = [ordered]@{}
foreach ($key in $definitions.Keys) {
    $models[$key] = Build-Scenario $definitions[$key] $Hurdle $false $false
    $rateDownModels[$key] = Build-Scenario $definitions[$key] ($Hurdle-[decimal]'.01') $false $false
    $rateUpModels[$key] = Build-Scenario $definitions[$key] ($Hurdle+[decimal]'.01') $false $false
    $prefadeModels[$key] = Build-Scenario $definitions[$key] $Hurdle $false $true
}
$models.O6 = Build-Distress $Hurdle $false
$rateDownModels.O6 = Build-Distress ($Hurdle-[decimal]'.01') $false
$rateUpModels.O6 = Build-Distress ($Hurdle+[decimal]'.01') $false

# Probability and weighted-value checks.
$probabilitySum=[decimal]0
$weightedValue=[decimal]0
$weightedNoBorrowing=[decimal]0
foreach($key in $models.Keys){
    $probabilitySum += $models[$key].Probability
    $weightedValue += $models[$key].Probability*$models[$key].PerShare
    $weightedNoBorrowing += $models[$key].Probability*$models[$key].PerShareNoBorrowing
}
if([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001){throw "Probabilities sum to $probabilitySum"}

'DECIMAL TEST: 1 / 4 = 0.25'
"VALUATION_DATE=$($ValuationDate.ToString('yyyy-MM-dd'))"
"TREASURY_10Y=$Treasury10Y"
"IMPLIED_ERP=$ImpliedErp"
"HURDLE=$Hurdle"
"OPENING_OPERATING_NWC=$OperatingNwc"
"OPENING_INVESTED_CAPITAL=$OpeningInvestedCapital"
"OPENING_DEBT=$OpeningDebt"
"LEVERAGE_SHARE=$LeverageShare"
"SHARES=$Shares"
"EXCESS_ASSETS=$ExcessAssets"
"Q3_REPORTED_REVENUE_RUN_RATE=$ReportedRevenueRunRate"
"Q3_ADJUSTED_OPERATING_MARGIN_RUN_RATE=$AdjustedOperatingMarginRunRate"
"Q3_CAPEX_RUN_RATE=$CapexRunRate"
"Q3_DANDA_RUN_RATE=$DandARunRate"
"Q3_TAX_RUN_RATE=$TaxRunRate"

foreach($key in $models.Keys){
    $m=$models[$key]
    "SUMMARY|$($m.ID)|$($m.Name)|Probability=$($m.Probability)|PerShare=$($m.PerShare)|NoBorrowPerShare=$($m.PerShareNoBorrowing)|RateDown=$($rateDownModels[$key].PerShare)|RateUp=$($rateUpModels[$key].PerShare)"
    if($key -ne 'O6'){
        "TESTS|$key|SearchRealCagr=$($m.SearchRealCagr)|AvgServicesMargin=$($m.AverageServicesMargin)|SearchPass=$($m.SearchPass)|CloudRealCagr=$($m.CloudRealCagr)|AvgCloudMargin=$($m.AverageCloudMargin)|AvgOwnerMargin=$($m.AverageOwnerCashMargin)|AvgNetBorrowingRatio=$($m.AverageNetBorrowingRatio)|CapitalPass=$($m.CapitalPass)"
        "TERMINAL|$key|g=$($m.TerminalGrowth)|Revenue=$($m.TerminalRevenue)|OperatingMargin=$($m.TerminalOperatingMargin)|DandA=$($m.TerminalDandA)|Capex=$($m.TerminalCapex)|WC=$($m.TerminalWorkingCapital)|Other=$($m.TerminalOtherReinvestment)|NetInvestment=$($m.TerminalNetInvestment)|ReinvestmentRate=$($m.TerminalReinvestmentRate)|ImpliedRONIC=$($m.ImpliedReturnFromRate)|BalanceRONIC=$($m.ImpliedReturnFromBalance)|P10ROIC=$($m.P10Roic)|PrefadeHoldPerShare=$($prefadeModels[$key].PerShare)"
        "VALUATION|$key|PVExplicit=$($m.PvExplicit)|PVTerminal=$($m.PvTerminal)|ExcessAssets=$ExcessAssets|Unfloored=$($m.UnflooredEquityValue)|Equity=$($m.EquityValue)|PerShare=$($m.PerShare)|PVExplicitNoBorrow=$($m.PvExplicitNoBorrowing)|PVTerminalNoBorrow=$($m.PvTerminalNoBorrowing)|PerShareNoBorrow=$($m.PerShareNoBorrowing)"
        foreach($row in $m.Rows){
            "ROW|$key|P$($row.Period)|End=$($row.EndDate)|Search=$($row.Search)|OtherServices=$($row.OtherServices)|Cloud=$($row.Cloud)|OtherBets=$($row.OtherBets)|Revenue=$($row.Revenue)|ServicesMargin=$($row.ServicesMargin)|CloudMargin=$($row.CloudMargin)|OperatingIncome=$($row.OperatingIncome)|OperatingMargin=$($row.OperatingMargin)|Interest=$($row.InterestExpense)|Tax=$($row.Tax)|NetIncomeCommon=$($row.NetIncomeCommon)|DandA=$($row.DandA)|Capex=$($row.Capex)|WC=$($row.WorkingCapitalInvestment)|OtherReinvestment=$($row.OtherReinvestment)|NetInvestment=$($row.NetInvestment)|NetBorrowing=$($row.NetBorrowing)|OwnerCash=$($row.OwnerCash)|OwnerMargin=$($row.OwnerCashMargin)|Debt=$($row.ClosingDebt)|InvestedCapital=$($row.ClosingInvestedCapital)|OperatingEquity=$($row.ClosingOperatingEquity)|BalanceCheck=$($row.BalanceCheck)|InflationIndex=$($row.InflationIndex)|RollingSearchCagr=$($row.RollingRealSearchCagr)|RollingCloudCagr=$($row.RollingRealCloudCagr)|DistressFlag=$($row.DistressFlag)|SeparationFlag=$($row.SeparationFlag)|DF=$($row.DiscountFactor)|PV=$($row.PresentValue)"
        }
    } else {
        "VALUATION|O6|PVExplicit=$($m.PvExplicit)|Recovery=$($m.PvRecovery)|Unfloored=$($m.UnflooredEquityValue)|Equity=$($m.EquityValue)|PerShare=$($m.PerShare)|NoBorrowPerShare=$($m.PerShareNoBorrowing)"
        foreach($row in $m.Rows){
            "ROW|O6|P$($row.Period)|End=$($row.EndDate)|Revenue=$($row.Revenue)|NetIncomeCommon=$($row.NetIncomeCommon)|DandA=$($row.DandA)|Capex=$($row.Capex)|WC=$($row.WorkingCapitalInvestment)|OtherReinvestment=$($row.OtherReinvestment)|NetBorrowing=$($row.NetBorrowing)|OwnerCash=$($row.OwnerCash)|DistressFlag=$($row.DistressFlag)|Recovery=$($row.CommonRecovery)|DF=$($row.DiscountFactor)"
        }
    }
}
"PROBABILITY_SUM=$probabilitySum"
"WEIGHTED_PER_SHARE=$weightedValue"
"WEIGHTED_NO_BORROWING_PER_SHARE=$weightedNoBorrowing"
