$ErrorActionPreference = 'Stop'

# USD billions except EPS, rates and fair values. MarketScreener, Forecast
# Income Statement/Quarterly Income Statement/Items per share, read 2026-11-30.
$fiscalRevenue = 829.233d, 960.548d, 1123.790d
$fiscalIncome = 139.348d, 117.522d, 158.611d
$fiscalEPS = 12.80d, 10.67d, 14.55d
$q4Revenue = 244.981d, 283.133d, (1123.790d - 248.832d - 273.333d - 280.067d)
$q4Income = 26.062d, 33.991d, (158.611d - 37.605d - 40.750d - 43.723d)
$awsMix = 0.23d
$consensusDecemberIncomeShare = 1d / 3d
$refuteWeightedValue = 199.367691572952813d
$compareRate = 0.0934d
$peraltaRate = 0.1105d
$peraltaGrowth = 0.03d
$peraltaReturn = 0.17d
$peraltaShares = 10.929d
$peraltaOriginalRate = 0.09d
$pierceRate = 0.089d
$pierceGrowth = 0.035d
$morningstarArchivedRate = 0.083d
$morningstarArchivedPerpetuity = 20
$tonFirstRate = 0.113d
$tonStableRate = 0.099d
$tonExplicitYears = 7
$tonCentralGrowth = 0.04d
$tonDownsideGrowth = 0.03d
$tonStableTax = 0.22d

function Assert-Compare([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([math]::Abs($actual - $expected) -gt 0.0000001d) {
        throw "$label expected $expected, got $actual"
    }
}

function Convert-ToNovemberYear([decimal]$annual, [decimal]$priorDecember,
    [decimal]$currentDecember) {
    $annual + $priorDecember - $currentDecember
}

Assert-Compare (Convert-ToNovemberYear 120d 8d 10d) 118d 'Calendar splice'
$knownDiscount = 1d
for ($year = 1; $year -le 2; $year++) { $knownDiscount *= (1d / 1.1d) }
Assert-Compare (121d * $knownDiscount) 100d 'Repeated discounting'

# Load the independently rebuilt Refute assumptions and functions, without
# running its reporting/writes. Capture its original forecast for the audit.
$refutePath = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$refute = (Get-Content -Raw $refutePath) -split '(?m)^# The original calculation sheet is read only', 2
Push-Location $PSScriptRoot
try {
    $refuteDefinitions = $refute[0].Replace('$PSScriptRoot', '$compareWorkDirectory')
    $compareWorkDirectory = $PSScriptRoot
    . ([scriptblock]::Create($refuteDefinitions))
    $before = @{}
    $after = @{}
    $odds = @{}
    $saved = Import-Csv (Join-Path $PSScriptRoot '04-refute-valuations.csv')
    foreach ($entry in $saved) { $odds[$entry.ID] = [decimal]$entry.Odds }
    $odds['W6'] = $w6Probability
    $cases = 'W1', 'W2', 'W3', 'W4', 'W5'
    $beforeWeighted = 0d
    foreach ($id in $cases) {
        $before[$id] = Get-Forecast $id $compareRate 'base' $true
        $beforeWeighted += $odds[$id] * $before[$id].Value
    }
    $before['W6'] = Recover-Common $before['W5']
    $beforeWeighted += $odds['W6'] * $before['W6'].Value
    Assert-Compare $beforeWeighted $refuteWeightedValue 'Original weighted value'
    Assert-Compare (Add-Values @($odds.Values)) 1d 'Probability total'

    # Each retained share is January-November 2027. December 2027's share
    # of projected FY27 is estimated from FY26's Q4 seasonality by segment.
    $oldStore = '*(1d-$decemberStores)/'
    $oldAWS = '*(1d-$decemberAWS)/'
    $forecastSource = ${function:Get-Forecast}.ToString()
    if ([regex]::Matches($forecastSource,[regex]::Escape($oldStore)).Count -ne 2 -or
        [regex]::Matches($forecastSource,[regex]::Escape($oldAWS)).Count -ne 1) {
        throw 'Expected three FY27 retain-factor terms.'
    }
    $forecastSource = $forecastSource.Replace($oldStore, '*$decemberStores/').Replace($oldAWS, '*$decemberAWS/')
    Set-Item Function:Get-Forecast ([scriptblock]::Create($forecastSource))

    $correctedWeighted = 0d
    $corrections = foreach ($id in $cases) {
        $after[$id] = Get-Forecast $id $compareRate 'base' $true
        $correctedWeighted += $odds[$id] * $after[$id].Value
        $after[$id].Rows | Export-Csv (Join-Path $PSScriptRoot "05-compare-$id-schedule.csv") -NoTypeInformation
        [pscustomobject]@{
            ID = $id; Probability = $odds[$id]; Before = $before[$id].Value; After = $after[$id].Value
            RateMinus = (Get-Forecast $id ($compareRate - 0.01d) 'base' $true).Value
            RatePlus = (Get-Forecast $id ($compareRate + 0.01d) 'base' $true).Value
            NoNewDebt = (Get-Forecast $id $compareRate 'no debt' $true).Value
            FreezeP5 = (Get-Forecast $id $compareRate 'freeze' $true 5).Value
            ExPV = $after[$id].PV; TerminalPV = $after[$id].PVTerminal; Excess = $after[$id].Excess
            Facility = $after[$id].Facility; Unfloored = $after[$id].Unfloored
            P1AWSPrior = $before[$id].Rows[0].AWS; P1AWSCorrected = $after[$id].Rows[0].AWS
            P1Before = $before[$id].Rows[0].Revenue; P1After = $after[$id].Rows[0].Revenue
            P1EBIT = $after[$id].Rows[0].EBIT; P1CashFlow = $after[$id].Rows[0].OwnerCF
        }
    }
    $after['W6'] = Recover-Common $after['W5']
    $correctedWeighted += $odds['W6'] * $after['W6'].Value
    'CORRECTION AND SENSITIVITIES'
    $corrections | Format-Table ID,Probability,Before,After,RateMinus,RatePlus,NoNewDebt,FreezeP5 -AutoSize
    $corrections | Format-Table ID,ExPV,TerminalPV,Excess,Facility,Unfloored,P1AWSPrior,P1AWSCorrected,P1Before,P1After,P1EBIT,P1CashFlow -AutoSize
    $corrections | Export-Csv (Join-Path $PSScriptRoot '05-compare-valuations.csv') -NoTypeInformation
    "W6: original $($before['W6'].Unfloored), corrected $($after['W6'].Unfloored), floor $($after['W6'].Value), estate $($after['W6'].Estate), claims $($after['W6'].Claims)"
    $recoverySensitivities = [pscustomobject]@{
        Minus100 = (Recover-Common (Get-Forecast 'W5' ($compareRate - 0.01d) 'base' $true)).Value
        Plus100 = (Recover-Common (Get-Forecast 'W5' ($compareRate + 0.01d) 'base' $true)).Value
        NoDebt = (Recover-Common (Get-Forecast 'W5' $compareRate 'no debt' $true)).Value
        PreFade = (Recover-Common (Get-Forecast 'W5' $compareRate 'freeze' $true 5)).Value
    }
    $recoverySensitivities | Format-List
    "Weighted original $beforeWeighted, corrected $correctedWeighted, change $($correctedWeighted - $beforeWeighted)"

    $decemberRevenueShare = $decemberStores * (1d - $awsMix) + $decemberAWS * $awsMix
    'CONSENSUS, POST-CORRECTION GAPS'
    $diagnostics = for ($period = 1; $period -le 2; $period++) {
        $i = $period - 1
        $streetRevenue = Convert-ToNovemberYear $fiscalRevenue[$period] ($q4Revenue[$i] * $decemberRevenueShare) ($q4Revenue[$period] * $decemberRevenueShare)
        $streetIncome = Convert-ToNovemberYear $fiscalIncome[$period] ($q4Income[$i] * $consensusDecemberIncomeShare) ($q4Income[$period] * $consensusDecemberIncomeShare)
        $representative = $after['W1'].Rows[$i]
        $weightedRevenue = 0d
        $weightedIncome = 0d
        foreach ($id in $cases) {
            $weightedRevenue += $odds[$id] * $after[$id].Rows[$i].Revenue
            $weightedIncome += $odds[$id] * $after[$id].Rows[$i].NetIncomeToCommon
        }
        # W6 is recovery-only and its pre-event estate comes from W5. Reuse
        # W5 for the operating comparison in P1/P2 before that P3 event.
        $stressPreEvent = $after['W5'].Rows[$i]
        $weightedRevenue += $odds['W6'] * $stressPreEvent.Revenue
        $weightedIncome += $odds['W6'] * $stressPreEvent.NetIncomeToCommon
        $gap = $streetIncome - $representative.NetIncomeToCommon
        $scale = ($streetRevenue - $representative.Revenue) * ($representative.NetIncomeToCommon / $representative.Revenue)
        [pscustomobject]@{
            Period = $period; ConsensusRevenue = $streetRevenue; ConsensusIncome = $streetIncome; ConsensusEPS = $streetIncome / $shares
            WeightedRevenue = $weightedRevenue; WeightedIncome = $weightedIncome; WeightedEPS = $weightedIncome / $shares
            W1Revenue = $representative.Revenue; W1Income = $representative.NetIncomeToCommon; W1EPS = $representative.NetIncomeToCommon / $shares
            Gap = $gap; Scale = $scale; BasisAndMargin = $gap - $scale; StreetDecShare = $decemberRevenueShare
            IncomeQuarterBefore = $q4Income[$i]; IncomeQuarterAfter = $q4Income[$period]
        }
    }
    $diagnostics | Format-List

    function Measure-Bridge($convention) {
        $weighted = 0d
        foreach ($id in $cases) {
            $case = $scenarios[$id]
            $forecast = $after[$id]
            $tailGrowth = $case.Growth
            if ($null -ne $convention.Growth) { $tailGrowth = $convention.Growth }
            if ($id -in @('W3','W4','W5') -and $null -ne $convention.DownsideGrowth) {
                $tailGrowth = $convention.DownsideGrowth
            }
            $tailReturn = $case.Return
            if ($null -ne $convention.Return) { $tailReturn = $convention.Return }
            $n = $convention.Horizon
            $factor = 1d
            $pv = 0d
            $facility = 0d
            for ($p = 1; $p -le $n; $p++) {
                $periodRate = $convention.FirstRate
                if ($convention.PhasedRate -and $p -gt 2) {
                    $periodRate += ($convention.TerminalRate - $periodRate) * [decimal]($p - 2) / [decimal]($n - 2)
                }
                $factor *= (1d / (1d + $periodRate))
                $row = $forecast.Rows[$p - 1]
                $cf = $row.OwnerCF
                if ($convention.Unlevered) {
                    $cf = $row.NOPAT - $row.NetInvestment
                    if ($id -eq 'W4' -and $p -eq 3) { $cf -= $commerceCashCharge }
                }
                $pv += $cf * $factor
                if ($p -eq 2) { $facility -= $anthropicFacility[$id][0] * $factor }
                if ($p -eq 4) { $facility += $anthropicFacility[$id][1] * $factor }
            }
            $last = $forecast.Rows[$n - 1]
            $taxRate = At $case TaxRate $n
            $terminalNOPAT = $last.NOPAT
            if ($null -ne $convention.TerminalTax) {
                $taxRate = $convention.TerminalTax
                $terminalNOPAT = $last.EBIT * (1d - $taxRate)
            }
            $terminalReturn = $tailReturn
            if ($convention.Perpetuity -gt $n) {
                $fadeYears = $convention.Perpetuity - $n
                for ($j = 1; $j -le $fadeYears; $j++) {
                    $fadeReturn = $tailReturn + ($convention.TerminalRate - $tailReturn) * [decimal]$j / [decimal]$fadeYears
                    $terminalNOPAT *= (1d + $tailGrowth)
                    $factor *= (1d / (1d + $convention.TerminalRate))
                    $pv += $terminalNOPAT * (1d - $tailGrowth / $fadeReturn) * $factor
                }
                $terminalReturn = $convention.TerminalRate
            }
            $terminalNOPAT *= (1d + $tailGrowth)
            $investment = $terminalNOPAT * $tailGrowth / $terminalReturn
            $terminalFlow = $terminalNOPAT - $investment
            $netDebtBridge = 0d
            if ($convention.Unlevered) {
                $netDebtBridge = $financeDebt
            } else {
                $terminalFlow -= $last.Debt * (At $case BorrowRate $n) * (1d - $taxRate)
                $newDebt = $lev * $investment
                if ($convention.DebtGrowsWithSales) { $newDebt = $last.Debt * $tailGrowth }
                $terminalFlow += $newDebt
            }
            $equity = $pv + $terminalFlow * $factor / ($convention.TerminalRate - $tailGrowth) + $forecast.Excess + $facility - $netDebtBridge
            if ($equity -lt 0d) { $equity = 0d }
            $weighted += $odds[$id] * $equity / $convention.Shares
        }
        # Recovery value remains a separate distress proceeding in this diagnostic.
        $weighted + $odds['W6'] * $after['W6'].Value
    }

    function Write-Bridge([string]$method, $steps) {
        $settings = @{ Horizon = 10; FirstRate = $compareRate; TerminalRate = $compareRate; Shares = $shares }
        $previous = Measure-Bridge $settings
        Assert-Compare $previous $correctedWeighted "$method starting convention"
        foreach ($step in $steps) {
            foreach ($key in $step.Changes.Keys) { $settings[$key] = $step.Changes[$key] }
            $value = Measure-Bridge $settings
            [pscustomobject]@{ Method = $method; Step = $step.Name; Level = $value; Delta = $value - $previous }
            $previous = $value
        }
    }

    'DIAGNOSTIC BRIDGES'
    $basisStep = @{ Name = 'Enterprise free cash flow and opening financing claims'; Changes = @{Unlevered = $true} }
    $bridge = @(
        Write-Bridge 'Peralta' @(
            $basisStep
            @{Name = '11.05% WACC'; Changes = @{FirstRate = $peraltaRate; TerminalRate = $peraltaRate}}
            @{Name = '3% perpetual growth'; Changes = @{Growth = $peraltaGrowth}}
            @{Name = '17% return on new capital'; Changes = @{Return = $peraltaReturn}}
            @{Name = '10.929bn diluted shares'; Changes = @{Shares = $peraltaShares}}
        )
        Write-Bridge 'Peralta original edition' @(
            $basisStep
            @{Name = '9% WACC'; Changes = @{FirstRate = $peraltaOriginalRate; TerminalRate = $peraltaOriginalRate}}
            @{Name = '3% perpetual growth'; Changes = @{Growth = $peraltaGrowth}}
            @{Name = '10.929bn diluted shares'; Changes = @{Shares = $peraltaShares}}
        )
        Write-Bridge 'Morningstar archived methods' @(
            $basisStep
            @{Name = 'Archived 8.3% WACC'; Changes = @{FirstRate = $morningstarArchivedRate; TerminalRate = $morningstarArchivedRate}}
            @{Name = 'Twenty-year moat fade to WACC proxy'; Changes = @{Perpetuity = $morningstarArchivedPerpetuity}}
        )
        Write-Bridge 'Pierce Agent' @(
            $basisStep
            @{Name = '8.9% WACC'; Changes = @{FirstRate = $pierceRate; TerminalRate = $pierceRate}}
            @{Name = 'Five-year horizon'; Changes = @{Horizon = 5}}
            @{Name = '3.5% perpetual growth'; Changes = @{Growth = $pierceGrowth}}
        )
        Write-Bridge 'TON618 Capital' @(
            @{Name = '11.3% explicit cost of equity'; Changes = @{FirstRate = $tonFirstRate}}
            @{Name = '9.9% terminal cost of equity'; Changes = @{TerminalRate = $tonStableRate}}
            @{Name = 'Rate fade from year 3 onward'; Changes = @{PhasedRate = $true}}
            @{Name = 'Seven annual explicit years'; Changes = @{Horizon = $tonExplicitYears}}
            @{Name = '4% central and 3% downside perpetual growth'; Changes = @{Growth = $tonCentralGrowth; DownsideGrowth = $tonDownsideGrowth}}
            @{Name = 'Terminal net borrowing equals g times closing debt'; Changes = @{DebtGrowsWithSales = $true}}
            @{Name = '22% terminal tax rate'; Changes = @{TerminalTax = $tonStableTax}}
            @{Name = '10.929bn diluted shares'; Changes = @{Shares = $peraltaShares}}
        )
    )
    $bridge | Format-Table -AutoSize
    $bridge | Export-Csv (Join-Path $PSScriptRoot '05-compare-bridge.csv') -NoTypeInformation
} finally {
    Pop-Location
}
