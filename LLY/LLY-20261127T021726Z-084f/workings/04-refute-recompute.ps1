Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Eli Lilly refute-stage independent recomputation. USD millions except per-share data.
# All inputs are at the top; all arithmetic is decimal; discount factors use repeated multiplication.
[decimal]$knownLeft = 2
[decimal]$knownRight = 3
[decimal]$knownResult = $knownLeft + $knownRight
if ($knownResult -ne [decimal]5) { throw 'Decimal smoke test failed.' }

[decimal]$treasury10 = 0.0485
[decimal]$equityRiskPremium = 0.0441
[decimal]$baseRate = $treasury10 + $equityRiskPremium
[decimal]$shares = 894
[decimal]$taxRate = 0.21
[decimal]$openingDebt = 49503
[decimal]$openingBookEquity = 40271
[decimal]$cash = 4885
[decimal]$shortInvestments = 74
[decimal]$liquidNoncurrentInvestments = 1199
[decimal]$ttmRevenue = 86462
[decimal]$ttmCoreOperatingIncome = 44315
[decimal]$ttmDa = 2174
[decimal]$minimumCash = ($ttmRevenue - $ttmCoreOperatingIncome - $ttmDa) / [decimal]12
[decimal]$grossExcess = $cash + $shortInvestments + $liquidNoncurrentInvestments - $minimumCash
[decimal]$excessAssetsAdded = 0
[decimal]$openingInvestedCapital = $openingDebt + $openingBookEquity - $grossExcess
[decimal]$debtShare = $openingDebt / $openingInvestedCapital

# As modeled, all $91m of other current assets was treated as operating even though Note 8
# identifies $74m of short-term investments inside that line. Correct operating OCA is $17m.
[decimal]$modeledOpeningNwc = 22089 + 3142 + 18194 + 16862 + 91 - 5793 - 2292 - 24170 - 12224
[decimal]$correctedOpeningNwc = 22089 + 3142 + 18194 + 16862 + 17 - 5793 - 2292 - 24170 - 12224

[decimal]$guidance2026 = 91500
[decimal]$nineMonthTotal = 67170
[decimal]$remainingQ4Days = 35
[decimal]$q4Days = 92
[decimal]$days2027InPeriodOne = 330
[decimal]$daysInYear = 365

# Independent trailing baseline: FY2025 + nine months 2026 - nine months 2025.
$baselineFy2025 = [ordered]@{ Revenue=[decimal]65179; OperatingIncome=[decimal]26302; NetIncome=[decimal]20640; Da=[decimal]1997; Capex=[decimal]7841; WorkingCapital=[decimal]8093; Sbc=[decimal]626; OtherReinvestment=[decimal]3669 }
$baselineNineMonth2026 = [ordered]@{ Revenue=[decimal]67170; OperatingIncome=[decimal]26501; NetIncome=[decimal]20942; Da=[decimal]1588; Capex=[decimal]8437; WorkingCapital=[decimal]1899; Sbc=[decimal]562; OtherReinvestment=[decimal]18240 }
$baselineNineMonth2025 = [ordered]@{ Revenue=[decimal]45887; OperatingIncome=[decimal]17927; NetIncome=[decimal]14002; Da=[decimal]1411; Capex=[decimal]5294; WorkingCapital=[decimal]4419; Sbc=[decimal]490; OtherReinvestment=[decimal]3133 }
$trailingBaseline = [ordered]@{}
foreach ($line in $baselineFy2025.Keys) { $trailingBaseline[$line] = $baselineFy2025[$line] + $baselineNineMonth2026[$line] - $baselineNineMonth2025[$line] }

function Decimals([string]$Text) {
    $result = @()
    foreach ($part in ($Text -split ',')) { $result += [decimal]$part.Trim() }
    return ,$result
}

function GrowthSet([string]$Cardio, [string]$Oncology, [string]$Immunology, [string]$Neuroscience, [string]$Other) {
    return [ordered]@{
        Cardiometabolic = Decimals $Cardio
        Oncology = Decimals $Oncology
        Immunology = Decimals $Immunology
        Neuroscience = Decimals $Neuroscience
        Other = Decimals $Other
    }
}

$growthOtherBase = '0.00,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01'
$growthOncologyBase = '0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.030,0.030,0.030'
$growthImmunologyBase = '0.10,0.09,0.08,0.07,0.06,0.05,0.040,0.035,0.030,0.030'
$growthNeuroscienceBase = '0.15,0.12,0.10,0.08,0.06,0.05,0.040,0.035,0.030,0.030'

$outcomes = @(
    [pscustomobject]@{
        Id='W1'; Name='Platform compounds'; Probability=[decimal]0.55; Interest=[decimal]0.050; G=[decimal]0.030; R=[decimal]0.180
        Growth=GrowthSet '0.18,0.16,0.14,0.12,0.10,0.08,0.065,0.050,0.040,0.035' '0.10,0.10,0.09,0.08,0.07,0.06,0.050,0.045,0.040,0.035' '0.14,0.12,0.10,0.09,0.08,0.07,0.060,0.050,0.045,0.040' '0.20,0.18,0.15,0.12,0.10,0.08,0.060,0.050,0.045,0.040' '0.00,0.02,0.02,0.02,0.02,0.02,0.020,0.020,0.020,0.020'
        Margin=Decimals '0.515,0.520,0.525,0.530,0.530,0.525,0.520,0.510,0.500,0.490'
        Da=Decimals '0.030,0.035,0.040,0.045,0.050,0.050,0.048,0.045,0.042,0.040'
        Capex=Decimals '0.130,0.120,0.100,0.085,0.070,0.060,0.052,0.048,0.045,0.045'
        Nwc=Decimals '0.170,0.160,0.150,0.140,0.130,0.125,0.120,0.120,0.120,0.120'
        Other=Decimals '0.060,0.060,0.055,0.050,0.045,0.040,0.035,0.030,0.030,0.030'
    },
    [pscustomobject]@{
        Id='W2'; Name='Regulated volume'; Probability=[decimal]0.20; Interest=[decimal]0.055; G=[decimal]0.025; R=$baseRate
        Growth=GrowthSet '0.12,0.10,0.08,0.06,0.05,0.04,0.030,0.025,0.025,0.025' $growthOncologyBase $growthImmunologyBase $growthNeuroscienceBase $growthOtherBase
        Margin=Decimals '0.490,0.470,0.450,0.430,0.410,0.390,0.370,0.360,0.350,0.340'
        Da=Decimals '0.030,0.035,0.040,0.045,0.047,0.045,0.043,0.042,0.040,0.040'
        Capex=Decimals '0.120,0.100,0.080,0.065,0.055,0.050,0.045,0.042,0.040,0.040'
        Nwc=Decimals '0.170,0.165,0.160,0.155,0.150,0.145,0.140,0.140,0.140,0.140'
        Other=Decimals '0.055,0.050,0.045,0.040,0.035,0.030,0.030,0.030,0.030,0.030'
    },
    [pscustomobject]@{
        Id='W3'; Name='Competitive turnover'; Probability=[decimal]0.10; Interest=[decimal]0.060; G=[decimal]0.025; R=$baseRate
        Growth=GrowthSet '0.10,0.04,-0.05,-0.08,-0.05,-0.02,0.000,0.010,0.020,0.025' $growthOncologyBase $growthImmunologyBase $growthNeuroscienceBase $growthOtherBase
        Margin=Decimals '0.490,0.450,0.390,0.330,0.300,0.310,0.320,0.330,0.340,0.350'
        Da=Decimals '0.030,0.035,0.040,0.045,0.048,0.048,0.045,0.042,0.040,0.040'
        Capex=Decimals '0.110,0.090,0.070,0.050,0.040,0.040,0.040,0.040,0.040,0.040'
        Nwc=Decimals '0.170,0.170,0.160,0.150,0.140,0.140,0.140,0.140,0.140,0.140'
        Other=Decimals '0.060,0.070,0.080,0.080,0.070,0.060,0.050,0.040,0.035,0.030'
    },
    [pscustomobject]@{
        Id='W4'; Name='Patent breach'; Probability=[decimal]0.05; Interest=[decimal]0.060; G=[decimal]0.025; R=$baseRate
        Growth=GrowthSet '0.12,0.08,-0.20,-0.15,-0.08,0.00,0.020,0.025,0.025,0.025' $growthOncologyBase $growthImmunologyBase $growthNeuroscienceBase $growthOtherBase
        Margin=Decimals '0.490,0.470,0.370,0.310,0.280,0.290,0.300,0.310,0.320,0.330'
        Da=Decimals '0.030,0.035,0.040,0.045,0.048,0.045,0.042,0.040,0.040,0.040'
        Capex=Decimals '0.100,0.080,0.060,0.045,0.040,0.040,0.040,0.040,0.040,0.040'
        Nwc=Decimals '0.170,0.170,0.150,0.140,0.130,0.130,0.130,0.130,0.130,0.130'
        Other=Decimals '0.060,0.070,0.080,0.080,0.070,0.060,0.050,0.040,0.035,0.030'
    },
    [pscustomobject]@{
        Id='W5'; Name='Capacity misfire'; Probability=[decimal]0.05; Interest=[decimal]0.065; G=[decimal]0.025; R=$baseRate
        Growth=GrowthSet '0.08,0.00,-0.05,-0.02,0.02,0.03,0.030,0.030,0.025,0.025' $growthOncologyBase $growthImmunologyBase $growthNeuroscienceBase $growthOtherBase
        Margin=Decimals '0.450,0.390,0.330,0.300,0.310,0.320,0.330,0.340,0.350,0.360'
        Da=Decimals '0.030,0.040,0.050,0.060,0.060,0.055,0.050,0.045,0.042,0.040'
        Capex=Decimals '0.150,0.140,0.120,0.100,0.080,0.060,0.050,0.045,0.040,0.040'
        Nwc=Decimals '0.190,0.210,0.220,0.200,0.180,0.160,0.150,0.150,0.150,0.150'
        Other=Decimals '0.050,0.060,0.060,0.050,0.040,0.035,0.030,0.030,0.030,0.030'
    },
    [pscustomobject]@{
        Id='W6'; Name='Safety restriction'; Probability=[decimal]0.04; Interest=[decimal]0.070; G=[decimal]0.020; R=$baseRate
        Growth=GrowthSet '0.00,-0.25,-0.20,-0.10,-0.02,0.00,0.010,0.020,0.020,0.025' $growthOncologyBase '0.10,0.10,0.10,0.09,0.08,0.07,0.060,0.050,0.040,0.030' '0.15,0.14,0.12,0.10,0.08,0.06,0.050,0.040,0.030,0.030' $growthOtherBase
        Margin=Decimals '0.400,0.220,0.150,0.180,0.220,0.260,0.290,0.310,0.320,0.330'
        Da=Decimals '0.030,0.040,0.050,0.060,0.060,0.055,0.050,0.045,0.042,0.040'
        Capex=Decimals '0.080,0.050,0.030,0.030,0.030,0.035,0.040,0.040,0.040,0.040'
        Nwc=Decimals '0.160,0.140,0.120,0.120,0.120,0.120,0.120,0.120,0.120,0.120'
        Other=Decimals '0.050,0.060,0.060,0.050,0.040,0.035,0.030,0.030,0.030,0.030'
    }
)

function PeriodOneSegments($Outcome, [bool]$CorrectRounding) {
    $nineMonths = [ordered]@{
        Cardiometabolic=[decimal]53877; Oncology=[decimal]7437; Immunology=[decimal]4055
        Neuroscience=[decimal]1254; Other=if ($CorrectRounding) { [decimal]547 } else { [decimal]546 }
    }
    $segments = [ordered]@{}
    foreach ($name in $nineMonths.Keys) {
        [decimal]$calendar2026 = $guidance2026 * ($nineMonths[$name] / $nineMonthTotal)
        [decimal]$q4 = $calendar2026 - $nineMonths[$name]
        [decimal]$calendar2027 = $calendar2026 * ([decimal]1 + $Outcome.Growth[$name][0])
        $segments[$name] = $q4 * ($remainingQ4Days / $q4Days) + $calendar2027 * ($days2027InPeriodOne / $daysInYear)
    }
    return $segments
}

function ValueOutcome {
    param(
        $Outcome,
        [decimal]$Rate,
        [decimal]$OpeningNwc,
        [bool]$CorrectRounding,
        [bool]$AllowBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false,
        [bool]$ShiftW1ReturnWithRate = $false
    )
    [decimal]$terminalReturn = if ($Outcome.Id -eq 'W1') {
        if ($ShiftW1ReturnWithRate) { $Outcome.R + ($Rate - $baseRate) } else { $Outcome.R }
    } else { $Rate }
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $OpeningNwc
    [decimal]$longTermNetAssets = $openingInvestedCapital - $minimumCash - $OpeningNwc
    $segments = PeriodOneSegments $Outcome $CorrectRounding
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            foreach ($name in @($segments.Keys)) {
                $segments[$name] = $segments[$name] * ([decimal]1 + $Outcome.Growth[$name][$i])
            }
        }
        [decimal]$revenue = 0
        foreach ($amount in $segments.Values) { $revenue += $amount }
        [int]$ratioIndex = if ($HoldPreFadeRatios -and $i -gt 4) { 4 } else { $i }
        [decimal]$operatingIncome = $revenue * $Outcome.Margin[$ratioIndex]
        [decimal]$interest = $debt * $Outcome.Interest
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $Outcome.Da[$ratioIndex]
        [decimal]$capex = $revenue * $Outcome.Capex[$ratioIndex]
        [decimal]$endingNwc = $revenue * $Outcome.Nwc[$ratioIndex]
        [decimal]$wcInvestment = $endingNwc - $nwc
        [decimal]$otherInvestment = $revenue * $Outcome.Other[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$netBorrowing = if ($AllowBorrowing) { $debtShare * $netInvestment } else { 0 }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $longTermNetAssets += $capex - $da + $otherInvestment
        [decimal]$investedCapital = $minimumCash + $endingNwc + $longTermNetAssets
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$ownerCapital = $investedCapital - $endingDebt
        [decimal]$balanceCheck = $investedCapital - $endingDebt - $ownerCapital
        $discountFactor *= ([decimal]1 + $Rate)
        [decimal]$pv = $ownerCashFlow / $discountFactor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; Margin=$Outcome.Margin[$ratioIndex]; OperatingIncome=$operatingIncome; Interest=$interest
            NetIncome=$netIncome; Da=$da; Capex=$capex; WcInvestment=$wcInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; EndingDebt=$endingDebt; InvestedCapital=$investedCapital
            BalanceCheck=$balanceCheck; DiscountFactor=$discountFactor; PresentValue=$pv
        }
        $debt = $endingDebt
        $nwc = $endingNwc
    }
    $last = $rows[-1]
    [decimal]$revenue11 = $last.Revenue * ([decimal]1 + $Outcome.G)
    [decimal]$operatingIncome11 = $revenue11 * $last.Margin
    [decimal]$nopat11 = $operatingIncome11 * ([decimal]1 - $taxRate)
    [decimal]$interest11 = $last.EndingDebt * $Outcome.Interest
    [decimal]$pretax11 = $operatingIncome11 - $interest11
    [decimal]$netIncome11 = $pretax11 - ($(if ($pretax11 -gt 0) { $pretax11 * $taxRate } else { 0 }))
    [decimal]$netInvestment11 = ($Outcome.G / $terminalReturn) * $nopat11
    [decimal]$netBorrowing11 = if ($AllowBorrowing) { $debtShare * $netInvestment11 } else { 0 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $Outcome.G)
    [decimal]$pvTerminal = $terminalValue / $discountFactor
    [decimal]$unfloored = $pvExplicit + $pvTerminal + $excessAssetsAdded
    [decimal]$floored = if ($unfloored -gt 0) { $unfloored } else { 0 }
    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Probability=$Outcome.Probability; Rate=$Rate; TerminalReturn=$terminalReturn
        Rows=$rows; Revenue11=$revenue11; Nopat11=$nopat11; NetIncome11=$netIncome11
        NetInvestment11=$netInvestment11; OwnerCashFlow11=$ownerCashFlow11; TerminalValue=$terminalValue
        PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; Unfloored=$unfloored; PerShare=$floored/$shares
    }
}

$published = @{ W1=[decimal]959.15; W2=[decimal]476.88; W3=[decimal]305.51; W4=[decimal]264.55; W5=[decimal]320.07; W6=[decimal]174.33; W7=[decimal]0 }
$reproduced = @{}
$afterNwcCorrection = @{}
$corrected = @{}
$sensitivity = @{}
[decimal]$probabilitySum = 0
[decimal]$weightedPublished = 0
[decimal]$weightedReproduced = 0
[decimal]$weightedAfterNwc = 0
[decimal]$weightedCorrected = 0
foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $reproduced[$o.Id] = ValueOutcome $o $baseRate $modeledOpeningNwc $false
    $afterNwcCorrection[$o.Id] = ValueOutcome $o $baseRate $correctedOpeningNwc $false
    $corrected[$o.Id] = ValueOutcome $o $baseRate $correctedOpeningNwc $true
    $sensitivity[$o.Id] = [pscustomobject]@{
        Minus100 = ValueOutcome $o ($baseRate-[decimal]0.01) $correctedOpeningNwc $true
        Plus100 = ValueOutcome $o ($baseRate+[decimal]0.01) $correctedOpeningNwc $true
        NoBorrowing = ValueOutcome $o $baseRate $correctedOpeningNwc $true $false
        PreFade = ValueOutcome $o $baseRate $correctedOpeningNwc $true $true $true
    }
    $weightedPublished += $published[$o.Id] * $o.Probability
    $weightedReproduced += $reproduced[$o.Id].PerShare * $o.Probability
    $weightedAfterNwc += $afterNwcCorrection[$o.Id].PerShare * $o.Probability
    $weightedCorrected += $corrected[$o.Id].PerShare * $o.Probability
}
$probabilitySum += [decimal]0.01

# Corrected W7 recovery: move $74m from 10%-recovery other current assets to 50%-recovery investments.
[decimal]$modeledGrossRecovery = 4885 + 25231*[decimal]0.70 + 18194*[decimal]0.35 + 16953*[decimal]0.10 + 4013*[decimal]0.50 + 27958*[decimal]0.10 + 32188*[decimal]0.45 + 7695*[decimal]0.20
[decimal]$correctedGrossRecovery = 4885 + 25231*[decimal]0.70 + 18194*[decimal]0.35 + 16879*[decimal]0.10 + 4087*[decimal]0.50 + 27958*[decimal]0.10 + 32188*[decimal]0.45 + 7695*[decimal]0.20
[decimal]$assetBook = 148072
[decimal]$operatingClaims = 58298
[decimal]$restructuringCosts = $assetBook*[decimal]0.05
[decimal]$w7ModeledUnfloored = $modeledGrossRecovery-$operatingClaims-$restructuringCosts-$openingDebt
[decimal]$w7CorrectedUnfloored = $correctedGrossRecovery-$operatingClaims-$restructuringCosts-$openingDebt

Write-Output "DECIMAL CHECK: 2 + 3 = $knownResult"
Write-Output ("TRAILING BASELINE|revenue={0}|operating income={1}|net income={2}|D&A={3}|capex={4}|working capital={5}|SBC={6}|other reinvestment={7}" -f $trailingBaseline.Revenue,$trailingBaseline.OperatingIncome,$trailingBaseline.NetIncome,$trailingBaseline.Da,$trailingBaseline.Capex,$trailingBaseline.WorkingCapital,$trailingBaseline.Sbc,$trailingBaseline.OtherReinvestment)
Write-Output ("r={0}; probability sum={1}; modeled NWC={2}; corrected NWC={3}; L={4}" -f $baseRate,$probabilitySum,$modeledOpeningNwc,$correctedOpeningNwc,$debtShare)
Write-Output 'RECOMPUTATION'
foreach ($o in $outcomes) {
    $rep=$reproduced[$o.Id]; $nwc=$afterNwcCorrection[$o.Id]; $cor=$corrected[$o.Id]
    [decimal]$formulaCheck = $cor.NetInvestment11 - (($o.G/$cor.TerminalReturn)*$cor.Nopat11)
    [decimal]$maxBalanceCheck=0
    foreach ($row in $cor.Rows) {
        [decimal]$absoluteCheck = if ($row.BalanceCheck -lt 0) { -$row.BalanceCheck } else { $row.BalanceCheck }
        if ($absoluteCheck -gt $maxBalanceCheck) { $maxBalanceCheck=$absoluteCheck }
    }
    Write-Output ("{0}|published={1:N4}|reproduced={2:N8}|after NWC={3:N8}|corrected={4:N8}|NWC effect={5:N8}|rounding effect={6:N8}|total change={7:N8}|P1 revenue={8:N4}|P1 OCF={9:N4}|P11 net investment={10:N4}|terminal formula check={11}|max BS check={12}|PV explicit={13:N4}|PV TV={14:N4}|unfloored={15:N4}" -f $o.Id,$published[$o.Id],$rep.PerShare,$nwc.PerShare,$cor.PerShare,($nwc.PerShare-$rep.PerShare),($cor.PerShare-$nwc.PerShare),($cor.PerShare-$rep.PerShare),$cor.Rows[0].Revenue,$cor.Rows[0].OwnerCashFlow,$cor.NetInvestment11,$formulaCheck,$maxBalanceCheck,$cor.PvExplicit,$cor.PvTerminal,$cor.Unfloored)
}
Write-Output ("W7|modeled gross={0:N4}|corrected gross={1:N4}|modeled unfloored={2:N4}|corrected unfloored={3:N4}|floored/share=0" -f $modeledGrossRecovery,$correctedGrossRecovery,$w7ModeledUnfloored,$w7CorrectedUnfloored)
Write-Output ("weighted published from rounded outcome values={0:N8}; weighted reproduced={1:N8}; weighted after NWC={2:N8}; weighted corrected={3:N8}; NWC effect={4:N8}; rounding effect={5:N8}; total exact effect={6:N8}" -f $weightedPublished,$weightedReproduced,$weightedAfterNwc,$weightedCorrected,($weightedAfterNwc-$weightedReproduced),($weightedCorrected-$weightedAfterNwc),($weightedCorrected-$weightedReproduced))
Write-Output 'CORRECTED SENSITIVITIES'
foreach ($o in $outcomes) {
    $s=$sensitivity[$o.Id]
    if ($o.Id -eq 'W1') {
        $oldMinus = ValueOutcome $o ($baseRate-[decimal]0.01) $correctedOpeningNwc $true $true $false $true
        $oldPlus = ValueOutcome $o ($baseRate+[decimal]0.01) $correctedOpeningNwc $true $true $false $true
        Write-Output ("{0}|r-100={1:N8}|r+100={2:N8}|no borrowing={3:N8}|P5 ratios={4:N8}|minus R={5}|plus R={6}|old shifted-R minus={7:N8}|old shifted-R plus={8:N8}" -f $o.Id,$s.Minus100.PerShare,$s.Plus100.PerShare,$s.NoBorrowing.PerShare,$s.PreFade.PerShare,$s.Minus100.TerminalReturn,$s.Plus100.TerminalReturn,$oldMinus.PerShare,$oldPlus.PerShare)
    } else {
        Write-Output ("{0}|r-100={1:N8}|r+100={2:N8}|no borrowing={3:N8}|P5 ratios={4:N8}|minus R={5}|plus R={6}" -f $o.Id,$s.Minus100.PerShare,$s.Plus100.PerShare,$s.NoBorrowing.PerShare,$s.PreFade.PerShare,$s.Minus100.TerminalReturn,$s.Plus100.TerminalReturn)
    }
}
Write-Output 'PERIOD ONE AND TERMINAL CHECKS'
foreach ($o in $outcomes) {
    $c=$corrected[$o.Id]
    [decimal]$p10Growth = $c.Rows[9].Revenue/$c.Rows[8].Revenue-[decimal]1
    [decimal]$incrementalMargin = ($c.Rows[9].OperatingIncome-$c.Rows[0].OperatingIncome)/($c.Rows[9].Revenue-$c.Rows[0].Revenue)
    Write-Output ("{0}|P1 revenue={1:N4}|P1 margin={2}|P1 debt={3:N4}|P10 debt={4:N4}|P10 growth={5:P4}|P1-P10 incremental op margin={6:P4}|P11 NOPAT={7:N4}|P11 NI={8:N4}|P11 OCF={9:N4}|TV={10:N4}" -f $o.Id,$c.Rows[0].Revenue,$o.Margin[0],$c.Rows[0].EndingDebt,$c.Rows[9].EndingDebt,$p10Growth,$incrementalMargin,$c.Nopat11,$c.NetIncome11,$c.OwnerCashFlow11,$c.TerminalValue)
}
