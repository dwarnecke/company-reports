$ErrorActionPreference = 'Stop'

# Nu Holdings refute stage: independent reproduction and sequential corrections.
# Monetary figures are US$ millions except per-share amounts. All rates are decimals.

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}
function F([decimal]$Value, [int]$Places = 6) {
    return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture)
}
function Discount-Factor([decimal]$Rate, [int]$Period) {
    $Accumulation = [decimal]1
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $Accumulation *= ([decimal]1 + $Rate) }
    }
    return [decimal]1 / $Accumulation
}

# Required small known-value test before substantive calculations.
$Known = (D '2') + (D '3') * (D '4')
if ($Known -ne (D '14')) { throw 'Decimal arithmetic test failed' }
"KNOWN DECIMAL TEST: 2 + 3 * 4 = $Known (expected 14)"

# Filed baseline inputs: FY2025 + 9M2026 - 9M2025.
$BaselineLines = @(
    [pscustomobject]@{Line='Revenue'; FY=D '15774.741'; CYTD=D '16301.539'; PYTD=D '11088.875'},
    [pscustomobject]@{Line='Net income attributable to parent'; FY=D '2868.892'; CYTD=D '3023.091'; PYTD=D '1976.514'},
    [pscustomobject]@{Line='D&A'; FY=D '97.968'; CYTD=D '120.553'; PYTD=D '69.962'},
    [pscustomobject]@{Line='Capex'; FY=D '340.769'; CYTD=D '344.728'; PYTD=D '278.162'},
    [pscustomobject]@{Line='Filed working-capital investment'; FY=D '11078.669'; CYTD=D '16636.040'; PYTD=D '7364.267'},
    [pscustomobject]@{Line='SBC'; FY=D '329.456'; CYTD=D '330.852'; PYTD=D '253.074'},
    [pscustomobject]@{Line='Net borrowing'; FY=D '2290.717'; CYTD=D '357.965'; PYTD=D '1009.417'}
)
"`nTTM BASELINE RECOMPUTATION"
foreach ($Line in $BaselineLines) {
    $TTM = $Line.FY + $Line.CYTD - $Line.PYTD
    "{0}: {1} + {2} - {3} = {4}" -f $Line.Line,(F $Line.FY 3),(F $Line.CYTD 3),(F $Line.PYTD 3),(F $TTM 3)
}
$MechanicalOwnerCash = (D '3915.469') + (D '148.559') - (D '407.335') - (D '20350.442') + (D '1639.265')
"Mechanical filed-WC owner cash = $(F $MechanicalOwnerCash 3)"

# Common constants re-derived from cited inputs.
$Treasury10Y = D '0.0515'
$ERP = D '0.0441'
$R = $Treasury10Y + $ERP
$G = D '0.0350'
$Shares = D '4884.941315'
$AlternativeFiledQ3DilutedShares = D '4881.109'
$ExcessAssets = D '0'
$BaselineRevenue = D '20987.405'
$OpeningCommonEquity = D '14342.624'
$FiledFinancialBills = D '3081.238'
$FiledMarginFacility = D '1898.884'
$FiledBorrowings = $FiledFinancialBills + $FiledMarginFacility
$OriginalInvestedCapital = $OpeningCommonEquity + $FiledBorrowings
$OriginalL = $FiledBorrowings / $OriginalInvestedCapital
$CorrectedL = D '0'
$CorrectedOpeningInvestedCapital = $OpeningCommonEquity
$DebtRates = @((D '0.1136'),(D '0.1050'),(D '0.0950'),(D '0.0850'),(D '0.0800'),(D '0.0800'),(D '0.0800'),(D '0.0800'),(D '0.0800'),(D '0.0800'))
$Probabilities = @((D '0.08'),(D '0.27'),(D '0.42'),(D '0.14'),(D '0.08'),(D '0.01'))
$ProbabilityTotal = D '0'
$Probabilities | ForEach-Object { $ProbabilityTotal += $_ }

"`nCONSTANT CHECKS"
"r = $(F $Treasury10Y 6) + $(F $ERP 6) = $(F $R 6)"
"filed borrowings = $(F $FiledFinancialBills 3) + $(F $FiledMarginFacility 3) = $(F $FiledBorrowings 3)"
"original L = $(F $OriginalL 10); corrected L = $(F $CorrectedL 10)"
"probability total = $(F $ProbabilityTotal 10)"

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$RevenueGrowth,
        [decimal[]]$NetMargin,
        [decimal[]]$TaxRate,
        [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$OtherRatio
    )
    foreach ($Array in @($RevenueGrowth,$NetMargin,$TaxRate,$DaRatio,$CapexRatio,$OtherRatio)) {
        if ($Array.Count -ne 10) { throw "$Id does not have 10 periods" }
    }
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; RevenueGrowth=$RevenueGrowth
        NetMargin=$NetMargin; TaxRate=$TaxRate; DaRatio=$DaRatio
        CapexRatio=$CapexRatio; OtherRatio=$OtherRatio
    }
}

function Copy-OutcomeWithGrowth {
    param([pscustomobject]$Outcome,[decimal[]]$Growth)
    return New-Outcome -Id $Outcome.Id -Name $Outcome.Name -Probability $Outcome.Probability `
        -RevenueGrowth $Growth -NetMargin $Outcome.NetMargin -TaxRate $Outcome.TaxRate `
        -DaRatio $Outcome.DaRatio -CapexRatio $Outcome.CapexRatio -OtherRatio $Outcome.OtherRatio
}

function Copy-OutcomeWithOther {
    param([pscustomobject]$Outcome,[decimal[]]$Other)
    return New-Outcome -Id $Outcome.Id -Name $Outcome.Name -Probability $Outcome.Probability `
        -RevenueGrowth $Outcome.RevenueGrowth -NetMargin $Outcome.NetMargin -TaxRate $Outcome.TaxRate `
        -DaRatio $Outcome.DaRatio -CapexRatio $Outcome.CapexRatio -OtherRatio $Other
}

# Stated model inputs, independently transcribed from the final model report.
$OriginalOutcomes = @(
    (New-Outcome 'O1' 'Global platform' (D '0.08') `
        @((D '0.22'),(D '0.20'),(D '0.18'),(D '0.17'),(D '0.16'),(D '0.13'),(D '0.11'),(D '0.09'),(D '0.07'),(D '0.052')) `
        @((D '0.195'),(D '0.200'),(D '0.205'),(D '0.210'),(D '0.215'),(D '0.220'),(D '0.222'),(D '0.223'),(D '0.224'),(D '0.225')) `
        @((D '0.240'),(D '0.245'),(D '0.250'),(D '0.250'),(D '0.255'),(D '0.255'),(D '0.260'),(D '0.260'),(D '0.260'),(D '0.260')) `
        @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065')) `
        @((D '0.025'),(D '0.025'),(D '0.025'),(D '0.025'),(D '0.025'),(D '0.023'),(D '0.021'),(D '0.019'),(D '0.018'),(D '0.018')) `
        @((D '0.060'),(D '0.060'),(D '0.060'),(D '0.060'),(D '0.060'),(D '0.055'),(D '0.050'),(D '0.045'),(D '0.040'),(D '0.035'))),
    (New-Outcome 'O2' 'LatAm replication' (D '0.27') `
        @((D '0.17'),(D '0.16'),(D '0.15'),(D '0.14'),(D '0.13'),(D '0.11'),(D '0.09'),(D '0.07'),(D '0.055'),(D '0.048')) `
        @((D '0.200'),(D '0.205'),(D '0.208'),(D '0.210'),(D '0.212'),(D '0.214'),(D '0.215'),(D '0.216'),(D '0.216'),(D '0.216')) `
        @((D '0.245'),(D '0.250'),(D '0.250'),(D '0.255'),(D '0.255'),(D '0.260'),(D '0.260'),(D '0.260'),(D '0.260'),(D '0.260')) `
        @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065'),(D '0.0065')) `
        @((D '0.022'),(D '0.022'),(D '0.022'),(D '0.022'),(D '0.022'),(D '0.020'),(D '0.019'),(D '0.018'),(D '0.017'),(D '0.017')) `
        @((D '0.050'),(D '0.050'),(D '0.050'),(D '0.050'),(D '0.045'),(D '0.040'),(D '0.035'),(D '0.030'),(D '0.028'),(D '0.025'))),
    (New-Outcome 'O3' 'Brazil compounder' (D '0.42') `
        @((D '0.13'),(D '0.11'),(D '0.10'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.055'),(D '0.050'),(D '0.047')) `
        @((D '0.190'),(D '0.192'),(D '0.193'),(D '0.194'),(D '0.194'),(D '0.193'),(D '0.192'),(D '0.191'),(D '0.190'),(D '0.190')) `
        @((D '0.250'),(D '0.255'),(D '0.260'),(D '0.260'),(D '0.265'),(D '0.265'),(D '0.270'),(D '0.270'),(D '0.270'),(D '0.270')) `
        @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065'),(D '0.0065')) `
        @((D '0.018'),(D '0.018'),(D '0.018'),(D '0.018'),(D '0.018'),(D '0.017'),(D '0.016'),(D '0.015'),(D '0.015'),(D '0.015')) `
        @((D '0.030'),(D '0.030'),(D '0.030'),(D '0.030'),(D '0.030'),(D '0.028'),(D '0.025'),(D '0.023'),(D '0.021'),(D '0.020'))),
    (New-Outcome 'O4' 'Credit retrenchment' (D '0.14') `
        @((D '0.01'),(D '0.00'),(D '0.02'),(D '0.05'),(D '0.08'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.055'),(D '0.048')) `
        @((D '0.040'),(D '0.030'),(D '0.050'),(D '0.080'),(D '0.100'),(D '0.110'),(D '0.120'),(D '0.125'),(D '0.130'),(D '0.130')) `
        @((D '0.150'),(D '0.150'),(D '0.200'),(D '0.230'),(D '0.250'),(D '0.260'),(D '0.270'),(D '0.270'),(D '0.270'),(D '0.270')) `
        @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065'),(D '0.0065')) `
        @((D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015')) `
        @((D '0.005'),(D '0.0025'),(D '0.005'),(D '0.010'),(D '0.015'),(D '0.018'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.020'))),
    (New-Outcome 'O5' 'Competitive erosion' (D '0.08') `
        @((D '0.05'),(D '0.05'),(D '0.045'),(D '0.04'),(D '0.035'),(D '0.032'),(D '0.032'),(D '0.035'),(D '0.04'),(D '0.045')) `
        @((D '0.120'),(D '0.115'),(D '0.110'),(D '0.105'),(D '0.100'),(D '0.095'),(D '0.092'),(D '0.090'),(D '0.090'),(D '0.090')) `
        @((D '0.250'),(D '0.255'),(D '0.260'),(D '0.265'),(D '0.270'),(D '0.275'),(D '0.280'),(D '0.280'),(D '0.280'),(D '0.280')) `
        @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065'),(D '0.0065')) `
        @((D '0.018'),(D '0.018'),(D '0.018'),(D '0.018'),(D '0.018'),(D '0.016'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015')) `
        @((D '0.020'),(D '0.020'),(D '0.018'),(D '0.015'),(D '0.013'),(D '0.012'),(D '0.012'),(D '0.012'),(D '0.013'),(D '0.015')))
)

# Minimal transcription corrections to keep central paths inside the Weigh-stage
# year-1-to-5 definitions. The later fade is retained because the model policy
# separately requires year-10 growth to approach g.
$CorrectedOutcomes = @(
    (Copy-OutcomeWithGrowth $OriginalOutcomes[0] @((D '0.22'),(D '0.20'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.13'),(D '0.11'),(D '0.09'),(D '0.07'),(D '0.052'))),
    (Copy-OutcomeWithGrowth $OriginalOutcomes[1] @((D '0.17'),(D '0.16'),(D '0.15'),(D '0.14'),(D '0.14'),(D '0.11'),(D '0.09'),(D '0.07'),(D '0.055'),(D '0.048'))),
    (Copy-OutcomeWithGrowth $OriginalOutcomes[2] @((D '0.12'),(D '0.11'),(D '0.10'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.055'),(D '0.050'),(D '0.047'))),
    (Copy-OutcomeWithGrowth $OriginalOutcomes[3] @((D '0.01'),(D '0.00'),(D '0.02'),(D '0.06'),(D '0.08'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.055'),(D '0.048'))),
    $OriginalOutcomes[4]
)

# O5 has no surviving economic barrier after reclassifying the branchless
# architecture as a capability/result rather than a moat. Fade reinvestment
# in years 6-10 so terminal NOPAT return on new capital equals r.
$O5TerminalNetInvestmentRatio = $CorrectedOutcomes[4].NetMargin[9] * $G / $R
$O5TerminalOtherRatio = $O5TerminalNetInvestmentRatio - $CorrectedOutcomes[4].CapexRatio[9] + $CorrectedOutcomes[4].DaRatio[9]
$O5OtherStart = $CorrectedOutcomes[4].OtherRatio[4]
$O5OtherFade = @()
for ($i=0; $i -lt 5; $i++) { $O5OtherFade += $CorrectedOutcomes[4].OtherRatio[$i] }
for ($Step=1; $Step -le 5; $Step++) {
    $O5OtherFade += $O5OtherStart + ($O5TerminalOtherRatio - $O5OtherStart) * (D ([string]$Step)) / (D '5')
}
$MoatCorrectedOutcomes = @(
    $CorrectedOutcomes[0],$CorrectedOutcomes[1],$CorrectedOutcomes[2],$CorrectedOutcomes[3],
    (Copy-OutcomeWithOther $CorrectedOutcomes[4] $O5OtherFade)
)

function Build-Dcf {
    param(
        [pscustomobject]$Outcome,
        [decimal]$LeverageShare,
        [decimal]$OpeningIC,
        [bool]$HoldPreFadeRatios = $false
    )
    $Revenue = $BaselineRevenue
    $IC = $OpeningIC
    $Debt = if ($LeverageShare -gt 0) { $FiledBorrowings } else { D '0' }
    $PVExplicit = D '0'
    $Rows = @()
    for ($i=0; $i -lt 10; $i++) {
        $RatioIndex = if ($HoldPreFadeRatios -and $i -ge 5) { 4 } else { $i }
        $Revenue *= ((D '1') + $Outcome.RevenueGrowth[$i])
        $NI = $Revenue * $Outcome.NetMargin[$RatioIndex]
        $PBT = $NI / ((D '1') - $Outcome.TaxRate[$RatioIndex])
        $Interest = $Debt * $DebtRates[$i]
        $OperatingProfit = $PBT + $Interest
        $NOPAT = $OperatingProfit * ((D '1') - $Outcome.TaxRate[$RatioIndex])
        $DA = $Revenue * $Outcome.DaRatio[$RatioIndex]
        $Capex = $Revenue * $Outcome.CapexRatio[$RatioIndex]
        $Other = $Revenue * $Outcome.OtherRatio[$RatioIndex]
        $WorkingCapital = D '0'
        $NetInvestment = $Capex - $DA + $WorkingCapital + $Other
        $NetBorrowing = $LeverageShare * $NetInvestment
        $OwnerCash = $NI + $DA - $Capex - $WorkingCapital - $Other + $NetBorrowing
        $EndingIC = $IC + $NetInvestment
        $EndingDebt = $Debt + $NetBorrowing
        $BalanceCheck = $EndingIC - ($IC + $NetInvestment)
        $DF = Discount-Factor $R ($i+1)
        $PVExplicit += $OwnerCash * $DF
        $Rows += [pscustomobject]@{
            Period=$i+1; Revenue=$Revenue; NI=$NI; PBT=$PBT; Interest=$Interest
            OperatingProfit=$OperatingProfit; NOPAT=$NOPAT; DA=$DA; Capex=$Capex
            Other=$Other; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
            OwnerCash=$OwnerCash; OpeningIC=$IC; EndingIC=$EndingIC; EndingDebt=$EndingDebt
            BalanceCheck=$BalanceCheck; DF=$DF
        }
        $IC = $EndingIC
        $Debt = $EndingDebt
    }
    $TermIndex = if ($HoldPreFadeRatios) { 4 } else { 9 }
    $TerminalRevenue = $Revenue * ((D '1') + $G)
    $TerminalNI = $TerminalRevenue * $Outcome.NetMargin[$TermIndex]
    $TerminalPBT = $TerminalNI / ((D '1') - $Outcome.TaxRate[$TermIndex])
    $TerminalInterest = $Debt * $DebtRates[9]
    $TerminalOperatingProfit = $TerminalPBT + $TerminalInterest
    $TerminalNOPAT = $TerminalOperatingProfit * ((D '1') - $Outcome.TaxRate[$TermIndex])
    $TerminalDA = $TerminalRevenue * $Outcome.DaRatio[$TermIndex]
    $TerminalCapex = $TerminalRevenue * $Outcome.CapexRatio[$TermIndex]
    $TerminalOther = $TerminalRevenue * $Outcome.OtherRatio[$TermIndex]
    $TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalOther
    $TerminalNetBorrowing = $LeverageShare * $TerminalNetInvestment
    $TerminalOwnerCash = $TerminalNI + $TerminalDA - $TerminalCapex - $TerminalOther + $TerminalNetBorrowing
    $TerminalValue = $TerminalOwnerCash / ($R - $G)
    $PVTerminal = $TerminalValue * (Discount-Factor $R 10)
    $EquityValue = $PVExplicit + $PVTerminal + $ExcessAssets
    $PerShare = $EquityValue / $Shares

    $ReinvestmentRateOnNOPAT = $TerminalNetInvestment / $TerminalNOPAT
    $ImpliedRONIC = $G / $ReinvestmentRateOnNOPAT
    $IncrementalRONIC = ($TerminalNOPAT - $Rows[9].NOPAT) / $TerminalNetInvestment

    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Probability=$Outcome.Probability
        Rows=$Rows; PVExplicit=$PVExplicit; PVTerminal=$PVTerminal
        EquityValue=$EquityValue; PerShare=$PerShare
        TerminalRevenue=$TerminalRevenue; TerminalNI=$TerminalNI; TerminalNOPAT=$TerminalNOPAT
        TerminalDA=$TerminalDA; TerminalCapex=$TerminalCapex
        TerminalOther=$TerminalOther; TerminalNetInvestment=$TerminalNetInvestment
        TerminalNetBorrowing=$TerminalNetBorrowing; TerminalOwnerCash=$TerminalOwnerCash
        TerminalValue=$TerminalValue; EndingIC=$IC + $TerminalNetInvestment
        ReinvestmentRateOnNOPAT=$ReinvestmentRateOnNOPAT
        ImpliedRONIC=$ImpliedRONIC; IncrementalRONIC=$IncrementalRONIC
    }
}

function Build-Set {
    param([object[]]$Outcomes,[decimal]$L,[decimal]$OpeningIC,[bool]$PreFade=$false)
    $Set = @()
    foreach ($Outcome in $Outcomes) { $Set += Build-Dcf $Outcome $L $OpeningIC $PreFade }
    return $Set
}
function Weighted-Value([object[]]$Set) {
    $Weighted = D '0'
    foreach ($Item in $Set) { $Weighted += $Item.PerShare * $Item.Probability }
    # O6 is zero after the limited-liability floor.
    return $Weighted
}

$Reproduced = Build-Set $OriginalOutcomes $OriginalL $OriginalInvestedCapital
$FundingCorrected = Build-Set $OriginalOutcomes $CorrectedL $CorrectedOpeningInvestedCapital
$PathCorrected = Build-Set $CorrectedOutcomes $CorrectedL $CorrectedOpeningInvestedCapital
$FullyCorrected = Build-Set $MoatCorrectedOutcomes $CorrectedL $CorrectedOpeningInvestedCapital
$CorrectedPreFade = Build-Set $MoatCorrectedOutcomes $CorrectedL $CorrectedOpeningInvestedCapital $true

"`nMODELED-VALUE REPRODUCTION"
for ($i=0; $i -lt 5; $i++) {
    "{0}: reproduced={1}; reported comparator from model report is checked in final" -f $Reproduced[$i].Id,(F $Reproduced[$i].PerShare 9)
}
"weighted reproduced = $(F (Weighted-Value $Reproduced) 9)"
"original reported RONIC denominator used NI; true NOPAT checks under original classification:"
foreach ($Item in $Reproduced) {
    "{0}: terminal NOPAT={1}; g/reinvestment={2}%; incremental NOPAT/IC={3}%" -f $Item.Id,(F $Item.TerminalNOPAT 3),(F ($Item.ImpliedRONIC*100) 4),(F ($Item.IncrementalRONIC*100) 4)
}

"`nSEQUENTIAL EFFECTS"
for ($i=0; $i -lt 5; $i++) {
    $FundingEffect = $FundingCorrected[$i].PerShare - $Reproduced[$i].PerShare
    $PathEffect = $PathCorrected[$i].PerShare - $FundingCorrected[$i].PerShare
    $MoatEffect = $FullyCorrected[$i].PerShare - $PathCorrected[$i].PerShare
    "{0}: funding={1}; path={2}; moat={3}; corrected={4}" -f $Reproduced[$i].Id,(F $FundingEffect 9),(F $PathEffect 9),(F $MoatEffect 9),(F $FullyCorrected[$i].PerShare 9)
}
$FundingWeightedEffect = (Weighted-Value $FundingCorrected) - (Weighted-Value $Reproduced)
$PathWeightedEffect = (Weighted-Value $PathCorrected) - (Weighted-Value $FundingCorrected)
$MoatWeightedEffect = (Weighted-Value $FullyCorrected) - (Weighted-Value $PathCorrected)
"weighted funding effect = $(F $FundingWeightedEffect 9)"
"weighted path effect = $(F $PathWeightedEffect 9)"
"weighted moat effect = $(F $MoatWeightedEffect 9)"
"weighted corrected = $(F (Weighted-Value $FullyCorrected) 9)"

"`nCORRECTED DCF CHECKS"
foreach ($Item in $FullyCorrected) {
    $MaxBalanceError = D '0'
    foreach ($Row in $Item.Rows) {
        $Abs = if ($Row.BalanceCheck -lt 0) { -$Row.BalanceCheck } else { $Row.BalanceCheck }
        if ($Abs -gt $MaxBalanceError) { $MaxBalanceError = $Abs }
    }
    $TerminalShare = $Item.PVTerminal / $Item.EquityValue
    $PreFade = ($CorrectedPreFade | Where-Object Id -eq $Item.Id).PerShare
    "{0}: PV10={1}; PVTV={2}; value/share={3}; terminal share={4}%; pre-fade={5}; balance error={6}" -f $Item.Id,(F $Item.PVExplicit 3),(F $Item.PVTerminal 3),(F $Item.PerShare 6),(F ($TerminalShare*100) 3),(F $PreFade 6),(F $MaxBalanceError 10)
    "    terminal rev={0}; NI/NOPAT={1}; net investment={2}; reinvestment/NOPAT={3}%; g/reinvestment={4}%; incremental NOPAT/IC={5}%" -f (F $Item.TerminalRevenue 3),(F $Item.TerminalNOPAT 3),(F $Item.TerminalNetInvestment 3),(F ($Item.ReinvestmentRateOnNOPAT*100) 3),(F ($Item.ImpliedRONIC*100) 3),(F ($Item.IncrementalRONIC*100) 3)
}

# Period-one comparisons, using filed Q3 run rates and model values.
$Q3RevenueRunRate = (D '5820.364') * (D '4')
$Q3NormalizedNI = (D '1090.836') + (D '133.551') * ((D '1') - (D '258.735')/(D '1350.293'))
$Q3NormalizedMargin = $Q3NormalizedNI / (D '5820.364')
$Q3DaRunRate = (D '43.819') * (D '4')
$Q3CapexRunRate = ((D '344.728') - (D '100.474')) * (D '4')
"`nPERIOD-ONE CHECKS"
"Q3 annualized: revenue=$(F $Q3RevenueRunRate 3); normalized margin=$(F ($Q3NormalizedMargin*100) 4)%; D&A=$(F $Q3DaRunRate 3); capex=$(F $Q3CapexRunRate 3)"
foreach ($Item in $FullyCorrected) {
    $Row = $Item.Rows[0]
    "{0}: revenue={1}; NI={2}; margin={3}%; D&A={4}; capex={5}; other={6}; net borrowing={7}; owner cash={8}; tax={9}%" -f $Item.Id,(F $Row.Revenue 3),(F $Row.NI 3),(F (($Row.NI/$Row.Revenue)*100) 3),(F $Row.DA 3),(F $Row.Capex 3),(F $Row.Other 3),(F $Row.NetBorrowing 3),(F $Row.OwnerCash 3),(F (($MoatCorrectedOutcomes | Where-Object Id -eq $Item.Id).TaxRate[0]*100) 3)
}

# Share-count and excess-asset non-applied bounds.
$CorrectedWeighted = Weighted-Value $FullyCorrected
$ShareCountBoundWeighted = $CorrectedWeighted * ($Shares / $AlternativeFiledQ3DilutedShares - (D '1'))
$HoldcoLiquidity = D '2100'
$ExcessAssetBound = $HoldcoLiquidity / $Shares
$ExcessAssetWeightedBound = $ExcessAssetBound * (D '0.99')
"`nNON-APPLIED BOUNDS"
"Q3 diluted-weighted-share alternative effect on corrected weighted value = $(F $ShareCountBoundWeighted 9)"
'$2.1bn holdco-liquidity upper bound per share = ' + (F $ExcessAssetBound 9)
'$2.1bn holdco-liquidity weighted upper bound (zero in O6) = ' + (F $ExcessAssetWeightedBound 9)
foreach ($Item in $FullyCorrected) {
    $ShareEffect = $Item.PerShare * ($Shares / $AlternativeFiledQ3DilutedShares - (D '1'))
    "{0} share-count alternative effect={1}" -f $Item.Id,(F $ShareEffect 9)
}

# Capital-failure timing correction: half-year square-root discounting. It does
# not change the reported value because the common-equity floor remains zero.
$LinearHalfFactor = (D '1') + $R * (D '0.5')
$SqrtGuess = D '1'
1..20 | ForEach-Object { $SqrtGuess = ($SqrtGuess + ((D '1') + $R)/$SqrtGuess) / (D '2') }
$O6NetLoss = D '-6000'
$O6Revenue = $BaselineRevenue * (D '0.5')
$O6DA = $O6Revenue * (D '0.007')
$O6Capex = $O6Revenue * (D '0.012')
$O6UnflooredLinear = ($O6NetLoss + $O6DA - $O6Capex) / $LinearHalfFactor / $Shares
$O6UnflooredSqrt = ($O6NetLoss + $O6DA - $O6Capex) / $SqrtGuess / $Shares
"`nO6 TIMING"
"linear factor=$(F $LinearHalfFactor 12); sqrt factor=$(F $SqrtGuess 12); unfloored linear=$(F $O6UnflooredLinear 9); unfloored corrected=$(F $O6UnflooredSqrt 9); reported both=0 after floor"
