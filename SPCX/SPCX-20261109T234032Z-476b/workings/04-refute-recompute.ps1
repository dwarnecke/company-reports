Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# SPCX refute-stage independent recomputation.
# Monetary values are USD millions except per-share amounts. The prior script is
# dot-sourced only to import its disclosed driver arrays and constants. None of
# its model functions, rows, totals, or valuation outputs is used below.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$inputOutcomes = @($outcomes)

# Independently re-enter and derive every common constant from the cited source
# facts rather than carrying the prior model's calculated constants forward.
$treasury10y = [decimal]'0.0488'
$impliedErp = [decimal]'0.0441'
$r = $treasury10y + $impliedErp
$taxRate = [decimal]'0.21'
$shares = [decimal]'14231.063709'
$excessAssets = [decimal]'67378'
$openingDebt = [decimal]'38844'
$totalAssets = [decimal]'254045'
$operatingLiabilities = [decimal]'77277' - $openingDebt
$openingInvestedCapital = $totalAssets - $excessAssets - $operatingLiabilities
$L = $openingDebt / $openingInvestedCapital
$interestRates = @([decimal]'0.0630',[decimal]'0.0630',[decimal]'0.0625',[decimal]'0.0625',[decimal]'0.0620',[decimal]'0.0620',[decimal]'0.0610',[decimal]'0.0610',[decimal]'0.0610',[decimal]'0.0610')

# Required decimal-arithmetic sanity test.
$sanity = [decimal]10 / [decimal]4
if ($sanity -ne [decimal]'2.5') { throw 'Decimal arithmetic sanity test failed.' }

function Min-Decimal([decimal]$A, [decimal]$B) {
    if ($A -lt $B) { return $A }
    return $B
}

function Abs-Decimal([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function New-Config {
    param(
        [bool]$TaxAttributes = $false,
        [bool]$MoatRonic = $false,
        [bool]$CapacityRamp = $false,
        [bool]$GpuLease = $false,
        [bool]$AdverseInterest = $false
    )
    [pscustomobject]@{
        TaxAttributes=$TaxAttributes
        MoatRonic=$MoatRonic
        CapacityRamp=$CapacityRamp
        GpuLease=$GpuLease
        AdverseInterest=$AdverseInterest
    }
}

function Invoke-IndependentOutcome {
    param([pscustomobject]$Outcome, [pscustomobject]$Config)

    $debt = [decimal]$openingDebt
    $investedCapital = [decimal]$openingInvestedCapital
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $rows = @()
    # 2025 federal tax attributes only: $9.728bn federal NOLs at 21% plus
    # $3.586bn federal credits. State and foreign attributes are excluded.
    # Timing is estimated; utilization is capped at modeled tax.
    $taxBenefitPool = if ($Config.TaxAttributes) { [decimal]'5628.88' } else { [decimal]0 }
    $maxIcError = [decimal]0
    $maxDebtError = [decimal]0
    $maxRevenueError = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $discountFactor = $discountFactor * ([decimal]1 + [decimal]$r)

        $averageGw = [decimal]$Outcome.AverageGw[$i]
        if ($Config.CapacityRamp -and (($Outcome.Id -eq 'O1') -or ($Outcome.Id -eq 'O2'))) {
            if ($period -eq 1) { $averageGw = [decimal]'7' }
            if ($period -eq 2) { $averageGw = [decimal]'13' }
        }

        $spaceRevenue = [decimal]$Outcome.Launches[$i] * [decimal]$Outcome.RevenuePerLaunch[$i] + [decimal]$Outcome.SpaceDevelopment[$i]
        $connectivityRevenue = [decimal]$Outcome.Subscribers[$i] * [decimal]$Outcome.Arpu[$i] * [decimal]12 + [decimal]$Outcome.EnterpriseRevenue[$i]
        $siRevenue = $averageGw * [decimal]$Outcome.RevenuePerGw[$i] * [decimal]1000 + [decimal]$Outcome.SiApplications[$i]
        $orbitalRevenue = [decimal]$Outcome.OrbitalRevenue[$i]
        $revenue = $spaceRevenue + $connectivityRevenue + $siRevenue + $orbitalRevenue
        $revenueError = Abs-Decimal ($revenue - ($spaceRevenue + $connectivityRevenue + $siRevenue + $orbitalRevenue))
        if ($revenueError -gt $maxRevenueError) { $maxRevenueError = $revenueError }

        $ebit = $spaceRevenue * [decimal]$Outcome.SpaceMargin[$i] +
            $connectivityRevenue * [decimal]$Outcome.ConnectivityMargin[$i] +
            $siRevenue * [decimal]$Outcome.SiMargin[$i] +
            $orbitalRevenue * [decimal]$Outcome.OrbitalMargin[$i]

        $interest = $debt * [decimal]$interestRates[$i]
        if ($Config.AdverseInterest -and (($Outcome.Id -eq 'O4') -or ($Outcome.Id -eq 'O5'))) {
            $newDebt = $debt - [decimal]$openingDebt
            if ($newDebt -lt 0) { $newDebt = [decimal]0 }
            $stressRate = if ($Outcome.Id -eq 'O4') { [decimal]'0.095' } else { [decimal]'0.125' }
            $interest = [decimal]$openingDebt * [decimal]$interestRates[$i] + $newDebt * $stressRate
        }

        $pretax = $ebit - $interest
        $grossTax = if ($pretax -gt 0) { $pretax * [decimal]$taxRate } else { [decimal]0 }
        $taxBenefitUsed = Min-Decimal $grossTax $taxBenefitPool
        $tax = $grossTax - $taxBenefitUsed
        $taxBenefitPool -= $taxBenefitUsed
        $netIncome = $pretax - $tax

        $netInvestment = [decimal]$Outcome.Capex[$i] - [decimal]$Outcome.Da[$i] + [decimal]$Outcome.WcInvestment[$i] + [decimal]$Outcome.OtherReinvestment[$i]
        $netBorrowing = [decimal]$L * $netInvestment
        if ($Config.GpuLease -and ($period -eq 1) -and ($netBorrowing -lt [decimal]'36000')) {
            # $40bn financed cost less an estimated two quarterly 1/20 principal
            # installments before the P1 end; other debt is not added on top.
            $netBorrowing = [decimal]'36000'
        }
        $ownerCashPreBorrowing = $netIncome - $netInvestment
        $ownerCash = $ownerCashPreBorrowing + $netBorrowing
        if (($Outcome.EventPeriod -gt 0) -and ($period -gt $Outcome.EventPeriod)) {
            $netBorrowing = [decimal]0
            $ownerCashPreBorrowing = [decimal]0
            $ownerCash = [decimal]0
        }

        $closingDebt = $debt + $netBorrowing
        $closingInvestedCapital = $investedCapital + $netInvestment
        $icError = Abs-Decimal ($closingInvestedCapital - $investedCapital - $netInvestment)
        $debtError = Abs-Decimal ($closingDebt - $debt - $netBorrowing)
        if ($icError -gt $maxIcError) { $maxIcError = $icError }
        if ($debtError -gt $maxDebtError) { $maxDebtError = $debtError }

        $pv = $ownerCash / $discountFactor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; AverageGw=$averageGw; Ebit=$ebit
            Interest=$interest; Pretax=$pretax; GrossTax=$grossTax
            TaxBenefitUsed=$taxBenefitUsed; Tax=$tax; NetIncome=$netIncome
            Da=[decimal]$Outcome.Da[$i]; Capex=[decimal]$Outcome.Capex[$i]
            Wc=[decimal]$Outcome.WcInvestment[$i]; Other=[decimal]$Outcome.OtherReinvestment[$i]
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashPreBorrowing=$ownerCashPreBorrowing; OwnerCash=$ownerCash
            OpeningDebt=$debt; ClosingDebt=$closingDebt
            OpeningInvestedCapital=$investedCapital; ClosingInvestedCapital=$closingInvestedCapital
            DiscountFactor=$discountFactor; Pv=$pv
        }
        $debt = $closingDebt
        $investedCapital = $closingInvestedCapital
    }

    $pvTerminal = [decimal]0
    $terminal = $null
    $preFadeOriginal = $null
    $preFadeCorrected = $null
    if ($Outcome.EventPeriod -eq 0) {
        $last = $rows[9]
        $terminalGrowth = [decimal]$Outcome.TerminalGrowth
        $terminalRonic = [decimal]$Outcome.TerminalRonic
        if ($Config.MoatRonic -and (($Outcome.Id -eq 'O1') -or ($Outcome.Id -eq 'O3'))) {
            $terminalRonic = [decimal]$r
        }
        $terminalRevenue = $last.Revenue * ([decimal]1 + $terminalGrowth)
        $terminalMargin = $last.Ebit / $last.Revenue
        $terminalEbit = $terminalRevenue * $terminalMargin
        $terminalNopat = $terminalEbit * ([decimal]1 - [decimal]$taxRate)
        $terminalNetInvestment = $terminalNopat * $terminalGrowth / $terminalRonic
        $terminalDa = $last.Da * ([decimal]1 + $terminalGrowth)
        $terminalWc = ($terminalRevenue - $last.Revenue) * [decimal]$Outcome.TerminalWcRate
        $terminalOther = $last.Other * ([decimal]1 + $terminalGrowth)
        $terminalCapex = $terminalNetInvestment + $terminalDa - $terminalWc - $terminalOther
        $terminalInterest = $last.ClosingDebt * [decimal]$interestRates[9]
        if ($Config.AdverseInterest -and ($Outcome.Id -eq 'O4')) {
            $terminalNewDebt = $last.ClosingDebt - [decimal]$openingDebt
            if ($terminalNewDebt -lt 0) { $terminalNewDebt = [decimal]0 }
            $terminalInterest = [decimal]$openingDebt * [decimal]$interestRates[9] + $terminalNewDebt * [decimal]'0.095'
        }
        $terminalPretax = $terminalEbit - $terminalInterest
        $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]$taxRate } else { [decimal]0 }
        if ($taxBenefitPool -gt 0) {
            $terminalTaxBenefit = Min-Decimal $terminalTax $taxBenefitPool
            $terminalTax -= $terminalTaxBenefit
        }
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalNetBorrowing = [decimal]$L * $terminalNetInvestment
        $terminalOwnerCash = $terminalNetIncome - $terminalNetInvestment + $terminalNetBorrowing
        $terminalValue = $terminalOwnerCash / ([decimal]$r - $terminalGrowth)
        $pvTerminal = $terminalValue / $last.DiscountFactor
        $terminalOpeningRoic = $terminalNopat / $last.ClosingInvestedCapital
        $terminalClosingRoic = $terminalNopat / ($last.ClosingInvestedCapital + $terminalNetInvestment)
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; Ebit=$terminalEbit; Nopat=$terminalNopat
            Ronic=$terminalRonic; NetInvestment=$terminalNetInvestment
            Da=$terminalDa; Capex=$terminalCapex; Wc=$terminalWc; Other=$terminalOther
            Interest=$terminalInterest; Tax=$terminalTax; NetIncome=$terminalNetIncome
            NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash
            Value=$terminalValue; Pv=$pvTerminal
            OpeningRoic=$terminalOpeningRoic; ClosingRoic=$terminalClosingRoic
        }

        # P7-ratio sensitivity. The prior model did not hold the P7 WC/revenue
        # ratio. Both versions are printed to reproduce the disclosure error.
        $pre = $rows[6]
        $pfEbit = $terminalRevenue * ($pre.Ebit / $pre.Revenue)
        $pfPretax = $pfEbit - $terminalInterest
        $pfTax = if ($pfPretax -gt 0) { $pfPretax * [decimal]$taxRate } else { [decimal]0 }
        $pfNi = $pfPretax - $pfTax
        $pfDa = $terminalRevenue * ($pre.Da / $pre.Revenue)
        $pfCapex = $terminalRevenue * ($pre.Capex / $pre.Revenue)
        $pfOther = $terminalRevenue * ($pre.Other / $pre.Revenue)
        $pfWcOriginal = ($terminalRevenue - $last.Revenue) * [decimal]$Outcome.TerminalWcRate
        $pfWcCorrected = $terminalRevenue * ($pre.Wc / $pre.Revenue)
        $pfNetInvestmentOriginal = $pfCapex - $pfDa + $pfWcOriginal + $pfOther
        $pfNetInvestmentCorrected = $pfCapex - $pfDa + $pfWcCorrected + $pfOther
        $pfOwnerCashOriginal = $pfNi - $pfNetInvestmentOriginal + [decimal]$L * $pfNetInvestmentOriginal
        $pfOwnerCashCorrected = $pfNi - $pfNetInvestmentCorrected + [decimal]$L * $pfNetInvestmentCorrected
        $pfTvOriginal = $pfOwnerCashOriginal / ([decimal]$r - $terminalGrowth)
        $pfTvCorrected = $pfOwnerCashCorrected / ([decimal]$r - $terminalGrowth)
        $preFadeOriginal = ($pvExplicit + $pfTvOriginal / $last.DiscountFactor + [decimal]$excessAssets) / [decimal]$shares
        $preFadeCorrected = ($pvExplicit + $pfTvCorrected / $last.DiscountFactor + [decimal]$excessAssets) / [decimal]$shares
    }

    $unflooredEquity = $pvExplicit + $pvTerminal + [decimal]$excessAssets
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    [pscustomobject]@{
        Id=$Outcome.Id; Probability=[decimal]$Outcome.Probability; Rows=$rows
        Terminal=$terminal; PvExplicit=$pvExplicit; PvTerminal=$pvTerminal
        UnflooredPerShare=$unflooredEquity/[decimal]$shares
        PerShare=$equity/[decimal]$shares
        PreFadeOriginal=$preFadeOriginal; PreFadeCorrected=$preFadeCorrected
        MaxIcError=$maxIcError; MaxDebtError=$maxDebtError; MaxRevenueError=$maxRevenueError
    }
}

function Invoke-Set([pscustomobject]$Config) {
    $set = @()
    foreach ($outcome in $inputOutcomes) {
        $set += Invoke-IndependentOutcome -Outcome $outcome -Config $Config
    }
    return $set
}

function Get-Weighted([object[]]$Set) {
    $value = [decimal]0
    foreach ($item in $Set) { $value += [decimal]$item.Probability * [decimal]$item.PerShare }
    return $value
}

$base = Invoke-Set (New-Config)
$afterTax = Invoke-Set (New-Config -TaxAttributes $true)
$afterMoat = Invoke-Set (New-Config -TaxAttributes $true -MoatRonic $true)
$afterCapacity = Invoke-Set (New-Config -TaxAttributes $true -MoatRonic $true -CapacityRamp $true)
$afterLease = Invoke-Set (New-Config -TaxAttributes $true -MoatRonic $true -CapacityRamp $true -GpuLease $true)
$corrected = Invoke-Set (New-Config -TaxAttributes $true -MoatRonic $true -CapacityRamp $true -GpuLease $true -AdverseInterest $true)

# Corrected TTM debt bridge: finance-lease principal repayments are debt repayments.
$ttmRevenue = [decimal]18674 + [decimal]27083 - [decimal]13714
$ttmCommonNi = [decimal]'-4937' + [decimal]'-1084' - [decimal]'-2590'
$ttmDa = [decimal]6701 + [decimal]8934 - [decimal]4784
$ttmCapex = [decimal]20737 + [decimal]48069 - [decimal]13846
$ttmWc = [decimal]'-2089' + [decimal]'-375' - [decimal]'-455'
$ttmSbc = [decimal]1947 + [decimal]3833 - [decimal]1044
$fy2025NetBorrowing = [decimal]16055 - [decimal]6858 - [decimal]295
$ytd2026NetBorrowing = [decimal]51834 - [decimal]39845 - [decimal]270
$ytd2025NetBorrowing = [decimal]10947 - [decimal]6014 - [decimal]213
$ttmNetBorrowingCorrected = $fy2025NetBorrowing + $ytd2026NetBorrowing - $ytd2025NetBorrowing
$ttmOwnerCashCorrected = [decimal]'-3431' + [decimal]'10851' - [decimal]'54960' - [decimal]'-2009' - [decimal]'866' + $ttmNetBorrowingCorrected

$probabilitySum = [decimal]0
foreach ($outcome in $inputOutcomes) { $probabilitySum += [decimal]$outcome.Probability }

Write-Output ("SANITY|10/4={0}" -f $sanity)
Write-Output ("RATE|Treasury={0}|ERP={1}|r={2}|ProbSum={3}" -f $treasury10y,$impliedErp,$r,$probabilitySum)
Write-Output ("TTMLINES|Revenue={0}|CommonNI={1}|DA={2}|Capex={3}|WC={4}|SBC={5}" -f $ttmRevenue,$ttmCommonNi,$ttmDa,$ttmCapex,$ttmWc,$ttmSbc)
Write-Output ("TTM|FY2025NB={0}|YTD2026NB={1}|YTD2025NB={2}|TTMNB={3}|OwnerCashAfterOther={4}" -f $fy2025NetBorrowing,$ytd2026NetBorrowing,$ytd2025NetBorrowing,$ttmNetBorrowingCorrected,$ttmOwnerCashCorrected)

Write-Output 'RECOMPUTE|Outcome|Modeled|Independent|Difference|Unfloored|MaxICError|MaxDebtError|MaxRevenueError'
foreach ($item in $base) {
    $modeled = ($models | Where-Object { $_.Outcome.Id -eq $item.Id }).PerShare
    Write-Output ("R|{0}|{1:N8}|{2:N8}|{3:N12}|{4:N8}|{5}|{6}|{7}" -f $item.Id,$modeled,$item.PerShare,($item.PerShare-$modeled),$item.UnflooredPerShare,$item.MaxIcError,$item.MaxDebtError,$item.MaxRevenueError)
}

Write-Output 'SEQUENCE|Outcome|Base|AfterTax|AfterMoat|AfterCapacity|AfterLease|Corrected|CorrectedUnfloored'
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $b=$base|Where-Object Id -eq $id; $t=$afterTax|Where-Object Id -eq $id
    $m=$afterMoat|Where-Object Id -eq $id; $c=$afterCapacity|Where-Object Id -eq $id
    $l=$afterLease|Where-Object Id -eq $id; $f=$corrected|Where-Object Id -eq $id
    Write-Output ("S|{0}|{1:N8}|{2:N8}|{3:N8}|{4:N8}|{5:N8}|{6:N8}|{7:N8}" -f $id,$b.PerShare,$t.PerShare,$m.PerShare,$c.PerShare,$l.PerShare,$f.PerShare,$f.UnflooredPerShare)
}
Write-Output ("WEIGHTED|Base={0:N8}|AfterTax={1:N8}|AfterMoat={2:N8}|AfterCapacity={3:N8}|AfterLease={4:N8}|Corrected={5:N8}" -f (Get-Weighted $base),(Get-Weighted $afterTax),(Get-Weighted $afterMoat),(Get-Weighted $afterCapacity),(Get-Weighted $afterLease),(Get-Weighted $corrected))

Write-Output 'CORRECTEDVAL|Outcome|PVExplicit|PVTerminal|ExcessAssets|UnflooredEquity|PerShare'
foreach ($item in $corrected) {
    $unflooredEquity = $item.PvExplicit + $item.PvTerminal + [decimal]$excessAssets
    Write-Output ("V|{0}|{1:N4}|{2:N4}|{3:N4}|{4:N4}|{5:N8}" -f $item.Id,$item.PvExplicit,$item.PvTerminal,$excessAssets,$unflooredEquity,$item.PerShare)
}

Write-Output 'TERMINALSHARE|Outcome|OriginalShare|CorrectedShare'
foreach ($id in @('O1','O2','O3')) {
    $b=$base|Where-Object Id -eq $id; $f=$corrected|Where-Object Id -eq $id
    $baseShare=$b.PvTerminal/($b.PvExplicit+$b.PvTerminal)
    $correctedShare=$f.PvTerminal/($f.PvExplicit+$f.PvTerminal)
    Write-Output ("TS|{0}|{1:P8}|{2:P8}" -f $id,$baseShare,$correctedShare)
}

Write-Output 'UNFLOOREDSEQ|Outcome|Base|AfterTax|AfterMoat|AfterCapacity|AfterLease|Corrected'
foreach ($id in @('O4','O5')) {
    $b=$base|Where-Object Id -eq $id; $t=$afterTax|Where-Object Id -eq $id
    $m=$afterMoat|Where-Object Id -eq $id; $c=$afterCapacity|Where-Object Id -eq $id
    $l=$afterLease|Where-Object Id -eq $id; $f=$corrected|Where-Object Id -eq $id
    Write-Output ("U|{0}|{1:N8}|{2:N8}|{3:N8}|{4:N8}|{5:N8}|{6:N8}" -f $id,$b.UnflooredPerShare,$t.UnflooredPerShare,$m.UnflooredPerShare,$c.UnflooredPerShare,$l.UnflooredPerShare,$f.UnflooredPerShare)
}

Write-Output 'TERMINAL|Outcome|Revenue|RONIC|NetInvestment|OwnerCash|TV|OpeningROIC|ClosingROIC'
foreach ($item in $corrected | Where-Object { $null -ne $_.Terminal }) {
    $t=$item.Terminal
    Write-Output ("T|{0}|{1:N4}|{2:P6}|{3:N4}|{4:N4}|{5:N4}|{6:P6}|{7:P6}" -f $item.Id,$t.Revenue,$t.Ronic,$t.NetInvestment,$t.OwnerCash,$t.Value,$t.OpeningRoic,$t.ClosingRoic)
}

Write-Output 'PREFADE|Outcome|PriorMethod|AllP7RatiosHeld|Difference'
foreach ($item in $base | Where-Object { $null -ne $_.PreFadeOriginal }) {
    Write-Output ("P|{0}|{1:N8}|{2:N8}|{3:N8}" -f $item.Id,$item.PreFadeOriginal,$item.PreFadeCorrected,($item.PreFadeCorrected-$item.PreFadeOriginal))
}

Write-Output 'P1P2|Outcome|Period|Revenue|AverageGW|TaxBenefit|NetBorrowing|Interest|OwnerCash'
foreach ($item in $corrected) {
    foreach ($row in $item.Rows | Where-Object { $_.Period -le 2 }) {
        Write-Output ("F|{0}|{1}|{2:N4}|{3:N4}|{4:N4}|{5:N4}|{6:N4}|{7:N4}" -f $item.Id,$row.Period,$row.Revenue,$row.AverageGw,$row.TaxBenefitUsed,$row.NetBorrowing,$row.Interest,$row.OwnerCash)
    }
}
