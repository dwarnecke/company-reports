$ErrorActionPreference = 'Stop'

# Independent Review-stage rebuild from the published Model drivers.
# All monetary values are USD millions except per-share data.
$rate = [decimal]0.0498 + [decimal]0.0420
$shares = [decimal]21.630635
$excessAssets = [decimal]98.444
$annualInterest = [decimal]316.5103
$afterTaxInterest = $annualInterest * ([decimal]1 - [decimal]0.25)
$startingScores = [decimal]1675.300
$startingSoftware = [decimal]854.700
$periodEnds = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

# Sanity check before the valuation rebuild.
$sanity = [decimal]100
1..2 | ForEach-Object { $sanity = $sanity * ([decimal]1 + [decimal]0.10) }
"CHECK|100CompoundedTwoYearsAt10Percent={0:F6}" -f $sanity

$paths = @(
    @{
        Id='O1'; Name='Dual-engine renewal'; Probability=[decimal]0.29; Growth=[decimal]0.035; PreRefuteRONIC=[decimal]0.20
        ScoresGrowth=@([decimal]0.075,[decimal]0.070,[decimal]0.065,[decimal]0.060,[decimal]0.055,[decimal]0.050,[decimal]0.045,[decimal]0.040,[decimal]0.030,[decimal]0.030)
        SoftwareGrowth=@([decimal]0.100,[decimal]0.100,[decimal]0.090,[decimal]0.080,[decimal]0.070,[decimal]0.060,[decimal]0.050,[decimal]0.040,[decimal]0.030,[decimal]0.030)
        ScoresMargin=@([decimal]0.900,[decimal]0.900,[decimal]0.895,[decimal]0.890,[decimal]0.885,[decimal]0.880,[decimal]0.875,[decimal]0.870,[decimal]0.860,[decimal]0.860)
        SoftwareMargin=@([decimal]0.290,[decimal]0.300,[decimal]0.310,[decimal]0.320,[decimal]0.330,[decimal]0.340,[decimal]0.350,[decimal]0.355,[decimal]0.360,[decimal]0.360)
        Corporate=@([decimal]0.065,[decimal]0.062,[decimal]0.059,[decimal]0.056,[decimal]0.053,[decimal]0.050,[decimal]0.047,[decimal]0.045,[decimal]0.040,[decimal]0.040)
        SBC=@([decimal]0.075,[decimal]0.072,[decimal]0.069,[decimal]0.066,[decimal]0.063,[decimal]0.060,[decimal]0.058,[decimal]0.055,[decimal]0.050,[decimal]0.050)
        DA=@([decimal]0.0065,[decimal]0.0066,[decimal]0.0067,[decimal]0.0068,[decimal]0.0069,[decimal]0.0070,[decimal]0.0070,[decimal]0.0070,[decimal]0.0070,[decimal]0.0070)
        Capex=@([decimal]0.0160,[decimal]0.0160,[decimal]0.0158,[decimal]0.0157,[decimal]0.0156,[decimal]0.0155,[decimal]0.0154,[decimal]0.0153,[decimal]0.0150,[decimal]0.0150)
        WC=@([decimal]0.0090,[decimal]0.0085,[decimal]0.0080,[decimal]0.0075,[decimal]0.0070,[decimal]0.0068,[decimal]0.0066,[decimal]0.0064,[decimal]0.0060,[decimal]0.0060)
    },
    @{
        Id='O2'; Name='Score-funded plateau'; Probability=[decimal]0.24; Growth=[decimal]0.030; PreRefuteRONIC=[decimal]0.15
        ScoresGrowth=@([decimal]0.060,[decimal]0.055,[decimal]0.050,[decimal]0.045,[decimal]0.040,[decimal]0.035,[decimal]0.035,[decimal]0.030,[decimal]0.030,[decimal]0.030)
        SoftwareGrowth=@([decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.015,[decimal]0.015,[decimal]0.020,[decimal]0.020,[decimal]0.020,[decimal]0.020,[decimal]0.020)
        ScoresMargin=@([decimal]0.895,[decimal]0.890,[decimal]0.885,[decimal]0.880,[decimal]0.875,[decimal]0.870,[decimal]0.865,[decimal]0.860,[decimal]0.850,[decimal]0.850)
        SoftwareMargin=@([decimal]0.280,[decimal]0.285,[decimal]0.290,[decimal]0.290,[decimal]0.290,[decimal]0.290,[decimal]0.290,[decimal]0.290,[decimal]0.290,[decimal]0.290)
        Corporate=@([decimal]0.065,[decimal]0.063,[decimal]0.061,[decimal]0.059,[decimal]0.057,[decimal]0.055,[decimal]0.053,[decimal]0.050,[decimal]0.045,[decimal]0.045)
        SBC=@([decimal]0.075,[decimal]0.073,[decimal]0.071,[decimal]0.069,[decimal]0.067,[decimal]0.065,[decimal]0.063,[decimal]0.060,[decimal]0.055,[decimal]0.055)
        DA=@([decimal]0.0065,[decimal]0.0066,[decimal]0.0067,[decimal]0.0068,[decimal]0.0069,[decimal]0.0070,[decimal]0.0070,[decimal]0.0070,[decimal]0.0070,[decimal]0.0070)
        Capex=@([decimal]0.0160,[decimal]0.0160,[decimal]0.0158,[decimal]0.0157,[decimal]0.0156,[decimal]0.0155,[decimal]0.0154,[decimal]0.0153,[decimal]0.0150,[decimal]0.0150)
        WC=@([decimal]0.0090,[decimal]0.0085,[decimal]0.0080,[decimal]0.0075,[decimal]0.0070,[decimal]0.0068,[decimal]0.0066,[decimal]0.0064,[decimal]0.0060,[decimal]0.0060)
    },
    @{
        Id='O3'; Name='Software-led pivot'; Probability=[decimal]0.18; Growth=[decimal]0.030; PreRefuteRONIC=$rate
        ScoresGrowth=@([decimal]-0.070,[decimal]-0.070,[decimal]-0.060,[decimal]-0.050,[decimal]-0.040,[decimal]-0.030,[decimal]-0.020,[decimal]-0.010,[decimal]0.010,[decimal]0.010)
        SoftwareGrowth=@([decimal]0.120,[decimal]0.120,[decimal]0.110,[decimal]0.100,[decimal]0.090,[decimal]0.080,[decimal]0.070,[decimal]0.060,[decimal]0.040,[decimal]0.040)
        ScoresMargin=@([decimal]0.880,[decimal]0.860,[decimal]0.830,[decimal]0.800,[decimal]0.780,[decimal]0.760,[decimal]0.740,[decimal]0.720,[decimal]0.700,[decimal]0.700)
        SoftwareMargin=@([decimal]0.290,[decimal]0.300,[decimal]0.310,[decimal]0.320,[decimal]0.330,[decimal]0.340,[decimal]0.350,[decimal]0.350,[decimal]0.350,[decimal]0.350)
        Corporate=@([decimal]0.070,[decimal]0.068,[decimal]0.066,[decimal]0.064,[decimal]0.062,[decimal]0.060,[decimal]0.058,[decimal]0.055,[decimal]0.050,[decimal]0.050)
        SBC=@([decimal]0.075,[decimal]0.073,[decimal]0.071,[decimal]0.069,[decimal]0.067,[decimal]0.065,[decimal]0.063,[decimal]0.060,[decimal]0.055,[decimal]0.055)
        DA=@([decimal]0.0065,[decimal]0.0070,[decimal]0.0080,[decimal]0.0090,[decimal]0.0100,[decimal]0.0110,[decimal]0.0110,[decimal]0.0105,[decimal]0.0100,[decimal]0.0100)
        Capex=@([decimal]0.0160,[decimal]0.0180,[decimal]0.0190,[decimal]0.0200,[decimal]0.0200,[decimal]0.0200,[decimal]0.0195,[decimal]0.0190,[decimal]0.0180,[decimal]0.0180)
        WC=@([decimal]0.0090,[decimal]0.0090,[decimal]0.0085,[decimal]0.0080,[decimal]0.0080,[decimal]0.0078,[decimal]0.0076,[decimal]0.0074,[decimal]0.0070,[decimal]0.0070)
    },
    @{
        Id='O4'; Name='Franchise contraction'; Probability=[decimal]0.24; Growth=[decimal]0.015; PreRefuteRONIC=[decimal]0.07
        ScoresGrowth=@([decimal]-0.090,[decimal]-0.080,[decimal]-0.070,[decimal]-0.060,[decimal]-0.040,[decimal]-0.020,[decimal]-0.010,[decimal]0.000,[decimal]0.020,[decimal]0.020)
        SoftwareGrowth=@([decimal]-0.020,[decimal]-0.020,[decimal]-0.010,[decimal]0.000,[decimal]0.010,[decimal]0.010,[decimal]0.015,[decimal]0.020,[decimal]0.020,[decimal]0.020)
        ScoresMargin=@([decimal]0.860,[decimal]0.820,[decimal]0.760,[decimal]0.700,[decimal]0.660,[decimal]0.620,[decimal]0.600,[decimal]0.580,[decimal]0.550,[decimal]0.550)
        SoftwareMargin=@([decimal]0.260,[decimal]0.240,[decimal]0.220,[decimal]0.210,[decimal]0.210,[decimal]0.220,[decimal]0.230,[decimal]0.240,[decimal]0.250,[decimal]0.250)
        Corporate=@([decimal]0.065,[decimal]0.062,[decimal]0.059,[decimal]0.056,[decimal]0.053,[decimal]0.050,[decimal]0.048,[decimal]0.047,[decimal]0.045,[decimal]0.045)
        SBC=@([decimal]0.070,[decimal]0.068,[decimal]0.065,[decimal]0.062,[decimal]0.058,[decimal]0.055,[decimal]0.052,[decimal]0.050,[decimal]0.045,[decimal]0.045)
        DA=@([decimal]0.0065,[decimal]0.0070,[decimal]0.0075,[decimal]0.0080,[decimal]0.0080,[decimal]0.0078,[decimal]0.0076,[decimal]0.0074,[decimal]0.0070,[decimal]0.0070)
        Capex=@([decimal]0.0160,[decimal]0.0150,[decimal]0.0140,[decimal]0.0130,[decimal]0.0120,[decimal]0.0115,[decimal]0.0110,[decimal]0.0105,[decimal]0.0100,[decimal]0.0100)
        WC=@([decimal]0.0040,[decimal]0.0030,[decimal]0.0020,[decimal]0.0020,[decimal]0.0030,[decimal]0.0040,[decimal]0.0045,[decimal]0.0050,[decimal]0.0050,[decimal]0.0050)
    }
)

function Measure-Outcome($path, [string]$stage) {
    $scoreRevenue = $startingScores
    $softwareRevenue = $startingSoftware
    $discountFactor = [decimal]1
    $explicitPV = [decimal]0
    $rows = @()
    $targetRONIC = $path.PreRefuteRONIC
    if ((($stage -eq 'F2') -or ($stage -eq 'F3')) -and (($path.Id -eq 'O1') -or ($path.Id -eq 'O2'))) { $targetRONIC = $rate }

    for ($index = 0; $index -lt 10; $index++) {
        $scoreRevenue = $scoreRevenue * ([decimal]1 + $path.ScoresGrowth[$index])
        $softwareRevenue = $softwareRevenue * ([decimal]1 + $path.SoftwareGrowth[$index])
        $revenue = $scoreRevenue + $softwareRevenue
        $operatingIncome = ($scoreRevenue * $path.ScoresMargin[$index]) + ($softwareRevenue * $path.SoftwareMargin[$index]) - ($revenue * $path.Corporate[$index]) - ($revenue * $path.SBC[$index])
        $taxRate = [decimal]0.25
        if ($index -eq 0) { $taxRate = [decimal]0.245 }
        $netIncome = ($operatingIncome - $annualInterest) * ([decimal]1 - $taxRate)
        $nopat = $operatingIncome * ([decimal]1 - $taxRate)
        $da = $revenue * $path.DA[$index]
        $capex = $revenue * $path.Capex[$index]
        $workingCapital = $revenue * $path.WC[$index]
        $physicalReinvestment = $capex - $da + $workingCapital
        $otherReinvestment = [decimal]0
        if ($index -eq 0) { $otherReinvestment = [decimal]27 }
        if ($index -ge 5) {
            $returnBase = $netIncome
            if ($stage -ne 'Initial') { $returnBase = $nopat }
            $terminalNeed = ($path.Growth / $targetRONIC) * $returnBase - $physicalReinvestment
            if ($terminalNeed -lt 0) { $terminalNeed = [decimal]0 }
            $fade = [decimal]($index - 4) / [decimal]5
            $otherReinvestment = $terminalNeed * $fade
        }
        $totalReinvestment = $physicalReinvestment + $otherReinvestment
        $ownerCash = $netIncome - $totalReinvestment
        $discountFactor = $discountFactor * ([decimal]1 + $rate)
        $discountedOwnerCash = $ownerCash / $discountFactor
        $explicitPV += $discountedOwnerCash
        $rows += @{
            Period=$index+1; EndDate=$periodEnds[$index]; Scores=$scoreRevenue; Software=$softwareRevenue; Revenue=$revenue
            NOPAT=$nopat; NI=$netIncome; DA=$da; Capex=$capex; WC=$workingCapital; Other=$otherReinvestment
            Reinvestment=$totalReinvestment; OCF=$ownerCash; DF=$discountFactor; PV=$discountedOwnerCash
        }
    }

    $last = $rows[9]
    $terminalValue = $last.OCF * ([decimal]1 + $path.Growth) / ($rate - $path.Growth)
    if ($stage -eq 'F3') {
        $operatingOwnerCash = $last.OCF + $afterTaxInterest
        $terminalValue = ($operatingOwnerCash * ([decimal]1 + $path.Growth) / ($rate - $path.Growth)) - ($afterTaxInterest / $rate)
    }
    $terminalPV = $terminalValue / $last.DF
    $equityValue = $explicitPV + $terminalPV + $excessAssets
    return @{Rows=$rows; ExplicitPV=$explicitPV; TV=$terminalValue; TerminalPV=$terminalPV; Equity=$equityValue; PerShare=$equityValue/$shares; RONIC=$targetRONIC}
}

# Recompute the trailing baseline touched by Refute.
$ttmRevenue = [decimal]1990.869 + [decimal]1877.824 - [decimal]1475.118
$ttmNI = [decimal]651.946 + [decimal]660.003 - [decimal]496.932
$ttmDA = [decimal]14.952 + [decimal]12.123 - [decimal]10.931
$ttmCapex = [decimal]39.407 + [decimal]27.846 - [decimal]26.582
$ttmWC = [decimal]18.547 + [decimal]66.268 - [decimal]64.961
$ttmOCF = $ttmNI + $ttmDA - $ttmCapex - $ttmWC
"BASELINE|Revenue={0:F3}|NI={1:F3}|DA={2:F3}|Capex={3:F3}|WC={4:F3}|OCF={5:F3}" -f $ttmRevenue,$ttmNI,$ttmDA,$ttmCapex,$ttmWC,$ttmOCF

$expectedFinal = @{O1=[decimal]684.343417; O2=[decimal]557.689285; O3=[decimal]299.960416; O4=[decimal]163.334927}
$initialWeighted = [decimal]0
$f1Weighted = [decimal]0
$f2Weighted = [decimal]0
$f3Weighted = [decimal]0

foreach ($path in $paths) {
    $initial = Measure-Outcome $path 'Initial'
    $f1 = Measure-Outcome $path 'F1'
    $f2 = Measure-Outcome $path 'F2'
    $f3 = Measure-Outcome $path 'F3'
    $initialWeighted += $path.Probability * $initial.PerShare
    $f1Weighted += $path.Probability * $f1.PerShare
    $f2Weighted += $path.Probability * $f2.PerShare
    $f3Weighted += $path.Probability * $f3.PerShare
    "REVIEW_VALUE|{0}|Initial={1:F6}|AfterF1={2:F6}|AfterF2={3:F6}|AfterF3={4:F6}|Published={5:F6}|Difference={6:F9}|F1Effect={7:F6}|F2Effect={8:F6}|F3Effect={9:F6}|PVExplicit={10:F3}|PVTerminal={11:F3}" -f $path.Id,$initial.PerShare,$f1.PerShare,$f2.PerShare,$f3.PerShare,$expectedFinal[$path.Id],($f3.PerShare-$expectedFinal[$path.Id]),($f1.PerShare-$initial.PerShare),($f2.PerShare-$f1.PerShare),($f3.PerShare-$f2.PerShare),$f3.ExplicitPV,$f3.TerminalPV
    $terminalRow = $f3.Rows[9]
    "TERMINAL|{0}|Revenue={1:F3}|NOPAT={2:F3}|Reinvestment={3:F3}|OwnerCash={4:F3}|TV={5:F3}|PVTV={6:F3}|Equity={7:F3}|PerShare={8:F6}|TargetRONIC={9:P4}" -f $path.Id,$terminalRow.Revenue,$terminalRow.NOPAT,$terminalRow.Reinvestment,$terminalRow.OCF,$f3.TV,$f3.TerminalPV,$f3.Equity,$f3.PerShare,$f3.RONIC
    for ($index = 5; $index -lt 10; $index++) {
        $row = $f3.Rows[$index]
        "CHANGED_SCHEDULE|{0}|P{1}|{2}|Revenue={3:F3}|NOPAT={4:F3}|Other={5:F3}|Reinvestment={6:F3}|OwnerCash={7:F3}|DF={8:F6}|PV={9:F3}" -f $path.Id,($index+1),$row.EndDate,$row.Revenue,$row.NOPAT,$row.Other,$row.Reinvestment,$row.OCF,$row.DF,$row.PV
    }
}

$o5Before = (([decimal]2362.129 * [decimal]0.02) / ([decimal]1 + $rate)) / $shares
$o5After = [decimal]0
$initialWeighted += [decimal]0.05 * $o5Before
$f1Weighted += [decimal]0.05 * $o5Before
$f2Weighted += [decimal]0.05 * $o5Before
$f3Weighted += [decimal]0.05 * $o5Before
$finalWeighted = $f3Weighted + [decimal]0.05 * ($o5After - $o5Before)
$probabilityTotal = [decimal]0.05
foreach ($path in $paths) { $probabilityTotal += $path.Probability }

"O5|Before={0:F6}|After={1:F6}|Effect={2:F6}|P1GeneratedCashRetained=1|P2CapitalBreak=1|CommonRecovery=0" -f $o5Before,$o5After,($o5After-$o5Before)
"WEIGHTED_STAGES|Initial={0:F6}|AfterF1={1:F6}|AfterF2={2:F6}|AfterF3={3:F6}|Final={4:F6}|F1Effect={5:F6}|F2Effect={6:F6}|F3Effect={7:F6}|F4Effect={8:F6}|Probability={9:F12}" -f $initialWeighted,$f1Weighted,$f2Weighted,$f3Weighted,$finalWeighted,($f1Weighted-$initialWeighted),($f2Weighted-$f1Weighted),($f3Weighted-$f2Weighted),($finalWeighted-$f3Weighted),$probabilityTotal

# Weighted value from the rounded outcome table, separately from full-precision schedules.
$roundedWeighted = ([decimal]0.29*[decimal]684.34)+([decimal]0.24*[decimal]557.69)+([decimal]0.18*[decimal]299.96)+([decimal]0.24*[decimal]163.33)+([decimal]0.05*[decimal]0)
"ROUNDED_TABLE|Weighted={0:F6}|RoundedToCent={1:F2}|FullPrecisionRoundedToCent={2:F2}" -f $roundedWeighted,$roundedWeighted,$finalWeighted
