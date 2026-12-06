$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# QXO stage 03 model. All monetary amounts are USD millions; per-share values are USD.
# Inputs are stated here so later stages can change and rerun them.

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function DA([string]$Values) {
    return @($Values.Split(',') | ForEach-Object { D $_.Trim() })
}

function Pct([decimal]$Value) { return ('{0:N2}%' -f ($Value * (D '100'))) }
function Money([decimal]$Value) { return ('{0:N1}' -f $Value) }
function PerShare([decimal]$Value) { return ('$' + ('{0:N2}' -f $Value)) }

# Calculation smoke test required by the analytical policy.
$Smoke = (D '0.1') + (D '0.2')
if ($Smoke -ne (D '0.3')) { throw 'Decimal smoke test failed.' }

# Common constants.
$ValuationDate = [datetime]'2026-11-15'
$Treasury10Y = D '0.0515'       # Treasury, 2026-11-13
$ImpliedErp = D '0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout
$R = $Treasury10Y + $ImpliedErp
$TerminalGrowth = ((D '1.018') * (D '1.020')) - (D '1')
$Shares = D '1717.159'
$ResearchExcessAssets = D '228'
$KnownPostBalanceSheetDividend = D '23' # paid 2026-11-15 on the 9% convertible preferred
$ExcessAssets = $ResearchExcessAssets - $KnownPostBalanceSheetDividend

# September 30, 2026 opening operating balance sheet.
$OperatingCash = D '300'
$Receivables = D '2817'
$Inventory = D '2542'
$VendorRebates = D '629'
$Prepaids = D '210'
$Ppe = D '1240'
$Goodwill = D '14536'
$Intangibles = D '10767'
$OperatingLeaseAsset = D '1119'
$OtherOperatingAssets = D '82'
$Payables = D '1743'
$Accrued = D '1252'
$DeferredTaxes = D '2422'
$OperatingLeaseLiabilities = D '1107'
$OtherOperatingLiabilities = D '153'
$OpeningNwc = $Receivables + $Inventory + $VendorRebates + $Prepaids - $Payables - $Accrued
$OpeningInvestedCapital = $OperatingCash + $Receivables + $Inventory + $VendorRebates + $Prepaids + $Ppe + $Goodwill + $Intangibles + $OperatingLeaseAsset + $OtherOperatingAssets - $Payables - $Accrued - $DeferredTaxes - $OperatingLeaseLiabilities - $OtherOperatingLiabilities
$OpeningDebt = (D '8978') + (D '192')
$L = $OpeningDebt / $OpeningInvestedCapital

$BaseSegments = [ordered]@{
    Roofing = D '7984'          # Q3 2026 annualized
    Insulation = D '6576'
    Complementary = D '4960'
    Software = D '60'
}

# Latest-quarter annualized diagnostics used in every period-1 comparison.
$LatestQuarterRevenue = (D '4895') * (D '4')
$LatestQuarterEbitdaMargin = (D '557') / (D '4895')
$LatestQuarterCapex = ((D '111') - (D '54')) * (D '4')
$LatestQuarterDa = (((D '188') + (D '545')) - ((D '105') + (D '257'))) * (D '4')
$LatestQuarterTaxRate = D '0.263'
$LatestQuarterCapexPct = $LatestQuarterCapex / $LatestQuarterRevenue
$LatestQuarterDaPct = $LatestQuarterDa / $LatestQuarterRevenue

$InterestRates = DA '0.0646,0.0646,0.0640,0.0635,0.0630,0.0625,0.0625,0.0625,0.0625,0.0625'
$TaxRates = DA '0.263,0.263,0.263,0.263,0.260,0.255,0.250,0.250,0.250,0.250'

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Tuck-in compounder'; Probability=D '0.15'; Special=$false
        Growth=[ordered]@{
            Roofing=DA '0.04,0.17,0.16,0.15,0.09,0.07,0.06,0.05,0.045,0.04'
            Insulation=DA '0.06,0.15,0.14,0.13,0.08,0.065,0.055,0.048,0.043,0.04'
            Complementary=DA '0.07,0.20,0.18,0.18,0.10,0.08,0.065,0.055,0.048,0.04'
            Software=DA '0,0.02,0.025,0.03,0.03,0.032,0.034,0.036,0.038,0.03836'
        }
        EbitdaMargin=DA '0.125,0.140,0.155,0.169,0.165,0.158,0.150,0.142,0.135,0.130'
        SbcPct=DA '0.012,0.010,0.008,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006'
        DaPct=DA '0.072,0.068,0.064,0.060,0.052,0.045,0.038,0.030,0.022,0.015'
        CapexPct=DA '0.013,0.013,0.013,0.013,0.014,0.015,0.0155,0.016,0.0165,0.017'
        NwcPct=DA '0.155,0.150,0.145,0.140,0.137,0.135,0.133,0.132,0.131,0.130'
        OtherPct=DA '0.080,0.080,0.080,0.080,0.050,0.030,0.015,0.008,0.004,0.0025'
    },
    [pscustomobject]@{
        Id='O2'; Name='Deleveraging integrator'; Probability=D '0.42'; Special=$false
        Growth=[ordered]@{
            Roofing=DA '0.025,0.040,0.035,0.030,0.045,0.043,0.041,0.040,0.039,0.03836'
            Insulation=DA '0.030,0.045,0.040,0.035,0.045,0.043,0.041,0.040,0.039,0.03836'
            Complementary=DA '0.040,0.050,0.045,0.040,0.045,0.043,0.041,0.040,0.039,0.03836'
            Software=DA '0,0.01,0.015,0.02,0.025,0.03,0.035,0.038,0.038,0.03836'
        }
        EbitdaMargin=DA '0.120,0.128,0.135,0.140,0.138,0.135,0.132,0.130,0.127,0.125'
        SbcPct=DA '0.012,0.010,0.008,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006'
        DaPct=DA '0.072,0.067,0.062,0.057,0.050,0.043,0.035,0.028,0.021,0.015'
        CapexPct=DA '0.012,0.012,0.012,0.012,0.013,0.0135,0.014,0.0145,0.015,0.015'
        NwcPct=DA '0.157,0.154,0.151,0.148,0.146,0.145,0.143,0.142,0.141,0.140'
        OtherPct=DA '0.006,0.004,0.003,0.002,0.002,0.002,0.002,0.002,0.002,0.002'
    },
    [pscustomobject]@{
        Id='O3'; Name='Standalone portfolio'; Probability=D '0.28'; Special=$false
        Growth=[ordered]@{
            Roofing=DA '0,0.012,0.012,0.010,0.020,0.025,0.030,0.034,0.037,0.03836'
            Insulation=DA '0.010,0.015,0.015,0.015,0.020,0.025,0.030,0.034,0.037,0.03836'
            Complementary=DA '0.010,0.020,0.020,0.020,0.020,0.025,0.030,0.034,0.037,0.03836'
            Software=DA '0,0,0.01,0.015,0.020,0.025,0.030,0.034,0.037,0.03836'
        }
        EbitdaMargin=DA '0.113,0.114,0.115,0.115,0.115,0.115,0.115,0.115,0.115,0.115'
        SbcPct=DA '0.013,0.011,0.009,0.008,0.008,0.008,0.0075,0.0075,0.007,0.007'
        DaPct=DA '0.072,0.068,0.064,0.060,0.052,0.044,0.036,0.028,0.021,0.014'
        CapexPct=DA '0.011,0.011,0.011,0.011,0.012,0.0125,0.013,0.0135,0.014,0.014'
        NwcPct=DA '0.160,0.158,0.157,0.156,0.155,0.154,0.153,0.152,0.151,0.150'
        OtherPct=DA '0.005,0.004,0.003,0.003,0.0025,0.002,0.002,0.002,0.002,0.002'
    },
    [pscustomobject]@{
        Id='O4'; Name='Integration erosion'; Probability=D '0.12'; Special=$false
        Growth=[ordered]@{
            Roofing=DA '-0.05,-0.02,-0.01,0,0.01,0.02,0.025,0.03,0.035,0.03836'
            Insulation=DA '-0.04,-0.02,-0.01,0,0.01,0.02,0.025,0.03,0.035,0.03836'
            Complementary=DA '-0.06,-0.03,-0.02,0,0.01,0.02,0.025,0.03,0.035,0.03836'
            Software=DA '-0.05,-0.03,-0.02,0,0.01,0.02,0.025,0.03,0.035,0.03836'
        }
        EbitdaMargin=DA '0.085,0.080,0.080,0.085,0.088,0.091,0.095,0.098,0.102,0.105'
        SbcPct=DA '0.015,0.014,0.012,0.010,0.010,0.010,0.009,0.009,0.008,0.008'
        DaPct=DA '0.072,0.069,0.065,0.062,0.054,0.046,0.038,0.030,0.022,0.015'
        CapexPct=DA '0.010,0.010,0.010,0.010,0.011,0.0115,0.012,0.0125,0.013,0.013'
        NwcPct=DA '0.155,0.154,0.153,0.152,0.152,0.151,0.151,0.150,0.150,0.150'
        OtherPct=DA '0.008,0.008,0.007,0.006,0.005,0.004,0.003,0.0025,0.002,0.002'
    },
    [pscustomobject]@{
        Id='O5'; Name='Leveraged recap'; Probability=D '0.03'; Special=$true
        Growth=[ordered]@{
            Roofing=DA '-0.06,-0.10'
            Insulation=DA '-0.05,-0.10'
            Complementary=DA '-0.08,-0.12'
            Software=DA '-0.05,-0.10'
        }
        EbitdaMargin=DA '0.055,0.030'
        SbcPct=DA '0.015,0.012'
        DaPct=DA '0.072,0.070'
        CapexPct=DA '0.008,0.005'
        NwcPct=DA '0.160,0.155'
        OtherPct=DA '0.030,0.030'
    }
)

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$Factor = D '1'
    1..$Period | ForEach-Object { $Factor = $Factor * ((D '1') + $Rate) }
    return $Factor
}

function Get-PreferredDividend($Outcome, [int]$Period) {
    # Series C remains outstanding in every representative path because every modeled
    # common value is below its $23.25 conversion price: $3bn * 4.75% = $142.5m.
    [decimal]$Dividend = D '142.5'
    # Series B mandatory dividends run through May 15, 2028: four quarterly payments
    # in period 1 and two in period 2.
    if ($Period -eq 1) { $Dividend += D '31.625' }
    if ($Period -eq 2) { $Dividend += D '15.8125' }
    # The 9% convertible preferred is treated as converted in O1-O3, whose modeled
    # common values exceed $4.566. It remains outstanding in O4 and O5.
    if (($Outcome.Id -eq 'O4') -or ($Outcome.Id -eq 'O5')) { $Dividend += D '90' }
    return $Dividend
}

function Get-TerminalFlow($LastRow, $Outcome, [decimal]$FinancingShare, [int]$RatioIndex) {
    [decimal]$Revenue = $LastRow.Revenue * ((D '1') + $TerminalGrowth)
    [decimal]$Ebitda = $Revenue * $Outcome.EbitdaMargin[$RatioIndex]
    [decimal]$Sbc = $Revenue * $Outcome.SbcPct[$RatioIndex]
    [decimal]$Da = $Revenue * $Outcome.DaPct[$RatioIndex]
    [decimal]$Ebit = $Ebitda - $Sbc - $Da
    [decimal]$Interest = $LastRow.EndDebt * $InterestRates[9]
    [decimal]$Pretax = $Ebit - $Interest
    [decimal]$Tax = if ($Pretax -gt (D '0')) { $Pretax * $TaxRates[9] } else { D '0' }
    [decimal]$PreferredDividend = Get-PreferredDividend $Outcome 11
    [decimal]$Ni = $Pretax - $Tax - $PreferredDividend
    [decimal]$Capex = $Revenue * $Outcome.CapexPct[$RatioIndex]
    [decimal]$PriorComparableNwc = $LastRow.Revenue * $Outcome.NwcPct[$RatioIndex]
    [decimal]$Nwc = $Revenue * $Outcome.NwcPct[$RatioIndex]
    [decimal]$WcInvestment = $Nwc - $PriorComparableNwc
    [decimal]$Other = $Revenue * $Outcome.OtherPct[$RatioIndex]
    [decimal]$NetInvestment = $Capex - $Da + $WcInvestment + $Other
    [decimal]$NetBorrowing = $FinancingShare * $NetInvestment
    [decimal]$OwnerCash = $Ni + $Da - $Capex - $WcInvestment - $Other + $NetBorrowing
    [decimal]$Nopat = $Ebit * ((D '1') - $TaxRates[9])
    return [pscustomobject]@{
        Revenue=$Revenue; Ebitda=$Ebitda; Sbc=$Sbc; Da=$Da; Ebit=$Ebit; Interest=$Interest
        Pretax=$Pretax; Tax=$Tax; PreferredDividend=$PreferredDividend; Ni=$Ni; Capex=$Capex; Nwc=$Nwc; WcInvestment=$WcInvestment
        Other=$Other; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
        OwnerCash=$OwnerCash; Nopat=$Nopat
    }
}

function Get-OperatingModel($Outcome, [decimal]$FinancingShare) {
    $SegmentRevenue = [ordered]@{}
    foreach ($Segment in $BaseSegments.Keys) { $SegmentRevenue[$Segment] = $BaseSegments[$Segment] }
    [decimal]$Debt = $OpeningDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$InvestedCapital = $OpeningInvestedCapital
    $Rows = @()
    $CashFlows = @()
    [decimal]$PvCashFlows = D '0'

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$Revenue = D '0'
        $SegmentSnapshot = [ordered]@{}
        foreach ($Segment in @($SegmentRevenue.Keys)) {
            $SegmentRevenue[$Segment] = $SegmentRevenue[$Segment] * ((D '1') + $Outcome.Growth[$Segment][$i])
            $SegmentSnapshot[$Segment] = $SegmentRevenue[$Segment]
            $Revenue += $SegmentRevenue[$Segment]
        }
        [decimal]$Ebitda = $Revenue * $Outcome.EbitdaMargin[$i]
        [decimal]$Sbc = $Revenue * $Outcome.SbcPct[$i]
        [decimal]$Da = $Revenue * $Outcome.DaPct[$i]
        [decimal]$Ebit = $Ebitda - $Sbc - $Da
        [decimal]$Interest = $Debt * $InterestRates[$i]
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Tax = if ($Pretax -gt (D '0')) { $Pretax * $TaxRates[$i] } else { D '0' }
        [decimal]$PreferredDividend = Get-PreferredDividend $Outcome ($i+1)
        [decimal]$Ni = $Pretax - $Tax - $PreferredDividend
        [decimal]$Capex = $Revenue * $Outcome.CapexPct[$i]
        [decimal]$NewNwc = $Revenue * $Outcome.NwcPct[$i]
        [decimal]$WcInvestment = $NewNwc - $Nwc
        [decimal]$Other = $Revenue * $Outcome.OtherPct[$i]
        [decimal]$NetInvestment = $Capex - $Da + $WcInvestment + $Other
        [decimal]$NetBorrowing = $FinancingShare * $NetInvestment
        [decimal]$OwnerCash = $Ni + $Da - $Capex - $WcInvestment - $Other + $NetBorrowing
        [decimal]$EndDebt = [math]::Max((D '0'), ($Debt + $NetBorrowing))
        [decimal]$EndInvestedCapital = $InvestedCapital + $NetInvestment
        [decimal]$Nopat = $Ebit * ((D '1') - $TaxRates[$i])
        $Row = [pscustomobject]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Roofing=$SegmentSnapshot.Roofing; Insulation=$SegmentSnapshot.Insulation
            Complementary=$SegmentSnapshot.Complementary; Software=$SegmentSnapshot.Software
            Revenue=$Revenue; Ebitda=$Ebitda; EbitdaMargin=$Outcome.EbitdaMargin[$i]
            Sbc=$Sbc; Da=$Da; Ebit=$Ebit; Interest=$Interest; Pretax=$Pretax; Tax=$Tax
            PreferredDividend=$PreferredDividend; Ni=$Ni
            Capex=$Capex; WcInvestment=$WcInvestment; Other=$Other; NetInvestment=$NetInvestment
            NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; EndNwc=$NewNwc
            EndLongLived=($EndInvestedCapital-$NewNwc); EndInvestedCapital=$EndInvestedCapital
            EndDebt=$EndDebt; EndOperatingEquity=($EndInvestedCapital-$EndDebt); Nopat=$Nopat
        }
        $Rows += $Row
        $CashFlows += $OwnerCash
        $PvCashFlows += $OwnerCash / (Get-DiscountFactor $R ($i+1))
        $Debt = $EndDebt
        $Nwc = $NewNwc
        $InvestedCapital = $EndInvestedCapital
    }

    $Terminal = Get-TerminalFlow $Rows[9] $Outcome $FinancingShare 9
    [decimal]$TerminalValue = $Terminal.OwnerCash / ($R - $TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue / (Get-DiscountFactor $R 10)
    [decimal]$EquityValue = $PvCashFlows + $PvTerminal + $ExcessAssets
    [decimal]$UnflooredPerShare = $EquityValue / $Shares
    [decimal]$FlooredPerShare = [math]::Max((D '0'), $UnflooredPerShare)

    # Hold the year-4 (2030) ratios at the terminal date instead of allowing the fade.
    $PreFadeTerminal = Get-TerminalFlow $Rows[9] $Outcome $FinancingShare 3
    [decimal]$PreFadeTv = $PreFadeTerminal.OwnerCash / ($R - $TerminalGrowth)
    [decimal]$PreFadePerShare = ($PvCashFlows + ($PreFadeTv / (Get-DiscountFactor $R 10)) + $ExcessAssets) / $Shares

    # Rate sensitivity uses the same cash flows and changes only r, as required.
    $RateSensitivity = [ordered]@{}
    foreach ($Rate in @((($R - (D '0.01'))),$R,(($R + (D '0.01'))))) {
        [decimal]$Pv = D '0'
        for ($i=0; $i -lt 10; $i++) { $Pv += $CashFlows[$i] / (Get-DiscountFactor $Rate ($i+1)) }
        [decimal]$Tv = $Terminal.OwnerCash / ($Rate - $TerminalGrowth)
        [decimal]$Value = ($Pv + ($Tv / (Get-DiscountFactor $Rate 10)) + $ExcessAssets) / $Shares
        $RateSensitivity[(Pct $Rate)] = [math]::Max((D '0'),$Value)
    }

    [decimal]$ReinvestmentRate = if ($Terminal.Nopat -ne (D '0')) { $Terminal.NetInvestment / $Terminal.Nopat } else { D '0' }
    [decimal]$ImpliedRonic = if ($ReinvestmentRate -ne (D '0')) { $TerminalGrowth / $ReinvestmentRate } else { D '0' }
    [decimal]$BsRonic = if ($Terminal.NetInvestment -ne (D '0')) { ($Terminal.Nopat - $Rows[9].Nopat) / $Terminal.NetInvestment } else { D '0' }
    [decimal]$TerminalRoic = if ($Rows[9].EndInvestedCapital -ne (D '0')) { $Terminal.Nopat / $Rows[9].EndInvestedCapital } else { D '0' }

    return [pscustomobject]@{
        Outcome=$Outcome; FinancingShare=$FinancingShare; Rows=$Rows; CashFlows=$CashFlows
        Terminal=$Terminal; TerminalValue=$TerminalValue; PvCashFlows=$PvCashFlows
        PvTerminal=$PvTerminal; EquityValue=$EquityValue; UnflooredPerShare=$UnflooredPerShare
        PerShare=$FlooredPerShare; PreFadePerShare=$PreFadePerShare; RateSensitivity=$RateSensitivity
        ReinvestmentRate=$ReinvestmentRate; ImpliedRonic=$ImpliedRonic; BsRonic=$BsRonic
        TerminalRoic=$TerminalRoic
    }
}

function Get-RecapModel($Outcome) {
    $SegmentRevenue = [ordered]@{}
    foreach ($Segment in $BaseSegments.Keys) { $SegmentRevenue[$Segment] = $BaseSegments[$Segment] }
    [decimal]$Debt = $OpeningDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$InvestedCapital = $OpeningInvestedCapital
    $Rows = @()
    [decimal]$PvCashFlows = D '0'
    for ($i=0; $i -lt 2; $i++) {
        [decimal]$Revenue = D '0'
        $SegmentSnapshot = [ordered]@{}
        foreach ($Segment in @($SegmentRevenue.Keys)) {
            $SegmentRevenue[$Segment] = $SegmentRevenue[$Segment] * ((D '1') + $Outcome.Growth[$Segment][$i])
            $SegmentSnapshot[$Segment] = $SegmentRevenue[$Segment]
            $Revenue += $SegmentRevenue[$Segment]
        }
        [decimal]$Ebitda = $Revenue * $Outcome.EbitdaMargin[$i]
        [decimal]$Sbc = $Revenue * $Outcome.SbcPct[$i]
        [decimal]$Da = $Revenue * $Outcome.DaPct[$i]
        [decimal]$Ebit = $Ebitda - $Sbc - $Da
        [decimal]$Interest = $Debt * $InterestRates[$i]
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Tax = D '0'
        [decimal]$PreferredDividend = Get-PreferredDividend $Outcome ($i+1)
        [decimal]$Ni = $Pretax - $PreferredDividend
        [decimal]$Capex = $Revenue * $Outcome.CapexPct[$i]
        [decimal]$NewNwc = $Revenue * $Outcome.NwcPct[$i]
        [decimal]$WcInvestment = $NewNwc - $Nwc
        [decimal]$Other = $Revenue * $Outcome.OtherPct[$i]
        [decimal]$NetInvestment = $Capex - $Da + $WcInvestment + $Other
        [decimal]$NetBorrowing = D '0'
        [decimal]$OwnerCash = $Ni + $Da - $Capex - $WcInvestment - $Other
        [decimal]$EndInvestedCapital = $InvestedCapital + $NetInvestment
        $Row = [pscustomobject]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Roofing=$SegmentSnapshot.Roofing; Insulation=$SegmentSnapshot.Insulation
            Complementary=$SegmentSnapshot.Complementary; Software=$SegmentSnapshot.Software
            Revenue=$Revenue; Ebitda=$Ebitda; EbitdaMargin=$Outcome.EbitdaMargin[$i]
            Sbc=$Sbc; Da=$Da; Ebit=$Ebit; Interest=$Interest; Pretax=$Pretax; Tax=$Tax
            PreferredDividend=$PreferredDividend; Ni=$Ni
            Capex=$Capex; WcInvestment=$WcInvestment; Other=$Other; NetInvestment=$NetInvestment
            NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; EndNwc=$NewNwc
            EndLongLived=($EndInvestedCapital-$NewNwc); EndInvestedCapital=$EndInvestedCapital
            EndDebt=$Debt; EndOperatingEquity=($EndInvestedCapital-$Debt); Nopat=$Ebit
        }
        $Rows += $Row
        $PvCashFlows += $OwnerCash / (Get-DiscountFactor $R ($i+1))
        $Nwc=$NewNwc
        $InvestedCapital=$EndInvestedCapital
    }
    [decimal]$CommonRecovery = D '0'
    [decimal]$UnflooredEquityValue = $PvCashFlows + $ExcessAssets + ($CommonRecovery / (Get-DiscountFactor $R 2))
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $Shares
    [decimal]$PerShare = [math]::Max((D '0'),$UnflooredPerShare)
    return [pscustomobject]@{
        Outcome=$Outcome; FinancingShare=(D '0'); Rows=$Rows; PvCashFlows=$PvCashFlows
        EquityValue=$UnflooredEquityValue; UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
        CommonRecovery=$CommonRecovery; ZeroBorrowPerShare=$PerShare
    }
}

$Results = @()
foreach ($Outcome in $Outcomes) {
    if ($Outcome.Special) {
        $Results += Get-RecapModel $Outcome
    } else {
        $Model = Get-OperatingModel $Outcome $L
        $ZeroBorrow = Get-OperatingModel $Outcome (D '0')
        $Model | Add-Member -NotePropertyName ZeroBorrowPerShare -NotePropertyValue $ZeroBorrow.PerShare
        $Results += $Model
    }
}

Write-Output ('SMOKE|' + $Smoke)
Write-Output ('CONSTANTS|r=' + (Pct $R) + '|Treasury=' + (Pct $Treasury10Y) + '|ERP=' + (Pct $ImpliedErp) + '|g=' + (Pct $TerminalGrowth) + '|shares=' + (Money $Shares) + '|researchExcess=' + (Money $ResearchExcessAssets) + '|postBSdividend=' + (Money $KnownPostBalanceSheetDividend) + '|modelExcess=' + (Money $ExcessAssets) + '|openingNWC=' + (Money $OpeningNwc) + '|openingIC=' + (Money $OpeningInvestedCapital) + '|openingDebt=' + (Money $OpeningDebt) + '|L=' + (Pct $L))
Write-Output ('RUNRATE|revenue=' + (Money $LatestQuarterRevenue) + '|EBITDAmargin=' + (Pct $LatestQuarterEbitdaMargin) + '|capex=' + (Money $LatestQuarterCapex) + '|capexPct=' + (Pct $LatestQuarterCapexPct) + '|D&A=' + (Money $LatestQuarterDa) + '|D&APct=' + (Pct $LatestQuarterDaPct) + '|tax=' + (Pct $LatestQuarterTaxRate))

foreach ($Result in $Results) {
    Write-Output ('OUTCOME|' + $Result.Outcome.Id + '|' + $Result.Outcome.Name)
    [decimal]$P1Remainder2026 = $Result.Rows[0].Revenue * (D '46') / (D '365')
    [decimal]$P1FirstNineMonths2027 = $Result.Rows[0].Revenue * (D '273') / (D '365')
    [decimal]$P1PartialQ42027 = $Result.Rows[0].Revenue * (D '46') / (D '365')
    Write-Output ('P1COMP|2026-11-16_to_2026-12-31=' + (Money $P1Remainder2026) + '|2027-01-01_to_2027-09-30=' + (Money $P1FirstNineMonths2027) + '|2027-10-01_to_2027-11-15=' + (Money $P1PartialQ42027) + '|total=' + (Money $Result.Rows[0].Revenue))
    Write-Output ('P1COMPARE|Revenue=' + (Money $Result.Rows[0].Revenue) + '|RevenueVsRun=' + (Pct (($Result.Rows[0].Revenue/$LatestQuarterRevenue)-(D '1'))) + '|Margin=' + (Pct $Result.Outcome.EbitdaMargin[0]) + '|MarginVsRun=' + (Pct (($Result.Outcome.EbitdaMargin[0]/$LatestQuarterEbitdaMargin)-(D '1'))) + '|CapexPct=' + (Pct $Result.Outcome.CapexPct[0]) + '|CapexVsRun=' + (Pct (($Result.Outcome.CapexPct[0]/$LatestQuarterCapexPct)-(D '1'))) + '|D&APct=' + (Pct $Result.Outcome.DaPct[0]) + '|D&AVsRun=' + (Pct (($Result.Outcome.DaPct[0]/$LatestQuarterDaPct)-(D '1'))) + '|Tax=' + (Pct $(if ($Result.Outcome.Special) { D '0' } else { $TaxRates[0] })))
    Write-Output 'SCHEDULE|P|End|Roof|Insulation|Complementary|Software|Revenue|EBITDA|SBC|D&A|EBIT|Interest|Tax|Preferred dividends|NI common|Capex|WC inv.|Other reinv.|Net borrow|Owner cash'
    foreach ($Row in $Result.Rows) {
        Write-Output ('ROW|' + $Row.Period + '|' + $Row.EndDate + '|' + (Money $Row.Roofing) + '|' + (Money $Row.Insulation) + '|' + (Money $Row.Complementary) + '|' + (Money $Row.Software) + '|' + (Money $Row.Revenue) + '|' + (Money $Row.Ebitda) + '|' + (Money $Row.Sbc) + '|' + (Money $Row.Da) + '|' + (Money $Row.Ebit) + '|' + (Money $Row.Interest) + '|' + (Money $Row.Tax) + '|' + (Money $Row.PreferredDividend) + '|' + (Money $Row.Ni) + '|' + (Money $Row.Capex) + '|' + (Money $Row.WcInvestment) + '|' + (Money $Row.Other) + '|' + (Money $Row.NetBorrowing) + '|' + (Money $Row.OwnerCash))
    }
    Write-Output 'BALANCE|P|End NWC|End long-lived assets|End invested capital|End debt|End operating common equity'
    foreach ($Row in $Result.Rows) {
        Write-Output ('BSROW|' + $Row.Period + '|' + (Money $Row.EndNwc) + '|' + (Money $Row.EndLongLived) + '|' + (Money $Row.EndInvestedCapital) + '|' + (Money $Row.EndDebt) + '|' + (Money $Row.EndOperatingEquity))
    }
    if (-not $Result.Outcome.Special) {
        Write-Output ('TERMINAL|Revenue=' + (Money $Result.Terminal.Revenue) + '|EBITDA=' + (Money $Result.Terminal.Ebitda) + '|D&A=' + (Money $Result.Terminal.Da) + '|Capex=' + (Money $Result.Terminal.Capex) + '|WCinv=' + (Money $Result.Terminal.WcInvestment) + '|Other=' + (Money $Result.Terminal.Other) + '|NetInv=' + (Money $Result.Terminal.NetInvestment) + '|NetBorrow=' + (Money $Result.Terminal.NetBorrowing) + '|PreferredDiv=' + (Money $Result.Terminal.PreferredDividend) + '|OwnerCash=' + (Money $Result.Terminal.OwnerCash) + '|TV=' + (Money $Result.TerminalValue))
        Write-Output ('RETURNS|reinvestmentRate=' + (Pct $Result.ReinvestmentRate) + '|g/reinvestment=' + (Pct $Result.ImpliedRonic) + '|deltaNOPAT/deltaIC=' + (Pct $Result.BsRonic) + '|terminalROIC=' + (Pct $Result.TerminalRoic))
        $SensText = @($Result.RateSensitivity.GetEnumerator() | ForEach-Object { $_.Key + '=' + (PerShare $_.Value) }) -join '|'
        Write-Output ('VALUE|PVexplicit=' + (Money $Result.PvCashFlows) + '|PVterminal=' + (Money $Result.PvTerminal) + '|equity=' + (Money $Result.EquityValue) + '|unfloored=' + (PerShare $Result.UnflooredPerShare) + '|reported=' + (PerShare $Result.PerShare) + '|zeroBorrow=' + (PerShare $Result.ZeroBorrowPerShare) + '|preFade=' + (PerShare $Result.PreFadePerShare) + '|' + $SensText)
    } else {
        Write-Output ('RECAP|PVpreEvent=' + (Money $Result.PvCashFlows) + '|excess=' + (Money $ExcessAssets) + '|recovery=' + (Money $Result.CommonRecovery) + '|unfloored=' + (PerShare $Result.UnflooredPerShare) + '|reported=' + (PerShare $Result.PerShare))
    }
}

[decimal]$ProbabilityTotal = D '0'
[decimal]$WeightedValue = D '0'
foreach ($Result in $Results) {
    $ProbabilityTotal += $Result.Outcome.Probability
    $WeightedValue += $Result.Outcome.Probability * $Result.PerShare
}
Write-Output ('WEIGHTED|probability=' + $ProbabilityTotal + '|value=' + (PerShare $WeightedValue))
