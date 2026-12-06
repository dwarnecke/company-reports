$ErrorActionPreference = 'Stop'

# Vertiv Stage 04 (Refute): independent arithmetic audit and corrections.
# Monetary amounts are USD millions, shares are millions, rates are decimals.
# The outcome drivers are imported from the saved Stage 03 input register, but
# every cash-flow, balance-roll, discount and terminal formula below is rebuilt.

$test = [decimal]100
1..2 | ForEach-Object { $test *= ([decimal]1 + [decimal]0.10) }
if ($test -ne [decimal]121) { throw "Decimal arithmetic test failed: $test" }

function D([string]$value) {
    return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}

# Import the stated outcome drivers and the Stage 03 results only as audit inputs.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Independently re-derived constants.
$auditRate = (D '0.0515') + (D '0.0441')
$auditShares = D '392.746774'
$auditExcessAssets = D '1511.7'
$auditOpeningDebt = D '2928.5'
$auditOpeningEquity = D '5502.0'
$auditOpeningIC = $auditOpeningEquity + $auditOpeningDebt - $auditExcessAssets
$auditL = $auditOpeningDebt / $auditOpeningIC
$taxRate = D '0.235'

# Filed TTM bridge, reconstructed from FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue = (D '10229.9') + (D '10236.6') - (D '7349.9')
    NetIncome = (D '1332.8') + (D '1652.4') - (D '887.2')
    DA = (D '308.6') + (D '331.4') - (D '220.3')
    CapexAndSoftware = (D '226.4') + (D '430.3') - (D '131.4')
    WorkingCapitalInvestment = -((D '339.3') + (D '540.5') - (D '-166.7'))
    AcquisitionReinvestment = (D '1184.8') + (D '278.1') - (D '195.7')
    NetBorrowing = (D '-20.9') + (D '12.0') - (D '-15.7')
    SBC = (D '45.9') + (D '50.5') - (D '38.7')
}
$baselineOwnerCash = $baseline.NetIncome + $baseline.DA - $baseline.CapexAndSoftware - $baseline.WorkingCapitalInvestment - $baseline.AcquisitionReinvestment + $baseline.NetBorrowing

function Get-OtherPath {
    param([pscustomobject]$Outcome, [Nullable[decimal]]$TerminalRoncOverride)
    $terminalRonc = if ($null -ne $TerminalRoncOverride) { [decimal]$TerminalRoncOverride } else { [decimal]$Outcome.TerminalRonc }
    $terminalNopatMargin = [decimal]$Outcome.EbitMargin[9] * ([decimal]1 - $taxRate)
    $terminalNetInvestmentMargin = ([decimal]$Outcome.TerminalGrowth / $terminalRonc) * $terminalNopatMargin
    $terminalOtherMargin = $terminalNetInvestmentMargin - ([decimal]$Outcome.CapexMargin[9] + [decimal]$Outcome.WcMargin[9] - [decimal]$Outcome.DaMargin[9])
    $path = [decimal[]]::new(10)
    for ($i = 0; $i -lt 10; $i++) {
        $path[$i] = [decimal]$Outcome.OtherStart + (($terminalOtherMargin - [decimal]$Outcome.OtherStart) * [decimal]$i / [decimal]9)
    }
    return ,$path
}

function Invoke-AuditDcf {
    param(
        [pscustomobject]$Outcome,
        [decimal]$OpeningDebt,
        [decimal]$OpeningInvestedCapital,
        [decimal]$LenderShare,
        [decimal]$ExcessAssets,
        [decimal]$DiscountRate,
        [bool]$UseBorrowing,
        [bool]$HoldYear5Ratios,
        [Nullable[decimal]]$TerminalRoncOverride
    )

    $otherPath = Get-OtherPath $Outcome $TerminalRoncOverride
    $runAmericas = (D '2988.8') * (D '4')
    $runApac = (D '779.3') * (D '4')
    $runEmea = (D '544.7') * (D '4')
    $runTotal = $runAmericas + $runApac + $runEmea
    $p1Revenue = ((D '4413.0') * ((D '46') / (D '92'))) + ([decimal]$Outcome.FY2027Revenue * ((D '319') / (D '365')))
    $americas = $p1Revenue * $runAmericas / $runTotal
    $apac = $p1Revenue * $runApac / $runTotal
    $emea = $p1Revenue * $runEmea / $runTotal
    $debt = $OpeningDebt
    $ic = $OpeningInvestedCapital
    $factor = [decimal]1
    $pvFlows = [decimal]0
    $rows = @()
    $maxIdentityResidual = [decimal]0
    $maxBalanceResidual = [decimal]0

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $g = $period - 2
            $americas *= ([decimal]1 + [decimal]$Outcome.AmericasGrowth[$g])
            $apac *= ([decimal]1 + [decimal]$Outcome.ApacGrowth[$g])
            $emea *= ([decimal]1 + [decimal]$Outcome.EmeaGrowth[$g])
        }
        $idx = $period - 1
        if ($HoldYear5Ratios -and $period -gt 5) { $idx = 4 }
        $revenue = $americas + $apac + $emea
        $ebit = $revenue * [decimal]$Outcome.EbitMargin[$idx]
        $debtRate = if ($period -le 2) { D '0.0513' } else { D '0.0552' }
        $interest = $debt * $debtRate
        $netIncome = ($ebit - $interest) * ([decimal]1 - $taxRate)
        $da = $revenue * [decimal]$Outcome.DaMargin[$idx]
        $capex = $revenue * [decimal]$Outcome.CapexMargin[$idx]
        $wc = $revenue * [decimal]$Outcome.WcMargin[$idx]
        $other = $revenue * $otherPath[$idx]
        $investment = $capex - $da + $wc + $other
        $borrowing = if ($UseBorrowing) { $LenderShare * $investment } else { [decimal]0 }
        $ownerCash = $netIncome + $da - $capex - $wc - $other + $borrowing

        $openingIcThisPeriod = $ic
        $openingDebtThisPeriod = $debt
        $ic += $investment
        $debt += $borrowing
        $factor *= ([decimal]1 + $DiscountRate)
        $pv = $ownerCash / $factor
        $pvFlows += $pv

        $identityResidual = [math]::Abs([double]($ownerCash - ($netIncome + $da - $capex - $wc - $other + $borrowing)))
        $balanceResidual = [math]::Max(
            [math]::Abs([double]($ic - ($openingIcThisPeriod + $investment))),
            [math]::Abs([double]($debt - ($openingDebtThisPeriod + $borrowing)))
        )
        if ([decimal]$identityResidual -gt $maxIdentityResidual) { $maxIdentityResidual = [decimal]$identityResidual }
        if ([decimal]$balanceResidual -gt $maxBalanceResidual) { $maxBalanceResidual = [decimal]$balanceResidual }
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; EBIT=$ebit; Interest=$interest; NetIncome=$netIncome
            DA=$da; Capex=$capex; WC=$wc; Other=$other; Investment=$investment
            Borrowing=$borrowing; OwnerCash=$ownerCash; IC=$ic; Debt=$debt; Factor=$factor; PV=$pv
        }
    }

    $last = $rows[-1]
    $terminalIdx = if ($HoldYear5Ratios) { 4 } else { 9 }
    $revenue11 = $last.Revenue * ([decimal]1 + [decimal]$Outcome.TerminalGrowth)
    $ebit11 = $revenue11 * [decimal]$Outcome.EbitMargin[$terminalIdx]
    $interest11 = $last.Debt * (D '0.0552')
    $netIncome11 = ($ebit11 - $interest11) * ([decimal]1 - $taxRate)
    $da11 = $revenue11 * [decimal]$Outcome.DaMargin[$terminalIdx]
    $capex11 = $revenue11 * [decimal]$Outcome.CapexMargin[$terminalIdx]
    $wc11 = $revenue11 * [decimal]$Outcome.WcMargin[$terminalIdx]
    $other11 = $revenue11 * $otherPath[$terminalIdx]
    $investment11 = $capex11 - $da11 + $wc11 + $other11
    $borrowing11 = if ($UseBorrowing) { $LenderShare * $investment11 } else { [decimal]0 }
    $ownerCash11 = $netIncome11 + $da11 - $capex11 - $wc11 - $other11 + $borrowing11
    $terminal = $ownerCash11 / ($DiscountRate - [decimal]$Outcome.TerminalGrowth)
    $pvTerminal = $terminal / $last.Factor
    $equity = $pvFlows + $pvTerminal + $ExcessAssets
    $perShare = $equity / $auditShares
    if ($perShare -lt [decimal]0) { $perShare = [decimal]0 }
    $nopat11 = $ebit11 * ([decimal]1 - $taxRate)
    $nopat10 = $last.EBIT * ([decimal]1 - $taxRate)
    $balanceRonc = ($nopat11 - $nopat10) / $investment11

    return [pscustomobject]@{
        Rows=$rows; PVFlows=$pvFlows; PVTerminal=$pvTerminal; Equity=$equity; PerShare=$perShare
        TerminalOwnerCash=$ownerCash11; TerminalInvestment=$investment11; BalanceRonc=$balanceRonc
        MaxIdentityResidual=$maxIdentityResidual; MaxBalanceResidual=$maxBalanceResidual
    }
}

# Timing correction: FY2026 adjusted FCF guidance midpoint less reported 9M adjusted FCF,
# allocated pro rata over the 46 of 92 Q4 days before the November 15 valuation date.
$fyFcfGuideMid = D '2700.0'
$nineMonthFcf = D '2230.3'
$preValuationQ4Fraction = (D '46') / (D '92')
$estimatedPreValuationFcf = ($fyFcfGuideMid - $nineMonthFcf) * $preValuationQ4Fraction
$perShareFcfCorrection = $estimatedPreValuationFcf / $auditShares

# Principal-value audit: the balance-sheet debt carrying amount is net of $26.7m
# unamortized discount/issuance costs; scheduled principal is $2,955.2m.
$grossDebt = (D '850.0') + (D '600.0') + (D '500.0') + (D '500.0') + (D '500.0') + (D '5.2')
$grossOpeningIC = $auditOpeningEquity + $grossDebt - $auditExcessAssets
$grossL = $grossDebt / $grossOpeningIC

Write-Output ("Decimal test: {0:N2}" -f $test)
Write-Output ("Rate check: {0:P4}; probability check: {1:N9}" -f $auditRate,(($outcomes | Measure-Object Probability -Sum).Sum))
Write-Output 'TTM baseline recheck:'
foreach ($key in $baseline.Keys) { Write-Output ("{0}={1:N1}" -f $key,$baseline[$key]) }
Write-Output ("Mechanical owner cash={0:N1}" -f $baselineOwnerCash)
Write-Output ("Post-balance FCF estimate={0:N2}; per-share correction={1:N6}" -f $estimatedPreValuationFcf,$perShareFcfCorrection)
Write-Output ("Debt carrying/gross={0:N1}/{1:N1}; L carrying/gross={2:P6}/{3:P6}" -f $auditOpeningDebt,$grossDebt,$auditL,$grossL)
Write-Output ''

$weightedAudit = [decimal]0
$weightedGross = [decimal]0
$weightedCorrected = [decimal]0
$auditResults = [ordered]@{}
foreach ($o in $outcomes) {
    $audit = Invoke-AuditDcf $o $auditOpeningDebt $auditOpeningIC $auditL $auditExcessAssets $auditRate $true $false $null
    $preFade = Invoke-AuditDcf $o $auditOpeningDebt $auditOpeningIC $auditL $auditExcessAssets $auditRate $true $true $null
    $gross = Invoke-AuditDcf $o $grossDebt $grossOpeningIC $grossL $auditExcessAssets $auditRate $true $false $null
    $corrected = Invoke-AuditDcf $o $grossDebt $grossOpeningIC $grossL ($auditExcessAssets + $estimatedPreValuationFcf) $auditRate $true $false $null
    $auditResults[$o.ID] = [pscustomobject]@{ Audit=$audit; PreFade=$preFade; Gross=$gross; Corrected=$corrected }
    $weightedAudit += [decimal]$o.Probability * $audit.PerShare
    $weightedGross += [decimal]$o.Probability * $gross.PerShare
    $weightedCorrected += [decimal]$o.Probability * $corrected.PerShare
    Write-Output ("{0}: model={1:N8}; audit={2:N8}; diff={3:N10}; gross-principal={4:N8}; corrected={5:N8}; pre-fade={6:N8}; CF residual={7}; BS residual={8}" -f `
        $o.ID,$results[$o.ID].Base.PerShare,$audit.PerShare,($audit.PerShare-$results[$o.ID].Base.PerShare),$gross.PerShare,$corrected.PerShare,$preFade.PerShare,$audit.MaxIdentityResidual,$audit.MaxBalanceResidual)
}
Write-Output ("Weighted: model={0:N8}; audit={1:N8}; gross-principal={2:N8}; corrected={3:N8}" -f $weightedValue,$weightedAudit,$weightedGross,$weightedCorrected)

# Quantify, but do not apply, the O1 moat challenge by setting terminal RONC to r.
$o1 = $outcomes | Where-Object ID -eq 'O1'
$o1AtHurdle = Invoke-AuditDcf $o1 $auditOpeningDebt $auditOpeningIC $auditL $auditExcessAssets $auditRate $true $false $auditRate
$moatEffectO1 = $o1AtHurdle.PerShare - $auditResults['O1'].Audit.PerShare
$moatWeightedEffect = (D '0.31') * $moatEffectO1
Write-Output ("O1 terminal RONC=r sensitivity: value={0:N8}; O1 effect={1:N8}; weighted effect={2:N8}" -f $o1AtHurdle.PerShare,$moatEffectO1,$moatWeightedEffect)

# Scale check for the O1 service-network moat. TTM product/service revenue and
# gross profit are reconstructed from FY2025 + 9M2026 - 9M2025.
$ttmProductRevenue = (D '8390.6') + (D '8419.6') - (D '6030.1')
$ttmServiceRevenue = (D '1839.3') + (D '1817.0') - (D '1319.8')
$ttmProductGrossProfit = ((D '8390.6') - (D '5447.2')) + ((D '8419.6') - (D '5307.7')) - ((D '6030.1') - (D '3980.8'))
$ttmServiceGrossProfit = ((D '1839.3') - (D '1067.5')) + ((D '1817.0') - (D '1050.9')) - ((D '1319.8') - (D '775.3'))
$productGrossMargin = $ttmProductGrossProfit / $ttmProductRevenue
$serviceGrossMargin = $ttmServiceGrossProfit / $ttmServiceRevenue
$serviceMix = $ttmServiceRevenue / ($ttmProductRevenue + $ttmServiceRevenue)
$consolidatedServicePremium = $serviceMix * ($serviceGrossMargin - $productGrossMargin)
$o1TerminalIcToRevenue = $auditResults['O1'].Audit.Rows[-1].IC / $auditResults['O1'].Audit.Rows[-1].Revenue
$afterTaxReturnLift = ($consolidatedServicePremium * ([decimal]1 - $taxRate)) / $o1TerminalIcToRevenue
Write-Output ("Service moat scale check: service mix={0:P4}; product/service GM={1:P4}/{2:P4}; consolidated premium={3:P4}; O1 terminal IC/revenue={4:P4}; after-tax return lift={5:P4}; O1 RONC-r={6:P4}" -f `
    $serviceMix,$productGrossMargin,$serviceGrossMargin,$consolidatedServicePremium,$o1TerminalIcToRevenue,$afterTaxReturnLift,((D '0.110')-$auditRate))

# Quantify, but do not apply, the disclosed maximum UIG earnout paid at P1.
$earnoutWithL = -(((D '1150.0') * ([decimal]1 - $auditL)) / ([decimal]1 + $auditRate)) / $auditShares
$earnoutNoBorrow = -((D '1150.0') / ([decimal]1 + $auditRate)) / $auditShares
Write-Output ("UIG earnout P1 bound/share: with-L={0:N8}; no-borrow={1:N8}" -f $earnoutWithL,$earnoutNoBorrow)

# Sequential change-log amounts.
Write-Output 'Sequential changes:'
foreach ($o in $outcomes) {
    $debtEffect = $auditResults[$o.ID].Gross.PerShare - $auditResults[$o.ID].Audit.PerShare
    $timingEffect = $auditResults[$o.ID].Corrected.PerShare - $auditResults[$o.ID].Gross.PerShare
    Write-Output ("{0}: debt={1:N8}; timing={2:N8}" -f $o.ID,$debtEffect,$timingEffect)
}
Write-Output ("Weighted changes: debt={0:N8}; timing={1:N8}" -f ($weightedGross-$weightedAudit),($weightedCorrected-$weightedGross))
