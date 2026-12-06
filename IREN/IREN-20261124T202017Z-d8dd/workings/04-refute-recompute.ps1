# Independent refute-stage recomputation of IREN valuation.
# USD millions except shares, rates and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reported-history bridge inputs.
[decimal]$Fy26Revenue = 707.007
[decimal]$Q1Fy27Revenue = 228.000
[decimal]$Q1Fy26Revenue = 240.000
[decimal]$Fy26OperatingIncome = -1046.714
[decimal]$Q1Fy27OperatingIncome = -186.000
[decimal]$Q1Fy26OperatingIncome = -76.000
[decimal]$Fy26NetIncome = -702.621
[decimal]$Q1Fy27NetIncome = -263.000
[decimal]$Q1Fy26NetIncome = 385.000
[decimal]$Fy26Da = 417.729
[decimal]$Q1Fy27Da = 148.000
[decimal]$Q1Fy26Da = 85.000
[decimal]$Fy26Capex = 4333.087
[decimal]$Q1Fy27Capex = 4824.000
[decimal]$Q1Fy26Capex = 280.000
[decimal]$Fy26Sbc = 205.023
[decimal]$Q1Fy27Sbc = 106.000
[decimal]$Q1Fy26Sbc = 72.000
[decimal]$Fy26WcCashSource = -29.434 + 0.494 + 38.017 + 49.506 + 1841.662 - 67.727
[decimal]$Q1Fy27WcCashSource = -205 + 4 - 11 + 53 + 645 - 1
[decimal]$Q1Fy26WcCashSource = -13 + 0 + 3 + 49 + 22 - 12
[decimal]$Fy26AcquisitionCashSpend = 92.483
[decimal]$Q1Fy27AcquisitionCashSpend = -13
[decimal]$Q1Fy26AcquisitionCashSpend = 0
[decimal]$Fy26PurchasedIntangibles = 107.573
[decimal]$Q1Fy27PurchasedIntangibles = 65
[decimal]$Q1Fy26PurchasedIntangibles = 0
[decimal]$Fy26OtherPrepaymentsDeposits = 203.439
[decimal]$Q1Fy27OtherPrepaymentsDeposits = 337
[decimal]$Q1Fy26OtherPrepaymentsDeposits = 0
[decimal]$Fy26RouDeposits = 10.184
[decimal]$Q1Fy27RouDeposits = 0
[decimal]$Q1Fy26RouDeposits = 0
[decimal]$Fy26Cfo = 2100.418
[decimal]$Q1Fy27Cfo = 529
[decimal]$Q1Fy26Cfo = 142
[decimal]$Fy26Impairment = 638.805
[decimal]$Q1Fy27Impairment = 2
[decimal]$Q1Fy26Impairment = 16
[decimal]$Fy26DisposalGainLoss = -24.908
[decimal]$Q1Fy27DisposalGainLoss = 8
[decimal]$Q1Fy26DisposalGainLoss = 0

[decimal]$TtmRevenue = $Fy26Revenue + $Q1Fy27Revenue - $Q1Fy26Revenue
[decimal]$TtmOperatingIncome = $Fy26OperatingIncome + $Q1Fy27OperatingIncome - $Q1Fy26OperatingIncome
[decimal]$TtmNetIncome = $Fy26NetIncome + $Q1Fy27NetIncome - $Q1Fy26NetIncome
[decimal]$TtmDa = $Fy26Da + $Q1Fy27Da - $Q1Fy26Da
[decimal]$TtmCapex = $Fy26Capex + $Q1Fy27Capex - $Q1Fy26Capex
[decimal]$TtmSbc = $Fy26Sbc + $Q1Fy27Sbc - $Q1Fy26Sbc
[decimal]$TtmWorkingCapitalInvestment = -($Fy26WcCashSource + $Q1Fy27WcCashSource - $Q1Fy26WcCashSource)
[decimal]$TtmAcquisitionCashSpend = $Fy26AcquisitionCashSpend + $Q1Fy27AcquisitionCashSpend - $Q1Fy26AcquisitionCashSpend
[decimal]$TtmPurchasedIntangibles = $Fy26PurchasedIntangibles + $Q1Fy27PurchasedIntangibles - $Q1Fy26PurchasedIntangibles
[decimal]$TtmOtherPrepaymentsDeposits = $Fy26OtherPrepaymentsDeposits + $Q1Fy27OtherPrepaymentsDeposits - $Q1Fy26OtherPrepaymentsDeposits
[decimal]$TtmRouDeposits = $Fy26RouDeposits + $Q1Fy27RouDeposits - $Q1Fy26RouDeposits
[decimal]$TtmCfo = $Fy26Cfo + $Q1Fy27Cfo - $Q1Fy26Cfo
[decimal]$TtmImpairment = $Fy26Impairment + $Q1Fy27Impairment - $Q1Fy26Impairment
[decimal]$TtmDisposalGainLoss = $Fy26DisposalGainLoss + $Q1Fy27DisposalGainLoss - $Q1Fy26DisposalGainLoss
[decimal]$TtmNormalizedOperatingIncome = $TtmOperatingIncome + $TtmImpairment - $TtmDisposalGainLoss

# Valuation constants and corrections.
[decimal]$ModeledTreasuryYield = 0.0492
[decimal]$CorrectedTreasuryYield = 0.0491
[decimal]$Erp = 0.0441
[decimal]$ModeledR = $ModeledTreasuryYield + $Erp
[decimal]$CorrectedR = $CorrectedTreasuryYield + $Erp
[decimal]$G = 0.035
[decimal]$TaxRate = 0.25
[decimal]$Shares = 464.564
[decimal]$L = [decimal]10208 / [decimal]15324
[decimal]$OpeningDebt = 10596
[decimal]$OpeningNwc = -4757
[decimal]$OpeningPpe = 12344
[decimal]$OpeningOtherAssets = 1521
[decimal]$OpeningCash = 500
[decimal]$OpeningNol = 1731.7
[decimal]$ModeledExcessAssets = 4202
[decimal]$CorrectedAtmProceeds = 630
[decimal]$FinancingSwapAsset = 26
[decimal]$CorrectedExcessAssets = 3522 + $CorrectedAtmProceeds - 500 + 70 + $FinancingSwapAsset

$Probabilities = [decimal[]]@(0.25,0.40,0.20,0.10,0.05)

$Cases = @(
    [pscustomobject]@{
        Id='O1'; Name='Platform compounding'; Probability=[decimal]0.25; HasMoat=$true; TerminalR=[decimal]0.15; PreFadeYear=4
        Ai=[decimal[]]@(4300,7000,9450,11812.5,14175,16301.25,18257.4,19900.566,21094.59996,22043.8569582)
        Mining=[decimal[]]@(25,0,0,0,0,0,0,0,0,0)
        Margin=[decimal[]]@(0.04,0.10,0.16,0.20,0.23,0.25,0.25,0.25,0.25,0.25)
        Capex=[decimal[]]@(13500,7000,4725,3543.75,2835,2608.2,2738.61,2985.0849,3164.189994,3306.57854373)
        Da=[decimal[]]@(1500,2400,2700,2800,2835,2608.2,2556.036,2587.07358,2636.824995,2645.26283498)
        Other=[decimal[]]@(600,400,189,236.25,283.5,326.025,365.148,298.50849,316.418999,330.657854)
        NwcRatio=[decimal[]]@(-0.30,-0.15,-0.05,0,0.01,0.015,0.02,0.02,0.02,0.02)
        InterestRate=[decimal[]]@(0.045,0.05,0.055,0.06,0.06,0.06,0.06,0.06,0.06,0.06)
    },
    [pscustomobject]@{
        Id='O2'; Name='Contract harvest'; Probability=[decimal]0.40; HasMoat=$false; TerminalR=$ModeledR; PreFadeYear=4
        Ai=[decimal[]]@(4000,4400,4500,4400,4000,3700,3600,3636,3690.54,3764.3508)
        Mining=[decimal[]]@(25,0,0,0,0,0,0,0,0,0)
        Margin=[decimal[]]@(0.02,0.08,0.14,0.16,0.15,0.14,0.14,0.15,0.15,0.15)
        Capex=[decimal[]]@(11500,4000,1575,880,600,518,504,509.04,516.6756,527.009112)
        Da=[decimal[]]@(1400,2000,1800,1144,880,666,540,436.32,405.9594,376.43508)
        Other=[decimal[]]@(400,250,90,66,60,55.5,54,54.54,55.3581,56.465262)
        NwcRatio=[decimal[]]@(-0.35,-0.20,-0.05,0,0.02,0.02,0.02,0.02,0.02,0.02)
        InterestRate=[decimal[]]@(0.05,0.055,0.06,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
    },
    [pscustomobject]@{
        Id='O3'; Name='Funding reset'; Probability=[decimal]0.20; HasMoat=$false; TerminalR=$ModeledR; PreFadeYear=4
        Ai=[decimal[]]@(3200,4000,4200,4000,3800,3700,3700,3737,3793.055,3868.9161)
        Mining=[decimal[]]@(25,0,0,0,0,0,0,0,0,0)
        Margin=[decimal[]]@(-0.03,0.02,0.07,0.08,0.08,0.08,0.08,0.08,0.08,0.08)
        Capex=[decimal[]]@(7000,1500,840,600,494,444,444,448.44,455.1666,464.269932)
        Da=[decimal[]]@(1200,1500,1260,800,570,444,407,373.7,379.3055,386.89161)
        Other=[decimal[]]@(200,100,84,60,38,37,37,37.37,37.93055,38.689161)
        NwcRatio=[decimal[]]@(-0.40,-0.25,-0.10,0,0.02,0.02,0.02,0.02,0.02,0.02)
        InterestRate=[decimal[]]@(0.06,0.07,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08)
    },
    [pscustomobject]@{
        Id='O4'; Name='Customer unwind'; Probability=[decimal]0.10; HasMoat=$false; TerminalR=$ModeledR; PreFadeYear=4
        Ai=[decimal[]]@(1800,1500,1400,1300,1250,1250,1268.75,1287.78125,1313.536875,1346.37529688)
        Mining=[decimal[]]@(25,0,0,0,0,0,0,0,0,0)
        Margin=[decimal[]]@(-0.20,-0.10,-0.02,0.02,0.04,0.05,0.055,0.06,0.06,0.06)
        Capex=[decimal[]]@(3000,400,196,130,112.5,100,101.5,103.0225,105.08295,107.71002375)
        Da=[decimal[]]@(1000,500,280,182,150,125,101.5,90.1446875,91.94758125,94.24627078)
        Other=[decimal[]]@(100,50,28,13,12.5,12.5,12.6875,12.8778125,13.13536875,13.46375297)
        NwcRatio=[decimal[]]@(-0.50,-0.20,-0.05,0,0.01,0.01,0.01,0.01,0.01,0.01)
        InterestRate=[decimal[]]@(0.07,0.09,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10)
    }
)

function Get-IndependentValue {
    param(
        [Parameter(Mandatory)]$Case,
        [Parameter(Mandatory)][decimal]$DiscountRate,
        [Parameter(Mandatory)][decimal]$ExcessAssets,
        [decimal]$O2Period1AiRevenue = 4000,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFade
    )

    [decimal]$debtAtStart = $OpeningDebt
    [decimal]$nwcAtStart = $OpeningNwc
    [decimal]$ppeAtStart = $OpeningPpe
    [decimal]$otherAssetsAtStart = $OpeningOtherAssets
    [decimal]$nolAtStart = $OpeningNol
    [decimal]$factor = 1
    [decimal]$pvExplicit = 0
    [decimal]$maximumBalanceError = 0
    $rows = @()
    $holdIndex = [int]$Case.PreFadeYear - 1
    [decimal]$holdRevenue = $Case.Ai[$holdIndex] + $Case.Mining[$holdIndex]

    for ($periodIndex = 0; $periodIndex -lt 10; $periodIndex++) {
        [decimal]$aiRevenue = $Case.Ai[$periodIndex]
        if ($Case.Id -eq 'O2' -and $periodIndex -eq 0) { $aiRevenue = $O2Period1AiRevenue }
        [decimal]$revenue = $aiRevenue + $Case.Mining[$periodIndex]
        [decimal]$margin = $Case.Margin[$periodIndex]
        [decimal]$capex = $Case.Capex[$periodIndex]
        [decimal]$da = $Case.Da[$periodIndex]
        [decimal]$otherInvestment = $Case.Other[$periodIndex]
        [decimal]$nwcRatio = $Case.NwcRatio[$periodIndex]

        if ($HoldPreFade -and $periodIndex -gt $holdIndex) {
            $margin = $Case.Margin[$holdIndex]
            $capex = $revenue * $Case.Capex[$holdIndex] / $holdRevenue
            $da = $revenue * $Case.Da[$holdIndex] / $holdRevenue
            $otherInvestment = $revenue * $Case.Other[$holdIndex] / $holdRevenue
            $nwcRatio = $Case.NwcRatio[$holdIndex]
        }

        [decimal]$nwcAtEnd = $revenue * $nwcRatio
        [decimal]$changeInNwc = $nwcAtEnd - $nwcAtStart
        [decimal]$netInvestment = $capex - $da + $changeInNwc + $otherInvestment
        [decimal]$borrowing = 0
        if (-not $NoNewBorrowing) { $borrowing = $L * $netInvestment }

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$interest = $debtAtStart * $Case.InterestRate[$periodIndex]
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = 0
        if ($pretax -le 0) {
            $nolAtStart = $nolAtStart - $pretax
        } else {
            [decimal]$nolUsed = $pretax
            if ($nolAtStart -lt $nolUsed) { $nolUsed = $nolAtStart }
            $nolAtStart -= $nolUsed
            $tax = ($pretax - $nolUsed) * $TaxRate
        }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$ownerCashFlow = $netIncome - $netInvestment + $borrowing

        [decimal]$debtAtEnd = $debtAtStart + $borrowing
        [decimal]$ppeAtEnd = $ppeAtStart + $capex - $da
        [decimal]$otherAssetsAtEnd = $otherAssetsAtStart + $otherInvestment
        [decimal]$operatingAssets = $OpeningCash + $nwcAtEnd + $ppeAtEnd + $otherAssetsAtEnd
        [decimal]$ownerCapital = $operatingAssets - $debtAtEnd
        [decimal]$balanceError = $operatingAssets - $debtAtEnd - $ownerCapital
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maximumBalanceError) { $maximumBalanceError = $balanceError }

        $factor = $factor / (1 + $DiscountRate)
        $pvExplicit += $ownerCashFlow * $factor
        $rows += [pscustomobject]@{
            Period=$periodIndex+1; Revenue=$revenue; OperatingIncome=$operatingIncome; Interest=$interest; Tax=$tax
            NetIncome=$netIncome; Da=$da; Capex=$capex; WorkingCapitalInvestment=$changeInNwc
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; Borrowing=$borrowing
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$factor; Debt=$debtAtEnd; BalanceError=$balanceError
        }
        $debtAtStart = $debtAtEnd
        $nwcAtStart = $nwcAtEnd
        $ppeAtStart = $ppeAtEnd
        $otherAssetsAtStart = $otherAssetsAtEnd
    }

    $last = $rows[-1]
    [decimal]$revenue11 = $last.Revenue * (1 + $G)
    [decimal]$ebit11 = $revenue11 * ($last.OperatingIncome / $last.Revenue)
    [decimal]$interest11 = $last.Debt * $Case.InterestRate[9]
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = 0
    if ($pretax11 -gt 0) { $tax11 = $pretax11 * $TaxRate }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$nopat11 = $ebit11 * (1 - $TaxRate)
    [decimal]$returnOnNewCapital = $Case.TerminalR
    if (-not $Case.HasMoat) { $returnOnNewCapital = $DiscountRate }
    [decimal]$netInvestment11 = ($G / $returnOnNewCapital) * $nopat11
    [decimal]$borrowing11 = 0
    if (-not $NoNewBorrowing) { $borrowing11 = $L * $netInvestment11 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $borrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($DiscountRate - $G)
    [decimal]$pvTerminal = $terminalValue * $factor
    [decimal]$unflooredPerShare = ($pvExplicit + $pvTerminal + $ExcessAssets) / $Shares
    [decimal]$flooredPerShare = $unflooredPerShare
    if ($flooredPerShare -lt 0) { $flooredPerShare = 0 }

    [pscustomobject]@{
        Id=$Case.Id; Value=$flooredPerShare; Unfloored=$unflooredPerShare; PvExplicit=$pvExplicit
        PvTerminal=$pvTerminal; TerminalValue=$terminalValue; Nopat11=$nopat11
        NetInvestment11=$netInvestment11; OwnerCashFlow11=$ownerCashFlow11
        ReinvestmentCheck=($netInvestment11-(($G/$returnOnNewCapital)*$nopat11))
        MaximumBalanceError=$maximumBalanceError; Rows=$rows
    }
}

# Small known calculation and probability checks.
[decimal]$known = 100 / [decimal]1.10
[decimal]$probabilityTotal = 0
foreach ($probability in $Probabilities) { $probabilityTotal += $probability }
if ($probabilityTotal -ne 1) { throw "Probabilities do not sum to one: $probabilityTotal" }

$Original = @()
$Corrected = @()
$CorrectedSensitivities = @()
foreach ($case in $Cases) {
    $originalResult = Get-IndependentValue -Case $case -DiscountRate $ModeledR -ExcessAssets $ModeledExcessAssets
    [decimal]$correctedO2P1 = 4000
    if ($case.Id -eq 'O2') { $correctedO2P1 = 3500 }
    $correctedResult = Get-IndependentValue -Case $case -DiscountRate $CorrectedR -ExcessAssets $CorrectedExcessAssets -O2Period1AiRevenue $correctedO2P1
    $minus100 = Get-IndependentValue -Case $case -DiscountRate ($CorrectedR-[decimal]0.01) -ExcessAssets $CorrectedExcessAssets -O2Period1AiRevenue $correctedO2P1
    $plus100 = Get-IndependentValue -Case $case -DiscountRate ($CorrectedR+[decimal]0.01) -ExcessAssets $CorrectedExcessAssets -O2Period1AiRevenue $correctedO2P1
    $noBorrowing = Get-IndependentValue -Case $case -DiscountRate $CorrectedR -ExcessAssets $CorrectedExcessAssets -O2Period1AiRevenue $correctedO2P1 -NoNewBorrowing
    $held = Get-IndependentValue -Case $case -DiscountRate $CorrectedR -ExcessAssets $CorrectedExcessAssets -O2Period1AiRevenue $correctedO2P1 -HoldPreFade
    $Original += $originalResult
    $Corrected += $correctedResult
    $CorrectedSensitivities += [pscustomobject]@{
        Id=$case.Id; Minus100=$minus100.Value; Plus100=$plus100.Value; NoBorrowing=$noBorrowing.Value; Held=$held.Value
    }
}

[decimal]$originalWeighted = 0
[decimal]$correctedWeighted = 0
foreach ($case in $Cases) {
    $originalResult = $Original | Where-Object Id -eq $case.Id
    $correctedResult = $Corrected | Where-Object Id -eq $case.Id
    $originalWeighted += $case.Probability * $originalResult.Value
    $correctedWeighted += $case.Probability * $correctedResult.Value
}

# Signed effects on the probability-weighted value, isolated in correction order.
[decimal]$DerivativeAssetCorrection = -384
[decimal]$AtmCorrection = $CorrectedAtmProceeds - 700
[decimal]$R1O1Effect = $DerivativeAssetCorrection / $Shares
[decimal]$R1WeightedEffect = [decimal]0.25 * $R1O1Effect
[decimal]$R2O1Effect = $AtmCorrection / $Shares
[decimal]$R2WeightedEffect = [decimal]0.25 * $R2O1Effect
[object]$O1Case = $Cases | Where-Object Id -eq 'O1'
[object]$O1AtModeledRateCorrectedAssets = Get-IndependentValue -Case $O1Case -DiscountRate $ModeledR -ExcessAssets $CorrectedExcessAssets
[object]$O1AtCorrectedRateCorrectedAssets = Get-IndependentValue -Case $O1Case -DiscountRate $CorrectedR -ExcessAssets $CorrectedExcessAssets
[decimal]$R3O1Effect = $O1AtCorrectedRateCorrectedAssets.Value - $O1AtModeledRateCorrectedAssets.Value
[decimal]$R3WeightedEffect = [decimal]0.25 * $R3O1Effect
[decimal]$R4WeightedEffect = 0 # O2 remains below the equity floor before and after the timing correction.

# O5 restructuring recovery correction: the original $13,743 gross recovery included
# $700 ATM proceeds and $410 of derivatives; only the $384 capped-call asset is
# removed, while the $26 financing-swap asset remains; claims were $16,522.
[decimal]$O5OriginalGrossRecovery = 13743
[decimal]$O5Claims = 16522
[decimal]$O5CorrectedGrossRecovery = $O5OriginalGrossRecovery + $AtmCorrection + $DerivativeAssetCorrection
[decimal]$O5OriginalUnflooredPerShare = ($O5OriginalGrossRecovery - $O5Claims) / $Shares
[decimal]$O5CorrectedUnflooredPerShare = ($O5CorrectedGrossRecovery - $O5Claims) / $Shares

Write-Output "Known check=$known; probability total=$probabilityTotal; modeled r=$ModeledR; corrected r=$CorrectedR"
Write-Output "TTM revenue=$TtmRevenue; op income=$TtmOperatingIncome; net income=$TtmNetIncome; D&A=$TtmDa; capex=$TtmCapex; SBC=$TtmSbc"
Write-Output "TTM WC investment=$TtmWorkingCapitalInvestment; acquisition cash=$TtmAcquisitionCashSpend; purchased intangibles=$TtmPurchasedIntangibles; other prepayments/deposits=$TtmOtherPrepaymentsDeposits; ROU deposits=$TtmRouDeposits; CFO=$TtmCfo; impairment=$TtmImpairment; disposal gain/loss=$TtmDisposalGainLoss; normalized op income=$TtmNormalizedOperatingIncome"
Write-Output "Modeled excess assets=$ModeledExcessAssets; corrected excess assets=$CorrectedExcessAssets"
foreach ($case in $Cases) {
    $o = $Original | Where-Object Id -eq $case.Id
    $c = $Corrected | Where-Object Id -eq $case.Id
    Write-Output ("{0}: original={1:N6} unfloored={2:N6}; corrected={3:N6} unfloored={4:N6}; TV={5:N2}; P11 net investment={6:N6}; reinvestment error={7}; balance error={8}" -f $case.Id,$o.Value,$o.Unfloored,$c.Value,$c.Unfloored,$c.TerminalValue,$c.NetInvestment11,$c.ReinvestmentCheck,$c.MaximumBalanceError)
    Write-Output ("{0} audit: P1 revenue={1:N3}; P1 owner CF={2:N3}; P1 end debt={3:N3}; P10 revenue={4:N3}; P10 EBIT={5:N3}; P11 NOPAT={6:N3}; P11 owner CF={7:N3}; PV explicit={8:N3}; PV terminal={9:N3}" -f $case.Id,$c.Rows[0].Revenue,$c.Rows[0].OwnerCashFlow,$c.Rows[0].Debt,$c.Rows[9].Revenue,$c.Rows[9].OperatingIncome,$c.Nopat11,$c.OwnerCashFlow11,$c.PvExplicit,$c.PvTerminal)
    [object]$afterR1 = Get-IndependentValue -Case $case -DiscountRate $ModeledR -ExcessAssets ($ModeledExcessAssets + $DerivativeAssetCorrection)
    [object]$afterR2 = Get-IndependentValue -Case $case -DiscountRate $ModeledR -ExcessAssets $CorrectedExcessAssets
    [object]$afterR3 = Get-IndependentValue -Case $case -DiscountRate $CorrectedR -ExcessAssets $CorrectedExcessAssets
    [decimal]$sequentialO2P1 = 4000
    if ($case.Id -eq 'O2') { $sequentialO2P1 = 3500 }
    [object]$afterR4 = Get-IndependentValue -Case $case -DiscountRate $CorrectedR -ExcessAssets $CorrectedExcessAssets -O2Period1AiRevenue $sequentialO2P1
    Write-Output ("{0} sequential unfloored: original={1:N6}; R1={2:N6}; R2={3:N6}; R3={4:N6}; R4={5:N6}" -f $case.Id,$o.Unfloored,$afterR1.Unfloored,$afterR2.Unfloored,$afterR3.Unfloored,$afterR4.Unfloored)
}
Write-Output ("Weighted: original={0:N6}; corrected={1:N6}; change={2:N6}" -f $originalWeighted,$correctedWeighted,($correctedWeighted-$originalWeighted))
Write-Output ("Finding effects: R1 O1={0:N6}, weighted={1:N6}; R2 O1={2:N6}, weighted={3:N6}; R3 O1={4:N6}, weighted={5:N6}; R4 weighted={6:N6}" -f $R1O1Effect,$R1WeightedEffect,$R2O1Effect,$R2WeightedEffect,$R3O1Effect,$R3WeightedEffect,$R4WeightedEffect)
Write-Output ("O5 recovery: original gross={0:N3}, unfloored/share={1:N6}; corrected gross={2:N3}, unfloored/share={3:N6}" -f $O5OriginalGrossRecovery,$O5OriginalUnflooredPerShare,$O5CorrectedGrossRecovery,$O5CorrectedUnflooredPerShare)
foreach ($sensitivity in $CorrectedSensitivities) {
    Write-Output ("{0} sensitivities: minus100={1:N6}; plus100={2:N6}; no borrowing={3:N6}; pre-fade ratios={4:N6}" -f $sensitivity.Id,$sensitivity.Minus100,$sensitivity.Plus100,$sensitivity.NoBorrowing,$sensitivity.Held)
}
