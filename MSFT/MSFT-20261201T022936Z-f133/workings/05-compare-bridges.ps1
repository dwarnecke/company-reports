$ErrorActionPreference = 'Stop'

# USD billions except per-share values and dates. MarketScreener projected income
# statement, FY27 Q2 through FY29 Q1, and full-year FY29. No driver changes.
$cmpQuarterRevenue = [decimal[]]@('96.700', '99.266', '107.492', '110.856', '116.238', '118.925', '128.426', '134.474')
$cmpQuarterNet = [decimal[]]@('36.275', '36.842', '38.759', '42.290', '44.151', '44.737', '47.783', '51.859')
$cmpFY29Revenue = [decimal]'587.055'
$cmpFY29Net = [decimal]'219.228'
$cmpPlacementShares = [decimal]12048192
$cmpPlacementPrice = [decimal]83
$cmpPlacementCostFactor = [decimal]1
$cmpOriginallyAnnouncedMinimum = [decimal]30
$cmpOutsideReportedMinimum = [decimal]'44.9'
$cmpFiledMinimum = [decimal]'47.2'
$cmpMorningstarFadeEnd = 20
$cmpQsiDiscount = [decimal]'.105'
$cmpQsiHorizon = 9
$cmpQsiGrowth = [decimal]'.025'
$cmpQsiReturn = [decimal]'.15'
$cmpVertexDiscount = [decimal]'.05'
$cmpVertexGrowth = [decimal]'.01'
$cmpVertexDiluted = [decimal]'7.446'
$cmpVertexNetAssets = [decimal]'-41.945'
$cmpFundamentalyticsDiscount = [decimal]'.085'
$cmpFundamentalyticsHorizon = 5
$cmpFundamentalyticsGrowth = [decimal]'.025'
$cmpBullFiscalPE = [decimal]25

. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null
Confirm-Close ([decimal]121 / (Get-Discount ([decimal]'.10') 2)) ([decimal]100) 'Discount smoke test'
$cmpOperatingIds = @('A','B','C','D')
$cmpOperatingMass = Get-Sum @($cmpOperatingIds | ForEach-Object { $probability[$_] })
$cmpPurchase = $cmpPlacementShares * $cmpPlacementPrice / [decimal]1000000000
$cmpExcessChange = -$cmpPurchase + $cmpPurchase * $cmpPlacementCostFactor
$cmpNewE = ($sale + $cmpPurchase * $haircuts[3] - $claims) / (Get-Discount $rate $stressPeriod) / $shares
$cmpEValue = [math]::Max([decimal]0, $cmpNewE)
$cmpBase = $probability.E * $cmpEValue
foreach ($cmpId in $cmpOperatingIds) {
    $cmpBase += $probability[$cmpId] * [math]::Max([decimal]0, [decimal]($corrected[$cmpId].Unfloored + $cmpExcessChange / $shares))
}
Write-Output "Placement=$cmpPurchase net going-concern asset change=$cmpExcessChange E before=$rawE E after=$cmpNewE rolled value=$cmpBase"
Write-Output "Anthropic contractual floor change vs outside report=$($cmpFiledMinimum - $cmpOutsideReportedMinimum), vs original announcement=$($cmpFiledMinimum - $cmpOriginallyAnnouncedMinimum)"
Write-Output "September net financing debt=$($debtSeptember - $f.CashAndShortTermInvestments + $f.CurrentRestricted) TTM cash flow after cash capex and SBC=$($ttm.CashAfterCapex - $ttm.Sbc) TTM financing interest=$($ttm.Interest)"
Confirm-Close $cmpOperatingMass ([decimal]'.99') 'Operating case probability mass'
foreach ($cmpId in $cmpOperatingIds) {
    $cmpAdjustment = $cmpExcessChange / $shares
    $cmpSensitivity = $changed[$cmpId]
    Write-Output "${cmpId}: probability=$($probability[$cmpId]) value=$($corrected[$cmpId].Value + $cmpAdjustment) minus100=$($cmpSensitivity.Minus100 + $cmpAdjustment) plus100=$($cmpSensitivity.Plus100 + $cmpAdjustment) noBorrow=$($cmpSensitivity.NoBorrowing + $cmpAdjustment) hold=$($cmpSensitivity.RatiosHeld + $cmpAdjustment)"
}
Write-Output "E: probability=$($probability.E) value=$cmpEValue"

function Get-CompareCalendar([decimal[]]$Quarters, [decimal]$AnnualFY29) {
    $q2SeasonalShare = $Quarters[4] / (Get-Sum $Quarters[4..6])
    $q2FY29 = ($AnnualFY29 - $Quarters[7]) * $q2SeasonalShare
    $p1 = ($Quarters[0] + 2 * $Quarters[4]) / [decimal]3 + (Get-Sum $Quarters[1..3])
    $p2 = ($Quarters[4] + 2 * $q2FY29) / [decimal]3 + (Get-Sum $Quarters[5..7])
    [pscustomobject]@{ P1 = $p1; P2 = $p2; FY29Q2 = $q2FY29; ShareOfRemainder = $q2SeasonalShare }
}

$cmpRevenue = Get-CompareCalendar $cmpQuarterRevenue $cmpFY29Revenue
$cmpNet = Get-CompareCalendar $cmpQuarterNet $cmpFY29Net
Write-Output "Imputed FY29Q2 revenue=$($cmpRevenue.FY29Q2) net income=$($cmpNet.FY29Q2) revenue fraction=$($cmpRevenue.ShareOfRemainder) income fraction=$($cmpNet.ShareOfRemainder)"
foreach ($cmpPeriod in 1..2) {
    $cmpStreetSales = $cmpRevenue."P$cmpPeriod"
    $cmpStreetNet = $cmpNet."P$cmpPeriod"
    $cmpStreetEps = $cmpStreetNet / $shares
    $cmpARow = $corrected.A.Rows[$cmpPeriod - 1]
    $cmpWeightedSales = [decimal]0
    $cmpWeightedNet = [decimal]0
    foreach ($cmpId in $cmpOperatingIds) {
        $cmpWeightedSales += $probability[$cmpId] * $corrected[$cmpId].Rows[$cmpPeriod - 1].Revenue
        $cmpWeightedNet += $probability[$cmpId] * $corrected[$cmpId].Rows[$cmpPeriod - 1].Net
    }
    $cmpWeightedSales /= $cmpOperatingMass
    $cmpWeightedNet /= $cmpOperatingMass
    $cmpGap = $cmpStreetNet - $cmpARow.Net
    $cmpScale = ($cmpStreetSales - $cmpARow.Revenue) * $cmpARow.Net / $cmpARow.Revenue
    $cmpRemainder = $cmpGap - $cmpScale
    Confirm-Close ($cmpScale + $cmpRemainder) $cmpGap "Income gap P$cmpPeriod"
    Write-Output "P$cmpPeriod street: $cmpStreetSales $cmpStreetNet $cmpStreetEps net margin=$($cmpStreetNet / $cmpStreetSales)"
    Write-Output "P$cmpPeriod conditional weighted: $cmpWeightedSales $cmpWeightedNet $($cmpWeightedNet / $shares)"
    Write-Output "P$cmpPeriod A: $($cmpARow.Revenue) $($cmpARow.Net) $($cmpARow.Net / $shares) net margin=$($cmpARow.Net / $cmpARow.Revenue)"
    Write-Output "P$cmpPeriod gap=$cmpGap scale=$cmpScale combined basis and margin residual=$cmpRemainder"
}

function Get-CompareFirmValue {
    param(
        [decimal]$Discount,
        [int]$Horizon = 10,
        [decimal]$Growth = -1,
        [decimal]$Return = -1,
        [int]$FadeEnd = 0,
        [decimal]$Diluted = $shares,
        [decimal]$NetAssetsOverride = [decimal]::MinValue,
        [switch]$NoSbcCost,
        [switch]$UseFinalFirmCashFlow
    )
    $weighted = $probability.E * $cmpEValue
    foreach ($id in $cmpOperatingIds) {
        $scenario = $corrected[$id]
        $g = $scenario.G
        if ($Growth -ge 0) { $g = $Growth }
        $returnOnNewCapital = $scenario.R
        if ($Return -ge 0) { $returnOnNewCapital = $Return }
        $presentValue = [decimal]0
        for ($year = 1; $year -le $Horizon; $year++) {
            $row = $scenario.Rows[$year - 1]
            $ebit = $row.EBIT
            if ($NoSbcCost) { $ebit += $row.Revenue * $cmpTtmSbcRatio }
            $firmCashFlow = $ebit * (1 - $taxes[$year - 1]) - $row.NetInv
            $presentValue += $firmCashFlow / (Get-Discount $Discount $year)
        }
        $nopat = $ebit * (1 - $taxes[$Horizon - 1])
        $terminalYear = $Horizon
        if ($FadeEnd -gt $Horizon) {
            for ($year = $Horizon + 1; $year -le $FadeEnd; $year++) {
                $nopat *= 1 + $g
                $fadeShare = [decimal]($year - $Horizon) / ($FadeEnd - $Horizon)
                $fadeReturn = $returnOnNewCapital + $fadeShare * ($Discount - $returnOnNewCapital)
                $firmCashFlow = $nopat * (1 - $g / $fadeReturn)
                $presentValue += $firmCashFlow / (Get-Discount $Discount $year)
            }
            $returnOnNewCapital = $Discount
            $terminalYear = $FadeEnd
        }
        $terminalCashFlow = $nopat * (1 + $g) * (1 - $g / $returnOnNewCapital)
        if ($UseFinalFirmCashFlow) { $terminalCashFlow = $firmCashFlow * (1 + $g) }
        $presentValue += $terminalCashFlow / ($Discount - $g) / (Get-Discount $Discount $terminalYear)
        $netAssets = $scenario.Excess + $cmpExcessChange - $startDebt
        if ($NetAssetsOverride -ne [decimal]::MinValue) { $netAssets = $NetAssetsOverride }
        $weighted += $probability[$id] * [math]::Max([decimal]0, [decimal](($presentValue + $netAssets) / $Diluted))
    }
    $weighted
}

function Write-CompareStep([string]$Method, [string]$Convention, [decimal]$Before, [decimal]$After) {
    Write-Output "${Method} | ${Convention} | delta=$($After - $Before) | running=$After"
}

# Common unlevered step. Keep the discount rate fixed here to isolate basis.
$cmpFirm = Get-CompareFirmValue -Discount $rate
$cmpMorningstar = Get-CompareFirmValue -Discount $rate -FadeEnd $cmpMorningstarFadeEnd
Write-CompareStep 'Morningstar' 'FCFF basis' $cmpBase $cmpFirm
Write-CompareStep 'Morningstar' 'Finite premium fade' $cmpFirm $cmpMorningstar

$cmpQsiRate = Get-CompareFirmValue -Discount $cmpQsiDiscount
$cmpQsiYears = Get-CompareFirmValue -Discount $cmpQsiDiscount -Horizon $cmpQsiHorizon
$cmpQsiG = Get-CompareFirmValue -Discount $cmpQsiDiscount -Horizon $cmpQsiHorizon -Growth $cmpQsiGrowth
$cmpQsiR = Get-CompareFirmValue -Discount $cmpQsiDiscount -Horizon $cmpQsiHorizon -Growth $cmpQsiGrowth -Return $cmpQsiReturn
Write-CompareStep 'QSILabs' 'FCFF basis' $cmpBase $cmpFirm
Write-CompareStep 'QSILabs' 'Discount rate' $cmpFirm $cmpQsiRate
Write-CompareStep 'QSILabs' 'Horizon' $cmpQsiRate $cmpQsiYears
Write-CompareStep 'QSILabs' 'Terminal growth' $cmpQsiYears $cmpQsiG
Write-CompareStep 'QSILabs' 'Terminal return' $cmpQsiG $cmpQsiR

# VertexUno's 25 times is the Gordon factor on its already grown, reinvestment-
# charged terminal cash. Its case-specific returns cannot be mapped to our cases.
$cmpVertexRate = Get-CompareFirmValue -Discount $cmpVertexDiscount
$cmpVertexG = Get-CompareFirmValue -Discount $cmpVertexDiscount -Growth $cmpVertexGrowth
$cmpVertexShares = Get-CompareFirmValue -Discount $cmpVertexDiscount -Growth $cmpVertexGrowth -Diluted $cmpVertexDiluted
$cmpVertexAssets = Get-CompareFirmValue -Discount $cmpVertexDiscount -Growth $cmpVertexGrowth -Diluted $cmpVertexDiluted -NetAssetsOverride $cmpVertexNetAssets
$cmpTtmSbcRatio = $ttm.Sbc / $ttm.Revenue
$cmpVertexSbc = Get-CompareFirmValue -Discount $cmpVertexDiscount -Growth $cmpVertexGrowth -Diluted $cmpVertexDiluted -NetAssetsOverride $cmpVertexNetAssets -NoSbcCost
Write-CompareStep 'VertexUno' 'FCFF basis' $cmpBase $cmpFirm
Write-CompareStep 'VertexUno' 'Discount rate' $cmpFirm $cmpVertexRate
Write-CompareStep 'VertexUno' 'Terminal growth' $cmpVertexRate $cmpVertexG
Write-CompareStep 'VertexUno' 'Share count' $cmpVertexG $cmpVertexShares
Write-CompareStep 'VertexUno' 'Net cash less debt and leases' $cmpVertexShares $cmpVertexAssets
Write-CompareStep 'VertexUno' 'SBC addback proxy' $cmpVertexAssets $cmpVertexSbc

$cmpBullValue = $probability.E * $cmpEValue
foreach ($cmpId in $cmpOperatingIds) {
    $cmpRows = $corrected[$cmpId].Rows
    $cmpFiscalNet = (5 * $cmpRows[0].Net + 7 * $cmpRows[1].Net) / [decimal]12
    $cmpBullValue += $probability[$cmpId] * $cmpBullFiscalPE * $cmpFiscalNet / $shares
}
Write-CompareStep 'Beating The Bull' 'FY28 EPS multiple replaces DCF' $cmpBase $cmpBullValue

$cmpAutoRate = Get-CompareFirmValue -Discount $cmpFundamentalyticsDiscount
$cmpAutoHorizon = Get-CompareFirmValue -Discount $cmpFundamentalyticsDiscount -Horizon $cmpFundamentalyticsHorizon
$cmpAutoGrowth = Get-CompareFirmValue -Discount $cmpFundamentalyticsDiscount -Horizon $cmpFundamentalyticsHorizon -Growth $cmpFundamentalyticsGrowth
$cmpAutoCash = Get-CompareFirmValue -Discount $cmpFundamentalyticsDiscount -Horizon $cmpFundamentalyticsHorizon -Growth $cmpFundamentalyticsGrowth -UseFinalFirmCashFlow
Write-CompareStep 'Fundamentalytics' 'FCFF basis' $cmpBase $cmpFirm
Write-CompareStep 'Fundamentalytics' 'Discount rate' $cmpFirm $cmpAutoRate
Write-CompareStep 'Fundamentalytics' 'Horizon' $cmpAutoRate $cmpAutoHorizon
Write-CompareStep 'Fundamentalytics' 'Terminal growth' $cmpAutoHorizon $cmpAutoGrowth
Write-CompareStep 'Fundamentalytics' 'Terminal cash flow base' $cmpAutoGrowth $cmpAutoCash
