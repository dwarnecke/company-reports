
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions, per-share USD, fiscal years Dec 2026/2027/2028.
# Tenet Investing, November 25 panel, Full Consensus and Next Quarter.
$street = @{
    Revenue = @(19500,20200,20900); Earnings = @(4000,4300,4400)
    Eps = @([decimal]'7.28',[decimal]'7.94',[decimal]'8.98')
    Q4Revenue = [decimal]'5036.7'; Q4Eps = [decimal]'1.90'
}
# S&P Global Market Intelligence via Simply Wall St, Nasdaq future page, November 27.
$reportedPanel = @{
    Revenue = @(19500,20200,20900); Earnings = @(-3200,2800,3100)
    Eps = @([decimal]'-5.08',[decimal]'5.63',[decimal]'6.45')
    Revenue9M26Adjusted = 14490; ParentNI9M26 = -4743
}
$fairMethods = @{
    FundamentalyticsRate = [decimal]'.085'; FundamentalyticsGrowth = [decimal]'.025'
    FundamentalyticsYears = 5; SimplyRate = [decimal]'.089'
    SimplyBook = [decimal]'39.66'; SimplyStableBook = [decimal]'48.96'
    SimplyStableEps = [decimal]'8.02'; SimplyPvTerminal = [decimal]'73.30'
    GLSCapRate = [decimal]'.10'
}
$cashEvidence = @{
    CashInterest = @(1408,1236,1237); CompanyFcf = @(4435,2039,2879)
    Goodwill = 6452; TaxOnGoodwill = 50; TaxAct = 293; DebtGain = 183
}
$modelScript = Join-Path $PSScriptRoot '04-refute-audit.ps1'
. $modelScript | Out-Null

[decimal]$test = 1
foreach ($year in 1..2) { $test *= [decimal]'1.10' }
if (121 / $test -ne 100) { throw 'Discount check failed.' }
if (([decimal]120 / 12 + [decimal]240 * 11 / 12) -ne 230) { throw 'Rebase check failed.' }

$continuing = @('A','B','C','D')
$going = @{}
[decimal]$continuingMass = 0
[decimal]$newBase = $weights.E * (AuditWorkout $baseRate $true).Value
foreach ($code in $continuing) {
    $going[$code] = AuditCase $cases[$code] $baseRate 0 $true
    $newBase += $weights[$code] * $going[$code].Value
    $continuingMass += $weights[$code]
}
if ([math]::Abs($newBase - [decimal]'80.675566955') -gt [decimal]'.000000001') { throw 'Corrected starting value does not reproduce.' }

function ComparePrint([string]$label,[object[]]$values) {
    $display = foreach ($v in $values) { ([decimal]$v).ToString('0.000000') }
    Write-Output "$label | $($display -join ' | ')"
}

# December 2026 uses one third of the known/derived Q4 amount where compatible.
# Later December numbers use one twelfth of the annual panel. Where Q4 adjusted
# income is undisclosed in the Tenet panel, the same straight-month split applies.
function RebaseAnnual([decimal]$previousDecember,[decimal]$year) {
    return $previousDecember + $year * 11 / 12
}

foreach ($p in 1..2) {
    $j = $p - 1
    [decimal]$streetPreviousRevenue = [decimal]$street.Revenue[$j] / 12
    [decimal]$streetPreviousEps = $street.Eps[$j] / 12
    [decimal]$reportedPreviousRevenue = [decimal]$reportedPanel.Revenue[$j] / 12
    [decimal]$reportedPreviousEarnings = [decimal]$reportedPanel.Earnings[$j] / 12
    if ($p -eq 1) {
        $streetPreviousRevenue = $street.Q4Revenue / 3
        $streetPreviousEps = $street.Q4Eps / 3
        $reportedPreviousRevenue = ([decimal]$reportedPanel.Revenue[0] - $reportedPanel.Revenue9M26Adjusted) / 3
        $reportedPreviousEarnings = ([decimal]$reportedPanel.Earnings[0] - $reportedPanel.ParentNI9M26) / 3
    }
    $panelValues = [ordered]@{
        'Tenet' = @{
            Sales = (RebaseAnnual $streetPreviousRevenue $street.Revenue[$p])
            Profit = (RebaseAnnual ([decimal]$street.Earnings[$j] / 12) $street.Earnings[$p])
            NativeEPS = (RebaseAnnual $streetPreviousEps $street.Eps[$p])
        }
        'SP quoted by SWS' = @{
            Sales = (RebaseAnnual $reportedPreviousRevenue $reportedPanel.Revenue[$p])
            Profit = (RebaseAnnual $reportedPreviousEarnings $reportedPanel.Earnings[$p])
        }
    }
    [decimal]$weightedRevenue = 0
    [decimal]$weightedGross = 0
    [decimal]$weightedProfit = 0
    foreach ($code in $continuing) {
        $forecast = $going[$code].Rows[$j]
        [decimal]$segmentRevenue = $forecast.Merchant + $forecast.Financial
        $weightedRevenue += $weights[$code] * $segmentRevenue
        $weightedGross += $weights[$code] * $forecast.Sales
        $weightedProfit += $weights[$code] * $forecast.NI
        ComparePrint "P$p ${code}: comparable and total revenue, net income and EPS" @($segmentRevenue,$forecast.Sales,$forecast.NI,($forecast.NI / $shares))
    }
    ComparePrint "P$p A-D weighted contribution, revenue, total rev, NI and EPS" @($weightedRevenue,$weightedGross,$weightedProfit,($weightedProfit / $shares))
    ComparePrint "P$p conditional weighted model, revenue, total rev, NI and EPS" @(($weightedRevenue / $continuingMass),($weightedGross / $continuingMass),($weightedProfit / $continuingMass),($weightedProfit / ($shares * $continuingMass)))
    $franchise = $going.A.Rows[$j]
    [decimal]$franchiseRevenue = $franchise.Merchant + $franchise.Financial
    [decimal]$franchiseMargin = $franchise.NI / $franchiseRevenue
    [decimal]$acquiredAfterTax = $franchise.AcquiredDA * (1 - $taxRate)
    if ($p -eq 1) { $acquiredAfterTax += [decimal]310 / 3 * [decimal]'.01' }
    foreach ($provider in $panelValues.Keys) {
        $v = $panelValues[$provider]
        [decimal]$gap = $v.Profit - $franchise.NI
        [decimal]$scale = ($v.Sales - $franchiseRevenue) * $franchiseMargin
        ComparePrint "P$p $provider, comparable revenue/NI/rebased EPS/gap/scale/unallocated basis plus margin" @(
            $v.Sales,$v.Profit,($v.Profit / $shares),$gap,$scale,($gap - $scale))
        if ($provider -eq 'Tenet') {
            ComparePrint "P$p illustrative issuer-style after-tax acquired amortization, residual if added, native EPS" @(
                $acquiredAfterTax,($gap-$scale-$acquiredAfterTax),$v.NativeEPS)
        }
    }
}
[decimal]$cashInterestTtm = $cashEvidence.CashInterest[0] + $cashEvidence.CashInterest[1] - $cashEvidence.CashInterest[2]
[decimal]$companyFcfTtm = $cashEvidence.CompanyFcf[0] + $cashEvidence.CompanyFcf[1] - $cashEvidence.CompanyFcf[2]
[decimal]$cashFcfTtm = $trailing.OperatingCashFlow - $trailing.CashCapex
ComparePrint 'TTM cash interest, CFO minus cash capex, company FCF, cash basis FCFF proxy after SBC, company FCF variant' @(
    $cashInterestTtm,$cashFcfTtm,$companyFcfTtm,
    ($cashFcfTtm - $trailing.SBC + $cashInterestTtm * (1 - $taxRate)),
    ($companyFcfTtm - $trailing.SBC + $cashInterestTtm * (1 - $taxRate)))

function FirmDiagnostic([decimal]$discount,[int]$years,[string]$terminalMode) {
    [decimal]$total = $weights.E * (AuditWorkout $baseRate $true).Value
    foreach ($code in $continuing) {
        $series = $going[$code]
        [decimal]$g = $series.G
        [decimal]$marginal = $series.R
        if ($terminalMode -eq 'R equals discount') { $marginal = $discount }
        if ($terminalMode -in @('Common g','Grow cash directly')) { $g = $fairMethods.FundamentalyticsGrowth }
        [decimal]$factor = 1
        [decimal]$annualPV = 0
        [decimal]$firmFlow = 0
        foreach ($year in 1..$years) {
            $row = $series.Rows[$year - 1]
            [decimal]$interestNet = $row.Interest * (1 - $taxRate)
            if ($year -eq 1) { $interestNet += $row.Interest / 12 * [decimal]'.01' }
            $firmFlow = $row.NI + $interestNet - $row.NetInv
            $factor *= 1 + $discount
            $annualPV += $firmFlow / $factor
        }
        $last = $series.Rows[$years - 1]
        [decimal]$nopat = $last.EBIT * (1 + $g) * (1 - $taxRate)
        [decimal]$continuingCash = $nopat + 20 * (1 + $g) - $nopat * $g / $marginal
        if ($terminalMode -eq 'Grow cash directly') { $continuingCash = $firmFlow * (1 + $g) }
        [decimal]$value = ($annualPV + $continuingCash / ($discount - $g) / $factor + $excess - $initialDebt - $interestPayable) / $shares
        $total += $weights[$code] * [math]::Max([decimal]0,$value)
    }
    return $total
}

function OwnerBookDiagnostic([decimal]$discount,[bool]$settleAtBook) {
    [decimal]$total = $weights.E * (AuditWorkout $baseRate $true).Value
    foreach ($code in $continuing) {
        $series = $going[$code]
        [decimal]$factor = 1
        [decimal]$cashPV = 0
        [decimal]$residualPV = 0
        [decimal]$book = $initialEquity
        foreach ($row in $series.Rows) {
            $factor *= 1 + $discount
            $cashPV += $row.Cash / $factor
            $residualPV += ($row.NI - $discount * $book) / $factor
            $book = $row.Equity
        }
        [decimal]$terminal = $series.FCFE11 / ($discount - $series.G)
        if ($settleAtBook) { $terminal = $book }
        [decimal]$equityCash = $excess + $cashPV + $terminal / $factor
        [decimal]$equityResidual = $excess + $initialEquity + $residualPV + ($terminal - $book) / $factor
        if ([math]::Abs($equityCash - $equityResidual) -gt [decimal]'.00000001') { throw "Residual income does not reconcile for $code." }
        $total += $weights[$code] * [math]::Max([decimal]0,($equityResidual / $shares))
    }
    return $total
}

function PrintStep([string]$name,[decimal]$previous,[decimal]$value) {
    ComparePrint $name @($value,($value - $previous))
}

$firm = FirmDiagnostic $baseRate 10 'Model'
PrintStep 'Operating company FCFF at run rate versus original FCFE' $newBase $firm
$msTerminal = FirmDiagnostic $baseRate 10 'R equals discount'
PrintStep 'Morningstar terminal return equals discount rate proxy' $firm $msTerminal

$fundRate = FirmDiagnostic $fairMethods.FundamentalyticsRate 10 'Model'
PrintStep 'Fundamentalytics 8.5% applied to FCFF' $firm $fundRate
$fundHorizon = FirmDiagnostic $fairMethods.FundamentalyticsRate $fairMethods.FundamentalyticsYears 'Model'
PrintStep 'Fundamentalytics five forecast years vs ten' $fundRate $fundHorizon
$fundGrowth = FirmDiagnostic $fairMethods.FundamentalyticsRate $fairMethods.FundamentalyticsYears 'Common g'
PrintStep 'Fundamentalytics common 2.5% terminal growth' $fundHorizon $fundGrowth
$fundDirect = FirmDiagnostic $fairMethods.FundamentalyticsRate $fairMethods.FundamentalyticsYears 'Grow cash directly'
PrintStep 'Fundamentalytics extrapolate fifth year firm cash flow' $fundGrowth $fundDirect

$ownerSame = OwnerBookDiagnostic $baseRate $false
PrintStep 'Excess returns presentation of the same equity forecast' $newBase $ownerSame
$simplyRate = OwnerBookDiagnostic $fairMethods.SimplyRate $false
PrintStep 'Simply Wall St 8.9% equity discount rate' $ownerSame $simplyRate
$fundResidualRate = OwnerBookDiagnostic $fairMethods.FundamentalyticsRate $false
PrintStep 'Fundamentalytics 8.5% residual-income equity rate' $ownerSame $fundResidualRate
$fundResidualEnd = OwnerBookDiagnostic $fairMethods.FundamentalyticsRate $true
PrintStep 'Fundamentalytics no excess profit after period 10 proxy' $fundResidualRate $fundResidualEnd

[decimal]$flatValueAtRunRate=0
[decimal]$flatValueAtGLSRate=0
foreach ($code in $continuing) {
    # Flat operating base proxy: normalize P1 income to maintenance equal to
    # eligible D&A, hold WC and advances flat, and add no new financing.
    $profit = $going[$code].Rows[0].NI
    $flatValueAtRunRate += $weights[$code] * (($profit / $baseRate + $excess) / $shares)
    $flatValueAtGLSRate += $weights[$code] * (($profit / $fairMethods.GLSCapRate + $excess) / $shares)
}
PrintStep 'GLS flat single-year earnings capitalization proxy' $newBase $flatValueAtRunRate
PrintStep 'GLS 10% capitalization rate applied to proxy' $flatValueAtRunRate $flatValueAtGLSRate
ComparePrint 'Unrounded corrected starting value, going concern mass, fixed shares' @($newBase,$continuingMass,$shares)


function StableBookDiagnostic([decimal]$discount,[bool]$useOpeningBook) {
    [decimal]$total = 0
    foreach ($code in $continuing) {
        $scenario = $going[$code]
        [decimal]$stableBook = $scenario.Rows[9].Equity
        [decimal]$stableReturn = $scenario.NI11 / $stableBook
        [decimal]$baseBook = $stableBook
        if ($useOpeningBook) { $baseBook = $initialEquity }
        [decimal]$capitalized = $baseBook + ($stableReturn - $discount) * $baseBook / ($discount - $scenario.G)
        $total += $weights[$code] * [math]::Max([decimal]0,(($excess + $capitalized) / $shares))
    }
    return $total
}

$simplyStable = StableBookDiagnostic $fairMethods.SimplyRate $false
PrintStep 'Simply Wall St steady-state excess returns applied immediately to model P10 book and P11 earnings' $simplyRate $simplyStable
$fundBook = StableBookDiagnostic $fairMethods.FundamentalyticsRate $true
PrintStep 'Fundamentalytics justified P/B using model opening equity and mature ROE' $fundResidualRate $fundBook
ComparePrint 'GLS disclosed 10 Cap formula ceiling using TTM CFO and no maintenance spend' @(
    ($trailing.OperatingCashFlow / $fairMethods.GLSCapRate / $shares))
ComparePrint 'Simply Wall St excess returns per share from displayed rounded inputs' @(
    ($fairMethods.SimplyStableEps - $fairMethods.SimplyRate * $fairMethods.SimplyStableBook),
    ($fairMethods.SimplyStableBook + $fairMethods.SimplyPvTerminal))

