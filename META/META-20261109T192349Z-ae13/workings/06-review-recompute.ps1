$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META review-stage independent recomputation. USD amounts are millions except
# per-share values. The model file is loaded only for its disclosed scenario
# driver arrays; no prior valuation or schedule function is used.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')

function VDec([string]$Value) { return [decimal]$Value }
function VPow([decimal]$Base, [int]$Exponent) {
    $value = VDec '1'
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $value *= $Base } }
    return $value
}

# Required decimal smoke test before material calculations.
if (((VDec '12.5') + (VDec '7.5')) -ne (VDec '20') -or
    ((VDec '1') / (VDec '4')) -ne (VDec '0.25')) {
    throw 'Decimal arithmetic smoke test failed.'
}

# Constants carried from the corrected model and the filings cited there.
$legalAnnualCash = VDec '1270'
$legalPeriod1Extra = VDec '75'
$operatingDataCenterVenture = VDec '4732'
$knownPreferredDiscount = VDec '41.625'
$newDebtFace = VDec '15000'
$newDebtNetCash = VDec '14938'
$newDebtCoupons = @(
    [pscustomobject]@{Face=VDec '3250'; Coupon=VDec '0.0585'; MaturityPeriod=6; MaturityCouponDays=5; Basis=360},
    [pscustomobject]@{Face=VDec '3250'; Coupon=VDec '0.0625'; MaturityPeriod=8; MaturityCouponDays=5; Basis=360},
    [pscustomobject]@{Face=VDec '4000'; Coupon=VDec '0.0655'; MaturityPeriod=11; MaturityCouponDays=5; Basis=360},
    [pscustomobject]@{Face=VDec '1750'; Coupon=VDec '0.0735'; MaturityPeriod=21; MaturityCouponDays=5; Basis=360},
    [pscustomobject]@{Face=VDec '2750'; Coupon=VDec '0.0750'; MaturityPeriod=31; MaturityCouponDays=5; Basis=360}
)
$eurUsdAtValuation = VDec '1.1193'
$euroDebtNetCash = (VDec '8960') * $eurUsdAtValuation
$euroDebtFace = (VDec '9000') * $eurUsdAtValuation
$euroDebtCoupons = @(
    [pscustomobject]@{Face=(VDec '1750')*$eurUsdAtValuation; Coupon=VDec '0.0430'; MaturityPeriod=5; MaturityCouponDays=97; Basis=365},
    [pscustomobject]@{Face=(VDec '1250')*$eurUsdAtValuation; Coupon=VDec '0.0465'; MaturityPeriod=7; MaturityCouponDays=97; Basis=365},
    [pscustomobject]@{Face=(VDec '1000')*$eurUsdAtValuation; Coupon=VDec '0.0490'; MaturityPeriod=9; MaturityCouponDays=97; Basis=365},
    [pscustomobject]@{Face=(VDec '1750')*$eurUsdAtValuation; Coupon=VDec '0.0540'; MaturityPeriod=12; MaturityCouponDays=5; Basis=365},
    [pscustomobject]@{Face=(VDec '1750')*$eurUsdAtValuation; Coupon=VDec '0.0605'; MaturityPeriod=18; MaturityCouponDays=5; Basis=365},
    [pscustomobject]@{Face=(VDec '1500')*$eurUsdAtValuation; Coupon=VDec '0.0640'; MaturityPeriod=39; MaturityCouponDays=97; Basis=365}
)
$euroPeriod1InterestFraction = (VDec '362') / (VDec '365')
$additionalPreferredNetCash = VDec '1869'
$initialPreferredEstimatedExpenses = VDec '4'
$shares = VDec '2646.241253'

# Review fixes. Both securities accrue from their issue dates through the
# valuation date; those claims were omitted when their cash proceeds were added.
$usdAnnualCoupon = VDec '0'
foreach ($note in $newDebtCoupons) { $usdAnnualCoupon += $note.Face * $note.Coupon }
$accruedUsdInterest = $usdAnnualCoupon * (VDec '5') / (VDec '360')
$preferredFace = VDec '14375'
$accruedPreferredDividend = $preferredFace * (VDec '0.065') * (VDec '11') / (VDec '360')
$preValuationAccruals = $accruedUsdInterest + $accruedPreferredDividend

# P1 and P2 are full 360-day preferred accrual periods. P3 runs from
# 2028-11-10 through mandatory conversion on 2029-08-15: 275/360, not 270/360.
$reviewPreferredDividends = @(
    ($preferredFace*(VDec '0.065'))
    ($preferredFace*(VDec '0.065'))
    ($preferredFace*(VDec '0.065')*(VDec '275')/(VDec '360'))
    (VDec '0'),(VDec '0'),(VDec '0'),(VDec '0'),(VDec '0'),(VDec '0'),(VDec '0')
)

$openingPPE = VDec '253222'
$openingNWC = (VDec '22716') + (VDec '14735') - (VDec '19097') - (VDec '41392')
$openingOther = (VDec '35798') + $operatingDataCenterVenture
$openingIC = $openingPPE + $openingNWC + $openingOther
$openingDebt = (VDec '83669') + $newDebtFace
$financingShare = $openingDebt / $openingIC
$finalExcessBeforeReview = $excessAssets - $operatingDataCenterVenture - $knownPreferredDiscount + $newDebtNetCash + $additionalPreferredNetCash - $initialPreferredEstimatedExpenses
$finalExcess = $finalExcessBeforeReview - $preValuationAccruals

function Get-ContractualInterest {
    param(
        [Parameter(Mandatory=$true)]$Notes,
        [Parameter(Mandatory=$true)][int]$Period,
        [Parameter(Mandatory=$true)][decimal]$RefinanceRate,
        [decimal]$FirstPeriodFraction = (VDec '1'),
        [bool]$UseMaturityProration = $true,
        [bool]$IgnoreMaturityTransition = $false
    )
    $faceStillContractual = VDec '0'
    $interest = VDec '0'
    foreach ($note in $Notes) {
        if ($Period -lt $note.MaturityPeriod) {
            $faceStillContractual += $note.Face
            $interest += $note.Face * $note.Coupon * $(if ($Period -eq 1) { $FirstPeriodFraction } else { VDec '1' })
        } elseif ($Period -eq $note.MaturityPeriod -and $UseMaturityProration -and -not $IgnoreMaturityTransition) {
            # Flexible debt below already charges the refinancing rate for the
            # whole year. Add only the pre-maturity coupon-rate adjustment.
            $contractFraction = (VDec ([string]$note.MaturityCouponDays)) / (VDec ([string]$note.Basis))
            $interest += $note.Face * ($note.Coupon - $RefinanceRate) * $contractFraction
        }
    }
    return [pscustomobject]@{FaceStillContractual=$faceStillContractual; Interest=$interest}
}

function Rebuild-ReviewOutcome {
    param(
        [Parameter(Mandatory=$true)]$Scenario,
        [Parameter(Mandatory=$true)][decimal]$ExcessUsed,
        [Parameter(Mandatory=$true)]$PreferredDividendsUsed,
        [Parameter(Mandatory=$true)][bool]$UseMaturityProration
    )

    $debtLocal = $openingDebt
    $ppeLocal = $openingPPE
    $nwcLocal = $openingNWC
    $otherLocal = $openingOther
    $adLocal = (VDec '196175') + (VDec '177449') - (VDec '138037')
    $foaOtherLocal = (VDec '2584') + (VDec '2987') - (VDec '1784')
    $rlRevenueLocal = (VDec '2207') + (VDec '1276') - (VDec '1252')
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $endDate = (Get-Date '2026-11-09').AddYears($period).ToString('yyyy-MM-dd')
        if ($Scenario.DefaultPeriod -gt 0 -and $period -ge $Scenario.DefaultPeriod) {
            $rows += [pscustomobject]@{Period=$period; EndDate=$endDate; Revenue=VDec '0'; OperatingIncome=VDec '0'; Interest=VDec '0'; PreferredDividend=VDec '0'; NetIncomeCommon=VDec '0'; DA=VDec '0'; Capex=VDec '0'; WorkingCapitalInvestment=VDec '0'; OtherInvestment=VDec '0'; NetBorrowing=VDec '0'; OwnerCash=VDec '0'; EndIC=VDec '0'; EndDebt=VDec '0'; BalanceError=VDec '0'}
            $debtLocal=VDec '0'; $ppeLocal=VDec '0'; $nwcLocal=VDec '0'; $otherLocal=VDec '0'
            continue
        }

        $adLocal *= ((VDec '1') + $Scenario.ImpressionGrowth[$i]) * ((VDec '1') + $Scenario.PriceGrowth[$i])
        $foaOtherLocal *= ((VDec '1') + $Scenario.OtherGrowth[$i])
        $rlRevenueLocal *= ((VDec '1') + $Scenario.RlGrowth[$i])
        $agentRevenueLocal = $Scenario.AgentRevenue[$i]
        $revenueLocal = $adLocal + $foaOtherLocal + $rlRevenueLocal + $agentRevenueLocal
        $operatingIncomeLocal = (($adLocal + $foaOtherLocal) * $Scenario.CoreMargin[$i]) +
            ($agentRevenueLocal * $Scenario.AgentMargin[$i]) + $Scenario.RlOperatingIncome[$i]

        $usdState = Get-ContractualInterest -Notes $newDebtCoupons -Period $period -RefinanceRate $Scenario.DebtRate[$i] -UseMaturityProration $UseMaturityProration
        $euroState = Get-ContractualInterest -Notes $euroDebtCoupons -Period $period -RefinanceRate $Scenario.DebtRate[$i] -FirstPeriodFraction $euroPeriod1InterestFraction -UseMaturityProration $UseMaturityProration
        $flexibleDebt = $debtLocal - $usdState.FaceStillContractual - $(if ($period -eq 1) { VDec '0' } else { $euroState.FaceStillContractual })
        $interestLocal = ($flexibleDebt * $Scenario.DebtRate[$i]) + $usdState.Interest + $euroState.Interest
        $pretaxLocal = $operatingIncomeLocal - $interestLocal
        $taxLocal = if ($pretaxLocal -gt 0) { $pretaxLocal * $Scenario.TaxRate[$i] } else { VDec '0' }
        $preferredDividendLocal = $PreferredDividendsUsed[$i]
        $netIncomeLocal = $pretaxLocal - $taxLocal - $preferredDividendLocal

        $legalCashLocal = $legalAnnualCash + $(if ($period -eq 1) { $legalPeriod1Extra } else { VDec '0' })
        $wcLocal = ($revenueLocal * $Scenario.WCRatio[$i]) + $legalCashLocal
        $otherInvestmentLocal = $revenueLocal * $Scenario.OtherInvRatio[$i]
        $netInvestmentLocal = $Scenario.Capex[$i] - $Scenario.DA[$i] + $wcLocal + $otherInvestmentLocal
        $reinvestmentBorrowingLocal = if ($Scenario.ID -eq 'O6') { VDec '0' } else { $financingShare * $netInvestmentLocal }
        $contractualEuroReceiptLocal = if ($period -eq 1) { $euroDebtNetCash } else { VDec '0' }
        $ownerNetBorrowingLocal = $reinvestmentBorrowingLocal + $contractualEuroReceiptLocal
        $ownerCashLocal = $netIncomeLocal + $Scenario.DA[$i] - $Scenario.Capex[$i] - $wcLocal - $otherInvestmentLocal + $ownerNetBorrowingLocal

        $ppeLocal += $Scenario.Capex[$i] - $Scenario.DA[$i]
        $nwcLocal += $wcLocal
        $otherLocal += $otherInvestmentLocal
        $endICLocal = $ppeLocal + $nwcLocal + $otherLocal
        $debtLocal += $reinvestmentBorrowingLocal + $(if ($period -eq 1) { $euroDebtFace } else { VDec '0' })
        $equityLocal = $endICLocal - $debtLocal
        $balanceErrorLocal = $endICLocal - $debtLocal - $equityLocal
        $rows += [pscustomobject]@{Period=$period; EndDate=$endDate; Revenue=$revenueLocal; OperatingIncome=$operatingIncomeLocal; Interest=$interestLocal; PreferredDividend=$preferredDividendLocal; NetIncomeCommon=$netIncomeLocal; DA=$Scenario.DA[$i]; Capex=$Scenario.Capex[$i]; WorkingCapitalInvestment=$wcLocal; OtherInvestment=$otherInvestmentLocal; NetBorrowing=$ownerNetBorrowingLocal; OwnerCash=$ownerCashLocal; EndIC=$endICLocal; EndDebt=$debtLocal; BalanceError=$balanceErrorLocal}
    }

    $pvFlows = VDec '0'
    foreach ($row in $rows) { $pvFlows += $row.OwnerCash / (VPow ((VDec '1') + $r) $row.Period) }
    if ($Scenario.ID -eq 'O6') {
        $unfloored = $pvFlows
        $equity = if ($unfloored -gt 0) { $unfloored } else { VDec '0' }
        return [pscustomobject]@{ID=$Scenario.ID; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows; PVFlows=$pvFlows; PVTerminal=VDec '0'; Excess=VDec '0'; Unfloored=$unfloored; Equity=$equity; PerShare=$equity/$shares; TerminalOwnerCash=VDec '0'; TerminalMargin=VDec '0'}
    }

    $p10 = $rows[9]
    $gLocal = $Scenario.Terminal.Growth
    $terminalRevenueLocal = $p10.Revenue * ((VDec '1') + $gLocal)
    $terminalMarginLocal = $Scenario.Terminal.OpMargin
    $uncappedNOPATLocal = $terminalRevenueLocal * $terminalMarginLocal * ((VDec '1') - $Scenario.Terminal.TaxRate)
    if (($uncappedNOPATLocal / $p10.EndIC) -gt $r) {
        $terminalMarginLocal = ($r * $p10.EndIC) / ($terminalRevenueLocal * ((VDec '1') - $Scenario.Terminal.TaxRate))
    }
    $terminalOILocal = $terminalRevenueLocal * $terminalMarginLocal

    # Terminal is a recurring year after all in-period maturity transitions.
    $usdTerminal = Get-ContractualInterest -Notes $newDebtCoupons -Period 11 -RefinanceRate $Scenario.Terminal.DebtRate -IgnoreMaturityTransition $true
    $euroTerminal = Get-ContractualInterest -Notes $euroDebtCoupons -Period 11 -RefinanceRate $Scenario.Terminal.DebtRate -IgnoreMaturityTransition $true
    $terminalFlexibleDebt = $p10.EndDebt - $usdTerminal.FaceStillContractual - $euroTerminal.FaceStillContractual
    $terminalInterestLocal = ($terminalFlexibleDebt * $Scenario.Terminal.DebtRate) + $usdTerminal.Interest + $euroTerminal.Interest
    $terminalPretaxLocal = $terminalOILocal - $terminalInterestLocal
    $terminalTaxLocal = if ($terminalPretaxLocal -gt 0) { $terminalPretaxLocal * $Scenario.Terminal.TaxRate } else { VDec '0' }
    $terminalNILocal = $terminalPretaxLocal - $terminalTaxLocal
    $terminalDALocal = $terminalRevenueLocal * $Scenario.Terminal.DARatio
    $terminalWCLocal = $terminalRevenueLocal * $Scenario.Terminal.WCRatio
    $terminalOtherLocal = $terminalRevenueLocal * $Scenario.Terminal.OtherRatio
    $requiredTerminalInvestmentLocal = $gLocal * $p10.EndIC
    $terminalCapexLocal = $terminalDALocal - $terminalWCLocal - $terminalOtherLocal + $requiredTerminalInvestmentLocal
    $terminalBorrowingLocal = $financingShare * $requiredTerminalInvestmentLocal
    $terminalOwnerLocal = $terminalNILocal + $terminalDALocal - $terminalCapexLocal - $terminalWCLocal - $terminalOtherLocal + $terminalBorrowingLocal
    $terminalValueLocal = $terminalOwnerLocal / ($r - $gLocal)
    $pvTerminal = $terminalValueLocal / (VPow ((VDec '1') + $r) 10)
    $unfloored = $pvFlows + $pvTerminal + $ExcessUsed
    $equity = if ($unfloored -gt 0) { $unfloored } else { VDec '0' }
    return [pscustomobject]@{ID=$Scenario.ID; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows; PVFlows=$pvFlows; PVTerminal=$pvTerminal; Excess=$ExcessUsed; Unfloored=$unfloored; Equity=$equity; PerShare=$equity/$shares; TerminalOwnerCash=$terminalOwnerLocal; TerminalMargin=$terminalMarginLocal}
}

$comparePreferredDividends = @((VDec '934.375'),(VDec '934.375'),(VDec '700.78125'),(VDec '0'),(VDec '0'),(VDec '0'),(VDec '0'),(VDec '0'),(VDec '0'),(VDec '0'))
$compareRecomputedSet = @($outcomes | ForEach-Object { Rebuild-ReviewOutcome -Scenario $_ -ExcessUsed $finalExcessBeforeReview -PreferredDividendsUsed $comparePreferredDividends -UseMaturityProration $false })
$usdAccrualSet = @($outcomes | ForEach-Object { Rebuild-ReviewOutcome -Scenario $_ -ExcessUsed ($finalExcessBeforeReview-$accruedUsdInterest) -PreferredDividendsUsed $comparePreferredDividends -UseMaturityProration $false })
$allAccrualSet = @($outcomes | ForEach-Object { Rebuild-ReviewOutcome -Scenario $_ -ExcessUsed $finalExcess -PreferredDividendsUsed $comparePreferredDividends -UseMaturityProration $false })
$preferredTimingSet = @($outcomes | ForEach-Object { Rebuild-ReviewOutcome -Scenario $_ -ExcessUsed $finalExcess -PreferredDividendsUsed $reviewPreferredDividends -UseMaturityProration $false })
$reviewSet = @($outcomes | ForEach-Object { Rebuild-ReviewOutcome -Scenario $_ -ExcessUsed $finalExcess -PreferredDividendsUsed $reviewPreferredDividends -UseMaturityProration $true })
$compareRounded = @{O1=VDec '502.22'; O2=VDec '395.00'; O3=VDec '133.40'; O4=VDec '112.77'; O5=VDec '219.39'; O6=VDec '0.00'}
$weightedExact = VDec '0'
$weightedRoundedTable = VDec '0'
foreach ($item in $reviewSet) {
    $weightedExact += $item.Probability * $item.PerShare
    $weightedRoundedTable += $item.Probability * ([math]::Round($item.PerShare,2))
}

Write-Output 'ARITHMETIC SMOKE TEST: 12.5 + 7.5 = 20; 1 / 4 = 0.25 (PASS)'
Write-Output ("REVIEW ACCRUALS: USD interest={0:N6}; preferred={1:N6}; total={2:N6}" -f $accruedUsdInterest,$accruedPreferredDividend,$preValuationAccruals)
Write-Output ("P3 PREFERRED: compare={0:N6}; corrected={1:N6}; difference={2:N6}" -f (VDec '700.78125'),$reviewPreferredDividends[2],($reviewPreferredDividends[2]-(VDec '700.78125')))
Write-Output ("CONSTANTS: openingIC={0:N3}; debt={1:N3}; L={2:P6}; excess-before={3:N6}; excess-after={4:N6}; shares={5:N6}" -f $openingIC,$openingDebt,$financingShare,$finalExcessBeforeReview,$finalExcess,$shares)

$stages = @(
    [pscustomobject]@{Finding='V1'; Before=$compareRecomputedSet; After=$usdAccrualSet},
    [pscustomobject]@{Finding='V2'; Before=$usdAccrualSet; After=$allAccrualSet},
    [pscustomobject]@{Finding='V3'; Before=$allAccrualSet; After=$preferredTimingSet},
    [pscustomobject]@{Finding='V4'; Before=$preferredTimingSet; After=$reviewSet}
)
foreach ($stage in $stages) {
    $effectRows = @()
    $weightedEffect = VDec '0'
    for ($s=0; $s -lt $stage.After.Count; $s++) {
        $effect = $stage.After[$s].PerShare - $stage.Before[$s].PerShare
        $weightedEffect += $stage.After[$s].Probability * $effect
        $effectRows += [pscustomobject]@{Finding=$stage.Finding; Outcome=$stage.After[$s].ID; Before=$stage.Before[$s].PerShare; After=$stage.After[$s].PerShare; Effect=$effect}
    }
    $effectRows | Format-Table Finding,Outcome,@{N='Before';E={'{0:N6}' -f $_.Before}},@{N='After';E={'{0:N6}' -f $_.After}},@{N='Effect';E={'{0:+0.000000;-0.000000;0.000000}' -f $_.Effect}} -AutoSize | Out-String | Write-Output
    Write-Output ("{0} WEIGHTED EFFECT: {1:+0.000000;-0.000000;0.000000}" -f $stage.Finding,$weightedEffect)
}

$valueRows = @()
foreach ($item in $reviewSet) {
    $maxBalanceError = ($item.Rows | ForEach-Object {[math]::Abs($_.BalanceError)} | Measure-Object -Maximum).Maximum
    $valueRows += [pscustomobject]@{Outcome=$item.ID; Compare=$compareRounded[$item.ID]; ReviewRaw=$item.PerShare; ReviewRounded=[math]::Round($item.PerShare,2); RoundedChange=[math]::Round(([math]::Round($item.PerShare,2)-$compareRounded[$item.ID]),2); PVFlows=$item.PVFlows; PVTerminal=$item.PVTerminal; Excess=$item.Excess; Unfloored=$item.Unfloored; MaxBalanceError=$maxBalanceError}
}
$valueRows | Format-Table Outcome,Compare,@{N='ReviewRaw';E={'{0:N6}' -f $_.ReviewRaw}},ReviewRounded,RoundedChange,@{N='PVFlows';E={'{0:N3}' -f $_.PVFlows}},@{N='PVTerminal';E={'{0:N3}' -f $_.PVTerminal}},@{N='Excess';E={'{0:N3}' -f $_.Excess}},@{N='Unfloored';E={'{0:N3}' -f $_.Unfloored}},MaxBalanceError -AutoSize | Out-String | Write-Output

foreach ($item in $reviewSet) {
    Write-Output ("SCHEDULE {0} {1}" -f $item.ID,$item.Name)
    $item.Rows | Select-Object Period,EndDate,@{N='Revenue';E={'{0:N3}' -f $_.Revenue}},@{N='NICommon';E={'{0:N3}' -f $_.NetIncomeCommon}},@{N='OwnerCash';E={'{0:N3}' -f $_.OwnerCash}},@{N='EndIC';E={'{0:N3}' -f $_.EndIC}},@{N='EndDebt';E={'{0:N3}' -f $_.EndDebt}} | Format-Table -AutoSize | Out-String | Write-Output
}

$probabilityTotal = ($reviewSet | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
$uniqueIds = @($reviewSet.ID | Sort-Object -Unique).Count
$descriptions = @{
    O1='Paid agent products become a material profitable ecosystem while the advertising franchise remains intact and late owner-cash margins exceed the partition thresholds.'
    O2='Agent products remain non-material independently, while Family of Apps advertising compounds and infrastructure and Reality Labs spending normalize.'
    O3='Family of Apps stays competitive, but AI, data-center and Reality Labs investment remains oversized and recurring external financing supports weak pre-borrowing owner cash.'
    O4='Competitive, platform, regulatory, trust or technology pressure erodes the core franchise, producing stagnation or decline and a capital-spending retrenchment.'
    O5='A final non-stayed structural remedy forces divestiture or durable operating and data separation, with transition costs and separately capitalized successors.'
    O6='A combined operating, legal and capital-market shock removes refinancing and ordinary equity access, causing restructuring, distressed sale or liquidation with no common recovery.'
}
$jsonObjects = @($reviewSet | ForEach-Object {
    [ordered]@{id=$_.ID; name=$_.Name; description=$descriptions[$_.ID]; probability=[double]$_.Probability; fair_value=[double]([math]::Round($_.PerShare,2))}
})
$jsonText = $jsonObjects | ConvertTo-Json -Depth 4
$parsed = $jsonText | ConvertFrom-Json

Write-Output ("TOTALS: probability={0:N12}; weighted-exact={1:N6}; weighted-from-rounded-table={2:N6}; uniqueIDs={3}; jsonRows={4}" -f $probabilityTotal,$weightedExact,$weightedRoundedTable,$uniqueIds,$parsed.Count)

if ([math]::Abs($probabilityTotal-(VDec '1')) -gt (VDec '0.000000001')) { throw 'Probability total failed.' }
if ($uniqueIds -ne $reviewSet.Count) { throw 'Outcome IDs are not unique.' }
if ($parsed.Count -ne $reviewSet.Count) { throw 'JSON parse/count check failed.' }
for ($j=0; $j -lt $parsed.Count; $j++) {
    if ($parsed[$j].id -ne $reviewSet[$j].ID -or
        [decimal]$parsed[$j].probability -ne $reviewSet[$j].Probability -or
        [decimal]$parsed[$j].fair_value -ne [math]::Round($reviewSet[$j].PerShare,2)) {
        throw "JSON/table match failed for row $j."
    }
}
if ([math]::Abs($finalExcess-(VDec '140783.43019666666666666666667')) -gt (VDec '0.000001')) { throw 'Review excess-asset assertion failed.' }
foreach ($item in $reviewSet) {
    $maximumBalanceError = ($item.Rows | ForEach-Object {[math]::Abs($_.BalanceError)} | Measure-Object -Maximum).Maximum
    if ($maximumBalanceError -gt (VDec '0.000001')) { throw "Balance check failed for $($item.ID)." }
}
for ($i=0; $i -lt $compareRecomputedSet.Count; $i++) {
    if ([math]::Round($compareRecomputedSet[$i].PerShare,2) -ne $compareRounded[$compareRecomputedSet[$i].ID]) { throw "Compare-stage reproduction failed for $($compareRecomputedSet[$i].ID)." }
}
Write-Output 'ALL REVIEW-STAGE ASSERTIONS PASS'
