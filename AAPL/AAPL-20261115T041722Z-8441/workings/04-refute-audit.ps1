# Independent refutation audit of the Apple outcome DCF
# Valuation date: 2026-11-14
# Units: USD millions except per-share figures; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------
# Primary-source and model inputs
# ------------------------------
[decimal]$Treasury10Y = 0.0515
[decimal]$ERP = 0.0441
[decimal]$R = $Treasury10Y + $ERP
[decimal]$Shares = 14592.305
[decimal]$CoverShares = 14532.182
[decimal]$TaxRate = 0.17
[decimal]$DebtRate = 0.05
[decimal]$LatestDebtCarrying = 80111
[decimal]$OpeningInvestedCapital = 85269
[decimal]$L = $LatestDebtCarrying / $OpeningInvestedCapital
[decimal]$OpeningDebtOriginal = 88175

# Audited FY2026 baseline.
[decimal]$Revenue0 = 478834
[decimal]$NetIncome0 = 132175
[decimal]$DA0 = 13423
[decimal]$Capex0 = 9041
[decimal]$WorkingCapital0 = -([decimal]-3994 + [decimal]-6716 + [decimal]-8905 + [decimal]-21117 + [decimal]12171 + [decimal]13703)
[decimal]$NetBorrowing0 = -12396 - 5911
[decimal]$OwnerCashReported0 = $NetIncome0 + $DA0 - $Capex0 - $WorkingCapital0 + $NetBorrowing0
[decimal]$TariffRefundAfterTax = [decimal]14714.676*[decimal]0.11 + [decimal]14630.318*[decimal]0.05
[decimal]$NormalizedNetIncome0 = $NetIncome0-$TariffRefundAfterTax
[decimal]$NormalizedOwnerCash0 = $OwnerCashReported0-$TariffRefundAfterTax

# Period-one construction from the four FY2026 quarters.
[decimal]$Q1 = 143756
[decimal]$Q2 = 111184
[decimal]$Q3 = 109417
[decimal]$Q4 = 114477
[decimal]$Q1Days = 91
[decimal]$RemainingQ1Days = 42
[decimal]$FollowingQ1Days = 50

# Correct the post-balance-sheet asset/debt roll.
[decimal]$FYEndExcessAssets = 106935
[decimal]$NewNotePrincipal = 7500
# Offering-price proceeds less $10.025m underwriting discounts and $9.08m expenses.
[decimal]$NewNoteNetProceeds = 7471.0675
# EUR1.4bn principal and 1.625% annual interest paid 2026-11-10; ECB spot USD/EUR=1.1214.
[decimal]$MaturedEuroPrincipal = 1400
[decimal]$MaturedEuroCoupon = 0.01625
[decimal]$EURUSD = 1.1214
[decimal]$MaturityPrincipalCash = $MaturedEuroPrincipal * $EURUSD
[decimal]$MaturityInterestCash = $MaturedEuroPrincipal * $MaturedEuroCoupon * $EURUSD
[decimal]$DividendPerShare = 0.27
[decimal]$DividendLiability = $CoverShares * $DividendPerShare

[decimal]$ExcessAssetsOriginal = $FYEndExcessAssets + $NewNotePrincipal
[decimal]$ExcessAssetsIssueCorrected = $FYEndExcessAssets + $NewNoteNetProceeds
[decimal]$ExcessAssetsMaturityCorrected = $ExcessAssetsIssueCorrected - $MaturityPrincipalCash - $MaturityInterestCash
[decimal]$ExcessAssetsCorrected = $ExcessAssetsMaturityCorrected - $DividendLiability
[decimal]$OpeningDebtCorrected = $OpeningDebtOriginal - $MaturityPrincipalCash

if (([decimal]2 + [decimal]3) -ne 5) { throw 'Decimal arithmetic self-test failed.' }
if ($R -ne [decimal]0.0956) { throw 'Hurdle-rate check failed.' }
if (($Q1 + $Q2 + $Q3 + $Q4) -ne $Revenue0) { throw 'Quarter sum failed.' }
if ($WorkingCapital0 -ne [decimal]14858) { throw 'Working-capital baseline failed.' }
if ($OwnerCashReported0 -ne [decimal]103392) { throw 'Owner-cash baseline failed.' }

$Cases = @(
    [pscustomobject]@{ID='O1'; Name='Agentic expansion'; P=[decimal]0.20; G1=[decimal]0.08; G2=[decimal]0.05; QG=[decimal]0.10; C1=[decimal]0.235; C5=[decimal]0.275; C10=[decimal]0.280; GM1=[decimal]0.460; GM5=[decimal]0.510; GM10=[decimal]0.520; K1=[decimal]0.026; K5=[decimal]0.032; K10=[decimal]0.030; D1=[decimal]0.030; D5=[decimal]0.030; D10=[decimal]0.028; W=[decimal]0.25; TG=[decimal]0.040},
    [pscustomobject]@{ID='O2'; Name='Ecosystem renewal'; P=[decimal]0.42; G1=[decimal]0.05; G2=[decimal]0.03; QG=[decimal]0.085; C1=[decimal]0.230; C5=[decimal]0.255; C10=[decimal]0.250; GM1=[decimal]0.455; GM5=[decimal]0.490; GM10=[decimal]0.490; K1=[decimal]0.023; K5=[decimal]0.027; K10=[decimal]0.026; D1=[decimal]0.030; D5=[decimal]0.028; D10=[decimal]0.026; W=[decimal]0.25; TG=[decimal]0.038},
    [pscustomobject]@{ID='O3'; Name='Supplier capture'; P=[decimal]0.13; G1=[decimal]0.04; G2=[decimal]0.025; QG=[decimal]0.085; C1=[decimal]0.215; C5=[decimal]0.195; C10=[decimal]0.205; GM1=[decimal]0.435; GM5=[decimal]0.420; GM10=[decimal]0.440; K1=[decimal]0.022; K5=[decimal]0.025; K10=[decimal]0.025; D1=[decimal]0.030; D5=[decimal]0.028; D10=[decimal]0.026; W=[decimal]0.35; TG=[decimal]0.030},
    [pscustomobject]@{ID='O4'; Name='Platform dilution'; P=[decimal]0.17; G1=[decimal]0.015; G2=[decimal]0.01; QG=[decimal]0.07; C1=[decimal]0.220; C5=[decimal]0.175; C10=[decimal]0.170; GM1=[decimal]0.445; GM5=[decimal]0.420; GM10=[decimal]0.410; K1=[decimal]0.020; K5=[decimal]0.022; K10=[decimal]0.022; D1=[decimal]0.030; D5=[decimal]0.026; D10=[decimal]0.024; W=[decimal]0.25; TG=[decimal]0.020},
    [pscustomobject]@{ID='O5'; Name='Franchise fracture'; P=[decimal]0.08; G1=[decimal]-0.035; G2=[decimal]-0.01; QG=[decimal]0.07; C1=[decimal]0.200; C5=[decimal]0.140; C10=[decimal]0.120; GM1=[decimal]0.430; GM5=[decimal]0.380; GM10=[decimal]0.340; K1=[decimal]0.018; K5=[decimal]0.016; K10=[decimal]0.020; D1=[decimal]0.030; D5=[decimal]0.024; D10=[decimal]0.020; W=[decimal]0.20; TG=[decimal]0}
)

if ((($Cases | Measure-Object P -Sum).Sum) -ne [decimal]1) { throw 'Probability sum failed.' }

function Get-DecimalPower {
    param([decimal]$Base, [int]$Exponent)
    [decimal]$Result = 1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $Result *= $Base } }
    return $Result
}

function Get-Anchor {
    param([int]$Year, [decimal]$V1, [decimal]$V5, [decimal]$V10, [bool]$HoldPreFade)
    if ($HoldPreFade -and $Year -gt 5) { return $V5 }
    if ($Year -le 5) { return $V1 + ($V5-$V1) * ([decimal]($Year-1)/4) }
    return $V5 + ($V10-$V5) * ([decimal]($Year-5)/5)
}

function Get-PeriodOneRevenue {
    param($Case)
    [decimal]$GuidedQ1 = $Q1 * (1+$Case.QG)
    return $GuidedQ1*($RemainingQ1Days/$Q1Days) + ($Q2+$Q3+$Q4)*(1+$Case.G1) + $GuidedQ1*(1+$Case.G1)*($FollowingQ1Days/$Q1Days)
}

function Invoke-AuditCase {
    param($Case, [decimal]$ExcessAssets, [decimal]$OpeningDebt, [bool]$HoldPreFade = $false, [bool]$ZeroBorrowing = $false)

    [decimal]$Revenue = Get-PeriodOneRevenue $Case
    [decimal]$PriorRevenue = $Revenue0
    [decimal]$Debt = $OpeningDebt
    [decimal]$IC = $OpeningInvestedCapital
    [decimal]$PV = 0
    $Rows = @()

    foreach ($Year in 1..10) {
        if ($Year -gt 1) {
            [decimal]$Growth = if ($Year -le 5 -or $HoldPreFade) { $Case.G1 } else { $Case.G2 }
            $Revenue *= (1+$Growth)
        }
        [decimal]$OCMargin = Get-Anchor $Year $Case.C1 $Case.C5 $Case.C10 $HoldPreFade
        [decimal]$GM = Get-Anchor $Year $Case.GM1 $Case.GM5 $Case.GM10 $HoldPreFade
        [decimal]$CapexRate = Get-Anchor $Year $Case.K1 $Case.K5 $Case.K10 $HoldPreFade
        [decimal]$DARate = Get-Anchor $Year $Case.D1 $Case.D5 $Case.D10 $HoldPreFade
        [decimal]$DA = $Revenue*$DARate
        [decimal]$Capex = $Revenue*$CapexRate
        [decimal]$WC = ($Revenue-$PriorRevenue)*$Case.W
        [decimal]$NetInvestment = $Capex-$DA+$WC
        [decimal]$NetBorrowing = if($ZeroBorrowing){0}else{$L*$NetInvestment}
        [decimal]$OwnerCashZero = $Revenue*$OCMargin
        [decimal]$NetIncome = $OwnerCashZero-$DA+$Capex+$WC
        [decimal]$Pretax = $NetIncome/(1-$TaxRate)
        [decimal]$Interest = $Debt*$DebtRate
        [decimal]$OI = $Pretax+$Interest
        [decimal]$Tax = $Pretax*$TaxRate
        [decimal]$GP = $Revenue*$GM
        [decimal]$Opex = $GP-$OI
        [decimal]$OwnerCash = $NetIncome+$DA-$Capex-$WC+$NetBorrowing
        [decimal]$EndingIC = $IC+$NetInvestment
        [decimal]$EndingDebt = $Debt+$NetBorrowing
        [decimal]$DF = Get-DecimalPower (1+$R) $Year
        $PV += $OwnerCash/$DF

        [decimal]$Tolerance = [decimal]0.000001
        if ([math]::Abs([double](($GP-$Opex)-$OI)) -gt [double]$Tolerance) { throw "$($Case.ID) Y$Year operating statement failed" }
        if ([math]::Abs([double](($Pretax-$Tax)-$NetIncome)) -gt [double]$Tolerance) { throw "$($Case.ID) Y$Year income statement failed" }
        if ([math]::Abs([double](($NetIncome+$DA-$Capex-$WC+$NetBorrowing)-$OwnerCash)) -gt [double]$Tolerance) { throw "$($Case.ID) Y$Year owner-cash bridge failed" }
        if ([math]::Abs([double](($EndingIC-$IC)-$NetInvestment)) -gt [double]$Tolerance) { throw "$($Case.ID) Y$Year IC roll failed" }
        if ([math]::Abs([double](($EndingDebt-$Debt)-$NetBorrowing)) -gt [double]$Tolerance) { throw "$($Case.ID) Y$Year debt roll failed" }

        $Rows += [pscustomobject]@{Year=$Year; Revenue=$Revenue; GM=$GM; OI=$OI; OM=$OI/$Revenue; NI=$NetIncome; Tax=$Tax; DA=$DA; Capex=$Capex; WC=$WC; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; IC=$EndingIC; Debt=$EndingDebt; NOPAT=$OI*(1-$TaxRate)}
        $PriorRevenue=$Revenue; $IC=$EndingIC; $Debt=$EndingDebt
    }

    $Y10=$Rows[-1]
    [decimal]$TerminalRevenue=$Y10.Revenue*(1+$Case.TG)
    [decimal]$TerminalDARate = if($HoldPreFade){$Case.D5}else{$Case.D10}
    [decimal]$TerminalCapexRate = if($HoldPreFade){$Case.K5}else{$Case.K10}
    [decimal]$TerminalDA=$TerminalRevenue*$TerminalDARate
    [decimal]$TerminalCapex=$TerminalRevenue*$TerminalCapexRate
    [decimal]$TerminalWC=($TerminalRevenue-$Y10.Revenue)*$Case.W
    [decimal]$TerminalNetInvestment=$TerminalCapex-$TerminalDA+$TerminalWC
    [decimal]$TerminalNetBorrowing=if($ZeroBorrowing){0}else{$L*$TerminalNetInvestment}
    [decimal]$TerminalOI=$TerminalRevenue*$Y10.OM
    [decimal]$TerminalInterest=$Y10.Debt*$DebtRate
    [decimal]$TerminalNI=($TerminalOI-$TerminalInterest)*(1-$TaxRate)
    [decimal]$TerminalOwnerCash=$TerminalNI+$TerminalDA-$TerminalCapex-$TerminalWC+$TerminalNetBorrowing
    [decimal]$TV=$TerminalOwnerCash/($R-$Case.TG)
    $PV += $TV/(Get-DecimalPower (1+$R) 10)
    [decimal]$PerShare=($PV+$ExcessAssets)/$Shares

    return [pscustomobject]@{Case=$Case; Rows=$Rows; TerminalRevenue=$TerminalRevenue; TerminalOwnerCash=$TerminalOwnerCash; PerShare=$PerShare; PV=$PV}
}

$Results=@()
$PublishedZeroBorrow = @{O1=[decimal]220.257743136058; O2=[decimal]161.160054846281; O3=[decimal]118.010271345426; O4=[decimal]84.594994360689; O5=[decimal]50.163215924425}
[decimal]$WeightedOriginal=0
[decimal]$WeightedIssueCorrected=0
[decimal]$WeightedMaturityCorrected=0
[decimal]$WeightedCorrected=0
[decimal]$WeightedPublishedZero=0
[decimal]$WeightedRerunZero=0
[decimal]$WeightedCorrectedZero=0
foreach($Case in $Cases){
    $Original=Invoke-AuditCase $Case $ExcessAssetsOriginal $OpeningDebtOriginal
    $IssueCorrected=Invoke-AuditCase $Case $ExcessAssetsIssueCorrected $OpeningDebtOriginal
    $MaturityCorrected=Invoke-AuditCase $Case $ExcessAssetsMaturityCorrected $OpeningDebtCorrected
    $Corrected=Invoke-AuditCase $Case $ExcessAssetsCorrected $OpeningDebtCorrected
    $PreFade=Invoke-AuditCase $Case $ExcessAssetsOriginal $OpeningDebtOriginal $true
    $RerunZero=Invoke-AuditCase $Case $ExcessAssetsOriginal $OpeningDebtOriginal $false $true
    $CorrectedZero=Invoke-AuditCase $Case $ExcessAssetsCorrected $OpeningDebtCorrected $false $true
    $Results += [pscustomobject]@{ID=$Case.ID; Name=$Case.Name; P=$Case.P; Original=$Original.PerShare; IssueCorrected=$IssueCorrected.PerShare; MaturityCorrected=$MaturityCorrected.PerShare; Corrected=$Corrected.PerShare; R1Effect=$IssueCorrected.PerShare-$Original.PerShare; R2Effect=$MaturityCorrected.PerShare-$IssueCorrected.PerShare; R3Effect=$Corrected.PerShare-$MaturityCorrected.PerShare; Effect=$Corrected.PerShare-$Original.PerShare; PublishedZero=$PublishedZeroBorrow[$Case.ID]; RerunZero=$RerunZero.PerShare; CorrectedZero=$CorrectedZero.PerShare; P1=$Original.Rows[0]; CorrectedP1=$Corrected.Rows[0]; TerminalRevenue=$Original.TerminalRevenue; TerminalCash=$Original.TerminalOwnerCash; CorrectedTerminalCash=$Corrected.TerminalOwnerCash; PreFade=$PreFade.PerShare}
    $WeightedOriginal += $Case.P*$Original.PerShare
    $WeightedIssueCorrected += $Case.P*$IssueCorrected.PerShare
    $WeightedMaturityCorrected += $Case.P*$MaturityCorrected.PerShare
    $WeightedCorrected += $Case.P*$Corrected.PerShare
    $WeightedPublishedZero += $Case.P*$PublishedZeroBorrow[$Case.ID]
    $WeightedRerunZero += $Case.P*$RerunZero.PerShare
    $WeightedCorrectedZero += $Case.P*$CorrectedZero.PerShare
}

Write-Output ('DECIMAL_TEST=5; DATE={0:yyyy-MM-dd}' -f (Get-Date))
Write-Output ('R={0:F8}; Treasury={1:F8}; ERP={2:F8}; L={3:F10}; PROB_SUM={4:F10}' -f $R,$Treasury10Y,$ERP,$L,(($Cases|Measure-Object P -Sum).Sum))
Write-Output ('TTM revenue={0:F2}; NI={1:F2}; D&A={2:F2}; capex={3:F2}; WC={4:F2}; net borrowing={5:F2}; reported owner cash={6:F2}' -f $Revenue0,$NetIncome0,$DA0,$Capex0,$WorkingCapital0,$NetBorrowing0,$OwnerCashReported0)
Write-Output ('NORMALIZED tariff refund after tax={0:F5}; NI={1:F5}; owner cash={2:F5}' -f $TariffRefundAfterTax,$NormalizedNetIncome0,$NormalizedOwnerCash0)
Write-Output ('POST_BS new notes principal={0:F4}; net proceeds={1:F4}; maturity principal={2:F4}; maturity interest={3:F4}; dividend liability={4:F4}' -f $NewNotePrincipal,$NewNoteNetProceeds,$MaturityPrincipalCash,$MaturityInterestCash,$DividendLiability)
Write-Output ('EXCESS original={0:F5}; corrected={1:F5}; change={2:F5}; corrected opening debt={3:F5}' -f $ExcessAssetsOriginal,$ExcessAssetsCorrected,($ExcessAssetsCorrected-$ExcessAssetsOriginal),$OpeningDebtCorrected)
Write-Output 'ID|P1 Revenue|P1 GM|P1 OM|P1 Capex|P1 DA|P1 Tax|Terminal Revenue|Terminal OCF|Original|Corrected|R1 effect|R2 effect|R3 effect|Total effect|PreFade'
foreach($x in $Results){
    Write-Output ('{0}|{1:F6}|{2:P6}|{3:P6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}|{8:F6}|{9:F12}|{10:F12}|{11:F12}|{12:F12}|{13:F12}|{14:F12}|{15:F12}' -f $x.ID,$x.P1.Revenue,$x.P1.GM,$x.P1.OM,$x.P1.Capex,$x.P1.DA,$x.P1.Tax,$x.TerminalRevenue,$x.TerminalCash,$x.Original,$x.Corrected,$x.R1Effect,$x.R2Effect,$x.R3Effect,$x.Effect,$x.PreFade)
}
Write-Output ('WEIGHTED step effects: R1={0:F12}; R2={1:F12}; R3={2:F12}' -f ($WeightedIssueCorrected-$WeightedOriginal),($WeightedMaturityCorrected-$WeightedIssueCorrected),($WeightedCorrected-$WeightedMaturityCorrected))
Write-Output ('WEIGHTED original={0:F12}; corrected={1:F12}; effect={2:F12}' -f $WeightedOriginal,$WeightedCorrected,($WeightedCorrected-$WeightedOriginal))
Write-Output 'ZERO-BORROWING CHECK: ID|published|proper rerun original assets|formula effect|proper rerun corrected assets'
foreach($x in $Results){ Write-Output ('{0}|{1:F12}|{2:F12}|{3:F12}|{4:F12}' -f $x.ID,$x.PublishedZero,$x.RerunZero,($x.RerunZero-$x.PublishedZero),$x.CorrectedZero) }
Write-Output ('ZERO-BORROW weighted published={0:F12}; rerun={1:F12}; formula effect={2:F12}; corrected assets={3:F12}' -f $WeightedPublishedZero,$WeightedRerunZero,($WeightedRerunZero-$WeightedPublishedZero),$WeightedCorrectedZero)
Write-Output 'CORRECTED TERMINAL: ID|P1 OM|Terminal revenue|Terminal owner cash'
foreach($x in $Results){ Write-Output ('{0}|{1:P8}|{2:F6}|{3:F6}' -f $x.ID,$x.CorrectedP1.OM,$x.TerminalRevenue,$x.CorrectedTerminalCash) }
