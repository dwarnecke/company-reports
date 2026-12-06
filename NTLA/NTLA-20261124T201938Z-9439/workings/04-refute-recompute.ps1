# Intellia Therapeutics (NTLA) independent refutation recomputation
# Valuation date: 2026-11-24
# Units: USD millions except rates and per-share values

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- stated inputs re-entered for independent audit --------------------
[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$BaseRate = $Treasury10Y + $EquityRiskPremium
[decimal]$LongRunGrowth = (1 + [decimal]0.02) * (1 + [decimal]0.02) - 1
[decimal]$Shares = 146.656668
[decimal]$ExcessAssets = 614.807 - 63.300 + 7.982 - 100.000
[decimal]$OpeningDebt = 75.000
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + [decimal]613.089)
[decimal]$DebtRate = 0.111
[decimal]$TaxRate = 0.25
[decimal]$FederalTaxRate = 0.21
[decimal]$ResidualStateTaxRate = $TaxRate - $FederalTaxRate
[decimal]$OpeningFederalNol = 1671.300
[decimal]$OpeningFederalTaxCredits = 175.500
[decimal]$OpeningNwc = -27.087
[decimal]$OpeningPpe = 13.919
[decimal]$MoatReturn = 0.1695
[decimal]$PriceGrowth = 0.02
[decimal]$WcAssetRatio = 0.15
[decimal]$WcLiabilityRatio = 0.07
[decimal]$MinimumOperatingCash = 100.000

[decimal[]]$LeaseAssets = @(198,184,170,156,142,128,114,100,86,72)
[decimal[]]$LeaseLiabilities = @(148,139,130,121,112,103,94,85,76,67)
[decimal[]]$CapexRatios = @(0.030,0.030,0.030,0.030,0.030,0.030,0.028,0.026,0.023,0.020)
[decimal[]]$DaRatios = @(0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020)

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Period)
    [decimal]$factor = 1
    for ($k = 1; $k -le $Period; $k++) { $factor *= (1 + $Rate) }
    return 1 / $factor
}

function Get-Minimum {
    param([decimal]$Left, [decimal]$Right)
    if ($Left -lt $Right) { return $Left }
    return $Right
}

function Get-Maximum {
    param([decimal]$Left, [decimal]$Right)
    if ($Left -gt $Right) { return $Left }
    return $Right
}

# Required known check: 100 discounted one year at 10%.
[decimal]$Known = 100 * (Get-DiscountFactor -Rate 0.10 -Period 1)
[decimal]$KnownTarget = [decimal]::Parse('90.90909090909090909090909091', [Globalization.CultureInfo]::InvariantCulture)
[decimal]$KnownError = $Known - $KnownTarget
if ($KnownError -lt 0) { $KnownError = -$KnownError }
if ($KnownError -gt [decimal]0.00000000000000000001) { throw "Known decimal check failed: $Known" }

# Independent TTM bridge from the reported FY and nine-month inputs.
$BaselineInputs = [ordered]@{
    Revenue = @(67.671,29.870,44.654)
    OperatingIncome = @(-440.990,-335.617,-342.280)
    NetIncome = @(-412.694,-330.350,-316.908)
    DandA = @(9.767,6.207,7.387)
    Capex = @(1.129,2.776,1.003)
    SBC = @(80.219,45.950,63.480)
    CashFromOperations = @(-394.736,-285.889,-325.451)
    WorkingCapitalInvestment = @(51.887,28.275,48.723)
}
$BaselineAudit = [ordered]@{}
foreach ($line in $BaselineInputs.Keys) {
    $v = $BaselineInputs[$line]
    $BaselineAudit[$line] = [decimal]$v[0] + [decimal]$v[1] - [decimal]$v[2]
}

function New-AuditCase {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$LonvoUnits, [decimal]$LonvoPrice,
        [decimal[]]$NexUnits, [int]$NexStart, [decimal]$NexPrice,
        [decimal[]]$Collaboration, [decimal]$CogsRate,
        [decimal[]]$Research, [decimal[]]$Admin,
        [bool]$TerminalMoat, [int]$BorrowStart, [decimal]$DebtCap, [int]$PreFadePeriod
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        LonvoUnits=$LonvoUnits; LonvoPrice=$LonvoPrice
        NexUnits=$NexUnits; NexStart=$NexStart; NexPrice=$NexPrice
        Collaboration=$Collaboration; CogsRate=$CogsRate
        Research=$Research; Admin=$Admin; TerminalMoat=$TerminalMoat
        BorrowStart=$BorrowStart; DebtCap=$DebtCap; PreFadePeriod=$PreFadePeriod
    }
}

$Cases = @(
    (New-AuditCase -Id 'O1' -Name 'Dual franchise' -Probability 0.20 `
        -LonvoUnits @(40,220,450,650,650,580,500,430,380,388) -LonvoPrice 1.50 `
        -NexUnits @(0,0,0,100,550,1300,2300,3300,3850,3925) -NexStart 4 -NexPrice 0.75 `
        -Collaboration @(35,32,28,25,20,18,16,15,15,15) -CogsRate 0.15 `
        -Research @(325,350,380,420,500,620,780,900,1000,1040) `
        -Admin @(190,230,280,360,460,650,850,1020,1120,1170) `
        -TerminalMoat $true -BorrowStart 1 -DebtCap 270 -PreFadePeriod 7),
    (New-AuditCase -Id 'O2' -Name 'HAE franchise' -Probability 0.35 `
        -LonvoUnits @(40,200,400,550,560,500,440,390,350,357) -LonvoPrice 1.50 `
        -NexUnits @(0,0,0,0,0,0,0,0,0,0) -NexStart 10 -NexPrice 0 `
        -Collaboration @(35,32,28,25,20,18,16,15,15,15) -CogsRate 0.15 `
        -Research @(325,300,260,220,180,160,150,145,140,140) `
        -Admin @(190,220,260,310,350,330,300,280,260,255) `
        -TerminalMoat $true -BorrowStart 1 -DebtCap 270 -PreFadePeriod 7),
    (New-AuditCase -Id 'O3' -Name 'Unprotected niche' -Probability 0.20 `
        -LonvoUnits @(15,50,90,120,125,120,110,105,100,102) -LonvoPrice 1.00 `
        -NexUnits @(0,0,0,0,0,0,0,0,0,0) -NexStart 10 -NexPrice 0 `
        -Collaboration @(35,32,28,25,20,18,16,15,15,15) -CogsRate 0.25 `
        -Research @(300,220,150,100,70,50,40,32,27,25) `
        -Admin @(170,135,110,90,78,72,68,66,65,65) `
        -TerminalMoat $false -BorrowStart 1 -DebtCap 150 -PreFadePeriod 7),
    (New-AuditCase -Id 'O4' -Name 'ATTR pivot' -Probability 0.15 `
        -LonvoUnits @(0,0,0,0,0,0,0,0,0,0) -LonvoPrice 0 `
        -NexUnits @(0,0,0,0,200,750,1600,2600,3300,3365) -NexStart 5 -NexPrice 0.75 `
        -Collaboration @(35,32,28,25,20,18,16,15,15,15) -CogsRate 0.17 `
        -Research @(340,320,300,300,330,420,520,650,720,750) `
        -Admin @(180,120,100,110,180,300,480,650,720,730) `
        -TerminalMoat $true -BorrowStart 5 -DebtCap 150 -PreFadePeriod 8)
)

function Get-GrownPrice {
    param([decimal]$Initial, [int]$StartPeriod, [int]$Period)
    if ($Initial -eq 0 -or $Period -lt $StartPeriod) { return [decimal]0 }
    [decimal]$answer = $Initial
    for ($k = $StartPeriod; $k -lt $Period; $k++) { $answer *= (1 + $PriceGrowth) }
    return $answer
}

function Get-ResidualNolShield {
    param(
        [decimal]$Nol,
        [decimal]$PretaxPeriod11,
        [decimal]$DiscountRate
    )
    [decimal]$presentValue = 0
    [decimal]$pretax = $PretaxPeriod11
    [int]$lastUsePeriod = 10
    for ($period = 11; $period -le 250 -and $Nol -gt 0; $period++) {
        if ($pretax -gt 0) {
            [decimal]$use = Get-Minimum -Left $Nol -Right ($pretax * [decimal]0.80)
            # Only the federal shield is counted. The similar state NOL balance
            # begins expiring in 2034 and its vintage schedule is not disclosed.
            [decimal]$taxSaving = $use * $FederalTaxRate
            $presentValue += $taxSaving * (Get-DiscountFactor -Rate $DiscountRate -Period $period)
            $Nol -= $use
            if ($use -gt 0) { $lastUsePeriod = $period }
        }
        $pretax *= (1 + $LongRunGrowth)
    }
    return [pscustomobject]@{ PresentValue=$presentValue; EndingNol=$Nol; LastUsePeriod=$lastUsePeriod }
}

function Invoke-AuditCase {
    param(
        [pscustomobject]$Case,
        [decimal]$DiscountRate,
        [bool]$AllowBorrowing = $true,
        [bool]$HoldRatios = $false,
        [bool]$ApplyTaxCredits = $false,
        [bool]$IncludeResidualNolShield = $false
    )

    [decimal[]]$revenues = @()
    [decimal[]]$ebits = @()
    [decimal[]]$capexes = @()
    [decimal[]]$das = @()
    for ($period = 1; $period -le 10; $period++) {
        [decimal]$lonvoRevenue = $Case.LonvoUnits[$period-1] * (Get-GrownPrice -Initial $Case.LonvoPrice -StartPeriod 1 -Period $period)
        [decimal]$nexRevenue = $Case.NexUnits[$period-1] * (Get-GrownPrice -Initial $Case.NexPrice -StartPeriod $Case.NexStart -Period $period)
        [decimal]$productRevenue = $lonvoRevenue + $nexRevenue
        [decimal]$revenue = $productRevenue + $Case.Collaboration[$period-1]
        [decimal]$ebit = $revenue - ($productRevenue * $Case.CogsRate) - $Case.Research[$period-1] - $Case.Admin[$period-1]
        [decimal]$capex = Get-Maximum -Left 3 -Right ($revenue * $CapexRatios[$period-1])
        [decimal]$da = Get-Maximum -Left 8 -Right ($revenue * $DaRatios[$period-1])
        $revenues += $revenue; $ebits += $ebit; $capexes += $capex; $das += $da
    }

    [int]$preIndex = $Case.PreFadePeriod - 1
    [decimal]$heldMargin = $ebits[$preIndex] / $revenues[$preIndex]
    [decimal]$heldCapexRate = $capexes[$preIndex] / $revenues[$preIndex]
    [decimal]$heldDaRate = $das[$preIndex] / $revenues[$preIndex]

    [decimal]$debt = $OpeningDebt
    [decimal]$nol = $OpeningFederalNol
    [decimal]$taxCredits = $OpeningFederalTaxCredits
    [decimal]$priorNwc = $OpeningNwc
    [decimal]$ppe = $OpeningPpe
    [decimal]$pvExplicit = 0
    [decimal]$largestBalanceError = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        [decimal]$revenue = $revenues[$period-1]
        [decimal]$ebit = $ebits[$period-1]
        [decimal]$capex = $capexes[$period-1]
        [decimal]$da = $das[$period-1]
        if ($HoldRatios -and $period -gt $Case.PreFadePeriod) {
            $ebit = $revenue * $heldMargin
            $capex = $revenue * $heldCapexRate
            $da = $revenue * $heldDaRate
        }

        [decimal]$interest = $debt * $DebtRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0
        [decimal]$creditUse = 0
        if ($pretax -gt 0) {
            [decimal]$nolUse = Get-Minimum -Left $nol -Right ($pretax * [decimal]0.80)
            [decimal]$taxableAfterNol = $pretax - $nolUse
            if ($ApplyTaxCredits -and $period -le 7) {
                # P7 ends in 2033. The filing says the federal credits begin expiring
                # in 2034 but does not disclose vintages, so no credit is assumed
                # usable after P7. This applies only the pre-expiry benefit.
                $creditUse = Get-Minimum -Left $taxCredits -Right ($taxableAfterNol * $FederalTaxRate)
                $taxCredits -= $creditUse
            }
            $tax = ($taxableAfterNol * $FederalTaxRate) - $creditUse + ($taxableAfterNol * $ResidualStateTaxRate)
            $nol -= $nolUse
        } else {
            $nol += -$pretax
        }
        if ($period -eq 8) { $taxCredits = 0 }
        [decimal]$netIncome = $pretax - $tax

        [decimal]$wcAssets = $revenue * $WcAssetRatio
        [decimal]$wcLiabilities = $revenue * $WcLiabilityRatio
        [decimal]$nwc = $wcAssets - $wcLiabilities
        [decimal]$wcInvestment = $nwc - $priorNwc
        [decimal]$netInvestment = $capex - $da + $wcInvestment
        [decimal]$borrowing = 0
        if ($AllowBorrowing -and $period -ge $Case.BorrowStart) {
            [decimal]$target = $DebtShare * $netInvestment
            if ($target -gt 0) {
                [decimal]$capacity = Get-Maximum -Left 0 -Right ($Case.DebtCap - $debt)
                $borrowing = Get-Minimum -Left $target -Right $capacity
            } elseif ($target -lt 0) {
                $borrowing = Get-Maximum -Left $target -Right (-$debt)
            }
        }
        $debt += $borrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment + $borrowing
        $pvExplicit += $ownerCashFlow * (Get-DiscountFactor -Rate $DiscountRate -Period $period)

        $ppe = Get-Maximum -Left 0 -Right ($ppe + $capex - $da)
        [decimal]$assets = $MinimumOperatingCash + $wcAssets + $ppe + $LeaseAssets[$period-1]
        [decimal]$operatingLiabilities = $wcLiabilities + $LeaseLiabilities[$period-1]
        [decimal]$ownerCapital = $assets - $operatingLiabilities - $debt
        [decimal]$balanceError = $assets - ($operatingLiabilities + $debt + $ownerCapital)
        [decimal]$absError = $balanceError
        if ($absError -lt 0) { $absError = -$absError }
        if ($absError -gt $largestBalanceError) { $largestBalanceError = $absError }

        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; EBIT=$ebit; Pretax=$pretax; Tax=$tax
            TaxCreditUse=$creditUse; TaxCredits=$taxCredits
            NetIncome=$netIncome; DandA=$da; Capex=$capex; WorkingCapitalInvestment=$wcInvestment
            Borrowing=$borrowing; OwnerCashFlow=$ownerCashFlow; Debt=$debt; NOL=$nol; BalanceError=$balanceError
        }
        $priorNwc = $nwc
    }

    $last = $rows[-1]
    [decimal]$margin = $last.EBIT / $last.Revenue
    if ($HoldRatios) { $margin = $heldMargin }
    [decimal]$returnOnNewCapital = if ($Case.TerminalMoat) { $MoatReturn } else { $DiscountRate }
    [decimal]$revenue11 = $last.Revenue * (1 + $LongRunGrowth)
    [decimal]$ebit11 = $revenue11 * $margin
    [decimal]$nopat11 = $ebit11 * (1 - $TaxRate)
    [decimal]$netInvestment11 = ($LongRunGrowth / $returnOnNewCapital) * $nopat11
    [decimal]$pretax11 = $ebit11 - ($last.Debt * $DebtRate)
    [decimal]$netIncome11 = if ($pretax11 -gt 0) { $pretax11 * (1 - $TaxRate) } else { $pretax11 }
    [decimal]$borrowing11 = if ($AllowBorrowing) { $DebtShare * $netInvestment11 } else { 0 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $borrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($DiscountRate - $LongRunGrowth)
    [decimal]$pvTerminal = $terminalValue * (Get-DiscountFactor -Rate $DiscountRate -Period 10)
    [decimal]$equityBeforeNolShield = $pvExplicit + $pvTerminal + $ExcessAssets

    # The original model discarded this finite asset despite its own remaining-NOL schedule.
    # For O3 only, remove the $36.9m pre-2018 vintage that begins expiring in 2034 and
    # cannot be used in this outcome before expiration. Other outcomes use that vintage first.
    [decimal]$residualNol = $last.NOL
    if ($Case.Id -eq 'O3') { $residualNol = Get-Maximum -Left 0 -Right ($residualNol - [decimal]36.9) }
    $shield = if ($IncludeResidualNolShield) {
        Get-ResidualNolShield -Nol $residualNol -PretaxPeriod11 $pretax11 -DiscountRate $DiscountRate
    } else {
        [pscustomobject]@{ PresentValue=[decimal]0; EndingNol=$residualNol; LastUsePeriod=10 }
    }
    [decimal]$equityValue = $equityBeforeNolShield + $shield.PresentValue
    [decimal]$unflooredPerShare = $equityValue / $Shares
    [decimal]$perShare = Get-Maximum -Left 0 -Right $unflooredPerShare

    [decimal]$totalCreditUse = 0
    foreach ($row in $rows) { $totalCreditUse += $row.TaxCreditUse }

    return [pscustomobject]@{
        Id=$Case.Id; Rows=$rows; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        TotalCreditUse=$totalCreditUse
        ResidualNol=$residualNol; NolShieldPV=$shield.PresentValue; NolLastUsePeriod=$shield.LastUsePeriod
        Revenue11=$revenue11; EBIT11=$ebit11; Nopat11=$nopat11; Pretax11=$pretax11
        NetInvestment11=$netInvestment11; OwnerCashFlow11=$ownerCashFlow11
        Margin=$margin; R=$returnOnNewCapital; LargestBalanceError=$largestBalanceError
    }
}

$Audit = @{}
foreach ($case in $Cases) {
    $Audit[$case.Id] = [pscustomobject]@{
        Original = Invoke-AuditCase -Case $case -DiscountRate $BaseRate
        CreditOnly = Invoke-AuditCase -Case $case -DiscountRate $BaseRate -ApplyTaxCredits $true
        Final = Invoke-AuditCase -Case $case -DiscountRate $BaseRate -ApplyTaxCredits $true -IncludeResidualNolShield $true
        Minus100 = Invoke-AuditCase -Case $case -DiscountRate ($BaseRate - [decimal]0.01) -ApplyTaxCredits $true -IncludeResidualNolShield $true
        Plus100 = Invoke-AuditCase -Case $case -DiscountRate ($BaseRate + [decimal]0.01) -ApplyTaxCredits $true -IncludeResidualNolShield $true
        NoBorrow = Invoke-AuditCase -Case $case -DiscountRate $BaseRate -AllowBorrowing $false -ApplyTaxCredits $true -IncludeResidualNolShield $true
        HoldRatios = Invoke-AuditCase -Case $case -DiscountRate $BaseRate -HoldRatios $true -ApplyTaxCredits $true -IncludeResidualNolShield $true
    }
}

# Independently re-enter the O5 end-P2 recovery.
[decimal]$O5Recovery = (50 + 2 + 2.8 + 100) - (75 + 3.563 + 12.553 + 46.774 + 78.207 + 75)
[decimal]$O5Pv = $O5Recovery * (Get-DiscountFactor -Rate $BaseRate -Period 2)
[decimal]$O5Unfloored = $O5Pv / $Shares
[decimal]$O5PerShare = Get-Maximum -Left 0 -Right $O5Unfloored

[decimal]$ProbabilitySum = 0.10
[decimal]$WeightedBefore = 0.10 * $O5PerShare
[decimal]$WeightedAfterCredits = 0.10 * $O5PerShare
[decimal]$WeightedFinal = 0.10 * $O5PerShare
foreach ($case in $Cases) {
    $ProbabilitySum += $case.Probability
    $WeightedBefore += $case.Probability * $Audit[$case.Id].Original.PerShare
    $WeightedAfterCredits += $case.Probability * $Audit[$case.Id].CreditOnly.PerShare
    $WeightedFinal += $case.Probability * $Audit[$case.Id].Final.PerShare
}

"KNOWN_TEST=$($Known.ToString('0.0000000000'))"
"BASELINE revenue=$($BaselineAudit.Revenue.ToString('0.000')); op_income=$($BaselineAudit.OperatingIncome.ToString('0.000')); net_income=$($BaselineAudit.NetIncome.ToString('0.000')); da=$($BaselineAudit.DandA.ToString('0.000')); capex=$($BaselineAudit.Capex.ToString('0.000')); sbc=$($BaselineAudit.SBC.ToString('0.000')); cfo=$($BaselineAudit.CashFromOperations.ToString('0.000')); wc_investment=$($BaselineAudit.WorkingCapitalInvestment.ToString('0.000'))"
"CONSTANTS r=$($BaseRate.ToString('0.0000')); g=$($LongRunGrowth.ToString('0.0000')); L=$($DebtShare.ToString('0.0000000000')); shares=$($Shares.ToString('0.000000')); excess=$($ExcessAssets.ToString('0.000'))"
foreach ($case in $Cases) {
    $set = $Audit[$case.Id]
    $o = $set.Original
    $c = $set.CreditOnly
    $b = $set.Final
    "AUDIT $($case.Id): pv10=$($o.PVExplicit.ToString('0.000')); pvtv=$($o.PVTerminal.ToString('0.000')); original_ps=$($o.PerShare.ToString('0.0000')); credit_use=$($c.TotalCreditUse.ToString('0.000')); credit_only_ps=$($c.PerShare.ToString('0.0000')); residual_nol=$($b.ResidualNol.ToString('0.0')); nol_shield_pv=$($b.NolShieldPV.ToString('0.000')); final_unfloored=$($b.UnflooredPerShare.ToString('0.0000')); final_ps=$($b.PerShare.ToString('0.0000')); last_nol_use_P=$($b.NolLastUsePeriod); bs_error=$($b.LargestBalanceError.ToString('0.0000000000'))"
    "TERMINAL $($case.Id): revenue11=$($b.Revenue11.ToString('0.000')); ebit11=$($b.EBIT11.ToString('0.000')); nopat11=$($b.Nopat11.ToString('0.000')); pretax11=$($b.Pretax11.ToString('0.000')); net_investment11=$($b.NetInvestment11.ToString('0.000')); ocf11=$($b.OwnerCashFlow11.ToString('0.000')); margin=$($b.Margin.ToString('0.0000')); R=$($b.R.ToString('0.0000'))"
    "SENS_CORRECTED $($case.Id): minus100=$($set.Minus100.PerShare.ToString('0.00')); plus100=$($set.Plus100.PerShare.ToString('0.00')); no_borrow=$($set.NoBorrow.PerShare.ToString('0.00')); hold_ratios=$($set.HoldRatios.PerShare.ToString('0.00'))"
}
"O5 recovery=$($O5Recovery.ToString('0.000')); pv=$($O5Pv.ToString('0.000')); unfloored_ps=$($O5Unfloored.ToString('0.0000')); ps=$($O5PerShare.ToString('0.00'))"
"probability_sum=$($ProbabilitySum.ToString('0.00')); weighted_before=$($WeightedBefore.ToString('0.0000')); weighted_after_credits=$($WeightedAfterCredits.ToString('0.0000')); credit_effect=$((($WeightedAfterCredits-$WeightedBefore)).ToString('+0.0000;-0.0000;0.0000')); weighted_final=$($WeightedFinal.ToString('0.0000')); nol_effect=$((($WeightedFinal-$WeightedAfterCredits)).ToString('+0.0000;-0.0000;0.0000')); total_effect=$((($WeightedFinal-$WeightedBefore)).ToString('+0.0000;-0.0000;0.0000'))"
