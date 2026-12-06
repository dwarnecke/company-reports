# USD billions except per-share values. The following inputs describe public outside
# methods and forecast panels. They do not modify the refute-stage case drivers.
$annual = [ordered]@{
    FY2026 = @{ Sales = [decimal]13.114; NI = [decimal]-2.592 }
    FY2027 = @{ Sales = [decimal]27.146; NI = [decimal]-2.008 }
    FY2028 = @{ Sales = [decimal]45.022; NI = [decimal]-0.4121 }
}
$quarters = [ordered]@{
    Q426 = @{ Sales = [decimal]4.844; NI = [decimal]-0.5379 }
    Q427 = @{ Sales = [decimal]8.422; NI = [decimal]-0.3093 }
    Q128 = @{ Sales = [decimal]9.496; NI = [decimal]-0.2269 }
    Q228 = @{ Sales = [decimal]10.520; NI = [decimal]-0.1137 }
    Q328 = @{ Sales = [decimal]11.831; NI = [decimal]0.07887 }
}
$sonde = @{
    Rate = [decimal]0.11; Horizon = 14; Return = [decimal]0.12; Shares = [decimal]0.5821
    Tax = [decimal]0.23; TaxPath = [decimal[]]@(0,0,0,0.10,0.15,0.20,0.23)
}
$vertex = @{
    Rate = [decimal]0.05; Growth = [decimal]0; Shares = [decimal]0.5515
    NetClaim = [decimal]29.750; Tax = [decimal]0.24
}
$charged = @{
    Rate = [decimal]0.13; Horizon = 9; Growth = [decimal]0.025; Return = [decimal]0.20
    Shares = [decimal]0.559; NetClaim = [decimal]43.338; WorkingCapital = [decimal]0.01
    Multiple = [decimal]12; MultipleYear = 4; EquityRate = [decimal]0.15
    DcfWeight = [decimal]0.50; EbitWeight = [decimal]0.25; NiWeight = [decimal]0.25
}
$ton = @{
    EarlyRate = [decimal]0.16; EarlyYears = 4; Shares = [decimal]0.575; Return = [decimal]0.105
    Growth = @{A = [decimal]0.04; B = [decimal]0.04; C = [decimal]0.03}
    EndingRates = @{A = [decimal]0.183; B = [decimal]0.13}
}
$dilikogluReportRate = [decimal]0.13
$dilikogluDashboardRate = [decimal]0.12
$dilikogluDashboardGrowth = [decimal]0.025

. (Join-Path $PSScriptRoot '05-refute-dcf.ps1') -Run Audit -VerifyReference | Out-Null

$checkFactor = [decimal]1
foreach ($year in 1..2) { $checkFactor *= [decimal]1.10 }
if ([decimal]121 / $checkFactor -ne [decimal]100) { throw 'Known discount test failed.' }
'Known discount test: 121 discounted twice at 10% = 100.'

$quarters.Q428 = @{}
foreach ($field in @('Sales', 'NI')) {
    $quarters.Q428[$field] = $annual.FY2028[$field] - $quarters.Q128[$field] -
        $quarters.Q228[$field] - $quarters.Q328[$field]
}
$comparisonRows = foreach ($period in 1..2) {
    $outside = @{}
    foreach ($field in @('Sales', 'NI')) {
        if ($period -eq 1) {
            $outside[$field] = $annual.FY2027[$field] + ($quarters.Q426[$field] - $quarters.Q427[$field]) / 3
        } else {
            $outside[$field] = $annual.FY2028[$field] + ($quarters.Q427[$field] - $quarters.Q428[$field]) / 3
        }
    }
    $weightedSales = [decimal]0
    $weightedNI = [decimal]0
    foreach ($caseId in $paths.Keys) {
        $row = $corrected[$caseId].Rows[$period - 1]
        $weightedSales += $row.Sales * $paths[$caseId].Probability
        $weightedNI += $row.NI * $paths[$caseId].Probability
    }
    $mode = $corrected.A.Rows[$period - 1]
    $series = @(
        @{ Name = 'Rebased consensus'; Sales = $outside.Sales; NI = $outside.NI },
        @{ Name = 'Model going-concern contribution'; Sales = $weightedSales; NI = $weightedNI },
        @{ Name = 'Model conditional on going concern'; Sales = $weightedSales / (1 - $distressWeight); NI = $weightedNI / (1 - $distressWeight) },
        @{ Name = 'Most likely outcome A'; Sales = $mode.Sales; NI = $mode.NI }
    )
    foreach ($line in $series) {
        [pscustomobject]@{ Period = $period; Series = $line.Name; Sales = $line.Sales;
            NI = $line.NI; EPS = $line.NI / $corrected.Shares }
    }
}
Write-Rows $comparisonRows @('Period', 'Series', 'Sales', 'NI', 'EPS')
'Inferred Q4 FY2028: Sales {0:F6}; NI {1:F6}' -f $quarters.Q428.Sales, $quarters.Q428.NI
$gapRows = foreach ($period in 1..2) {
    $outside = $comparisonRows | Where-Object { $_.Period -eq $period -and $_.Series -eq 'Rebased consensus' }
    $mode = $corrected.A.Rows[$period - 1]
    $gap = $outside.NI - $mode.NI
    $scaleAmount = ($outside.Sales - $mode.Sales) * $mode.NI / $mode.Sales
    [pscustomobject]@{ Period = $period; Gap = $gap; Scale = $scaleAmount; CombinedBasisMargin = $gap - $scaleAmount }
}
Write-Rows $gapRows @('Period', 'Gap', 'Scale', 'CombinedBasisMargin')

function New-DiagnosticState {
    @{
        Basis = 'Owner'; Rate = $rate; Growth = $growth; Return = $rate; Horizon = 10
        Shares = $corrected.Shares; NetClaim = $starting.Debt + $accruedInterest - $excessAssets
        TaxMode = 'Model'; Tax = $incomeTax; TaxPath = @(); UseOpeningLosses = $true
        Midyear = $false; WorkingCapital = $null; ExitMultiple = [decimal]0
        EarlyRate = $rate; EarlyYears = 0; CaseGrowth = @{}; CaseRates = @{}
    }
}

function Get-DiagnosticValue {
    param([hashtable]$State, [switch]$Trace)

    $weightedValue = [decimal]0
    $caseRawValues = @{}
    foreach ($caseId in $paths.Keys) {
        $terminalGrowth = $State.Growth
        if ($State.CaseGrowth.ContainsKey($caseId)) { $terminalGrowth = $State.CaseGrowth[$caseId] }
        $terminalRate = $State.Rate
        if ($State.CaseRates.ContainsKey($caseId)) { $terminalRate = $State.CaseRates[$caseId] }
        if ($terminalRate -le $terminalGrowth) { throw 'Perpetuity requires discount rate above growth.' }
        $result = $corrected[$caseId]
        $end = $result.Rows[[math]::Min($State.Horizon, $result.Rows.Count) - 1]
        $terminalEbit = $end.EBIT * (1 + $terminalGrowth)
        $nopat = $terminalEbit * (1 - $State.Tax)
        $reinvestment = $nopat * $terminalGrowth / $State.Return
        $terminalFlow = $nopat - $reinvestment
        $initialEquity = -$State.NetClaim
        if ($State.Basis -eq 'Owner') {
            $preTax = $terminalEbit - $result.TerminalInterest
            $terminalNI = $preTax - [math]::Max([decimal]0, $preTax) * $State.Tax
            $borrowingShare = $result.TerminalBorrowing / $result.TerminalInvestment
            $terminalFlow = $terminalNI - $reinvestment + $borrowingShare * $reinvestment
            $initialEquity = $excessAssets
        }
        $taxLedger = [ordered]@{
            OldLoss = [decimal]0; NewLoss = [decimal]0; StateLoss = [decimal]0
            Credit = $initialFederalCredit; StateCredit = $initialStateCredit; SuspendedInterest = [decimal]0
        }
        if ($State.UseOpeningLosses) {
            $taxLedger.OldLoss = $initialFederalLoss
            $taxLedger.StateLoss = $initialStateLoss
        }
        $previousSales = $fy2026Revenue
        $discountFactor = [decimal]1
        $presentValue = $initialEquity
        $bridgeFlow = $terminalFlow
        foreach ($year in 1..$State.Horizon) {
            $yearRate = $State.Rate
            if ($year -le $State.EarlyYears) { $yearRate = $State.EarlyRate }
            elseif ($State.CaseRates.ContainsKey($caseId)) {
                $progress = [decimal]($year - $State.EarlyYears) / ($State.Horizon - $State.EarlyYears)
                $yearRate = $State.EarlyRate + $progress * ($terminalRate - $State.EarlyRate)
            }
            $discountFactor *= 1 + $yearRate
            $midFactor = [decimal]1
            if ($State.Midyear) {
                foreach ($iteration in 1..12) { $midFactor = ($midFactor + (1 + $yearRate) / $midFactor) / 2 }
            }
            if ($year -gt $result.Rows.Count) {
                $cashFlow = $bridgeFlow
                $bridgeFlow *= 1 + $terminalGrowth
            } else {
                $row = $result.Rows[$year - 1]
                if ($State.Basis -eq 'Owner') {
                    $cashFlow = $row.OwnerCash
                } else {
                    $taxAmount = switch ($State.TaxMode) {
                        'Scheduled' {
                            $index = [math]::Min($year, $State.TaxPath.Count) - 1
                            [math]::Max([decimal]0,$row.EBIT) * $State.TaxPath[$index]
                        }
                        'Flat' { [math]::Max([decimal]0,$row.EBIT) * $State.Tax }
                        default { Use-CashTax $row.EBIT $row.DA 0 $row.Sales $taxLedger }
                    }
                    $netUse = $row.NetInvestment
                    if ($null -ne $State.WorkingCapital) {
                        $netUse = $netUse - $row.WCI + ($row.Sales - $previousSales) * $State.WorkingCapital
                    }
                    $cashFlow = $row.EBIT - $taxAmount - $netUse
                    $previousSales = $row.Sales
                }
            }
            $presentValue += $cashFlow * $midFactor / $discountFactor
        }
        $terminalValue = $bridgeFlow / ($terminalRate - $terminalGrowth)
        if ($State.ExitMultiple -gt 0) { $terminalValue = $end.EBIT * $State.ExitMultiple }
        $presentValue += $terminalValue / $discountFactor
        $caseRawValues[$caseId] = $presentValue / $State.Shares
        $weightedValue += $paths[$caseId].Probability * [math]::Max([decimal]0, $caseRawValues[$caseId])
    }
    # D has zero modeled common recovery. None of these overlays recomputes a new waterfall.
    if ($Trace) { return [pscustomobject]@{ Weighted = $weightedValue; RawA = $caseRawValues.A;
        RawB = $caseRawValues.B; RawC = $caseRawValues.C } }
    $weightedValue
}

function Write-Bridge {
    param([string]$Method, [System.Collections.IDictionary]$Steps)

    $diagnostic = New-DiagnosticState
    $previous = Get-DiagnosticValue $diagnostic
    if ([math]::Abs($previous - $corrected.Weighted) -gt [decimal]0.00000001) {
        throw 'Bridge did not start at the exact corrected weighted value.'
    }
    foreach ($label in $Steps.Keys) {
        foreach ($key in $Steps[$label].Keys) { $diagnostic[$key] = $Steps[$label][$key] }
        $value = Get-DiagnosticValue $diagnostic -Trace
        [pscustomobject]@{ Method = $Method; Convention = $label; Delta = $value.Weighted - $previous;
            Running = $value.Weighted; RawB = $value.RawB }
        $previous = $value.Weighted
    }
}

$bridges = @(
    Write-Bridge 'Sonde' ([ordered]@{
        'FCFF and opening net claim' = @{Basis = 'Firm'}
        '11% discount rate' = @{Rate = $sonde.Rate}
        '14 explicit annual buckets' = @{Horizon = $sonde.Horizon}
        'Midyear explicit cash' = @{Midyear = $true}
        '12% terminal new-capital return' = @{Return = $sonde.Return}
        'Published cash-tax schedule' = @{TaxMode = 'Scheduled'; TaxPath = $sonde.TaxPath; Tax = $sonde.Tax}
        '582.1m shares' = @{Shares = $sonde.Shares}
        'Principal debt basis' = @{NetClaim = $debtPrincipal + $financeLease + $fallNetDebt + $accruedInterest - $excessAssets}
        'Include restricted cash' = @{NetClaim = $debtPrincipal + $financeLease + $fallNetDebt + $accruedInterest - $excessAssets - $restricted}
        'Use September opening snapshot' = @{NetClaim = $debtPrincipal + $financeLease + $accruedInterest - ($liquid - $eqCashFloor + $private) - $restricted}
        'Remove minimum cash reserve' = @{NetClaim = $debtPrincipal + $financeLease + $accruedInterest - $liquid - $private - $restricted}
        'Omit standalone accrued interest claim' = @{NetClaim = $debtPrincipal + $financeLease - $liquid - $private - $restricted}
    })
    Write-Bridge 'VertexUno' ([ordered]@{
        'FCFF and opening net claim' = @{Basis = 'Firm'}
        '5% house discount rate' = @{Rate = $vertex.Rate}
        'No terminal growth and 20x mature CF' = @{Growth = $vertex.Growth}
        '24% terminal tax' = @{Tax = $vertex.Tax}
        'No opening loss carryforwards' = @{UseOpeningLosses = $false}
        '551.5m shares' = @{Shares = $vertex.Shares}
        'June 30 net debt snapshot' = @{NetClaim = $vertex.NetClaim}
    })
    Write-Bridge 'Morningstar' ([ordered]@{
        'Enterprise FCFF convention' = @{Basis = 'Firm'}
        'No-moat terminal return at the discount rate' = @{Return = $rate}
    })
    Write-Bridge 'Dilikoglu' ([ordered]@{
        '13% report rate only on retained owner cash flows' = @{Rate = $dilikogluReportRate}
    })
    Write-Bridge 'Dilikoglu quarterly dashboard' ([ordered]@{
        '12% dashboard rate only on retained owner cash flows' = @{Rate = $dilikogluDashboardRate}
        '2.5% dashboard terminal growth' = @{Growth = $dilikogluDashboardGrowth}
    })
    Write-Bridge 'TON618' ([ordered]@{
        'Midyear explicit cash' = @{Midyear = $true}
        '16% equity rate through P4' = @{EarlyRate = $ton.EarlyRate; EarlyYears = $ton.EarlyYears}
        'Fade to 18.3% for A and 13% for B' = @{CaseRates = $ton.EndingRates}
        '10.5% fleet hurdle as terminal new-capital return' = @{Return = $ton.Return}
        '4% growth for A and B; 3% for C' = @{CaseGrowth = $ton.Growth}
        '575m opening shares' = @{Shares = $ton.Shares}
    })
    Write-Bridge 'Charged Alpha DCF' ([ordered]@{
        'FCFF and opening net claim' = @{Basis = 'Firm'}
        '13% discount rate' = @{Rate = $charged.Rate}
        'Nine explicit annual buckets' = @{Horizon = $charged.Horizon}
        '2.5% terminal growth' = @{Growth = $charged.Growth}
        '20% terminal new-capital return' = @{Return = $charged.Return}
        '25% normalized cash tax from P1' = @{TaxMode = 'Flat'}
        'WC at 1% of incremental sales' = @{WorkingCapital = $charged.WorkingCapital}
        '559m shares' = @{Shares = $charged.Shares}
        'September 30 net debt snapshot' = @{NetClaim = $charged.NetClaim}
    })
)

$chargedDcf = $bridges[-1].Running
$enterpriseExit = New-DiagnosticState
$enterpriseExit.Basis = 'Firm'
$enterpriseExit.Rate = $charged.Rate
$enterpriseExit.Horizon = $charged.MultipleYear
$enterpriseExit.TaxMode = 'Flat'
$enterpriseExit.WorkingCapital = $charged.WorkingCapital
$enterpriseExit.ExitMultiple = $charged.Multiple
$enterpriseExit.Shares = $charged.Shares
$enterpriseExit.NetClaim = $charged.NetClaim
$enterpriseMultiple = Get-DiagnosticValue $enterpriseExit
$chargedBlend = ($charged.DcfWeight + $charged.NiWeight) * $chargedDcf + $charged.EbitWeight * $enterpriseMultiple
$bridges += [pscustomobject]@{Method = 'Charged Alpha hybrid'; Convention = 'Replace 25% DCF weight with 12x P4 enterprise EBIT';
    Delta = $chargedBlend - $chargedDcf; Running = $chargedBlend}
$earningsFactor = [decimal]1
foreach ($year in 1..$charged.MultipleYear) { $earningsFactor *= 1 + $charged.EquityRate }
$earningsMultiple = [decimal]0
foreach ($caseId in $paths.Keys) {
    $caseEarnings = $corrected[$caseId].Rows[$charged.MultipleYear - 1].NI
    $caseValue = $caseEarnings * $charged.Multiple / $earningsFactor / $charged.Shares
    $earningsMultiple += $paths[$caseId].Probability * [math]::Max([decimal]0, $caseValue)
}
$fullBlend = $chargedBlend + $charged.NiWeight * ($earningsMultiple - $chargedDcf)
$bridges += [pscustomobject]@{Method = 'Charged Alpha hybrid'; Convention = 'Replace 25% DCF weight with 12x P4 net income discounted at 15%';
    Delta = $fullBlend - $chargedBlend; Running = $fullBlend}
Write-Rows $bridges @('Method','Convention','Delta','Running')
'Last-row signed B checks:'
$bridges | Where-Object { $_.Convention -in @('Omit standalone accrued interest claim','September 30 net debt snapshot') } |
    ForEach-Object { '{0}: {1:F6}' -f $_.Method,$_.RawB }
'Charged Alpha mechanical standalone multiple legs: enterprise {0:F6}; earnings {1:F6}' -f $enterpriseMultiple,$earningsMultiple
