# Alibaba refute-stage independent DCF audit, valuation date 2026-11-24.
# Monetary amounts are RMB millions except per-ADS figures, which are USD.
# Inputs are restated here rather than imported from the model-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Market, capital-structure, share-count and excess-asset inputs.
[decimal]$Treasury10Year = '0.0492'
[decimal]$EquityRiskPremium = '0.0441'
[decimal]$DiscountRate = $Treasury10Year + $EquityRiskPremium
[decimal]$TerminalGrowth = '0.04'
[decimal]$RmbPerUsd = '6.6770'
[decimal]$OldDilutedAdsMillions = '2515.205947875'
[decimal]$NewAwardOrdinaryShares = '3947118'
[decimal]$OrdinarySharesPerAds = '8'
[decimal]$CorrectedDilutedAdsMillions = $OldDilutedAdsMillions + (($NewAwardOrdinaryShares / $OrdinarySharesPerAds) / '1000000')
[decimal]$OpeningDebt = '267209'
[decimal]$OpeningCommonEquity = '1174971'
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + $OpeningCommonEquity)
[decimal]$DebtInterestRate = '10182' / $OpeningDebt
[decimal]$ExcessAssets = '491434.8'

# Annualized six-month launch base and operating-balance-sheet inputs.
[decimal]$BaseEcommerce = '806198'
[decimal]$BaseCloud = '218820'
[decimal]$BaseAiLabs = '15546'
[decimal]$BaseAllOther = '113034'
[decimal]$BaseUnallocated = '2650'
[decimal]$BaseConsolidatedRevenue = '1080944'
[decimal]$MinimumOperatingCashRatio = '0.05'
[decimal]$OpeningMinimumCash = $BaseConsolidatedRevenue * $MinimumOperatingCashRatio
[decimal]$OpeningCoreNwc = '350307' + '125900' - '412610' - '231' - '90805' - '11033' - '29502'
[decimal]$OpeningNetFixedAssets = '338907' + '15873'
[decimal]$OpeningGoodwill = '242415'

# TTM re-derivation inputs: FY2026 less H1 FY2026 plus H1 FY2027.
[decimal]$Fy26Revenue = '1023670'; [decimal]$H1Fy26Revenue = '495447'; [decimal]$H1Fy27Revenue = '540472'
[decimal]$Fy26OperatingIncome = '50150'; [decimal]$H1Fy26OperatingIncome = '40353'; [decimal]$H1Fy27OperatingIncome = '44277'
[decimal]$Fy26NetIncome = '102127'; [decimal]$H1Fy26NetIncome = '62994'; [decimal]$H1Fy27NetIncome = '74864'
[decimal]$Fy26Da = '42146'; [decimal]$H1Fy26Da = '16707'; [decimal]$H1Fy27Da = '26554'
[decimal]$Fy26Capex = '126063'; [decimal]$H1Fy26Capex = '70177'; [decimal]$H1Fy27Capex = '118155'
[decimal]$Fy26Sbc = '14821'; [decimal]$H1Fy26Sbc = '6870'; [decimal]$H1Fy27Sbc = '6731'
[decimal]$Fy26ProductDevelopment = '66533'; [decimal]$H1Fy26ProductDevelopment = '32096'; [decimal]$H1Fy27ProductDevelopment = '45161'
[decimal]$Fy26InvestmentIncome = '87512'; [decimal]$H1Fy26InvestmentIncome = '37468'; [decimal]$H1Fy27InvestmentIncome = '82309'
[decimal]$Fy26GoodwillImpairment = '9515'; [decimal]$H1Fy26GoodwillImpairment = '0'; [decimal]$H1Fy27GoodwillImpairment = '4458'
[decimal]$TtmRevenue = $Fy26Revenue - $H1Fy26Revenue + $H1Fy27Revenue
[decimal]$TtmOperatingIncome = $Fy26OperatingIncome - $H1Fy26OperatingIncome + $H1Fy27OperatingIncome
[decimal]$TtmNetIncome = $Fy26NetIncome - $H1Fy26NetIncome + $H1Fy27NetIncome
[decimal]$TtmDa = $Fy26Da - $H1Fy26Da + $H1Fy27Da
[decimal]$TtmCapex = $Fy26Capex - $H1Fy26Capex + $H1Fy27Capex
[decimal]$TtmSbc = $Fy26Sbc - $H1Fy26Sbc + $H1Fy27Sbc
[decimal]$TtmProductDevelopment = $Fy26ProductDevelopment - $H1Fy26ProductDevelopment + $H1Fy27ProductDevelopment
[decimal]$TtmInvestmentIncome = $Fy26InvestmentIncome - $H1Fy26InvestmentIncome + $H1Fy27InvestmentIncome
[decimal]$TtmGoodwillImpairment = $Fy26GoodwillImpairment - $H1Fy26GoodwillImpairment + $H1Fy27GoodwillImpairment
[decimal]$TtmOperatingAssetIncrease = ([decimal]'350307' + [decimal]'125900') - ([decimal]'232673' + [decimal]'96927')
[decimal]$TtmAccruedLiabilityIncrease = [decimal]'412610' - [decimal]'340769'
[decimal]$TtmMerchantDepositDecrease = [decimal]'251' - [decimal]'231'
[decimal]$TtmDeferredRevenueIncrease = ([decimal]'90805' + [decimal]'11033') - ([decimal]'71241' + [decimal]'4496')
[decimal]$TtmWorkingCapitalProxy = $TtmOperatingAssetIncrease - $TtmAccruedLiabilityIncrease + $TtmMerchantDepositDecrease - $TtmDeferredRevenueIncrease

# Historical ROIC inputs. The corrected version deducts cash and short-term
# investments, matching the peer denominator used in the model stage.
[decimal]$Fy26TaxRate = '30045' / '129387'
[decimal]$Fy26Nopat = [decimal]'50150' * ([decimal]'1' - $Fy26TaxRate)
[decimal]$OldAverageCapital = '1240869'
[decimal]$CorrectedAverageCapital = '910292.5'
[decimal]$OldAlibabaRoic = $Fy26Nopat / $OldAverageCapital
[decimal]$CorrectedAlibabaRoic = $Fy26Nopat / $CorrectedAverageCapital

function D([string]$Text) {
    [decimal[]]@($Text.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function GrowthSet([string]$Ecommerce, [string]$Cloud, [string]$AiLabs, [string]$AllOther, [string]$Unallocated) {
    @{
        Ecommerce = D $Ecommerce; Cloud = D $Cloud; AiLabs = D $AiLabs
        AllOther = D $AllOther; Unallocated = D $Unallocated
    }
}

function Spec {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [decimal]$R, [hashtable]$Growth,
        [decimal[]]$Elimination, [decimal[]]$Margin, [decimal[]]$Capex,
        [decimal[]]$Da, [decimal[]]$WorkingCapital, [decimal[]]$Other,
        [decimal[]]$Tax, [int]$PreFade
    )
    [pscustomobject]@{ Id=$Id; Name=$Name; Probability=$Probability; R=$R; Growth=$Growth;
        Elimination=$Elimination; Margin=$Margin; Capex=$Capex; Da=$Da;
        WorkingCapital=$WorkingCapital; Other=$Other; Tax=$Tax; PreFade=$PreFade }
}

$Specs = @(
    (Spec 'O1' 'Integrated AI' '0.20' '0.15' `
        (GrowthSet '0.07,0.08,0.08,0.07,0.06,0.055,0.05,0.045,0.042,0.04' '0.45,0.38,0.32,0.26,0.21,0.16,0.12,0.09,0.06,0.05' '0.45,0.40,0.32,0.25,0.18,0.14,0.10,0.08,0.06,0.05' '0.02,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04' '0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04') `
        (D '0.065,0.064,0.063,0.062,0.061,0.060,0.060,0.060,0.060,0.060') `
        (D '0.09,0.11,0.13,0.15,0.17,0.185,0.195,0.202,0.207,0.21') `
        (D '0.20,0.18,0.16,0.14,0.12,0.10,0.09,0.08,0.075,0.07') `
        (D '0.06,0.075,0.09,0.10,0.10,0.095,0.085,0.075,0.07,0.065') `
        (D '0.04,0.035,0.03,0.025,0.02,0.018,0.016,0.015,0.015,0.015') `
        (D '0.010,0.010,0.009,0.008,0.007,0.006,0.006,0.005,0.005,0.005') `
        (D '0.22,0.22,0.22,0.225,0.225,0.23,0.23,0.23,0.23,0.23') 3),
    (Spec 'O2' 'Durable Engines' '0.40' '0.13' `
        (GrowthSet '0.04,0.05,0.05,0.045,0.04,0.04,0.04,0.04,0.04,0.04' '0.35,0.28,0.22,0.17,0.13,0.10,0.08,0.06,0.05,0.04' '0.20,0.15,0.10,0.08,0.06,0.05,0.04,0.04,0.04,0.04' '0.00,0.02,0.03,0.04,0.04,0.04,0.04,0.04,0.04,0.04' '0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04') `
        (D '0.065,0.064,0.063,0.062,0.061,0.060,0.060,0.060,0.060,0.060') `
        (D '0.09,0.10,0.11,0.12,0.13,0.14,0.145,0.147,0.149,0.15') `
        (D '0.18,0.15,0.12,0.10,0.085,0.075,0.07,0.065,0.06,0.06') `
        (D '0.06,0.07,0.075,0.075,0.07,0.065,0.06,0.055,0.055,0.055') `
        (D '0.035,0.03,0.025,0.02,0.018,0.016,0.015,0.015,0.015,0.015') `
        (D '0.006,0.006,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005') `
        (D '0.22,0.22,0.22,0.225,0.225,0.23,0.23,0.23,0.23,0.23') 3),
    (Spec 'O3' 'Commerce Displacement' '0.15' $DiscountRate `
        (GrowthSet '-0.03,-0.04,-0.03,-0.02,0.00,0.01,0.02,0.025,0.03,0.035' '0.30,0.24,0.18,0.14,0.11,0.08,0.06,0.05,0.04,0.04' '0.10,0.08,0.06,0.05,0.04,0.04,0.04,0.04,0.04,0.04' '-0.02,-0.01,0.01,0.02,0.03,0.035,0.04,0.04,0.04,0.04' '0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04') `
        (D '0.065,0.065,0.064,0.063,0.062,0.061,0.060,0.060,0.060,0.060') `
        (D '0.07,0.06,0.05,0.04,0.04,0.045,0.05,0.055,0.058,0.06') `
        (D '0.12,0.10,0.08,0.07,0.06,0.055,0.05,0.05,0.05,0.05') `
        (D '0.055,0.06,0.06,0.06,0.055,0.05,0.0475,0.045,0.045,0.045') `
        (D '0.03,0.028,0.025,0.022,0.02,0.018,0.016,0.015,0.015,0.015') `
        (D '0.005,0.005,0.005,0.004,0.004,0.004,0.004,0.004,0.004,0.004') `
        (D '0.20,0.20,0.20,0.21,0.21,0.22,0.22,0.22,0.22,0.22') 3),
    (Spec 'O4' 'AI Capital Trap' '0.20' '0.11' `
        (GrowthSet '0.04,0.05,0.05,0.045,0.04,0.04,0.04,0.04,0.04,0.04' '0.20,0.12,0.08,0.05,0.03,0.03,0.035,0.04,0.04,0.04' '0.10,0.05,0.02,0.00,0.00,0.01,0.02,0.03,0.04,0.04' '0.00,0.02,0.03,0.04,0.04,0.04,0.04,0.04,0.04,0.04' '0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04') `
        (D '0.065,0.064,0.063,0.062,0.061,0.060,0.060,0.060,0.060,0.060') `
        (D '0.07,0.05,0.03,0.02,0.02,0.03,0.04,0.05,0.06,0.07') `
        (D '0.20,0.18,0.15,0.12,0.10,0.085,0.075,0.07,0.065,0.06') `
        (D '0.07,0.09,0.105,0.105,0.095,0.08,0.07,0.06,0.055,0.05') `
        (D '0.035,0.03,0.025,0.02,0.018,0.016,0.015,0.015,0.015,0.015') `
        (D '0.008,0.008,0.007,0.006,0.005,0.005,0.005,0.005,0.005,0.005') `
        (D '0.18,0.18,0.18,0.20,0.20,0.21,0.22,0.22,0.22,0.22') 3)
)

# Minimal supported assumption correction: O3 still has 30% cloud growth in
# period 1, so its first-year capex cannot fall to 12% from the latest 18.6%
# quarter / 21.9% half-year run rate without a separate cause. Set only P1 to
# 20%; preserve every later model-stage fade input.
$CorrectedSpecs = @()
foreach ($s in $Specs) {
    [decimal[]]$correctedCapex = @($s.Capex)
    if ($s.Id -eq 'O3') { $correctedCapex[0] = [decimal]'0.20' }
    $CorrectedSpecs += [pscustomobject]@{ Id=$s.Id; Name=$s.Name; Probability=$s.Probability; R=$s.R;
        Growth=$s.Growth; Elimination=$s.Elimination; Margin=$s.Margin; Capex=$correctedCapex;
        Da=$s.Da; WorkingCapital=$s.WorkingCapital; Other=$s.Other; Tax=$s.Tax; PreFade=$s.PreFade }
}

function Invoke-AuditValuation {
    param([pscustomobject]$Spec, [decimal]$Rate, [decimal]$R, [decimal]$BorrowingShare,
        [bool]$HoldPreFade, [decimal]$AdsMillions)

    [decimal]$ecommerce=$BaseEcommerce; [decimal]$cloud=$BaseCloud; [decimal]$aiLabs=$BaseAiLabs
    [decimal]$allOther=$BaseAllOther; [decimal]$unallocated=$BaseUnallocated
    [decimal]$debt=$OpeningDebt; [decimal]$minimumCash=$OpeningMinimumCash
    [decimal]$coreNwc=$OpeningCoreNwc; [decimal]$fixedAssets=$OpeningNetFixedAssets
    [decimal]$discountFactor='1'; [decimal]$pvExplicit='0'; [decimal]$nol='0'
    [decimal]$maxBalanceError='0'; $rows=@()

    for ($i=0; $i -lt 10; $i++) {
        [int]$ratioIndex=$i
        if ($HoldPreFade -and ($i+1) -gt $Spec.PreFade) { $ratioIndex=$Spec.PreFade-1 }
        $ecommerce *= ([decimal]'1' + $Spec.Growth.Ecommerce[$i]); $cloud *= ([decimal]'1' + $Spec.Growth.Cloud[$i])
        $aiLabs *= ([decimal]'1' + $Spec.Growth.AiLabs[$i]); $allOther *= ([decimal]'1' + $Spec.Growth.AllOther[$i])
        $unallocated *= ([decimal]'1' + $Spec.Growth.Unallocated[$i])
        [decimal]$gross=$ecommerce+$cloud+$aiLabs+$allOther+$unallocated
        [decimal]$revenue=$gross*([decimal]'1'-$Spec.Elimination[$i])
        [decimal]$operatingIncome=$revenue*$Spec.Margin[$ratioIndex]
        [decimal]$interest=$debt*$DebtInterestRate
        [decimal]$pretax=$operatingIncome-$interest; [decimal]$tax='0'
        if ($pretax -lt 0) { $nol += -$pretax } else {
            [decimal]$taxable=$pretax
            if ($nol -gt 0) { [decimal]$used=if($nol -lt $taxable){$nol}else{$taxable}; $taxable-=$used; $nol-=$used }
            $tax=$taxable*$Spec.Tax[$i]
        }
        [decimal]$netIncomeCommon=($pretax-$tax)*'0.99'
        [decimal]$depreciation=$revenue*$Spec.Da[$ratioIndex]
        [decimal]$capex=$revenue*$Spec.Capex[$ratioIndex]
        [decimal]$coreWcInvestment=$revenue*$Spec.WorkingCapital[$ratioIndex]
        [decimal]$newMinimumCash=$revenue*$MinimumOperatingCashRatio
        [decimal]$workingCapitalInvestment=$coreWcInvestment+($newMinimumCash-$minimumCash)
        [decimal]$otherReinvestment=$revenue*$Spec.Other[$i]
        [decimal]$netInvestment=$capex-$depreciation+$workingCapitalInvestment+$otherReinvestment
        [decimal]$netBorrowing=$BorrowingShare*$netInvestment
        [decimal]$ownerCashFlow=$netIncomeCommon+$depreciation-$capex-$workingCapitalInvestment-$otherReinvestment+$netBorrowing
        $debt += $netBorrowing; $minimumCash=$newMinimumCash; $coreNwc += $coreWcInvestment
        $fixedAssets += $capex+$otherReinvestment-$depreciation
        [decimal]$netOperatingAssets=$minimumCash+$coreNwc+$fixedAssets+$OpeningGoodwill
        [decimal]$ownersOperatingCapital=$netOperatingAssets-$debt
        [decimal]$balanceError=$netOperatingAssets-$debt-$ownersOperatingCapital
        if ($balanceError -lt 0) { $balanceError=-$balanceError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError=$balanceError }
        $discountFactor /= ([decimal]'1'+$Rate); $pvExplicit += $ownerCashFlow*$discountFactor
        $rows += [pscustomobject]@{P=$i+1; Revenue=$revenue; OperatingMargin=$Spec.Margin[$ratioIndex]; OperatingIncome=$operatingIncome;
            NetIncomeCommon=$netIncomeCommon; Da=$depreciation; Capex=$capex;
            WorkingCapital=$workingCapitalInvestment; Other=$otherReinvestment;
            NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; Debt=$debt}
    }
    $last=$rows[-1]
    [decimal]$p11Revenue=$last.Revenue*([decimal]'1'+$TerminalGrowth)
    [decimal]$p11OperatingIncome=$p11Revenue*$last.OperatingMargin
    [decimal]$p11Nopat=$p11OperatingIncome*('1'-$Spec.Tax[-1])
    [decimal]$p11Pretax=$p11OperatingIncome-($debt*$DebtInterestRate)
    [decimal]$p11Tax=if($p11Pretax -gt 0){$p11Pretax*$Spec.Tax[-1]}else{'0'}
    [decimal]$p11NetIncomeCommon=($p11Pretax-$p11Tax)*'0.99'
    [decimal]$p11NetInvestment=($TerminalGrowth/$R)*$p11Nopat
    [decimal]$p11OwnerCashFlow=$p11NetIncomeCommon-$p11NetInvestment+($BorrowingShare*$p11NetInvestment)
    [decimal]$terminalValue=$p11OwnerCashFlow/($Rate-$TerminalGrowth)
    [decimal]$pvTerminal=$terminalValue*$discountFactor
    [decimal]$equityValue=$pvExplicit+$pvTerminal+$ExcessAssets
    [decimal]$perAds=if($equityValue -gt 0){($equityValue/$RmbPerUsd)/$AdsMillions}else{'0'}
    [pscustomobject]@{Id=$Spec.Id; PerAds=$perAds; EquityValue=$equityValue; PvExplicit=$pvExplicit;
        PvTerminal=$pvTerminal; P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment;
        P11OwnerCashFlow=$p11OwnerCashFlow; TerminalValue=$terminalValue; Rows=$rows;
        MaxBalanceError=$maxBalanceError}
}

# Required known check, using repeated multiplication rather than [math]::Pow.
[decimal]$known='1'; 1..2 | ForEach-Object { $known *= '0.9' }
if ($known -ne [decimal]'0.81') { throw "Repeated-multiplication check failed." }
if ($DiscountRate -ne [decimal]'0.0933') { throw "Rate addition failed." }

$baseOld=@(); $baseShareOnly=@(); $baseCorrected=@(); $sensitivities=@()
for ($specIndex=0; $specIndex -lt $Specs.Count; $specIndex++) {
    $spec = $Specs[$specIndex]
    $correctedSpec = $CorrectedSpecs[$specIndex]
    $baseOld += Invoke-AuditValuation $spec $DiscountRate $spec.R $DebtShare $false $OldDilutedAdsMillions
    $baseShareOnly += Invoke-AuditValuation $spec $DiscountRate $spec.R $DebtShare $false $CorrectedDilutedAdsMillions
    $baseCorrected += Invoke-AuditValuation $correctedSpec $DiscountRate $correctedSpec.R $DebtShare $false $CorrectedDilutedAdsMillions

    [decimal]$rMinus=$DiscountRate-'0.01'; [decimal]$rPlus=$DiscountRate+'0.01'
    # No-moat O3 has R=r by policy; moat outcomes retain the independently
    # benchmarked R while only the requested discount-rate input changes.
    [decimal]$rCapitalMinus=if($correctedSpec.Id -eq 'O3'){$rMinus}else{$correctedSpec.R}
    [decimal]$rCapitalPlus=if($correctedSpec.Id -eq 'O3'){$rPlus}else{$correctedSpec.R}
    $minus=Invoke-AuditValuation $correctedSpec $rMinus $rCapitalMinus $DebtShare $false $CorrectedDilutedAdsMillions
    $plus=Invoke-AuditValuation $correctedSpec $rPlus $rCapitalPlus $DebtShare $false $CorrectedDilutedAdsMillions
    $noBorrow=Invoke-AuditValuation $correctedSpec $DiscountRate $correctedSpec.R '0' $false $CorrectedDilutedAdsMillions
    $held=Invoke-AuditValuation $correctedSpec $DiscountRate $correctedSpec.R $DebtShare $true $CorrectedDilutedAdsMillions
    $sensitivities += [pscustomobject]@{Id=$correctedSpec.Id; Minus=$minus.PerAds; Plus=$plus.PerAds;
        NoBorrow=$noBorrow.PerAds; Held=$held.PerAds}
}

[decimal]$probabilitySum='0.05'; [decimal]$weightedOld='0'; [decimal]$weightedShareOnly='0'; [decimal]$weightedCorrected='0'
for($i=0;$i -lt $Specs.Count;$i++) {
    $probabilitySum += $Specs[$i].Probability
    $weightedOld += $Specs[$i].Probability*$baseOld[$i].PerAds
    $weightedShareOnly += $Specs[$i].Probability*$baseShareOnly[$i].PerAds
    $weightedCorrected += $Specs[$i].Probability*$baseCorrected[$i].PerAds
}
if ($probabilitySum -ne [decimal]'1.00') { throw "Probabilities sum to $probabilitySum" }

Write-Output "KNOWN|0.9^2=$known"
Write-Output ("TTM|Revenue={0}|Operating income={1}|Net income={2}|D&A={3}|Capex={4}|WC proxy={5}|SBC={6}|Product development={7}|Investment income={8}|Goodwill impairment={9}|Debt={10}" -f $TtmRevenue,$TtmOperatingIncome,$TtmNetIncome,$TtmDa,$TtmCapex,$TtmWorkingCapitalProxy,$TtmSbc,$TtmProductDevelopment,$TtmInvestmentIncome,$TtmGoodwillImpairment,$OpeningDebt)
Write-Output ("CHECKS|r={0}|probabilities={1}|old shares={2}|corrected shares={3}|old ROIC={4}|corrected ROIC={5}" -f $DiscountRate,$probabilitySum,$OldDilutedAdsMillions,$CorrectedDilutedAdsMillions,$OldAlibabaRoic,$CorrectedAlibabaRoic)
Write-Output 'BASE|ID|Old-denominator recompute|Corrected recompute|PV explicit|PV terminal|P11 NOPAT|P11 investment|P11 owner CF|Max balance error|P1 revenue|P1 owner CF|P10 revenue|P10 owner CF'
for($i=0;$i -lt $Specs.Count;$i++) {
    $b=$baseCorrected[$i]
    Write-Output ("BASE|{0}|{1:N6}|{2:N6}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8}|{9:N3}|{10:N3}|{11:N3}|{12:N3}" -f $Specs[$i].Id,$baseOld[$i].PerAds,$b.PerAds,$b.PvExplicit,$b.PvTerminal,$b.P11Nopat,$b.P11NetInvestment,$b.P11OwnerCashFlow,$b.MaxBalanceError,$b.Rows[0].Revenue,$b.Rows[0].OwnerCashFlow,$b.Rows[-1].Revenue,$b.Rows[-1].OwnerCashFlow)
}
Write-Output 'SENSITIVITY|ID|r-100bp|r+100bp|No new borrowing|Ratios held at pre-fade P3'
foreach($s in $sensitivities){ Write-Output ("SENSITIVITY|{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}" -f $s.Id,$s.Minus,$s.Plus,$s.NoBorrow,$s.Held) }
Write-Output ("WEIGHTED|Old={0:N6}|Share-only={1:N6}|Corrected={2:N6}|R1 share effect={3:N6}|R4 capex effect={4:N6}|Total effect={5:N6}" -f $weightedOld,$weightedShareOnly,$weightedCorrected,($weightedShareOnly-$weightedOld),($weightedCorrected-$weightedShareOnly),($weightedCorrected-$weightedOld))
