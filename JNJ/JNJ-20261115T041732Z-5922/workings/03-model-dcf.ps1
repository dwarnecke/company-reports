# Johnson & Johnson (JNJ) model-stage DCF.
# All monetary amounts are USD millions, shares are millions, and rates are decimals.
# Historical inputs come from J&J filings; scenario inputs are evidence-based judgments
# documented in the model-stage report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known-value test.
$known = [decimal]2 + [decimal]2
if ($known -ne [decimal]4) { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal test: 2 + 2 = $known"

function D([string]$x) { return [decimal]$x }
function Pct([decimal]$x) { return [math]::Round($x * [decimal]100, 2) }
function M([decimal]$x) { return [math]::Round($x, 1) }
function PerShare2([decimal]$x) { return [math]::Round($x, 2) }

# Common constants.
$treasury10y = D '0.0515'       # U.S. Treasury, 2026-11-13.
$impliedERP = D '0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout.
$r = $treasury10y + $impliedERP
$shares = D '2446.310266'
$excessAssets = D '9377'
$legacyClaimReserves = D '9900' # $9.0bn talc PV reserve plus $0.9bn remaining opioid settlements.
$openingDebt = D '44651'
$openingEquity = D '81529'
$openingOperatingIC = $openingDebt + $openingEquity - $excessAssets
$L = $openingDebt / $openingOperatingIC
$valuationDate = [datetime]'2026-11-14'

# Period 1 is built from the 50 days after the valuation date in J&J's 14-week
# (53rd-week fiscal-year) guided Q4 and 315 days of outcome-specific fiscal 2027.
$daysQ4Future = D '50'
$daysQ4 = D '98'
$days2027 = D '315'
$daysYear = D '364'
$fy2026Guide = D '101200'
$nineMonth2026 = D '74771'
$q4Guide = $fy2026Guide - $nineMonth2026
$q4FutureRevenue = $q4Guide * $daysQ4Future / $daysQ4

# Estimated 2026 segment mix reconciles exactly to the $101.2bn company guide.
$base2026IM = D '65700'
$base2026RetainedMT = D '25800'
$base2026Ortho = D '9700'
if (($base2026IM + $base2026RetainedMT + $base2026Ortho) -ne $fy2026Guide) {
    throw '2026 segment estimates do not reconcile to guidance.'
}

# The Q4 guided component is allocated at the 2026 estimated segment mix.
$q4FutureIM = $q4FutureRevenue * $base2026IM / $fy2026Guide
$q4FutureRetainedMT = $q4FutureRevenue * $base2026RetainedMT / $fy2026Guide
$q4FutureOrtho = $q4FutureRevenue * $base2026Ortho / $fy2026Guide

# Interest rate path: current 3.68% non-current / 3.76% CP cost, then refinancing
# toward the current long Treasury environment. It is the same in every outcome.
$interestRates = @('0.042','0.045','0.047','0.049','0.050','0.051','0.052','0.052','0.052','0.052') | ForEach-Object { D $_ }

function New-Outcome(
    [string]$ID, [string]$Name, [string]$Probability, [string]$G,
    [string[]]$IMGrowth, [string[]]$MTGrowth, [string[]]$OrthoGrowth,
    [string[]]$EBITMargin, [string[]]$TaxRate, [string[]]$DAPct,
    [string[]]$CapexPct, [string[]]$WCPct, [string[]]$OtherPctFirstNine
) {
    if ($IMGrowth.Count -ne 10 -or $MTGrowth.Count -ne 10 -or $OrthoGrowth.Count -ne 10 -or
        $EBITMargin.Count -ne 10 -or $TaxRate.Count -ne 10 -or $DAPct.Count -ne 10 -or
        $CapexPct.Count -ne 10 -or $WCPct.Count -ne 10 -or $OtherPctFirstNine.Count -ne 9) {
        throw "$ID has an invalid assumption-array length."
    }
    $o = [ordered]@{
        ID=$ID; Name=$Name; Probability=D $Probability; G=D $G
        IMGrowth=@($IMGrowth | ForEach-Object { D $_ })
        MTGrowth=@($MTGrowth | ForEach-Object { D $_ })
        OrthoGrowth=@($OrthoGrowth | ForEach-Object { D $_ })
        EBITMargin=@($EBITMargin | ForEach-Object { D $_ })
        TaxRate=@($TaxRate | ForEach-Object { D $_ })
        DAPct=@($DAPct | ForEach-Object { D $_ })
        CapexPct=@($CapexPct | ForEach-Object { D $_ })
        WCPct=@($WCPct | ForEach-Object { D $_ })
        OtherPct=@($OtherPctFirstNine | ForEach-Object { D $_ })
    }
    # Set period-10/terminal reinvestment so g/reinvestment rate is exactly r.
    $terminalReinvestmentPct = $o.G / $r * $o.EBITMargin[9] * ([decimal]1 - $o.TaxRate[9])
    $terminalOtherPct = $terminalReinvestmentPct - $o.CapexPct[9] + $o.DAPct[9] - $o.WCPct[9]
    $o.OtherPct += $terminalOtherPct
    return [pscustomobject]$o
}

$outcomes = @(
    (New-Outcome 'O1' 'Launch flywheel' '0.24' '0.0300' `
        @('0.080','0.090','0.090','0.080','0.070','0.060','0.055','0.048','0.040','0.035') `
        @('0.070','0.080','0.090','0.090','0.080','0.070','0.060','0.050','0.040','0.035') `
        @('0.045','0.045','0.045','0.040','0.035','0.035','0.032','0.030','0.030','0.030') `
        @('0.300','0.305','0.310','0.315','0.315','0.312','0.309','0.305','0.300','0.295') `
        @('0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180') `
        @('0.081','0.080','0.079','0.078','0.077','0.075','0.074','0.072','0.071','0.070') `
        @('0.058','0.060','0.062','0.062','0.060','0.058','0.055','0.052','0.050','0.048') `
        @('0.008','0.008','0.008','0.007','0.007','0.006','0.006','0.005','0.005','0.005') `
        @('0.015','0.020','0.025','0.030','0.035','0.045','0.055','0.067','0.080')),
    (New-Outcome 'O2' 'Orderly handoff' '0.46' '0.0300' `
        @('0.060','0.060','0.050','0.040','0.030','0.020','0.010','0.020','0.030','0.030') `
        @('0.050','0.060','0.060','0.060','0.055','0.050','0.045','0.040','0.035','0.032') `
        @('0.035','0.035','0.035','0.033','0.032','0.030','0.030','0.030','0.030','0.030') `
        @('0.290','0.292','0.294','0.292','0.288','0.282','0.278','0.276','0.275','0.275') `
        @('0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180') `
        @('0.081','0.080','0.079','0.078','0.077','0.075','0.074','0.072','0.071','0.070') `
        @('0.055','0.056','0.057','0.057','0.055','0.053','0.051','0.049','0.048','0.047') `
        @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005') `
        @('0.015','0.020','0.025','0.030','0.035','0.045','0.055','0.067','0.078')),
    (New-Outcome 'O3' 'Patent squeeze' '0.18' '0.0250' `
        @('0.030','0.020','0.000','-0.040','-0.040','-0.020','0.000','0.010','0.020','0.025') `
        @('0.040','0.040','0.040','0.040','0.030','0.030','0.030','0.030','0.030','0.030') `
        @('0.025','0.025','0.025','0.025','0.025','0.028','0.030','0.030','0.030','0.030') `
        @('0.260','0.250','0.235','0.220','0.215','0.212','0.215','0.218','0.220','0.220') `
        @('0.190','0.190','0.190','0.190','0.190','0.190','0.190','0.190','0.190','0.190') `
        @('0.083','0.082','0.081','0.080','0.078','0.076','0.074','0.072','0.071','0.070') `
        @('0.050','0.048','0.045','0.043','0.042','0.042','0.043','0.044','0.045','0.045') `
        @('0.002','0.002','0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000') `
        @('0.010','0.010','0.015','0.020','0.025','0.035','0.045','0.055','0.065')),
    (New-Outcome 'O4' 'Device stall' '0.09' '0.0275' `
        @('0.060','0.060','0.050','0.040','0.030','0.020','0.010','0.020','0.030','0.030') `
        @('0.010','0.010','0.000','-0.010','0.000','0.010','0.020','0.025','0.030','0.030') `
        @('0.010','0.010','0.000','0.000','0.010','0.020','0.025','0.030','0.030','0.030') `
        @('0.275','0.270','0.265','0.255','0.245','0.240','0.240','0.240','0.240','0.240') `
        @('0.185','0.185','0.185','0.185','0.185','0.185','0.185','0.185','0.185','0.185') `
        @('0.082','0.081','0.080','0.079','0.078','0.077','0.075','0.074','0.073','0.072') `
        @('0.060','0.062','0.062','0.060','0.057','0.055','0.053','0.051','0.050','0.050') `
        @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005') `
        @('0.010','0.015','0.020','0.025','0.030','0.040','0.050','0.060','0.068')),
    (New-Outcome 'O5' 'Capital retreat' '0.03' '0.0200' `
        @('0.000','-0.010','-0.020','-0.020','-0.010','0.000','0.010','0.015','0.020','0.025') `
        @('0.000','-0.020','-0.020','-0.010','0.000','0.010','0.010','0.020','0.020','0.025') `
        @('-0.010','-0.020','-0.010','0.000','0.010','0.015','0.020','0.020','0.025','0.025') `
        @('0.200','0.180','0.160','0.150','0.150','0.155','0.160','0.165','0.170','0.170') `
        @('0.200','0.200','0.200','0.200','0.200','0.200','0.200','0.200','0.200','0.200') `
        @('0.080','0.078','0.075','0.072','0.070','0.068','0.067','0.066','0.065','0.065') `
        @('0.045','0.040','0.035','0.035','0.035','0.036','0.038','0.040','0.040','0.040') `
        @('0.002','0.000','-0.002','-0.002','0.000','0.000','0.000','0.000','0.000','0.000') `
        @('0.005','0.005','0.005','0.010','0.015','0.025','0.035','0.043','0.049'))
)

$probSum = [decimal]0
foreach ($o in $outcomes) { $probSum += $o.Probability }
if ($probSum -ne [decimal]1) { throw "Probabilities sum to $probSum." }

function Discount-Factor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Get-PeriodOneSegments($o) {
    $annual2027IM = $base2026IM * ([decimal]1 + $o.IMGrowth[0])
    $annual2027MT = $base2026RetainedMT * ([decimal]1 + $o.MTGrowth[0])
    $annual2027Ortho = $base2026Ortho * ([decimal]1 + $o.OrthoGrowth[0])
    return [pscustomobject]@{
        IM = $q4FutureIM + $annual2027IM * $days2027 / $daysYear
        MT = $q4FutureRetainedMT + $annual2027MT * $days2027 / $daysYear
        Ortho = $q4FutureOrtho + $annual2027Ortho * $days2027 / $daysYear
    }
}

function Build-Schedule($o, [bool]$ZeroBorrowing, [bool]$HoldPreFade) {
    $rows = @()
    $p1 = Get-PeriodOneSegments $o
    $im = [decimal]$p1.IM
    $mt = [decimal]$p1.MT
    $ortho = [decimal]$p1.Ortho
    $debt = $openingDebt
    $ic = $openingOperatingIC
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $im *= ([decimal]1 + $o.IMGrowth[$i])
            $mt *= ([decimal]1 + $o.MTGrowth[$i])
            $ortho *= ([decimal]1 + $o.OrthoGrowth[$i])
        }
        $idx = if ($HoldPreFade -and $i -gt 4) { 4 } else { $i }
        $revenue = $im + $mt + $ortho
        $openingDebtThisPeriod = $debt
        $openingICThisPeriod = $ic
        $ebit = $revenue * $o.EBITMargin[$idx]
        $interest = $openingDebtThisPeriod * $interestRates[$i]
        $pretax = $ebit - $interest
        $tax = $pretax * $o.TaxRate[$idx]
        $netIncome = $pretax - $tax
        $da = $revenue * $o.DAPct[$idx]
        $capex = $revenue * $o.CapexPct[$idx]
        $wc = $revenue * $o.WCPct[$idx]
        $other = $revenue * $o.OtherPct[$idx]
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = if ($ZeroBorrowing) { [decimal]0 } else { $L * $netInvestment }
        $ownerCF = $netIncome + $da - $capex - $wc - $other + $netBorrowing
        $debt += $netBorrowing
        $ic += $netInvestment
        $discountFactor = Discount-Factor $r ($i+1)
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            IM=$im; MT=$mt; Ortho=$ortho; Revenue=$revenue
            EBITMargin=$o.EBITMargin[$idx]; EBIT=$ebit; InterestRate=$interestRates[$i]
            Interest=$interest; Pretax=$pretax; TaxRate=$o.TaxRate[$idx]; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCF=$ownerCF; DiscountFactor=$discountFactor
            PVOwnerCF=$ownerCF/$discountFactor; OpeningDebt=$openingDebtThisPeriod; EndingDebt=$debt
            OpeningIC=$openingICThisPeriod; EndingIC=$ic; EndingOperatingEquity=$ic-$debt
        }
    }
    return ,$rows
}

function Get-Terminal($o, $rows, [bool]$ZeroBorrowing, [bool]$HoldPreFade, [decimal]$discountRate) {
    $last = $rows[9]
    $idx = if ($HoldPreFade) { 4 } else { 9 }
    $revenue = $last.Revenue * ([decimal]1 + $o.G)
    $ebit = $revenue * $o.EBITMargin[$idx]
    $nopat = $ebit * ([decimal]1 - $o.TaxRate[$idx])
    $interest = $last.EndingDebt * $interestRates[9]
    $pretax = $ebit - $interest
    $tax = $pretax * $o.TaxRate[$idx]
    $netIncome = $pretax - $tax
    $da = $revenue * $o.DAPct[$idx]
    $capex = $revenue * $o.CapexPct[$idx]
    $wc = $revenue * $o.WCPct[$idx]
    $other = $revenue * $o.OtherPct[$idx]
    $netInvestment = $capex - $da + $wc + $other
    $netBorrowing = if ($ZeroBorrowing) { [decimal]0 } else { $L * $netInvestment }
    $ownerCF = $netIncome + $da - $capex - $wc - $other + $netBorrowing
    $tv = $ownerCF / ($discountRate - $o.G)
    $reinvestmentRate = $netInvestment / $nopat
    $impliedRONIC = $o.G / $reinvestmentRate
    $priorNOPAT = $last.EBIT * ([decimal]1 - $last.TaxRate)
    $balanceSheetRONIC = ($nopat - $priorNOPAT) / $netInvestment
    return [pscustomobject]@{
        Revenue=$revenue; EBITMargin=$o.EBITMargin[$idx]; EBIT=$ebit; NOPAT=$nopat
        Interest=$interest; TaxRate=$o.TaxRate[$idx]; NetIncome=$netIncome; DA=$da; Capex=$capex
        WC=$wc; Other=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
        OwnerCF=$ownerCF; TV=$tv; ReinvestmentRate=$reinvestmentRate
        ImpliedRONIC=$impliedRONIC; BalanceSheetRONIC=$balanceSheetRONIC
    }
}

function Get-Value($o, [decimal]$discountRate, [bool]$ZeroBorrowing, [bool]$HoldPreFade) {
    $rows = Build-Schedule $o $ZeroBorrowing $HoldPreFade
    $terminal = Get-Terminal $o $rows $ZeroBorrowing $HoldPreFade $discountRate
    $pvForecast = [decimal]0
    foreach ($row in $rows) {
        $df = Discount-Factor $discountRate $row.Period
        $pvForecast += $row.OwnerCF / $df
    }
    $df10 = Discount-Factor $discountRate 10
    $pvTV = $terminal.TV / $df10
    $equityValue = $pvForecast + $pvTV + $excessAssets - $legacyClaimReserves
    return [pscustomobject]@{
        Rows=$rows; Terminal=$terminal; PVForecast=$pvForecast; PVTV=$pvTV
        EquityValueUnfloored=$equityValue; EquityValue=[math]::Max([decimal]0,$equityValue)
        PerShare=[math]::Max([decimal]0,$equityValue)/$shares
    }
}

Write-Output "Constants: Treasury=$(Pct $treasury10y)% ERP=$(Pct $impliedERP)% r=$(Pct $r)% shares=$shares excessAssets=$excessAssets legacyClaimReserves=$legacyClaimReserves openingDebt=$openingDebt openingEquity=$openingEquity openingOperatingIC=$openingOperatingIC L=$(Pct $L)%"
Write-Output "Period-1 guided Q4: FY guide=$fy2026Guide less 9M=$nineMonth2026 gives Q4=$q4Guide; future 50/98-day component=$(M $q4FutureRevenue)."

$weighted = [decimal]0
$summary = @()
foreach ($o in $outcomes) {
    $base = Get-Value $o $r $false $false
    $zero = Get-Value $o $r $true $false
    $lowRate = Get-Value $o ($r - (D '0.0100')) $false $false
    $highRate = Get-Value $o ($r + (D '0.0100')) $false $false
    $preFade = Get-Value $o $r $false $true
    $weighted += $o.Probability * $base.PerShare
    $summary += [pscustomobject]@{
        ID=$o.ID; Name=$o.Name; Probability=$o.Probability; PerShare=PerShare2 $base.PerShare
        ZeroBorrowing=PerShare2 $zero.PerShare; RateMinus100bp=PerShare2 $lowRate.PerShare
        RatePlus100bp=PerShare2 $highRate.PerShare; PreFadeRatios=PerShare2 $preFade.PerShare
        Unfloored=PerShare2 ($base.EquityValueUnfloored/$shares)
    }
    Write-Output "`n===== $($o.ID) $($o.Name) ====="
    Write-Output "Period 1 components: IM=$(M $base.Rows[0].IM), retained MT=$(M $base.Rows[0].MT), Ortho=$(M $base.Rows[0].Ortho), total=$(M $base.Rows[0].Revenue)."
    Write-Output "Segment and income schedule:"
    $base.Rows | Select-Object Period,EndDate,@{n='IM';e={M $_.IM}},@{n='RetMT';e={M $_.MT}},@{n='Ortho';e={M $_.Ortho}},@{n='Revenue';e={M $_.Revenue}},@{n='EBITMarginPct';e={Pct $_.EBITMargin}},@{n='EBIT';e={M $_.EBIT}},@{n='Interest';e={M $_.Interest}},@{n='Pretax';e={M $_.Pretax}},@{n='TaxRatePct';e={Pct $_.TaxRate}},@{n='Tax';e={M $_.Tax}},@{n='NetIncome';e={M $_.NetIncome}} | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
    Write-Output "Owner-cash bridge schedule:"
    $base.Rows | Select-Object Period,EndDate,@{n='NetIncome';e={M $_.NetIncome}},@{n='DA';e={M $_.DA}},@{n='Capex';e={M $_.Capex}},@{n='WC';e={M $_.WC}},@{n='OtherReinv';e={M $_.Other}},@{n='NetBorrowing';e={M $_.NetBorrowing}},@{n='OwnerCF';e={M $_.OwnerCF}},@{n='PVOwnerCF';e={M $_.PVOwnerCF}} | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    Write-Output "Operating balance sheet:"
    $base.Rows | Select-Object Period,EndDate,@{n='OpeningIC';e={M $_.OpeningIC}},@{n='NetInvestment';e={M $_.NetInvestment}},@{n='EndingIC';e={M $_.EndingIC}},@{n='OpeningDebt';e={M $_.OpeningDebt}},@{n='NetBorrowing';e={M $_.NetBorrowing}},@{n='EndingDebt';e={M $_.EndingDebt}},@{n='EndingOpEquity';e={M $_.EndingOperatingEquity}} | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    Write-Output "Terminal: revenue=$(M $base.Terminal.Revenue), EBIT margin=$(Pct $base.Terminal.EBITMargin)%, NOPAT=$(M $base.Terminal.NOPAT), D&A=$(M $base.Terminal.DA), capex=$(M $base.Terminal.Capex), WC=$(M $base.Terminal.WC), other=$(M $base.Terminal.Other), net investment=$(M $base.Terminal.NetInvestment), net borrowing=$(M $base.Terminal.NetBorrowing), owner CF=$(M $base.Terminal.OwnerCF), reinvestment rate=$(Pct $base.Terminal.ReinvestmentRate)%, g/RR=$(Pct $base.Terminal.ImpliedRONIC)%, BS incremental RONIC=$(Pct $base.Terminal.BalanceSheetRONIC)%."
    Write-Output "Valuation: PV forecast=$(M $base.PVForecast), PV terminal=$(M $base.PVTV), excess assets=$excessAssets, legacy claim reserves=-$legacyClaimReserves, equity=$(M $base.EquityValue), per share=$(PerShare2 $base.PerShare); zero borrowing=$(PerShare2 $zero.PerShare); r-100bp=$(PerShare2 $lowRate.PerShare); r+100bp=$(PerShare2 $highRate.PerShare); hold year-5 ratios=$(PerShare2 $preFade.PerShare)."
}

Write-Output "`nOutcome summary:"
$summary | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output "Probability-weighted scenario value per share: $(PerShare2 $weighted)"
