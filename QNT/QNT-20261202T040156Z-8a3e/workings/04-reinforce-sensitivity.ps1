$ErrorActionPreference = 'Stop'
$source = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$beforeSetup = '$controlFactor = [decimal]1'
$beforeOutput = 'Write-Output "Decimal control:'
$setupPosition = $source.IndexOf($beforeSetup)
$outputPosition = $source.IndexOf($beforeOutput)
if ($setupPosition -lt 0 -or $outputPosition -lt $setupPosition) { throw 'Model entry points were not found.' }

# Values in this table are screening judgments based on the evidence in stages 01–03.
# Their units and evidence anchors are also recorded in the stage 04 report.
$ranges = [ordered]@{
    UPostTenVolume       = [decimal[]]@(650, 1400)
    UAccessPrice         = [decimal[]]@(2.25, 5.00)
    UHardwarePrice       = [decimal[]]@(20, 35)
    USoftwarePrice       = [decimal[]]@(.75, 2.10)
    UThroughTenVolume    = [decimal[]]@(365, 600)
    UMatureMargin        = [decimal[]]@(.192, .33)
    UDevelopment         = [decimal[]]@(435, 825)
    UGrowth              = [decimal[]]@(.02, .045)
    UNewReturn           = [decimal[]]@(.11, .2282)
    RDevelopment         = [decimal[]]@(175, 435)
    CDevelopment         = [decimal[]]@(340, 625)
    PDevelopment         = [decimal[]]@(81, 251)
    RScale               = [decimal[]]@(7, 11)
    CScale               = [decimal[]]@(24, 35)
    PScale               = [decimal[]]@(140, 195)
    RSteadyGrowth        = [decimal[]]@(.02, .0375)
    CSteadyGrowth        = [decimal[]]@(.02, .04)
    PSteadyGrowth        = [decimal[]]@(.02, .0325)
    MatureMarginR        = [decimal[]]@(.035, .16)
    MatureMarginC        = [decimal[]]@(.062, .19)
    MatureMarginP        = [decimal[]]@(.04, .18)
    SharedP1Hardware     = [decimal[]]@(0, 21.6)
    SharedP1Access       = [decimal[]]@(42, 70)
    SharedP1Software     = [decimal[]]@(1.05, 6)
    SharedP1Research     = [decimal[]]@(390, 500)
    SharedP1SalesAdmin   = [decimal[]]@(135, 180)
    SharedP1Gross        = [decimal[]]@(.22, .48)
    SharedP1Sbc          = [decimal[]]@(120, 175)
    SharedP1Capex        = [decimal[]]@(85, 145)
    SharedP1DA           = [decimal[]]@(35.201, 50)
    SharedCashBridge     = [decimal[]]@(-42.11833333333333333333333333, 48.796)
    OperatingCashFloor   = [decimal[]]@(50, 175)
    ReserveSalesRatio    = [decimal[]]@(.01, .04)
    FinancingShare       = [decimal[]]@(0, .08)
    FinancingRate        = [decimal[]]@(.084, .115)
    CompanyNetWc         = [decimal[]]@(.08, .22)
    CapitalReplacement   = [decimal[]]@(5, 8)
    EarlyCapital         = [decimal[]]@(85, 220)
    UIntermediateCapital = [decimal[]]@(425, 700)
    AcquiredIntangibles  = [decimal[]]@(0, .02)
    StatutoryUSTax       = [decimal[]]@(.21, .28)
    USProfitMix          = [decimal[]]@(.6, .9)
    OpeningUKLosses      = [decimal[]]@(0, 218.184)
    EmployeeTaxMinimum   = [decimal[]]@(.233, .613)
    USLossParticipation  = [decimal[]]@(0, .25)
    CommerceFunding      = [decimal[]]@(0, 56)
    OptionCashAndShares  = [decimal[]]@(0, 1)
    WindDownAssetProceeds = [decimal[]]@(5, 70)
    WindDownClaims       = [decimal[]]@(30, 75)
}

# Research tests recorded after the ranking and before the new source search.
# N1 UPostTenVolume: raise for a replenishing, geographically distributed installed base,
# shorter acceptance cycles and renewals through more than one replacement. Lower for
# qualification bottlenecks, stalled second purchases or a persistent deployment ceiling.
# N2 UThroughTenVolume: raise for independent paying production buyers, repeat orders and
# documented rollout capacity. Lower for pilot-only access, delayed delivery or a small
# eligible buyer set after comparing against established classical workflows.
# N3 UAccessPrice: raise for recurring net multi-workload payments near or above model,
# backed by results customers value. Lower for comparable paid capacity below the assumed
# level, channel discounts, unfilled commitments or cheaper substitutes with similar output.
# N4 USoftwarePrice: raise for separately paid deployments and regular expansions at
# comparable annual prices. Lower for cheaper substitutable annual tools, bundled access,
# one-time implementation pricing or scope that has to be delivered as custom labor.
# N5 UHardwarePrice: raise for accepted repeat purchases at higher net per-system prices
# with training, service and buildings split out. Lower for accepted comparably capable
# systems priced lower, or purchase amounts that mostly consist of non-system services.

$configuration = {
    function Edit-Path {
        param($Case, [int]$First, [scriptblock]$Edit)
        $records = $scenarios[$Case].Rows -split '\r?\n'
        for ($i = $First - 2; $i -lt $records.Count; $i++) {
            $row = [decimal[]]($records[$i] -split '\s+')
            & $Edit $row ($i + 2)
            $records[$i] = $row -join ' '
        }
        $scenarios[$Case].Rows = $records -join "`n"
    }

    function Set-MatureMargin {
        param($Case, [int]$First, [int]$Last, [decimal]$Base, [decimal]$Target)
        Edit-Path $Case $First {
            param($row, $year)
            $change = ($Target - $Base) * [decimal]($year - $First + 1) / [decimal]($Last - $First + 1)
            $revenue = $row[0] * $row[1] + $row[2] * $row[3] + $row[4] * $row[5]
            $hardwareRevenue = $row[2] * $row[3]
            $accessRevenue = $row[0] * $row[1]
            # Isolate mature operating cost intensity as a recurring delivery/support cost.
            # Keep all volume, price and R&D budgets unchanged.
            if ($hardwareRevenue + $accessRevenue -gt 0 -and $Case -ne 'P') {
                $change = $change * $revenue / ($hardwareRevenue + $accessRevenue)
                $row[6] += $change
                $row[7] += $change
            } else {
                $row[8] += $change * $revenue / ($row[4] * $row[5])
            }
        }
    }

    switch ($assumption) {
        UPostTenVolume {
            Edit-Path U 11 { param($row, $year)
                # Finish the volume transition before the last two years so
                # terminal growth is approached from the same explicit rate.
                $fade = [math]::Min([decimal]1, [decimal]($year - 10) / [decimal]8)
                $multiplier = 1 + ($endpoint / [decimal]980 - 1) * $fade
                foreach ($column in 0, 2, 4) { $row[$column] *= $multiplier }
            }
        }
        { $_ -in 'UAccessPrice', 'UHardwarePrice', 'USoftwarePrice' } {
            switch ($assumption) {
                UAccessPrice   { $column = 1; $current = [decimal]4 }
                UHardwarePrice { $column = 3; $current = [decimal]24 }
                USoftwarePrice { $column = 5; $current = [decimal]1.6 }
            }
            Edit-Path U 6 { param($row, $year)
                $fade = [math]::Min([decimal]1, [decimal]($year - 5) / [decimal]5)
                $row[$column] *= 1 + ($endpoint / $current - 1) * $fade
            }
        }
        UThroughTenVolume {
            Edit-Path U 6 { param($row, $year)
                $fade = [math]::Min([decimal]1, [decimal]($year - 5) / [decimal]5)
                foreach ($column in 0, 2, 4) { $row[$column] *= 1 + ($endpoint / [decimal]480 - 1) * $fade }
            }
        }
        { $_ -in 'UDevelopment', 'RDevelopment', 'CDevelopment', 'PDevelopment' } {
            $case = $assumption.Substring(0, 1)
            $bases = @{ U = 533; R = 251; C = 495; P = 177 }
            Edit-Path $case 2 { param($row, $year)
                $fade = [math]::Max([decimal]0, [decimal](8 - $year) / [decimal]6)
                $row[9] = [math]::Max([decimal]0, $row[9] + ($endpoint - $bases[$case]) * $fade)
            }
        }
        UMatureMargin { Set-MatureMargin U 15 20 ([decimal]0.2680092316568900855851524185) $endpoint }
        MatureMarginR { Set-MatureMargin R 8 10 ([decimal].10241) $endpoint }
        MatureMarginC { Set-MatureMargin C 8 10 ([decimal].1285) $endpoint }
        MatureMarginP { Set-MatureMargin P 8 10 ([decimal].11848) $endpoint }
        { $_ -in 'RScale', 'CScale', 'PScale' } {
            $case = $assumption.Substring(0, 1)
            $bases = @{ R = 8; C = 30; P = 160 }
            Edit-Path $case 6 { param($row, $year)
                $multiplier = 1 + ($endpoint / [decimal]$bases[$case] - 1) * ($year - 5) / [decimal]5
                foreach ($column in 0, 2, 4) { $row[$column] *= $multiplier }
            }
        }
        { $_ -in 'UGrowth', 'RSteadyGrowth', 'CSteadyGrowth', 'PSteadyGrowth' } {
            $scenarios[$assumption.Substring(0, 1)].G = $endpoint
        }
        UNewReturn { $protectedReturn = $endpoint }
        SharedP1Hardware { $fy27.Hardware = $endpoint }
        SharedP1Access { $fy27.Access = $endpoint }
        SharedP1Software { $fy27.Software = $endpoint }
        SharedP1Research { $fy27.RD = $endpoint }
        SharedP1SalesAdmin {
            $fy27.Sales = $endpoint * [decimal]66 / [decimal]154
            $fy27.GA = $endpoint * [decimal]88 / [decimal]154
        }
        SharedP1Gross {
            $p1Margins = [decimal[]]@($endpoint, ($endpoint - [decimal].06), ($endpoint + [decimal].29))
        }
        SharedP1Sbc {
            $fy27.RD += $endpoint - $fy27.SBC
            $fy27.SBC = $endpoint
        }
        SharedP1Capex { $fy27.Capex = $endpoint }
        SharedP1DA { $fy27.DA = $endpoint }
        SharedCashBridge { $preDateExtraCashUse = $endpoint }
        OperatingCashFloor { $cashReserve = $endpoint }
        ReserveSalesRatio { $cashToSales = $endpoint }
        FinancingRate { $refinancingRate = $endpoint }
        CompanyNetWc {
            $p1WcRatio = $endpoint
            foreach ($case in $scenarios.Keys) {
                Edit-Path $case 2 { param($row, $year) $row[15] = [math]::Max([decimal]0, $row[15] + $endpoint - [decimal].15) }
            }
        }
        CapitalReplacement {
            foreach ($case in $scenarios.Keys) {
                Edit-Path $case 6 { param($row, $year)
                    $row[14] *= [decimal]6 / $endpoint
                    $row[13] = [math]::Max([decimal]0, $row[13] + $row[14] * (1 - $endpoint / [decimal]6))
                }
            }
        }
        EarlyCapital {
            foreach ($case in 'U', 'C') {
                Edit-Path $case 2 { param($row, $year)
                    $fade = [math]::Max([decimal]0, [decimal](7 - $year) / [decimal]5)
                    $row[13] += ($endpoint - [decimal]167) * $fade
                }
            }
        }
        UIntermediateCapital {
            Edit-Path U 7 { param($row, $year)
                $fade = [math]::Max([decimal]0, 1 - [decimal]([math]::Abs($year - 10)) / [decimal]4)
                $row[13] += ($endpoint - [decimal]526) * $fade
            }
        }
        AcquiredIntangibles {
            foreach ($case in $scenarios.Keys) {
                Edit-Path $case 2 { param($row, $year) $row[16] += $endpoint }
            }
        }
        StatutoryUSTax { $usTax = $endpoint }
        USProfitMix { $usProfitShare = $endpoint }
        OpeningUKLosses { $openingUkNol = $endpoint }
        EmployeeTaxMinimum { $minimumTax = $endpoint }
        USLossParticipation { $usLossCapture = $endpoint }
        WindDownAssetProceeds { $failure.Proceeds = $endpoint }
        WindDownClaims { $failure.PriorityAndCosts = $endpoint }
        { $_ -in 'Base', 'FinancingShare', 'CommerceFunding', 'OptionCashAndShares' } { }
        default { throw "Unknown assumption $assumption." }
    }
}

$resultsProgram = {
    if ($assumption -eq 'FinancingShare') { $leverage = $endpoint }
    if ($assumption -eq 'CommerceFunding') {
        $excessCash += $endpoint / (1 + $rate)
        $shares += [decimal]1.326936 * $endpoint / [decimal]56
    }
    if ($assumption -eq 'OptionCashAndShares' -and $endpoint -eq 1) {
        $excessCash += [decimal]7.36746
    }
    $cases = [ordered]@{}
    $weighted = [decimal]0
    foreach ($case in $scenarios.Keys) {
        $valuation = Get-Valuation $case $rate $leverage
        $cases[$case] = $valuation
        $weighted += $scenarios[$case].Probability * $valuation.Value
    }
    $residual = $failure.Cash + $failure.Proceeds - $failure.Financing - $failure.PriorityAndCosts
    $factor = [decimal]1
    foreach ($year in 1..$failure.Year) { $factor *= 1 + $rate }
    $failureValue = [math]::Max([decimal]0, $residual / $factor / $shares)
    $weighted += $failure.Probability * $failureValue
    [pscustomobject]@{ Weighted = $weighted; Cases = $cases; Failure = $failureValue }
}

$workingModel = $source.Substring(0, $setupPosition) + "`n. `$configuration`n" +
    $source.Substring($setupPosition, $outputPosition - $setupPosition) + "`n. `$resultsProgram`n"
$runModel = [scriptblock]::Create($workingModel)
$assumption = 'Base'
$base = & $runModel
if ([math]::Abs([decimal]($base.Weighted - [decimal]3.9597406218714270335569200679)) -gt [decimal]0.00000001) {
    throw 'Stage 03 baseline no longer reconciles.'
}

$summary = foreach ($assumption in $ranges.Keys) {
    $endpoint = $ranges[$assumption][0]
    $low = & $runModel
    $endpoint = $ranges[$assumption][1]
    $high = & $runModel
    [pscustomobject]@{
        Assumption = $assumption; Low = $ranges[$assumption][0]; High = $ranges[$assumption][1]
        AtLow = $low.Weighted; AtHigh = $high.Weighted
        Span = [math]::Abs([decimal]($high.Weighted - $low.Weighted))
    }
}
Write-Output ('Stage 03 control {0:F6}' -f $base.Weighted)
foreach ($row in $summary | Sort-Object Span -Descending) {
    Write-Output ('{0} | {1} | {2} | {3:F6} | {4:F6} | {5:F6}' -f $row.Assumption, $row.Low,
        $row.High, $row.AtLow, $row.AtHigh, $row.Span)
}

$euroToDollar = [decimal]1.0907
Write-Output ('Contract checks USDm | Q Alliance per year {0:F4} | Euro-Q-Exa two-system total {1:F4} | Euro-Q-Exa simple average {2:F4} | Lucy package {3:F4}' -f
    ([decimal]10 * $euroToDollar / 5), ([decimal]25 * $euroToDollar), ([decimal]25 * $euroToDollar / 2), ([decimal]8.5 * $euroToDollar))
Write-Output ('Revised figures | none | Weighted {0:F6}' -f $base.Weighted)
