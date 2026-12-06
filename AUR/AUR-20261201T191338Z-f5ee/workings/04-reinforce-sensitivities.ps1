param([ValidateSet('Screen','Revalue')][string]$Mode = 'Screen')
$ErrorActionPreference = 'Stop'

# Use the original model's definitions and valuation functions. Skip its report.
$source = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$reportStart = $source.IndexOf('$probabilityTotal = $distressProbability', [StringComparison]::Ordinal)
if ($reportStart -lt 0) { throw 'The model report boundary changed.' }
. ([scriptblock]::Create($source.Substring(0, $reportStart)))

# Prior-evidence bounds. Array values represent the P10 anchor, with the changes
# phased in from P3. Unchanged cases and untested inputs retain the original path.
# Case arrays always run in A, B, C order. Explicit zeroes denote an inactive stream.
$screen = [ordered]@{
    'DaaS effective fee' = @{Field='DPrice'; Low=@(0.75,0.40,0); High=@(1.10,0.85,0); Anchor='Competitive quote below the $0.85 company illustration versus some of the endpoint-adjusted customer savings retained.'}
    'DaaS active trucks' = @{Field='DTrucks'; Low=@(22000,11500,0); High=@(52000,36000,0); Anchor='Slower OEM rollout and part of a moderate adoption market versus broader series production and a material fraction of the 170,000-truck accelerated industry case.'}
    'Early DaaS activation' = @{Field='DTrucks'; Early=$true; Low=@(500,350,0); High=@(1250,950,0); Anchor='P2 average from slower release and acceptance versus substantial use of the reported initial upfit capacity and concurrent factory deliveries.'}
    'DaaS annual miles per truck' = @{Field='DMiles'; Low=@(150000,150000,0); High=@(250000,250000,0); Anchor='PitchBook mature AV miles versus Aurora investor-day utilization.'}
    'DaaS variable cost' = @{Field='DCost'; Low=@(0.24,0.22,0); High=@(0.56,0.48,0); Anchor='Industrial kit and light support versus persistent hardware, remote operations and field-service burden near earlier ramp costs.'}
    'TaaS effective fee' = @{Field='TPrice'; Low=@(1.95,1.90,1.95); High=@(2.55,2.45,2.55); Anchor='Company launch rate versus upper carrier benchmark including indirect costs and nominal mix.'}
    'TaaS active trucks' = @{Field='TTrucks'; Low=@(200,80,650); High=@(500,300,1600); Anchor='Company launch fleet ceiling for scaled paths and dedicated-corridor density for C.'}
    'TaaS annual miles per truck' = @{Field='TMiles'; Low=@(150000,150000,145000); High=@(225000,225000,205000); Anchor='Independent autonomous use illustration versus company early cohort run rate and dedicated-lane limits.'}
    'TaaS variable cost' = @{Field='TCost'; Low=@(1.35,1.42,1.25); High=@(2.05,2.16,1.82); Anchor='Carrier cost less driver, fleet depreciation and fixed support versus continued service and handling costs.'}
    'Fixed direct support' = @{Field='Support'; Low=@(100,45,8); High=@(320,145,26); Anchor='Shared dispatch and support centers versus more staffed terminals and heterogeneous routes.'}
    'R&D excluding D&A and SBC' = @{Field='RD'; Low=@(700,300,15); High=@(1550,700,70); Anchor='Aurora steady-R&D plan and run rate versus continuing full platform development across more OEMs, or narrowed corridor capability.'}
    'SG&A excluding D&A and SBC' = @{Field='SGA'; Low=@(410,125,17); High=@(820,265,46); Anchor='Illustrative scaled lean sales organization versus added field and commercial coordination.'}
    'SBC expense' = @{Field='SBC'; Low=@(230,85,5); High=@(540,210,32); Anchor='Recent awards with selective hiring versus continued recruiting and retention at larger or competitive operations.'}
    'Cash capital expenditure' = @{Field='Capex'; Low=@(82,78,40); High=@(650,210,75); Anchor='Company below-1% scaled capex ambition in A versus Verisk gross capex check, with ongoing field and fleet costs in B/C.'}
    'Recurring D&A' = @{Field='RecDa'; Low=@(150,80,42); High=@(270,145,61); Anchor='Longer-use kits versus shorter technology and fleet replacement, within modeled capital stock.'}
    'Net operating working-capital ratio' = @{Field='WcAssetRatio'; Low=@(0.10,0.115,0.11); High=@(0.19,0.20,0.20); Anchor='Thirty-day invoices with vendor support versus inventory and deposits. With liabilities fixed, P10 net 2-11% A, 3.5-12% B, 4-13% C.'}
    'Long-run nominal growth' = @{Field='Growth'; Low=@(0.022,0.018,0.018); High=@(0.034,0.032,0.032); Anchor='FHWA combination-truck traffic scenarios plus modest nominal pricing.'}
    'Protected return on new capital' = @{Field='MoatReturn'; Low=@(0.11,$null,$null); High=@(0.1927,$null,$null); Anchor='Slightly above cost of equity for a weak retained advantage versus Verisk return on gross assets proxy.'}
    'Opening unrestricted cash' = @{Scalar='valuationCash'; Low=850; High=907; Anchor='October-November at above the $250m later Q4 guide versus prior roughly $190m quarterly run rate, no unreported proceeds.'}
    'Minimum operating cash' = @{Scalar='minimumCash'; Low=60; High=170; Anchor='Approximate single month cash use before capex versus closer to two months of guided use.'}
    'Opening federal losses' = @{Scalar='openingNol'; Low=2000; High=3800; Anchor='Haircut for ownership and uncertain utilization versus FY25 pool plus estimated 2026 operating losses.'}
    'Federal R&D credits' = @{Scalar='federalCredits'; Low=0; High=248; Anchor='Ownership or realizability limits versus full reported carryforward.'}
    'Net state tax rate' = @{Scalar='stateNetRate'; Low=0.02; High=0.06; Anchor='Narrower state nexus and apportionment versus broader taxable footprint, with no separately credited state carryforward.'}
    'December revenue stub' = @{Scalar='decRevenue'; Low=0.5; High=1.5; Anchor='Range around the allocation of the $3m revised Q4 residual if early or late deliveries shift.'}
    'Opening estimate of net WC' = @{Scalar='openingWcAssets'; Low=17; High=39; Anchor='Change in inventory and other current assets around September balance. Other opening liabilities held while testing net WC.'}
    'Acquired technology amortization exposure' = @{Scalar='legacyOpening'; Low=0; High=617; Anchor='Early book impairment versus carrying historical acquired technology through the disclosed life. No cash tax basis assumed.'}
    'Distress timing (periods)' = @{Scalar='distressPeriod'; Low=1; High=3; Anchor='Opening cash bridge versus extra financing time before distressed asset proceeds.'}
    'Distress residual cash' = @{Scalar='distressCash'; Low=25; High=135; Anchor='Late wind-down versus preserving a limited operating reserve through an early sale.'}
    'Distress equipment proceeds' = @{Scalar='distressFleetRecovery'; Low=20; High=90; Anchor='Specialized hardware scrappage versus saleable base trucks and test equipment, below opening PP&E.'}
    'Distress IP proceeds' = @{Scalar='distressIpRecovery'; Low=0; High=80; Anchor='No qualified buyer versus a strategic sale in the range of related distressed transactions.'}
    'Distress lease claims' = @{Scalar='distressLeaseClaims'; Low=25; High=80; Anchor='Negotiated cure versus September recognized operating leases.'}
    'Distress staff and vendor claims' = @{Scalar='distressStaffVendorClaims'; Low=60; High=140; Anchor='Settlement below September operating accruals versus ongoing payroll and supplier obligations.'}
    'Distress wind-down cost' = @{Scalar='distressWindDownCosts'; Low=15; High=60; Anchor='Orderly asset transfer versus costly shutdown and creditor process.'}
}

$phase = [decimal[]]@(0,0,0.15,0.30,0.45,0.60,0.75,0.90,1,1)
$launchPhase = [decimal[]]@(0.5,1,0.65,0.35,0,0,0,0,0,0)
$expectedBase = [decimal]4.0668759570333462289747048358

# Research tests recorded after the screen and before opening new sources.
$researchTests = [ordered]@{
    N1 = 'Active DaaS trucks: raise for minimum-purchase contracts and documented production and active fleet ramp across OEMs; lower for volume options, constrained capacity, slipped SOP, or evidence of a slower delivery-to-service conversion. Intermediate build counts alone cannot establish 2036 active trucks.'
    N2 = 'Effective DaaS fee: raise for matched long-haul customer invoices or binding schedules with a premium the carrier can keep paying; lower for sustained comparable offers or contracted competitive pricing at a smaller fee. Separate software fees from hardware sales, subsidies, trucking gross revenue and spend on the conventional service.'
    N3 = 'Variable DaaS cost: raise for enforceable hardware charges, labor intensity, insurance or maintenance that exceeds the current unit allowance; lower for a costed lifecycle and field-service budget or demonstrated declines in cost per serviced mile. Aggregate margins and proposed hardware prices are insufficient on their own.'
    N4 = 'DaaS utilization: raise for measured sustained annual miles per active driverless truck on equivalent routes; lower for calendar cohort evidence on paid miles, dwell, deadhead or dispatch that limits achievable annual mileage. Separate annualized demonstrations, total cohort miles and miles per individual truck.'
    N5 = 'R&D excluding D&A and SBC: raise for recurring validation, platform and computing investment of greater scale after deployment; lower for correlated evidence that core validation is reusable and OEM/supplier work materially replaces Aurora development, net of partner charges and capitalization. Scope and cost classification must match.'
}

# N4: blend in a lower mature utilization level across the commercial ramp.
# The early pilots are unchanged. New sources never establish Aurora's annual
# active-truck cohort miles directly, so these endpoints are judgments.
$revisions = [ordered]@{
    A = @{ DMiles = [decimal[]]@(195000,205000,212897,215696,218397,219078,218750,216500,215000,215000) }
    B = @{ DMiles = [decimal[]]@(175000,186000,192760,196382,198901,201305,203595,204838,205000,205000) }
}

function Get-CaseSet($Item, $Bound, [bool]$ApplyRevisions) {
    $localCases = [ordered]@{}
    foreach ($key in $cases.Keys) { $localCases[$key] = $cases[$key].Clone() }
    if ($null -ne $Item -and $Item.ContainsKey('Scalar')) {
        Set-Variable -Name $Item.Scalar -Value ([decimal]$Bound) -Scope Local
    }
    $excessCash = $valuationCash - $minimumCash
    $normalizedTaxRate = $federalRate + $stateNetRate
    if ($null -ne $Item -and $Item.ContainsKey('Field')) {
        for ($index = 0; $index -lt 3; $index++) {
            if ($null -eq $Bound[$index]) { continue }
            $key = @('A','B','C')[$index]
            $case = $localCases[$key]
            $field = $Item.Field
            if ($case[$field] -is [array]) {
                $path = [decimal[]]$case[$field].Clone()
                if ($path[-1] -eq 0) { continue }
                $anchor = $path[-1]
                $ramp = $phase
                if ($Item.Early) {
                    $anchor = $path[1]
                    $ramp = $launchPhase
                }
                $change = [decimal]$Bound[$index] - $anchor
                for ($year = 0; $year -lt 10; $year++) {
                    $path[$year] *= [decimal]1 + $ramp[$year] * $change / $anchor
                }
                $case[$field] = $path
            } else {
                $case[$field] = [decimal]$Bound[$index]
            }
        }
    }
    if ($ApplyRevisions) {
        foreach ($key in $revisions.Keys) {
            foreach ($field in $revisions[$key].Keys) { $localCases[$key][$field] = $revisions[$key][$field] }
        }
    }
    $result = [ordered]@{}
    $weighted = [decimal]0
    foreach ($key in $localCases.Keys) {
        $case = $localCases[$key]
        if ($ApplyRevisions) {
            $baseCase = Get-Scenario $case $baseRate $debtShare $false
            $result[$key] = @{
                Base=$baseCase; Case=$case
                Minus=(Get-Scenario $case ($baseRate - [decimal]0.01) $debtShare $false)
                Plus=(Get-Scenario $case ($baseRate + [decimal]0.01) $debtShare $false)
                NoBorrow=(Get-Scenario $case $baseRate ([decimal]0) $false)
                Held=(Get-Scenario $case $baseRate $debtShare $true)
            }
        } else {
            $result[$key] = Get-Scenario $case $baseRate $debtShare $false
            $baseCase = $result[$key]
        }
        $weighted += $baseCase.PerShare * $case.Probability
    }
    $distressNet = $distressCash + $distressFleetRecovery + $distressIpRecovery - $distressLeaseClaims - $distressStaffVendorClaims - $distressWindDownCosts
    $result['D'] = [math]::Max([decimal]0,$distressNet) / (Get-DiscountFactor $baseRate $distressPeriod) / $shares
    $weighted += $result['D'] * $distressProbability
    return [pscustomobject]@{Values=$result; Weighted=$weighted}
}

$baseline = Get-CaseSet $null $null $false
if ([math]::Abs($baseline.Values['A'].PerShare - $expectedBase) -gt [decimal]0.000000001) { throw 'The original protection-case valuation did not reproduce.' }
"Original weighted value: $($baseline.Weighted)"
if ($Mode -eq 'Screen') {
    $measurements = foreach ($name in $screen.Keys) {
        $item = $screen[$name]
        $low = Get-CaseSet $item $item.Low $false
        $high = Get-CaseSet $item $item.High $false
        [pscustomobject][ordered]@{
            Assumption=$name; Low=($item.Low -join '/'); High=($item.High -join '/')
            WeightedLow=$low.Weighted; WeightedHigh=$high.Weighted; Spread=[math]::Abs($high.Weighted-$low.Weighted); Anchor=$item.Anchor
        }
    }
    $measurements | Sort-Object Spread -Descending | ConvertTo-Csv -NoTypeInformation
} else {
    $result = Get-CaseSet $null $null $true
    "Annual miles at one 600-mile run each day: $([decimal]600 * [decimal]365)"
    "Mobileye 2025 reported net R&D excluding reported R&D SBC, USDm: $([decimal]1151 - [decimal]239)"
    "Revised weighted value: $($result.Weighted)"
    foreach ($key in @('A','B','C')) {
        $row = $result.Values[$key]
        "Outcome $key"
        [pscustomobject][ordered]@{
            Before=$baseline.Values[$key].PerShare; After=$row.Base.PerShare; Unfloored=$row.Base.UnflooredPerShare
            Minus=$row.Minus.PerShare; Plus=$row.Plus.PerShare; NoBorrow=$row.NoBorrow.PerShare; Held=$row.Held.PerShare
            MinusUnfloored=$row.Minus.UnflooredPerShare; PlusUnfloored=$row.Plus.UnflooredPerShare; HeldUnfloored=$row.Held.UnflooredPerShare
        } | Format-List | Out-String
        if ($revisions.Contains($key)) {
            $row.Base | Select-Object -Property * -ExcludeProperty Rows | Format-List | Out-String
            $row.Base.Rows | ConvertTo-Csv -NoTypeInformation
        }
    }
    "Outcome D: $($result.Values['D'])"
}
