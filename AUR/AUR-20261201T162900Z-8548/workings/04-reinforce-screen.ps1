param([switch]$Updated)

# All numeric inputs are USD millions unless identified as USD per mile, percent, trucks or thousands of miles.
# Initial bounds use the 01-03 stage evidence. Tests with three entries map to A/B/C and change the same driver jointly.
# Mature commercial endpoints use a gradual adoption ramp, keeping the December stub and first annual contract assumptions unchanged.
[decimal[]]$ramp = @(0,0.15,0.30,0.45,0.60,0.72,0.83,0.91,0.96,1)
# Research predictions registered before gathering new sources:
# Fee: raise with binding/high realized fees for comparable coverage; lower with cheaper full-service bids, unbilled miles or buyer leverage.
# Cost: raise with recurring insurance, service, teleassist or hardware costs outside the modeled envelope; lower with proven all-in reductions.
# Fleet: raise with binding highway orders and verified serial output/acceptance; lower with delayed or canceled volume, weak conversion or shorter industrial lead times.
# Utilization: raise with several paid driverless highway fleets sustaining more miles per active truck; lower with observed uptime, duty-cycle or empty-mile constraints.
# R&D: raise with relevant multi-platform commercial programs retaining heavy validation/cloud spending; lower with achieved engineering leverage on comparable functions.
# SG&A: raise with observed overhead required to support industrial/transport sales; lower with achieved OEM channel leverage and ongoing customer support at lower cost.
# Terminal R or g: raise with durable independently demonstrated cost advantages and a larger physical end market; lower with transferable certifications and weaker demand.
$tests = @(
    @{ Name='DaaS fee'; Kind='Row'; Key='Dr'; Low=@(.55,.33,.45); High=@(.85,.65,.70); Basis='Old Aurora illustration $0.45/$0.55/$0.65 and later $0.85+; low B discounts the old midpoint 40% to allow for bargaining and unbilled miles' }
    @{ Name='DaaS direct cost'; Kind='Row'; Key='Dcost'; Low=@(.23,.22,.27); High=@(.45,.43,.49); Basis='Early model costs before complete kit/support savings; historical modeled hardware/software floor excludes field and claims' }
    @{ Name='DaaS fleet'; Kind='Row'; Key='D'; Low=@(26000,11500,750); High=@(80000,40000,2800); Basis='One-channel versus multiple-channel output; Weigh served-mile upper footprint with 250k/183k annual utilization' }
    @{ Name='DaaS miles per truck'; Kind='Row'; Key='Dmi'; Low=@(180,167,150); High=@(250,245,205); Basis='Aurora selected 225k run rate and 250k illustration; low ends allow shorter duty cycles and more idle time in regional service' }
    @{ Name='R&D scale'; Kind='Row'; Key='Rd'; Low=@(1210,360,20); High=@(2400,700,70); Basis='Aurora 7x illustrative revenue/R&D, $803m TTM, Mobileye persistent engineering or regional survival team' }
    @{ Name='SG&A scale'; Kind='Row'; Key='Sga'; Low=@(590,183,20); High=@(975,365,40); Basis='Aurora 7% illustration and $182m TTM, less regional overhead versus multiple-channel service costs' }
    @{ Name='TaaS fee'; Kind='Row'; Key='Tr'; Low=@(1.60,1.60,1.65); High=@(2.10,2.10,2.25); Basis='Aurora $2 includes surcharge; experienced fleet fuel and freight yield variability versus higher service intensity' }
    @{ Name='TaaS direct cost'; Kind='Row'; Key='Tcost'; Low=@(1.26,1.30,1.16); High=@(1.80,1.83,1.72); Basis='Aurora illustrative $2.00 all-in includes virtual driver, ATRI conventional $2.336 includes human driver, D&A and fuel' }
    @{ Name='TaaS fleet'; Kind='Row'; Key='T'; Low=@(250,180,350); High=@(500,500,500); Cap=500; Basis='Company illustrated fleet cap 500; transition can leave smaller intermediate service fleet' }
    @{ Name='TaaS miles per truck'; Kind='Row'; Key='Tmi'; Low=@(165,155,145); High=@(225,220,205); Basis='200k illustration and >225k selected truck run rate; regional delivery duty cycle' }
    @{ Name='Launch and fixed service cost'; Kind='Row'; Key='Service'; Low=@(20,15,4); High=@(85,70,20); Basis='Q3 cost of revenue $8m; fixed support centers, staffing and terminals after variable costs' }
    @{ Name='Capex'; Kind='Row'; Key='Capex'; Low=@(150,70,40); High=@(650,245,75); Basis='Mobileye 4.17% and Samsara about 2% equipment spend; larger roadside/network capital and regional owned iron' }
    @{ Name='P1 active DaaS fleet'; Kind='EarlyRow'; Key='D'; Low=@(50,25,0); High=@(225,140,35); Basis='Late 2027 initial OEM supply and unsigned fleet intentions, fewer customer-owned trucks in C' }
    @{ Name='P1 active TaaS fleet'; Kind='EarlyRow'; Key='T'; Low=@(150,135,100); High=@(390,350,275); Basis='91 authorizations, declared 200 milestone and proposed ceiling near 500' }
    @{ Name='P1 DaaS miles per truck'; Kind='EarlyRow'; Key='Dmi'; Low=@(100,90,80); High=@(195,185,160); Basis='Eleven-month rollout with utilization below illustrative mature miles' }
    @{ Name='P1 TaaS miles per truck'; Kind='EarlyRow'; Key='Tmi'; Low=@(100,90,85); High=@(184,175,160); Basis='Eleven-month ramp between narrow operations and around the annualized 200k TaaS illustration' }
    @{ Name='P1 DaaS fee'; Kind='EarlyRow'; Key='Dr'; Low=@(.60,.50,.50); High=@(.85,.80,.75); Basis='Original versus updated company pricing examples, adjusted for early usage and route mix' }
    @{ Name='P1 TaaS fee'; Kind='EarlyRow'; Key='Tr'; Low=@(1.65,1.60,1.60); High=@(2.10,2.05,2.05); Basis='Company $2 including surcharge and early contracted or pilot yield variability' }
    @{ Name='P1 direct DaaS cost'; Kind='EarlyRow'; Key='Dcost'; Low=@(.55,.57,.68); High=@(1.25,1.30,1.35); Basis='First industrial direct costs in P2 versus pilot support at low usage' }
    @{ Name='P1 direct TaaS cost'; Kind='EarlyRow'; Key='Tcost'; Low=@(1.55,1.60,1.60); High=@(2.18,2.24,2.20); Basis='Below conventional direct costs after staffing removal through near-conventional cost in supported rollout' }
    @{ Name='P1 R&D'; Kind='EarlyRow'; Key='Rd'; Low=@(600,590,440); High=@(920,890,720); Basis='Nine-month $609m and latest $203m quarter, paired with differentiated program scope' }
    @{ Name='P1 SG&A'; Kind='EarlyRow'; Key='Sga'; Low=@(135,130,100); High=@(245,230,190); Basis='Nine-month $143m and latest $49m quarter, paired with differentiated field scope' }
    @{ Name='P1 capex'; Kind='EarlyRow'; Key='Capex'; Low=@(95,85,55); High=@(235,200,145); Basis='Q3 $36m and 2026 nine-month $92m capex, plus higher equipment intake in scaling outcomes' }
    @{ Name='P1 fixed service cost'; Kind='EarlyRow'; Key='Service'; Low=@(17,16,14); High=@(55,50,42); Basis='Q3 $8m gross costs with rapid additions of dedicated site and operator teams' }
    @{ Name='Terminal growth'; Kind='Scenario'; Key='G'; Low=@(.025,.020,.020); High=@(.040,.035,.0325); Basis='Nominal growth from FHWA 1.0-1.5% combination VMT and Fed 2% objective, with adoption mix' }
    @{ Name='Protected return on new capital'; Kind='Scenario'; Key='R'; Low=@(.12,$null,$null); High=@(.2429,$null,$null); Basis='Modest return above 9.55% hurdle through Old Dominion derived 24.29% network ROIC' }
    @{ Name='Working capital'; Kind='Scenario'; Key='Wc'; Low=@(.01,.02,0); High=@(.09,.10,.08); Basis='Near-offset supplier billing through most of measured proxy gross receivables/spares at 12%; ODFL demonstrates both asset and accrual legs' }
    @{ Name='Depreciation on opening PP&E'; Kind='Scalar'; Key='depOnOpeningPpe'; Low=.10; High=.22; Basis='Buildings 20 years and other equipment 3-5 years; mixed net book' }
    @{ Name='Depreciation on new spend'; Kind='Scalar'; Key='depOnNewSpending'; Low=.05; High=.12; Basis='Same mix, half-year placement range' }
    @{ Name='Gross current operating assets'; Kind='Scalar'; Key='assetPct'; Low=.10; High=.16; Basis='ODFL filed receivables with spares/prepaid allowance; offset by modeled payable rate' }
    @{ Name='Legacy current assets runoff'; Kind='Runoff'; Key='prepaidRunoff'; Low=4; High=9; Basis='Four through nine periods for the last opening prepaid-balance proxy to clear' }
    @{ Name='Legacy compensation accrual runoff'; Kind='Runoff'; Key='coreAccruedScale','coreAccruedRegional'; Low=4; High=9; Basis='Four through nine periods to clear the opening accrual proxy, allowing a slower transition for large active programs' }
    @{ Name='Minimum cash'; Kind='Scalar'; Key='minimumCash'; Low=57; High=170; Basis='One month to one quarter of Q3 operating use' }
    @{ Name='Q4 cash use, prevaluation'; Kind='Scalar'; Key='q4OperatingAndInvestingUse'; Low=206; High=300; Basis='Q3 actual $170+36 to above $250 October company guide with additional fleet build' }
    @{ Name='Q4 withholding'; Kind='Scalar'; Key='q4AwardWithholding'; Low=0; High=33; Basis='Zero seasonal settlement through roughly half $67m nine-month actual' }
    @{ Name='Q4 capex'; Kind='Scalar'; Key='q4Capex'; Low=36; High=90; Basis='Q3 actual through accelerated build with spend similar to first nine months' }
    @{ Name='December share of Q4 capex'; Kind='Scalar'; Key='decCapex'; Low=15; High=35; Basis='Roughly one quarter to more than half of Q4 capex depending on upfits' }
    @{ Name='Q4 ordinary depreciation'; Kind='Scalar'; Key='q4PpeDep'; Low=5; High=12; Basis='Q3 quarterly run rate with new equipment entering service' }
    @{ Name='December revenue'; Kind='Scalar'; Key='decRevenue'; Low=.8; High=2; Basis='Q3 monthly actual near $1m and approximately $3m Q4 total outlook weighted to December' }
    @{ Name='December R&D'; Kind='Scalar'; Key='decRd'; Low=53; High=83; Basis='Q3 $160m ex SBC to accelerating investment; quarter run rate $203m including SBC' }
    @{ Name='December SG&A'; Kind='Scalar'; Key='decSga'; Low=13; High=23; Basis='Q3 $38m ex SBC and $49m GAAP with room for ramp' }
    @{ Name='December direct costs'; Kind='Scalar'; Key='decDirectCosts'; Low=2; High=6; Basis='Q3 cost of revenue $8m, then planned late-quarter fleet ramp' }
    @{ Name='Diluted shares'; Kind='Scalar'; Key='shares'; Low=2124.447857; High=2201.447857; Basis='Legal equivalent shares minus contingent shares plus 109m RSUs, then zero to all 77m option shares without consulting any share price' }
    @{ Name='Net state tax'; Kind='Scalar'; Key='netStateRate'; Low=.01; High=.05; Basis='Limited footprint and federal deductibility versus higher-tax apportioned state mix' }
    @{ Name='Usable opening federal NOL'; Kind='Scalar'; Key='openingNolUsable'; Low=.50; High=1; Basis='Filed pool with unknown ownership and acquired limits' }
    @{ Name='Usable new federal loss'; Kind='Scalar'; Key='newLossUsable'; Low=.60; High=1; Basis='Book/tax gap and timing versus full conversion of ordinary losses' }
    @{ Name='Usable opening federal credits'; Kind='Scalar'; Key='openingCreditUsable'; Low=0; High=1; Basis='None available under limits through filed amount' }
    @{ Name='Available annual credit use'; Kind='Scalar'; Key='creditUseCeiling'; Low=0; High=.75; Basis='Unusable versus ordinary Section 38 capacity above minimum thresholds' }
    @{ Name='Federal minimum tax exposure'; Kind='Scalar'; Key='camtRate'; Low=0; High=.15; Basis='Full financial-statement loss shield through Model statutory proxy' }
    @{ Name='Cash use before distress stop'; Kind='Scalar'; Key='preDistressCashUse'; Low=650; High=852; Basis='Q3 burn extrapolated to an earlier cut through exhausting unrestricted cash' }
    @{ Name='Distress PP&E carrying base'; Kind='Scalar'; Key='distressPpeBook'; Low=189; High=300; Basis='Latest carrying value through incremental fleet build' }
    @{ Name='Distress equipment recovery'; Kind='Scalar'; Key='distressPpeRecovery'; Low=.10; High=.55; Basis='Specialized hardware versus reusable tractors, land and equipment at forced sale' }
    @{ Name='Distress deposits recovery'; Kind='Scalar'; Key='distressRestrictedRecovery'; Low=0; High=1; Basis='Full forfeiture through return of booked restricted deposits' }
    @{ Name='Distress IP recovery'; Kind='Scalar'; Key='distressIpAndContracts'; Low=0; High=100; Basis='No assignable bid to limited package of established strategy/customer assets' }
    @{ Name='Distress lease settlement'; Kind='Scalar'; Key='distressLeaseClaim'; Low=20; High=80; Basis='Partial negotiated exit through carrying liability' }
    @{ Name='Distress purchases settlement'; Kind='Scalar'; Key='distressPurchaseClaim'; Low=0; High=45; Basis='Released commitments through residual portion of FY2025 disclosed future purchase commitments' }
    @{ Name='Distress wind-down costs'; Kind='Scalar'; Key='distressWinddown'; Low=25; High=125; Basis='Embark wind-down estimates at smaller scale through Aurora severance and claims stress' }
    @{ Name='Distress recovery years'; Kind='Scalar'; Key='distressYears'; Low=1; High=4; Basis='Rapid sale through delayed reserve settlement; Embark assessed multiple payout dates' }
)

$selectedChanges = @(
    @{ Kind='Row'; Key='Dmi'; Value=@($null,210,$null) }
    @{ Kind='AddRow'; Key='Rd'; Value=@($null,$null,35) }
)
$trialDailyMiles = [decimal]600
$calendarDays = [decimal]365
$competitiveDispatchDays = [decimal]350

$ErrorActionPreference = 'Stop'
$sourcePath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$originalModel = [scriptblock]::Create([IO.File]::ReadAllText($sourcePath))
$overridePoint = '$r = $treasury + $erp'
$originalText = $originalModel.ToString()
if ($originalText.Split([string[]]@($overridePoint), [StringSplitOptions]::None).Count -ne 2) {
    throw 'The input override point in the stage 03 model must occur exactly once.'
}
$overrideCode = @'
foreach ($change in $reinforceOverrides) {
    if ($change.Kind -eq 'Scalar') {
        Set-Variable -Name $change.Key -Value ([decimal]$change.Value) -Scope Local
        continue
    }
    if ($change.Kind -eq 'Runoff') {
        foreach ($key in $change.Key) {
            $profile = Get-Variable -Name $key -ValueOnly
            $span = [decimal]$change.Value
            $replacement = [decimal[]]@(foreach ($index in 0..9) {
                if ($index -ge $span) { [decimal]0; continue }
                $position = [decimal]$index*6/$span
                $lowerIndex = [math]::Floor($position)
                $profile[$lowerIndex] + ($profile[$lowerIndex+1]-$profile[$lowerIndex])*($position-$lowerIndex)
            })
            if ($key -eq 'prepaidRunoff') { $prepaidRunoff = $replacement }
            else {
                foreach ($scenario in $scenarios) {
                    if (($scenario.Id -eq 'C') -eq ($key -eq 'coreAccruedRegional')) { $scenario.Core = $replacement }
                }
            }
        }
        continue
    }
    for ($caseIndex=0; $caseIndex -lt $scenarios.Count; $caseIndex++) {
        $target = $change.Value[$caseIndex]
        if ($null -eq $target) { continue }
        $scenario = $scenarios[$caseIndex]
        if ($change.Kind -eq 'Scenario') {
            $scenario.($change.Key) = [decimal]$target
            continue
        }
        if ($change.Kind -eq 'EarlyRow') {
            $scenario.Rows[0].($change.Key) = [decimal]$target
            continue
        }
        $baseEndpoint = [decimal]$scenario.Rows[-1].($change.Key)
        for ($periodIndex=0; $periodIndex -lt $scenario.Rows.Count; $periodIndex++) {
            $row = $scenario.Rows[$periodIndex]
            $startingValue = [decimal]$row.($change.Key)
            $progress = $ramp[$periodIndex]
            $endpointChange = ([decimal]$target-$baseEndpoint)*$progress
            $value = if ($change.Kind -eq 'AddRow') { $startingValue + $endpointChange }
                else { $startingValue * (1 + $endpointChange/$baseEndpoint) }
            if ($change.ContainsKey('Cap')) { $value = [math]::Min([decimal]$change.Cap, $value) }
            if ($change.Key -in 'T','D') { $value = [math]::Round($value, 0) }
            $row.($change.Key) = $value
        }
    }
}
'@
$modelWithOverrides = [scriptblock]::Create($originalText.Replace($overridePoint, $overrideCode + "`n" + $overridePoint))

function Get-AuroraModel([object[]]$reinforceOverrides) {
    & $modelWithOverrides | ConvertFrom-Json
}

if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne [decimal]100) { throw 'Known decimal discount check failed.' }
$baseline = & $originalModel | ConvertFrom-Json
$check = Get-AuroraModel @()
if ($baseline.ProbabilityWeightedPerShare -ne $check.ProbabilityWeightedPerShare) { throw 'Empty override changed the baseline.' }
if ($Updated) {
    $updatedResult = Get-AuroraModel $selectedChanges
    $updatedResult | Add-Member -NotePropertyName UtilizationReference -NotePropertyValue ([ordered]@{
        TrialDailyMiles=$trialDailyMiles; CalendarDays=$calendarDays; CompetitiveDispatchDays=$competitiveDispatchDays
        ReplicatedCalendarMiles=$trialDailyMiles*$calendarDays; SelectedAnnualMiles=$trialDailyMiles*$competitiveDispatchDays
    })
    $updatedResult | ConvertTo-Json -Depth 12
    return
}
$results = foreach ($test in $tests) {
    $lowCase = Get-AuroraModel @($test + @{ Value=$test.Low })
    $highCase = Get-AuroraModel @($test + @{ Value=$test.High })
    [pscustomobject][ordered]@{
        Assumption=$test.Name; LowerFigure=($test.Low -join '/'); UpperFigure=($test.High -join '/')
        WeightedAtLower=$lowCase.ProbabilityWeightedPerShare; WeightedAtUpper=$highCase.ProbabilityWeightedPerShare
        Spread=[math]::Abs([decimal]$highCase.ProbabilityWeightedPerShare-[decimal]$lowCase.ProbabilityWeightedPerShare)
        Basis=$test.Basis
    }
}
[pscustomobject]@{ Baseline=$baseline.ProbabilityWeightedPerShare; Screen=@($results | Sort-Object Spread -Descending) } | ConvertTo-Json -Depth 6
