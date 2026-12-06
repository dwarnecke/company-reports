[CmdletBinding()]
param([switch]$AsObject, [switch]$ScreenOnly)
$ErrorActionPreference = 'Stop'
$model = Join-Path $PSScriptRoot '03-model-owner-cash-flow.ps1'

# Evidence-led inputs. N2 reflects P1-P5 renewals; N4 fades as A's sites scale.
$yieldAdd = @([decimal]0.15,[decimal]0.40,[decimal]0.50,[decimal]0.30,[decimal]0.10)
$siteFractionCut = @([decimal]0,[decimal]0.002,[decimal]0.004,[decimal]0.006,[decimal]0.008,
    [decimal]0.010,[decimal]0.012,[decimal]0.012,[decimal]0.012,[decimal]0.012)
$siteCostGrowth = [decimal]0.04
$hoursPerYear = [decimal]8760
$benchmarks = @{
    PolarisReadyMW=[decimal]250; PolarisContractedMW=[decimal]400
    IrenNvidiaContract=[decimal]3.4; IrenNvidiaTerm=[decimal]5; IrenNvidiaSiteMW=[decimal]60
    IrenMicrosoftHardware=[decimal]5.8; IrenMicrosoftITMW=[decimal]200
    CurrentUtilityCostChange=[decimal]0.146; PriorUtilityCostChange=[decimal]0.087
    RevenueQ3=[decimal]3.661; PriorRevenueQ3=[decimal]1.365
    EiaTexasCentsPerKWh=[decimal]6.99; EiaNorthDakotaCentsPerKWh=[decimal]8.35; EiaVirginiaCentsPerKWh=[decimal]9.86
}

# Money is USD billions unless noted. Case vectors run A, B, C. A curve
# specifies its endpoint and phase-in year. The paired bounds move one input.
$sweepInputs = @(
    @{Key='Capacity'; Kind='Curve'; Field='Capacity'; First=2; Full=8; Low=@(5.6,4.6,2.0); High=@(8.0,6.3,3.1); Anchor='4.6 GW contracted and 1.7 GW active in Q3, NVIDIA development ambition, case-specific maturity and runoff.'},
    @{Key='Yield'; Kind='Curve'; Field='Yield'; First=2; Full=8; Low=@(12.0,9.7,8.5); High=@(16.5,14.0,12.0); Anchor='IREN benchmark $9.7m per critical IT MW-year, CoreWeave selected large new deals $20m-$25m, plus vintage dilution and case mix.'},
    @{Key='Gross capex, new builds'; Kind='Curve'; Field='Capex'; First=1; Full=1; Last=4; Low=@(34,30,24); High=@(41,38,34); Anchor='Jan-Nov P1, $37bn-$39bn full FY26 guidance and management 2027 booked case, with C cancelling feasible builds.'},
    @{Key='Gross capex, replacement'; Kind='Curve'; Field='Capex'; First=5; Full=8; Low=@(30.5,26.5,9.7); High=@(38,32,12); Anchor='CoreWeave own recent gross additions, in-service equipment mix and need to refresh mature fleets, bounded around D&A and the model P11 funding bridge.'},
    @{Key='Equipment depreciation life'; Kind='Case'; Field='EquipmentLife'; Low=@(5,5,5); High=@(7,7,7); Anchor='CoreWeave former 5-year and current 6-year life, with a further year contingent on paying reuse of older capacity.'},
    @{Key='Equipment share, new'; Kind='Case'; Field='EquipmentShare'; Low=@(.75,.79,.82); High=@(.86,.89,.92); Anchor='September gross in-service technology share about 85%, with more non-GPU infrastructure in A and more retained GPUs in C.'},
    @{Key='Site depreciation life'; Kind='Case'; Field='SiteLife'; Low=@(8,8,8); High=@(12,12,12); Anchor='CoreWeave mixed site, leasehold and long-lived infrastructure assets, widened around model 10-year blended life.'},
    @{Key='Equipment share, opening'; Kind='Common'; Field='equipmentShareOfOpeningInServicePPE'; Low=.79; High=.89; Anchor='September gross in-service tech share about 85%, book age and allocation of ancillary hardware uncertain.'},
    @{Key='Opening equipment life'; Kind='Vintage'; Low=@(2,3.5,4.5); High=@(3,4.75,5.75); Anchor='CoreWeave prior/current five- and six-year lives, recently deployed majority and disclosed roll-offs.'},
    @{Key='Opening site life'; Kind='Common'; Field='openingSiteLife'; Low=7; High=10; Anchor='Opening pool is aged versus Model new site asset life, with timing disclosed at aggregate PP&E only.'},
    @{Key='Construction in progress'; Kind='CommonArray'; Field='cipFraction'; Low=@(.16,.14,.12,.10,.08,.07,.07,.06,.06,.06); High=@(.24,.22,.20,.17,.15,.13,.12,.11,.10,.10); Anchor='September actual $9.339bn CIP and management FY26 capex guidance $37bn-$39bn, then maturation in all cases.'},
    @{Key='Rent'; Kind='Curve'; Field='Rent'; First=2; Full=7; Low=@(.16,.17,.18); High=@(.195,.20,.23); Anchor='Q3 fixed rent 19.3% of sales, idle committed space pushes C higher.'},
    @{Key='Site cash costs'; Kind='Curve'; Field='Site'; First=2; Full=7; Low=@(.111,.108,.115); High=@(.153,.151,.160); Anchor='Q3 total costs excluding D&A, rent and SBC; deployment automation and differing service utilization are judgments.'},
    @{Key='Platform delivery costs'; Kind='Curve'; Field='Platform'; First=2; Full=7; Low=@(.045,.038,.040); High=@(.080,.060,.064); Anchor='Q3 cost-of-revenue residual limits aggregate site and platform expenses, with greatest delivery intensity in A.'},
    @{Key='R&D'; Kind='Curve'; Field='RD'; First=2; Full=7; Low=@(.035,.028,.023); High=@(.061,.043,.037); Anchor='Q3 technology and infrastructure expense and managed-service staffing, no separate software R&D reporting.'},
    @{Key='Sales'; Kind='Curve'; Field='Sales'; First=2; Full=7; Low=@(.023,.017,.014); High=@(.041,.031,.026); Anchor='Reported sales and marketing base, direct enterprise distribution in A versus large contracts in B/C.'},
    @{Key='G&A'; Kind='Curve'; Field='GA'; First=2; Full=7; Low=@(.023,.020,.026); High=@(.038,.034,.045); Anchor='Q3 overhead and filing operating leverage, higher stranded costs for C.'},
    @{Key='SBC'; Kind='Curve'; Field='SBC'; First=2; Full=7; Low=@(.025,.020,.018); High=@(.044,.037,.035); Anchor='Q3 4.4% of sales, with mature business leverage and software hiring differences.'},
    @{Key='Customer advances'; Kind='Curve'; Field='Advances'; First=2; Full=7; Low=@(18,14,4); High=@(36,28,12); Anchor='September $11.917bn customer funding, $9bn upcoming gross receipts management cited, consumption and renewals judgment.'},
    @{Key='Receivables'; Kind='Curve'; Field='Receivables'; First=1; Full=8; Low=@(.14,.14,.14); High=@(.23,.23,.23); Anchor='Q3 AR $4.280bn on $3.661bn quarterly sales, maturity and customer billing mix lower normalized ratio.'},
    @{Key='Operating payables'; Kind='Curve'; Field='Payables'; First=1; Full=8; Low=@(.12,.12,.12); High=@(.22,.22,.22); Anchor='Q3 trade AP plus operating accruals $7.951bn, with slower build and settlement lowering mature balances.'},
    @{Key='Prepaids'; Kind='Common'; Field='prepaidFraction'; Low=.02; High=.065; Anchor='Q3 prepaid balance $0.937bn and $3.661bn quarterly sales annualized, modeled with supplier settlement.'},
    @{Key='Operating cash floor'; Kind='Common'; Field='minimumCash'; Low=2.3; High=4.12; Anchor='Historical and September balances, September total basic liquidity $4.122bn before classification.'},
    @{Key='Operating cash to sales'; Kind='Common'; Field='operatingCashFraction'; Low=.04; High=.085; Anchor='Prior balance minimums, scaling operations and customer funding risk.'},
    @{Key='Restricted cash to sales'; Kind='Common'; Field='restrictedCashFraction'; Low=.015; High=.06; Anchor='September $2.282bn restricted cash, released or replenished with project transitions.'},
    @{Key='Private investment realizability'; Kind='Common'; Field='privateInvestmentRecovery'; Low=.25; High=.75; Anchor='September carrying value $0.356bn, illiquidity and continuing project rights.'},
    @{Key='Other project reinvestment'; Kind='Other'; Field='Other'; Low=0; High=1.6; Anchor='September cash flows and JV/VIE balances, run-off releases in C versus additions in A/B.'},
    @{Key='Lease liability multiple'; Kind='Common'; Field='operatingLeasePVMultiple'; Low=5; High=8; Anchor='September $18.697bn liability on $2.820bn quarterly fixed rent annualized, plus timing of future leases.'},
    @{Key='Lease interest allocation'; Kind='Common'; Field='operatingLeaseImputedRate'; Low=.08; High=.12; Anchor='Financing rates nearby and sensitivity of imputed lease accounts already embedded in rent.'},
    @{Key='Lease net asset retention'; Kind='Common'; Field='operatingLeaseNetAssetDecay'; Low=.45; High=.90; Anchor='September small ROU-lease-liability difference and timing risk on termination accruals.'},
    @{Key='Available borrowing'; Kind='Common'; Field='positiveDrawLimitAsShareOfCapex'; Low=.40; High=.70; Anchor='P1 baseline draws 56%-57% of gross capex, DDTL availability limited to eligible GPU projects and milestones.'},
    @{Key='Cash interest'; Kind='Path'; Field='Interest'; Low=@(@(.077,.063),@(.079,.069),@(.084,.076)); High=@(@(.09,.081),@(.093,.087),@(.104,.096)); Anchor='Company blended 7.9%, DDTL secured pricing and FY26 parent notes terms. Endpoints preserve each case’s stress direction.'},
    @{Key='Cash tax rate'; Kind='Common'; Field='normalTaxRate'; Low=.21; High=.28; Anchor='Federal 21% and 3-point base state/foreign spread. Upper endpoint allows greater geographic leakage.'},
    @{Key='Cash tax floor'; Kind='Common'; Field='taxFloorOnRevenue'; Low=0; High=.004; Anchor='Reported FY25 refund and nine-month FY26 expense less deferred of $15m, 0.18% of sales.'},
    @{Key='Opening NOL usable'; Kind='Common'; Field='initialNOL'; Low=2.15; High=4.3; Anchor='Filed $4.3bn federal NOL with potential ownership/geographic limits and no verified newer opening increment.'},
    @{Key='Opening credits usable'; Kind='Common'; Field='initialFederalCredits'; Low=0; High=.063; Anchor='Up to $63m of filed federal credits, with availability and expiry uncertainty.'},
    @{Key='Terminal growth'; Kind='Case'; Field='Growth'; Low=@(.02,.015,.01); High=@(.036,.031,.027); Anchor='Mature nominal demand growth, terminal convergence with P10 revenue and varying reinvestment paths.'},
    @{Key='A marginal terminal return'; Kind='Case'; Field='MoatReturn'; Low=@(.10,$null,$null); High=@(.15,$null,$null); Anchor='CoreWeave historical 4.76% high in model history, DigitalOcean 11.92%; modest A moat justifies a spread over 9.55%.'},
    @{Key='Stub capex and debt bridge'; Kind='Stub'; Field='Capex'; Low=4; High=6; Anchor='Management Q4 placed-in-service guide midpoint $7.35bn, uncertain October/November additions and grouping.'},
    @{Key='Stub advances and debt bridge'; Kind='Stub'; Field='AdvanceChange'; Low=0; High=3.5; Anchor='October/November cash collections unfiled, Q3 call projects about $9bn of gross receipts over three months.'},
    @{Key='December revenue run rate'; Kind='Common'; Field='decemberRunRateMid'; Low=19; High=22; Anchor='Management December ARR guide $20bn-$21bn, with conversion of ARR to recognized sales a timing judgment.'},
    @{Key='Q4 interest midpoint'; Kind='Common'; Field='q4InterestMid'; Low=1.05; High=1.15; Anchor='Management Q4 guidance range, with the inherited calendar bridge allocation.'},
    @{Key='D in-service PP&E recovery'; Kind='Distress'; Field='InServicePPERecovery'; Low=.35; High=.80; Anchor='September recorded $47.439bn in-service net PP&E, buyer restrictions and vintage obsolescence versus deployed asset continuity.'},
    @{Key='D CIP recovery'; Kind='Distress'; Field='CIPRecovery'; Low=.10; High=.55; Anchor='September $9.339bn CIP and dependence on whether a buyer completes a project.'},
    @{Key='D receivable recovery'; Kind='Distress'; Field='ReceivableRecovery'; Low=.50; High=.95; Anchor='September recorded receivables, disputes or offsets versus outstanding creditworthy invoices.'},
    @{Key='D prepaid recovery'; Kind='Distress'; Field='PrepaidRecovery'; Low=.05; High=.45; Anchor='September prepaid expenses, recoverable vendor deposits versus consumed services.'},
    @{Key='D other operating asset recovery'; Kind='Distress'; Field='OtherAssetRecovery'; Low=.10; High=.55; Anchor='September other assets and limitations on transfer of development and contractual rights.'},
    @{Key='D intangible recovery'; Kind='Distress'; Field='IntangibleRecovery'; Low=0; High=.30; Anchor='September carrying value and dependence on an operating buyer.'},
    @{Key='D private investment recovery'; Kind='Distress'; Field='PrivateInvestmentRecovery'; Low=.15; High=.75; Anchor='September carrying value of minority illiquid stakes, with distressed selling uncertainty.'},
    @{Key='D customer claims'; Kind='Distress'; Field='CustomerClaimFraction'; Low=.20; High=.80; Anchor='September $11.917bn customer funding and $1.9bn moved to liabilities on cancellable contracts.'},
    @{Key='D incremental lease claims'; Kind='Distress'; Field='IncrementalLeaseClaims'; Low=2; High=9; Anchor='September $18.697bn operating lease liability, allowed claims incremental to asset sales.'},
    @{Key='D administration'; Kind='Distress'; Field='AdminCost'; Low=.75; High=2.5; Anchor='Model pooled process expense and size of the September balance sheet.'},
    @{Key='D resolution timing'; Kind='Distress'; Field='Year'; Low=1; High=4; Anchor='2027 and later maturities across debt and project tranches, proxy resolution horizon.'}
)

$baseline = & $model -AsObject -BaseOnly
if ([math]::Abs($baseline.WeightedValue - [decimal]12.6096726930676) -gt [decimal]0.00000001) {
    throw 'Published Model base failed to reproduce.'
}
if (($hoursPerYear * [decimal]10 / 100000) -ne [decimal]0.876) {
    throw 'Known electricity-cost conversion failed.'
}
$caseA = $baseline.Inputs[0]
$siteCostPerMW = [decimal]$caseA.Yield[0] * [decimal]$caseA.Site[0]
for ($j=1; $j -lt 10; $j++) { $siteCostPerMW *= 1+$siteCostGrowth }
$derivedEvidence = [pscustomobject]@{
    DeliveredPolarisFraction=$benchmarks.PolarisReadyMW/$benchmarks.PolarisContractedMW
    IrenNvidiaUsdMPerSiteMWYear=$benchmarks.IrenNvidiaContract*1000/$benchmarks.IrenNvidiaTerm/$benchmarks.IrenNvidiaSiteMW
    IrenMicrosoftGpuUsdMPerCriticalMW=$benchmarks.IrenMicrosoftHardware*1000/$benchmarks.IrenMicrosoftITMW
    Q3IncrementalUtilityShare=$benchmarks.CurrentUtilityCostChange/($benchmarks.RevenueQ3-$benchmarks.PriorRevenueQ3)
    UtilityCostIncreaseQ2=$benchmarks.PriorUtilityCostChange
    TexasUsdMPerContinuousMWYear=$hoursPerYear*$benchmarks.EiaTexasCentsPerKWh/100000
    NorthDakotaUsdMPerContinuousMWYear=$hoursPerYear*$benchmarks.EiaNorthDakotaCentsPerKWh/100000
    VirginiaUsdMPerContinuousMWYear=$hoursPerYear*$benchmarks.EiaVirginiaCentsPerKWh/100000
    AOriginalP1SiteUsdMPerMWYear=[decimal]$caseA.Yield[0]*[decimal]$caseA.Site[0]
    AOriginalP10SiteUsdMPerMWYear=[decimal]$caseA.Yield[9]*[decimal]$caseA.Site[9]
    ARevisedP10SiteUsdMPerMWYear=$siteCostPerMW
    ARevisedP10SiteFraction=$siteCostPerMW/[decimal]$caseA.Yield[9]
}

function Get-EndpointOverrides($inputRow,$endpoint,$original) {
    $next = @{Common=@{}; Cases=@{}; Distress=@{}; Stub=@{}}
    switch ($inputRow.Kind) {
        'Common' { $next.Common[$inputRow.Field] = [decimal]$endpoint }
        'CommonArray' { $next.Common[$inputRow.Field] = @($endpoint | ForEach-Object { [decimal]$_ }) }
        'Vintage' {
            $fractions = @([decimal]0.05,[decimal]0.20,[decimal]0.75)
            $ages = for ($j=0; $j -lt 3; $j++) { @{Fraction=$fractions[$j]; Life=[decimal]$endpoint[$j]} }
            $next.Common.openingEquipmentAge = @($ages)
        }
        'Distress' { $next.Distress[$inputRow.Field] = [decimal]$endpoint }
        'Stub' { $next.Stub[$inputRow.Field] = [decimal]$endpoint }
        default {
            for ($j=0; $j -lt $original.Inputs.Count; $j++) {
                $case = $original.Inputs[$j]
                $old = $case[$inputRow.Field]
                $target = $endpoint[$j]
                if ($inputRow.Kind -eq 'Case') {
                    $value = $null
                    if ($null -ne $target) { $value = [decimal]$target }
                } elseif ($inputRow.Kind -eq 'Other') {
                    $value = @($old | ForEach-Object { [decimal]$_ * [decimal]$endpoint })
                } elseif ($inputRow.Kind -eq 'Path') {
                    $openingDiff = [decimal]$target[0] - [decimal]$old[0]
                    $closingDiff = [decimal]$target[1] - [decimal]$old[9]
                    $value = @(for ($p=0; $p -lt 10; $p++) {
                        [decimal]$old[$p] + $openingDiff + ($closingDiff - $openingDiff) * $p / 9
                    })
                } else {
                    # Shift the underlying profile, preserving its year-to-year
                    # shape after phase-in and tapering isolated P1 build tests.
                    $difference = [decimal]$target - [decimal]$old[9]
                    if ($inputRow.Last) { $difference = [decimal]$target - [decimal]$old[0] }
                    $value = @(for ($p=1; $p -le 10; $p++) {
                        $fraction = [decimal]0
                        if ($p -ge $inputRow.Full) { $fraction = [decimal]1 }
                        elseif ($p -ge $inputRow.First) { $fraction = [decimal]($p-$inputRow.First+1)/($inputRow.Full-$inputRow.First+1) }
                        if ($inputRow.Last) {
                            if ($p -ge $inputRow.Last) { $fraction = [decimal]0 }
                            else { $fraction *= [decimal]($inputRow.Last-$p)/($inputRow.Last-1) }
                        }
                        [decimal]$old[$p-1] + $fraction * $difference
                    })
                }
                $next.Cases[$case.ID] = @{$inputRow.Field=$value}
            }
        }
    }
    return $next
}

$screen = foreach ($inputRow in $sweepInputs) {
    $lowOverrides = Get-EndpointOverrides $inputRow $inputRow.Low $baseline
    $highOverrides = Get-EndpointOverrides $inputRow $inputRow.High $baseline
    $lowResult = & $model -AsObject -BaseOnly -Overrides $lowOverrides
    $highResult = & $model -AsObject -BaseOnly -Overrides $highOverrides
    [pscustomobject]@{
        Assumption=$inputRow.Key; Low=$inputRow.Low; High=$inputRow.High
        LowValue=$lowResult.WeightedValue; HighValue=$highResult.WeightedValue
        Spread=[math]::Abs($highResult.WeightedValue-$lowResult.WeightedValue)
        Anchor=$inputRow.Anchor
    }
}
$screen = @($screen | Sort-Object Spread -Descending)

$yieldOverrides = @{Cases=@{}}
foreach ($case in ($baseline.Inputs | Where-Object { $_.ID -in @('A','B') })) {
    $updatedYield = @(for ($j=0; $j -lt 10; $j++) {
        [decimal]$addition = 0
        if ($j -lt $yieldAdd.Count) { $addition = $yieldAdd[$j] }
        [decimal]$case.Yield[$j] + $addition
    })
    $yieldOverrides.Cases[$case.ID] = @{Yield=$updatedYield}
}
$afterYield = $null
$final = $null
if (-not $ScreenOnly) {
    $afterYield = & $model -AsObject -BaseOnly -Overrides $yieldOverrides
    $yieldOverrides.Cases.A.Site = @(for ($j=0; $j -lt 10; $j++) {
        [decimal]$caseA.Site[$j] - $siteFractionCut[$j]
    })
    $final = & $model -AsObject -Overrides $yieldOverrides
}

if ($AsObject) {
    [pscustomobject]@{ Baseline=$baseline; Screen=$screen; AfterYield=$afterYield; Final=$final; Evidence=$derivedEvidence }
} else {
    "Model weighted USD/share: $($baseline.WeightedValue)"
    $screen | Format-Table Assumption,@{L='Low';E={$_.LowValue.ToString('F4')}},
        @{L='High';E={$_.HighValue.ToString('F4')}},@{L='Spread';E={$_.Spread.ToString('F4')}} -AutoSize
    $derivedEvidence | Format-List
    if ($null -ne $final) {
        "After N2 weighted USD/share: $($afterYield.WeightedValue)"
        "Reinforce weighted USD/share: $($final.WeightedValue)"
        for ($j=0; $j -lt $final.Base.Count; $j++) {
            [pscustomobject]@{ID=$final.Base[$j].ID; Before=$baseline.Base[$j].Value;
                AfterN2=$afterYield.Base[$j].Value; Final=$final.Base[$j].Value; Unfloored=$final.Base[$j].Unfloored}
        }
        foreach ($case in ($final.Base | Where-Object { $_.ID -in @('A','B') })) {
            $case.Annual | Format-Table Year,Revenue,Site,EBIT,NI,DA,Capex,WCInvestment,OtherInvestment,Borrow,OwnerCF,Capital,Debt
            $case | Format-List ID,Growth,Return,ReinvestmentRate,NetInvestment11,OwnerCF11,PVOwnerCF,PVTV,Unfloored,Value
        }
        $final.Distress | Format-List ID,Probability,Unfloored,Value
        $final.Sensitivities | ForEach-Object {
            [pscustomobject]@{ID=$_.ID; Minus=$_.Minus.Value; Plus=$_.Plus.Value; NoNew=$_.NoNew.Value; PreFade=$_.PreFade.Value}
        } | Format-Table -AutoSize
    }
}
