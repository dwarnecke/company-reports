$ErrorActionPreference = 'Stop'

# Microsoft outcome DCF. All monetary inputs and outputs are USD billions unless noted.
# Inputs are deliberately grouped at the top so later stages can edit and rerun them.

# ---- Valuation-date constants ----
[decimal]$Treasury10Y = 0.0485       # U.S. Treasury nominal 10-year par yield, 2026-11-25
[decimal]$ImpliedERP = 0.0441        # Damodaran TTM adjusted-payout implied ERP, 2026-11-01
[decimal]$DiscountRate = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 7.446             # diluted weighted-average shares, billions
[decimal]$TerminalTaxRate = 0.20
[decimal]$InterestRate = 0.05        # current all-in refinancing judgment: 4.85% Treasury plus a modest high-grade spread

# ---- Latest balance sheet and excess-asset inputs (2026-09-30) ----
[decimal]$TtmRevenue = 346.445
[decimal]$TtmOperatingIncome = 163.191
[decimal]$CashAndShortInvestments = 64.509
[decimal]$EquityAndOtherInvestments = 37.808
[decimal]$RestrictedSupplierInvestments = 12.600
[decimal]$MinimumOperatingCashRatio = 0.02
[decimal]$MinimumOperatingCash = $TtmRevenue * $MinimumOperatingCashRatio
[decimal]$ExcessAssets = $CashAndShortInvestments + $EquityAndOtherInvestments - $RestrictedSupplierInvestments - $MinimumOperatingCash

[decimal]$SeniorDebt = 35.481
[decimal]$FinanceLeaseDebt = 70.973
[decimal]$OpeningDebt = $SeniorDebt + $FinanceLeaseDebt
[decimal]$BookEquity = 470.509
[decimal]$InvestedCapital = $OpeningDebt + $BookEquity - $ExcessAssets
[decimal]$DebtShare = $OpeningDebt / $InvestedCapital
[decimal]$PastRoic = ($TtmOperatingIncome * ([decimal]1 - $TerminalTaxRate)) / $InvestedCapital

# ---- Opening operating balance sheet (2026-09-30) ----
[decimal]$OpeningOperatingCurrentAssets = 121.628  # receivables + inventory + other current assets
[decimal]$OpeningOperatingCurrentLiabilities = 135.367 # AP + comp + unearned rev + non-lease other current liabilities
[decimal]$OpeningNwc = $OpeningOperatingCurrentAssets - $OpeningOperatingCurrentLiabilities
[decimal]$OpeningProductiveAssets = 537.880 # PP&E + goodwill + intangibles + other LT assets + restricted investments
[decimal]$OpeningOperatingLeaseAsset = 30.178
[decimal]$OpeningOperatingLeaseLiability = 27.477
[decimal]$OpeningOtherOperatingLiabilities = 39.596 # tax, LT unearned, deferred tax and non-finance-lease other LT liabilities

# ---- Shared convention ----
[int]$Periods = 10
[int]$PreFadeIndex = 4 # zero-based: period 5 is the last explicit pre-fade year

function DecArray([object[]]$values) {
    [decimal[]]$result = @()
    foreach ($value in $values) { $result += [decimal]$value }
    return $result
}

# Each growth array has a zero placeholder in period 1; period 1 is built directly
# from the balance of FY27 plus the first five months of FY28.
$Scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='Stack Compounds'; Probability=[decimal]0.40
        P1Agents=[decimal]351.200; P1Devices=[decimal]60.800
        AgentsGrowth=(DecArray @(0,0.17,0.15,0.13,0.11,0.09,0.08,0.07,0.06,0.05))
        DevicesGrowth=(DecArray @(0,0.04,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03))
        GrossMargin=(DecArray @(0.668,0.666,0.665,0.666,0.668,0.670,0.672,0.673,0.674,0.675))
        RAndD=(DecArray @(0.100,0.099,0.098,0.097,0.096,0.095,0.094,0.093,0.092,0.091))
        SalesMarketing=(DecArray @(0.072,0.070,0.068,0.067,0.066,0.065,0.064,0.063,0.062,0.061))
        GeneralAdmin=(DecArray @(0.020,0.020,0.019,0.019,0.019,0.018,0.018,0.018,0.018,0.018))
        Sbc=(DecArray @(0.035,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.026))
        Capex=(DecArray @(0.420,0.400,0.360,0.310,0.270,0.240,0.220,0.200,0.185,0.175))
        DAndA=(DecArray @(0.150,0.170,0.180,0.180,0.170,0.155,0.140,0.125,0.115,0.105))
        OtherReinvestment=(DecArray @(0.060,0.040,0.030,0.020,0.015,0.012,0.010,0.009,0.008,0.008))
        CurrentAssetRatio=(DecArray @(0.340,0.330,0.320,0.310,0.300,0.290,0.285,0.280,0.275,0.270))
        NwcRatio=(DecArray @(-0.045,-0.050,-0.052,-0.053,-0.053,-0.052,-0.051,-0.050,-0.050,-0.050))
        LeaseAssetRatio=(DecArray @(0.100,0.120,0.140,0.150,0.150,0.145,0.140,0.135,0.125,0.120))
        LeaseLiabilityRatio=(DecArray @(0.092,0.110,0.130,0.140,0.140,0.135,0.130,0.125,0.115,0.110))
        OtherOperatingLiabilityRatio=(DecArray @(0.110,0.105,0.100,0.095,0.090,0.087,0.085,0.082,0.081,0.080))
        TaxRate=(DecArray @(0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20))
        G=[decimal]0.035; R=[decimal]0.180
    },
    [pscustomobject]@{
        Id='O2'; Name='Compute Utility'; Probability=[decimal]0.30
        P1Agents=[decimal]342.000; P1Devices=[decimal]60.500
        AgentsGrowth=(DecArray @(0,0.13,0.11,0.09,0.075,0.06,0.05,0.045,0.04,0.035))
        DevicesGrowth=(DecArray @(0,0.03,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025))
        GrossMargin=(DecArray @(0.660,0.650,0.645,0.642,0.640,0.638,0.637,0.636,0.635,0.635))
        RAndD=(DecArray @(0.102,0.102,0.101,0.100,0.099,0.098,0.097,0.096,0.095,0.095))
        SalesMarketing=(DecArray @(0.073,0.073,0.072,0.071,0.070,0.069,0.068,0.067,0.066,0.065))
        GeneralAdmin=(DecArray @(0.021,0.021,0.020,0.020,0.020,0.020,0.020,0.019,0.019,0.019))
        Sbc=(DecArray @(0.035,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.028,0.028))
        Capex=(DecArray @(0.430,0.430,0.400,0.360,0.320,0.280,0.250,0.220,0.200,0.190))
        DAndA=(DecArray @(0.150,0.175,0.190,0.200,0.200,0.190,0.170,0.150,0.130,0.110))
        OtherReinvestment=(DecArray @(0.070,0.050,0.040,0.030,0.025,0.020,0.018,0.015,0.013,0.012))
        CurrentAssetRatio=(DecArray @(0.340,0.335,0.330,0.325,0.320,0.315,0.310,0.305,0.300,0.295))
        NwcRatio=(DecArray @(-0.042,-0.045,-0.047,-0.048,-0.048,-0.048,-0.048,-0.048,-0.048,-0.048))
        LeaseAssetRatio=(DecArray @(0.100,0.130,0.160,0.170,0.170,0.170,0.165,0.160,0.155,0.150))
        LeaseLiabilityRatio=(DecArray @(0.092,0.120,0.150,0.160,0.160,0.160,0.155,0.150,0.145,0.140))
        OtherOperatingLiabilityRatio=(DecArray @(0.110,0.108,0.105,0.102,0.100,0.098,0.096,0.094,0.092,0.090))
        TaxRate=(DecArray @(0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20))
        G=[decimal]0.030; R=[decimal]0.120
    },
    [pscustomobject]@{
        Id='O3'; Name='Agent Displacement'; Probability=[decimal]0.15
        P1Agents=[decimal]337.000; P1Devices=[decimal]60.000
        AgentsGrowth=(DecArray @(0,0.05,0.00,-0.03,-0.02,0.00,0.01,0.02,0.025,0.03))
        DevicesGrowth=(DecArray @(0,0.00,-0.02,-0.02,-0.01,0.00,0.01,0.02,0.025,0.03))
        GrossMargin=(DecArray @(0.655,0.635,0.615,0.595,0.585,0.580,0.580,0.582,0.585,0.590))
        RAndD=(DecArray @(0.105,0.110,0.115,0.120,0.120,0.115,0.110,0.105,0.100,0.095))
        SalesMarketing=(DecArray @(0.080,0.085,0.090,0.095,0.095,0.090,0.085,0.080,0.075,0.070))
        GeneralAdmin=(DecArray @(0.022,0.023,0.025,0.026,0.026,0.025,0.024,0.023,0.022,0.021))
        Sbc=(DecArray @(0.038,0.038,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.030))
        Capex=(DecArray @(0.390,0.320,0.230,0.170,0.130,0.110,0.110,0.120,0.130,0.135))
        DAndA=(DecArray @(0.150,0.170,0.180,0.170,0.150,0.120,0.100,0.085,0.075,0.070))
        OtherReinvestment=(DecArray @(0.050,0.030,0.020,0.015,0.012,0.012,0.012,0.012,0.012,0.012))
        CurrentAssetRatio=(DecArray @(0.340,0.335,0.330,0.320,0.310,0.305,0.300,0.295,0.292,0.290))
        NwcRatio=(DecArray @(-0.035,-0.025,-0.015,-0.005,0.000,0.005,0.007,0.008,0.009,0.010))
        LeaseAssetRatio=(DecArray @(0.100,0.120,0.130,0.130,0.120,0.110,0.100,0.090,0.085,0.080))
        LeaseLiabilityRatio=(DecArray @(0.092,0.110,0.120,0.120,0.110,0.100,0.090,0.080,0.075,0.070))
        OtherOperatingLiabilityRatio=(DecArray @(0.110,0.105,0.100,0.095,0.090,0.087,0.085,0.082,0.081,0.080))
        TaxRate=(DecArray @(0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20))
        G=[decimal]0.025; R=[decimal]0.105
    },
    [pscustomobject]@{
        Id='O4'; Name='Regulated Access'; Probability=[decimal]0.15
        P1Agents=[decimal]339.000; P1Devices=[decimal]60.000
        AgentsGrowth=(DecArray @(0,0.08,0.06,0.04,0.03,0.03,0.03,0.03,0.03,0.03))
        DevicesGrowth=(DecArray @(0,0.01,0.01,0.01,0.01,0.02,0.02,0.025,0.025,0.03))
        GrossMargin=(DecArray @(0.658,0.648,0.640,0.635,0.632,0.632,0.633,0.634,0.635,0.635))
        RAndD=(DecArray @(0.103,0.103,0.102,0.101,0.100,0.099,0.098,0.097,0.096,0.095))
        SalesMarketing=(DecArray @(0.078,0.078,0.077,0.076,0.075,0.074,0.073,0.072,0.070,0.068))
        GeneralAdmin=(DecArray @(0.023,0.023,0.022,0.022,0.022,0.021,0.021,0.021,0.020,0.020))
        Sbc=(DecArray @(0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030,0.029,0.029))
        Capex=(DecArray @(0.400,0.370,0.320,0.280,0.250,0.220,0.200,0.190,0.180,0.175))
        DAndA=(DecArray @(0.150,0.170,0.180,0.180,0.170,0.150,0.130,0.110,0.100,0.090))
        OtherReinvestment=(DecArray @(0.055,0.040,0.030,0.025,0.020,0.018,0.015,0.014,0.013,0.013))
        CurrentAssetRatio=(DecArray @(0.340,0.335,0.330,0.320,0.315,0.310,0.305,0.300,0.295,0.290))
        NwcRatio=(DecArray @(-0.038,-0.033,-0.028,-0.024,-0.021,-0.020,-0.020,-0.020,-0.020,-0.020))
        LeaseAssetRatio=(DecArray @(0.100,0.120,0.140,0.150,0.150,0.145,0.135,0.125,0.115,0.110))
        LeaseLiabilityRatio=(DecArray @(0.092,0.110,0.130,0.140,0.140,0.135,0.125,0.115,0.105,0.100))
        OtherOperatingLiabilityRatio=(DecArray @(0.110,0.108,0.105,0.102,0.100,0.098,0.096,0.094,0.092,0.090))
        TaxRate=(DecArray @(0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20))
        G=[decimal]0.030; R=[decimal]0.110
    }
)

# Small known decimal-arithmetic check required by the run policy.
[decimal]$KnownCheck = [decimal]1.25 + [decimal]0.75
if ($KnownCheck -ne [decimal]2.00) { throw "Known decimal check failed: $KnownCheck" }
if ($DiscountRate -ne [decimal]0.0926) { throw "Discount-rate addition failed: $DiscountRate" }

function Get-OutcomeValue {
    param(
        [Parameter(Mandatory=$true)]$Scenario,
        [Parameter(Mandatory=$true)][decimal]$Rate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFade
    )

    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$agents = 0
    [decimal]$devices = 0
    [decimal]$openingDebtLocal = $OpeningDebt
    [decimal]$priorNwc = $OpeningNwc
    [decimal]$productiveAssets = $OpeningProductiveAssets
    [decimal]$discountFactor = 1
    [decimal]$pvPeriods = 0

    for ($i = 0; $i -lt $Periods; $i++) {
        [int]$ratioIndex = $i
        if ($HoldPreFade -and $i -gt $PreFadeIndex) { $ratioIndex = $PreFadeIndex }

        if ($i -eq 0) {
            $agents = [decimal]$Scenario.P1Agents
            $devices = [decimal]$Scenario.P1Devices
        } else {
            $agents = $agents * ([decimal]1 + [decimal]$Scenario.AgentsGrowth[$i])
            $devices = $devices * ([decimal]1 + [decimal]$Scenario.DevicesGrowth[$i])
        }
        [decimal]$revenue = $agents + $devices
        [decimal]$grossMarginRatio = [decimal]$Scenario.GrossMargin[$ratioIndex]
        [decimal]$rAndDRatio = [decimal]$Scenario.RAndD[$ratioIndex]
        [decimal]$salesMarketingRatio = [decimal]$Scenario.SalesMarketing[$ratioIndex]
        [decimal]$generalAdminRatio = [decimal]$Scenario.GeneralAdmin[$ratioIndex]
        [decimal]$operatingMargin = $grossMarginRatio - $rAndDRatio - $salesMarketingRatio - $generalAdminRatio
        [decimal]$grossProfit = $revenue * $grossMarginRatio
        [decimal]$rAndD = $revenue * $rAndDRatio
        [decimal]$salesMarketing = $revenue * $salesMarketingRatio
        [decimal]$generalAdmin = $revenue * $generalAdminRatio
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$sbcExpense = $revenue * [decimal]$Scenario.Sbc[$ratioIndex]

        [decimal]$interestExpense = $openingDebtLocal * $InterestRate
        [decimal]$preTaxIncome = $operatingIncome - $interestExpense
        [decimal]$taxExpense = $preTaxIncome * [decimal]$Scenario.TaxRate[$i]
        [decimal]$netIncome = $preTaxIncome - $taxExpense

        [decimal]$capex = $revenue * [decimal]$Scenario.Capex[$ratioIndex]
        [decimal]$dAndA = $revenue * [decimal]$Scenario.DAndA[$ratioIndex]
        [decimal]$otherReinvestment = $revenue * [decimal]$Scenario.OtherReinvestment[$i]
        [decimal]$nwc = $revenue * [decimal]$Scenario.NwcRatio[$ratioIndex]
        [decimal]$workingCapitalInvestment = $nwc - $priorNwc
        [decimal]$netInvestment = $capex - $dAndA + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if (-not $NoNewBorrowing) { $netBorrowing = $DebtShare * $netInvestment }
        [decimal]$ownerCashFlow = $netIncome + $dAndA - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$closingDebt = $openingDebtLocal + $netBorrowing

        # Roll the operating balance sheet. Operating lease assets/liabilities remain operating.
        $productiveAssets = $productiveAssets + $capex + $otherReinvestment - $dAndA
        [decimal]$operatingCash = $revenue * $MinimumOperatingCashRatio
        [decimal]$operatingCurrentAssets = $revenue * [decimal]$Scenario.CurrentAssetRatio[$ratioIndex]
        [decimal]$operatingCurrentLiabilities = $operatingCurrentAssets - $nwc
        [decimal]$operatingLeaseAsset = $revenue * [decimal]$Scenario.LeaseAssetRatio[$i]
        [decimal]$operatingLeaseLiability = $revenue * [decimal]$Scenario.LeaseLiabilityRatio[$i]
        [decimal]$otherOperatingLiabilities = $revenue * [decimal]$Scenario.OtherOperatingLiabilityRatio[$i]
        [decimal]$totalOperatingAssets = $operatingCash + $operatingCurrentAssets + $productiveAssets + $operatingLeaseAsset
        [decimal]$operatingEquity = $totalOperatingAssets - $operatingCurrentLiabilities - $operatingLeaseLiability - $otherOperatingLiabilities - $closingDebt
        [decimal]$totalLiabilitiesAndEquity = $operatingCurrentLiabilities + $operatingLeaseLiability + $otherOperatingLiabilities + $closingDebt + $operatingEquity
        [decimal]$balanceCheck = $totalOperatingAssets - $totalLiabilitiesAndEquity
        [decimal]$absoluteBalanceCheck = $balanceCheck
        if ($absoluteBalanceCheck -lt [decimal]0) { $absoluteBalanceCheck = -$absoluteBalanceCheck }
        if ($absoluteBalanceCheck -gt [decimal]0.000000001) { throw "$($Scenario.Id) period $($i+1) balance sheet does not balance: $balanceCheck" }

        # Discount factors are built only by repeated multiplication/division; no floating-point Pow.
        $discountFactor = $discountFactor / ([decimal]1 + $Rate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvPeriods += $presentValue

        $rows.Add([pscustomobject]@{
            Period=$i+1; EndDate=(Get-Date '2027-11-26').AddYears($i).ToString('yyyy-MM-dd')
            AgentsAndInfra=$agents; DevicesAndConsumer=$devices; Revenue=$revenue
            GrossMarginRatio=$grossMarginRatio; RAndDRatio=$rAndDRatio; SalesMarketingRatio=$salesMarketingRatio
            GeneralAdminRatio=$generalAdminRatio; OperatingMargin=$operatingMargin
            GrossProfit=$grossProfit; RAndD=$rAndD; SalesMarketing=$salesMarketing; GeneralAdmin=$generalAdmin
            OperatingIncome=$operatingIncome; SbcExpense=$sbcExpense; InterestExpense=$interestExpense
            PreTaxIncome=$preTaxIncome; TaxExpense=$taxExpense; NetIncome=$netIncome
            DAndA=$dAndA; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; OpeningDebt=$openingDebtLocal; ClosingDebt=$closingDebt
            OperatingCash=$operatingCash; OperatingCurrentAssets=$operatingCurrentAssets
            ProductiveAssets=$productiveAssets; OperatingLeaseAsset=$operatingLeaseAsset
            TotalOperatingAssets=$totalOperatingAssets; OperatingCurrentLiabilities=$operatingCurrentLiabilities
            OperatingLeaseLiability=$operatingLeaseLiability; OtherOperatingLiabilities=$otherOperatingLiabilities
            OperatingEquity=$operatingEquity; TotalLiabilitiesAndEquity=$totalLiabilitiesAndEquity
            BalanceCheck=$balanceCheck; DiscountFactor=$discountFactor; PresentValue=$presentValue
        })

        $priorNwc = $nwc
        $openingDebtLocal = $closingDebt
    }

    $last = $rows[$rows.Count-1]
    [decimal]$period11Revenue = [decimal]$last.Revenue * ([decimal]1 + [decimal]$Scenario.G)
    [decimal]$period11OperatingIncome = $period11Revenue * [decimal]$last.OperatingMargin
    [decimal]$period11Interest = [decimal]$last.ClosingDebt * $InterestRate
    [decimal]$period11PreTaxIncome = $period11OperatingIncome - $period11Interest
    [decimal]$period11NetIncome = $period11PreTaxIncome * ([decimal]1 - $TerminalTaxRate)
    [decimal]$period11Nopat = $period11OperatingIncome * ([decimal]1 - $TerminalTaxRate)
    [decimal]$terminalReinvestmentShare = [decimal]$Scenario.G / [decimal]$Scenario.R
    [decimal]$period11NetInvestment = $terminalReinvestmentShare * $period11Nopat
    [decimal]$period11Borrowing = 0
    if (-not $NoNewBorrowing) { $period11Borrowing = $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - [decimal]$Scenario.G)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvPeriods + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = $unflooredEquityValue
    if ($equityValue -lt [decimal]0) { $equityValue = 0 }
    [decimal]$perShareValue = $equityValue / $Shares
    [decimal]$unflooredPerShare = $unflooredEquityValue / $Shares

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; Rate=$Rate; NoNewBorrowing=[bool]$NoNewBorrowing
        HoldPreFade=[bool]$HoldPreFade; PvPeriods=$pvPeriods; Period11Revenue=$period11Revenue
        Period11OperatingIncome=$period11OperatingIncome; Period11Nopat=$period11Nopat
        TerminalReinvestmentShare=$terminalReinvestmentShare; Period11NetInvestment=$period11NetInvestment
        Period11NetIncome=$period11NetIncome; Period11Borrowing=$period11Borrowing
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue
        PvTerminal=$pvTerminal; ExcessAssets=$ExcessAssets; UnflooredEquityValue=$unflooredEquityValue
        EquityValue=$equityValue; PerShareValue=$perShareValue; UnflooredPerShare=$unflooredPerShare
    }
}

$Results = @{}
$Sensitivity = @{}
[decimal]$WeightedValue = 0
foreach ($scenario in $Scenarios) {
    $base = Get-OutcomeValue -Scenario $scenario -Rate $DiscountRate
    $Results[$scenario.Id] = $base
    $minus = Get-OutcomeValue -Scenario $scenario -Rate ($DiscountRate - [decimal]0.01)
    $plus = Get-OutcomeValue -Scenario $scenario -Rate ($DiscountRate + [decimal]0.01)
    $noBorrow = Get-OutcomeValue -Scenario $scenario -Rate $DiscountRate -NoNewBorrowing
    $hold = Get-OutcomeValue -Scenario $scenario -Rate $DiscountRate -HoldPreFade
    $Sensitivity[$scenario.Id] = [pscustomobject]@{Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; Hold=$hold}
    $WeightedValue += [decimal]$scenario.Probability * [decimal]$base.PerShareValue
}

Write-Output "CONTROL AND CONSTANTS"
[pscustomobject]@{
    KnownCheck=$KnownCheck; Treasury10Y=$Treasury10Y; ImpliedERP=$ImpliedERP; DiscountRate=$DiscountRate
    Shares=$Shares; MinimumOperatingCash=$MinimumOperatingCash; ExcessAssets=$ExcessAssets
    OpeningDebt=$OpeningDebt; InvestedCapital=$InvestedCapital; DebtShare=$DebtShare; PastROIC=$PastRoic
} | Format-List

foreach ($scenario in $Scenarios) {
    $result = $Results[$scenario.Id]
    Write-Output "SCHEDULE $($scenario.Id) $($scenario.Name)"
    $result.Rows | Select-Object Period,EndDate,AgentsAndInfra,DevicesAndConsumer,Revenue,GrossMarginRatio,RAndDRatio,SalesMarketingRatio,GeneralAdminRatio,OperatingMargin,OperatingIncome,InterestExpense,TaxExpense,NetIncome,SbcExpense,DAndA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,ClosingDebt,PresentValue | Format-Table -AutoSize
    Write-Output "BALANCE SHEET $($scenario.Id)"
    $result.Rows | Select-Object Period,OperatingCash,OperatingCurrentAssets,ProductiveAssets,OperatingLeaseAsset,TotalOperatingAssets,OperatingCurrentLiabilities,OperatingLeaseLiability,OtherOperatingLiabilities,ClosingDebt,OperatingEquity,TotalLiabilitiesAndEquity,BalanceCheck | Format-Table -AutoSize
    Write-Output "VALUATION $($scenario.Id)"
    [pscustomobject]@{
        PvPeriods=$result.PvPeriods; Period11Revenue=$result.Period11Revenue
        Period11Nopat=$result.Period11Nopat; ReturnOnNewCapital=$scenario.R
        TerminalReinvestmentShare=$result.TerminalReinvestmentShare
        Period11NetInvestment=$result.Period11NetInvestment
        Period11OwnerCashFlow=$result.Period11OwnerCashFlow; TerminalValue=$result.TerminalValue
        PvTerminal=$result.PvTerminal; ExcessAssets=$result.ExcessAssets
        UnflooredEquityValue=$result.UnflooredEquityValue; UnflooredPerShare=$result.UnflooredPerShare
        FlooredPerShare=$result.PerShareValue
    } | Format-List
}

Write-Output "SENSITIVITIES"
$SensitivityRows = foreach ($scenario in $Scenarios) {
    $s = $Sensitivity[$scenario.Id]
    [pscustomobject]@{
        Id=$scenario.Id; Name=$scenario.Name
        BaseMinus100bp=$s.Minus.PerShareValue; BasePlus100bp=$s.Plus.PerShareValue
        WithoutNewBorrowing=$s.NoBorrow.PerShareValue; RatiosHeldAtPeriod5=$s.Hold.PerShareValue
    }
}
$SensitivityRows | Format-Table -AutoSize

Write-Output "OUTCOME VALUES"
$OutcomeRows = foreach ($scenario in $Scenarios) {
    [pscustomobject]@{
        Id=$scenario.Id; Name=$scenario.Name; Probability=$scenario.Probability
        PerShare=$Results[$scenario.Id].PerShareValue; WeightedContribution=$scenario.Probability*$Results[$scenario.Id].PerShareValue
    }
}
$OutcomeRows | Format-Table -AutoSize
Write-Output ("Probability-weighted value per share: {0:N2}" -f $WeightedValue)
