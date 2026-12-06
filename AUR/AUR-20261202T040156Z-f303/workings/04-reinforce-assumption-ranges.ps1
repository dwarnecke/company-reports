param([switch]$Updated)
$ErrorActionPreference = 'Stop'

# Sources here are the evidence available at the end of Model, before the Stage 04 research.
# In a series test, P1 stays fixed and the endpoint change is phased in linearly unless noted.
# Mature A truck share starts changing in P5, separate from the earlier factory ramp timing test.
$originalFile = Join-Path $PSScriptRoot '03-model-owner-dcf.ps1'
$original = Get-Content -LiteralPath $originalFile -Raw
$modelAnchor = '$baseRate = $treasury10 + $equityRiskPremium'
if (-not $original.Contains($modelAnchor)) { throw 'Stage 03 input anchor is missing.' }

$marketBaseMiles = 192.520D
$marketGrowth = .013D
$marketGrowthYears = 12

function Set-Endpoint {
    param([hashtable]$Case, [string]$Field, [decimal]$Value, [int]$End = 9, [int]$Start = 0)
    $series = $Case[$Field]
    $difference = $Value - $series[$End]
    for ($index = $Start + 1; $index -le $series.Length - 1; $index++) {
        $fraction = if ($index -le $End) { [decimal]($index - $Start) / ($End - $Start) } else { [decimal]($series.Length - 1 - $index) / ($series.Length - 1 - $End) }
        $series[$index] += $difference * $fraction
    }
}

# Scope identifies the single assumption being changed. Directions were set before new searches.
$tests = @(
    @{ Key='A DaaS fee'; Low=.65D; Base=.85D; High=.95D; Evidence='B mature fee and about $1/mile of conventional driver labor before any value retained by the carrier, Aurora Investor Day'; Up='Executed repeated contracts with high realized mile fees, minimums, insurance or support included, and verified carrier savings'; Down='Bid terms with lower fees, tiers or credits, or carrier net savings too thin to fund the asking rate'; Edit='for ($i=0;$i -lt 10;$i++) { $scenarios[0].DFee[$i]=$target }' }
    @{ Key='A DaaS active trucks P10'; Low=45000D; Base=72000D; High=95000D; Evidence='Company 30,000 exit-2030 vision, independent heavy-duty market stock, and Steer 170,000 US high-adoption vehicles by 2035 discussed in Weigh'; Up='Binding OEM model programs, serial production and customer fleet order volumes sufficient for replenishment and installs'; Down='Single-platform dependence, competing factory fitments, low signed volumes or supply constraints that persist beyond launch'; Edit='Set-Endpoint $scenarios[0] DTrucks $target -Start 3' }
    @{ Key='A DaaS paid miles P10'; Low=175D; Base=235D; High=250D; Evidence='175k modeled launch, operator observations above 225k annualized and company 250k illustrative DaaS, Weigh and Investor Day'; Up='Several cohorts with actual billable utilization near 250k, low empty miles or guaranteed contracted mileage'; Down='Observed revenue miles below the truck odometer pace, weather/routing limitations or explicit unpaid mileage'; Edit='Set-Endpoint $scenarios[0] DMiles $target' }
    @{ Key='A DaaS direct cost P10'; Low=.30D; Base=.36D; High=.46D; Evidence='Company $0.34 implied all-in at its indicated 60% gross margin, B direct unit cost $0.37, and remote support/production uncertainties in Weigh'; Up='Hardware, maintenance, remote-assistance and liability charges priced above current allowance across covered miles'; Down='Binding hardware cost or observed support and failure rates showing the same services can be delivered below modeled cost'; Edit='Set-Endpoint $scenarios[0] DCost $target' }
    @{ Key='A development expense P10 before tangible D&A'; Low=2075D; Base=2600D; High=3300D; Evidence='Management 7x revenue/R&D aspiration and baseline $803m trailing with larger modeled validation burden across platforms'; Up='Comparable recurring spending scaled to deployed fleet, or evidence that additional fleets and operating domains require new research teams'; Down='Observed sustained operating-domain productivity or partner-provided engineering that reduces the expense Aurora must incur'; Edit='Set-Endpoint $scenarios[0] RandD $target' }
    @{ Key='A SG&A expense P10'; Low=1020D; Base=1350D; High=1660D; Evidence='Aurora 7% at scale in Investor Day and B mature SG&A intensity under competitive multi-fleet service'; Up='Evidence post-sale service, OEM or risk overhead scales as a larger share'; Down='Actual dealer/service split and mature volume demonstrating lower recurring commercial support'; Edit='Set-Endpoint $scenarios[0] Sga $target' }
    @{ Key='A DaaS adoption timing P5'; Low=12000D; Base=24000D; High=30000D; Evidence='October 2026 launch slip and September 30,000 period-end 2030 vision, held P10 stock'; Up='Binding deliveries, installed fleet expansion and sustained monthly builds preceding 2031'; Down='Long qualification periods, binding orders clustered late or supplier dates moving as prior plans did'; Edit='Set-Endpoint $scenarios[0] DTrucks $target -End 4' }
    @{ Key='A early annual R&D P1-P4'; Low=745D; Base=850D; High=930D; Evidence='FY25 R&D $745m, Q3 annualized about $812m and ramp/hiring expense in Model'; Up='Contractual validation duties or actual quarterly run-rate well above current budget'; Down='Confirmed operational spending cuts or transfer to partner'; Edit='for ($i=0;$i -lt 4;$i++) { $scenarios[0].RandD[$i]+=($target-850D)*(4D-$i)/4D }' }
    @{ Key='A return on new capital R'; Low=.10D; Base=.12D; High=.1241D; Evidence='Just above r at low, 12.41% current after-tax unadjusted auto-parts benchmark at high'; Up='Repeated profitable renewal agreements and original evidence of capital-light improvement with protected pricing'; Down='Evidence that recurring OEM program capital and switching costs fail to protect returns'; Edit='$factoryReturn=$target' }
    @{ Key='Perpetual nominal growth A-C'; Low=.02D; Base=.03D; High=.033D; Evidence='Fed 2% long-run inflation and FHWA 1.3% long-run combination freight VMT growth'; Up='Primary market forecasts with persistently higher freight miles and realized passthrough'; Down='Primary physical freight data with secular stagnation or convergence below inflation'; Edit='$terminalGrowth=$target' }
    @{ Key='B DaaS fee P10'; Low=.605D; Base=.65D; High=.75D; Evidence='Model $0.75 launch and $0.65 maturity, bounded on downside by a continuing competitive license business and prior per-mile model ranges'; Edit='Set-Endpoint $scenarios[1] DFee $target' }
    @{ Key='B DaaS active trucks P10'; Low=25000D; Base=30000D; High=44000D; Evidence='Weigh midpoint competitor fleet, slow adoption and meaningful shares of US market after competitive supply arrives'; Edit='Set-Endpoint $scenarios[1] DTrucks $target' }
    @{ Key='B DaaS paid miles P10'; Low=175D; Base=205D; High=235D; Evidence='Model launch/route access and upper case achieved operational annualization in Aurora Investor Day'; Edit='Set-Endpoint $scenarios[1] DMiles $target' }
    @{ Key='B DaaS unit cost P10'; Low=.31D; Base=.37D; High=.41D; Evidence='Company implied hardware/service cost, B ramp P5/P10; price competition limits ability to absorb more'; Edit='Set-Endpoint $scenarios[1] DCost $target' }
    @{ Key='B development expense P10'; Low=600D; Base=850D; High=1100D; Evidence='B scaled spending and historical Aurora platform R&D, with continued platform validation duties'; Edit='Set-Endpoint $scenarios[1] RandD $target' }
    @{ Key='B SG&A P10'; Low=290D; Base=470D; High=600D; Evidence='7% company scale aspiration and B high-touch carrier/operator overhead numbers'; Edit='Set-Endpoint $scenarios[1] Sga $target' }
    @{ Key='C freight fee P10'; Low=2.40D; Base=2.50D; High=2.70D; Evidence='ATRI $2.336 in 2025 and Aurora illustrative $2 rate with fuel, projected from mature service'; Edit='Set-Endpoint $scenarios[2] TFee $target' }
    @{ Key='C freight fleet P10'; Low=460D; Base=500D; High=550D; Evidence='Model regional plateau and company approximate 500-truck retained TaaS scale'; Edit='Set-Endpoint $scenarios[2] TTrucks $target' }
    @{ Key='C freight paid miles P10'; Low=160D; Base=185D; High=210D; Evidence='Ramp achieved fleetwide unknown vs Aurora illustrative 200k and some reported 225k annualization'; Edit='Set-Endpoint $scenarios[2] TMiles $target' }
    @{ Key='C freight direct cost P10'; Low=1.55D; Base=1.72D; High=1.82D; Evidence='TaaS route economics, P8 optimized routes, ATRI conventional cost including reports of driver-labor costs'; Edit='Set-Endpoint $scenarios[2] TCost $target' }
    @{ Key='C development expense P10'; Low=8D; Base=12D; High=19D; Evidence='Small sustaining team P4 $21m and mature limited domain assumptions'; Edit='Set-Endpoint $scenarios[2] RandD $target' }
    @{ Key='C SG&A P10'; Low=11D; Base=14D; High=20D; Evidence='P4 transition cost $21m and preserved small regional corporate operation'; Edit='Set-Endpoint $scenarios[2] Sga $target' }
    @{ Key='Retained TaaS at P10, A/B'; Low=0D; Base=300D; High=500D; Evidence='DaaS shift and company TaaS cap/illustration of about 500 owned'; Edit='Set-Endpoint $scenarios[0] TTrucks $target; Set-Endpoint $scenarios[1] TTrucks $target' }
    @{ Key='Retained TaaS freight rate P10, A/B'; Low=2.10D; Base=2.28D; High=2.50D; Evidence='Trials at about $2 including fuel and period-10 carrier illustration $2.50'; Edit='Set-Endpoint $scenarios[0] TFee $target; Set-Endpoint $scenarios[1] TFee $target' }
    @{ Key='Retained TaaS annual miles P10, A/B'; Low=175D; Base=220D; High=240D; Evidence='175k modeled early Aurora fleet, and up to 225k annualized operator observations with further utilization upside'; Edit='Set-Endpoint $scenarios[0] TMiles $target; Set-Endpoint $scenarios[1] TMiles ($target-20D)' }
    @{ Key='Retained TaaS direct cost P10, A/B'; Low=1.60D; Base=1.79D; High=2.05D; Evidence='Fleet utilization, staff costs and fixed equipment from historic Aurora service and carrier benchmarks'; Edit='Set-Endpoint $scenarios[0] TCost $target; Set-Endpoint $scenarios[1] TCost ($target+.25D)' }
    @{ Key='Early R&D, B (P1 budget)'; Low=650D; Base=835D; High=930D; Evidence='Earlier Aurora annual runs around $676m-$745m, lower ongoing validation scope, and annualized current quarter plus ramp costs'; Edit='for ($i=0;$i -lt 4;$i++) { $scenarios[1].RandD[$i]+=($target-835D)*(4D-$i)/4D }' }
    @{ Key='Early R&D, C (P1 budget)'; Low=450D; Base=625D; High=790D; Evidence='Point at which operating expenditures fall during a solvent scope reduction, bounded near trailing baseline at the high end'; Edit='for ($i=0;$i -lt 3;$i++) { $scenarios[2].RandD[$i]+=($target-625D)*(3D-$i)/3D }' }
    @{ Key='Early A deployment capital expenditure P1'; Low=150D; Base=210D; High=270D; Evidence='Prior 2026 company budget and allowance for pilot fleet/terminal spend during factory transition'; Edit='for ($i=0;$i -lt 4;$i++) { $scenarios[0].Capex[$i]+=($target-210D)*(4D-$i)/4D }' }
    @{ Key='Working capital, A-C'; Low=.03D; Base=.05D; High=.09D; Evidence='30-day trade invoice terms with accounts payable offsets and mixed carrier contract billing'; Edit='foreach ($c in $scenarios) { Set-Endpoint $c NwcRatio ($c.NwcRatio[9]+$target-.05D) }' }
    @{ Key='Early accrued compensation offset, A-C'; Low=55D; Base=80D; High=100D; Evidence='Reported other current liabilities $100m including accrued compensation, then accrued payroll settles while revenue receivables build'; Edit='foreach ($c in $scenarios) { for ($i=0;$i -lt 6;$i++) { $c.AccrualOffset[$i]+=($target-80D)*(6D-$i)/6D } }' }
    @{ Key='Physical capex, maturity A'; Low=145D; Base=240D; High=310D; Evidence='Company sub-1% target vs test fleet, hub and service build; current capex observed $100m on low fleet'; Edit='Set-Endpoint $scenarios[0] Capex $target' }
    @{ Key='Physical capex, maturity B'; Low=42D; Base=110D; High=155D; Evidence='Customer equipment ownership, company capex target and multi-platform support spending'; Edit='Set-Endpoint $scenarios[1] Capex $target' }
    @{ Key='Physical capex, maturity C'; Low=28D; Base=35D; High=50D; Evidence='C replacement depreciation and established fleet maintenance/purchase obligations'; Edit='Set-Endpoint $scenarios[2] Capex $target' }
    @{ Key='Effective renewal life, A-C (years)'; Low=5D; Base=6D; High=8D; Evidence='Judgment around fleet vehicles, shorter-lived electronics and longer-lived facility equipment, based on filed asset lives in Model'; Edit='foreach ($c in $scenarios) { Set-Endpoint $c TangibleDa ($c.TangibleDa[9]*6D/$target) }' }
    @{ Key='Historical IP recognition time, A-C'; Low=8D; Base=9D; High=10D; Evidence='Intangibles placed in service mid-2025, ten-year estimated life and weighted revenue attribution, rounding to model years'; Edit='foreach ($c in $scenarios) { if ($target -eq 8D) { $c.IntangibleDa[7]+=$c.IntangibleDa[8]; $c.IntangibleDa[8]=0D } elseif ($target -eq 10D) { $c.IntangibleDa[9]=$c.IntangibleDa[8]/2D; $c.IntangibleDa[8]-=$c.IntangibleDa[9] } }'; Special='Finite amortization remains separate from the P10 recurring operating ratios in the slow run-off test.' }
    @{ Key='Maturity investment phase-in, A-C'; Low=7D; Base=8D; High=9D; Evidence='Net growth deployment needs gradually enter during late platform adoption and reach implied return level at P10'; Edit='$periodBeforeFade=[int]$target' }
    @{ Key='Effective incremental state tax, A-C'; Low=.01D; Base=.03D; High=.05D; Evidence='Apportioned mix of Sun Belt states and offsetting deductions/credits; federal rate remains statutory'; Edit='$effectiveStateRate=$target' }
    @{ Key='Usable federal opening NOL fraction, A-C'; Low=.50D; Base=.80D; High=1D; Evidence='FY25 $2,688m disclosed, ownership/expiration limitations and partial allowance uncertainty'; Edit='$usableOpeningNolFraction=$target' }
    @{ Key='Usable federal opening credits fraction, A-C'; Low=.25D; Base=.65D; High=1D; Evidence='FY25 $248m disclosed and 2037 onset of expiration, acquired credits and recognized limits'; Edit='$usableOpeningCreditFraction=$target' }
    @{ Key='Q4 operating and investing use'; Low=206D; Base=250D; High=275D; Evidence='Q3 actual $206m and Q4 company $250m cash forecast, additional fleet prepayments at higher endpoint'; Edit='$q4.CashUse=$target' }
    @{ Key='Q4 award cash withholding'; Low=13D; Base=23D; High=25D; Evidence='2025 Q4 $13m implied vs 2026 Q3 $23m and timing variation from Q3 filings'; Edit='$q4.AwardWithholding=$target' }
    @{ Key='Q4 bridge physical capex'; Low=36D; Base=58D; High=70D; Evidence='Q3 actual $36m and earlier $150m full-year less $92m spent, potential arrears on fleet output'; Edit='$q4.Capex=$target' }
    @{ Key='Operating minimum cash'; Low=60D; Base=100D; High=170D; Evidence='Approximately one to three months of the Q3 $170m operating cash use'; Edit='$minimumCash=$target' }
    @{ Key='Diluted shares, non-market-based'; Low=2189.447857D; Base=2206.447857D; High=2206.447857D; Evidence='Basic plus 109m RSUs and 60m exercisable vs 77m total options; no quoted price used'; Edit='$shares=$target' }
    @{ Key='C opening plant/intangible write-down'; Low=400D; Base=570D; High=600D; Evidence='Historical assets brought to service and value loss of discontinued national commercialization'; Edit='$scenarios[2].Impairment=$target-70D; $scenarios[2].IntangibleDa[1]+=570D-$target' }
    @{ Key='D cash burn before sale'; Low=690D; Base=785D; High=850D; Evidence='Previous trailing cash use $800m and possible pre-sale operating curtailment'; Edit='$distress.OperatingAndCapexUse=$target' }
    @{ Key='D plant realization'; Low=35D; Base=65D; High=110D; Evidence='September net PP&E $189m and distressed value discounts for specialized equipment and leased sites'; Edit='$distress.PlantRealization=$target' }
    @{ Key='D technology realization'; Low=0D; Base=25D; High=75D; Evidence='Embark demonstrates a strategic buyer may exist and filing technology base is $617m with no independent bid'; Edit='$distress.TechnologyRealization=$target' }
    @{ Key='D other collections'; Low=0D; Base=12D; High=27D; Evidence='September operating current asset balance excluding restricted cash, with collections uncertain'; Edit='$distress.OtherCollections=$target' }
    @{ Key='D lease settlement'; Low=40D; Base=55D; High=80D; Evidence='Filed lease liability $80m and partial assignment/compromise possible'; Edit='$distress.LeaseSettlement=$target' }
    @{ Key='D working claims'; Low=80D; Base=100D; High=135D; Evidence='September other current liabilities $100m, with collection and payroll timing and potential orderly disposal claims'; Edit='$distress.WorkingClaims=$target' }
    @{ Key='D other claims'; Low=4D; Base=8D; High=12D; Evidence='FY25 $4m other liabilities to $8m September 2026 and further pre-settlement claims'; Edit='$distress.OtherClaims=$target' }
    @{ Key='D resolution timing (annual discount periods)'; Low=1D; Base=1D; High=2D; Evidence='P1 funding wall and potential contested liquidation through P2, holding final claims and cash fixed to isolate payout timing'; Edit='$distress.Years=[int]$target' }
    @{ Key='D wind-down costs'; Low=15D; Base=25D; High=50D; Evidence='Embark liquidation carve-out and Aurora employee, facility and disposal footprint'; Edit='$distress.WindDown=$target' }
)

# Values added after the evidence review are scoped below the independent screen.
$confirmedChanges = @(
    @{ Key='A DaaS active trucks P10'; Value=64000D }
)

function Invoke-StageModel {
    param([scriptblock]$Override, [decimal]$Target)
    $insertion = if ($Override) { $Override.ToString() } else { '' }
    $body = $original.Replace($modelAnchor, "$insertion`n" + $modelAnchor)
    # The base model's last-period cash flow table is supplemented with machine-readable weighted value.
    $body += "`n" + '[pscustomobject]@{ Weighted=($weighted + $distress.Probability * $d.Floored); Factory=$scenarios[0] }'
    $result = & ([scriptblock]::Create($body))
    return @{ Weighted = $result[-1].Weighted; Factory = $result[-1].Factory; Output = $result[0..($result.Length-2)] }
}

$check = 1D
for ($period=0; $period -lt 2; $period++) { $check *= 1D + .10D }
if (121D / $check -ne 100D) { throw 'Decimal arithmetic check failed.' }

if ($Updated) {
    $edits = $confirmedChanges | ForEach-Object {
        $test = $tests | Where-Object Key -eq $_.Key
        '$target = ' + ([string]$_.Value) + 'D; ' + $test.Edit
    }
    $updatedModel = Invoke-StageModel ([scriptblock]::Create($edits -join "`n")) 0D
    $updatedModel.Output
    $factory = $updatedModel.Factory
    $marketMiles = $marketBaseMiles
    for ($period=0; $period -lt $marketGrowthYears; $period++) { $marketMiles *= 1D + $marketGrowth }
    'Factory Standard active DaaS trucks P1-P10: ' + (($factory.DTrucks | ForEach-Object { '{0:F2}' -f $_ }) -join ', ')
    $subscriptionMiles = $factory.DTrucks[9] * $factory.DMiles[9] / 1000000D
    $carrierMiles = $factory.TTrucks[9] * $factory.TMiles[9] / 1000000D
    'P10 miles in billions: DaaS {0:F3}; TaaS {1:F3}; market {2:F3}; DaaS share {3:P4}; combined share {4:P4}' -f $subscriptionMiles,$carrierMiles,$marketMiles,($subscriptionMiles/$marketMiles),(($subscriptionMiles+$carrierMiles)/$marketMiles)
    'Updated weighted USD per share: {0:F8}' -f $updatedModel.Weighted
    exit
}

$base = Invoke-StageModel $null 0D
'Baseline weighted USD per share: {0:F8}' -f $base.Weighted
$results = foreach ($test in $tests) {
    try {
        $edit = [scriptblock]::Create($test.Edit)
        if ($test.Special) {
            # Keep the acquired (nonrecurring) amortization outside terminal recurring ratios when it finishes during P10.
            $amendment = '$terminalEbit = ($last.Ebit + $last.LegacyDa) * (1D + $terminalGrowth)'
            $before = $original
            $original = $original.Replace('$terminalEbit = $last.Margin * $terminalRevenue', $amendment)
        }
        $low = (Invoke-StageModel $edit $test.Low).Weighted
        $high = (Invoke-StageModel $edit $test.High).Weighted
        [pscustomobject]@{ Name=$test.Key; Low=$test.Low; Base=$test.Base; High=$test.High; WeightedLow=$low; WeightedHigh=$high; Spread=[math]::Abs([decimal]($high-$low)); Evidence=$test.Evidence }
    } finally {
        if ($test.Special) { $original=$before }
    }
}
$ordered = $results | Sort-Object -Property Spread -Descending
'Assumption | Low | Base | High | Weighted at low | Weighted at high | Absolute spread | Range basis'
foreach ($row in $ordered) {
    '{0} | {1} | {2} | {3} | {4:F5} | {5:F5} | {6:F5} | {7}' -f $row.Name,$row.Low,$row.Base,$row.High,$row.WeightedLow,$row.WeightedHigh,$row.Spread,$row.Evidence
}
'Pre-search decision criteria for the five largest moves'
foreach ($row in ($ordered | Select-Object -First 5)) {
    $test = $tests | Where-Object Key -eq $row.Name
    '{0} | Raise if {1} | Lower if {2} | Starting evidence {3}' -f $row.Name,$test.Up,$test.Down,$test.Evidence
}
