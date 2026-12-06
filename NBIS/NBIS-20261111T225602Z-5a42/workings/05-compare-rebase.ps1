# NBIS compare-stage calculations. Units are USD millions except per-share data.
# Model state is imported from the independently recomputed refute-stage script.

$refuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'

# Outside consensus inputs: QDD Research, report dated 2026-11-10.
# EPS is normalized; net income below is derived on this run's constant diluted shares.
$consensus = @{
    2026 = [pscustomobject]@{ Revenue = [decimal]3372;  EPS = [decimal]-2.12 }
    2027 = [pscustomobject]@{ Revenue = [decimal]11976; EPS = [decimal]-3.41 }
    2028 = [pscustomobject]@{ Revenue = [decimal]22586; EPS = [decimal]-3.60 }
}

# Calendar-year allocation convention used by the model report.
$p1Days2026 = [decimal]50
$p1Days2027 = [decimal]315
$p1DaysTotal = [decimal]365
$p2Days2027 = [decimal]50
$p2Days2028 = [decimal]316
$p2DaysTotal = [decimal]366

# Outside-method diagnostic inputs.
$wutisCostOfEquity = [decimal]0.1445
$wutisShares = [decimal]202.4
$morningstarReportedDiscount = [decimal]0.12
$redditBaseShares = [decimal]333
$redditFullyDilutedShares = [decimal]376
$northwise2030BaseShares = [decimal]445
$practitionerClickHouseValue = [decimal]3750
$modelClickHouseValue = [decimal]1518

# Import the corrected schedules while suppressing the refute report's display output.
. $refuteScript | Out-Null

function Rebase-TwoYears(
    [decimal]$first,
    [decimal]$second,
    [decimal]$firstDays,
    [decimal]$secondDays,
    [decimal]$totalDays
) {
    return ($first * $firstDays + $second * $secondDays) / $totalDays
}

function Weighted-OperatingLine([int]$rowIndex, [string]$line) {
    [decimal]$sum = 0
    foreach ($o in $outcomes) {
        $sum += $o.Probability * $states[$o.ID].Final.Rows[$rowIndex].$line
    }
    return $sum
}

function Weighted-AtRate([decimal]$rate) {
    [decimal]$sum = 0
    foreach ($o in $outcomes) {
        $v = Get-Value $o $true $true $openingDebtGrossNotes $false $rate
        $sum += $o.Probability * $v.PerShare
    }
    # O5 remains floored at zero.
    return $sum
}

function PerShare-AtShareCount([decimal]$currentPerShare, [decimal]$newShares) {
    return $currentPerShare * ($shares / [decimal]1000000) / $newShares
}

$known = [decimal]1.2 + [decimal]3.4

$consP1Revenue = Rebase-TwoYears $consensus[2026].Revenue $consensus[2027].Revenue $p1Days2026 $p1Days2027 $p1DaysTotal
$consP1EPS = Rebase-TwoYears $consensus[2026].EPS $consensus[2027].EPS $p1Days2026 $p1Days2027 $p1DaysTotal
$consP1NetIncome = $consP1EPS * ($shares / [decimal]1000000)

$consP2Revenue = Rebase-TwoYears $consensus[2027].Revenue $consensus[2028].Revenue $p2Days2027 $p2Days2028 $p2DaysTotal
$consP2EPS = Rebase-TwoYears $consensus[2027].EPS $consensus[2028].EPS $p2Days2027 $p2Days2028 $p2DaysTotal
$consP2NetIncome = $consP2EPS * ($shares / [decimal]1000000)

$pwP1Revenue = Weighted-OperatingLine 0 'Revenue'
$pwP1NetIncome = Weighted-OperatingLine 0 'NetIncome'
$pwP2Revenue = Weighted-OperatingLine 1 'Revenue'
$pwP2NetIncome = Weighted-OperatingLine 1 'NetIncome'
$operatingProbability = [decimal]0.95

$o2P1 = $states['O2'].Final.Rows[0]
$o2P2 = $states['O2'].Final.Rows[1]

function Gap-Parts([decimal]$consRevenue, [decimal]$consNI, [object]$modelRow) {
    $gap = $consNI - $modelRow.NetIncome
    $modelNetMargin = $modelRow.NetIncome / $modelRow.Revenue
    $scale = ($consRevenue - $modelRow.Revenue) * $modelNetMargin
    # Consensus basis is unavailable; the residual therefore includes both true margin
    # disagreement and any unquantified normalization/basis difference.
    $marginAndBasisResidual = $gap - $scale
    return [pscustomobject]@{
        Gap = $gap
        Scale = $scale
        MarginAndBasisResidual = $marginAndBasisResidual
        Check = $scale + $marginAndBasisResidual
        ModelNetMargin = $modelNetMargin
    }
}

$gapP1 = Gap-Parts $consP1Revenue $consP1NetIncome $o2P1
$gapP2 = Gap-Parts $consP2Revenue $consP2NetIncome $o2P2

$weightedAtWutisRate = Weighted-AtRate $wutisCostOfEquity
$weightedAtMorningstarRate = Weighted-AtRate $morningstarReportedDiscount
$weightedAtWutisShares = PerShare-AtShareCount $weightedFinal $wutisShares
$weightedAtRedditBaseShares = PerShare-AtShareCount $weightedFinal $redditBaseShares
$weightedAtRedditFD = PerShare-AtShareCount $weightedFinal $redditFullyDilutedShares
$weightedAtNorthwiseShares = PerShare-AtShareCount $weightedFinal $northwise2030BaseShares
$clickHousePerShareSubstitution = ($practitionerClickHouseValue - $modelClickHouseValue) / ($shares / [decimal]1000000)
$clickHouseWeightedEffect = ([decimal]0.25 + [decimal]0.40) * $clickHousePerShareSubstitution

$wutisRateValues = @{}
$morningstarRateValues = @{}
$shareCountEffects = @{}
foreach ($o in $outcomes) {
    $wutisRateValues[$o.ID] = Get-Value $o $true $true $openingDebtGrossNotes $false $wutisCostOfEquity
    $morningstarRateValues[$o.ID] = Get-Value $o $true $true $openingDebtGrossNotes $false $morningstarReportedDiscount
    $shareCountEffects[$o.ID] = [pscustomobject]@{
        AtWutis = PerShare-AtShareCount $states[$o.ID].Final.PerShare $wutisShares
        At333 = PerShare-AtShareCount $states[$o.ID].Final.PerShare $redditBaseShares
        At376 = PerShare-AtShareCount $states[$o.ID].Final.PerShare $redditFullyDilutedShares
        At445 = PerShare-AtShareCount $states[$o.ID].Final.PerShare $northwise2030BaseShares
    }
}

Write-Output 'KNOWN DECIMAL TEST'
Write-Output ("1.2 + 3.4 = {0:N1}" -f $known)
Write-Output ''
Write-Output 'CONSENSUS REBASE (USD millions except EPS)'
Write-Output ("P1: revenue={0:N1}; EPS={1:N4}; net income on {2:N6}m shares={3:N1}" -f $consP1Revenue,$consP1EPS,($shares/[decimal]1000000),$consP1NetIncome)
Write-Output ("P2: revenue={0:N1}; EPS={1:N4}; net income on {2:N6}m shares={3:N1}" -f $consP2Revenue,$consP2EPS,($shares/[decimal]1000000),$consP2NetIncome)
Write-Output ''
Write-Output 'CORRECTED MODEL COMPARISON'
Write-Output ("P1 probability-weighted operating contribution (O1-O4; O5 has no statement schedule): revenue={0:N1}; NI={1:N1}; EPS={2:N4}" -f $pwP1Revenue,$pwP1NetIncome,($pwP1NetIncome/($shares/[decimal]1000000)))
Write-Output ("P1 conditional on O1-O4: revenue={0:N1}; NI={1:N1}; EPS={2:N4}" -f ($pwP1Revenue/$operatingProbability),($pwP1NetIncome/$operatingProbability),(($pwP1NetIncome/$operatingProbability)/($shares/[decimal]1000000)))
Write-Output ("P1 O2: revenue={0:N1}; NI={1:N1}; EPS={2:N4}" -f $o2P1.Revenue,$o2P1.NetIncome,($o2P1.NetIncome/($shares/[decimal]1000000)))
Write-Output ("P2 probability-weighted operating contribution (O1-O4; O5 has no statement schedule): revenue={0:N1}; NI={1:N1}; EPS={2:N4}" -f $pwP2Revenue,$pwP2NetIncome,($pwP2NetIncome/($shares/[decimal]1000000)))
Write-Output ("P2 conditional on O1-O4: revenue={0:N1}; NI={1:N1}; EPS={2:N4}" -f ($pwP2Revenue/$operatingProbability),($pwP2NetIncome/$operatingProbability),(($pwP2NetIncome/$operatingProbability)/($shares/[decimal]1000000)))
Write-Output ("P2 O2: revenue={0:N1}; NI={1:N1}; EPS={2:N4}" -f $o2P2.Revenue,$o2P2.NetIncome,($o2P2.NetIncome/($shares/[decimal]1000000)))
Write-Output ''
Write-Output 'O2 NET-INCOME GAP: CONSENSUS MINUS O2'
Write-Output ("P1: gap={0:N1}; scale={1:N1}; margin-plus-unquantified-basis residual={2:N1}; check={3:N1}; O2 net margin={4:P4}" -f $gapP1.Gap,$gapP1.Scale,$gapP1.MarginAndBasisResidual,$gapP1.Check,$gapP1.ModelNetMargin)
Write-Output ("P2: gap={0:N1}; scale={1:N1}; margin-plus-unquantified-basis residual={2:N1}; check={3:N1}; O2 net margin={4:P4}" -f $gapP2.Gap,$gapP2.Scale,$gapP2.MarginAndBasisResidual,$gapP2.Check,$gapP2.ModelNetMargin)
Write-Output ''
Write-Output 'OUTSIDE-METHOD DIAGNOSTIC BRIDGES'
Write-Output ("Base probability-weighted value={0:N2}" -f $weightedFinal)
Write-Output ("WUTIS 14.45% cost of equity used as flat model rate: value={0:N2}; effect={1:N2}" -f $weightedAtWutisRate,($weightedAtWutisRate-$weightedFinal))
Write-Output ("Morningstar-reported 12.00% discount used as flat model rate: value={0:N2}; effect={1:N2}" -f $weightedAtMorningstarRate,($weightedAtMorningstarRate-$weightedFinal))
Write-Output ("WUTIS 202.4m shares only: value={0:N2}; effect={1:N2}" -f $weightedAtWutisShares,($weightedAtWutisShares-$weightedFinal))
Write-Output ("Practitioner 333m shares only: value={0:N2}; effect={1:N2}" -f $weightedAtRedditBaseShares,($weightedAtRedditBaseShares-$weightedFinal))
Write-Output ("Practitioner 376m shares only: value={0:N2}; effect={1:N2}" -f $weightedAtRedditFD,($weightedAtRedditFD-$weightedFinal))
Write-Output ("Northwise 445m shares only: value={0:N2}; effect={1:N2}" -f $weightedAtNorthwiseShares,($weightedAtNorthwiseShares-$weightedFinal))
Write-Output ("Practitioner ClickHouse 3,750m substituted for model 1,518m: O1/O2 effect={0:N2} each; weighted effect={1:N2} (O3/O4 floors remain binding)" -f $clickHousePerShareSubstitution,$clickHouseWeightedEffect)
foreach ($o in $outcomes) {
    $base = $states[$o.ID].Final.PerShare
    Write-Output ("{0} rate bridge: at 14.45%={1:N2} ({2:N2}); at 12.00%={3:N2} ({4:N2})" -f $o.ID,$wutisRateValues[$o.ID].PerShare,($wutisRateValues[$o.ID].PerShare-$base),$morningstarRateValues[$o.ID].PerShare,($morningstarRateValues[$o.ID].PerShare-$base))
}
Write-Output ''
Write-Output 'PER-OUTCOME SHARE-COUNT DIAGNOSTICS'
foreach ($o in $outcomes) {
    $base = $states[$o.ID].Final.PerShare
    $s = $shareCountEffects[$o.ID]
    Write-Output ("{0}: base={1:N2}; 202.4m={2:N2} ({3:N2}); 333m={4:N2} ({5:N2}); 376m={6:N2} ({7:N2}); 445m={8:N2} ({9:N2})" -f $o.ID,$base,$s.AtWutis,($s.AtWutis-$base),$s.At333,($s.At333-$base),$s.At376,($s.At376-$base),$s.At445,($s.At445-$base))
}
Write-Output ''
Write-Output 'P1-P10 CAPEX AND BORROWING TOTALS'
foreach ($o in $outcomes) {
    [decimal]$capex = 0
    [decimal]$borrowing = 0
    foreach ($row in $states[$o.ID].Final.Rows) {
        $capex += $row.Capex
        $borrowing += $row.NetBorrowing
    }
    Write-Output ("{0}: capex={1:N1}; net borrowing={2:N1}" -f $o.ID,$capex,$borrowing)
}
