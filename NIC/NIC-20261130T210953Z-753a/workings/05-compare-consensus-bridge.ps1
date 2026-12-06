# Inputs are USD millions unless stated. External estimates are diagnostic only.
$streetNII = @(540.1d, 587.5d, 606.8d)          # MarketScreener FY2026-28, Nov 27 snapshot.
$streetNI = @(205.3d, 287.3d, 292.8d)
$streetEPS = @(9.718d, 13.71d, 14.49d)
$filedNineMonthNII = 393.260d                   # September Form 10-Q income statement.
$filedNineMonthNI = 135.825d
$filedNineMonthTEAdjustment = 4.133d           # September Form 10-Q MD&A Table 2.
$yahooDecemberQuarterNII = 143.33d
$stephensROA = .018d
$piperRate = .09d
$piperYears = 3                                 # Three Novembers, then December 2029.
$piperEarningsMultiple = 12.5d
$piperBookMultiple = 2.125d
$kbwRate = .12d
$kbwYears = 4                                   # Four Novembers, then December 2030.
$kbwEarningsMultiple = 13d
$kbwCapitalTarget = .09d
$stockAnalizDefaultRate = .09d

. (Join-Path $PSScriptRoot '04-refute-dcf.ps1') | Out-Null

function Rebase-Annual($Fiscal) {
    @($Fiscal[0] / 3d + $Fiscal[1] * 11d / 12d; $Fiscal[1] / 12d + $Fiscal[2] * 11d / 12d)
}
Check-Near ((Rebase-Annual @(30d,120d,120d))[0]) 120d 'known calendar rebase'

$rebasedNII = Rebase-Annual @(($streetNII[0] - $filedNineMonthNII); $streetNII[1]; $streetNII[2])
$rebasedNI = Rebase-Annual @(($streetNI[0] - $filedNineMonthNI); $streetNI[1]; $streetNI[2])
$ledgers = @{}
$paths = @{}
foreach ($id in 'A','B','C') {
    $ledgers[$id] = @(Get-OperatingLedger $cases[$id] $true $true)
    $paths[$id] = Price-Path $ledgers[$id] $cases[$id] $rate $false $false
}

function Tangible-Components($End, [decimal]$Equity) {
    $intangibles = $End.Goodwill + $End.FiniteIntangibles
    @{ Assets = (Sum-Assets $End) - $intangibles; Book = $Equity - $intangibles; Intangibles = $intangibles }
}

'Consensus and gaps, P1-P2'
for ($i = 0; $i -lt 2; $i++) {
    $a = $paths.A.History[$i]
    $wRevenue = 0d
    $wNI = 0d
    $wReportedNII = 0d
    foreach ($id in 'A','B','C') {
        $h = $paths[$id].History[$i]
        $wRevenue += $probabilities[$id] * $h.Revenue
        $wNI += $probabilities[$id] * $h.NI
        $wReportedNII += $probabilities[$id] * ($h.NII - $h.Int)
    }
    $aReportedNII = $a.NII - $a.Int
    $comparableRevenue = $rebasedNII[$i] + $a.Fees + $a.Int
    $gap = $rebasedNI[$i] - $a.NI
    $scale = ($comparableRevenue - $a.Revenue) * $a.NI / $a.Revenue
    Check-Near ($comparableRevenue - $a.Revenue) ($rebasedNII[$i] - $aReportedNII) 'revenue basis reclassification'
    $openAssets = if ($i -eq 0) { Sum-Assets $nov } else { Sum-Assets $paths.A.History[$i - 1].End }
    $roaRequiredNI = $stephensROA * ($openAssets + (Sum-Assets $a.End)) / 2d
    Row @(($i+1), 'street reported', $rebasedNII[$i], $rebasedNI[$i], ($rebasedNI[$i] / $shares))
    Row @(($i+1), 'street on A revenue basis', $comparableRevenue, $rebasedNI[$i], ($rebasedNI[$i] / $shares))
    Row @(($i+1), 'weighted', $wRevenue, $wNI, ($wNI / $shares), $wReportedNII)
    Row @(($i+1), 'A', $a.Revenue, $a.NI, ($a.NI / $shares), $aReportedNII, $a.Fees, $a.Int)
    Row @(($i+1), 'gap, scale, joint basis and margin, 1.8% ROA NI, A implied ROA', $gap, $scale, ($gap - $scale),
        $roaRequiredNI, ($a.NI / $roaRequiredNI * $stephensROA * 100d))
    $annualizedTE = $filedNineMonthTEAdjustment * 4d / 3d
    Row @(($i+1), 'scale reduction if consensus contains annualized tax-equivalent increment', ($annualizedTE * $a.NI / $a.Revenue))
}
Row @('P1 NII using public December-quarter estimate and same FY27 annual estimate',
    ($yahooDecemberQuarterNII / 3d + $streetNII[1] * 11d / 12d))
Row @('Street annual NI / EPS diagnostic implied shares', ($streetNI[0]/$streetEPS[0]), ($streetNI[1]/$streetEPS[1]), ($streetNI[2]/$streetEPS[2]))
Row @('Street FY NI at fixed model denominator', ($streetNI[0]/$shares), ($streetNI[1]/$shares), ($streetNI[2]/$shares))

$priorDecemberAssets = (11d * (Sum-Assets $nov) + (Sum-Assets $paths.A.History[0].End)) / 12d
for ($i = 0; $i -lt 2; $i++) {
    $annual = $paths.A.History[$i]
    $subsequent = $paths.A.History[$i + 1]
    $decemberIncomeBeforeFY = if ($i -eq 0) { $ledgers.A[0].DecNI } else { $annual.NI / 12d }
    $fyIncome = $annual.NI - $decemberIncomeBeforeFY + $subsequent.NI / 12d
    $thisDecemberAssets = (11d * (Sum-Assets $annual.End) + (Sum-Assets $subsequent.End)) / 12d
    $averageAssets = ($priorDecemberAssets + $thisDecemberAssets) / 2d
    $stephensImpliedNI = $stephensROA * $averageAssets
    Row @(($valuationDate.Year + $i + 1), 'A calendar FY NI, ROA percent, and NI at 1.8 percent ROA',
        $fyIncome, (100d * $fyIncome / $averageAssets), $stephensImpliedNI)
    $priorDecemberAssets = $thisDecemberAssets
}

function Month-Factor([decimal]$AnnualFactor) {
    $root = 1d
    for ($iteration = 0; $iteration -lt 9; $iteration++) {
        $power11 = 1d
        for ($j = 0; $j -lt 11; $j++) { $power11 *= $root }
        $root = (11d * $root + $AnnualFactor / $power11) / 12d
    }
    $root
}
$testRoot = Month-Factor 1.12d
$testPower = 1d
for ($j = 0; $j -lt 12; $j++) { $testPower *= $testRoot }
Check-Near $testPower 1.12d 'known monthly factor'

function Value-Bridge([decimal]$Discount, [int]$Years, [string]$Exit, [decimal]$Multiple, [decimal]$CapitalTarget) {
    $value = $probabilities.D * (Price-Resolution $Discount $true).Value
    foreach ($id in 'A','B','C') {
        $priced = Price-Path $ledgers[$id] $cases[$id] $Discount $false $false
        if ($Years -eq 10) {
            $value += $probabilities[$id] * $priced.Value
            continue
        }
        $history = $priced.History
        $pv = 0d
        $discountFactor = 1d
        $previousEquity = $nov.Equity
        for ($yearIndex = 0; $yearIndex -lt $Years; $yearIndex++) {
            $year = $history[$yearIndex]
            $flow = $year.Owner
            if ($CapitalTarget -gt 0d) {
                $components = Tangible-Components $year.End $year.Equity
                $requiredEquity = $components.Assets * $CapitalTarget + $components.Intangibles
                $flow = $previousEquity + $year.NI - $requiredEquity
                $previousEquity = $requiredEquity
            }
            $discountFactor *= 1d + $Discount
            $pv += $flow / $discountFactor
        }
        $last = $history[$Years - 1]
        $next = $history[$Years]
        $following = $history[$Years + 1]
        $lastTangible = Tangible-Components $last.End $last.Equity
        $nextTangible = Tangible-Components $next.End $next.Equity
        $exitTBV = (11d * $lastTangible.Book + $nextTangible.Book) / 12d
        $oneMonthFlow = $next.Owner / 12d
        if ($CapitalTarget -gt 0d) {
            $stubCapitalIncrease = ($CapitalTarget * ($nextTangible.Assets - $lastTangible.Assets) +
                $nextTangible.Intangibles - $lastTangible.Intangibles) / 12d
            $oneMonthFlow = $next.NI / 12d - $stubCapitalIncrease
        }
        $discountFactor *= Month-Factor (1d + $Discount)
        $pv += $oneMonthFlow / $discountFactor
        $exitIncome = (11d * $last.NI + $next.NI) / 12d
        if ($Exit -eq 'forward-income') { $exitIncome = (11d * $next.NI + $following.NI) / 12d }
        $tv = switch ($Exit) {
            'book' { $exitTBV * $Multiple }
            'income' { $exitIncome * $Multiple }
            'forward-income' { $exitIncome * $Multiple }
            'perpetuity' {
                $g = $cases[$id].G
                $taxRate = $ledgers[$id][$Years - 1].Rate
                $annualOperating = (11d * $last.OpIncome + $next.OpIncome) / 12d
                $nopat = $annualOperating * (1d + $g) * (1d - $taxRate)
                $investment = $nopat * $g / $priced.R
                $exitDebt = (11d * $last.Debt + $next.Debt) / 12d
                ($nopat - $exitDebt * $debtRate * (1d - $taxRate) - $investment * (1d - $L)) / ($Discount - $g)
            }
        }
        $value += $probabilities[$id] * [math]::Max(0d, ($pv + $tv / $discountFactor + $excessAssets) / $shares)
    }
    $value
}

'Bridge levels and incremental effects, USD per diluted share'
$unchanged = Value-Bridge $rate 10 'perpetuity' 0d 0d
Check-Near $unchanged $results.R3.Weighted 'inherited corrected value'
$piperRateValue = Value-Bridge $piperRate 10 'perpetuity' 0d 0d
$piperHorizon = Value-Bridge $piperRate $piperYears 'perpetuity' 0d 0d
$piperEarnings = Value-Bridge $piperRate $piperYears 'income' $piperEarningsMultiple 0d
$piperBook = Value-Bridge $piperRate $piperYears 'book' $piperBookMultiple 0d
$kbwRateValue = Value-Bridge $kbwRate 10 'perpetuity' 0d 0d
$kbwHorizon = Value-Bridge $kbwRate $kbwYears 'perpetuity' 0d 0d
$kbwPayout = Value-Bridge $kbwRate $kbwYears 'perpetuity' 0d $kbwCapitalTarget
$kbwExit = Value-Bridge $kbwRate $kbwYears 'forward-income' $kbwEarningsMultiple $kbwCapitalTarget
$generic = Value-Bridge $stockAnalizDefaultRate 10 'perpetuity' 0d 0d
Row @('Piper rate', $piperRateValue, ($piperRateValue - $unchanged))
Row @('Piper horizon', $piperHorizon, ($piperHorizon - $piperRateValue))
Row @('Piper trailing earnings exit', $piperEarnings, ($piperEarnings - $piperHorizon))
Row @('Piper tangible book exit', $piperBook, ($piperBook - $piperHorizon))
Row @('KBW rate', $kbwRateValue, ($kbwRateValue - $unchanged))
Row @('KBW horizon', $kbwHorizon, ($kbwHorizon - $kbwRateValue))
Row @('KBW capital payout', $kbwPayout, ($kbwPayout - $kbwHorizon))
Row @('KBW forward earnings exit', $kbwExit, ($kbwExit - $kbwPayout))
Row @('Stock Analiz generic rate only', $generic, ($generic - $unchanged))
Row @('unchanged', $unchanged) '0.000000'
