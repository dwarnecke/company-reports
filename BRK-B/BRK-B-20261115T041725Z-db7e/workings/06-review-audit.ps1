# Berkshire Hathaway review-stage independent control recomputation
# Valuation date: 2026-11-14. Units: USD millions except ratios and per-share values.

$ErrorActionPreference = 'Stop'

# Import only the previously recorded driver set and prior-stage results for comparison.
# The schedule and valuation below are recomputed by separate review functions.
$null = . "$PSScriptRoot\04-refute-audit.ps1"

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

function Get-ReviewFade {
    param([decimal]$Start,[decimal]$Middle,[decimal]$End,[int]$Period)
    if ($Period -lt 6) {
        return $Start + ($Middle - $Start) * [decimal]($Period - 1) / [decimal]4
    }
    return $Middle + ($End - $Middle) * [decimal]($Period - 5) / [decimal]5
}

function New-ReviewSchedule {
    param(
        $Driver,
        [decimal]$Assets,
        [decimal]$OpeningFinancingDebt,
        [bool]$RemoveGrossSale,
        [bool]$RestoreAcquisitionAmortization
    )

    $openingInvestedCapital = $commonEquity + $OpeningFinancingDebt - $Assets
    $leverage = $OpeningFinancingDebt / $openingInvestedCapital

    # Build segment revenue paths first, independently of the operating-capital roll-forward.
    $segmentRevenue = [ordered]@{}
    foreach ($segment in $segments) {
        [decimal[]]$path = @([decimal]$Driver.P1[$segment])
        foreach ($period in 2..10) {
            $path += $path[-1] * ([decimal]1 + [decimal]$Driver.Growth[$segment][$period - 1])
        }
        $segmentRevenue[$segment] = $path
    }

    $fixedAssets = $fixedAssets0
    $loans = $loans0
    $loanFunding = $bhfcFunding
    $otherOperatingCapital = $openingInvestedCapital - $fixedAssets - $loans + $loanFunding
    $investedCapital = $openingInvestedCapital
    $debt = $OpeningFinancingDebt
    $priorRevenue = $runRateTotal
    $rows = @()

    foreach ($period in 1..10) {
        [decimal]$revenue = 0
        [decimal]$ebit = 0
        foreach ($segment in $segments) {
            $segmentAmount = [decimal]$segmentRevenue[$segment][$period - 1]
            $marginSet = $Driver.Margins[$segment]
            $segmentMargin = Get-ReviewFade $marginSet[0] $marginSet[1] $marginSet[2] $period
            $revenue += $segmentAmount
            $ebit += $segmentAmount * $segmentMargin
        }

        $capexRatio = Get-ReviewFade $Driver.Capex[0] $Driver.Capex[1] $Driver.Capex[2] $period
        $daRatio = Get-ReviewFade $Driver.DA[0] $Driver.DA[1] $Driver.DA[2] $period
        $wcCoefficient = Get-ReviewFade $Driver.WC[0] $Driver.WC[1] $Driver.WC[2] $period
        $loanGrowth = Get-ReviewFade $Driver.LoanGrowth[0] $Driver.LoanGrowth[1] $Driver.LoanGrowth[2] $period
        $taxCredit = Get-ReviewFade $Driver.TaxCredit[0] $Driver.TaxCredit[1] $Driver.TaxCredit[2] $period

        $interest = $debt * [decimal]$interestRates[$period - 1]
        $pretax = $ebit - $interest
        $tax = $pretax * $taxRate - $taxCredit
        if ($tax -lt [decimal]0) { $tax = [decimal]0 }
        $incomeBeforeNci = $pretax - $tax
        $nci = if ($incomeBeforeNci -gt [decimal]0) { $incomeBeforeNci * $nciRate } else { [decimal]0 }
        $amortizationCorrection = if ($RestoreAcquisitionAmortization) { [decimal]$acqAccountingAfterTax[$period - 1] } else { [decimal]0 }
        $netIncome = $incomeBeforeNci - $nci - $amortizationCorrection

        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $workingCapital = ($revenue - $priorRevenue) * $wcCoefficient
        $newLoans = $loans * ([decimal]1 + $loanGrowth)
        $newLoanFunding = $loanFunding * ([decimal]1 + $loanGrowth)
        $special = [decimal]$Driver.Special[$period - 1]
        if ($RemoveGrossSale -and $period -eq 1) { $special += [decimal]1900 }
        $otherReinvestment = ($newLoans - $loans) - ($newLoanFunding - $loanFunding) + $special
        $netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        $netBorrowing = $leverage * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing

        $fixedAssets += $capex - $da
        $otherOperatingCapital += $workingCapital + $special
        $loans = $newLoans
        $loanFunding = $newLoanFunding
        $investedCapital += $netInvestment
        $debt += $netBorrowing
        $operatingEquity = $investedCapital - $debt
        $balanceDifference = ($fixedAssets + $loans - $loanFunding + $otherOperatingCapital) - $investedCapital
        $financingDifference = ($debt + $operatingEquity) - $investedCapital

        $rows += [pscustomobject]@{
            Period=$period
            EndDate=(Get-Date '2026-11-14').AddYears($period).ToString('yyyy-MM-dd')
            Revenue=$revenue
            EBIT=$ebit
            NetIncome=$netIncome
            DA=$da
            Capex=$capex
            WorkingCapital=$workingCapital
            OtherReinvestment=$otherReinvestment
            NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash
            Debt=$debt
            InvestedCapital=$investedCapital
            OperatingEquity=$operatingEquity
            BalanceDifference=$balanceDifference
            FinancingDifference=$financingDifference
        }
        $priorRevenue = $revenue
    }

    [decimal]$terminalRevenue = 0
    [decimal]$terminalEbit = 0
    foreach ($segment in $segments) {
        $segmentTerminalRevenue = [decimal]$segmentRevenue[$segment][-1] * ([decimal]1 + [decimal]$Driver.TerminalG)
        $terminalRevenue += $segmentTerminalRevenue
        $terminalEbit += $segmentTerminalRevenue * [decimal]$Driver.Margins[$segment][2]
    }
    $terminalGrowth = $terminalRevenue / $rows[-1].Revenue - [decimal]1
    $terminalInterest = $debt * [decimal]$interestRates[-1]
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = $terminalPretax * $taxRate
    if ($terminalTax -lt [decimal]0) { $terminalTax = [decimal]0 }
    $terminalBeforeNci = $terminalPretax - $terminalTax
    $terminalNci = if ($terminalBeforeNci -gt [decimal]0) { $terminalBeforeNci * $nciRate } else { [decimal]0 }
    $terminalNetIncome = $terminalBeforeNci - $terminalNci
    $terminalDA = $terminalRevenue * [decimal]$Driver.DA[2]
    $terminalCapex = $terminalRevenue * [decimal]$Driver.Capex[2]
    $terminalWC = ($terminalRevenue - $rows[-1].Revenue) * [decimal]$Driver.WC[2]
    $terminalLoans = $loans * ([decimal]1 + [decimal]$Driver.TerminalG)
    $terminalFunding = $loanFunding * ([decimal]1 + [decimal]$Driver.TerminalG)
    $terminalOther = ($terminalLoans - $loans) - ($terminalFunding - $loanFunding) + [decimal]$Driver.TerminalSpecial
    $terminalInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    $terminalBorrowing = $leverage * $terminalInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalBorrowing

    $terminal = [pscustomobject]@{
        Revenue=$terminalRevenue
        Growth=$terminalGrowth
        EBIT=$terminalEbit
        NetIncome=$terminalNetIncome
        DA=$terminalDA
        Capex=$terminalCapex
        WorkingCapital=$terminalWC
        OtherReinvestment=$terminalOther
        NetInvestment=$terminalInvestment
        NetBorrowing=$terminalBorrowing
        OwnerCash=$terminalOwnerCash
    }
    return [pscustomobject]@{Driver=$Driver;Rows=$rows;Terminal=$terminal;Assets=$Assets;DebtShare=$leverage}
}

function Get-ReviewValue {
    param($Schedule,[decimal]$DiscountRate)
    [decimal]$factor = 1
    [decimal]$pvExplicit = 0
    foreach ($row in $Schedule.Rows) {
        $factor *= ([decimal]1 + $DiscountRate)
        $pvExplicit += $row.OwnerCash / $factor
    }
    $terminalValue = $Schedule.Terminal.OwnerCash / ($DiscountRate - $Schedule.Terminal.Growth)
    $pvTerminal = $terminalValue / $factor
    $equityValue = $pvExplicit + $pvTerminal + $Schedule.Assets
    $perShare = $equityValue * [decimal]1000000 / $shares
    return [pscustomobject]@{PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;EquityValue=$equityValue;PerShare=$perShare}
}

function New-ReviewCase {
    param([decimal]$Assets,[decimal]$Debt,[bool]$RemoveSale,[bool]$RestoreAmortization)
    $case = @()
    foreach ($driver in $outcomes) {
        $schedule = New-ReviewSchedule $driver $Assets $Debt $RemoveSale $RestoreAmortization
        $case += [pscustomobject]@{Outcome=$driver;Schedule=$schedule;Value=(Get-ReviewValue $schedule $r)}
    }
    return ,$case
}

function Get-ReviewWeighted($Case) {
    [decimal]$total = 0
    foreach ($item in $Case) { $total += [decimal]$item.Outcome.Probability * [decimal]$item.Value.PerShare }
    return $total
}

function Round-Cents([decimal]$Amount) {
    return [math]::Round($Amount,2,[System.MidpointRounding]::AwayFromZero)
}

$review0 = New-ReviewCase $modelExcessAssets $modelFinancingDebt $false $false
$review1 = New-ReviewCase $correctedExcessAssets $modelFinancingDebt $false $false
$review2 = New-ReviewCase $correctedExcessAssets $modelFinancingDebt $true $false
$review3 = New-ReviewCase $correctedExcessAssets $modelFinancingDebt $true $true
$review4 = New-ReviewCase $correctedExcessAssets $correctedFinancingDebt $true $true

# Compare the independent control to the Refute-stage corrected output.
[decimal]$largestScheduleDifference = 0
[decimal]$largestValueDifference = 0
foreach ($index in 0..3) {
    foreach ($period in 0..9) {
        foreach ($field in @('Revenue','EBIT','NetIncome','DA','Capex','OwnerCash','Debt','InvestedCapital')) {
            $difference = [math]::Abs([decimal]$review4[$index].Schedule.Rows[$period].$field - [decimal]$case4[$index].Schedule.Rows[$period].$field)
            if ($difference -gt $largestScheduleDifference) { $largestScheduleDifference = $difference }
        }
    }
    $valueDifference = [math]::Abs([decimal]$review4[$index].Value.PerShare - [decimal]$case4[$index].Value.PerShare)
    if ($valueDifference -gt $largestValueDifference) { $largestValueDifference = $valueDifference }
}
if ($largestScheduleDifference -ne [decimal]0 -or $largestValueDifference -ne [decimal]0) {
    throw "Control recomputation differs: schedule=$largestScheduleDifference; value=$largestValueDifference"
}

$probabilityTotal = [decimal]0
foreach ($driver in $outcomes) { $probabilityTotal += [decimal]$driver.Probability }
if ([math]::Abs($probabilityTotal - [decimal]1) -gt [decimal]0.000000001) { throw 'Probability total failed.' }

$weightedUnrounded = Get-ReviewWeighted $review4
$weightedFromTable = [decimal]0
foreach ($item in $review4) {
    $weightedFromTable += [decimal]$item.Outcome.Probability * (Round-Cents $item.Value.PerShare)
}

$expectedNames = @('Deployment engine','Disciplined continuity','Capital drag','Liability fracture')
$jsonLines = @('[')
foreach ($index in 0..3) {
    $comma = if ($index -lt 3) { ',' } else { '' }
    $fairValueText = (Round-Cents $review4[$index].Value.PerShare).ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)
    $probabilityText = ([decimal]$review4[$index].Outcome.Probability).ToString('0.##',[Globalization.CultureInfo]::InvariantCulture)
    $jsonLines += "  {`"name`": `"$($expectedNames[$index])`", `"probability`": $probabilityText, `"fair_value`": $fairValueText}$comma"
}
$jsonLines += ']'
$jsonText = $jsonLines -join "`n"
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne 4) { throw 'JSON outcome count failed.' }
foreach ($index in 0..3) {
    $keys = @($parsed[$index].PSObject.Properties.Name)
    if (($keys -join ',') -ne 'name,probability,fair_value') { throw "JSON keys failed at $index." }
    if ($parsed[$index].name -ne $expectedNames[$index] -or [decimal]$parsed[$index].probability -ne [decimal]$review4[$index].Outcome.Probability -or [decimal]$parsed[$index].fair_value -ne (Round-Cents $review4[$index].Value.PerShare)) {
        throw "JSON value failed at $index."
    }
}

"Known decimal test: 2 + 3 = $known"
"Probability total: $probabilityTotal"
"Largest row-field difference versus Refute: $largestScheduleDifference"
"Largest per-share difference versus Refute: $largestValueDifference"
"Weighted unrounded: $weightedUnrounded"
"Weighted from displayed outcome values: $weightedFromTable; rounded: $(Round-Cents $weightedFromTable)"

"Sequential applied-finding effects"
foreach ($finding in 1..4) {
    $before = @($review0,$review1,$review2,$review3)[$finding - 1]
    $after = @($review1,$review2,$review3,$review4)[$finding - 1]
    "R$finding"
    foreach ($index in 0..3) {
        "$($after[$index].Outcome.ID): $($after[$index].Value.PerShare - $before[$index].Value.PerShare)"
    }
    "Weighted: $((Get-ReviewWeighted $after) - (Get-ReviewWeighted $before))"
}

"Corrected schedules"
foreach ($item in $review4) {
    "$($item.Outcome.ID) $($item.Outcome.Name)"
    $item.Schedule.Rows | Select-Object Period,EndDate,Revenue,EBIT,NetIncome,DA,Capex,WorkingCapital,OtherReinvestment,NetBorrowing,OwnerCash,Debt,InvestedCapital | Format-Table -AutoSize | Out-String -Width 240
    "Terminal"
    $item.Schedule.Terminal | Format-List | Out-String -Width 240
    "Valuation"
    $item.Value | Format-List | Out-String -Width 240
}

"JSON parse check passed"
$jsonText
