# Microsoft refute-stage independent recomputation.
# Monetary inputs are USD billions except per-share amounts and where noted.
# All numeric work uses [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# --------------------------- inputs ---------------------------
[decimal]$Treasury10Y = 0.0485
[decimal]$ImpliedErp = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedErp
[decimal]$Shares = 7.446
[decimal]$TaxRate = 0.20
[decimal]$InterestRate = 0.05
[decimal]$MinimumCashRatio = 0.02

# Reported fiscal-year and quarter inputs, USD billions.
[decimal]$Fy26Revenue = 331.839
[decimal]$Q1Fy27Revenue = 92.279
[decimal]$Q1Fy26Revenue = 77.673
[decimal]$Fy26OperatingIncome = 155.237
[decimal]$Q1Fy27OperatingIncome = 45.915
[decimal]$Q1Fy26OperatingIncome = 37.961
[decimal]$Fy26NetIncome = 133.749
[decimal]$Q1Fy27NetIncome = 36.629
[decimal]$Q1Fy26NetIncome = 27.747
[decimal]$Fy26OpenAiImpact = 4.963
[decimal]$Q1Fy27OpenAiImpact = 0.207
[decimal]$Q1Fy26OpenAiImpact = -3.086

# Reported reinvestment and cash-flow inputs used for the independent TTM bridge.
[decimal]$Fy26Depreciation = 34.300
[decimal]$Q1Fy27Depreciation = 11.100
[decimal]$Q1Fy26Depreciation = 7.100
[decimal]$Fy26Amortization = 4.700
[decimal]$Q1Fy27Amortization = 1.000
[decimal]$Q1Fy26Amortization = 1.500
[decimal]$Fy26Sbc = 12.405
[decimal]$Q1Fy27Sbc = 3.134
[decimal]$Q1Fy26Sbc = 2.983
[decimal]$Fy26CashCapex = 115.948
[decimal]$Q1Fy27CashCapex = 39.367
[decimal]$Q1Fy26CashCapex = 19.394
[decimal]$Fy26FinanceLeaseAdditions = 24.608
[decimal]$Q1Fy27FinanceLeaseAdditions = 5.192
[decimal]$Q1Fy26FinanceLeaseAdditions = 9.147
[decimal]$Fy26Acquisitions = 1.743
[decimal]$Q1Fy27Acquisitions = 0.397
[decimal]$Q1Fy26Acquisitions = 0.578
[decimal]$Fy26OtherInvesting = 19.861
[decimal]$Q1Fy27OtherInvesting = 12.949
[decimal]$Q1Fy26OtherInvesting = 6.209
[decimal[]]$Fy26NwcCashComponents = @(-12.737,-0.461,-2.627,5.268,9.361,6.847)
[decimal[]]$Q1Fy27NwcCashComponents = @(17.104,-0.436,-1.903,0.525,-5.942,-4.528)
[decimal[]]$Q1Fy26NwcCashComponents = @(16.490,-0.192,-1.162,-0.614,-5.418,-5.507)

# Recast segment inputs: FY26 + Q1 FY27 - Q1 FY26.
[decimal]$Fy26AgentsRevenue = 268.127
[decimal]$Fy26AzureRevenue = 101.938
[decimal]$Q1Fy27AgentsRevenue = 76.795
[decimal]$Q1Fy26AgentsRevenue = 61.672
[decimal]$Fy26DevicesRevenue = 63.712
[decimal]$Q1Fy27DevicesRevenue = 15.484
[decimal]$Q1Fy26DevicesRevenue = 16.001
[decimal]$Fy26AgentsCost = 81.417
[decimal]$Q1Fy27AgentsCost = 23.887
[decimal]$Q1Fy26AgentsCost = 17.701
[decimal]$Fy26DevicesCost = 24.957
[decimal]$Q1Fy27DevicesCost = 5.833
[decimal]$Q1Fy26DevicesCost = 6.342
[decimal]$Fy26AgentsOpex = 50.345
[decimal]$Q1Fy27AgentsOpex = 12.350
[decimal]$Q1Fy26AgentsOpex = 11.253
[decimal]$Fy26DevicesOpex = 19.883
[decimal]$Q1Fy27DevicesOpex = 4.294
[decimal]$Q1Fy26DevicesOpex = 4.416

# Latest balance sheet and excess assets.
[decimal]$CashAndShortInvestments = 64.509
[decimal]$EquityAndOtherInvestments = 37.808
[decimal]$RestrictedSupplierInvestments = 12.600
[decimal]$SeniorDebt = 35.481
[decimal]$FinanceLeaseDebt = 70.973
[decimal]$BookEquity = 470.509
[decimal]$OpeningOperatingCurrentAssets = 121.628
[decimal]$OpeningOperatingCurrentLiabilities = 135.367
[decimal]$OpeningProductiveAssets = 537.880

# November 4, 2026 debt offering after the latest balance sheet and before valuation.
[decimal]$NewNotePrincipal = 25.000000
[decimal]$NewNoteCashProceedsBeforeExpenses = 24.911915
# Prospectus pro-forma total debt: $60.358bn as adjusted less $35.481bn actual.
# Because the table reflects issuance but not use of proceeds, the same $24.877bn
# is the best disclosed net-cash proxy after discount and issuance costs.
[decimal]$NewNoteDebtCarryingValue = 24.877000
[decimal]$NewNoteNetCashProceeds = 24.877000

# The model-stage values used only as comparison controls.
$ModeledValues = @{ O1=[decimal]455.38023994696120612716248656; O2=[decimal]288.8893943298306182254635643; O3=[decimal]175.53623190339521803383889645; O4=[decimal]234.73718161377167635053075737 }
$ModeledSensitivity = @{
    O1=@([decimal]561.62720439514368811790080927,[decimal]381.0236292234356797690215816,[decimal]433.1833045095638881960652998,[decimal]436.0412428688263509807053459)
    O2=@([decimal]348.97127198748557624532002271,[decimal]245.59575840372072855240491119,[decimal]268.55017441671475683388568039,[decimal]278.11446253391226162767636381)
    O3=@([decimal]204.71950886968767479570998435,[decimal]153.86891437020271424582748403,[decimal]166.17393553566446918440454225,[decimal]164.52438634965201867358411103)
    O4=@([decimal]280.48353354784076290265956029,[decimal]201.6742684137246311109129282,[decimal]218.30437854089023531543551757,[decimal]227.55415639025147448157505463)
}

function D([object[]]$Values) {
    [decimal[]]$Result = @()
    foreach ($Value in $Values) { $Result += [decimal]$Value }
    return $Result
}

# The stated model drivers are inputs to be audited, not imported model outputs.
$Cases = @(
    [pscustomobject]@{
        Id='O1'; Name='Stack Compounds'; P=[decimal]0.40; P1A=[decimal]351.2; P1D=[decimal]60.8
        AG=(D @(0,0.17,0.15,0.13,0.11,0.09,0.08,0.07,0.06,0.05)); DG=(D @(0,0.04,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03))
        GM=(D @(0.668,0.666,0.665,0.666,0.668,0.670,0.672,0.673,0.674,0.675)); RD=(D @(0.100,0.099,0.098,0.097,0.096,0.095,0.094,0.093,0.092,0.091)); SM=(D @(0.072,0.070,0.068,0.067,0.066,0.065,0.064,0.063,0.062,0.061)); GA=(D @(0.020,0.020,0.019,0.019,0.019,0.018,0.018,0.018,0.018,0.018))
        SBC=(D @(0.035,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.026)); Capex=(D @(0.420,0.400,0.360,0.310,0.270,0.240,0.220,0.200,0.185,0.175)); DA=(D @(0.150,0.170,0.180,0.180,0.170,0.155,0.140,0.125,0.115,0.105)); Other=(D @(0.060,0.040,0.030,0.020,0.015,0.012,0.010,0.009,0.008,0.008)); CA=(D @(0.340,0.330,0.320,0.310,0.300,0.290,0.285,0.280,0.275,0.270)); NWC=(D @(-0.045,-0.050,-0.052,-0.053,-0.053,-0.052,-0.051,-0.050,-0.050,-0.050))
        LA=(D @(0.100,0.120,0.140,0.150,0.150,0.145,0.140,0.135,0.125,0.120)); LL=(D @(0.092,0.110,0.130,0.140,0.140,0.135,0.130,0.125,0.115,0.110)); OL=(D @(0.110,0.105,0.100,0.095,0.090,0.087,0.085,0.082,0.081,0.080)); G=[decimal]0.035; NewR=[decimal]0.180
    },
    [pscustomobject]@{
        Id='O2'; Name='Compute Utility'; P=[decimal]0.30; P1A=[decimal]342; P1D=[decimal]60.5
        AG=(D @(0,0.13,0.11,0.09,0.075,0.06,0.05,0.045,0.04,0.035)); DG=(D @(0,0.03,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025))
        GM=(D @(0.660,0.650,0.645,0.642,0.640,0.638,0.637,0.636,0.635,0.635)); RD=(D @(0.102,0.102,0.101,0.100,0.099,0.098,0.097,0.096,0.095,0.095)); SM=(D @(0.073,0.073,0.072,0.071,0.070,0.069,0.068,0.067,0.066,0.065)); GA=(D @(0.021,0.021,0.020,0.020,0.020,0.020,0.020,0.019,0.019,0.019))
        SBC=(D @(0.035,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.028,0.028)); Capex=(D @(0.430,0.430,0.400,0.360,0.320,0.280,0.250,0.220,0.200,0.190)); DA=(D @(0.150,0.175,0.190,0.200,0.200,0.190,0.170,0.150,0.130,0.110)); Other=(D @(0.070,0.050,0.040,0.030,0.025,0.020,0.018,0.015,0.013,0.012)); CA=(D @(0.340,0.335,0.330,0.325,0.320,0.315,0.310,0.305,0.300,0.295)); NWC=(D @(-0.042,-0.045,-0.047,-0.048,-0.048,-0.048,-0.048,-0.048,-0.048,-0.048))
        LA=(D @(0.100,0.130,0.160,0.170,0.170,0.170,0.165,0.160,0.155,0.150)); LL=(D @(0.092,0.120,0.150,0.160,0.160,0.160,0.155,0.150,0.145,0.140)); OL=(D @(0.110,0.108,0.105,0.102,0.100,0.098,0.096,0.094,0.092,0.090)); G=[decimal]0.030; NewR=[decimal]0.120
    },
    [pscustomobject]@{
        Id='O3'; Name='Agent Displacement'; P=[decimal]0.15; P1A=[decimal]337; P1D=[decimal]60
        AG=(D @(0,0.05,0,-0.03,-0.02,0,0.01,0.02,0.025,0.03)); DG=(D @(0,0,-0.02,-0.02,-0.01,0,0.01,0.02,0.025,0.03))
        GM=(D @(0.655,0.635,0.615,0.595,0.585,0.580,0.580,0.582,0.585,0.590)); RD=(D @(0.105,0.110,0.115,0.120,0.120,0.115,0.110,0.105,0.100,0.095)); SM=(D @(0.080,0.085,0.090,0.095,0.095,0.090,0.085,0.080,0.075,0.070)); GA=(D @(0.022,0.023,0.025,0.026,0.026,0.025,0.024,0.023,0.022,0.021))
        SBC=(D @(0.038,0.038,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.030)); Capex=(D @(0.390,0.320,0.230,0.170,0.130,0.110,0.110,0.120,0.130,0.135)); DA=(D @(0.150,0.170,0.180,0.170,0.150,0.120,0.100,0.085,0.075,0.070)); Other=(D @(0.050,0.030,0.020,0.015,0.012,0.012,0.012,0.012,0.012,0.012)); CA=(D @(0.340,0.335,0.330,0.320,0.310,0.305,0.300,0.295,0.292,0.290)); NWC=(D @(-0.035,-0.025,-0.015,-0.005,0,0.005,0.007,0.008,0.009,0.010))
        LA=(D @(0.100,0.120,0.130,0.130,0.120,0.110,0.100,0.090,0.085,0.080)); LL=(D @(0.092,0.110,0.120,0.120,0.110,0.100,0.090,0.080,0.075,0.070)); OL=(D @(0.110,0.105,0.100,0.095,0.090,0.087,0.085,0.082,0.081,0.080)); G=[decimal]0.025; NewR=[decimal]0.105
    },
    [pscustomobject]@{
        Id='O4'; Name='Regulated Access'; P=[decimal]0.15; P1A=[decimal]339; P1D=[decimal]60
        AG=(D @(0,0.08,0.06,0.04,0.03,0.03,0.03,0.03,0.03,0.03)); DG=(D @(0,0.01,0.01,0.01,0.01,0.02,0.02,0.025,0.025,0.03))
        GM=(D @(0.658,0.648,0.640,0.635,0.632,0.632,0.633,0.634,0.635,0.635)); RD=(D @(0.103,0.103,0.102,0.101,0.100,0.099,0.098,0.097,0.096,0.095)); SM=(D @(0.078,0.078,0.077,0.076,0.075,0.074,0.073,0.072,0.070,0.068)); GA=(D @(0.023,0.023,0.022,0.022,0.022,0.021,0.021,0.021,0.020,0.020))
        SBC=(D @(0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030,0.029,0.029)); Capex=(D @(0.400,0.370,0.320,0.280,0.250,0.220,0.200,0.190,0.180,0.175)); DA=(D @(0.150,0.170,0.180,0.180,0.170,0.150,0.130,0.110,0.100,0.090)); Other=(D @(0.055,0.040,0.030,0.025,0.020,0.018,0.015,0.014,0.013,0.013)); CA=(D @(0.340,0.335,0.330,0.320,0.315,0.310,0.305,0.300,0.295,0.290)); NWC=(D @(-0.038,-0.033,-0.028,-0.024,-0.021,-0.020,-0.020,-0.020,-0.020,-0.020))
        LA=(D @(0.100,0.120,0.140,0.150,0.150,0.145,0.135,0.125,0.115,0.110)); LL=(D @(0.092,0.110,0.130,0.140,0.140,0.135,0.125,0.115,0.105,0.100)); OL=(D @(0.110,0.108,0.105,0.102,0.100,0.098,0.096,0.094,0.092,0.090)); G=[decimal]0.030; NewR=[decimal]0.110
    }
)

# ------------------------- controls ---------------------------
[decimal]$Known = [decimal]100 / [decimal]4
if ($Known -ne [decimal]25) { throw 'Known decimal calculation failed.' }
if ($R -ne [decimal]0.0926) { throw "Discount-rate addition failed: $R" }

function Bridge([decimal]$Year,[decimal]$Current,[decimal]$Prior) { return $Year + $Current - $Prior }
function Sum-Decimal([decimal[]]$Values) {
    [decimal]$Total = 0
    foreach ($Value in $Values) { $Total += $Value }
    return $Total
}

[decimal]$TtmRevenue = Bridge $Fy26Revenue $Q1Fy27Revenue $Q1Fy26Revenue
[decimal]$TtmOperatingIncome = Bridge $Fy26OperatingIncome $Q1Fy27OperatingIncome $Q1Fy26OperatingIncome
[decimal]$TtmGaapNetIncome = Bridge $Fy26NetIncome $Q1Fy27NetIncome $Q1Fy26NetIncome
[decimal]$TtmOpenAiImpact = Bridge $Fy26OpenAiImpact $Q1Fy27OpenAiImpact $Q1Fy26OpenAiImpact
[decimal]$TtmNormalizedNetIncome = $TtmGaapNetIncome - $TtmOpenAiImpact
[decimal]$TtmDa = (Bridge $Fy26Depreciation $Q1Fy27Depreciation $Q1Fy26Depreciation) + (Bridge $Fy26Amortization $Q1Fy27Amortization $Q1Fy26Amortization)
[decimal]$TtmSbc = Bridge $Fy26Sbc $Q1Fy27Sbc $Q1Fy26Sbc
[decimal]$TtmCashCapex = Bridge $Fy26CashCapex $Q1Fy27CashCapex $Q1Fy26CashCapex
[decimal]$TtmFinanceLeaseAdditions = Bridge $Fy26FinanceLeaseAdditions $Q1Fy27FinanceLeaseAdditions $Q1Fy26FinanceLeaseAdditions
[decimal]$TtmInfrastructureAdditions = $TtmCashCapex + $TtmFinanceLeaseAdditions
[decimal]$TtmAcquisitions = Bridge $Fy26Acquisitions $Q1Fy27Acquisitions $Q1Fy26Acquisitions
[decimal]$TtmOtherInvesting = Bridge $Fy26OtherInvesting $Q1Fy27OtherInvesting $Q1Fy26OtherInvesting
[decimal]$Fy26NwcInvestment = -(Sum-Decimal $Fy26NwcCashComponents)
[decimal]$Q1Fy27NwcInvestment = -(Sum-Decimal $Q1Fy27NwcCashComponents)
[decimal]$Q1Fy26NwcInvestment = -(Sum-Decimal $Q1Fy26NwcCashComponents)
[decimal]$TtmNwcInvestment = Bridge $Fy26NwcInvestment $Q1Fy27NwcInvestment $Q1Fy26NwcInvestment

[decimal]$TtmAgentsRevenue = Bridge $Fy26AgentsRevenue $Q1Fy27AgentsRevenue $Q1Fy26AgentsRevenue
[decimal]$TtmDevicesRevenue = Bridge $Fy26DevicesRevenue $Q1Fy27DevicesRevenue $Q1Fy26DevicesRevenue
[decimal]$TtmAgentsCost = Bridge $Fy26AgentsCost $Q1Fy27AgentsCost $Q1Fy26AgentsCost
[decimal]$TtmDevicesCost = Bridge $Fy26DevicesCost $Q1Fy27DevicesCost $Q1Fy26DevicesCost
[decimal]$TtmAgentsOpex = Bridge $Fy26AgentsOpex $Q1Fy27AgentsOpex $Q1Fy26AgentsOpex
[decimal]$TtmDevicesOpex = Bridge $Fy26DevicesOpex $Q1Fy27DevicesOpex $Q1Fy26DevicesOpex
[decimal]$TtmAgentsOperatingIncome = $TtmAgentsRevenue - $TtmAgentsCost - $TtmAgentsOpex
[decimal]$TtmDevicesOperatingIncome = $TtmDevicesRevenue - $TtmDevicesCost - $TtmDevicesOpex

if (($TtmAgentsRevenue + $TtmDevicesRevenue) -ne $TtmRevenue) { throw 'Recast segment revenue does not tie.' }
if (($TtmAgentsOperatingIncome + $TtmDevicesOperatingIncome) -ne $TtmOperatingIncome) { throw 'Recast segment operating income does not tie.' }

[decimal]$MinimumCash = $TtmRevenue * $MinimumCashRatio
[decimal]$ExcessAssets = $CashAndShortInvestments + $EquityAndOtherInvestments - $RestrictedSupplierInvestments - $MinimumCash
[decimal]$OpeningDebt = $SeniorDebt + $FinanceLeaseDebt
[decimal]$InvestedCapital = $OpeningDebt + $BookEquity - $ExcessAssets
[decimal]$DebtShare = $OpeningDebt / $InvestedCapital
[decimal]$OpeningNwc = $OpeningOperatingCurrentAssets - $OpeningOperatingCurrentLiabilities
[decimal]$ProbabilityTotal = 0
foreach ($Case in $Cases) { $ProbabilityTotal += [decimal]$Case.P }
if ($ProbabilityTotal -ne [decimal]1) { throw "Probabilities sum to $ProbabilityTotal" }

function Project-Case {
    param(
        $Case,
        [decimal]$Rate,
        [bool]$NoBorrow=$false,
        [bool]$HoldPeriod5=$false,
        [decimal]$OpeningDebtInput=$OpeningDebt,
        [decimal]$ExcessAssetsInput=$ExcessAssets
    )

    [decimal]$Agents = 0
    [decimal]$Devices = 0
    [decimal]$Debt = $OpeningDebtInput
    [decimal]$PriorNwc = $OpeningNwc
    [decimal]$ProductiveAssets = $OpeningProductiveAssets
    [decimal]$DiscountFactor = 1
    [decimal]$PvExplicit = 0
    [decimal]$MaxBalanceError = 0
    $Rows = [System.Collections.Generic.List[object]]::new()

    for ($i=0; $i -lt 10; $i++) {
        [int]$j = $i
        if ($HoldPeriod5 -and $i -gt 4) { $j = 4 }

        if ($i -eq 0) {
            $Agents = [decimal]$Case.P1A
            $Devices = [decimal]$Case.P1D
        } else {
            $Agents *= ([decimal]1 + [decimal]$Case.AG[$i])
            $Devices *= ([decimal]1 + [decimal]$Case.DG[$i])
        }
        [decimal]$Revenue = $Agents + $Devices
        [decimal]$OperatingMargin = [decimal]$Case.GM[$j] - [decimal]$Case.RD[$j] - [decimal]$Case.SM[$j] - [decimal]$Case.GA[$j]
        [decimal]$OperatingIncome = $Revenue * $OperatingMargin
        [decimal]$SbcExpense = $Revenue * [decimal]$Case.SBC[$j]
        [decimal]$Interest = $Debt * $InterestRate
        [decimal]$NetIncome = ($OperatingIncome - $Interest) * ([decimal]1 - $TaxRate)

        [decimal]$Capex = $Revenue * [decimal]$Case.Capex[$j]
        [decimal]$Da = $Revenue * [decimal]$Case.DA[$j]
        [decimal]$OtherReinvestment = $Revenue * [decimal]$Case.Other[$i]
        [decimal]$Nwc = $Revenue * [decimal]$Case.NWC[$j]
        [decimal]$NwcInvestment = $Nwc - $PriorNwc
        [decimal]$NetInvestment = $Capex - $Da + $NwcInvestment + $OtherReinvestment
        [decimal]$Borrowing = 0
        if (-not $NoBorrow) { $Borrowing = $DebtShare * $NetInvestment }
        [decimal]$OwnerCashFlow = $NetIncome + $Da - $Capex - $NwcInvestment - $OtherReinvestment + $Borrowing
        [decimal]$ClosingDebt = $Debt + $Borrowing

        # Independent operating-balance-sheet roll and identity check.
        $ProductiveAssets += $Capex + $OtherReinvestment - $Da
        [decimal]$OperatingCash = $Revenue * $MinimumCashRatio
        [decimal]$CurrentAssets = $Revenue * [decimal]$Case.CA[$j]
        [decimal]$CurrentLiabilities = $CurrentAssets - $Nwc
        [decimal]$LeaseAsset = $Revenue * [decimal]$Case.LA[$i]
        [decimal]$LeaseLiability = $Revenue * [decimal]$Case.LL[$i]
        [decimal]$OtherLiabilities = $Revenue * [decimal]$Case.OL[$i]
        [decimal]$Assets = $OperatingCash + $CurrentAssets + $ProductiveAssets + $LeaseAsset
        [decimal]$Equity = $Assets - $CurrentLiabilities - $LeaseLiability - $OtherLiabilities - $ClosingDebt
        [decimal]$BalanceError = $Assets - ($CurrentLiabilities + $LeaseLiability + $OtherLiabilities + $ClosingDebt + $Equity)
        [decimal]$AbsError = $BalanceError
        if ($AbsError -lt 0) { $AbsError = -$AbsError }
        if ($AbsError -gt $MaxBalanceError) { $MaxBalanceError = $AbsError }

        $DiscountFactor /= ([decimal]1 + $Rate)
        [decimal]$Pv = $OwnerCashFlow * $DiscountFactor
        $PvExplicit += $Pv
        $Rows.Add([pscustomobject]@{Period=$i+1;Revenue=$Revenue;OperatingMargin=$OperatingMargin;OperatingIncome=$OperatingIncome;SBC=$SbcExpense;NetIncome=$NetIncome;Capex=$Capex;DA=$Da;NwcInvestment=$NwcInvestment;OtherReinvestment=$OtherReinvestment;NetInvestment=$NetInvestment;Borrowing=$Borrowing;OwnerCashFlow=$OwnerCashFlow;ClosingDebt=$ClosingDebt;DiscountFactor=$DiscountFactor;PV=$Pv;BalanceError=$BalanceError})

        $Debt = $ClosingDebt
        $PriorNwc = $Nwc
    }

    $Last = $Rows[9]
    [decimal]$P11Revenue = [decimal]$Last.Revenue * ([decimal]1 + [decimal]$Case.G)
    [decimal]$P11OperatingIncome = $P11Revenue * [decimal]$Last.OperatingMargin
    [decimal]$P11Nopat = $P11OperatingIncome * ([decimal]1 - $TaxRate)
    [decimal]$P11NetIncome = ($P11OperatingIncome - ([decimal]$Last.ClosingDebt * $InterestRate)) * ([decimal]1 - $TaxRate)
    [decimal]$TerminalReinvestmentShare = [decimal]$Case.G / [decimal]$Case.NewR
    [decimal]$P11NetInvestment = $TerminalReinvestmentShare * $P11Nopat
    [decimal]$P11Borrowing = 0
    if (-not $NoBorrow) { $P11Borrowing = $DebtShare * $P11NetInvestment }
    [decimal]$P11OwnerCashFlow = $P11NetIncome - $P11NetInvestment + $P11Borrowing
    [decimal]$TerminalValue = $P11OwnerCashFlow / ($Rate - [decimal]$Case.G)
    [decimal]$EquityValue = $PvExplicit + ($TerminalValue * $DiscountFactor) + $ExcessAssetsInput
    [decimal]$Unfloored = $EquityValue / $Shares
    [decimal]$Floored = $Unfloored
    if ($Floored -lt 0) { $Floored = 0 }

    return [pscustomobject]@{Rows=$Rows;PvExplicit=$PvExplicit;P11Nopat=$P11Nopat;TerminalReinvestmentShare=$TerminalReinvestmentShare;P11NetInvestment=$P11NetInvestment;P11OwnerCashFlow=$P11OwnerCashFlow;TerminalValue=$TerminalValue;UnflooredPerShare=$Unfloored;PerShare=$Floored;MaxBalanceError=$MaxBalanceError}
}

$Results = @{}
$Sensitivity = @{}
[decimal]$Weighted = 0
foreach ($Case in $Cases) {
    $Base = Project-Case $Case $R
    $Minus = Project-Case $Case ($R - [decimal]0.01)
    $Plus = Project-Case $Case ($R + [decimal]0.01)
    $NoBorrow = Project-Case $Case $R $true
    $Hold = Project-Case $Case $R $false $true
    $Results[$Case.Id] = $Base
    $Sensitivity[$Case.Id] = @($Minus,$Plus,$NoBorrow,$Hold)
    $Weighted += [decimal]$Case.P * [decimal]$Base.PerShare
}

# Corrected valuation-date state. L remains the mandated latest-balance-sheet ratio.
[decimal]$CorrectedOpeningDebt = $OpeningDebt + $NewNoteDebtCarryingValue
[decimal]$CorrectedExcessAssets = $ExcessAssets + $NewNoteNetCashProceeds
$CorrectedResults = @{}
$CorrectedSensitivity = @{}
[decimal]$CorrectedWeighted = 0
foreach ($Case in $Cases) {
    $Base = Project-Case -Case $Case -Rate $R -OpeningDebtInput $CorrectedOpeningDebt -ExcessAssetsInput $CorrectedExcessAssets
    $Minus = Project-Case -Case $Case -Rate ($R-[decimal]0.01) -OpeningDebtInput $CorrectedOpeningDebt -ExcessAssetsInput $CorrectedExcessAssets
    $Plus = Project-Case -Case $Case -Rate ($R+[decimal]0.01) -OpeningDebtInput $CorrectedOpeningDebt -ExcessAssetsInput $CorrectedExcessAssets
    $NoBorrow = Project-Case -Case $Case -Rate $R -NoBorrow $true -OpeningDebtInput $CorrectedOpeningDebt -ExcessAssetsInput $CorrectedExcessAssets
    $Hold = Project-Case -Case $Case -Rate $R -HoldPeriod5 $true -OpeningDebtInput $CorrectedOpeningDebt -ExcessAssetsInput $CorrectedExcessAssets
    $CorrectedResults[$Case.Id] = $Base
    $CorrectedSensitivity[$Case.Id] = @($Minus,$Plus,$NoBorrow,$Hold)
    $CorrectedWeighted += [decimal]$Case.P * [decimal]$Base.PerShare
}

Write-Output 'CONTROLS'
[pscustomobject]@{Known=$Known;R=$R;ProbabilityTotal=$ProbabilityTotal;TtmRevenue=$TtmRevenue;TtmOperatingIncome=$TtmOperatingIncome;TtmGaapNetIncome=$TtmGaapNetIncome;TtmOpenAiImpact=$TtmOpenAiImpact;TtmNormalizedNetIncome=$TtmNormalizedNetIncome;TtmDA=$TtmDa;TtmSBC=$TtmSbc;TtmCashCapex=$TtmCashCapex;TtmFinanceLeaseAdditions=$TtmFinanceLeaseAdditions;TtmInfrastructureAdditions=$TtmInfrastructureAdditions;TtmNwcInvestment=$TtmNwcInvestment;TtmAcquisitions=$TtmAcquisitions;TtmOtherInvesting=$TtmOtherInvesting;TtmAgentsRevenue=$TtmAgentsRevenue;TtmDevicesRevenue=$TtmDevicesRevenue;TtmAgentsOperatingIncome=$TtmAgentsOperatingIncome;TtmDevicesOperatingIncome=$TtmDevicesOperatingIncome;Fy26AzureShare=($Fy26AzureRevenue/$Fy26Revenue);Fy26AgentsShare=($Fy26AgentsRevenue/$Fy26Revenue);ExcessAssets=$ExcessAssets;DebtShare=$DebtShare} | Format-List

Write-Output 'RECOMPUTATION'
foreach ($Case in $Cases) {
    $Base = $Results[$Case.Id]
    [pscustomobject]@{Id=$Case.Id;P1AgentsGrowthVsTtm=([decimal]$Case.P1A/$TtmAgentsRevenue-[decimal]1);P1DevicesGrowthVsTtm=([decimal]$Case.P1D/$TtmDevicesRevenue-[decimal]1);P1TotalGrowthVsTtm=(([decimal]$Case.P1A+[decimal]$Case.P1D)/$TtmRevenue-[decimal]1)} | Format-List
    Write-Output "$($Case.Id) schedule"
    $Base.Rows | Format-Table Period,Revenue,OperatingMargin,OperatingIncome,SBC,NetIncome,Capex,DA,NwcInvestment,OtherReinvestment,NetInvestment,Borrowing,OwnerCashFlow,ClosingDebt,DiscountFactor,PV,BalanceError -AutoSize
    [decimal]$Difference = [decimal]$Base.PerShare - [decimal]$ModeledValues[$Case.Id]
    [pscustomobject]@{Id=$Case.Id;Modeled=$ModeledValues[$Case.Id];Recomputed=$Base.PerShare;Difference=$Difference;P11Nopat=$Base.P11Nopat;TerminalReinvestmentShare=$Base.TerminalReinvestmentShare;P11NetInvestment=$Base.P11NetInvestment;TerminalValue=$Base.TerminalValue;MaxBalanceError=$Base.MaxBalanceError} | Format-List
}

Write-Output 'SENSITIVITY CHECKS'
foreach ($Case in $Cases) {
    $S = $Sensitivity[$Case.Id]
    [pscustomobject]@{Id=$Case.Id;Minus=$S[0].PerShare;MinusDifference=([decimal]$S[0].PerShare-$ModeledSensitivity[$Case.Id][0]);Plus=$S[1].PerShare;PlusDifference=([decimal]$S[1].PerShare-$ModeledSensitivity[$Case.Id][1]);NoBorrow=$S[2].PerShare;NoBorrowDifference=([decimal]$S[2].PerShare-$ModeledSensitivity[$Case.Id][2]);HoldP5=$S[3].PerShare;HoldP5Difference=([decimal]$S[3].PerShare-$ModeledSensitivity[$Case.Id][3])} | Format-List
}
Write-Output ('Weighted value: {0:N12}' -f $Weighted)

Write-Output 'CORRECTED FOR NOVEMBER 4 NOTES'
[pscustomobject]@{NewNotePrincipal=$NewNotePrincipal;NewNoteCashProceedsBeforeExpenses=$NewNoteCashProceedsBeforeExpenses;NewNoteDebtCarryingValue=$NewNoteDebtCarryingValue;NewNoteNetCashProceeds=$NewNoteNetCashProceeds;CorrectedOpeningDebt=$CorrectedOpeningDebt;CorrectedExcessAssets=$CorrectedExcessAssets;LatestBalanceSheetDebtShare=$DebtShare} | Format-List
foreach ($Case in $Cases) {
    $Base = $CorrectedResults[$Case.Id]
    $S = $CorrectedSensitivity[$Case.Id]
    [decimal]$PvTerminal = [decimal]$Base.TerminalValue * [decimal]$Base.Rows[9].DiscountFactor
    [decimal]$IncrementalOperatingMargin = ([decimal]$Base.Rows[9].OperatingIncome - [decimal]$Base.Rows[0].OperatingIncome) / ([decimal]$Base.Rows[9].Revenue - [decimal]$Base.Rows[0].Revenue)
    [decimal]$P10RevenueGrowth = [decimal]$Base.Rows[9].Revenue / [decimal]$Base.Rows[8].Revenue - [decimal]1
    [pscustomobject]@{Id=$Case.Id;Modeled=$Results[$Case.Id].PerShare;Corrected=$Base.PerShare;Change=([decimal]$Base.PerShare-[decimal]$Results[$Case.Id].PerShare);P1Revenue=$Base.Rows[0].Revenue;P1OperatingMargin=$Base.Rows[0].OperatingMargin;P10Revenue=$Base.Rows[9].Revenue;P10RevenueGrowth=$P10RevenueGrowth;TerminalGrowth=$Case.G;P10OperatingMargin=$Base.Rows[9].OperatingMargin;IncrementalOperatingMargin=$IncrementalOperatingMargin;P10CapexRatio=$Case.Capex[9];P10DaRatio=$Case.DA[9];P10NwcRatio=$Case.NWC[9];P10OtherRatio=$Case.Other[9];PvExplicit=$Base.PvExplicit;P11Nopat=$Base.P11Nopat;TerminalReinvestmentShare=$Base.TerminalReinvestmentShare;P11NetInvestment=$Base.P11NetInvestment;P11OwnerCashFlow=$Base.P11OwnerCashFlow;TerminalValue=$Base.TerminalValue;PvTerminal=$PvTerminal;Minus100bp=$S[0].PerShare;Plus100bp=$S[1].PerShare;NoBorrow=$S[2].PerShare;HoldPeriod5=$S[3].PerShare;MaxBalanceError=$Base.MaxBalanceError} | Format-List
}
Write-Output ('Corrected weighted value: {0:N12}' -f $CorrectedWeighted)
Write-Output ('Signed weighted change: {0:N12}' -f ($CorrectedWeighted-$Weighted))
