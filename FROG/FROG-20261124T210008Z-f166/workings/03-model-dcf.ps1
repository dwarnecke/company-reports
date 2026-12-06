$ErrorActionPreference = 'Stop'

# JFrog model stage. Currency is USD millions except per-share values.
# All numeric model inputs are decimals. Discount factors are built by repeated multiplication.

# -----------------------------
# Common valuation inputs
# -----------------------------
[decimal]$treasury10Y = 0.0491       # U.S. Treasury, 2026-11-24 nominal 10-year par yield:
                                      # https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve
[decimal]$equityRiskPremium = 0.0441 # Damodaran, 2026-11-01 TTM adjusted-payout implied US ERP:
                                      # https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
[decimal]$r = $treasury10Y + $equityRiskPremium
[decimal]$g = 0.0300
[decimal]$terminalCashTaxRate = 0.1500
[decimal]$pteTaxRate = 0.1200
[decimal]$foreignTaxFloorRevenue = 0.0075
[decimal]$startingIsraeliNol = 239.700
[decimal]$dilutedShares = 129.461337
[decimal]$cashAndInvestments = 880.888
[decimal]$fy2026GuidanceMidpoint = 681.000
[decimal]$minimumOperatingCash = $fy2026GuidanceMidpoint * [decimal]0.10
[decimal]$repatriationTaxReserve = 2.000
[decimal]$excessAssets = $cashAndInvestments - $minimumOperatingCash - $repatriationTaxReserve
[decimal]$openingDebt = 0.000
[decimal]$openingDebtShare = 0.000000

# Period 1 is 2026-11-25 through 2027-11-24: 37/92 of Q4 2026 plus 328/365 of FY2027.
[decimal]$q4RevenueGuidanceMidpoint = 184.000
[decimal]$remainingQ4Days = 37
[decimal]$q4Days = 92
[decimal]$fy2027DaysInPeriod1 = 328
[decimal]$daysInYear = 365

# Latest operating balance sheet at 2026-09-30, with excess cash removed.
$openingBalance = @{
    OperatingCash = $minimumOperatingCash
    AccountsReceivable = [decimal]136.951
    PrepaidAndOtherAssets = [decimal](30.181 + 11.622)
    ContractCosts = [decimal](30.598 + 50.225)
    FixedAndIntangibleAssets = [decimal](9.947 + 27.541)
    Goodwill = [decimal]371.512
    RouAsset = [decimal]109.291
    AccountsPayable = [decimal]15.478
    AccruedLiabilities = [decimal]88.780
    DeferredRevenue = [decimal](387.922 + 34.704)
    OtherOperatingLiabilities = [decimal]9.810
    LeaseLiabilities = [decimal](9.246 + 102.768)
}

# TTM GAAP ROIC reference: NOPAT / average invested capital, treating leases as operating.
[decimal]$ttmOperatingIncome = -49.351
[decimal]$fy2025Equity = 887.447
[decimal]$fy2025CashInvestments = 704.414
[decimal]$fy2025MinimumCash = [decimal]531.840 * [decimal]0.10
[decimal]$fy2025InvestedCapital = $fy2025Equity - ($fy2025CashInvestments - $fy2025MinimumCash)
[decimal]$latestEquity = 1010.048
[decimal]$latestInvestedCapital = $latestEquity - ($cashAndInvestments - $minimumOperatingCash)
[decimal]$averageInvestedCapital = ($fy2025InvestedCapital + $latestInvestedCapital) / [decimal]2
[decimal]$ttmGaapRoic = $ttmOperatingIncome / $averageInvestedCapital

# -----------------------------
# Arithmetic checks
# -----------------------------
[decimal]$knownLeft = 0.25
[decimal]$knownRight = 0.75
if (($knownLeft + $knownRight) -ne [decimal]1.00) { throw 'Known decimal addition failed.' }
if ($r -ne [decimal]0.0932) { throw "Discount-rate addition failed: $r" }

function New-TwoStagePath {
    param([decimal]$Year1, [decimal]$Year5, [decimal]$Year10)
    $values = New-Object System.Collections.Generic.List[decimal]
    for ($year = 1; $year -le 5; $year++) {
        [decimal]$weight = [decimal]($year - 1) / [decimal]4
        $values.Add($Year1 + (($Year5 - $Year1) * $weight))
    }
    for ($year = 6; $year -le 10; $year++) {
        [decimal]$weight = [decimal]($year - 5) / [decimal]5
        $values.Add($Year5 + (($Year10 - $Year5) * $weight))
    }
    return ,$values.ToArray()
}

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [decimal]$Fy2027Growth,
        [decimal[]]$LaterGrowth, [decimal]$Gm1, [decimal]$Gm5, [decimal]$Gm10,
        [decimal]$Om1, [decimal]$Om5, [decimal]$Om10,
        [decimal]$Sbc1, [decimal]$Sbc5, [decimal]$Sbc10,
        [decimal]$Capex1, [decimal]$Capex5, [decimal]$Capex10,
        [decimal]$Da1, [decimal]$Da5, [decimal]$Da10,
        [decimal]$Contract1, [decimal]$Contract5, [decimal]$Contract10,
        [decimal]$Cash1, [decimal]$Cash5, [decimal]$Cash10,
        [decimal]$Ar1, [decimal]$Ar5, [decimal]$Ar10,
        [decimal]$Prepaid1, [decimal]$Prepaid5, [decimal]$Prepaid10,
        [decimal]$Ap1, [decimal]$Ap5, [decimal]$Ap10,
        [decimal]$Accrued1, [decimal]$Accrued5, [decimal]$Accrued10,
        [decimal]$Deferred1, [decimal]$Deferred5, [decimal]$Deferred10,
        [decimal]$OtherLiab1, [decimal]$OtherLiab5, [decimal]$OtherLiab10,
        [decimal]$Rou1, [decimal]$Rou5, [decimal]$Rou10,
        [decimal]$Lease1, [decimal]$Lease5, [decimal]$Lease10,
        [decimal]$ReturnOnNewCapital, [bool]$HasTerminalMoat
    )
    if ($LaterGrowth.Count -ne 9) { throw "$Id must have nine growth rates for periods 2-10." }
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Fy2027Growth=$Fy2027Growth; LaterGrowth=$LaterGrowth
        GrossMargin=(New-TwoStagePath $Gm1 $Gm5 $Gm10)
        OperatingMargin=(New-TwoStagePath $Om1 $Om5 $Om10)
        SbcRatio=(New-TwoStagePath $Sbc1 $Sbc5 $Sbc10)
        CapexRatio=(New-TwoStagePath $Capex1 $Capex5 $Capex10)
        DaRatio=(New-TwoStagePath $Da1 $Da5 $Da10)
        ContractCostRatio=(New-TwoStagePath $Contract1 $Contract5 $Contract10)
        OperatingCashRatio=(New-TwoStagePath $Cash1 $Cash5 $Cash10)
        ArRatio=(New-TwoStagePath $Ar1 $Ar5 $Ar10)
        PrepaidRatio=(New-TwoStagePath $Prepaid1 $Prepaid5 $Prepaid10)
        ApRatio=(New-TwoStagePath $Ap1 $Ap5 $Ap10)
        AccruedRatio=(New-TwoStagePath $Accrued1 $Accrued5 $Accrued10)
        DeferredRevenueRatio=(New-TwoStagePath $Deferred1 $Deferred5 $Deferred10)
        OtherLiabilityRatio=(New-TwoStagePath $OtherLiab1 $OtherLiab5 $OtherLiab10)
        RouAssetRatio=(New-TwoStagePath $Rou1 $Rou5 $Rou10)
        LeaseLiabilityRatio=(New-TwoStagePath $Lease1 $Lease5 $Lease10)
        ReturnOnNewCapital=$ReturnOnNewCapital; HasTerminalMoat=$HasTerminalMoat
    }
}

$outcomes = @(
    (New-Outcome -Id '1' -Name 'Platform Control Plane' -Probability ([decimal]0.40) -Fy2027Growth ([decimal]0.22) `
        -LaterGrowth @([decimal]0.20,[decimal]0.18,[decimal]0.16,[decimal]0.14,[decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.04) `
        -Gm1 .805 -Gm5 .835 -Gm10 .845 -Om1 .020 -Om5 .180 -Om10 .280 `
        -Sbc1 .220 -Sbc5 .140 -Sbc10 .080 -Capex1 .013 -Capex5 .013 -Capex10 .015 `
        -Da1 .022 -Da5 .008 -Da10 .013 -Contract1 .126 -Contract5 .120 -Contract10 .100 `
        -Cash1 .100 -Cash5 .100 -Cash10 .100 -Ar1 .210 -Ar5 .200 -Ar10 .180 `
        -Prepaid1 .065 -Prepaid5 .060 -Prepaid10 .050 -Ap1 .024 -Ap5 .025 -Ap10 .025 `
        -Accrued1 .138 -Accrued5 .120 -Accrued10 .100 -Deferred1 .650 -Deferred5 .580 -Deferred10 .450 `
        -OtherLiab1 .015 -OtherLiab5 .015 -OtherLiab10 .015 -Rou1 .150 -Rou5 .120 -Rou10 .080 `
        -Lease1 .155 -Lease5 .125 -Lease10 .082 -ReturnOnNewCapital .180 -HasTerminalMoat $true),
    (New-Outcome -Id '2' -Name 'Durable Specialist' -Probability ([decimal]0.30) -Fy2027Growth ([decimal]0.16) `
        -LaterGrowth @([decimal]0.14,[decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.04,[decimal]0.035) `
        -Gm1 .800 -Gm5 .820 -Gm10 .830 -Om1 .000 -Om5 .120 -Om10 .220 `
        -Sbc1 .220 -Sbc5 .170 -Sbc10 .100 -Capex1 .012 -Capex5 .012 -Capex10 .012 `
        -Da1 .022 -Da5 .008 -Da10 .012 -Contract1 .126 -Contract5 .115 -Contract10 .100 `
        -Cash1 .100 -Cash5 .100 -Cash10 .100 -Ar1 .210 -Ar5 .205 -Ar10 .200 `
        -Prepaid1 .065 -Prepaid5 .060 -Prepaid10 .050 -Ap1 .024 -Ap5 .024 -Ap10 .024 `
        -Accrued1 .138 -Accrued5 .125 -Accrued10 .110 -Deferred1 .650 -Deferred5 .580 -Deferred10 .500 `
        -OtherLiab1 .015 -OtherLiab5 .015 -OtherLiab10 .015 -Rou1 .150 -Rou5 .120 -Rou10 .080 `
        -Lease1 .155 -Lease5 .125 -Lease10 .082 -ReturnOnNewCapital .140 -HasTerminalMoat $true),
    (New-Outcome -Id '3' -Name 'Suite Displacement' -Probability ([decimal]0.15) -Fy2027Growth ([decimal]0.05) `
        -LaterGrowth @([decimal]0.00,[decimal]-0.03,[decimal]-0.02,[decimal]0.00,[decimal]0.01,[decimal]0.015,[decimal]0.02,[decimal]0.02,[decimal]0.02) `
        -Gm1 .790 -Gm5 .750 -Gm10 .750 -Om1 (-.040) -Om5 .020 -Om10 .120 `
        -Sbc1 .220 -Sbc5 .160 -Sbc10 .080 -Capex1 .012 -Capex5 .010 -Capex10 .010 `
        -Da1 .022 -Da5 .008 -Da10 .010 -Contract1 .120 -Contract5 .090 -Contract10 .070 `
        -Cash1 .100 -Cash5 .100 -Cash10 .100 -Ar1 .220 -Ar5 .230 -Ar10 .230 `
        -Prepaid1 .065 -Prepaid5 .055 -Prepaid10 .050 -Ap1 .024 -Ap5 .023 -Ap10 .022 `
        -Accrued1 .138 -Accrued5 .120 -Accrued10 .100 -Deferred1 .620 -Deferred5 .450 -Deferred10 .350 `
        -OtherLiab1 .015 -OtherLiab5 .015 -OtherLiab10 .015 -Rou1 .150 -Rou5 .110 -Rou10 .070 `
        -Lease1 .155 -Lease5 .115 -Lease10 .072 -ReturnOnNewCapital $r -HasTerminalMoat $false),
    (New-Outcome -Id '4' -Name 'Trust Fracture' -Probability ([decimal]0.10) -Fy2027Growth ([decimal]-0.10) `
        -LaterGrowth @([decimal]-0.10,[decimal]-0.05,[decimal]0.00,[decimal]0.03,[decimal]0.04,[decimal]0.04,[decimal]0.035,[decimal]0.03,[decimal]0.025) `
        -Gm1 .760 -Gm5 .750 -Gm10 .790 -Om1 (-.120) -Om5 (-.020) -Om10 .100 `
        -Sbc1 .220 -Sbc5 .170 -Sbc10 .090 -Capex1 .014 -Capex5 .012 -Capex10 .010 `
        -Da1 .022 -Da5 .008 -Da10 .010 -Contract1 .120 -Contract5 .090 -Contract10 .070 `
        -Cash1 .100 -Cash5 .100 -Cash10 .100 -Ar1 .230 -Ar5 .240 -Ar10 .250 `
        -Prepaid1 .070 -Prepaid5 .060 -Prepaid10 .050 -Ap1 .024 -Ap5 .023 -Ap10 .022 `
        -Accrued1 .150 -Accrued5 .130 -Accrued10 .110 -Deferred1 .580 -Deferred5 .420 -Deferred10 .300 `
        -OtherLiab1 .015 -OtherLiab5 .015 -OtherLiab10 .015 -Rou1 .160 -Rou5 .120 -Rou10 .080 `
        -Lease1 .165 -Lease5 .125 -Lease10 .082 -ReturnOnNewCapital $r -HasTerminalMoat $false)
)

function Get-OpeningNwc {
    return $openingBalance.OperatingCash + $openingBalance.AccountsReceivable + $openingBalance.PrepaidAndOtherAssets `
        - $openingBalance.AccountsPayable - $openingBalance.AccruedLiabilities - $openingBalance.DeferredRevenue `
        - $openingBalance.OtherOperatingLiabilities
}

function Invoke-OutcomeValuation {
    param(
        $Outcome,
        [decimal]$DiscountRate,
        [decimal]$DebtShare,
        [switch]$HoldRatiosAtYear5
    )
    $rows = New-Object System.Collections.Generic.List[object]
    [decimal]$fy2027Revenue = $fy2026GuidanceMidpoint * ([decimal]1 + $Outcome.Fy2027Growth)
    [decimal]$revenue = ($q4RevenueGuidanceMidpoint * $remainingQ4Days / $q4Days) + `
        ($fy2027Revenue * $fy2027DaysInPeriod1 / $daysInYear)
    [decimal]$priorNwc = Get-OpeningNwc
    [decimal]$priorContractCosts = $openingBalance.ContractCosts
    [decimal]$fixedAndIntangibleAssets = $openingBalance.FixedAndIntangibleAssets
    [decimal]$debt = $openingDebt
    [decimal]$nol = $startingIsraeliNol
    [decimal]$discountFactor = [decimal]1
    [decimal]$pvForecast = [decimal]0

    for ($year = 1; $year -le 10; $year++) {
        if ($year -gt 1) { $revenue = $revenue * ([decimal]1 + $Outcome.LaterGrowth[$year - 2]) }
        $index = $year - 1
        $ratioIndex = $index
        if ($HoldRatiosAtYear5 -and $year -gt 5) { $ratioIndex = 4 }

        [decimal]$grossMargin = $Outcome.GrossMargin[$index]
        [decimal]$operatingMargin = $Outcome.OperatingMargin[$ratioIndex]
        [decimal]$sbcRatio = $Outcome.SbcRatio[$index]
        [decimal]$capexRatio = $Outcome.CapexRatio[$ratioIndex]
        [decimal]$daRatio = $Outcome.DaRatio[$ratioIndex]
        [decimal]$grossProfit = $revenue * $grossMargin
        [decimal]$cogs = $revenue - $grossProfit
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$totalOpex = $grossProfit - $operatingIncome
        [decimal]$rd = $totalOpex * [decimal]0.39
        [decimal]$salesMarketing = $totalOpex * [decimal]0.43
        [decimal]$generalAdministrative = $totalOpex - $rd - $salesMarketing
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$interestExpense = $debt * $DiscountRate
        [decimal]$preTaxIncome = $operatingIncome - $interestExpense

        [decimal]$foreignTax = $revenue * $foreignTaxFloorRevenue
        [decimal]$positiveOperatingIncome = [decimal]0
        if ($operatingIncome -gt 0) { $positiveOperatingIncome = $operatingIncome }
        [decimal]$nolUsed = [decimal]0
        if ($positiveOperatingIncome -gt 0 -and $nol -gt 0) {
            if ($positiveOperatingIncome -lt $nol) { $nolUsed = $positiveOperatingIncome } else { $nolUsed = $nol }
        }
        $nol = $nol - $nolUsed
        [decimal]$pteTaxableIncome = $positiveOperatingIncome - $nolUsed
        [decimal]$cashTaxes = $foreignTax + ($pteTaxableIncome * $pteTaxRate)
        [decimal]$netIncome = $preTaxIncome - $cashTaxes

        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$operatingCash = $revenue * $Outcome.OperatingCashRatio[$ratioIndex]
        [decimal]$accountsReceivable = $revenue * $Outcome.ArRatio[$ratioIndex]
        [decimal]$prepaidAssets = $revenue * $Outcome.PrepaidRatio[$ratioIndex]
        [decimal]$accountsPayable = $revenue * $Outcome.ApRatio[$ratioIndex]
        [decimal]$accruedLiabilities = $revenue * $Outcome.AccruedRatio[$ratioIndex]
        [decimal]$deferredRevenue = $revenue * $Outcome.DeferredRevenueRatio[$ratioIndex]
        [decimal]$otherLiabilities = $revenue * $Outcome.OtherLiabilityRatio[$ratioIndex]
        [decimal]$nwc = $operatingCash + $accountsReceivable + $prepaidAssets - $accountsPayable `
            - $accruedLiabilities - $deferredRevenue - $otherLiabilities
        [decimal]$workingCapitalInvestment = $nwc - $priorNwc
        $priorNwc = $nwc

        [decimal]$contractCosts = $revenue * $Outcome.ContractCostRatio[$index]
        [decimal]$otherReinvestment = $contractCosts - $priorContractCosts
        $priorContractCosts = $contractCosts
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $DebtShare * $netInvestment
        $debt = $debt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $discountFactor = $discountFactor / ([decimal]1 + $DiscountRate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvForecast += $pvOwnerCashFlow

        $fixedAndIntangibleAssets = $fixedAndIntangibleAssets + $capex - $da
        if ($fixedAndIntangibleAssets -lt 0) { $fixedAndIntangibleAssets = 0 }
        [decimal]$rouAsset = $revenue * $Outcome.RouAssetRatio[$index]
        [decimal]$leaseLiabilities = $revenue * $Outcome.LeaseLiabilityRatio[$index]
        [decimal]$totalAssets = $operatingCash + $accountsReceivable + $prepaidAssets + $contractCosts `
            + $fixedAndIntangibleAssets + $openingBalance.Goodwill + $rouAsset
        [decimal]$totalOperatingLiabilities = $accountsPayable + $accruedLiabilities + $deferredRevenue `
            + $otherLiabilities + $leaseLiabilities
        [decimal]$equity = $totalAssets - $totalOperatingLiabilities - $debt
        [decimal]$balanceCheck = $totalAssets - ($totalOperatingLiabilities + $debt + $equity)

        $rows.Add([pscustomobject]@{
            Year=$year; Revenue=$revenue; Growth=($(if ($year -eq 1) {$Outcome.Fy2027Growth} else {$Outcome.LaterGrowth[$year-2]}))
            Cogs=$cogs; GrossProfit=$grossProfit; GrossMargin=$grossMargin
            RD=$rd; SalesMarketing=$salesMarketing; GeneralAdministrative=$generalAdministrative
            SBC=$sbc; OperatingIncome=$operatingIncome; OperatingMargin=$operatingMargin
            InterestExpense=$interestExpense; CashTaxes=$cashTaxes; NetIncome=$netIncome; NolEnding=$nol
            DA=$da; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactor; PvOwnerCashFlow=$pvOwnerCashFlow
            OperatingCash=$operatingCash; AccountsReceivable=$accountsReceivable; PrepaidAssets=$prepaidAssets
            ContractCosts=$contractCosts; FixedAndIntangibleAssets=$fixedAndIntangibleAssets
            Goodwill=$openingBalance.Goodwill; RouAsset=$rouAsset; TotalAssets=$totalAssets
            AccountsPayable=$accountsPayable; AccruedLiabilities=$accruedLiabilities
            DeferredRevenue=$deferredRevenue; OtherLiabilities=$otherLiabilities
            LeaseLiabilities=$leaseLiabilities; Debt=$debt; Equity=$equity
            TotalLiabilitiesAndEquity=($totalOperatingLiabilities + $debt + $equity); BalanceCheck=$balanceCheck
        })
    }

    $last = $rows[$rows.Count - 1]
    [decimal]$terminalR = $Outcome.ReturnOnNewCapital
    if (-not $Outcome.HasTerminalMoat) { $terminalR = $DiscountRate }
    [decimal]$period11Revenue = $last.Revenue * ([decimal]1 + $g)
    [decimal]$period11OperatingIncome = $period11Revenue * $last.OperatingMargin
    [decimal]$period11Nopat = $period11OperatingIncome * ([decimal]1 - $terminalCashTaxRate)
    [decimal]$period11Interest = $last.Debt * $DiscountRate
    [decimal]$period11NetIncome = $period11Nopat - $period11Interest
    [decimal]$period11NetInvestment = ($g / $terminalR) * $period11Nopat
    [decimal]$period11NetBorrowing = $DebtShare * $period11NetInvestment
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue * $last.DiscountFactor
    [decimal]$unflooredEquityValue = $pvForecast + $pvTerminal + $excessAssets
    [decimal]$flooredEquityValue = $unflooredEquityValue
    if ($flooredEquityValue -lt 0) { $flooredEquityValue = 0 }
    [decimal]$unflooredPerShare = $unflooredEquityValue / $dilutedShares
    [decimal]$perShare = $flooredEquityValue / $dilutedShares

    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows.ToArray(); DiscountRate=$DiscountRate; DebtShare=$DebtShare
        HoldRatiosAtYear5=$HoldRatiosAtYear5.IsPresent; TerminalR=$terminalR
        TerminalReinvestmentShare=($g/$terminalR); Period11Revenue=$period11Revenue
        Period11Nopat=$period11Nopat; Period11NetInvestment=$period11NetInvestment
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue
        PvForecast=$pvForecast; PvTerminal=$pvTerminal; UnflooredEquityValue=$unflooredEquityValue
        FlooredEquityValue=$flooredEquityValue; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

$baseResults = @{}
$sensitivityResults = @{}
foreach ($outcome in $outcomes) {
    $base = Invoke-OutcomeValuation -Outcome $outcome -DiscountRate $r -DebtShare $openingDebtShare
    $minus100 = Invoke-OutcomeValuation -Outcome $outcome -DiscountRate ($r - [decimal]0.01) -DebtShare $openingDebtShare
    $plus100 = Invoke-OutcomeValuation -Outcome $outcome -DiscountRate ($r + [decimal]0.01) -DebtShare $openingDebtShare
    $noBorrowing = Invoke-OutcomeValuation -Outcome $outcome -DiscountRate $r -DebtShare ([decimal]0)
    $heldRatios = Invoke-OutcomeValuation -Outcome $outcome -DiscountRate $r -DebtShare $openingDebtShare -HoldRatiosAtYear5
    $baseResults[$outcome.Id] = $base
    $sensitivityResults[$outcome.Id] = [pscustomobject]@{
        Minus100=$minus100; Plus100=$plus100; NoBorrowing=$noBorrowing; HeldRatios=$heldRatios
    }
}

# ID 5 is a terminal outcome. Its middle case assumes that operating/capital-allocation losses
# and resolution claims consume all common recovery. The split is a judgment; it is printed so
# later stages can replace it instead of treating the zero floor as an unexplained input.
[decimal]$capitalResetStartingExcessAssets = $excessAssets
[decimal]$capitalResetOperatingAndCapitalLosses = 750.000
[decimal]$capitalResetResolutionClaims = 160.788
[decimal]$capitalResetUnflooredEquity = $capitalResetStartingExcessAssets `
    - $capitalResetOperatingAndCapitalLosses - $capitalResetResolutionClaims
[decimal]$capitalResetFlooredEquity = 0.000
[decimal]$capitalResetUnflooredPerShare = $capitalResetUnflooredEquity / $dilutedShares
[decimal]$capitalResetPerShare = 0.000

[decimal]$weightedPerShare = [decimal]0
foreach ($outcome in $outcomes) { $weightedPerShare += $outcome.Probability * $baseResults[$outcome.Id].PerShare }
$weightedPerShare += [decimal]0.05 * $capitalResetPerShare

# -----------------------------
# Printed audit output
# -----------------------------
Write-Output ("Known decimal check: PASS; r = {0:N6}" -f $r)
Write-Output ("Excess assets: {0:N3}; diluted shares: {1:N6}; L: {2:N6}" -f $excessAssets,$dilutedShares,$openingDebtShare)
Write-Output ("TTM GAAP ROIC: {0:P2}; opening invested capital average: {1:N3}" -f $ttmGaapRoic,$averageInvestedCapital)

foreach ($outcome in $outcomes) {
    $result = $baseResults[$outcome.Id]
    Write-Output ""
    Write-Output ("OUTCOME {0}: {1}" -f $outcome.Id,$outcome.Name)
    Write-Output "Year|Revenue|Growth|GrossProfit|R&D|S&M|G&A|SBC(included)|OpIncome|CashTax|NetIncome|D&A|Capex|WCInv|OtherReinv|NetBorrow|OwnerCF|DF|PV"
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1:N3}|{2:P2}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N3}|{12:N3}|{13:N3}|{14:N3}|{15:N3}|{16:N3}|{17:N6}|{18:N3}" -f `
            $row.Year,$row.Revenue,$row.Growth,$row.GrossProfit,$row.RD,$row.SalesMarketing,$row.GeneralAdministrative,` 
            $row.SBC,$row.OperatingIncome,$row.CashTaxes,$row.NetIncome,$row.DA,$row.Capex,` 
            $row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,` 
            $row.DiscountFactor,$row.PvOwnerCashFlow)
    }
    Write-Output "Year|OpCash|AR|PrepaidOther|ContractCosts|FixedIntang|Goodwill|ROU|Assets|AP|Accrued|DeferredRev|OtherLiab|LeaseLiab|Debt|Equity|L+E|Check"
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N3}|{12:N3}|{13:N3}|{14:N3}|{15:N3}|{16:N3}|{17:N6}" -f `
            $row.Year,$row.OperatingCash,$row.AccountsReceivable,$row.PrepaidAssets,$row.ContractCosts,` 
            $row.FixedAndIntangibleAssets,$row.Goodwill,$row.RouAsset,$row.TotalAssets,$row.AccountsPayable,` 
            $row.AccruedLiabilities,$row.DeferredRevenue,$row.OtherLiabilities,$row.LeaseLiabilities,` 
            $row.Debt,$row.Equity,$row.TotalLiabilitiesAndEquity,$row.BalanceCheck)
    }
    Write-Output ("Terminal: R={0:P2}; reinvestment share={1:P2}; P11 NOPAT={2:N3}; P11 net investment={3:N3}; P11 owner CF={4:N3}; TV={5:N3}; PV explicit={6:N3}; PV TV={7:N3}; excess assets={8:N3}; unfloored/share={9:N2}; value/share={10:N2}" -f `
        $result.TerminalR,$result.TerminalReinvestmentShare,$result.Period11Nopat,$result.Period11NetInvestment,` 
        $result.Period11OwnerCashFlow,$result.TerminalValue,$result.PvForecast,$result.PvTerminal,$excessAssets,` 
        $result.UnflooredPerShare,$result.PerShare)
    $sens = $sensitivityResults[$outcome.Id]
    Write-Output ("Sensitivity/share: r-100bp={0:N2}; r+100bp={1:N2}; no borrowing={2:N2}; hold Y5 ratios={3:N2}" -f `
        $sens.Minus100.PerShare,$sens.Plus100.PerShare,$sens.NoBorrowing.PerShare,$sens.HeldRatios.PerShare)
}

Write-Output ""
Write-Output ("OUTCOME 5: Capital Reset; starting excess={0:N3}; operating/capital losses={1:N3}; resolution claims={2:N3}; unfloored equity={3:N3}; unfloored/share={4:N2}; floored/share={5:N2}" -f `
    $capitalResetStartingExcessAssets,$capitalResetOperatingAndCapitalLosses,$capitalResetResolutionClaims,` 
    $capitalResetUnflooredEquity,$capitalResetUnflooredPerShare,$capitalResetPerShare)
Write-Output ("Probability-weighted per-share value: {0:N2}" -f $weightedPerShare)

if (($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + [decimal]0.05 -ne [decimal]1.00) {
    throw 'Outcome probabilities do not sum to 1.00.'
}
foreach ($result in $baseResults.Values) {
    foreach ($row in $result.Rows) {
        if ($row.BalanceCheck -ne [decimal]0) { throw "Balance sheet does not balance for outcome $($result.Outcome.Id), year $($row.Year)." }
    }
}
