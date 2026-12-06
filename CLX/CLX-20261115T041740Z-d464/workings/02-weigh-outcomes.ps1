$ErrorActionPreference = 'Stop'

# CLX Stage 02 Weigh calculations.
# All money is USD millions. Rates and margins are decimals.
# This script sizes outcome operating paths only; it does not discount cash flows
# or calculate fair values.

function Compound-Decimal {
    param(
        [decimal]$Start,
        [decimal]$Rate,
        [int]$Periods
    )
    $result = $Start
    if ($Periods -gt 0) {
        1..$Periods | ForEach-Object { $result = $result * ([decimal]1 + $Rate) }
    }
    return $result
}

function Percent-Text([decimal]$Value) {
    return ('{0:N2}%' -f ($Value * [decimal]100))
}

Write-Output 'KNOWN DECIMAL TEST'
$known = [decimal]1.5 + [decimal]2.5
Write-Output ("1.5 + 2.5 = {0} (expected 4.0)" -f $known)

# FY2026 is the last filed fiscal-year base. FY2027 outcome growth is measured
# from this base and explicitly includes each outcome's assumed GOJO contribution.
$fy2026Revenue = [decimal]6720

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Health-led Renewal'; Probability=[decimal]0.25
        FY2027Growth=[decimal]0.135; GrowthYears2To5=[decimal]0.040; GrowthYears6To10=[decimal]0.030
        EBITYear1=[decimal]0.150; EBITYear5=[decimal]0.180; EBITYear10=[decimal]0.185
    },
    [pscustomobject]@{
        ID='O2'; Name='Managed Repair'; Probability=[decimal]0.45
        FY2027Growth=[decimal]0.130; GrowthYears2To5=[decimal]0.020; GrowthYears6To10=[decimal]0.020
        EBITYear1=[decimal]0.145; EBITYear5=[decimal]0.160; EBITYear10=[decimal]0.165
    },
    [pscustomobject]@{
        ID='O3'; Name='Brand Erosion'; Probability=[decimal]0.18
        FY2027Growth=[decimal]0.115; GrowthYears2To5=[decimal]-0.005; GrowthYears6To10=[decimal]0.000
        EBITYear1=[decimal]0.130; EBITYear5=[decimal]0.130; EBITYear10=[decimal]0.125
    },
    [pscustomobject]@{
        ID='O4'; Name='Acquisition Strain'; Probability=[decimal]0.09
        FY2027Growth=[decimal]0.095; GrowthYears2To5=[decimal]-0.015; GrowthYears6To10=[decimal]0.000
        EBITYear1=[decimal]0.115; EBITYear5=[decimal]0.105; EBITYear10=[decimal]0.115
    },
    [pscustomobject]@{
        ID='O5'; Name='Financing Break'; Probability=[decimal]0.03
        FY2027Growth=[decimal]0.070; GrowthYears2To5=[decimal]-0.040; GrowthYears6To10=[decimal]-0.010
        EBITYear1=[decimal]0.090; EBITYear5=[decimal]0.040; EBITYear10=[decimal]0.080
    }
)

Write-Output "`nPROBABILITY CHECK"
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
$probabilityDelta = $probabilitySum - [decimal]1
if ($probabilityDelta -lt 0) { $probabilityDelta = -$probabilityDelta }
Write-Output ("Probability sum = {0}; absolute difference from 1 = {1}" -f $probabilitySum, $probabilityDelta)
if ($probabilityDelta -gt [decimal]0.000000001) {
    throw 'Outcome probabilities do not sum to 1 within 1e-9.'
}

Write-Output "`nCURRENT EVIDENCE CHECKS"
$ttmRevenue = [decimal]6720 + [decimal]1905 - [decimal]1429
$ttmAdjustedEBIT = [decimal]1030 + [decimal]284 - [decimal]160
$ttmInterest = [decimal]130 + [decimal]52 - [decimal]23
$proxyInterestCover = $ttmAdjustedEBIT / $ttmInterest
Write-Output ("TTM revenue = 6,720 + 1,905 - 1,429 = {0}" -f $ttmRevenue)
Write-Output ("TTM adjusted EBIT = 1,030 + 284 - 160 = {0}; margin = {1}" -f $ttmAdjustedEBIT, (Percent-Text ($ttmAdjustedEBIT / $ttmRevenue)))
Write-Output ("TTM interest = 130 + 52 - 23 = {0}; adjusted-EBIT/interest proxy = {1:N2}x" -f $ttmInterest, $proxyInterestCover)
$q1AdjustedEBIT = [decimal]284
$q1Revenue = [decimal]1905
Write-Output ("Q1 FY2027 adjusted EBIT margin = 284 / 1,905 = {0}" -f (Percent-Text ($q1AdjustedEBIT / $q1Revenue)))

Write-Output "`nREVENUE AND EBIT PATHS"
$pathResults = foreach ($outcome in $outcomes) {
    $year1Revenue = $fy2026Revenue * ([decimal]1 + $outcome.FY2027Growth)
    $year5Revenue = Compound-Decimal -Start $year1Revenue -Rate $outcome.GrowthYears2To5 -Periods 4
    $year10Revenue = Compound-Decimal -Start $year5Revenue -Rate $outcome.GrowthYears6To10 -Periods 5
    [pscustomobject]@{
        ID=$outcome.ID
        Name=$outcome.Name
        Probability=Percent-Text $outcome.Probability
        FY2027Revenue=[decimal]::Round($year1Revenue, 1)
        FY2031Revenue=[decimal]::Round($year5Revenue, 1)
        FY2036Revenue=[decimal]::Round($year10Revenue, 1)
        EBITMarginYear1=Percent-Text $outcome.EBITYear1
        EBITMarginYear5=Percent-Text $outcome.EBITYear5
        EBITMarginYear10=Percent-Text $outcome.EBITYear10
    }
}
$pathResults | Format-Table -AutoSize | Out-String | Write-Output

# Policy owner cash margin = net-income margin + D&A margin - capex margin
# - working-capital investment margin - other identified reinvestment margin
# + net-borrowing margin. SBC is not added back.
# Integration/restructuring expenses already included in net income are not
# deducted again as other reinvestment. No new acquisition is assumed.
$ownerCashInputs = @(
    [pscustomobject]@{ ID='O1'; Period='Year 1';  NetIncome=[decimal]0.090; DA=[decimal]0.035; Capex=[decimal]0.029; WC=[decimal]0.005; Other=[decimal]0.000; NetBorrowing=[decimal]-0.020 },
    [pscustomobject]@{ ID='O1'; Period='Year 5';  NetIncome=[decimal]0.123; DA=[decimal]0.031; Capex=[decimal]0.028; WC=[decimal]0.005; Other=[decimal]0.000; NetBorrowing=[decimal]-0.015 },
    [pscustomobject]@{ ID='O1'; Period='Year 10'; NetIncome=[decimal]0.132; DA=[decimal]0.030; Capex=[decimal]0.027; WC=[decimal]0.005; Other=[decimal]0.000; NetBorrowing=[decimal]0.000 },

    [pscustomobject]@{ ID='O2'; Period='Year 1';  NetIncome=[decimal]0.085; DA=[decimal]0.035; Capex=[decimal]0.030; WC=[decimal]0.007; Other=[decimal]0.000; NetBorrowing=[decimal]-0.015 },
    [pscustomobject]@{ ID='O2'; Period='Year 5';  NetIncome=[decimal]0.102; DA=[decimal]0.032; Capex=[decimal]0.030; WC=[decimal]0.004; Other=[decimal]0.000; NetBorrowing=[decimal]-0.010 },
    [pscustomobject]@{ ID='O2'; Period='Year 10'; NetIncome=[decimal]0.110; DA=[decimal]0.031; Capex=[decimal]0.029; WC=[decimal]0.004; Other=[decimal]0.000; NetBorrowing=[decimal]0.000 },

    [pscustomobject]@{ ID='O3'; Period='Year 1';  NetIncome=[decimal]0.075; DA=[decimal]0.036; Capex=[decimal]0.031; WC=[decimal]0.004; Other=[decimal]0.000; NetBorrowing=[decimal]-0.005 },
    [pscustomobject]@{ ID='O3'; Period='Year 5';  NetIncome=[decimal]0.078; DA=[decimal]0.034; Capex=[decimal]0.030; WC=[decimal]0.000; Other=[decimal]0.000; NetBorrowing=[decimal]0.000 },
    [pscustomobject]@{ ID='O3'; Period='Year 10'; NetIncome=[decimal]0.075; DA=[decimal]0.032; Capex=[decimal]0.030; WC=[decimal]0.000; Other=[decimal]0.000; NetBorrowing=[decimal]0.000 },

    [pscustomobject]@{ ID='O4'; Period='Year 1';  NetIncome=[decimal]0.060; DA=[decimal]0.040; Capex=[decimal]0.032; WC=[decimal]0.010; Other=[decimal]0.000; NetBorrowing=[decimal]0.000 },
    [pscustomobject]@{ ID='O4'; Period='Year 5';  NetIncome=[decimal]0.045; DA=[decimal]0.040; Capex=[decimal]0.030; WC=[decimal]0.005; Other=[decimal]0.000; NetBorrowing=[decimal]-0.010 },
    [pscustomobject]@{ ID='O4'; Period='Year 10'; NetIncome=[decimal]0.055; DA=[decimal]0.035; Capex=[decimal]0.030; WC=[decimal]0.003; Other=[decimal]0.000; NetBorrowing=[decimal]0.000 },

    [pscustomobject]@{ ID='O5'; Period='Year 1';  NetIncome=[decimal]0.030; DA=[decimal]0.040; Capex=[decimal]0.032; WC=[decimal]0.010; Other=[decimal]0.000; NetBorrowing=[decimal]0.000 },
    [pscustomobject]@{ ID='O5'; Period='Year 5';  NetIncome=[decimal]-0.010; DA=[decimal]0.040; Capex=[decimal]0.025; WC=[decimal]0.005; Other=[decimal]0.000; NetBorrowing=[decimal]0.000 },
    [pscustomobject]@{ ID='O5'; Period='Year 10'; NetIncome=[decimal]0.035; DA=[decimal]0.035; Capex=[decimal]0.028; WC=[decimal]0.002; Other=[decimal]0.000; NetBorrowing=[decimal]0.000 }
)

Write-Output 'OWNER CASH MARGINS UNDER THE POLICY BRIDGE'
$ownerCashResults = foreach ($row in $ownerCashInputs) {
    $preFinancing = $row.NetIncome + $row.DA - $row.Capex - $row.WC - $row.Other
    $policyOwnerCash = $preFinancing + $row.NetBorrowing
    [pscustomobject]@{
        ID=$row.ID
        Period=$row.Period
        NetIncome=Percent-Text $row.NetIncome
        DA=Percent-Text $row.DA
        Capex=Percent-Text $row.Capex
        WCInvestment=Percent-Text $row.WC
        OtherReinvestment=Percent-Text $row.Other
        PreFinancingOwnerCash=Percent-Text $preFinancing
        NetBorrowing=Percent-Text $row.NetBorrowing
        PolicyOwnerCash=Percent-Text $policyOwnerCash
    }
}
$ownerCashResults | Format-Table -AutoSize | Out-String | Write-Output

Write-Output 'NOTE: O5 is a restructuring/default mechanism. Its post-event margins describe a surviving operating business only and must not be valued as an ordinary uninterrupted going concern.'
