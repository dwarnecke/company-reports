$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META compare-stage calculations. USD amounts are millions except per-share
# values. The model file supplies only the already-stated outcome assumptions.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')

function CDec([string]$Value) { return [decimal]$Value }
function CPow([decimal]$Base, [int]$Exponent) {
    $value = CDec '1'
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $value *= $Base } }
    return $value
}

# Required decimal smoke test before material calculations.
if (((CDec '12.5') + (CDec '7.5')) -ne (CDec '20') -or
    ((CDec '1') / (CDec '4')) -ne (CDec '0.25')) {
    throw 'Decimal arithmetic smoke test failed.'
}

# Refute-stage corrections carried forward.
$legalAnnualCash = CDec '1270'
$legalPeriod1Extra = CDec '75'
$operatingDataCenterVenture = CDec '4732'
$knownPreferredDiscount = CDec '41.625'

# Outside discrepancies confirmed by pre-valuation SEC filings.
$newDebtFace = CDec '15000'
$newDebtNetCash = CDec '14938' # Prospectus capitalization table: 26,160 - 11,222.
$newDebtCoupons = @(
    [pscustomobject]@{Face=CDec '3250'; Coupon=CDec '0.0585'; RefinancePeriod=6},
    [pscustomobject]@{Face=CDec '3250'; Coupon=CDec '0.0625'; RefinancePeriod=8},
    [pscustomobject]@{Face=CDec '4000'; Coupon=CDec '0.0655'; RefinancePeriod=11},
    [pscustomobject]@{Face=CDec '1750'; Coupon=CDec '0.0735'; RefinancePeriod=21},
    [pscustomobject]@{Face=CDec '2750'; Coupon=CDec '0.0750'; RefinancePeriod=31}
)
$eurUsdAtValuation = CDec '1.1193' # ECB reference rate, 2026-11-09.
$euroDebtNetCash = (CDec '8960') * $eurUsdAtValuation
$euroDebtFace = (CDec '9000') * $eurUsdAtValuation
$euroDebtCoupons = @(
    [pscustomobject]@{FaceEUR=CDec '1750'; Coupon=CDec '0.0430'; RefinancePeriod=5},
    [pscustomobject]@{FaceEUR=CDec '1250'; Coupon=CDec '0.0465'; RefinancePeriod=7},
    [pscustomobject]@{FaceEUR=CDec '1000'; Coupon=CDec '0.0490'; RefinancePeriod=9},
    [pscustomobject]@{FaceEUR=CDec '1750'; Coupon=CDec '0.0540'; RefinancePeriod=12},
    [pscustomobject]@{FaceEUR=CDec '1750'; Coupon=CDec '0.0605'; RefinancePeriod=18},
    [pscustomobject]@{FaceEUR=CDec '1500'; Coupon=CDec '0.0640'; RefinancePeriod=39}
)
$euroPeriod1InterestFraction = (CDec '362') / (CDec '365')
$additionalPreferredNetCash = CDec '1869'
$initialPreferredEstimatedExpenses = CDec '4'
$additionalPreferredMaxShares = CDec '3'
$additionalPreferredAnnualDividend = CDec '121.875'
$additionalPreferredPeriod3Dividend = CDec '91.40625'

function Get-FixedDebtState([int]$Period) {
    $face = CDec '0'
    $interest = CDec '0'
    foreach ($note in $newDebtCoupons) {
        if ($Period -lt $note.RefinancePeriod) {
            $face += $note.Face
            $interest += $note.Face * $note.Coupon
        }
    }
    return [pscustomobject]@{Face=$face; Interest=$interest}
}

function Get-EuroFixedDebtState([int]$Period) {
    $face = CDec '0'
    $interest = CDec '0'
    foreach ($note in $euroDebtCoupons) {
        if ($Period -lt $note.RefinancePeriod) {
            $face += $note.FaceEUR * $eurUsdAtValuation
            $interest += $note.FaceEUR * $note.Coupon * $eurUsdAtValuation
        }
    }
    return [pscustomobject]@{Face=$face; Interest=$interest}
}

function Rebuild-CompareOutcome {
    param(
        [Parameter(Mandatory=$true)]$Scenario,
        [bool]$IncludeDebtOffering,
        [bool]$IncludeEuroOffering,
        [bool]$IncludePreferredOption,
        [bool]$CapTerminalRONIC = $true
    )

    $openingPPELocal = CDec '253222'
    $openingNWCLocal = (CDec '22716') + (CDec '14735') - (CDec '19097') - (CDec '41392')
    $openingOtherLocal = (CDec '35798') + $operatingDataCenterVenture
    $openingICLocal = $openingPPELocal + $openingNWCLocal + $openingOtherLocal
    $debtLocal = (CDec '83669') + $(if ($IncludeDebtOffering) { $newDebtFace } else { CDec '0' })
    $financingShareLocal = $debtLocal / $openingICLocal
    $sharesLocal = $dilutedSharesMM + $(if ($IncludePreferredOption) { $additionalPreferredMaxShares } else { CDec '0' })
    $excessLocal = $excessAssets - $operatingDataCenterVenture - $knownPreferredDiscount
    if ($IncludeDebtOffering) { $excessLocal += $newDebtNetCash }
    if ($IncludePreferredOption) { $excessLocal += $additionalPreferredNetCash - $initialPreferredEstimatedExpenses }

    $ppeLocal = $openingPPELocal
    $nwcLocal = $openingNWCLocal
    $otherLocal = $openingOtherLocal
    $adLocal = (CDec '196175') + (CDec '177449') - (CDec '138037')
    $foaOtherLocal = (CDec '2584') + (CDec '2987') - (CDec '1784')
    $rlRevenueLocal = (CDec '2207') + (CDec '1276') - (CDec '1252')
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        if ($Scenario.DefaultPeriod -gt 0 -and $period -ge $Scenario.DefaultPeriod) {
            $rows += [pscustomobject]@{Period=$period; Revenue=CDec '0'; OperatingIncome=CDec '0'; Interest=CDec '0'; PreferredDividend=CDec '0'; NetIncomeCommon=CDec '0'; OwnerCash=CDec '0'; EndIC=CDec '0'; EndDebt=CDec '0'}
            $debtLocal=CDec '0'; $ppeLocal=CDec '0'; $nwcLocal=CDec '0'; $otherLocal=CDec '0'
            continue
        }

        $adLocal *= ((CDec '1') + $Scenario.ImpressionGrowth[$i]) * ((CDec '1') + $Scenario.PriceGrowth[$i])
        $foaOtherLocal *= ((CDec '1') + $Scenario.OtherGrowth[$i])
        $rlRevenueLocal *= ((CDec '1') + $Scenario.RlGrowth[$i])
        $agentRevenueLocal = $Scenario.AgentRevenue[$i]
        $revenueLocal = $adLocal + $foaOtherLocal + $rlRevenueLocal + $agentRevenueLocal
        $operatingIncomeLocal = (($adLocal + $foaOtherLocal) * $Scenario.CoreMargin[$i]) +
            ($agentRevenueLocal * $Scenario.AgentMargin[$i]) + $Scenario.RlOperatingIncome[$i]

        if ($IncludeDebtOffering) {
            $fixed = Get-FixedDebtState $period
            if ($IncludeEuroOffering) {
                $euroFixed = Get-EuroFixedDebtState $period
                if ($period -eq 1) {
                    # The euro notes settle on 2026-11-12, so they are not part
                    # of valuation-date debt but accrue for almost all of P1.
                    $flexibleDebt = $debtLocal - $fixed.Face
                    $interestLocal = ($flexibleDebt * $Scenario.DebtRate[$i]) + $fixed.Interest + ($euroFixed.Interest * $euroPeriod1InterestFraction)
                } else {
                    $flexibleDebt = $debtLocal - $fixed.Face - $euroFixed.Face
                    $interestLocal = ($flexibleDebt * $Scenario.DebtRate[$i]) + $fixed.Interest + $euroFixed.Interest
                }
            } else {
                $flexibleDebt = $debtLocal - $fixed.Face
                $interestLocal = ($flexibleDebt * $Scenario.DebtRate[$i]) + $fixed.Interest
            }
        } else {
            $interestLocal = $debtLocal * $Scenario.DebtRate[$i]
        }
        $pretaxLocal = $operatingIncomeLocal - $interestLocal
        $taxLocal = if ($pretaxLocal -gt 0) { $pretaxLocal * $Scenario.TaxRate[$i] } else { CDec '0' }
        $preferredDividendLocal = $preferredDividends[$i]
        if ($IncludePreferredOption) {
            if ($period -le 2) { $preferredDividendLocal += $additionalPreferredAnnualDividend }
            elseif ($period -eq 3) { $preferredDividendLocal += $additionalPreferredPeriod3Dividend }
        }
        $netIncomeLocal = $pretaxLocal - $taxLocal - $preferredDividendLocal

        $legalCashLocal = $legalAnnualCash + $(if ($period -eq 1) { $legalPeriod1Extra } else { CDec '0' })
        $wcLocal = ($revenueLocal * $Scenario.WCRatio[$i]) + $legalCashLocal
        $otherInvestmentLocal = $revenueLocal * $Scenario.OtherInvRatio[$i]
        $netInvestmentLocal = $Scenario.Capex[$i] - $Scenario.DA[$i] + $wcLocal + $otherInvestmentLocal
        $reinvestmentBorrowingLocal = if ($Scenario.ID -eq 'O6') { CDec '0' } else { $financingShareLocal * $netInvestmentLocal }
        $contractualEuroReceiptLocal = if ($IncludeEuroOffering -and $period -eq 1) { $euroDebtNetCash } else { CDec '0' }
        $ownerNetBorrowingLocal = $reinvestmentBorrowingLocal + $contractualEuroReceiptLocal
        $ownerCashLocal = $netIncomeLocal + $Scenario.DA[$i] - $Scenario.Capex[$i] - $wcLocal - $otherInvestmentLocal + $ownerNetBorrowingLocal
        $ppeLocal += $Scenario.Capex[$i] - $Scenario.DA[$i]
        $nwcLocal += $wcLocal
        $otherLocal += $otherInvestmentLocal
        $endICLocal = $ppeLocal + $nwcLocal + $otherLocal
        $debtLocal += $reinvestmentBorrowingLocal + $(if ($IncludeEuroOffering -and $period -eq 1) { $euroDebtFace } else { CDec '0' })
        $rows += [pscustomobject]@{Period=$period; Revenue=$revenueLocal; OperatingIncome=$operatingIncomeLocal; Interest=$interestLocal; PreferredDividend=$preferredDividendLocal; NetIncomeCommon=$netIncomeLocal; OwnerCash=$ownerCashLocal; EndIC=$endICLocal; EndDebt=$debtLocal}
    }

    $pvFlowsLocal = CDec '0'
    foreach ($row in $rows) { $pvFlowsLocal += $row.OwnerCash / (CPow ((CDec '1') + $r) $row.Period) }
    if ($Scenario.ID -eq 'O6') {
        $equityLocal = if ($pvFlowsLocal -lt 0) { CDec '0' } else { $pvFlowsLocal }
        return [pscustomobject]@{ID=$Scenario.ID; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows; L=$financingShareLocal; Excess=CDec '0'; Shares=$sharesLocal; PerShare=$equityLocal/$sharesLocal; TerminalMargin=CDec '0'}
    }

    $p10 = $rows[9]
    $gLocal = $Scenario.Terminal.Growth
    $terminalRevenueLocal = $p10.Revenue * ((CDec '1') + $gLocal)
    $terminalMarginLocal = $Scenario.Terminal.OpMargin
    $uncappedNOPATLocal = $terminalRevenueLocal * $terminalMarginLocal * ((CDec '1') - $Scenario.Terminal.TaxRate)
    if ($CapTerminalRONIC -and ($uncappedNOPATLocal / $p10.EndIC) -gt $r) {
        $terminalMarginLocal = ($r * $p10.EndIC) / ($terminalRevenueLocal * ((CDec '1') - $Scenario.Terminal.TaxRate))
    }
    $terminalOILocal = $terminalRevenueLocal * $terminalMarginLocal
    if ($IncludeDebtOffering) {
        $fixedTerminal = Get-FixedDebtState 11
        if ($IncludeEuroOffering) {
            $euroFixedTerminal = Get-EuroFixedDebtState 11
            $terminalInterestLocal = (($p10.EndDebt - $fixedTerminal.Face - $euroFixedTerminal.Face) * $Scenario.Terminal.DebtRate) + $fixedTerminal.Interest + $euroFixedTerminal.Interest
        } else {
            $terminalInterestLocal = (($p10.EndDebt - $fixedTerminal.Face) * $Scenario.Terminal.DebtRate) + $fixedTerminal.Interest
        }
    } else {
        $terminalInterestLocal = $p10.EndDebt * $Scenario.Terminal.DebtRate
    }
    $terminalPretaxLocal = $terminalOILocal - $terminalInterestLocal
    $terminalTaxLocal = if ($terminalPretaxLocal -gt 0) { $terminalPretaxLocal * $Scenario.Terminal.TaxRate } else { CDec '0' }
    $terminalNILocal = $terminalPretaxLocal - $terminalTaxLocal
    $terminalDALocal = $terminalRevenueLocal * $Scenario.Terminal.DARatio
    $terminalWCLocal = $terminalRevenueLocal * $Scenario.Terminal.WCRatio
    $terminalOtherLocal = $terminalRevenueLocal * $Scenario.Terminal.OtherRatio
    $requiredTerminalInvestmentLocal = $gLocal * $p10.EndIC
    $terminalCapexLocal = $terminalDALocal - $terminalWCLocal - $terminalOtherLocal + $requiredTerminalInvestmentLocal
    $terminalBorrowingLocal = $financingShareLocal * $requiredTerminalInvestmentLocal
    $terminalOwnerLocal = $terminalNILocal + $terminalDALocal - $terminalCapexLocal - $terminalWCLocal - $terminalOtherLocal + $terminalBorrowingLocal
    $terminalValueLocal = $terminalOwnerLocal / ($r - $gLocal)
    $equityLocal = $pvFlowsLocal + ($terminalValueLocal / (CPow ((CDec '1') + $r) 10)) + $excessLocal
    if ($equityLocal -lt 0) { $equityLocal = CDec '0' }
    return [pscustomobject]@{ID=$Scenario.ID; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows; L=$financingShareLocal; Excess=$excessLocal; Shares=$sharesLocal; PerShare=$equityLocal/$sharesLocal; TerminalMargin=$terminalMarginLocal}
}

function Build-CompareSet([bool]$Debt, [bool]$Euro, [bool]$Preferred, [bool]$CapRONIC = $true) {
    return @($outcomes | ForEach-Object { Rebuild-CompareOutcome -Scenario $_ -IncludeDebtOffering $Debt -IncludeEuroOffering $Euro -IncludePreferredOption $Preferred -CapTerminalRONIC $CapRONIC })
}
function Compare-WeightedValue($Set) {
    $total = CDec '0'
    foreach ($item in $Set) { $total += $item.Probability * $item.PerShare }
    return $total
}

$refuteSet = Build-CompareSet $false $false $false $true
$debtSet = Build-CompareSet $true $false $false $true
$euroSet = Build-CompareSet $true $true $false $true
$finalSet = Build-CompareSet $true $true $true $true
$wideMoatDiagnosticSet = Build-CompareSet $true $true $true $false

# Consensus re-basing: P1 is 2026-11-10 through 2027-11-09; P2 is
# 2027-11-10 through 2028-11-09. FY2026 consensus is combined with filed 9M26.
$consFY26Revenue = CDec '256876'
$consFY27Revenue = CDec '312630'
$consFY28Revenue = CDec '372606'
$consFY26NI = CDec '75011'
$consFY27NI = CDec '88422'
$consFY28NI = CDec '102469'
$filed9M26Revenue = CDec '181712'
$filed9M26NI = CDec '52481'
$q4DaysRemaining = CDec '52'
$q4Days = CDec '92'
$days2027ThroughNov9 = CDec '313'
$days2027 = CDec '365'
$days2028ThroughNov9 = CDec '314'
$days2028 = CDec '366'
$consensus = @(
    [pscustomobject]@{Period=1; Revenue=(($consFY26Revenue-$filed9M26Revenue)*$q4DaysRemaining/$q4Days)+($consFY27Revenue*$days2027ThroughNov9/$days2027); NI=(($consFY26NI-$filed9M26NI)*$q4DaysRemaining/$q4Days)+($consFY27NI*$days2027ThroughNov9/$days2027)},
    [pscustomobject]@{Period=2; Revenue=($consFY27Revenue*$q4DaysRemaining/$days2027)+($consFY28Revenue*$days2028ThroughNov9/$days2028); NI=($consFY27NI*$q4DaysRemaining/$days2027)+($consFY28NI*$days2028ThroughNov9/$days2028)}
)

Write-Output 'ARITHMETIC SMOKE TEST: 12.5 + 7.5 = 20; 1 / 4 = 0.25 (PASS)'
Write-Output ("NEW DEBT: face={0:N3}; net cash={1:N3}; annual coupon={2:N6}" -f $newDebtFace,$newDebtNetCash,(($newDebtCoupons | ForEach-Object {$_.Face*$_.Coupon} | Measure-Object -Sum).Sum))
Write-Output ("EURO DEBT: FX={0:N4}; faceUSD={1:N3}; P1 net receiptUSD={2:N3}; annual couponUSD={3:N6}" -f $eurUsdAtValuation,$euroDebtFace,$euroDebtNetCash,(($euroDebtCoupons | ForEach-Object {$_.FaceEUR*$_.Coupon*$eurUsdAtValuation} | Measure-Object -Sum).Sum))
Write-Output ("PREFERRED OPTION: net cash less initial expenses={0:N3}; max shares={1:N3}; annual dividend={2:N3}" -f ($additionalPreferredNetCash-$initialPreferredEstimatedExpenses),$additionalPreferredMaxShares,$additionalPreferredAnnualDividend)
Write-Output ("LEVERAGE: refute={0:P6}; debt corrected={1:P6}" -f $refuteSet[0].L,$debtSet[0].L)
Write-Output ("EXCESS ASSETS: refute={0:N3}; debt corrected={1:N3}; final={2:N3}" -f $refuteSet[0].Excess,$debtSet[0].Excess,$finalSet[0].Excess)
Write-Output ("SHARES: refute={0:N6}; final={1:N6}" -f $refuteSet[0].Shares,$finalSet[0].Shares)

$valueRows = @()
for ($i=0; $i -lt $finalSet.Count; $i++) {
    $valueRows += [pscustomobject]@{
        Outcome=$finalSet[$i].ID
        Refute=[math]::Round($refuteSet[$i].PerShare,2)
        DebtCorrected=[math]::Round($debtSet[$i].PerShare,2)
        DebtEffect=[math]::Round($debtSet[$i].PerShare-$refuteSet[$i].PerShare,2)
        EuroCorrected=[math]::Round($euroSet[$i].PerShare,2)
        EuroEffect=[math]::Round($euroSet[$i].PerShare-$debtSet[$i].PerShare,2)
        Final=[math]::Round($finalSet[$i].PerShare,2)
        PreferredEffect=[math]::Round($finalSet[$i].PerShare-$euroSet[$i].PerShare,2)
    }
}
$valueRows | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("WEIGHTED: refute={0:N2}; debt={1:N2}; euro={2:N2}; final={3:N2}; debt effect={4:N2}; euro effect={5:N2}; preferred effect={6:N2}" -f (Compare-WeightedValue $refuteSet),(Compare-WeightedValue $debtSet),(Compare-WeightedValue $euroSet),(Compare-WeightedValue $finalSet),((Compare-WeightedValue $debtSet)-(Compare-WeightedValue $refuteSet)),((Compare-WeightedValue $euroSet)-(Compare-WeightedValue $debtSet)),((Compare-WeightedValue $finalSet)-(Compare-WeightedValue $euroSet)))
Write-Output ("WIDE-MOAT TERMINAL DIAGNOSTIC: capped={0:N2}; uncapped={1:N2}; effect={2:N2}" -f (Compare-WeightedValue $finalSet),(Compare-WeightedValue $wideMoatDiagnosticSet),((Compare-WeightedValue $wideMoatDiagnosticSet)-(Compare-WeightedValue $finalSet)))

foreach ($c in $consensus) {
    $weightedRevenue = CDec '0'; $weightedNI = CDec '0'
    foreach ($item in $finalSet) {
        $weightedRevenue += $item.Probability * $item.Rows[$c.Period-1].Revenue
        $weightedNI += $item.Probability * $item.Rows[$c.Period-1].NetIncomeCommon
    }
    $o2 = $finalSet | Where-Object ID -eq 'O2'
    $o2Revenue = $o2.Rows[$c.Period-1].Revenue
    $o2NI = $o2.Rows[$c.Period-1].NetIncomeCommon
    $gap = $c.NI - $o2NI
    $scale = ($c.Revenue - $o2Revenue) * ($o2NI/$o2Revenue)
    Write-Output ("P{0} CONS Rev={1:N3} NI={2:N3} EPS={3:N3}; WEIGHTED Rev={4:N3} NI={5:N3} EPS={6:N3}; O2 Rev={7:N3} NI={8:N3} EPS={9:N3}; NI gap={10:N3}; scale={11:N3}; basis+margin residual={12:N3}" -f $c.Period,$c.Revenue,$c.NI,($c.NI/$finalSet[0].Shares),$weightedRevenue,$weightedNI,($weightedNI/$finalSet[0].Shares),$o2Revenue,$o2NI,($o2NI/$finalSet[0].Shares),$gap,$scale,($gap-$scale))
}

# Assertions preserve the preceding stage and catch transcription errors.
if ([math]::Abs((Compare-WeightedValue $refuteSet)-(CDec '301.56')) -gt (CDec '0.01')) { throw 'Refute-stage carry-forward failed.' }
if ($newDebtFace -ne (CDec '15000') -or $newDebtNetCash -ne (CDec '14938')) { throw 'Debt input check failed.' }
if ([math]::Abs(($finalSet[0].Shares-(CDec '2646.241253'))) -gt (CDec '0.000001')) { throw 'Share-count check failed.' }
if ([math]::Abs(($finalSet[0].Excess-(CDec '140825.732'))) -gt (CDec '0.001')) { throw 'Excess-asset check failed.' }
Write-Output 'ALL COMPARE-STAGE ASSERTIONS PASS'
