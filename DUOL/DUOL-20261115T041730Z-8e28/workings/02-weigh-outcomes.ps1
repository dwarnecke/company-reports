# Duolingo Stage 02 (Weigh): outcome-path arithmetic only.
# Inputs are judgments as of 2026-11-14; no discount rates, market quote, DCF, or fair value.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$TtmRevenueMillions = 1182.296
[decimal]$NormalizedTaxRate = 0.24
[decimal]$Q3AdvertisingRevenue2026 = 20.820
[decimal]$Q3AdvertisingRevenue2025 = 21.019
[decimal]$NineMonthAdvertisingRevenue2026 = 62.486
[decimal]$NineMonthAdvertisingRevenue2025 = 59.504
[decimal]$Q3IapRevenue2026 = 6.880
[decimal]$Q3IapRevenue2025 = 11.096
[decimal]$NineMonthIapRevenue2026 = 23.328
[decimal]$NineMonthIapRevenue2025 = 30.928

function Get-OwnerCashMargin {
    param(
        [decimal]$OperatingMargin,
        [decimal]$DaMargin,
        [decimal]$CapexMargin,
        [decimal]$WorkingCapitalInvestmentMargin,
        [decimal]$OtherReinvestmentMargin,
        [decimal]$NetBorrowingMargin,
        [decimal]$TaxRate
    )

    # Excess cash is to be valued separately, so interest income is excluded here.
    # Do not assume a cash tax benefit on operating losses.
    [decimal]$NormalizedNetIncomeMargin = if ($OperatingMargin -gt 0) {
        $OperatingMargin * (1 - $TaxRate)
    } else {
        $OperatingMargin
    }

    [decimal]$OwnerCashMargin = $NormalizedNetIncomeMargin + $DaMargin - $CapexMargin -
        $WorkingCapitalInvestmentMargin - $OtherReinvestmentMargin + $NetBorrowingMargin

    [pscustomobject]@{
        NormalizedNetIncomeMargin = $NormalizedNetIncomeMargin
        OwnerCashMargin = $OwnerCashMargin
    }
}

function Get-RevenuePath {
    param(
        [decimal]$StartRevenue,
        [decimal[]]$GrowthRates
    )

    [decimal]$Revenue = $StartRevenue
    $Rows = @()
    for ($Year = 1; $Year -le $GrowthRates.Count; $Year++) {
        $Revenue = $Revenue * (1 + $GrowthRates[$Year - 1])
        $Rows += [pscustomobject]@{ Year = $Year; Revenue = $Revenue }
    }
    $Rows
}

# Known-value tests required before relying on the outcome calculations.
$Known = Get-OwnerCashMargin -OperatingMargin 0.20 -DaMargin 0.02 -CapexMargin 0.03 `
    -WorkingCapitalInvestmentMargin 0.01 -OtherReinvestmentMargin 0.00 `
    -NetBorrowingMargin 0.00 -TaxRate 0.25
if ($Known.NormalizedNetIncomeMargin -ne [decimal]0.15 -or $Known.OwnerCashMargin -ne [decimal]0.13) {
    throw 'Known owner-cash bridge test failed.'
}
$KnownPath = Get-RevenuePath -StartRevenue 100 -GrowthRates @([decimal]0.10, [decimal]0.10)
if ($KnownPath[-1].Revenue -ne [decimal]121) { throw 'Known compounding test failed.' }

$Outcomes = @(
    [pscustomobject]@{
        Id = 'O1'; Name = 'Platform expansion'; Probability = [decimal]0.25
        Growth = [decimal[]]@(0.16,0.18,0.18,0.17,0.16,0.15,0.13,0.12,0.11,0.10)
        Y5 = @{ Operating=0.25; DA=0.014; Capex=0.030; WorkingCapital=-0.015; Other=0.010; Borrowing=0.000 }
        Y10 = @{ Operating=0.30; DA=0.012; Capex=0.025; WorkingCapital=-0.005; Other=0.005; Borrowing=0.000 }
    },
    [pscustomobject]@{
        Id = 'O2'; Name = 'Language flywheel'; Probability = [decimal]0.50
        Growth = [decimal[]]@(0.14,0.13,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.05)
        Y5 = @{ Operating=0.22; DA=0.013; Capex=0.027; WorkingCapital=-0.010; Other=0.004; Borrowing=0.000 }
        Y10 = @{ Operating=0.25; DA=0.012; Capex=0.024; WorkingCapital=-0.003; Other=0.002; Borrowing=0.000 }
    },
    [pscustomobject]@{
        Id = 'O3'; Name = 'Free-user ceiling'; Probability = [decimal]0.20
        Growth = [decimal[]]@(0.08,0.05,0.03,0.02,0.02,0.02,0.03,0.03,0.03,0.03)
        Y5 = @{ Operating=0.12; DA=0.015; Capex=0.025; WorkingCapital=0.005; Other=0.002; Borrowing=0.000 }
        Y10 = @{ Operating=0.14; DA=0.013; Capex=0.023; WorkingCapital=0.000; Other=0.001; Borrowing=0.000 }
    },
    [pscustomobject]@{
        Id = 'O4'; Name = 'AI displacement'; Probability = [decimal]0.05
        Growth = [decimal[]]@(0.02,-0.06,-0.10,-0.12,-0.08,-0.05,-0.03,-0.01,0.00,0.01)
        Y5 = @{ Operating=-0.08; DA=0.022; Capex=0.018; WorkingCapital=0.040; Other=0.020; Borrowing=0.000 }
        Y10 = @{ Operating=0.04; DA=0.018; Capex=0.018; WorkingCapital=0.005; Other=0.005; Borrowing=0.000 }
    }
)

[decimal]$ProbabilitySum = 0
foreach ($Outcome in $Outcomes) { $ProbabilitySum += $Outcome.Probability }
if ($ProbabilitySum -ne [decimal]1.00) { throw "Probabilities sum to $ProbabilitySum, not 1.00." }

Write-Output 'Known tests: owner-cash margin 13.00%; two years of 10% growth on 100 = 121.00 -- PASS'
Write-Output ("Probability sum: {0:P2}" -f $ProbabilitySum)
Write-Output ("Observed Q3 advertising revenue growth: {0:P2}" -f (($Q3AdvertisingRevenue2026 / $Q3AdvertisingRevenue2025) - 1))
Write-Output ("Observed 9M advertising revenue growth: {0:P2}" -f (($NineMonthAdvertisingRevenue2026 / $NineMonthAdvertisingRevenue2025) - 1))
Write-Output ("Observed Q3 IAP revenue growth: {0:P2}" -f (($Q3IapRevenue2026 / $Q3IapRevenue2025) - 1))
Write-Output ("Observed 9M IAP revenue growth: {0:P2}" -f (($NineMonthIapRevenue2026 / $NineMonthIapRevenue2025) - 1))
Write-Output 'Owner cash = normalized common net income + D&A - capex - WC investment - other reinvestment + net borrowing.'
Write-Output 'Negative WC investment is a cash source. SBC is expensed in net income and is not added back.'
Write-Output ''

foreach ($Outcome in $Outcomes) {
    $Path = Get-RevenuePath -StartRevenue $TtmRevenueMillions -GrowthRates $Outcome.Growth
    $Y5Bridge = Get-OwnerCashMargin -OperatingMargin $Outcome.Y5.Operating -DaMargin $Outcome.Y5.DA `
        -CapexMargin $Outcome.Y5.Capex -WorkingCapitalInvestmentMargin $Outcome.Y5.WorkingCapital `
        -OtherReinvestmentMargin $Outcome.Y5.Other -NetBorrowingMargin $Outcome.Y5.Borrowing `
        -TaxRate $NormalizedTaxRate
    $Y10Bridge = Get-OwnerCashMargin -OperatingMargin $Outcome.Y10.Operating -DaMargin $Outcome.Y10.DA `
        -CapexMargin $Outcome.Y10.Capex -WorkingCapitalInvestmentMargin $Outcome.Y10.WorkingCapital `
        -OtherReinvestmentMargin $Outcome.Y10.Other -NetBorrowingMargin $Outcome.Y10.Borrowing `
        -TaxRate $NormalizedTaxRate

    [decimal]$Y5Revenue = $Path[4].Revenue
    [decimal]$Y10Revenue = $Path[9].Revenue
    [decimal]$Y5OwnerCash = $Y5Revenue * $Y5Bridge.OwnerCashMargin
    [decimal]$Y10OwnerCash = $Y10Revenue * $Y10Bridge.OwnerCashMargin

    Write-Output ("{0} | {1} | probability {2:P0}" -f $Outcome.Id, $Outcome.Name, $Outcome.Probability)
    Write-Output ("  Revenue growth Y1-Y5: {0}" -f (($Outcome.Growth[0..4] | ForEach-Object { '{0:P0}' -f $_ }) -join ', '))
    Write-Output ("  Revenue growth Y6-Y10: {0}" -f (($Outcome.Growth[5..9] | ForEach-Object { '{0:P0}' -f $_ }) -join ', '))
    Write-Output ("  Y5 revenue USD {0:N3}m; operating margin {1:P1}; normalized NI margin {2:P2}; owner-cash margin {3:P2}; owner cash USD {4:N3}m" -f `
        $Y5Revenue, $Outcome.Y5.Operating, $Y5Bridge.NormalizedNetIncomeMargin, $Y5Bridge.OwnerCashMargin, $Y5OwnerCash)
    Write-Output ("  Y10 revenue USD {0:N3}m; operating margin {1:P1}; normalized NI margin {2:P2}; owner-cash margin {3:P2}; owner cash USD {4:N3}m" -f `
        $Y10Revenue, $Outcome.Y10.Operating, $Y10Bridge.NormalizedNetIncomeMargin, $Y10Bridge.OwnerCashMargin, $Y10OwnerCash)
}
