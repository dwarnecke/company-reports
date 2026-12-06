$ErrorActionPreference = 'Stop'

# Fiserv (FISV) Stage Refute: independent arithmetic audit.
# Currency is USD millions except per-share data. All material arithmetic is [decimal].
# The prior model's assumption definitions (lines 1-183) are imported as inputs only;
# none of its schedule-building or valuation functions are executed.

[decimal]$known = ([decimal]2 + [decimal]3) / [decimal]5
if ($known -ne [decimal]1) { throw 'Decimal arithmetic test failed.' }

$modelInputPath = Join-Path $PSScriptRoot '03-model-fisv-dcf.ps1'
$modelInputLines = Get-Content -LiteralPath $modelInputPath
$inputNoise = Invoke-Expression (($modelInputLines[0..182]) -join [Environment]::NewLine)

# Prior reported central values and P7-ratios-held values, used only as comparators.
$reportedValues = [ordered]@{
    E1 = [decimal]'179.21237292578553757145320746'
    E2 = [decimal]'132.43320319412822667945600349'
    E3 = [decimal]'82.817362520801804407415141976'
    E4 = [decimal]'7.6207464982457304200107254374'
    E5 = [decimal]'0'
}
$reportedPreFade = [ordered]@{
    E1 = [decimal]'177.27'; E2 = [decimal]'132.51'; E3 = [decimal]'85.57'; E4 = [decimal]'15.58'
}
$reportedNoBorrow = [ordered]@{
    E1 = [decimal]'169.37538'; E2 = [decimal]'126.95398'; E3 = [decimal]'81.65758'; E4 = [decimal]'11.90248'; E5 = [decimal]0
}

function Get-AuditDiscountFactor {
    param([decimal]$Rate, [int]$Period)
    [decimal]$compound = [decimal]1
    foreach ($n in 1..$Period) { $compound *= ([decimal]1 + $Rate) }
    return [decimal]1 / $compound
}

function Assert-AuditClose {
    param([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label)
    [decimal]$difference = $Actual - $Expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $Tolerance) {
        throw ("{0}: actual {1}, expected {2}" -f $Label,$Actual,$Expected)
    }
}

function Rebuild-AuditOutcome {
    param([pscustomobject]$Config, [bool]$HoldPreFade = $false, [bool]$ZeroBorrow = $false)

    [decimal]$financingShare = $(if ($ZeroBorrow) { 0 } else { $L })

    [decimal]$merchantRevenue = 0
    [decimal]$financialRevenue = 0
    [decimal]$corporateRevenue = 0
    [decimal]$priorRevenue = 20799
    [decimal]$ordinaryNwc = $valuationOpeningOrdinaryNwc
    [decimal]$ownerAdvance = $valuationOpeningOwnerAdvance
    [decimal]$longOther = $valuationOpeningLongOther
    [decimal]$debt = $valuationOpeningDebt
    [decimal]$explicitPv = 0
    [decimal]$explicitPvNoBorrow = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        if ($Config.Id -eq 'E5' -and $period -ge 3) { break }
        [int]$j = $(if ($HoldPreFade -and $i -ge 7) { 6 } else { $i })

        if ($period -eq 1) {
            [decimal]$remaining2026 = [decimal]53 / [decimal]92
            [decimal]$throughNov2027 = [decimal]'0.75' + ([decimal]39 / [decimal]368)
            [decimal]$merchant2027 = ([decimal]2521 * [decimal]4) * ([decimal]1 + $Config.MVolume[$j] + $Config.MPrice[$j])
            [decimal]$financial2027 = ([decimal]2331 * [decimal]4) * ([decimal]1 + $Config.FVolume[$j] + $Config.FPrice[$j] - $Config.Attrition[$j])
            [decimal]$corporate2027 = ([decimal]344 * [decimal]4) * ([decimal]1 + $Config.CorpGrowth[$j])
            $merchantRevenue = ([decimal]2550 * $remaining2026) + ($merchant2027 * $throughNov2027)
            $financialRevenue = ([decimal]2360 * $remaining2026) + ($financial2027 * $throughNov2027)
            $corporateRevenue = ([decimal]344 * $remaining2026) + ($corporate2027 * $throughNov2027)
        } else {
            $merchantRevenue *= ([decimal]1 + $Config.MVolume[$j] + $Config.MPrice[$j])
            $financialRevenue *= ([decimal]1 + $Config.FVolume[$j] + $Config.FPrice[$j] - $Config.Attrition[$j])
            $corporateRevenue *= ([decimal]1 + $Config.CorpGrowth[$j])
        }

        [decimal]$revenue = $merchantRevenue + $financialRevenue + $corporateRevenue
        [decimal]$revenueGrowth = ($revenue / $priorRevenue) - [decimal]1
        [decimal]$openingIc = $ordinaryNwc + $ownerAdvance + $longOther
        [decimal]$openingDebt = $debt
        [decimal]$openingFundingLiability = $ownerAdvance * $advanceFundingToOwnerRatio
        [decimal]$fundingCost = $openingFundingLiability * $advanceFundingCostRate
        [decimal]$operatingIncome = ($merchantRevenue * $Config.MMargin[$j]) + ($financialRevenue * $Config.FMargin[$j]) - (($merchantRevenue + $financialRevenue) * $Config.CorpBurden[$j]) - $fundingCost
        [decimal]$interest = $openingDebt * $Config.DebtRate[$j]
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = $(if ($pretax -gt 0) { $pretax * $Config.TaxRate[$j] } else { 0 })
        [decimal]$nci = $revenue * [decimal]'0.0004'
        [decimal]$netIncome = $pretax - $tax - $nci
        [decimal]$da = $revenue * $Config.DARatio[$j]
        [decimal]$capex = $revenue * $Config.CapexRatio[$j]
        [decimal]$wcInvestment = $revenue * $Config.WCRatio[$j]
        [decimal]$advanceInvestment = $revenue * $Config.AdvanceRatio[$j]
        [decimal]$remediationInvestment = $revenue * $Config.RemediationRatio[$j]
        [decimal]$otherInvestment = $advanceInvestment + $remediationInvestment
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$netBorrowing = $financingShare * $netInvestment
        [decimal]$ownerCashPre = $netIncome + $da - $capex - $wcInvestment - $otherInvestment
        [decimal]$ownerCash = $ownerCashPre + $netBorrowing

        $ordinaryNwc += $wcInvestment
        $ownerAdvance += $advanceInvestment
        $longOther += ($capex - $da + $remediationInvestment)
        $debt += $netBorrowing
        [decimal]$endingIc = $ordinaryNwc + $ownerAdvance + $longOther
        [decimal]$operatingEquity = $endingIc - $debt
        [decimal]$df = Get-AuditDiscountFactor -Rate $r -Period $period
        $explicitPv += $ownerCash * $df
        $explicitPvNoBorrow += $ownerCashPre * $df

        Assert-AuditClose -Actual ($endingIc - $openingIc) -Expected $netInvestment -Tolerance ([decimal]'0.0000000001') -Label "$($Config.Id) P$period invested-capital roll"
        Assert-AuditClose -Actual ($debt - $openingDebt) -Expected $netBorrowing -Tolerance ([decimal]'0.0000000001') -Label "$($Config.Id) P$period debt roll"
        Assert-AuditClose -Actual ($debt + $operatingEquity) -Expected $endingIc -Tolerance ([decimal]'0.0000000001') -Label "$($Config.Id) P$period balance sheet"
        Assert-AuditClose -Actual ($netIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing) -Expected $ownerCash -Tolerance ([decimal]'0.0000000001') -Label "$($Config.Id) P$period owner-cash bridge"

        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; RevenueGrowth=$revenueGrowth; MRevenue=$merchantRevenue; FRevenue=$financialRevenue; CRevenue=$corporateRevenue
            OperatingIncome=$operatingIncome; OperatingMargin=$operatingIncome/$revenue; NetIncome=$netIncome; DA=$da; Capex=$capex; WC=$wcInvestment
            AdvanceInvestment=$advanceInvestment; RemediationInvestment=$remediationInvestment; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCashPre=$ownerCashPre; OwnerCash=$ownerCash; OrdinaryNwc=$ordinaryNwc; OwnerAdvance=$ownerAdvance
            LongOther=$longOther; InvestedCapital=$endingIc; Debt=$debt; NOPAT=$operatingIncome*([decimal]1-$Config.TaxRate[$j])
            Attrition=$Config.Attrition[$j]; CloverGrowth=$Config.CloverGrowth[$j]; AgentShare=$Config.AgentShare[$j]; StableShare=$Config.StableShare[$j]
            EmbeddedShare=$Config.EmbeddedShare[$j]; EmergingRepeat=$Config.EmergingRepeat; CumulativeErosion=$Config.CumulativeErosion[$j]
        }
        $priorRevenue = $revenue
    }

    if ($Config.Id -eq 'E5') {
        [decimal]$unfloored = $explicitPv
        [decimal]$unflooredNoBorrow = $explicitPvNoBorrow
        return [pscustomobject]@{
            Id=$Config.Id; Rows=$rows; OriginalValue=[decimal]0; CorrectedValue=[decimal]0
            ExplicitPv=$explicitPv; OriginalTerminalPv=[decimal]0; CorrectedTerminalPv=[decimal]0; Unfloored=$unfloored
            OriginalNetInvestment=[decimal]0; RequiredNetInvestment=[decimal]0; CatchUp=[decimal]0; Partition='E5'; BalanceChecks=$rows.Count*4
        }
    }

    $last = $rows[-1]
    [int]$terminalIndex = $(if ($HoldPreFade) { 6 } else { 9 })
    [decimal]$g = $Config.TerminalGrowth
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    [decimal]$terminalBaseMargin = (($last.MRevenue * $Config.MMargin[$terminalIndex]) + ($last.FRevenue * $Config.FMargin[$terminalIndex]) - (($last.MRevenue + $last.FRevenue) * $Config.CorpBurden[$terminalIndex])) / $last.Revenue
    [decimal]$terminalFundingLiability = $last.OwnerAdvance * $advanceFundingToOwnerRatio
    [decimal]$terminalOperatingIncome = ($terminalRevenue * $terminalBaseMargin) - ($terminalFundingLiability * $advanceFundingCostRate)
    [decimal]$terminalPretax = $terminalOperatingIncome - ($last.Debt * $Config.DebtRate[$terminalIndex])
    [decimal]$terminalTax = $(if ($terminalPretax -gt 0) { $terminalPretax * $Config.TaxRate[$terminalIndex] } else { 0 })
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax - ($terminalRevenue * [decimal]'0.0004')
    [decimal]$terminalDa = $terminalRevenue * $Config.DARatio[$terminalIndex]
    [decimal]$terminalCapex = $terminalRevenue * $Config.CapexRatio[$terminalIndex]
    [decimal]$terminalWcOriginal = $terminalRevenue * $Config.WCRatio[$terminalIndex]
    [decimal]$terminalAdvanceOriginal = $terminalRevenue * $Config.AdvanceRatio[$terminalIndex]
    [decimal]$terminalRemediationOriginal = $terminalRevenue * $Config.RemediationRatio[$terminalIndex]
    [decimal]$terminalOtherOriginal = $terminalAdvanceOriginal + $terminalRemediationOriginal
    [decimal]$terminalNetInvestmentOriginal = $terminalCapex - $terminalDa + $terminalWcOriginal + $terminalOtherOriginal
    [decimal]$terminalOwnerCashOriginal = $terminalNetIncome - (([decimal]1-$financingShare) * $terminalNetInvestmentOriginal)
    [decimal]$terminalOwnerCashOriginalNoBorrow = $terminalNetIncome - $terminalNetInvestmentOriginal
    [decimal]$originalP11OwnerAdvance = $last.OwnerAdvance + $terminalAdvanceOriginal
    [decimal]$originalP11Debt = $last.Debt + ($financingShare * $terminalNetInvestmentOriginal)
    [decimal]$originalP12Revenue = $terminalRevenue * ([decimal]1+$g)
    [decimal]$originalP12OperatingIncome = ($originalP12Revenue * $terminalBaseMargin) - (($originalP11OwnerAdvance*$advanceFundingToOwnerRatio)*$advanceFundingCostRate)
    [decimal]$originalP12Pretax = $originalP12OperatingIncome - ($originalP11Debt*$Config.DebtRate[$terminalIndex])
    [decimal]$originalP12Tax = $(if($originalP12Pretax -gt 0){$originalP12Pretax*$Config.TaxRate[$terminalIndex]}else{0})
    [decimal]$originalP12NetIncome = $originalP12Pretax - $originalP12Tax - ($originalP12Revenue*[decimal]'0.0004')
    [decimal]$originalP12NetInvestment = $terminalNetInvestmentOriginal * ([decimal]1+$g)
    [decimal]$originalP12OwnerCash = $originalP12NetIncome - (([decimal]1-$financingShare)*$originalP12NetInvestment)
    [decimal]$originalP12GordonGap = $originalP12OwnerCash - ($terminalOwnerCashOriginal*([decimal]1+$g))

    # Correction: each operating-capital component must grow at g from the P10 balance
    # for P11 owner cash and all later Gordon-period flows to grow at g.
    [decimal]$terminalWcRequired = $g * $last.OrdinaryNwc
    [decimal]$terminalAdvanceRequired = $g * $last.OwnerAdvance
    [decimal]$terminalLongOtherRequired = $g * $last.LongOther
    [decimal]$terminalNetInvestmentRequired = $terminalWcRequired + $terminalAdvanceRequired + $terminalLongOtherRequired
    [decimal]$terminalCatchUp = $terminalNetInvestmentRequired - $terminalNetInvestmentOriginal
    [decimal]$terminalOtherRequired = $terminalAdvanceRequired + $terminalRemediationOriginal
    [decimal]$terminalCapexRequired = $terminalDa + $terminalLongOtherRequired - $terminalRemediationOriginal
    [decimal]$terminalOwnerCashCorrected = $terminalNetIncome - (([decimal]1-$financingShare) * $terminalNetInvestmentRequired)
    [decimal]$terminalOwnerCashCorrectedNoBorrow = $terminalNetIncome - $terminalNetInvestmentRequired
    [decimal]$df10 = Get-AuditDiscountFactor -Rate $r -Period 10
    [decimal]$originalTerminalPv = ($terminalOwnerCashOriginal / ($r-$g)) * $df10
    [decimal]$steadyStateTerminalPv = ($terminalOwnerCashCorrected / ($r-$g)) * $df10
    [decimal]$originalTerminalPvNoBorrow = ($terminalOwnerCashOriginalNoBorrow / ($r-$g)) * $df10
    [decimal]$correctedTerminalPvNoBorrow = ($terminalOwnerCashCorrectedNoBorrow / ($r-$g)) * $df10

    # Exact continuation of the stated terminal ratios. Revenue-driven flows grow at g,
    # while interest and advance funding costs follow the debt and advance balances.
    # 500 periods makes the omitted discounted tail immaterial at r > g.
    [decimal]$tailRevenue = $terminalRevenue
    [decimal]$tailOwnerAdvance = $last.OwnerAdvance
    [decimal]$tailDebt = $last.Debt
    [decimal]$tailCompound = 1
    [decimal]$tailValueAtP10 = 0
    foreach ($tailPeriod in 1..500) {
        [decimal]$tailOperatingIncome = ($tailRevenue*$terminalBaseMargin) - (($tailOwnerAdvance*$advanceFundingToOwnerRatio)*$advanceFundingCostRate)
        [decimal]$tailPretax = $tailOperatingIncome - ($tailDebt*$Config.DebtRate[$terminalIndex])
        [decimal]$tailTax = $(if($tailPretax -gt 0){$tailPretax*$Config.TaxRate[$terminalIndex]}else{0})
        [decimal]$tailNetIncome = $tailPretax - $tailTax - ($tailRevenue*[decimal]'0.0004')
        [decimal]$tailAdvanceInvestment = $tailRevenue*$Config.AdvanceRatio[$terminalIndex]
        [decimal]$tailNetInvestment = ($tailRevenue*$Config.CapexRatio[$terminalIndex]) - ($tailRevenue*$Config.DARatio[$terminalIndex]) + ($tailRevenue*$Config.WCRatio[$terminalIndex]) + $tailAdvanceInvestment + ($tailRevenue*$Config.RemediationRatio[$terminalIndex])
        [decimal]$tailOwnerCash = $tailNetIncome - (([decimal]1-$financingShare)*$tailNetInvestment)
        if ($tailPeriod -eq 1) { Assert-AuditClose -Actual $tailOwnerCash -Expected $terminalOwnerCashOriginal -Tolerance ([decimal]'0.0000000001') -Label "$($Config.Id) P11 tail handoff" }
        $tailCompound *= ([decimal]1+$r)
        $tailValueAtP10 += $tailOwnerCash/$tailCompound
        $tailOwnerAdvance += $tailAdvanceInvestment
        $tailDebt += $financingShare*$tailNetInvestment
        $tailRevenue *= ([decimal]1+$g)
    }
    [decimal]$rolledTerminalPv = $tailValueAtP10*$df10
    [decimal]$originalEquity = $explicitPv + $originalTerminalPv + $excessAssets
    [decimal]$correctedEquity = $explicitPv + $rolledTerminalPv + $excessAssets
    [decimal]$originalEquityNoBorrow = $explicitPvNoBorrow + $originalTerminalPvNoBorrow + $excessAssets
    [decimal]$correctedEquityNoBorrow = $explicitPvNoBorrow + $correctedTerminalPvNoBorrow + $excessAssets
    if ($originalEquity -lt 0) { $originalEquity = 0 }
    if ($correctedEquity -lt 0) { $correctedEquity = 0 }
    if ($originalEquityNoBorrow -lt 0) { $originalEquityNoBorrow = 0 }
    if ($correctedEquityNoBorrow -lt 0) { $correctedEquityNoBorrow = 0 }
    [decimal]$originalValue = $originalEquity / $shares
    [decimal]$correctedValue = $correctedEquity / $shares
    [decimal]$originalNoBorrow = $originalEquityNoBorrow / $shares
    [decimal]$correctedNoBorrow = $correctedEquityNoBorrow / $shares

    # Independent end-of-partition tests on the representative path.
    $p8=$rows[7]; $p9=$rows[8]; $p10=$rows[9]
    [int]$families = @($p10.AgentShare,$p10.StableShare,$p10.EmbeddedShare).Where({$_ -ge [decimal]'0.02'}).Count
    [bool]$e1 = $families -ge 2 -and ($p10.AgentShare+$p10.StableShare+$p10.EmbeddedShare) -ge [decimal]'0.10' -and $Config.EmergingRepeat -and $p8.RevenueGrowth -ge [decimal]'0.05' -and $p9.RevenueGrowth -ge [decimal]'0.05' -and $p10.RevenueGrowth -ge [decimal]'0.05' -and ($p9.OwnerCashPre/$p9.Revenue) -ge [decimal]'0.18' -and ($p10.OwnerCashPre/$p10.Revenue) -ge [decimal]'0.18'
    [bool]$renewal = $p9.Attrition -le [decimal]'0.009' -and $p10.Attrition -le [decimal]'0.009' -and (($p9.FRevenue/$p8.FRevenue)-[decimal]1) -ge [decimal]'0.02' -and (($p10.FRevenue/$p9.FRevenue)-[decimal]1) -ge [decimal]'0.02' -and $p9.CloverGrowth -ge [decimal]'0.10' -and $p10.CloverGrowth -ge [decimal]'0.10'
    [bool]$e2 = $renewal -and ($p9.OwnerCashPre/$p9.Revenue) -ge [decimal]'0.17' -and ($p10.OwnerCashPre/$p10.Revenue) -ge [decimal]'0.17' -and $p10.Attrition -le [decimal]'0.012' -and ($p10.OwnerCashPre/$p10.Revenue) -ge [decimal]'0.15'
    [bool]$causalErosion = ($p8.Attrition -ge [decimal]'0.015' -and $p9.Attrition -ge [decimal]'0.015' -and $p10.Attrition -ge [decimal]'0.015') -or $p10.CumulativeErosion -ge [decimal]'0.10'
    [bool]$e4 = $causalErosion -and $p9.RevenueGrowth -le [decimal]'-0.02' -and $p10.RevenueGrowth -le [decimal]'-0.02' -and ($p9.OwnerCashPre/$p9.Revenue) -le [decimal]'0.10' -and ($p10.OwnerCashPre/$p10.Revenue) -le [decimal]'0.10' -and $Config.Unrecovered
    [string]$partition = $(if ($e1) {'E1'} elseif ($e2 -and -not $e4) {'E2'} elseif ($e4) {'E4'} else {'E3'})

    return [pscustomobject]@{
        Id=$Config.Id; Rows=$rows; OriginalValue=$originalValue; CorrectedValue=$correctedValue; OriginalNoBorrow=$originalNoBorrow; CorrectedNoBorrow=$correctedNoBorrow
        ExplicitPv=$explicitPv; OriginalTerminalPv=$originalTerminalPv; CorrectedTerminalPv=$rolledTerminalPv; SteadyStateTerminalPv=$steadyStateTerminalPv; Unfloored=($explicitPv+$rolledTerminalPv)
        TerminalRevenue=$terminalRevenue; TerminalOperatingIncome=$terminalOperatingIncome; TerminalNetIncome=$terminalNetIncome; TerminalDA=$terminalDa; TerminalCapex=$terminalCapex; RequiredCapex=$terminalCapexRequired
        OriginalWC=$terminalWcOriginal; RequiredWC=$terminalWcRequired; OriginalOther=$terminalOtherOriginal; RequiredOther=$terminalOtherRequired
        OriginalNetInvestment=$terminalNetInvestmentOriginal; RequiredNetInvestment=$terminalNetInvestmentRequired; CatchUp=$terminalCatchUp
        OriginalOwnerCash=$terminalOwnerCashOriginal; CorrectedOwnerCash=$terminalOwnerCashCorrected; OriginalNetBorrowing=($financingShare*$terminalNetInvestmentOriginal); CorrectedNetBorrowing=($financingShare*$terminalNetInvestmentRequired)
        OriginalP12OwnerCash=$originalP12OwnerCash; OriginalP12GordonGap=$originalP12GordonGap
        TerminalNopat=$terminalOperatingIncome*([decimal]1-$Config.TaxRate[$terminalIndex]); CorrectedReinvestmentRate=$(if($terminalOperatingIncome -eq 0){0}else{$terminalNetInvestmentRequired/($terminalOperatingIncome*([decimal]1-$Config.TaxRate[$terminalIndex]) )})
        CorrectedImpliedRonc=$(if($terminalNetInvestmentRequired -eq 0){0}else{$g/($terminalNetInvestmentRequired/($terminalOperatingIncome*([decimal]1-$Config.TaxRate[$terminalIndex])))})
        CorrectedBalanceRonc=$(if($terminalNetInvestmentRequired -eq 0){0}else{(($terminalOperatingIncome*([decimal]1-$Config.TaxRate[$terminalIndex]))-$last.NOPAT)/$terminalNetInvestmentRequired})
        Partition=$partition; BalanceChecks=$rows.Count*4
    }
}

# Recompute the stated TTM baseline and the omitted normalization items.
[decimal]$ttmRevenue = [decimal]21193 + [decimal]15515 - [decimal]15909
[decimal]$ttmNetIncome = [decimal]3480 - [decimal]4743 - [decimal]2669
[decimal]$ttmDa = [decimal]3207 + [decimal]2554 - [decimal]2392
[decimal]$ttmCapex = [decimal]1763 + [decimal]1438 - [decimal]1321
[decimal]$ttmWcInvestment = -([decimal]-22 + [decimal]-968 - [decimal]-720)
[decimal]$ttmNetBorrowing = [decimal]2179 + [decimal]-2066 - [decimal]3570
[decimal]$ttmOwnerCash = $ttmNetIncome + $ttmDa - $ttmCapex - $ttmWcInvestment + $ttmNetBorrowing
[decimal]$reportedNormalizedNi = [decimal]'2228.26'
[decimal]$investmentGainsAfterTax = ([decimal]74 + [decimal]51) - [decimal]30
[decimal]$missingDispositionAfterTax = ([decimal]194 - [decimal]191) * ([decimal]1-[decimal]'0.21')
[decimal]$correctedNormalizedNi = $reportedNormalizedNi - $investmentGainsAfterTax - $missingDispositionAfterTax
[decimal]$correctedNormalizedPreFinancing = $correctedNormalizedNi + $ttmDa - $ttmCapex - $ttmWcInvestment

$auditResults = @()
$preFadeResults = @{}
$zeroBorrowResults = @{}
foreach ($config in $outcomes) {
    $result = Rebuild-AuditOutcome -Config $config
    $zeroBorrowResult = Rebuild-AuditOutcome -Config $config -ZeroBorrow $true
    $result | Add-Member -NotePropertyName CorrectedNoBorrow -NotePropertyValue $zeroBorrowResult.CorrectedValue -Force
    $zeroBorrowResults[$config.Id] = $zeroBorrowResult
    $auditResults += $result
    Assert-AuditClose -Actual $result.OriginalValue -Expected $reportedValues[$config.Id] -Tolerance ([decimal]'0.000000001') -Label "$($config.Id) independent modeled value"
    if ($config.Id -ne 'E5') { $preFadeResults[$config.Id] = Rebuild-AuditOutcome -Config $config -HoldPreFade $true }
}

[decimal]$probabilityTotal = 0
[decimal]$modeledWeighted = 0
[decimal]$correctedWeighted = 0
foreach ($result in $auditResults) {
    [decimal]$p = $probabilities[$result.Id]
    $probabilityTotal += $p
    $modeledWeighted += $p * $result.OriginalValue
    $correctedWeighted += $p * $result.CorrectedValue
}
Assert-AuditClose -Actual $probabilityTotal -Expected ([decimal]1) -Tolerance ([decimal]'0.000000001') -Label 'Probability total'

Write-Output ('DECIMAL_TEST={0}' -f $known)
Write-Output ('RATE treasury={0}; erp={1}; r={2}' -f $treasury10y,$impliedErp,$r)
Write-Output ('TTM revenue={0}; NI={1}; D&A={2}; capex={3}; WC investment={4}; net borrowing={5}; owner cash={6}' -f $ttmRevenue,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmWcInvestment,$ttmNetBorrowing,$ttmOwnerCash)
Write-Output ('NORMALIZATION reported NI={0}; omitted investment gains after tax={1}; omitted disposition after tax={2}; corrected NI={3}; corrected OCFpre={4}; corrected margin={5}' -f $reportedNormalizedNi,$investmentGainsAfterTax,$missingDispositionAfterTax,$correctedNormalizedNi,$correctedNormalizedPreFinancing,($correctedNormalizedPreFinancing/$ttmRevenue))
Write-Output 'OUTCOME|MODELED|INDEPENDENT|CORRECTED|DELTA|NO_BORROW_CORRECTED|PARTITION|CHECKS'
foreach ($result in $auditResults) {
    Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}' -f $result.Id,$reportedValues[$result.Id],$result.OriginalValue,$result.CorrectedValue,($result.CorrectedValue-$result.OriginalValue),$result.CorrectedNoBorrow,$result.Partition,$result.BalanceChecks)
}
Write-Output 'TERMINAL|REVENUE|NI|DA|CAPEX|WC|OTHER|NET_INVESTMENT|NET_BORROWING|P11_OCF|P12_ACTUAL_OCF|P12_GORDON_OCF|P12_GAP|GORDON_PV|ROLLED_PV'
foreach ($result in $auditResults | Where-Object {$_.Id -ne 'E5'}) {
    Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}' -f $result.Id,$result.TerminalRevenue,$result.TerminalNetIncome,$result.TerminalDA,$result.TerminalCapex,$result.OriginalWC,$result.OriginalOther,$result.OriginalNetInvestment,$result.OriginalNetBorrowing,$result.OriginalOwnerCash,$result.OriginalP12OwnerCash,($result.OriginalOwnerCash*(1+$outcomes.Where({$_.Id -eq $result.Id})[0].TerminalGrowth)),$result.OriginalP12GordonGap,$result.OriginalTerminalPv,$result.CorrectedTerminalPv)
}
Write-Output 'PERIOD1|REVENUE|OP_MARGIN|CAPEX|DA|REV_VS_GUIDANCE|REV_VS_RUNRATE|CAPEX_VS_RUNRATE|DA_VS_RUNRATE'
foreach ($result in $auditResults) {
    $x=$result.Rows[0]
    Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}' -f $result.Id,$x.Revenue,$x.OperatingMargin,$x.Capex,$x.DA,(($x.Revenue/$fy2026GaapGuidanceMidpoint)-1),(($x.Revenue/$q3RevenueAnnualized)-1),(($x.Capex/$q3CapexAnnualized)-1),(($x.DA/$q3DaAnnualized)-1))
}
Write-Output 'PREFADE|REPORTED_ROUNDED|INDEPENDENT'
foreach ($id in @('E1','E2','E3','E4')) { Write-Output ('{0}|{1}|{2}' -f $id,$reportedPreFade[$id],$preFadeResults[$id].OriginalValue) }
Write-Output ('WEIGHTED modeled={0}; corrected={1}; delta={2}; probability={3}' -f $modeledWeighted,$correctedWeighted,($correctedWeighted-$modeledWeighted),$probabilityTotal)
