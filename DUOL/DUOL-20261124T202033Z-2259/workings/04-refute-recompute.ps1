# DUOL stage 04: independent refutation recomputation
# USD millions except per-share values. All arithmetic inputs are [decimal].
# Discount factors are built by repeated multiplication; [math]::Pow is not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------------- Inputs ----------------
[decimal]$TreasuryOld = 0.0492d       # 2026-11-23, used by stage 03
[decimal]$TreasuryCorrected = 0.0491d # 2026-11-24, newest row on valuation date
[decimal]$ERP = 0.0441d               # Damodaran, 2026-11-01 TTM adjusted payout
[decimal]$OldRate = $TreasuryOld + $ERP
[decimal]$Rate = $TreasuryCorrected + $ERP
[decimal]$Shares = 50.8d
[decimal]$DebtShare = 0d

# TTM bridge: FY2025 - 9M2025 + 9M2026.
[decimal]$FY25Revenue = 1037.589d
[decimal]$M925Revenue = 754.721d
[decimal]$M926Revenue = 899.428d
[decimal]$FY25OI = 135.570d
[decimal]$M925OI = 92.116d
[decimal]$M926OI = 102.668d
[decimal]$FY25DA = 14.391d
[decimal]$M925DA = 10.583d
[decimal]$M926DA = 12.718d
[decimal]$FY25SBC = 137.437d
[decimal]$M925SBC = 101.175d
[decimal]$M926SBC = 120.334d
[decimal]$FY25Capex = 18.096d
[decimal]$M925Capex = 7.369d
[decimal]$M926Capex = 18.001d
[decimal]$FY25Software = 9.303d
[decimal]$M925Software = 6.484d
[decimal]$M926Software = 8.718d

[decimal]$TtmRevenue = $FY25Revenue - $M925Revenue + $M926Revenue
[decimal]$TtmOI = $FY25OI - $M925OI + $M926OI
[decimal]$TtmDA = $FY25DA - $M925DA + $M926DA
[decimal]$TtmSBC = $FY25SBC - $M925SBC + $M926SBC
[decimal]$TtmCapex = $FY25Capex - $M925Capex + $M926Capex
[decimal]$TtmSoftware = $FY25Software - $M925Software + $M926Software
[decimal]$TtmCashTaxes = 14.357d - 11.722d + 3.552d
[decimal]$TtmWorkingCapitalInvestment = -75.904d
[decimal]$TtmAcquisitions = 5.006d
[decimal]$TtmOwnerCashFlow = ($TtmOI - $TtmCashTaxes) + $TtmDA - $TtmCapex - $TtmWorkingCapitalInvestment - $TtmSoftware - $TtmAcquisitions

[decimal]$MinimumCash = ($TtmRevenue - $TtmOI - $TtmDA - $TtmSBC) / 4d
[decimal]$ExcessAssets = 1239.607d + 134.294d + 110.120d - $MinimumCash - (82.000d - 76.704d)
[decimal]$StartOWC = 142.056d + 106.188d + 29.582d - 513.567d - 13.740d - 70.536d
[decimal]$StartFixed = 53.020d + 26.216d
[decimal]$StartGoodwill = 40.341d
[decimal]$ReportedDTA = 203.605d
[decimal]$ReportedDTL = 0.242d
[decimal]$IncomeTaxReceivable = 0.618d
[decimal]$StartDTA = $ReportedDTA - $ReportedDTL
[decimal]$StartOtherAssets = 4.422d
[decimal]$StartCoreCapital = $MinimumCash + $StartOWC + $StartFixed + $StartGoodwill + $StartDTA + $StartOtherAssets
[decimal]$StartUnlinkedItems = 73.359d - 84.216d - 2.265d # ROU asset - lease liability - tax payable

[decimal]$ResidualQ4 = 37d / 92d
[decimal]$NextFY = 328d / 365d
[decimal]$TaxStart = 0.240d
[decimal]$TaxEnd = 0.250d
[decimal]$CashTaxFloor = 0.065d

$Streams = @('Subscription','Advertising','DET','IAP','Other')
$Q4 = [ordered]@{ Subscription=281.000d; Advertising=22.000d; DET=10.200d; IAP=6.500d; Other=2.300d }
$FY26 = [ordered]@{ Subscription=1059.928d; Advertising=84.486d; DET=41.480d; IAP=29.828d; Other=5.706d }

function Decimals([string]$Csv) {
    $answer = @()
    foreach ($token in ($Csv -split ',')) {
        $answer += [decimal]::Parse($token.Trim(), [Globalization.CultureInfo]::InvariantCulture)
    }
    return ,$answer
}

function Ramp([decimal]$From, [decimal]$To) {
    $answer = @()
    for ($year = 0; $year -lt 10; $year++) {
        $answer += $From + ($To - $From) * [decimal]$year / 9d
    }
    return ,$answer
}

function AbsD([decimal]$Value) {
    if ($Value -lt 0d) { return -$Value }
    return $Value
}

function Case {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability, [decimal]$Q4Factor,
        [decimal]$Growth, [decimal]$NewCapitalReturn, [bool]$HasTerminalMoat,
        [decimal]$DtaRecovery, [hashtable]$FY27Growth, [hashtable]$GrowthAfterP1,
        [decimal[]]$GM, [decimal[]]$RD, [decimal[]]$SM, [decimal[]]$GA,
        [decimal[]]$DA, [decimal[]]$Capex, [decimal[]]$Software,
        [decimal[]]$Acquisitions, [decimal[]]$OWC
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Q4Factor=$Q4Factor
        g=$Growth; R=$NewCapitalReturn; HasMoat=$HasTerminalMoat; DtaRecovery=$DtaRecovery
        FY27=$FY27Growth; Later=$GrowthAfterP1; GM=$GM; RD=$RD; SM=$SM; GA=$GA
        DA=$DA; Capex=$Capex; Software=$Software; Acquisitions=$Acquisitions; OWC=$OWC
    }
}

$Cases = @()
$Cases += Case -Id E1 -Name 'Education Platform' -Probability 0.25d -Q4Factor 1d -Growth 0.040d -NewCapitalReturn 0.200d -HasTerminalMoat $true -DtaRecovery 1d `
    -FY27Growth ([ordered]@{Subscription=0.18d;Advertising=0.16d;DET=0.04d;IAP=0.25d;Other=0.10d}) `
    -GrowthAfterP1 ([ordered]@{Subscription=(Decimals '0.17,0.16,0.14,0.12,0.10,0.08,0.065,0.05,0.04');Advertising=(Decimals '0.15,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.04');DET=(Decimals '0.06,0.06,0.05,0.05,0.04,0.04,0.04,0.04,0.04');IAP=(Decimals '0.20,0.18,0.15,0.12,0.10,0.08,0.06,0.05,0.04');Other=(Decimals '0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.04')}) `
    -GM (Decimals '0.725,0.730,0.735,0.740,0.745,0.750,0.755,0.758,0.762,0.765') -RD (Decimals '0.310,0.305,0.300,0.295,0.290,0.285,0.280,0.275,0.270,0.265') -SM (Decimals '0.135,0.133,0.131,0.129,0.127,0.125,0.123,0.122,0.121,0.120') -GA (Decimals '0.160,0.157,0.153,0.150,0.146,0.143,0.140,0.137,0.133,0.130') `
    -DA (Ramp 0.015d 0.024d) -Capex (Ramp 0.025d 0.022d) -Software (Ramp 0.010d 0.008d) -Acquisitions (Ramp 0.004d 0.002d) -OWC (Ramp ([decimal]-0.270) ([decimal]-0.240))

$Cases += Case -Id E2 -Name 'Language Leader' -Probability 0.50d -Q4Factor 1d -Growth 0.035d -NewCapitalReturn 0.180d -HasTerminalMoat $true -DtaRecovery 1d `
    -FY27Growth ([ordered]@{Subscription=0.14d;Advertising=0.08d;DET=0.02d;IAP=0.12d;Other=0.05d}) `
    -GrowthAfterP1 ([ordered]@{Subscription=(Decimals '0.13,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.04');Advertising=(Decimals '0.08,0.08,0.07,0.06,0.055,0.05,0.045,0.04,0.035');DET=(Decimals '0.02,0.02,0.025,0.025,0.03,0.03,0.03,0.03,0.03');IAP=(Decimals '0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03');Other=(Decimals '0.05,0.05,0.045,0.04,0.04,0.035,0.035,0.03,0.03')}) `
    -GM (Ramp 0.725d 0.750d) -RD (Ramp 0.310d 0.270d) -SM (Ramp 0.135d 0.120d) -GA (Ramp 0.160d 0.140d) `
    -DA (Ramp 0.015d 0.022d) -Capex (Ramp 0.024d 0.020d) -Software (Ramp 0.010d 0.007d) -Acquisitions (Ramp 0.002d 0d) -OWC (Ramp ([decimal]-0.270) ([decimal]-0.250))

$Cases += Case -Id E3 -Name 'AI Commoditization' -Probability 0.20d -Q4Factor 1d -Growth 0.025d -NewCapitalReturn $Rate -HasTerminalMoat $false -DtaRecovery 0.75d `
    -FY27Growth ([ordered]@{Subscription=0.02d;Advertising=0.03d;DET=0d;IAP=0d;Other=0d}) `
    -GrowthAfterP1 ([ordered]@{Subscription=(Decimals '-0.02,-0.04,-0.03,-0.01,0,0.01,0.015,0.02,0.025');Advertising=(Decimals '-0.05,-0.08,-0.05,-0.02,0,0.01,0.02,0.025,0.025');DET=(Decimals '0,0,0.005,0.01,0.015,0.02,0.02,0.025,0.025');IAP=(Decimals '-0.10,-0.10,-0.05,-0.02,0,0.01,0.02,0.025,0.025');Other=(Decimals '0,-0.02,-0.01,0,0.01,0.01,0.02,0.025,0.025')}) `
    -GM (Ramp 0.715d 0.700d) -RD (Ramp 0.320d 0.290d) -SM (Ramp 0.150d 0.150d) -GA (Ramp 0.170d 0.160d) `
    -DA (Ramp 0.015d 0.020d) -Capex (Ramp 0.020d 0.017d) -Software (Ramp 0.008d 0.005d) -Acquisitions (Ramp 0d 0d) -OWC (Decimals '-0.250,-0.220,-0.200,-0.190,-0.185,-0.180,-0.180,-0.180,-0.180,-0.180')

$Cases += Case -Id E4 -Name 'Trust Break' -Probability 0.05d -Q4Factor 0.90d -Growth 0.020d -NewCapitalReturn $Rate -HasTerminalMoat $false -DtaRecovery 0.25d `
    -FY27Growth ([ordered]@{Subscription=-0.20d;Advertising=-0.20d;DET=-0.10d;IAP=-0.25d;Other=-0.15d}) `
    -GrowthAfterP1 ([ordered]@{Subscription=(Decimals '-0.10,-0.05,0,0.03,0.05,0.05,0.04,0.03,0.025');Advertising=(Decimals '-0.15,-0.08,-0.02,0.02,0.04,0.04,0.03,0.025,0.02');DET=(Decimals '-0.05,0,0.02,0.03,0.03,0.03,0.025,0.02,0.02');IAP=(Decimals '-0.20,-0.10,0,0.03,0.05,0.05,0.04,0.03,0.02');Other=(Decimals '-0.10,-0.05,0,0.02,0.04,0.04,0.03,0.025,0.02')}) `
    -GM (Decimals '0.690,0.680,0.675,0.675,0.680,0.682,0.685,0.687,0.688,0.690') -RD (Decimals '0.360,0.345,0.330,0.315,0.305,0.300,0.295,0.292,0.290,0.290') -SM (Decimals '0.170,0.175,0.175,0.170,0.168,0.165,0.162,0.160,0.160,0.160') -GA (Decimals '0.220,0.180,0.155,0.150,0.148,0.145,0.142,0.138,0.135,0.130') `
    -DA (Ramp 0.015d 0.018d) -Capex (Ramp 0.016d 0.015d) -Software (Ramp 0.005d 0.004d) -Acquisitions (Ramp 0d 0d) -OWC (Decimals '-0.180,-0.140,-0.120,-0.120,-0.130,-0.140,-0.145,-0.150,-0.150,-0.150')

function Discount-Vector([decimal]$UseRate) {
    [decimal]$step = 1d / (1d + $UseRate)
    [decimal]$running = 1d
    $vector = @()
    for ($p = 1; $p -le 10; $p++) {
        $running *= $step
        $vector += $running
    }
    return ,$vector
}

function Revenue-Vector($CaseInput) {
    $result = [ordered]@{}
    foreach ($stream in $Streams) {
        $series = @()
        [decimal]$fy27 = $FY26[$stream] * (1d + $CaseInput.FY27[$stream])
        [decimal]$value = $Q4[$stream] * $ResidualQ4 * $CaseInput.Q4Factor + $fy27 * $NextFY
        $series += $value
        for ($p = 0; $p -lt 9; $p++) {
            $value *= 1d + $CaseInput.Later[$stream][$p]
            $series += $value
        }
        $result[$stream] = $series
    }
    return $result
}

function Revalue {
    param($CaseInput, [decimal]$UseRate, [bool]$HoldRatios=$false, [decimal]$OpeningDTA=$StartDTA, [bool]$RecognizeTaxReceivable=$true)

    $discounts = Discount-Vector $UseRate
    $revenue = Revenue-Vector $CaseInput
    [decimal]$previousOWC = $StartOWC
    [decimal]$dta = $OpeningDTA
    [decimal]$fixed = $StartFixed
    [decimal]$goodwill = $StartGoodwill
    [decimal]$openingTaxReceivable = if ($RecognizeTaxReceivable) { $IncomeTaxReceivable } else { 0d }
    [decimal]$capital = $MinimumCash + $StartOWC + $StartFixed + $StartGoodwill + $OpeningDTA + $StartOtherAssets + $openingTaxReceivable
    [decimal]$pv10 = 0d
    [decimal]$maxCoreBalanceError = 0d
    [decimal]$maxFullRollError = 0d
    $rows = @()
    [decimal]$heldMargin = $CaseInput.GM[2] - $CaseInput.RD[2] - $CaseInput.SM[2] - $CaseInput.GA[2]

    for ($p = 0; $p -lt 10; $p++) {
        [decimal]$sales = 0d
        foreach ($stream in $Streams) { $sales += $revenue[$stream][$p] }
        [decimal]$margin = $CaseInput.GM[$p] - $CaseInput.RD[$p] - $CaseInput.SM[$p] - $CaseInput.GA[$p]
        [decimal]$daRatio = $CaseInput.DA[$p]
        [decimal]$capexRatio = $CaseInput.Capex[$p]
        [decimal]$owcRatio = $CaseInput.OWC[$p]
        if ($HoldRatios -and $p -gt 2) {
            $margin = $heldMargin
            $daRatio = $CaseInput.DA[2]
            $capexRatio = $CaseInput.Capex[2]
            $owcRatio = $CaseInput.OWC[2]
        }

        [decimal]$ebit = $sales * $margin
        [decimal]$bookRate = $TaxStart + ($TaxEnd - $TaxStart) * [decimal]$p / 9d
        [decimal]$bookTax = 0d
        [decimal]$cashTax = 0d
        [decimal]$bookNI = 0d
        [decimal]$openingDTA = $dta
        if ($ebit -gt 0d) {
            $bookTax = $ebit * $bookRate
            [decimal]$desiredShield = $bookTax - $ebit * $CashTaxFloor
            if ($desiredShield -lt 0d) { $desiredShield = 0d }
            [decimal]$usedShield = if ($dta -lt $desiredShield) { $dta } else { $desiredShield }
            $cashTax = $bookTax - $usedShield
            $dta -= $usedShield
            $bookNI = $ebit - $bookTax
        } elseif ($ebit -lt 0d) {
            # Correct book accounting: recognized DTA has an equal tax benefit.
            [decimal]$taxBenefit = -$ebit * $bookRate
            $bookTax = -$taxBenefit
            $bookNI = $ebit + $taxBenefit
            $dta += $taxBenefit
        } else {
            $bookNI = 0d
        }
        [decimal]$cashNI = $ebit - $cashTax
        if ($p -eq 0 -and $RecognizeTaxReceivable) { $cashNI += $IncomeTaxReceivable }
        [decimal]$da = $sales * $daRatio
        [decimal]$capex = $sales * $capexRatio
        [decimal]$software = $sales * $CaseInput.Software[$p]
        [decimal]$acquisitions = $sales * $CaseInput.Acquisitions[$p]
        [decimal]$owc = $sales * $owcRatio
        [decimal]$wcInvestment = $owc - $previousOWC
        [decimal]$baseInvestment = $capex - $da + $software + $acquisitions + $wcInvestment
        [decimal]$ownerCash = $cashNI - $baseInvestment
        [decimal]$pv = $ownerCash * $discounts[$p]
        $pv10 += $pv

        $fixed += $capex + $software - $da
        $goodwill += $acquisitions
        [decimal]$newCapitalFromAssets = $MinimumCash + $owc + $fixed + $goodwill + $dta + $StartOtherAssets
        [decimal]$newCapitalFromRoll = $capital + $bookNI - $ownerCash
        [decimal]$coreError = $newCapitalFromAssets - $newCapitalFromRoll
        if ((AbsD $coreError) -gt $maxCoreBalanceError) { $maxCoreBalanceError = AbsD $coreError }
        # Stage 03 also put ROU assets, lease liabilities and tax payable on its
        # displayed balance sheet using revenue ratios, although none of their
        # changes enters owner cash flow. This quantifies the resulting hidden
        # flow that its residual owners'-capital plug masks.
        [decimal]$currentUnlinkedItems = $sales * (0.062d - 0.071d - 0.002d)
        [decimal]$fullRollError = $currentUnlinkedItems - $StartUnlinkedItems
        if ((AbsD $fullRollError) -gt $maxFullRollError) { $maxFullRollError = AbsD $fullRollError }
        $capital = $newCapitalFromRoll

        $rows += [pscustomobject]@{Period=$p+1;Revenue=$sales;EBIT=$ebit;BookTax=$bookTax;BookNI=$bookNI;CashNI=$cashNI;DTA=$dta;DTAChange=$dta-$openingDTA;DA=$da;Capex=$capex;WC=$wcInvestment;Other=$software+$acquisitions;OCF=$ownerCash;PV=$pv;Capital=$capital;BalanceError=$coreError}
        $previousOWC = $owc
    }

    $last = $rows[-1]
    [decimal]$p11Revenue = $last.Revenue * (1d + $CaseInput.g)
    [decimal]$p11Nopat = $p11Revenue * ($last.EBIT / $last.Revenue) * (1d - $TaxEnd)
    [decimal]$terminalR = if ($CaseInput.HasMoat) { $CaseInput.R } else { $UseRate }
    [decimal]$p11Investment = ($CaseInput.g / $terminalR) * $p11Nopat
    [decimal]$p11OCF = $p11Nopat - $p11Investment + $DebtShare * $p11Investment
    [decimal]$tv = $p11OCF / ($UseRate - $CaseInput.g)
    [decimal]$pvTV = $tv * $discounts[9]
    [decimal]$pvDTA = $dta * $CaseInput.DtaRecovery * $discounts[9]
    [decimal]$unfloored = $pv10 + $pvTV + $pvDTA + $ExcessAssets
    [decimal]$equity = if ($unfloored -lt 0d) { 0d } else { $unfloored }

    [pscustomobject]@{Id=$CaseInput.Id;Rows=$rows;PV10=$pv10;P11NOPAT=$p11Nopat;P11Investment=$p11Investment;P11OCF=$p11OCF;TV=$tv;PVTV=$pvTV;PVDTA=$pvDTA;Unfloored=$unfloored;PerShare=$equity/$Shares;CoreBalanceError=$maxCoreBalanceError;FullRollError=$maxFullRollError}
}

function Money([decimal]$Number) { $Number.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture) }
function One([decimal]$Number) { $Number.ToString('0.000', [Globalization.CultureInfo]::InvariantCulture) }

# ---------------- Checks and output ----------------
[decimal]$known = 100d / 1.10d / 1.10d
if ((AbsD ($known - 82.64462809917355371900826446d)) -gt 0.00000000000000000000000001d) { throw 'Known discount calculation failed.' }
Write-Output ("KNOWN|PV_of_100_in_2_years_at_10pct={0}" -f $known)
Write-Output ("BASELINE|Revenue={0}|OI={1}|DA={2}|SBC={3}|Capex={4}|Software={5}|CashTax={6}|WCInvestment={7}|Acquisitions={8}|OwnerCF={9}|MinCash={10}|Excess={11}|StartOWC={12}" -f (One $TtmRevenue),(One $TtmOI),(One $TtmDA),(One $TtmSBC),(One $TtmCapex),(One $TtmSoftware),(One $TtmCashTaxes),(One $TtmWorkingCapitalInvestment),(One $TtmAcquisitions),(One $TtmOwnerCashFlow),(One $MinimumCash),(One $ExcessAssets),(One $StartOWC))
Write-Output ("RATES|old={0}|corrected={1}|probability_sum={2}" -f $OldRate,$Rate,(($Cases | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum))

[decimal]$oldWeighted = 0d
[decimal]$rateOnlyWeighted = 0d
[decimal]$newWeighted = 0d
foreach ($caseInput in $Cases) {
    $old = Revalue -CaseInput $caseInput -UseRate $OldRate -OpeningDTA $ReportedDTA -RecognizeTaxReceivable $false
    $rateOnly = Revalue -CaseInput $caseInput -UseRate $Rate -OpeningDTA $ReportedDTA -RecognizeTaxReceivable $false
    $new = Revalue $caseInput $Rate
    $minus = Revalue $caseInput ($Rate - 0.0100d)
    $plus = Revalue $caseInput ($Rate + 0.0100d)
    $held = Revalue $caseInput $Rate $true
    $first = $new.Rows[0]
    $tenth = $new.Rows[9]
    $oldWeighted += $caseInput.Probability * $old.PerShare
    $rateOnlyWeighted += $caseInput.Probability * $rateOnly.PerShare
    $newWeighted += $caseInput.Probability * $new.PerShare
    Write-Output ("VALUE|{0}|old={1}|corrected={2}|minus100={3}|plus100={4}|no_borrow={5}|held={6}|PV10={7}|P11_NOPAT={8}|P11_invest={9}|P11_OCF={10}|TV={11}|PVTV={12}|PVDTA={13}|unfloored={14}|core_balance_error={15}|stage03_full_roll_error={16}" -f $caseInput.Id,(Money $old.PerShare),(Money $new.PerShare),(Money $minus.PerShare),(Money $plus.PerShare),(Money $new.PerShare),(Money $held.PerShare),(One $new.PV10),(One $new.P11NOPAT),(One $new.P11Investment),(One $new.P11OCF),(One $new.TV),(One $new.PVTV),(One $new.PVDTA),(One $new.Unfloored),(One $new.CoreBalanceError),(One $new.FullRollError))
    Write-Output ("ENDPOINTS|{0}|P1_revenue={1}|P1_EBIT={2}|P1_OCF={3}|P10_revenue={4}|P10_EBIT={5}|P10_OCF={6}" -f $caseInput.Id,(One $first.Revenue),(One $first.EBIT),(One $first.OCF),(One $tenth.Revenue),(One $tenth.EBIT),(One $tenth.OCF))
    Write-Output ("CHANGE|{0}|model={1}|rate_only={2}|rate_and_DTL={3}" -f $caseInput.Id,(Money $old.PerShare),(Money $rateOnly.PerShare),(Money $new.PerShare))
    if ($caseInput.Id -eq 'E4') {
        foreach ($row in ($new.Rows | Select-Object -First 2)) {
            Write-Output ("E4_LOSS_TAX|P{0}|EBIT={1}|BookTax={2}|BookNI={3}|DTAChange={4}" -f $row.Period,(One $row.EBIT),(One $row.BookTax),(One $row.BookNI),(One $row.DTAChange))
        }
    }
}
Write-Output ("WEIGHTED|old={0}|rate_only={1}|corrected={2}|rate_effect={3}|DTL_effect={4}|total_change={5}" -f (Money $oldWeighted),(Money $rateOnlyWeighted),(Money $newWeighted),(Money ($rateOnlyWeighted-$oldWeighted)),(Money ($newWeighted-$rateOnlyWeighted)),(Money ($newWeighted-$oldWeighted)))
