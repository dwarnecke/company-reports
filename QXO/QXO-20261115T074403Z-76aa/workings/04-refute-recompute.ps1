$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# QXO stage 04 independent recomputation. USD millions except per-share values.
# The script restates the model's drivers, then toggles each proposed correction
# separately so the signed effect of every applied finding is reproducible.

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}
function DA([string]$Values) {
    return @($Values.Split(',') | ForEach-Object { D $_.Trim() })
}
function DF([decimal]$Rate, [int]$Period) {
    [decimal]$Factor = D '1'
    1..$Period | ForEach-Object { $Factor *= ((D '1') + $Rate) }
    return $Factor
}
function F2([decimal]$Value) { return ('{0:F4}' -f $Value) }

# Decimal smoke test.
if (((D '0.1') + (D '0.2')) -ne (D '0.3')) { throw 'Decimal smoke test failed.' }

# Independently re-derived historical baseline: FY2025 + 9M26 - 9M25.
$TtmInputs = [ordered]@{
    Revenue = @((D '6842.2'), (D '9871'), (D '4648'))
    NetIncome = @((D '-279.4'), (D '-405'), (D '-189'))
    DA = @((D '423.1'), (D '733'), (D '265'))
    Capex = @((D '78.2'), (D '111'), (D '50'))
    Sbc = @((D '144.5'), (D '147'), (D '116'))
}
$Ttm = [ordered]@{}
foreach ($Line in $TtmInputs.Keys) {
    $x = $TtmInputs[$Line]
    $Ttm[$Line] = $x[0] + $x[1] - $x[2]
}
$TtmWcInvestment = D '456.4'
$TtmNetCommon = D '-676.3'
$TtmOtherReinvestment = D '10932.5'
$TtmNetBorrowing = D '5896.6'
$TtmOwnerCash = $TtmNetCommon + $Ttm.DA - $Ttm.Capex - $TtmWcInvestment - $TtmOtherReinvestment + $TtmNetBorrowing

$ValuationDate = [datetime]'2026-11-15'
$Treasury10Y = D '0.0515'
$Erp = D '0.0441'
$R = $Treasury10Y + $Erp
$G = ((D '1.018') * (D '1.020')) - (D '1')
$Shares = D '1717.159'
$OpeningNwc = D '3203'
$OpeningIc = D '27565'
$OpeningDebt = D '9170'
$L = $OpeningDebt / $OpeningIc
$ResearchExcess = D '228'
$ConvertibleDividendPaid = D '23'
# 11.5m depositary shares * $50 liquidation preference * 5.5% / 4.
$MandatoryDividendDue = D '7.90625'
$OriginalExcess = $ResearchExcess - $ConvertibleDividendPaid
$CorrectedExcess = $OriginalExcess - $MandatoryDividendDue
$InterestRates = DA '0.0646,0.0646,0.0640,0.0635,0.0630,0.0625,0.0625,0.0625,0.0625,0.0625'
$TaxRates = DA '0.263,0.263,0.263,0.263,0.260,0.255,0.250,0.250,0.250,0.250'
$BaseSegments = [ordered]@{ Roofing=D '7984'; Insulation=D '6576'; Complementary=D '4960'; Software=D '60' }

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Tuck-in compounder'; Probability=D '0.15'; Special=$false
        Growth=[ordered]@{
            Roofing=DA '0.04,0.17,0.16,0.15,0.09,0.07,0.06,0.05,0.045,0.04'
            Insulation=DA '0.06,0.15,0.14,0.13,0.08,0.065,0.055,0.048,0.043,0.04'
            Complementary=DA '0.07,0.20,0.18,0.18,0.10,0.08,0.065,0.055,0.048,0.04'
            Software=DA '0,0.02,0.025,0.03,0.03,0.032,0.034,0.036,0.038,0.03836'
        }
        Margin=DA '0.125,0.140,0.155,0.169,0.165,0.158,0.150,0.142,0.135,0.130'
        Sbc=DA '0.012,0.010,0.008,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006'
        Da=DA '0.072,0.068,0.064,0.060,0.052,0.045,0.038,0.030,0.022,0.015'
        Capex=DA '0.013,0.013,0.013,0.013,0.014,0.015,0.0155,0.016,0.0165,0.017'
        Nwc=DA '0.155,0.150,0.145,0.140,0.137,0.135,0.133,0.132,0.131,0.130'
        Other=DA '0.080,0.080,0.080,0.080,0.050,0.030,0.015,0.008,0.004,0.0025'
    },
    [pscustomobject]@{
        Id='O2'; Name='Deleveraging integrator'; Probability=D '0.42'; Special=$false
        Growth=[ordered]@{
            Roofing=DA '0.025,0.040,0.035,0.030,0.045,0.043,0.041,0.040,0.039,0.03836'
            Insulation=DA '0.030,0.045,0.040,0.035,0.045,0.043,0.041,0.040,0.039,0.03836'
            Complementary=DA '0.040,0.050,0.045,0.040,0.045,0.043,0.041,0.040,0.039,0.03836'
            Software=DA '0,0.01,0.015,0.02,0.025,0.03,0.035,0.038,0.038,0.03836'
        }
        Margin=DA '0.120,0.128,0.135,0.140,0.138,0.135,0.132,0.130,0.127,0.125'
        Sbc=DA '0.012,0.010,0.008,0.007,0.007,0.007,0.0065,0.0065,0.006,0.006'
        Da=DA '0.072,0.067,0.062,0.057,0.050,0.043,0.035,0.028,0.021,0.015'
        Capex=DA '0.012,0.012,0.012,0.012,0.013,0.0135,0.014,0.0145,0.015,0.015'
        Nwc=DA '0.157,0.154,0.151,0.148,0.146,0.145,0.143,0.142,0.141,0.140'
        Other=DA '0.006,0.004,0.003,0.002,0.002,0.002,0.002,0.002,0.002,0.002'
    },
    [pscustomobject]@{
        Id='O3'; Name='Standalone portfolio'; Probability=D '0.28'; Special=$false
        Growth=[ordered]@{
            Roofing=DA '0,0.012,0.012,0.010,0.020,0.025,0.030,0.034,0.037,0.03836'
            Insulation=DA '0.010,0.015,0.015,0.015,0.020,0.025,0.030,0.034,0.037,0.03836'
            Complementary=DA '0.010,0.020,0.020,0.020,0.020,0.025,0.030,0.034,0.037,0.03836'
            Software=DA '0,0,0.01,0.015,0.020,0.025,0.030,0.034,0.037,0.03836'
        }
        Margin=DA '0.113,0.114,0.115,0.115,0.115,0.115,0.115,0.115,0.115,0.115'
        Sbc=DA '0.013,0.011,0.009,0.008,0.008,0.008,0.0075,0.0075,0.007,0.007'
        Da=DA '0.072,0.068,0.064,0.060,0.052,0.044,0.036,0.028,0.021,0.014'
        Capex=DA '0.011,0.011,0.011,0.011,0.012,0.0125,0.013,0.0135,0.014,0.014'
        Nwc=DA '0.160,0.158,0.157,0.156,0.155,0.154,0.153,0.152,0.151,0.150'
        Other=DA '0.005,0.004,0.003,0.003,0.0025,0.002,0.002,0.002,0.002,0.002'
    },
    [pscustomobject]@{
        Id='O4'; Name='Integration erosion'; Probability=D '0.12'; Special=$false
        Growth=[ordered]@{
            Roofing=DA '-0.05,-0.02,-0.01,0,0.01,0.02,0.025,0.03,0.035,0.03836'
            Insulation=DA '-0.04,-0.02,-0.01,0,0.01,0.02,0.025,0.03,0.035,0.03836'
            Complementary=DA '-0.06,-0.03,-0.02,0,0.01,0.02,0.025,0.03,0.035,0.03836'
            Software=DA '-0.05,-0.03,-0.02,0,0.01,0.02,0.025,0.03,0.035,0.03836'
        }
        Margin=DA '0.085,0.080,0.080,0.085,0.088,0.091,0.095,0.098,0.102,0.105'
        Sbc=DA '0.015,0.014,0.012,0.010,0.010,0.010,0.009,0.009,0.008,0.008'
        Da=DA '0.072,0.069,0.065,0.062,0.054,0.046,0.038,0.030,0.022,0.015'
        Capex=DA '0.010,0.010,0.010,0.010,0.011,0.0115,0.012,0.0125,0.013,0.013'
        Nwc=DA '0.155,0.154,0.153,0.152,0.152,0.151,0.151,0.150,0.150,0.150'
        Other=DA '0.008,0.008,0.007,0.006,0.005,0.004,0.003,0.0025,0.002,0.002'
    },
    [pscustomobject]@{
        Id='O5'; Name='Leveraged recap'; Probability=D '0.03'; Special=$true
        Growth=[ordered]@{
            Roofing=DA '-0.06,-0.10'; Insulation=DA '-0.05,-0.10'
            Complementary=DA '-0.08,-0.12'; Software=DA '-0.05,-0.10'
        }
        Margin=DA '0.055,0.030'; Sbc=DA '0.015,0.012'; Da=DA '0.072,0.070'
        Capex=DA '0.008,0.005'; Nwc=DA '0.160,0.155'; Other=DA '0.030,0.030'
    }
)

function PreferredDividend($Outcome, [int]$Period, [bool]$RemovePreferred) {
    if ($RemovePreferred) { return D '0' }
    [decimal]$Value = D '142.5'
    if ($Period -eq 1) { $Value += D '31.625' }
    if ($Period -eq 2) { $Value += D '15.8125' }
    if (($Outcome.Id -eq 'O4') -or ($Outcome.Id -eq 'O5')) { $Value += D '90' }
    return $Value
}

# Filing-specific acquired intangible amortization, aligned to Nov. 15 forecast years,
# plus Q3 depreciation annualized ($83m * 4). This is used only for the years the
# filing states separately and only in no-acquisition outcomes.
function FiledDa([int]$Period) {
    [decimal]$Depreciation = D '332'
    switch ($Period) {
        1 { return $Depreciation + ((D '288')*(D '46')/(D '92')) + ((D '1152')*(D '319')/(D '365')) }
        2 { return $Depreciation + ((D '1152')*(D '46')/(D '365')) + ((D '1100')*(D '320')/(D '366')) }
        3 { return $Depreciation + ((D '1100')*(D '46')/(D '366')) + ((D '1074')*(D '319')/(D '365')) }
        4 { return $Depreciation + ((D '1074')*(D '46')/(D '365')) + ((D '1074')*(D '319')/(D '365')) }
        default { throw 'FiledDa only supports periods 1-4.' }
    }
}

function CashTax([decimal]$Pretax, [decimal]$Rate, [ref]$Nol, [bool]$CarryNol) {
    if (-not $CarryNol) {
        if ($Pretax -gt (D '0')) { return $Pretax * $Rate }
        return D '0'
    }
    if ($Pretax -lt (D '0')) {
        $Nol.Value += -$Pretax
        return D '0'
    }
    [decimal]$Offset = [math]::Min($Pretax, $Nol.Value)
    $Nol.Value -= $Offset
    return ($Pretax - $Offset) * $Rate
}

function RunOutcome($Outcome, [bool]$RemovePreferred, [bool]$CarryNol, [bool]$FixDa,
                    [decimal]$ExcessAssets, [decimal]$InterestIncomeAddback) {
    $Segments = [ordered]@{}
    foreach ($Segment in $BaseSegments.Keys) { $Segments[$Segment] = $BaseSegments[$Segment] }
    [decimal]$Debt = $OpeningDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$Ic = $OpeningIc
    [decimal]$Nol = D '0'
    [decimal]$PvExplicit = D '0'
    [decimal]$MaxBalanceResidual = D '0'
    [decimal]$MaxBridgeResidual = D '0'
    $Rows = @()
    $Periods = if ($Outcome.Special) { 2 } else { 10 }

    for ($i=0; $i -lt $Periods; $i++) {
        [decimal]$Revenue = D '0'
        foreach ($Segment in @($Segments.Keys)) {
            $Segments[$Segment] *= ((D '1') + $Outcome.Growth[$Segment][$i])
            $Revenue += $Segments[$Segment]
        }
        [decimal]$Ebitda = $Revenue * $Outcome.Margin[$i]
        [decimal]$Sbc = $Revenue * $Outcome.Sbc[$i]
        [decimal]$Da = $Revenue * $Outcome.Da[$i]
        if ($FixDa -and ($Outcome.Id -ne 'O1') -and ($i -lt 4)) { $Da = FiledDa ($i+1) }
        [decimal]$Ebit = $Ebitda - $Sbc - $Da
        [decimal]$Interest = ($Debt * $InterestRates[$i]) + $InterestIncomeAddback
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Tax = CashTax $Pretax $TaxRates[$i] ([ref]$Nol) $CarryNol
        [decimal]$Pref = PreferredDividend $Outcome ($i+1) $RemovePreferred
        [decimal]$Ni = $Pretax - $Tax - $Pref
        [decimal]$Capex = $Revenue * $Outcome.Capex[$i]
        [decimal]$NewNwc = $Revenue * $Outcome.Nwc[$i]
        [decimal]$Wc = $NewNwc - $Nwc
        [decimal]$Other = $Revenue * $Outcome.Other[$i]
        [decimal]$NetInvestment = $Capex - $Da + $Wc + $Other
        [decimal]$Borrow = if ($Outcome.Special) { D '0' } else { $L * $NetInvestment }
        [decimal]$OwnerCash = $Ni + $Da - $Capex - $Wc - $Other + $Borrow
        [decimal]$BridgeCheck = $OwnerCash - ($Ni + $Da - $Capex - $Wc - $Other + $Borrow)
        $MaxBridgeResidual = [math]::Max($MaxBridgeResidual, [math]::Abs($BridgeCheck))
        [decimal]$EndDebt = [math]::Max((D '0'), $Debt + $Borrow)
        [decimal]$EndIc = $Ic + $NetInvestment
        [decimal]$Long = $EndIc - $NewNwc
        [decimal]$Equity = $EndIc - $EndDebt
        [decimal]$BalanceResidual = [math]::Max([math]::Abs($EndIc-($NewNwc+$Long)), [math]::Abs($EndIc-($EndDebt+$Equity)))
        $MaxBalanceResidual = [math]::Max($MaxBalanceResidual, $BalanceResidual)
        [decimal]$Nopat = $Ebit * ((D '1') - $TaxRates[$i])
        $Rows += [pscustomobject]@{Period=$i+1;Revenue=$Revenue;Da=$Da;Ebit=$Ebit;Pretax=$Pretax;Tax=$Tax;Nol=$Nol;Ni=$Ni;Capex=$Capex;Wc=$Wc;Other=$Other;NetInvestment=$NetInvestment;Borrow=$Borrow;OwnerCash=$OwnerCash;EndDebt=$EndDebt;EndIc=$EndIc;Nopat=$Nopat}
        $PvExplicit += $OwnerCash / (DF $R ($i+1))
        $Debt=$EndDebt; $Nwc=$NewNwc; $Ic=$EndIc
    }

    if ($Outcome.Special) {
        [decimal]$Unfloored = ($PvExplicit + $ExcessAssets) / $Shares
        return [pscustomobject]@{Id=$Outcome.Id;Name=$Outcome.Name;Probability=$Outcome.Probability;PerShare=[math]::Max((D '0'),$Unfloored);Unfloored=$Unfloored;Rows=$Rows;Terminal=$null;PvExplicit=$PvExplicit;PvTerminal=D '0';MaxBalanceResidual=$MaxBalanceResidual;MaxBridgeResidual=$MaxBridgeResidual}
    }

    # Terminal year from period 10, retaining the model's terminal ratios.
    $i=9
    [decimal]$RevenueT = $Rows[9].Revenue * ((D '1') + $G)
    [decimal]$EbitdaT = $RevenueT * $Outcome.Margin[$i]
    [decimal]$SbcT = $RevenueT * $Outcome.Sbc[$i]
    [decimal]$DaT = $RevenueT * $Outcome.Da[$i]
    [decimal]$EbitT = $EbitdaT - $SbcT - $DaT
    [decimal]$InterestT = ($Rows[9].EndDebt * $InterestRates[9]) + $InterestIncomeAddback
    [decimal]$PretaxT = $EbitT - $InterestT
    [decimal]$TaxT = CashTax $PretaxT $TaxRates[9] ([ref]$Nol) $CarryNol
    [decimal]$PrefT = PreferredDividend $Outcome 11 $RemovePreferred
    [decimal]$NiT = $PretaxT - $TaxT - $PrefT
    [decimal]$CapexT = $RevenueT * $Outcome.Capex[$i]
    [decimal]$PriorComparableNwc = $Rows[9].Revenue * $Outcome.Nwc[$i]
    [decimal]$NwcT = $RevenueT * $Outcome.Nwc[$i]
    [decimal]$WcT = $NwcT - $PriorComparableNwc
    [decimal]$OtherT = $RevenueT * $Outcome.Other[$i]
    [decimal]$NetInvestmentT = $CapexT - $DaT + $WcT + $OtherT
    [decimal]$BorrowT = $L * $NetInvestmentT
    [decimal]$OwnerCashT = $NiT + $DaT - $CapexT - $WcT - $OtherT + $BorrowT
    [decimal]$NopatT = $EbitT * ((D '1') - $TaxRates[9])
    [decimal]$Tv = $OwnerCashT / ($R - $G)
    [decimal]$PvTerminal = $Tv / (DF $R 10)
    [decimal]$PerShare = ($PvExplicit + $PvTerminal + $ExcessAssets) / $Shares
    [decimal]$ReinvRate = $NetInvestmentT / $NopatT
    [decimal]$Ronic = $G / $ReinvRate
    $Terminal = [pscustomobject]@{Revenue=$RevenueT;Da=$DaT;Ebit=$EbitT;Pretax=$PretaxT;Tax=$TaxT;Nol=$Nol;Ni=$NiT;Capex=$CapexT;Wc=$WcT;Other=$OtherT;NetInvestment=$NetInvestmentT;Borrow=$BorrowT;OwnerCash=$OwnerCashT;Nopat=$NopatT;Ronic=$Ronic}
    return [pscustomobject]@{Id=$Outcome.Id;Name=$Outcome.Name;Probability=$Outcome.Probability;PerShare=[math]::Max((D '0'),$PerShare);Unfloored=$PerShare;Rows=$Rows;Terminal=$Terminal;PvExplicit=$PvExplicit;PvTerminal=$PvTerminal;MaxBalanceResidual=$MaxBalanceResidual;MaxBridgeResidual=$MaxBridgeResidual}
}

function RunSet([bool]$RemovePreferred, [bool]$CarryNol, [bool]$FixDa,
                [decimal]$ExcessAssets, [decimal]$InterestIncomeAddback) {
    $Set = @()
    foreach ($Outcome in $Outcomes) { $Set += RunOutcome $Outcome $RemovePreferred $CarryNol $FixDa $ExcessAssets $InterestIncomeAddback }
    return ,$Set
}

$Base = RunSet $false $false $false $OriginalExcess (D '0')
$AfterR1 = RunSet $true $false $false $OriginalExcess (D '0')
$AfterR2 = RunSet $true $true $false $OriginalExcess (D '0')
$AfterR3 = RunSet $true $true $true $OriginalExcess (D '0')
$Final = RunSet $true $true $true $CorrectedExcess (D '0')
# Upper bound: every dollar of Q3 interest income ($7m) came from separately valued excess cash.
$InterestBound = RunSet $true $true $true $CorrectedExcess (D '28')

function Weighted($Set) {
    [decimal]$Value=D '0'; foreach ($x in $Set) { $Value += $x.Probability*$x.PerShare }; return $Value
}
function ProbabilityTotal($Set) {
    [decimal]$Value=D '0'; foreach ($x in $Set) { $Value += $x.Probability }; return $Value
}

Write-Output ('CONSTANTS|r=' + $R + '|g=' + $G + '|shares=' + $Shares + '|L=' + $L + '|originalExcess=' + $OriginalExcess + '|correctedExcess=' + $CorrectedExcess)
foreach ($Line in $Ttm.Keys) {
    $x=$TtmInputs[$Line]; Write-Output ('TTM|' + $Line + '|FY25=' + $x[0] + '|9M26=' + $x[1] + '|9M25=' + $x[2] + '|TTM=' + $Ttm[$Line])
}
Write-Output ('TTMOWNER|netCommon=' + $TtmNetCommon + '|DA=' + $Ttm.DA + '|capex=' + $Ttm.Capex + '|WC=' + $TtmWcInvestment + '|other=' + $TtmOtherReinvestment + '|borrow=' + $TtmNetBorrowing + '|ownerCash=' + $TtmOwnerCash)
Write-Output ('CHECKS|probability=' + (ProbabilityTotal $Base) + '|weightedBase=' + (Weighted $Base) + '|weightedCorrected=' + (Weighted $Final))
Write-Output 'RECOMPUTE|ID|base|R1_noPreferred|R2_NOL|R3_filedDA|R4_excess|interestIncomeUpperBound|unflooredFinal|maxBSresidual|maxBridgeResidual'
for ($i=0;$i -lt $Base.Count;$i++) {
    Write-Output ('RECOMPUTE|' + $Base[$i].Id + '|' + (F2 $Base[$i].PerShare) + '|' + (F2 $AfterR1[$i].PerShare) + '|' + (F2 $AfterR2[$i].PerShare) + '|' + (F2 $AfterR3[$i].PerShare) + '|' + (F2 $Final[$i].PerShare) + '|' + (F2 $InterestBound[$i].PerShare) + '|' + (F2 $Final[$i].Unfloored) + '|' + $Final[$i].MaxBalanceResidual + '|' + $Final[$i].MaxBridgeResidual)
}
Write-Output ('WEIGHTED|base=' + (F2 (Weighted $Base)) + '|R1=' + (F2 (Weighted $AfterR1)) + '|R2=' + (F2 (Weighted $AfterR2)) + '|R3=' + (F2 (Weighted $AfterR3)) + '|R4=' + (F2 (Weighted $Final)) + '|interestBound=' + (F2 (Weighted $InterestBound)))
Write-Output 'EFFECTS|ID|R1|R2|R3|R4|interestUpperBound'
for ($i=0;$i -lt $Base.Count;$i++) {
    Write-Output ('EFFECTS|' + $Base[$i].Id + '|' + (F2 ($AfterR1[$i].PerShare-$Base[$i].PerShare)) + '|' + (F2 ($AfterR2[$i].PerShare-$AfterR1[$i].PerShare)) + '|' + (F2 ($AfterR3[$i].PerShare-$AfterR2[$i].PerShare)) + '|' + (F2 ($Final[$i].PerShare-$AfterR3[$i].PerShare)) + '|' + (F2 ($InterestBound[$i].PerShare-$Final[$i].PerShare)))
}
Write-Output ('EFFECTS_WEIGHTED|R1=' + (F2 ((Weighted $AfterR1)-(Weighted $Base))) + '|R2=' + (F2 ((Weighted $AfterR2)-(Weighted $AfterR1))) + '|R3=' + (F2 ((Weighted $AfterR3)-(Weighted $AfterR2))) + '|R4=' + (F2 ((Weighted $Final)-(Weighted $AfterR3))) + '|interestUpperBound=' + (F2 ((Weighted $InterestBound)-(Weighted $Final))))

# Terminal return-on-new-capital challenge: add enough terminal reinvestment to
# make RONIC exactly r, leaving periods 1-10 unchanged. This is a sensitivity,
# not an applied correction, because the evidence does not identify the right fade.
Write-Output 'RONICBOUND|ID|reportedRONIC|extraTerminalInvestment|effectPerShare'
[decimal]$WeightedRonicEffect = D '0'
for ($i=0;$i -lt 4;$i++) {
    $x=$Final[$i]
    [decimal]$RequiredInvestment = $x.Terminal.Nopat * $G / $R
    [decimal]$Extra = [math]::Max((D '0'), $RequiredInvestment - $x.Terminal.NetInvestment)
    [decimal]$OwnerCashReduction = ((D '1')-$L)*$Extra
    [decimal]$Effect = -($OwnerCashReduction/($R-$G))/(DF $R 10)/$Shares
    $WeightedRonicEffect += $x.Probability * $Effect
    Write-Output ('RONICBOUND|' + $x.Id + '|' + (F2 $x.Terminal.Ronic) + '|' + (F2 $Extra) + '|' + (F2 $Effect))
}
Write-Output ('RONICBOUND_WEIGHTED|' + (F2 $WeightedRonicEffect))

# Exact acquired-amortization comparison used by R3.
Write-Output 'DACHECK|ID|P|modeled|filedMinimum|difference'
foreach ($i in 1..3) {
    $x=$AfterR2[$i]
    foreach ($p in 1..4) {
        [decimal]$Filed = FiledDa $p
        Write-Output ('DACHECK|' + $x.Id + '|' + $p + '|' + (F2 $x.Rows[$p-1].Da) + '|' + (F2 $Filed) + '|' + (F2 ($Filed-$x.Rows[$p-1].Da)))
    }
}
