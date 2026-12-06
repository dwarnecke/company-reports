# DraftKings research-stage baseline calculations
# Valuation date: 2026-11-24
# Currency: USD millions except per-share data and share counts (millions)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs from DraftKings 2025 Form 10-K and Q3 2026 Form 10-Q.
$fy = @{
    '2025' = @{
        Revenue = [decimal]6054.525; CostOfRevenue = [decimal]3556.947; GamingTaxes = [decimal]2110.590
        SalesAndMarketing = [decimal]1379.880; OperatingIncome = [decimal]-15.817; NetIncome = [decimal]3.710
        DA = [decimal]275.488; AcquiredIntangibleAmortization = [decimal]149.3; SBC = [decimal]339.311
        PPECashCapex = [decimal]15.352; SoftwareCash = [decimal]131.154; LicenseCash = [decimal]7.956
        AcquisitionCashNet = [decimal]16.381; CapitalizedSBC = [decimal]23.5
        # Current operating WC CFO lines: reserved receivables + A/R + prepaids + A/P + user liabilities.
        # Deposits/non-current assets, leases, tax and long-term liabilities are excluded. Positive subtotal is a cash source.
        WCChangeCashEffect = ([decimal]60.688 - [decimal]57.695 - [decimal]16.423 + [decimal]132.182 - [decimal]44.452)
        AdjustedEBITDA = [decimal]619.987
    }
    '2024' = @{
        Revenue = [decimal]4767.699; CostOfRevenue = [decimal]2950.561; GamingTaxes = [decimal]1658.114
        SalesAndMarketing = [decimal]1264.920; OperatingIncome = [decimal]-608.999; NetIncome = [decimal]-507.285
        DA = [decimal]270.854; AcquiredIntangibleAmortization = [decimal]159.8; SBC = [decimal]381.367
        PPECashCapex = [decimal]10.176; SoftwareCash = [decimal]95.698; LicenseCash = [decimal]14.983
        AcquisitionCashNet = [decimal]441.487; CapitalizedSBC = [decimal]17.8
        WCChangeCashEffect = ([decimal]248.320 - [decimal]10.116 - [decimal]26.266 - [decimal]18.200 + [decimal]110.678)
        AdjustedEBITDA = [decimal]181.307
    }
    '2023' = @{
        Revenue = [decimal]3665.393; CostOfRevenue = [decimal]2292.175; GamingTaxes = [decimal]1235.272
        SalesAndMarketing = [decimal]1200.718; OperatingIncome = [decimal]-789.225; NetIncome = [decimal]-802.142
        DA = [decimal]201.920; AcquiredIntangibleAmortization = [decimal]117.3; SBC = [decimal]398.463
        PPECashCapex = [decimal]20.902; SoftwareCash = [decimal]80.378; LicenseCash = [decimal]12.105
        # Capitalized SBC was not separately disclosed for 2023; zero is a display placeholder and is not used in cash reinvestment.
        AcquisitionCashNet = [decimal]0; CapitalizedSBC = [decimal]0
        WCChangeCashEffect = (-[decimal]141.687 + [decimal]3.558 + [decimal]2.451 + [decimal]103.593 + [decimal]165.725)
        AdjustedEBITDA = [decimal]-151.035
    }
}

$ytd2026 = @{
    Revenue = [decimal]4418.374; CostOfRevenue = [decimal]2741.178; GamingTaxes = [decimal]1609.036
    SalesAndMarketing = [decimal]1329.934; OperatingIncome = [decimal]-555.456; NetIncome = [decimal]-515.260
    DA = [decimal]229.383; AcquiredIntangibleAmortization = [decimal]112.7; SBC = [decimal]233.794
    PPECashCapex = [decimal]55.431; SoftwareCash = [decimal]113.460; LicenseCash = [decimal]2.068
    AcquisitionCashNet = [decimal]0; CapitalizedSBC = [decimal]19.173
    WCChangeCashEffect = ([decimal]13.797 - [decimal]18.092 + [decimal]127.675 + [decimal]42.729)
    AdjustedEBITDA = [decimal]-34.449
}

$ytd2025 = @{
    Revenue = [decimal]4065.332; CostOfRevenue = [decimal]2482.441; GamingTaxes = [decimal]1440.781
    SalesAndMarketing = [decimal]937.237; OperatingIncome = [decimal]-167.577; NetIncome = [decimal]-132.716
    DA = [decimal]201.486; AcquiredIntangibleAmortization = [decimal]113.0; SBC = [decimal]236.020
    PPECashCapex = [decimal]11.396; SoftwareCash = [decimal]93.432; LicenseCash = [decimal]4.343
    AcquisitionCashNet = [decimal]0; CapitalizedSBC = [decimal]17.466
    WCChangeCashEffect = (-[decimal]17.673 - [decimal]25.097 + [decimal]54.988 + [decimal]42.899)
    AdjustedEBITDA = [decimal]276.785
}

# Small known calculation required as an arithmetic check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

function Get-TTM([string]$key) {
    return [decimal]$fy['2025'][$key] + [decimal]$ytd2026[$key] - [decimal]$ytd2025[$key]
}

$periods = @('TTM', '2025', '2024', '2023')
$rows = foreach ($period in $periods) {
    if ($period -eq 'TTM') {
        $revenue = Get-TTM 'Revenue'
        $opIncome = Get-TTM 'OperatingIncome'
        $netIncome = Get-TTM 'NetIncome'
        $da = Get-TTM 'DA'
        $sbc = Get-TTM 'SBC'
        $ppe = Get-TTM 'PPECashCapex'
        $wcCashEffect = Get-TTM 'WCChangeCashEffect'
        $software = Get-TTM 'SoftwareCash'
        $licenses = Get-TTM 'LicenseCash'
        $acquisitions = Get-TTM 'AcquisitionCashNet'
        $capSbc = Get-TTM 'CapitalizedSBC'
        $adjEbitda = Get-TTM 'AdjustedEBITDA'
    } else {
        $revenue = [decimal]$fy[$period].Revenue
        $opIncome = [decimal]$fy[$period].OperatingIncome
        $netIncome = [decimal]$fy[$period].NetIncome
        $da = [decimal]$fy[$period].DA
        $sbc = [decimal]$fy[$period].SBC
        $ppe = [decimal]$fy[$period].PPECashCapex
        $wcCashEffect = [decimal]$fy[$period].WCChangeCashEffect
        $software = [decimal]$fy[$period].SoftwareCash
        $licenses = [decimal]$fy[$period].LicenseCash
        $acquisitions = [decimal]$fy[$period].AcquisitionCashNet
        $capSbc = [decimal]$fy[$period].CapitalizedSBC
        $adjEbitda = [decimal]$fy[$period].AdjustedEBITDA
    }

    [pscustomobject]@{
        Period = $period
        Revenue = $revenue
        OperatingIncome = $opIncome
        NetIncome = $netIncome
        DA = $da
        PPECashCapex = $ppe
        # Positive means cash investment; negative means a cash release/source.
        WorkingCapitalInvestment = -$wcCashEffect
        SBCExpense = $sbc
        SoftwareCash = $software
        LicenseCash = $licenses
        AcquisitionCashNet = $acquisitions
        OtherReinvestmentCash = $software + $licenses + $acquisitions
        CapitalizedSBC = $capSbc
        AdjustedEBITDA = $adjEbitda
    }
}

$economicsRows = foreach ($period in $periods) {
    if ($period -eq 'TTM') {
        $revenue = Get-TTM 'Revenue'
        $costOfRevenue = Get-TTM 'CostOfRevenue'
        $gamingTaxes = Get-TTM 'GamingTaxes'
        $salesAndMarketing = Get-TTM 'SalesAndMarketing'
    } else {
        $revenue = [decimal]$fy[$period].Revenue
        $costOfRevenue = [decimal]$fy[$period].CostOfRevenue
        $gamingTaxes = [decimal]$fy[$period].GamingTaxes
        $salesAndMarketing = [decimal]$fy[$period].SalesAndMarketing
    }
    [pscustomobject]@{
        Period = $period
        GrossProfit = $revenue - $costOfRevenue
        GrossMarginPct = [decimal]::Round(([decimal]100 * ($revenue - $costOfRevenue) / $revenue), 1)
        GamingTaxPctRevenue = [decimal]::Round(([decimal]100 * $gamingTaxes / $revenue), 1)
        SalesMarketingPctRevenue = [decimal]::Round(([decimal]100 * $salesAndMarketing / $revenue), 1)
    }
}

$currentClassA = [decimal]498.291090
$grossAwards = [decimal]47.087
$convertiblePotentialShares = [decimal]9.963
$economicSharesPlusAwards = $currentClassA + $grossAwards
$maximumDisclosedPotentialShares = $economicSharesPlusAwards + $convertiblePotentialShares

$unrestrictedCash = [decimal]1100.921
$debtPrincipal = [decimal]2236.000
$netDebt = $debtPrincipal - $unrestrictedCash

Write-Output "Decimal check: 2 + 3 = $known"
Write-Output 'Baseline (USD millions):'
$rows | Select-Object Period,Revenue,OperatingIncome,NetIncome,DA,PPECashCapex,WorkingCapitalInvestment,SBCExpense,AdjustedEBITDA | Format-Table -AutoSize
Write-Output 'Other reinvestment (USD millions):'
$rows | Select-Object Period,SoftwareCash,LicenseCash,AcquisitionCashNet,OtherReinvestmentCash,CapitalizedSBC | Format-Table -AutoSize
Write-Output 'Operating economics (derived):'
$economicsRows | Format-Table -AutoSize
Write-Output 'Share bridge (millions):'
[pscustomobject]@{
    CurrentClassAEconomicShares = $currentClassA
    GrossOptionsAndRSUs = $grossAwards
    SharesPlusGrossAwards = $economicSharesPlusAwards
    ConvertiblePotentialShares = $convertiblePotentialShares
    MaximumDisclosedPotentialShares = $maximumDisclosedPotentialShares
} | Format-List
Write-Output 'Debt bridge (USD millions):'
[pscustomobject]@{
    DebtPrincipal = $debtPrincipal
    UnrestrictedCash = $unrestrictedCash
    NetDebt = $netDebt
} | Format-List
