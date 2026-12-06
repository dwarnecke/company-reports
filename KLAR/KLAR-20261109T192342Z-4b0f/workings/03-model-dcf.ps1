$ErrorActionPreference = 'Stop'

# KLAR Stage 03 model. All amounts are USD millions except per-share values,
# rates, ratios, dates, users (millions), and GMV/user (USD).
# Valuation date and market-rate observations
[datetime]$ValuationDate = '2026-11-09'
[decimal]$Treasury10Y = 0.0486  # Treasury Daily Par Yield Curve, 2026-11-06
[decimal]$ImpliedERP = 0.0441   # Damodaran monthly implied US ERP, 2026-11-01
[decimal]$Hurdle = $Treasury10Y + $ImpliedERP
[decimal]$DilutedShares = 379.360221
[decimal]$ExcessAssets = 0

# Latest reported operating balance sheet, 2026-06-30
[decimal]$CashAndSecurities = 2672 + 2593
[decimal]$CreditAssets = 8831 + 718 + 204
[decimal]$OtherFinancialAssets = 526
[decimal]$OperatingFunding = 11673 + 573 + 372 + 72 # deposits + warehouse + FI + derivatives
[decimal]$OperatingNWC = (544 + 610 + 25) - (546 + 934 + (256 - 65) + 3)
[decimal]$NetFixedAndIntangible = 34 + 345
[decimal]$Goodwill = 664
[decimal]$CorporateDebt = 399 + 179 + 92 + 65 # senior + subordinated + CP + leases
[decimal]$NCI = 225
[decimal]$JuneInvestedCapital = ($CreditAssets + $CashAndSecurities + $OtherFinancialAssets - $OperatingFunding) + $OperatingNWC + $NetFixedAndIntangible + $Goodwill
[decimal]$L = $CorporateDebt / $JuneInvestedCapital

# TTM/current-scale driver inputs and the neutral 2026-06-30 to 2026-11-09 opening roll.
[decimal]$TTMRevenue = 4039
[decimal]$TTMGMV = 141696
[decimal]$OpeningScaleRevenue = 4120 # FY26 revenue guidance midpoint
[decimal]$OpeningScaleGMV = 150000   # FY26 GMV guidance midpoint
[decimal]$OpeningActiveUsers = 122   # judgment from 120m at 2026-06-30 and current growth
[decimal]$OpeningSpendPerUser = $OpeningScaleGMV / $OpeningActiveUsers
[decimal]$BaseReceivableDays = $CreditAssets / $TTMGMV * 365
[decimal]$BaseLiquidityRatio = ($CashAndSecurities + $OtherFinancialAssets) / $TTMRevenue
[decimal]$BaseFundedShare = $OperatingFunding / ($CreditAssets + $CashAndSecurities + $OtherFinancialAssets)
[decimal]$BaseNWCRatio = $OperatingNWC / $TTMRevenue
[decimal]$OpeningCreditAssets = $OpeningScaleGMV * $BaseReceivableDays / 365
[decimal]$OpeningLiquidityAssets = $OpeningScaleRevenue * $BaseLiquidityRatio
[decimal]$OpeningNetFinancialAssets = ($OpeningCreditAssets + $OpeningLiquidityAssets) * (1 - $BaseFundedShare)
[decimal]$OpeningNWC = $OpeningScaleRevenue * $BaseNWCRatio
[decimal]$OpeningNetFixed = 360 # judgment: D&A exceeds capex between the balance-sheet and valuation dates
[decimal]$OpeningInvestedCapital = $OpeningNetFinancialAssets + $OpeningNWC + $OpeningNetFixed + $Goodwill
[decimal]$OpeningDebt = $CorporateDebt + $L * ($OpeningInvestedCapital - $JuneInvestedCapital)

function DecArray([object[]]$Values) {
    return [decimal[]]$Values
}

function AbsDec([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [object[]]$ActiveGrowth, [object[]]$SpendGrowth,
        [object[]]$CoreTake, [object[]]$InterestTake, [object[]]$GainTake,
        [object[]]$DirectARPU, [object[]]$TMDMargin, [decimal]$DirectMargin,
        [object[]]$PreInterestMargin, [object[]]$DARatio, [object[]]$CapexRatio,
        [object[]]$SBCRatio, [object[]]$RestructRatio, [object[]]$TaxRate,
        [object[]]$ReceivableDays, [object[]]$LiquidityRatio,
        [object[]]$FundedShare, [object[]]$NWCRatio, [object[]]$DebtRate,
        [object[]]$CET1Buffer, [object[]]$Issuance, [object[]]$RetrenchFlag,
        [object[]]$CapitalFlag, [decimal]$TerminalGrowth, [int]$EventPeriod = 0
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        ActiveGrowth=DecArray $ActiveGrowth; SpendGrowth=DecArray $SpendGrowth
        CoreTake=DecArray $CoreTake; InterestTake=DecArray $InterestTake; GainTake=DecArray $GainTake
        DirectARPU=DecArray $DirectARPU; TMDMargin=DecArray $TMDMargin; DirectMargin=$DirectMargin
        PreInterestMargin=DecArray $PreInterestMargin; DARatio=DecArray $DARatio; CapexRatio=DecArray $CapexRatio
        SBCRatio=DecArray $SBCRatio; RestructRatio=DecArray $RestructRatio; TaxRate=DecArray $TaxRate
        ReceivableDays=DecArray $ReceivableDays; LiquidityRatio=DecArray $LiquidityRatio
        FundedShare=DecArray $FundedShare; NWCRatio=DecArray $NWCRatio; DebtRate=DecArray $DebtRate
        CET1Buffer=DecArray $CET1Buffer; Issuance=DecArray $Issuance
        RetrenchFlag=DecArray $RetrenchFlag; CapitalFlag=DecArray $CapitalFlag
        TerminalGrowth=$TerminalGrowth; EventPeriod=$EventPeriod
    }
}

$Outcomes = @(
    $(Outcome 'O1' 'Commerce Network' 0.15 `
        @(0.12,0.11,0.10,0.08,0.07,0.06,0.05,0.04,0.03,0.02) `
        @(0.05,0.05,0.045,0.04,0.035,0.03,0.025,0.02,0.018,0.015) `
        @(0.0178,0.0177,0.0176,0.0175,0.0173,0.0171,0.0169,0.0168,0.0166,0.0165) `
        @(0.0078,0.0077,0.0076,0.0075,0.0074,0.0072,0.0070,0.0068,0.0066,0.0065) `
        @(0.0010,0.0009,0.0008,0.0007,0.0006,0.0005,0.0004,0.0004,0.0003,0.0003) `
        @(3,4,5,6,7,8,9,9.5,10,10.3) `
        @(0.40,0.42,0.44,0.46,0.47,0.48,0.49,0.50,0.50,0.50) 0.65 `
        @(0.045,0.070,0.100,0.125,0.145,0.160,0.170,0.170,0.172,0.172) `
        @(0.022,0.021,0.020,0.019,0.018,0.018,0.0175,0.017,0.017,0.017) `
        @(0.012,0.013,0.014,0.015,0.016,0.017,0.017,0.0175,0.018,0.0185) `
        @(0.032,0.030,0.028,0.026,0.024,0.023,0.022,0.021,0.020,0.020) `
        @(0.003,0.002,0.001,0,0,0,0,0,0,0) `
        @(0.20,0.21,0.22,0.23,0.24,0.25,0.25,0.25,0.25,0.25) `
        @(26,27,28,29,30,30,30,30,30,30) `
        @(1.35,1.25,1.15,1.05,0.98,0.92,0.87,0.84,0.82,0.80) `
        @(0.82,0.825,0.83,0.835,0.84,0.845,0.85,0.855,0.86,0.86) `
        @(-0.11,-0.105,-0.10,-0.095,-0.09,-0.085,-0.08,-0.08,-0.08,-0.08) `
        @(0.065,0.063,0.061,0.059,0.058,0.057,0.056,0.055,0.055,0.055) `
        @(7,6.5,6,5.5,5,4.5,4.2,4,4,4) @(0,0,0,0,0,0,0,0,0,0) `
        @(0,0,0,0,0,0,0,0,0,0) @(0,0,0,0,0,0,0,0,0,0) 0.03),

    $(Outcome 'O2' 'Funded Compounder' 0.38 `
        @(0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.02) `
        @(0.03,0.03,0.03,0.025,0.025,0.02,0.02,0.015,0.015,0.01) `
        @(0.0177,0.0176,0.0175,0.0173,0.0171,0.0169,0.0167,0.0165,0.0162,0.0160) `
        @(0.0078,0.0078,0.0077,0.0076,0.0075,0.0074,0.0073,0.0072,0.0071,0.0070) `
        @(0.0010,0.0009,0.0008,0.0007,0.0006,0.0005,0.0005,0.0004,0.0004,0.0004) `
        @(2.5,2.8,3.2,3.6,4,4.4,4.8,5.2,5.6,5.8) `
        @(0.395,0.405,0.415,0.425,0.435,0.44,0.445,0.45,0.455,0.46) 0.55 `
        @(0.035,0.055,0.075,0.090,0.105,0.115,0.120,0.125,0.125,0.125) `
        @(0.022,0.0215,0.021,0.0205,0.020,0.0195,0.019,0.0185,0.018,0.018) `
        @(0.011,0.012,0.013,0.014,0.015,0.016,0.0165,0.017,0.0175,0.018) `
        @(0.034,0.032,0.030,0.028,0.027,0.026,0.025,0.024,0.023,0.023) `
        @(0.003,0.002,0.001,0,0,0,0,0,0,0) `
        @(0.18,0.20,0.21,0.22,0.23,0.24,0.25,0.25,0.25,0.25) `
        @(25,25,24.5,24,24,23.5,23,23,23,23) `
        @(1.35,1.27,1.19,1.12,1.06,1.01,0.96,0.92,0.88,0.85) `
        @(0.82,0.825,0.83,0.835,0.84,0.845,0.85,0.855,0.86,0.86) `
        @(-0.11,-0.108,-0.105,-0.102,-0.10,-0.098,-0.096,-0.094,-0.092,-0.09) `
        @(0.065,0.063,0.061,0.059,0.058,0.057,0.056,0.055,0.055,0.055) `
        @(7,6.5,6,5.5,5,4.5,4,3.5,3,3) @(0,0,0,0,0,0,0,0,0,0) `
        @(0,0,0,0,0,0,0,0,0,0) @(0,0,0,0,0,0,0,0,0,0) 0.03),

    $(Outcome 'O3' 'Checkout Utility' 0.30 `
        @(0.05,0.05,0.04,0.04,0.035,0.03,0.03,0.025,0.02,0.015) `
        @(0,0,0.005,0.005,0.01,0.01,0.01,0.01,0.01,0.01) `
        @(0.0170,0.0168,0.0165,0.0162,0.0160,0.0158,0.0155,0.0152,0.0148,0.0145) `
        @(0.0075,0.0074,0.0073,0.0072,0.0071,0.0070,0.0069,0.0068,0.0066,0.0065) `
        @(0.0008,0.0007,0.0006,0.0005,0.0004,0.0004,0.0003,0.0003,0.0003,0.0003) `
        @(2.3,2.4,2.5,2.6,2.7,2.8,2.9,3.0,3.1,3.2) `
        @(0.37,0.37,0.375,0.38,0.38,0.38,0.385,0.39,0.39,0.39) 0.45 `
        @(0.015,0.020,0.025,0.030,0.035,0.040,0.040,0.042,0.043,0.045) `
        @(0.022,0.022,0.0215,0.0215,0.021,0.021,0.0205,0.0205,0.020,0.020) `
        @(0.009,0.010,0.012,0.014,0.016,0.018,0.019,0.020,0.0205,0.021) `
        @(0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030) `
        @(0.005,0.004,0.003,0.002,0.002,0.002,0.002,0.002,0.002,0.002) `
        @(0.15,0.17,0.19,0.21,0.22,0.23,0.24,0.24,0.24,0.24) `
        @(24.5,24,24,24,24,24,24,24,24,24) `
        @(1.40,1.34,1.28,1.23,1.18,1.14,1.10,1.06,1.03,1.00) `
        @(0.81,0.81,0.805,0.80,0.795,0.79,0.785,0.78,0.78,0.78) `
        @(-0.12,-0.118,-0.116,-0.114,-0.112,-0.11,-0.108,-0.105,-0.102,-0.10) `
        @(0.067,0.066,0.065,0.064,0.063,0.062,0.061,0.060,0.060,0.060) `
        @(6,5.5,5,4.5,4,3.5,3,2.8,2.5,2.5) @(0,0,0,0,0,0,0,0,0,0) `
        @(0,0,0,0,0,0,0,0,0,0) @(0,0,0,0,0,0,0,0,0,0) 0.025),

    $(Outcome 'O4' 'Regulated Retrenchment' 0.14 `
        @(-0.02,-0.05,-0.06,-0.04,-0.02,0,0.01,0.015,0.015,0.01) `
        @(-0.04,-0.04,-0.02,0,0.01,0.01,0.01,0.01,0.01,0.005) `
        @(0.0155,0.0150,0.0145,0.0140,0.0138,0.0136,0.0135,0.0134,0.0132,0.0130) `
        @(0.0070,0.0068,0.0065,0.0062,0.0060,0.0059,0.0058,0.0057,0.0056,0.0055) `
        @(0.0005,0.0003,0.0002,0.0001,0,0,0,0,0,0) `
        @(1.8,1.6,1.5,1.5,1.5,1.5,1.6,1.6,1.6,1.6) `
        @(0.30,0.25,0.22,0.25,0.28,0.30,0.31,0.32,0.33,0.34) 0.35 `
        @(-0.040,-0.080,-0.120,-0.100,-0.070,-0.050,-0.040,0,0.010,0.020) `
        @(0.024,0.025,0.027,0.028,0.028,0.027,0.026,0.025,0.025,0.025) `
        @(0.006,0.005,0.005,0.007,0.010,0.013,0.016,0.020,0.023,0.026) `
        @(0.040,0.043,0.045,0.045,0.043,0.041,0.039,0.037,0.035,0.035) `
        @(0.030,0.040,0.040,0.030,0.025,0.020,0.015,0.012,0.010,0.010) `
        @(0,0,0,0,0,0,0,0,0,0.20) `
        @(23,21,20,20,21,21,22,22,22,22) `
        @(1.50,1.55,1.60,1.58,1.55,1.52,1.49,1.46,1.43,1.40) `
        @(0.78,0.70,0.62,0.58,0.56,0.55,0.55,0.55,0.55,0.55) `
        @(-0.10,-0.08,-0.06,-0.05,-0.05,-0.05,-0.05,-0.05,-0.05,-0.05) `
        @(0.075,0.085,0.095,0.090,0.085,0.080,0.075,0.070,0.070,0.070) `
        @(5,3,1,1,1.5,2,2.2,2.5,2.5,2.5) @(0,0,0.05,0.10,0.15,0.15,0.15,0.15,0.15,0.15) `
        @(0,1,1,1,1,1,1,1,1,1) @(0,0,0,0,0,0,0,0,0,0) 0.015),

    $(Outcome 'O5' 'Capital Break' 0.03 `
        @(-0.05,-0.15,-0.30,0,0,0,0,0,0,0) `
        @(-0.08,-0.12,-0.20,0,0,0,0,0,0,0) `
        @(0.0150,0.0130,0.0100,0,0,0,0,0,0,0) `
        @(0.0065,0.0050,0.0030,0,0,0,0,0,0,0) `
        @(0.0003,0.0001,0,0,0,0,0,0,0,0) `
        @(1.5,1.0,0.5,0,0,0,0,0,0,0) `
        @(0.28,0.18,0.05,0,0,0,0,0,0,0) 0.25 `
        @(-0.08,-0.16,-0.30,0,0,0,0,0,0,0) `
        @(0.025,0.030,0.040,0,0,0,0,0,0,0) `
        @(0.005,0.003,0.002,0,0,0,0,0,0,0) `
        @(0.050,0.060,0.080,0,0,0,0,0,0,0) `
        @(0.040,0.060,0.100,0,0,0,0,0,0,0) `
        @(0,0,0,0,0,0,0,0,0,0) `
        @(22,18,12,0,0,0,0,0,0,0) `
        @(1.60,1.80,2.20,0,0,0,0,0,0,0) `
        @(0.70,0.50,0.25,0,0,0,0,0,0,0) `
        @(-0.08,-0.03,0.05,0,0,0,0,0,0,0) `
        @(0.09,0.12,0.18,0,0,0,0,0,0,0) `
        @(3,0,-5,-5,-5,-5,-5,-5,-5,-5) @(0,0.10,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25) `
        @(0,1,1,1,1,1,1,1,1,1) @(0,0,1,1,1,1,1,1,1,1) 0 3)
)

function PeriodEnd([int]$Period) {
    return $ValuationDate.AddYears($Period).ToString('yyyy-MM-dd')
}

function Get-InputValue($Outcome, [string]$Name, [int]$Index, [bool]$HoldP5) {
    $UseIndex = if ($HoldP5 -and $Index -ge 5 -and $Name -notin @('ActiveGrowth','SpendGrowth','DirectARPU')) { 4 } else { $Index }
    return [decimal]$Outcome.$Name[$UseIndex]
}

function Run-Outcome($Outcome, [decimal]$BorrowShare, [bool]$HoldP5 = $false) {
    [decimal]$Active = $OpeningActiveUsers
    [decimal]$Spend = $OpeningSpendPerUser
    [decimal]$PriorNetFin = $OpeningNetFinancialAssets
    [decimal]$PriorNWC = $OpeningNWC
    [decimal]$PriorNetFixed = $OpeningNetFixed
    [decimal]$PriorIC = $OpeningInvestedCapital
    [decimal]$Debt = $OpeningDebt
    $Rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $t = $i + 1
        if ($Outcome.EventPeriod -gt 0 -and $t -gt $Outcome.EventPeriod) {
            $Rows += [pscustomobject]@{Period=$t; EndDate=PeriodEnd $t; ActiveUsers=0; GMV=0; CoreRevenue=0; DirectRevenue=0; Revenue=0; TMD=0; DirectTMDShare=0; PreInterestOp=0; Interest=0; Tax=0; CommonNI=0; DA=0; Capex=0; WCInvestment=0; OtherReinvestment=0; NetInvestment=0; NetBorrowing=0; OwnerCash=0; OwnerCashMargin=0; Debt=$Debt; InvestedCapital=0; CommonCapital=0; CET1Buffer=[decimal]$Outcome.CET1Buffer[$i]; Issuance=[decimal]$Outcome.Issuance[$i]; RetrenchPass=[int]$Outcome.RetrenchFlag[$i]; CapitalPass=[int]$Outcome.CapitalFlag[$i]; DirectLeadPass=0; O1FinalPass=0; O2FinalPass=0; FundedShare=0; NWCRatio=0; ReceivableDays=0; LiquidityRatio=0; PreInterestMargin=0; DARatio=0; CapexRatio=0; TaxRate=0; DebtRate=0; TMDMargin=0; SBC=0; Restructuring=0; AdjustedOpMargin=0}
            continue
        }

        $Active = $Active * (1 + (Get-InputValue $Outcome 'ActiveGrowth' $i $HoldP5))
        $Spend = $Spend * (1 + (Get-InputValue $Outcome 'SpendGrowth' $i $HoldP5))
        [decimal]$GMV = $Active * $Spend
        [decimal]$CoreTake = Get-InputValue $Outcome 'CoreTake' $i $HoldP5
        [decimal]$InterestTake = Get-InputValue $Outcome 'InterestTake' $i $HoldP5
        [decimal]$GainTake = Get-InputValue $Outcome 'GainTake' $i $HoldP5
        [decimal]$CoreRevenue = $GMV * ($CoreTake + $InterestTake + $GainTake)
        [decimal]$DirectRevenue = $Active * (Get-InputValue $Outcome 'DirectARPU' $i $HoldP5)
        [decimal]$Revenue = $CoreRevenue + $DirectRevenue
        [decimal]$TMDMargin = Get-InputValue $Outcome 'TMDMargin' $i $HoldP5
        [decimal]$TMD = $Revenue * $TMDMargin
        [decimal]$DirectTMDShare = if ($TMD -ne 0) { $DirectRevenue * $Outcome.DirectMargin / $TMD } else { 0 }
        [decimal]$Days = Get-InputValue $Outcome 'ReceivableDays' $i $HoldP5
        [decimal]$LiquidityRatio = Get-InputValue $Outcome 'LiquidityRatio' $i $HoldP5
        [decimal]$FundedShare = Get-InputValue $Outcome 'FundedShare' $i $HoldP5
        [decimal]$Receivables = $GMV * $Days / 365
        [decimal]$LiquidityAssets = $Revenue * $LiquidityRatio
        [decimal]$NetFin = ($Receivables + $LiquidityAssets) * (1 - $FundedShare)
        [decimal]$NWCRatio = Get-InputValue $Outcome 'NWCRatio' $i $HoldP5
        [decimal]$NWC = $Revenue * $NWCRatio
        [decimal]$DARatio = Get-InputValue $Outcome 'DARatio' $i $HoldP5
        [decimal]$CapexRatio = Get-InputValue $Outcome 'CapexRatio' $i $HoldP5
        [decimal]$DA = $Revenue * $DARatio
        [decimal]$Capex = $Revenue * $CapexRatio
        [decimal]$NetFixed = $PriorNetFixed + $Capex - $DA
        [decimal]$IC = $NetFin + $NWC + $NetFixed + $Goodwill
        [decimal]$WCInvestment = $NWC - $PriorNWC
        [decimal]$OtherReinvestment = $NetFin - $PriorNetFin
        [decimal]$NetInvestment = ($Capex - $DA) + $WCInvestment + $OtherReinvestment
        [decimal]$ICChangeCheck = $IC - $PriorIC
        if ((AbsDec ($NetInvestment - $ICChangeCheck)) -gt [decimal]0.000001) { throw "Invested-capital roll failed for $($Outcome.Id) P$t" }
        [decimal]$NetBorrowing = $BorrowShare * $NetInvestment
        if (($Debt + $NetBorrowing) -lt 0) { $NetBorrowing = -$Debt }
        [decimal]$DebtRate = Get-InputValue $Outcome 'DebtRate' $i $HoldP5
        [decimal]$Interest = $Debt * $DebtRate
        [decimal]$PreInterestMargin = Get-InputValue $Outcome 'PreInterestMargin' $i $HoldP5
        [decimal]$PreInterestOp = $Revenue * $PreInterestMargin
        [decimal]$ReportedOp = $PreInterestOp - $Interest
        [decimal]$Pretax = $ReportedOp
        [decimal]$TaxRate = Get-InputValue $Outcome 'TaxRate' $i $HoldP5
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $TaxRate } else { 0 }
        [decimal]$NCIClaim = $Revenue * [decimal]0.003
        [decimal]$CommonNI = $Pretax - $Tax - $NCIClaim
        [decimal]$OwnerCash = $CommonNI + $DA - $Capex - $WCInvestment - $OtherReinvestment + $NetBorrowing
        [decimal]$OwnerCashCheck = $CommonNI - ($NetInvestment - $NetBorrowing)
        if ((AbsDec ($OwnerCash - $OwnerCashCheck)) -gt [decimal]0.000001) { throw "Owner-cash bridge failed for $($Outcome.Id) P$t" }
        # At the absorbing capital-break event, operating runoff belongs to the
        # resolution estate; the common-share receipt is the separately assessed recovery (zero).
        if ($Outcome.EventPeriod -gt 0 -and $t -eq $Outcome.EventPeriod) { $OwnerCash = 0 }
        [decimal]$DebtClose = $Debt + $NetBorrowing
        [decimal]$CommonCapital = $IC - $DebtClose - $NCI
        [decimal]$OwnerCashMargin = if ($Revenue -ne 0) { $OwnerCash / $Revenue } else { 0 }
        [decimal]$SBC = $Revenue * (Get-InputValue $Outcome 'SBCRatio' $i $HoldP5)
        [decimal]$Restructuring = $Revenue * (Get-InputValue $Outcome 'RestructRatio' $i $HoldP5)
        [decimal]$AdjustedOpMargin = if ($Revenue -ne 0) { ($ReportedOp + $DA + $SBC + $Restructuring) / $Revenue } else { 0 }
        [int]$DirectLeadPass = if ($t -eq 5 -and $DirectTMDShare -ge 0.15 -and $OwnerCash -gt 0) { 1 } else { 0 }

        $Rows += [pscustomobject]@{Period=$t; EndDate=PeriodEnd $t; ActiveUsers=$Active; GMV=$GMV; CoreRevenue=$CoreRevenue; DirectRevenue=$DirectRevenue; Revenue=$Revenue; TMD=$TMD; DirectTMDShare=$DirectTMDShare; PreInterestOp=$PreInterestOp; Interest=$Interest; Tax=$Tax; CommonNI=$CommonNI; DA=$DA; Capex=$Capex; WCInvestment=$WCInvestment; OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; OwnerCashMargin=$OwnerCashMargin; Debt=$DebtClose; InvestedCapital=$IC; CommonCapital=$CommonCapital; CET1Buffer=[decimal]$Outcome.CET1Buffer[$i]; Issuance=[decimal]$Outcome.Issuance[$i]; RetrenchPass=[int]$Outcome.RetrenchFlag[$i]; CapitalPass=[int]$Outcome.CapitalFlag[$i]; DirectLeadPass=$DirectLeadPass; O1FinalPass=0; O2FinalPass=0; FundedShare=$FundedShare; NWCRatio=$NWCRatio; ReceivableDays=$Days; LiquidityRatio=$LiquidityRatio; PreInterestMargin=$PreInterestMargin; DARatio=$DARatio; CapexRatio=$CapexRatio; TaxRate=$TaxRate; DebtRate=$DebtRate; TMDMargin=$TMDMargin; SBC=$SBC; Restructuring=$Restructuring; AdjustedOpMargin=$AdjustedOpMargin}
        $PriorNetFin=$NetFin; $PriorNWC=$NWC; $PriorNetFixed=$NetFixed; $PriorIC=$IC; $Debt=$DebtClose
    }

    if ($Outcome.EventPeriod -eq 0) {
        [decimal]$AvgDirect = (($Rows[8].DirectTMDShare + $Rows[9].DirectTMDShare) / 2)
        [decimal]$AvgOwnerP8P10 = (($Rows[7].OwnerCashMargin + $Rows[8].OwnerCashMargin + $Rows[9].OwnerCashMargin) / 3)
        [int]$O1Pass = if ($AvgDirect -ge 0.25 -and $AvgOwnerP8P10 -ge 0.05 -and $Rows[9].Issuance -le 0.10) { 1 } else { 0 }
        [int]$O2Pass = if ($O1Pass -eq 0 -and $AvgOwnerP8P10 -ge 0.04 -and $Rows[8].CET1Buffer -ge 2 -and $Rows[9].CET1Buffer -ge 2 -and $Rows[9].Issuance -le 0.10) { 1 } else { 0 }
        $Rows[9].O1FinalPass=$O1Pass; $Rows[9].O2FinalPass=$O2Pass
    }

    [decimal]$TerminalOCF = 0; [decimal]$TerminalRevenue = 0; [decimal]$TerminalNI = 0
    [decimal]$TerminalNetInvestment = 0; [decimal]$TerminalNetBorrowing = 0
    [decimal]$TerminalReinvestmentRate = 0; [decimal]$TerminalRONC = 0; [decimal]$IncrementalRONC = 0
    [decimal]$TerminalIC = 0; [decimal]$TerminalDA = 0; [decimal]$TerminalCapex = 0
    [decimal]$TerminalWCInvestment = 0; [decimal]$TerminalOtherReinvestment = 0
    if ($Outcome.EventPeriod -eq 0) {
        $r10=$Rows[9]; [decimal]$g=$Outcome.TerminalGrowth
        $TerminalRevenue=$r10.Revenue*(1+$g)
        [decimal]$TerminalGMV=$r10.GMV*(1+$g)
        [decimal]$TerminalReceivables=$TerminalGMV*$r10.ReceivableDays/365
        [decimal]$TerminalLiquidity=$TerminalRevenue*$r10.LiquidityRatio
        [decimal]$TerminalNetFin=($TerminalReceivables+$TerminalLiquidity)*(1-$r10.FundedShare)
        [decimal]$TerminalNWC=$TerminalRevenue*$r10.NWCRatio
        $TerminalDA=$TerminalRevenue*$r10.DARatio
        $TerminalCapex=$TerminalRevenue*$r10.CapexRatio
        [decimal]$TerminalNetFixed=($r10.InvestedCapital - (($r10.GMV*$r10.ReceivableDays/365 + $r10.Revenue*$r10.LiquidityRatio)*(1-$r10.FundedShare)) - ($r10.Revenue*$r10.NWCRatio) - $Goodwill) + $TerminalCapex-$TerminalDA
        $TerminalIC=$TerminalNetFin+$TerminalNWC+$TerminalNetFixed+$Goodwill
        $TerminalWCInvestment=$TerminalNWC-($r10.Revenue*$r10.NWCRatio)
        $TerminalOtherReinvestment=$TerminalNetFin-(($r10.GMV*$r10.ReceivableDays/365+$r10.Revenue*$r10.LiquidityRatio)*(1-$r10.FundedShare))
        $TerminalNetInvestment=($TerminalCapex-$TerminalDA)+$TerminalWCInvestment+$TerminalOtherReinvestment
        $TerminalNetBorrowing=$BorrowShare*$TerminalNetInvestment
        [decimal]$TerminalInterest=$r10.Debt*$r10.DebtRate
        [decimal]$TerminalPretax=$TerminalRevenue*$r10.PreInterestMargin-$TerminalInterest
        [decimal]$TerminalTax=if($TerminalPretax -gt 0){$TerminalPretax*$r10.TaxRate}else{0}
        $TerminalNI=$TerminalPretax-$TerminalTax-$TerminalRevenue*[decimal]0.003
        $TerminalOCF=$TerminalNI+$TerminalDA-$TerminalCapex-$TerminalWCInvestment-$TerminalOtherReinvestment+$TerminalNetBorrowing
        [decimal]$EquityReinvestment=$TerminalNetInvestment-$TerminalNetBorrowing
        if ($TerminalNI -ne 0) { $TerminalReinvestmentRate=$EquityReinvestment/$TerminalNI }
        if ($TerminalReinvestmentRate -ne 0) { $TerminalRONC=$g/$TerminalReinvestmentRate }
        [decimal]$DeltaCommonCapital=($TerminalIC-($r10.Debt+$TerminalNetBorrowing)-$NCI)-$r10.CommonCapital
        if ($DeltaCommonCapital -ne 0) { $IncrementalRONC=($TerminalNI-$r10.CommonNI)/$DeltaCommonCapital }
    }

    return [pscustomobject]@{Outcome=$Outcome; Rows=$Rows; BorrowShare=$BorrowShare; HoldP5=$HoldP5; TerminalRevenue=$TerminalRevenue; TerminalNI=$TerminalNI; TerminalDA=$TerminalDA; TerminalCapex=$TerminalCapex; TerminalWCInvestment=$TerminalWCInvestment; TerminalOtherReinvestment=$TerminalOtherReinvestment; TerminalNetInvestment=$TerminalNetInvestment; TerminalNetBorrowing=$TerminalNetBorrowing; TerminalOCF=$TerminalOCF; TerminalIC=$TerminalIC; TerminalReinvestmentRate=$TerminalReinvestmentRate; TerminalRONC=$TerminalRONC; IncrementalRONC=$IncrementalRONC}
}

function Value-Result($Result, [decimal]$DiscountRate) {
    [decimal]$Factor=1; [decimal]$PV=0
    foreach($row in $Result.Rows){ $Factor=$Factor*(1+$DiscountRate); $PV=$PV+$row.OwnerCash/$Factor }
    [decimal]$TV=0
    if($Result.Outcome.EventPeriod -eq 0){$TV=$Result.TerminalOCF/($DiscountRate-$Result.Outcome.TerminalGrowth); $PV=$PV+$TV/$Factor}
    [decimal]$Equity=$PV+$ExcessAssets
    [decimal]$UnflooredPerShare=$Equity/$DilutedShares
    [decimal]$PerShare=if($UnflooredPerShare -gt 0){$UnflooredPerShare}else{0}
    return [pscustomobject]@{PV=$PV; TV=$TV; Equity=$Equity; UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare}
}

function F([decimal]$Number,[int]$Decimals=1){return $Number.ToString("F$Decimals",[Globalization.CultureInfo]::InvariantCulture)}
function P([decimal]$Number,[int]$Decimals=1){return ($Number*100).ToString("F$Decimals",[Globalization.CultureInfo]::InvariantCulture)+'%'}

# Smoke test required by the calculation policy.
[decimal]$Smoke=(100+[decimal]20-[decimal]10)/[decimal]2
if($Smoke -ne 55){throw 'Decimal arithmetic smoke test failed'}

Write-Output "SMOKE|((100+20-10)/2)|$(F $Smoke 0)"
Write-Output "CONSTANTS|valuation=$(($ValuationDate).ToString('yyyy-MM-dd'))|treasury=$(P $Treasury10Y 2)|erp=$(P $ImpliedERP 2)|r=$(P $Hurdle 2)|shares=$(F $DilutedShares 6)|excessAssets=$(F $ExcessAssets 1)|L=$(P $L 6)|debt=$(F $CorporateDebt 1)|juneIC=$(F $JuneInvestedCapital 1)|openingIC=$(F $OpeningInvestedCapital 1)|openingDebt=$(F $OpeningDebt 1)"
Write-Output "OPENING|receivableDays=$(F $BaseReceivableDays 3)|liquidityRatio=$(F $BaseLiquidityRatio 6)|fundedShare=$(P $BaseFundedShare 4)|nwcRatio=$(P $BaseNWCRatio 4)|prevaluationICchange=$(F ($OpeningInvestedCapital-$JuneInvestedCapital) 1)"

$Results=@()
$P1Labels=@('2026-11-10_to_2026-12-31','2027-Q1','2027-Q2','2027-Q3','2027-10-01_to_2027-11-09')
[decimal[]]$P1Weights=@(0.17,0.22,0.23,0.25,0.13) # Q4 seasonality judgment; sums to one
foreach($o in $Outcomes){
    $res=Run-Outcome $o $L $false
    $val=Value-Result $res $Hurdle
    $zero=Run-Outcome $o 0 $false; $zeroVal=Value-Result $zero $Hurdle
    $hold=Run-Outcome $o $L $true; $holdVal=Value-Result $hold $Hurdle
    $low=Value-Result $res ($Hurdle-[decimal]0.01); $high=Value-Result $res ($Hurdle+[decimal]0.01)
    $Results += [pscustomobject]@{Result=$res; Value=$val; ZeroValue=$zeroVal; HoldValue=$holdVal; LowRate=$low; HighRate=$high}
    Write-Output "OUTCOME|$($o.Id)|$($o.Name)|prob=$(P $o.Probability 1)|equityPV=$(F $val.Equity 1)|terminalAtP10=$(F $val.TV 1)|perShare=$(F $val.PerShare 2)|unfloored=$(F $val.UnflooredPerShare 2)|zeroBorrow=$(F $zeroVal.PerShare 2)|zeroBorrowUnfloored=$(F $zeroVal.UnflooredPerShare 2)|holdP5=$(F $holdVal.PerShare 2)|rMinus100=$(F $low.PerShare 2)|rPlus100=$(F $high.PerShare 2)"
    $p1=$res.Rows[0]
    Write-Output "P1|$($o.Id)|revenue=$(F $p1.Revenue 1)|adjustedOpMargin=$(P $p1.AdjustedOpMargin 2)|preInterestMargin=$(P $p1.PreInterestMargin 2)|capex=$(F $p1.Capex 1)|DA=$(F $p1.DA 1)|taxRate=$(P $p1.TaxRate 1)|tax=$(F $p1.Tax 1)|SBC=$(F $p1.SBC 1)|restructuring=$(F $p1.Restructuring 1)"
    for($j=0;$j -lt $P1Weights.Count;$j++){Write-Output "P1COMP|$($o.Id)|$($P1Labels[$j])|weight=$(P $P1Weights[$j] 1)|revenue=$(F ($p1.Revenue*$P1Weights[$j]) 1)"}
    Write-Output "SCHEDULE|$($o.Id)|P|End|Users|GMV|CoreRev|DirectRev|Revenue|TMD|PreIntOp|Interest|Tax|CommonNI|DA|Capex|WCInv|OtherReinv|NetBorrow|OwnerCash|Debt|InvestedCapital|CommonCapital"
    foreach($x in $res.Rows){
        Write-Output "SCHEDULE|$($o.Id)|$($x.Period)|$($x.EndDate)|$(F $x.ActiveUsers 1)|$(F $x.GMV 1)|$(F $x.CoreRevenue 1)|$(F $x.DirectRevenue 1)|$(F $x.Revenue 1)|$(F $x.TMD 1)|$(F $x.PreInterestOp 1)|$(F $x.Interest 1)|$(F $x.Tax 1)|$(F $x.CommonNI 1)|$(F $x.DA 1)|$(F $x.Capex 1)|$(F $x.WCInvestment 1)|$(F $x.OtherReinvestment 1)|$(F $x.NetBorrowing 1)|$(F $x.OwnerCash 1)|$(F $x.Debt 1)|$(F $x.InvestedCapital 1)|$(F $x.CommonCapital 1)"
    }
    Write-Output "TESTS|$($o.Id)|P|Capital|Retrench|DirectTMDShare|OwnerCashMargin|CET1BufferPP|Issuance|P5Lead|O1Final|O2Final"
    foreach($x in $res.Rows){Write-Output "TESTS|$($o.Id)|$($x.Period)|$($x.CapitalPass)|$($x.RetrenchPass)|$(P $x.DirectTMDShare 1)|$(P $x.OwnerCashMargin 1)|$(F $x.CET1Buffer 1)|$(P $x.Issuance 1)|$($x.DirectLeadPass)|$($x.O1FinalPass)|$($x.O2FinalPass)"}
    if($o.EventPeriod -eq 0){Write-Output "TERMINAL|$($o.Id)|g=$(P $o.TerminalGrowth 1)|revenue=$(F $res.TerminalRevenue 1)|NI=$(F $res.TerminalNI 1)|DA=$(F $res.TerminalDA 1)|capex=$(F $res.TerminalCapex 1)|WCinv=$(F $res.TerminalWCInvestment 1)|otherReinv=$(F $res.TerminalOtherReinvestment 1)|netBorrow=$(F $res.TerminalNetBorrowing 1)|OCF=$(F $res.TerminalOCF 1)|reinvRate=$(P $res.TerminalReinvestmentRate 1)|impliedRONC=$(P $res.TerminalRONC 1)|incrementalRONC=$(P $res.IncrementalRONC 1)|terminalIC=$(F $res.TerminalIC 1)"}
}

[decimal]$ProbabilitySum=0;[decimal]$Weighted=0
foreach($z in $Results){$ProbabilitySum+=$z.Result.Outcome.Probability;$Weighted+=$z.Result.Outcome.Probability*$z.Value.PerShare}
Write-Output "WEIGHTED|probabilitySum=$(F $ProbabilitySum 9)|scenarioValue=$(F $Weighted 2)"
