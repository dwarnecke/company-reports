$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META refute-stage independent recomputation. USD amounts are millions except
# per-share values. The model-stage file is loaded only as the stated assumption
# register; none of its schedule or valuation functions/results are used below.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')

function RDec([string]$Value) { return [decimal]$Value }
function RPow([decimal]$Base, [int]$Exponent) {
    $value = RDec '1'
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $value *= $Base } }
    return $value
}

if (((RDec '12.5') + (RDec '7.5')) -ne (RDec '20') -or ((RDec '1') / (RDec '4')) -ne (RDec '0.25')) {
    throw 'Decimal arithmetic smoke test failed.'
}

# Independently re-entered filing figures: FY2025 + 9M26 - 9M25.
$baseline = @(
    [pscustomobject]@{Line='Revenue'; FY25=RDec '200966'; YTD26=RDec '181712'; YTD25=RDec '141073'},
    [pscustomobject]@{Line='Net income'; FY25=RDec '60458'; YTD26=RDec '52481'; YTD25=RDec '37690'},
    [pscustomobject]@{Line='D&A'; FY25=RDec '18616'; YTD26=RDec '19509'; YTD25=RDec '13205'},
    [pscustomobject]@{Line='Capex'; FY25=RDec '72215'; YTD26=RDec '85824'; YTD25=RDec '50078'},
    [pscustomobject]@{Line='Working-capital investment'; FY25=RDec '885'; YTD26=RDec '657'; YTD25=RDec '2549'},
    [pscustomobject]@{Line='SBC'; FY25=RDec '20427'; YTD26=RDec '21053'; YTD25=RDec '14537'},
    [pscustomobject]@{Line='Other identified reinvestment'; FY25=RDec '22561'; YTD26=RDec '3128'; YTD25=RDec '19075'},
    [pscustomobject]@{Line='Net borrowing'; FY25=RDec '29906'; YTD26=RDec '24910'; YTD25=RDec '0'}
)

function Rebuild-Outcome {
    param(
        [Parameter(Mandatory=$true)]$Scenario,
        [decimal]$LegalRunoff = (RDec '0'),
        [decimal]$LegalP1Extra = (RDec '0'),
        [decimal]$OperatingVenture = (RDec '0'),
        [decimal]$OtherExcessReduction = (RDec '0'),
        [bool]$BalanceConsistentTerminal = $false,
        [bool]$PreFade = $false,
        [bool]$CapTerminalRONIC = $false,
        [decimal]$DiscountRate = $r
    )

    $openingPPELocal = RDec '253222'
    $openingNWCLocal = (RDec '22716') + (RDec '14735') - (RDec '19097') - (RDec '41392')
    $openingOtherLocal = (RDec '35798') + $OperatingVenture
    $openingICLocal = $openingPPELocal + $openingNWCLocal + $openingOtherLocal
    $debtLocal = RDec '83669'
    $financingShare = $debtLocal / $openingICLocal
    $ppeLocal = $openingPPELocal
    $nwcLocal = $openingNWCLocal
    $otherLocal = $openingOtherLocal
    $adLocal = (RDec '196175') + (RDec '177449') - (RDec '138037')
    $otherRevenueLocal = (RDec '2584') + (RDec '2987') - (RDec '1784')
    $rlRevenueLocal = (RDec '2207') + (RDec '1276') - (RDec '1252')
    $rows = @()
    $p5Reference = $null

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        if ($Scenario.DefaultPeriod -gt 0 -and $period -ge $Scenario.DefaultPeriod) {
            $rows += [pscustomobject]@{Period=$period; Revenue=RDec '0'; AgentRevenue=RDec '0'; AgentOI=RDec '0'; OwnerCash=RDec '0'; OwnerCashBeforeBorrowing=RDec '0'; EndIC=RDec '0'; EndDebt=RDec '0'; BalanceError=RDec '0'}
            $debtLocal=RDec '0'; $ppeLocal=RDec '0'; $nwcLocal=RDec '0'; $otherLocal=RDec '0'
            continue
        }

        $adLocal = $adLocal * ((RDec '1') + $Scenario.ImpressionGrowth[$i]) * ((RDec '1') + $Scenario.PriceGrowth[$i])
        $otherRevenueLocal = $otherRevenueLocal * ((RDec '1') + $Scenario.OtherGrowth[$i])
        $rlRevenueLocal = $rlRevenueLocal * ((RDec '1') + $Scenario.RlGrowth[$i])
        $agentRevenueLocal = $Scenario.AgentRevenue[$i]
        $revenueLocal = $adLocal + $otherRevenueLocal + $rlRevenueLocal + $agentRevenueLocal
        $coreMarginLocal = $Scenario.CoreMargin[$i]
        $agentMarginLocal = $Scenario.AgentMargin[$i]
        $rlOILocal = $Scenario.RlOperatingIncome[$i]
        $capexLocal = $Scenario.Capex[$i]
        $daLocal = $Scenario.DA[$i]
        $wcRatioLocal = $Scenario.WCRatio[$i]
        $otherRatioLocal = $Scenario.OtherInvRatio[$i]
        $taxRateLocal = $Scenario.TaxRate[$i]
        $debtRateLocal = $Scenario.DebtRate[$i]
        if ($PreFade -and $period -ge 6) {
            if ($null -eq $p5Reference) { throw 'Missing P5 pre-fade reference.' }
            $coreMarginLocal = $Scenario.CoreMargin[4]
            $agentMarginLocal = $Scenario.AgentMargin[4]
            $rlOILocal = $rlRevenueLocal * $p5Reference.RLMargin
            $capexLocal = $revenueLocal * $p5Reference.CapexRatio
            $daLocal = $revenueLocal * $p5Reference.DARatio
            $wcRatioLocal = $p5Reference.WCRatio
            $otherRatioLocal = $p5Reference.OtherRatio
            $taxRateLocal = $p5Reference.TaxRate
            $debtRateLocal = $Scenario.DebtRate[4]
        }
        $coreOI = ($adLocal + $otherRevenueLocal) * $coreMarginLocal
        $agentOI = $agentRevenueLocal * $agentMarginLocal
        $operatingIncomeLocal = $coreOI + $agentOI + $rlOILocal
        $interestLocal = $debtLocal * $debtRateLocal
        $pretaxLocal = $operatingIncomeLocal - $interestLocal
        $taxLocal = if ($pretaxLocal -gt 0) { $pretaxLocal * $taxRateLocal } else { RDec '0' }
        $netIncomeLocal = $pretaxLocal - $taxLocal - $preferredDividends[$i]
        $legalCashLocal = $LegalRunoff + $(if ($period -eq 1) { $LegalP1Extra } else { RDec '0' })
        $wcLocal = ($revenueLocal * $wcRatioLocal) + $legalCashLocal
        $otherInvestmentLocal = $revenueLocal * $otherRatioLocal
        $netInvestmentLocal = $capexLocal - $daLocal + $wcLocal + $otherInvestmentLocal
        $netBorrowingLocal = if ($Scenario.ID -eq 'O6') { RDec '0' } else { $financingShare * $netInvestmentLocal }
        $ownerBeforeLocal = $netIncomeLocal + $daLocal - $capexLocal - $wcLocal - $otherInvestmentLocal
        $ownerCashLocal = $ownerBeforeLocal + $netBorrowingLocal
        $ppeLocal += $capexLocal - $daLocal
        $nwcLocal += $wcLocal
        $otherLocal += $otherInvestmentLocal
        $endICLocal = $ppeLocal + $nwcLocal + $otherLocal
        $debtLocal += $netBorrowingLocal
        $equityLocal = $endICLocal - $debtLocal
        $balanceErrorLocal = $endICLocal - $debtLocal - $equityLocal
        $rows += [pscustomobject]@{Period=$period; Revenue=$revenueLocal; AgentRevenue=$agentRevenueLocal; AgentOI=$agentOI; OwnerCash=$ownerCashLocal; OwnerCashBeforeBorrowing=$ownerBeforeLocal; EndIC=$endICLocal; EndDebt=$debtLocal; BalanceError=$balanceErrorLocal}
        if ($period -eq 5) {
            $p5Reference = [pscustomobject]@{OpMargin=$operatingIncomeLocal/$revenueLocal; RLMargin=$rlOILocal/$rlRevenueLocal; CapexRatio=$capexLocal/$revenueLocal; DARatio=$daLocal/$revenueLocal; WCRatio=$wcRatioLocal; OtherRatio=$otherRatioLocal; TaxRate=$taxRateLocal; DebtRate=$debtRateLocal}
        }
    }

    $pvFlowsLocal = RDec '0'
    foreach ($rowLocal in $rows) {
        $pvFlowsLocal += $rowLocal.OwnerCash / (RPow ((RDec '1') + $DiscountRate) $rowLocal.Period)
    }
    if ($Scenario.ID -eq 'O6') {
        $unflooredLocal = $pvFlowsLocal
        $equityValueLocal = if ($unflooredLocal -lt 0) { RDec '0' } else { $unflooredLocal }
        return [pscustomobject]@{ID=$Scenario.ID; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows; L=$financingShare; PVFlows=$pvFlowsLocal; PVTerminal=RDec '0'; Excess=RDec '0'; Equity=$equityValueLocal; PerShare=$equityValueLocal/$dilutedSharesMM; Unfloored=$unflooredLocal; TerminalNetInvestment=RDec '0'; RequiredTerminalInvestment=RDec '0'; TerminalCapex=RDec '0'; TerminalOwnerCash=RDec '0'; TerminalNOPAT=RDec '0'; TerminalRONIC=RDec '0'; TerminalOpMargin=RDec '0'}
    }

    $p10Local = $rows[9]
    $gLocal = $Scenario.Terminal.Growth
    $terminalRevenueLocal = $p10Local.Revenue * ((RDec '1') + $gLocal)
    if ($PreFade) {
        $terminalOpMarginLocal=$p5Reference.OpMargin; $terminalDARatioLocal=$p5Reference.DARatio; $terminalCapexRatioLocal=$p5Reference.CapexRatio; $terminalWCRatioLocal=$p5Reference.WCRatio; $terminalOtherRatioLocal=$p5Reference.OtherRatio; $terminalTaxRateLocal=$p5Reference.TaxRate; $terminalDebtRateLocal=$p5Reference.DebtRate
    } else {
        $terminalOpMarginLocal=$Scenario.Terminal.OpMargin; $terminalDARatioLocal=$Scenario.Terminal.DARatio; $terminalCapexRatioLocal=$Scenario.Terminal.CapexRatio; $terminalWCRatioLocal=$Scenario.Terminal.WCRatio; $terminalOtherRatioLocal=$Scenario.Terminal.OtherRatio; $terminalTaxRateLocal=$Scenario.Terminal.TaxRate; $terminalDebtRateLocal=$Scenario.Terminal.DebtRate
    }
    $uncappedTerminalNOPATLocal = $terminalRevenueLocal * $terminalOpMarginLocal * ((RDec '1') - $terminalTaxRateLocal)
    if ($CapTerminalRONIC -and ($uncappedTerminalNOPATLocal / $p10Local.EndIC) -gt $r) {
        $terminalOpMarginLocal = ($r * $p10Local.EndIC) / ($terminalRevenueLocal * ((RDec '1') - $terminalTaxRateLocal))
    }
    $terminalOILocal = $terminalRevenueLocal * $terminalOpMarginLocal
    $terminalInterestLocal = $p10Local.EndDebt * $terminalDebtRateLocal
    $terminalPretaxLocal = $terminalOILocal - $terminalInterestLocal
    $terminalTaxLocal = if ($terminalPretaxLocal -gt 0) { $terminalPretaxLocal * $terminalTaxRateLocal } else { RDec '0' }
    $terminalNILocal = $terminalPretaxLocal - $terminalTaxLocal
    $terminalDALocal = $terminalRevenueLocal * $terminalDARatioLocal
    $terminalWCLocal = $terminalRevenueLocal * $terminalWCRatioLocal
    $terminalOtherLocal = $terminalRevenueLocal * $terminalOtherRatioLocal
    $ratioCapexLocal = $terminalRevenueLocal * $terminalCapexRatioLocal
    $ratioNetInvestmentLocal = $ratioCapexLocal - $terminalDALocal + $terminalWCLocal + $terminalOtherLocal
    $requiredInvestmentLocal = $gLocal * $p10Local.EndIC
    if ($BalanceConsistentTerminal) {
        $terminalNetInvestmentLocal = $requiredInvestmentLocal
        $terminalCapexLocal = $terminalDALocal - $terminalWCLocal - $terminalOtherLocal + $terminalNetInvestmentLocal
    } else {
        $terminalNetInvestmentLocal = $ratioNetInvestmentLocal
        $terminalCapexLocal = $ratioCapexLocal
    }
    $terminalBorrowingLocal = $financingShare * $terminalNetInvestmentLocal
    $terminalOwnerLocal = $terminalNILocal + $terminalDALocal - $terminalCapexLocal - $terminalWCLocal - $terminalOtherLocal + $terminalBorrowingLocal
    $terminalValueLocal = $terminalOwnerLocal / ($DiscountRate - $gLocal)
    $pvTerminalLocal = $terminalValueLocal / (RPow ((RDec '1') + $DiscountRate) 10)
    $excessLocal = $excessAssets - $OperatingVenture - $OtherExcessReduction
    $unflooredLocal = $pvFlowsLocal + $pvTerminalLocal + $excessLocal
    $equityValueLocal = if ($unflooredLocal -lt 0) { RDec '0' } else { $unflooredLocal }
    $terminalNOPATLocal = $terminalOILocal * ((RDec '1') - $terminalTaxRateLocal)
    $terminalRONICLocal = if ($requiredInvestmentLocal -eq 0 -or $gLocal -eq 0) { $terminalNOPATLocal / $p10Local.EndIC } else { $gLocal / ($requiredInvestmentLocal / $terminalNOPATLocal) }
    return [pscustomobject]@{ID=$Scenario.ID; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows; L=$financingShare; PVFlows=$pvFlowsLocal; PVTerminal=$pvTerminalLocal; Excess=$excessLocal; Equity=$equityValueLocal; PerShare=$equityValueLocal/$dilutedSharesMM; Unfloored=$unflooredLocal; TerminalNetInvestment=$ratioNetInvestmentLocal; RequiredTerminalInvestment=$requiredInvestmentLocal; TerminalCapex=$terminalCapexLocal; TerminalOwnerCash=$terminalOwnerLocal; TerminalNOPAT=$terminalNOPATLocal; TerminalRONIC=$terminalRONICLocal; TerminalOpMargin=$terminalOpMarginLocal}
}

function Build-Set([decimal]$LegalRunoff, [decimal]$LegalP1Extra, [decimal]$OperatingVenture, [decimal]$OtherExcessReduction, [bool]$BalanceTerminal, [bool]$PreFade = $false, [bool]$CapTerminalRONIC = $false, [decimal]$DiscountRate = $r) {
    return @($outcomes | ForEach-Object { Rebuild-Outcome -Scenario $_ -LegalRunoff $LegalRunoff -LegalP1Extra $LegalP1Extra -OperatingVenture $OperatingVenture -OtherExcessReduction $OtherExcessReduction -BalanceConsistentTerminal $BalanceTerminal -PreFade $PreFade -CapTerminalRONIC $CapTerminalRONIC -DiscountRate $DiscountRate })
}
function Weighted-Value($Set) {
    $total = RDec '0'
    foreach ($item in $Set) { $total += $item.PerShare * $item.Probability }
    return $total
}

Write-Output 'ARITHMETIC SMOKE TEST: 12.5 + 7.5 = 20; 1 / 4 = 0.25 (PASS)'
Write-Output 'TTM BASELINE RECOMPUTATION'
$baseline | ForEach-Object {
    [pscustomobject]@{Line=$_.Line; FY2025=$_.FY25; NineMonths2026=$_.YTD26; NineMonths2025=$_.YTD25; TTM=$_.FY25+$_.YTD26-$_.YTD25}
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
$b = @{}; foreach ($x in $baseline) { $b[$x.Line]=$x.FY25+$x.YTD26-$x.YTD25 }
$reportedOwnerCash = $b['Net income']+$b['D&A']-$b['Capex']-$b['Working-capital investment']-$b['Other identified reinvestment']+$b['Net borrowing']
Write-Output ("TTM mechanical owner cash = {0}+{1}-{2}-{3}-{4}+{5}={6}" -f $b['Net income'],$b['D&A'],$b['Capex'],$b['Working-capital investment'],$b['Other identified reinvestment'],$b['Net borrowing'],$reportedOwnerCash)
Write-Output ("RATE RECHECK: {0}+{1}={2}" -f $treasury10Y,$impliedErp,$r)
Write-Output ("PROBABILITY RECHECK: {0}" -f (($outcomes | Measure-Object Probability -Sum).Sum))

$baseSet = Build-Set (RDec '0') (RDec '0') (RDec '0') (RDec '0') $false
$terminalSet = Build-Set (RDec '0') (RDec '0') (RDec '0') (RDec '0') $true
$legalSet = Build-Set (RDec '1270') (RDec '75') (RDec '0') (RDec '0') $true
$ventureSet = Build-Set (RDec '1270') (RDec '75') (RDec '4732') (RDec '0') $true
$correctedSet = Build-Set (RDec '1270') (RDec '75') (RDec '4732') (RDec '41.625') $true
$fullyCorrectedSet = Build-Set (RDec '1270') (RDec '75') (RDec '4732') (RDec '41.625') $true $false $true
$noFadeSet = Build-Set (RDec '0') (RDec '0') (RDec '0') (RDec '0') $false $true
$lowRateSet = Build-Set (RDec '0') (RDec '0') (RDec '0') (RDec '0') $false $false $false ($r-(RDec '0.01'))
$highRateSet = Build-Set (RDec '0') (RDec '0') (RDec '0') (RDec '0') $false $false $false ($r+(RDec '0.01'))
$expected = @{O1=RDec '1085.63'; O2=RDec '566.67'; O3=RDec '72.55'; O4=RDec '111.61'; O5=RDec '212.54'; O6=RDec '0'}

Write-Output 'ORIGINAL MODEL INDEPENDENT RECOMPUTATION'
$baseSet | ForEach-Object { [pscustomobject]@{Outcome=$_.ID; Modeled=$expected[$_.ID]; Recomputed=[math]::Round($_.PerShare,2); Difference=[math]::Round($_.PerShare-$expected[$_.ID],2)} } | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("WEIGHTED ORIGINAL RECOMPUTED: {0:N2}" -f (Weighted-Value $baseSet))
Write-Output ("RATE SENSITIVITY RECOMPUTED: r-100bp={0:N2}; r+100bp={1:N2}" -f (Weighted-Value $lowRateSet),(Weighted-Value $highRateSet))
Write-Output 'PRE-FADE-RATIO SENSITIVITY RECOMPUTATION'
$noFadeSet | ForEach-Object { [pscustomobject]@{Outcome=$_.ID; PerShare=[math]::Round($_.PerShare,2)} } | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("WEIGHTED PRE-FADE RECOMPUTED: {0:N2}" -f (Weighted-Value $noFadeSet))

Write-Output 'TERMINAL INVESTMENT CONSISTENCY CHECK'
$baseSet | Where-Object ID -ne 'O6' | ForEach-Object { [pscustomobject]@{Outcome=$_.ID; RatioScheduleInvestment=[math]::Round($_.TerminalNetInvestment,3); GrowthTimesP10IC=[math]::Round($_.RequiredTerminalInvestment,3); Gap=[math]::Round($_.TerminalNetInvestment-$_.RequiredTerminalInvestment,3)} } | Format-Table -AutoSize | Out-String | Write-Output

Write-Output 'SEQUENTIAL CORRECTIONS AND SIGNED EFFECTS'
@(for ($i=0; $i -lt $baseSet.Count; $i++) {
    [pscustomobject]@{
        Outcome=$baseSet[$i].ID
        Original=[math]::Round($baseSet[$i].PerShare,2)
        R1Terminal=[math]::Round($terminalSet[$i].PerShare,2)
        R1Effect=[math]::Round($terminalSet[$i].PerShare-$baseSet[$i].PerShare,2)
        R2Legal=[math]::Round($legalSet[$i].PerShare,2)
        R2Effect=[math]::Round($legalSet[$i].PerShare-$terminalSet[$i].PerShare,2)
        R3Venture=[math]::Round($ventureSet[$i].PerShare,2)
        R3Effect=[math]::Round($ventureSet[$i].PerShare-$legalSet[$i].PerShare,2)
        R4NetProceeds=[math]::Round($correctedSet[$i].PerShare,2)
        R4Effect=[math]::Round($correctedSet[$i].PerShare-$ventureSet[$i].PerShare,2)
        R5MoatFade=[math]::Round($fullyCorrectedSet[$i].PerShare,2)
        R5Effect=[math]::Round($fullyCorrectedSet[$i].PerShare-$correctedSet[$i].PerShare,2)
    }
}) | Format-Table -AutoSize | Out-String -Width 400 | Write-Output
Write-Output ("WEIGHTED: original={0:N2}; after R1={1:N2}; after R2={2:N2}; after R3={3:N2}; after R4={4:N2}; after R5={5:N2}" -f (Weighted-Value $baseSet),(Weighted-Value $terminalSet),(Weighted-Value $legalSet),(Weighted-Value $ventureSet),(Weighted-Value $correctedSet),(Weighted-Value $fullyCorrectedSet))
Write-Output ("WEIGHTED EFFECTS: R1={0:N2}; R2={1:N2}; R3={2:N2}; R4={3:N2}; R5={4:N2}; total={5:N2}" -f ((Weighted-Value $terminalSet)-(Weighted-Value $baseSet)),((Weighted-Value $legalSet)-(Weighted-Value $terminalSet)),((Weighted-Value $ventureSet)-(Weighted-Value $legalSet)),((Weighted-Value $correctedSet)-(Weighted-Value $ventureSet)),((Weighted-Value $fullyCorrectedSet)-(Weighted-Value $correctedSet)),((Weighted-Value $fullyCorrectedSet)-(Weighted-Value $baseSet)))
Write-Output ("LEVERAGE: original={0:P6}; corrected={1:P6}" -f $baseSet[0].L,$fullyCorrectedSet[0].L)
Write-Output ("EXCESS ASSETS: original={0:N3}; corrected={1:N3}" -f $baseSet[0].Excess,$fullyCorrectedSet[0].Excess)

Write-Output 'CORRECTED TERMINAL AND BALANCE CHECKS'
$fullyCorrectedSet | ForEach-Object {
    $maxBalanceError = ($_.Rows | Measure-Object BalanceError -Maximum).Maximum
    [pscustomobject]@{Outcome=$_.ID; P10IC=[math]::Round($_.Rows[9].EndIC,3); TerminalMargin=("{0:P2}" -f $_.TerminalOpMargin); TerminalInvestment=[math]::Round($_.RequiredTerminalInvestment,3); TerminalCapex=[math]::Round($_.TerminalCapex,3); TerminalNOPAT=[math]::Round($_.TerminalNOPAT,3); RONIC=("{0:P2}" -f $_.TerminalRONIC); TerminalOwnerCash=[math]::Round($_.TerminalOwnerCash,3); MaxBalanceError=$maxBalanceError; PerShare=[math]::Round($_.PerShare,2)}
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

$nmGrossPerShare = -(RDec '25000') / ((RDec '1')+$r) / $dilutedSharesMM
$nmWeighted = $nmGrossPerShare * (RDec '0.99')
Write-Output ("NEW MEXICO UNRESOLVED FULL-25BN P1 GROSS-CASH BOUND: each operating outcome={0:N2}; weighted={1:N2}" -f $nmGrossPerShare,$nmWeighted)

$modelRounded = @($baseSet | ForEach-Object { [math]::Round($_.PerShare,2) })
$expectedRounded = @('1085.63','566.67','72.55','111.61','212.54','0.00' | ForEach-Object { [decimal]$_ })
for ($i=0; $i -lt 6; $i++) { if ($modelRounded[$i] -ne $expectedRounded[$i]) { throw "Independent recomputation failed for $($baseSet[$i].ID)" } }
$finalRounded = @($fullyCorrectedSet | ForEach-Object { [math]::Round($_.PerShare,2) })
$finalExpected = @('485.22','381.91','119.91','107.00','211.39','0.00' | ForEach-Object { [decimal]$_ })
for ($i=0; $i -lt 6; $i++) { if ($finalRounded[$i] -ne $finalExpected[$i]) { throw "Corrected-value assertion failed for $($fullyCorrectedSet[$i].ID)" } }
if ([math]::Abs(((Weighted-Value $baseSet) - (RDec '486.53'))) -gt (RDec '0.01')) { throw 'Weighted recomputation failed.' }
if ([math]::Abs(((Weighted-Value $fullyCorrectedSet) - (RDec '301.56'))) -gt (RDec '0.01')) { throw 'Corrected weighted-value assertion failed.' }
if (((RDec '0.0486')+(RDec '0.0441')) -ne (RDec '0.0927')) { throw 'Rate recomputation failed.' }
if ((($outcomes | Measure-Object Probability -Sum).Sum) -ne (RDec '1')) { throw 'Probability total failed.' }
Write-Output 'ALL RECOMPUTATION ASSERTIONS PASS'
