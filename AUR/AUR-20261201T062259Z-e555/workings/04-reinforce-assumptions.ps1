param(
    [ValidateSet('Screen', 'Prior', 'Updated', 'Sequence', 'Evidence', 'Drivers')][string]$Mode = 'Screen',
    [switch]$Markdown
)
$ErrorActionPreference = 'Stop'
$dcf = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$invariant = [Globalization.CultureInfo]::InvariantCulture

# Each row changes one economic input, with simultaneous case-specific endpoints
# when an assumption is common. Series endpoints fade from the original P1 input
# to the tested level by P7 and preserve the original late-year slope or increment.
# Case order in a range is A / B / C. Dollars and shares are in millions unless
# the label identifies per-mile data or trucks. These bounds were set with only
# the evidence previously available in the Research, Weigh and Model stages.
$screenDefinitions = @'
DaaS price per paid mile|AddSeries|5|.68,.48,.60|1.10,.86,.95|Old $0.85+ launch illustration, $1.03 direct customer driver cost, competing systems and contract structure
DaaS direct cost per paid mile|AddSeries|7|.28,.29,.37|.51,.51,.63|Hardware plus ongoing support and insurance, vendor economics undisclosed, modeled delivery overhead separate
DaaS installed truck path|ScaleSeries|1|34000,16000,850|76000,46000,2350|Slow qualification and customer dual sourcing versus factory production capacity and repeated awards
DaaS paid miles per truck (000)|ScaleSeries|3|165,145,130|240,225,198|Annualized selected operations versus unpaid miles, weather and downtime
R&D annual budget|ScaleSeries|9|850,650,105|1800,1150,300|$803m trailing development, larger multigeneration program or bounded regional scope
TaaS active fleet|ScaleSeries|0|250,80,2000|500,420,4000|A and B transition to customer ownership while C retains dedicated routes
TaaS paid miles per truck (000)|ScaleSeries|2|145,135,130|215,205,194|Lane density, depot transfers and uptime versus existing high-utilization corridors
TaaS price per paid mile|AddSeries|4|1.76,1.76,1.80|2.50,2.50,2.65|Fuel-inclusive commercial rate, conventional per-mile economics and carrier competition
TaaS direct cost per paid mile|AddSeries|6|1.34,1.42,1.27|1.88,1.98,1.72|Conventional fuel and equipment cost plus route-specific field support and no in-cab driver in steady state
Fixed delivery overhead|ScaleSeries|8|55,43,18|160,130,55|Operating support sites, remote assistance, and density of the fleet
Fixed SG&A budget|ScaleSeries|10|120,80,38|300,190,100|Existing corporate overhead versus scaled support and a smaller regional administration
Variable SG&A share|Case|SgaRate|.035,.045,.03|.078,.095,.075|Management cost architecture, with more integration and selling costs in competitive outcomes
SBC share of fixed budgets|ScaleSeries|13|.11,.11,.09|.25,.25,.22|Existing award mix versus mature workplace mix, total expense already held in budgets
Cash capex schedule|ScaleSeries|11|75,60,65|230,160,170|HaaS and fleet ownership transfer versus retained equipment, support and replacement
Trade capital before accruals (share of sales)|AddSeries|12|.045,.05,.06|.12,.14,.16|Thirty-to-sixty-day parts peer receivables and variable inventory or supplier terms
Overhead accrued (share of expense)|Scalar|operatingAccrualShare|.03|.10|Payroll timing, launch accruals and prior cash-flow swings
Plant depreciation opening rate|Scalar|ppeDepreciation|.18|.30|Filed useful lives of several years, faster fleet wear or longer-lived buildings
Plant depreciation current purchases rate|Scalar|newCapexDepreciation|.06|.14|Asset commissioning months vary within each year
Plant depreciation allocated to delivery|Scalar|grossDaShare|.40|.78|Vehicle and deployment depreciation versus development-use equipment
Acquired IP final-period weighting|Scalar|legacyFinalWeight|.25|.75|Ten-year estimated life started spring 2025, uncertain monthly revenue mix in final year
Opening unrestricted operating minimum|Scalar|minimumCash|75|155|Recent $170m quarterly CFO use and irregular inventory and payroll timing
Mature operating cash (share of sales)|Scalar|cashRatio|.01|.04|Several weeks of operating disbursements and supplier payment cycles
Q4 elapsed share of spend Oct-Nov|Scalar|beforeDate|.52|.82|Launch timing can concentrate fourth-quarter cash payments in either part of the quarter
December 2026 freight sales|Q4|DecemberRevenue|.65|2.25|Q4 sales implied at $3m with uneven fleet commissioning
Q4 revenue|Q4|Revenue|2|4|Recent $3m quarter with meaningful volume and rounding uncertainty
Q4 direct costs|Q4|Cogs|8|19|Filed $8m Q3 before incremental production support
Q4 R&D|Q4|Rnd|185|235|Filed $203m Q3 and possible development timing
Q4 SG&A|Q4|Sga|43|63|Filed $49m Q3 and variable commercial expansion effort
Q4 SBC|Q4|Sbc|44|68|Filed $54m Q3 and award-vesting pattern
Q4 D&A|Q4|Da|6|14|Filed 9M $18m with growing vehicle pool
Q4 portfolio income in cash bridge|Q4|PortfolioIncome|5|14|Q3 other income $10m includes investment returns
Q4 cash capex|Q4|Capex|45|105|Q3 $36m before deliveries accelerate and no detailed Q4 split
Q4 WC cash movement (investment)|Q4|ChangeWc|-25|16|Historical cash effects swing with bonus payment and accrual settlement
Q4 award tax remittances|Q4|AwardTaxCash|12|35|Q3 $23m and $67m 9M for equity-award tax settlement
Unreported October-November ATM proceeds|Q4|AtmNetOctNov|0|85|Authorized availability and $41m actual Q3 proceeds, no later confirmation
Gross diluted share estimate (millions)|Scalar|shares|2158|2248|Near-term equity award and common share movement around issuer disclosures, no share-price input
Mature growth rate|Case|G|.0285,.023,.016|.04,.036,.032|FHWA underlying freight growth, nominal mix and period-10 fade
Incremental return with platform moat|Case|MoatReturn|.105,-,-|.18,-,-|Above the prescribed cost of equity with protected renewals, bracket wide around PACCAR benchmark
Incremental state tax rate|Tax|StateRate|.02|.06|Texas-centered operations versus broader state apportionment
Legacy federal NOL usable fraction|Tax|UseFedNol|.40|1|Reported assets subject to acquired and ownership limitations
Legacy state NOL usable fraction|Tax|UseStateNol|.10|.70|Earlier state expiry dates and uncertain geographic use
Legacy federal credit usable fraction|Tax|UseFedCredit|.15|.85|Reported federal R&D credit with no disclosure of a usable schedule
Legacy state credit usable fraction|Tax|UseStateCredit|0|.60|State expiry and jurisdiction mix
Usable FY2026 pre-date loss fraction|Tax|Recognize2026LossPct|.40|.95|Reported book loss is an imperfect proxy for current tax deductions
Future state loss eligibility|Tax|StateNewLossPct|.20|.85|Taxes apportioned across locations of future deployment
Decline in remaining state attributes|Tax|AnnualStateExpiryFraction|.05|.35|Reported initial expiry with no vintage schedule
Opening financial-statement loss for CAMT|Tax|CamtInitialFsNol|1500|3300|Past consolidated book losses and unknown AFSI adjustments
Workout remaining unrestricted cash|Distress|Cash|45|220|Cash can be mostly spent or conserved before a transaction
Workout PP&E recovery fraction|Distress|PpeRecoveryRate|.12|.45|Specialized systems versus resale of reusable base fleet assets
Workout IP and business proceeds|Distress|IpProceeds|15|170|Cash-paying precedent, transfer and liquidation values highly uncertain
Workout supplier and employee payables|Distress|Payables|80|125|September other current liabilities of $100m
Workout lease settlements|Distress|LeaseClaims|35|80|Latest $80m lease carrying balance and negotiating uncertainty
Workout unaccrued purchase claims|Distress|PurchaseClaims|10|55|Annual commitment disclosures and prior burn of working balances
Workout wind-down expenses|Distress|WindDown|35|125|Scale of employee and technical programs and uncertain transaction costs
Workout year|Distress|Period|1|3|Current liquid capital plus potentially extended financing
'@

# Reinforced decisions are recorded here in finding order. Screen mode never
# consumes these settings, so it reproduces selection using the original evidence.
$decisions = @(
    [pscustomobject]@{ Finding = 'N4'; Assumption = 'DaaS paid miles per truck (000)'; Value = '210,190,-' }
)

function Read-RangeValue([string]$value) {
    foreach ($part in $value.Split(',')) {
        if ($part -eq '-') { $null }
        else { [decimal]::Parse($part, $invariant) }
    }
}

$definitions = @{}
foreach ($line in $screenDefinitions.Trim() -split '\r?\n') {
    $p = $line.Split('|')
    $definitions[$p[0]] = [pscustomobject]@{
        Label = $p[0]; Kind = $p[1]; Key = $p[2]; Low = $p[3]; High = $p[4]; Evidence = $p[5]
    }
}

function New-Change($definition, [string]$values) {
    [pscustomobject]@{ Kind = $definition.Kind; Key = $definition.Key; Values = @(Read-RangeValue $values) }
}

function Invoke-Model($changes, [switch]$Full, [switch]$PrintChanges) {
    $adjust = {
        foreach ($change in $changes) {
            switch ($change.Kind) {
                'Scalar' { Set-Variable -Scope 0 -Name $change.Key -Value $change.Values[0] }
                'Q4' { $q4[$change.Key] = $change.Values[0] }
                'Tax' { $tax[$change.Key] = $change.Values[0] }
                'Distress' { $distress[$change.Key] = $change.Values[0] }
                'Case' {
                    for ($caseIndex = 0; $caseIndex -lt $cases.Count; $caseIndex++) {
                        if ($null -ne $change.Values[$caseIndex]) {
                            $cases[$caseIndex][$change.Key] = $change.Values[$caseIndex]
                        }
                    }
                }
                default {
                    $column = [int]$change.Key
                    for ($caseIndex = 0; $caseIndex -lt $cases.Count; $caseIndex++) {
                        $endpoint = $change.Values[$caseIndex]
                        if ($null -eq $endpoint) { continue }
                        $case = $cases[$caseIndex]
                        $series = @($case.Data.Trim() -split '\r?\n')
                        $lastRow = [decimal[]]($series[-1].Trim() -split '\s+')
                        $initialEndpoint = $lastRow[$column]
                        for ($periodIndex = 1; $periodIndex -lt $series.Count; $periodIndex++) {
                            $cells = [decimal[]]($series[$periodIndex].Trim() -split '\s+')
                            $weight = [math]::Min([decimal]1, [decimal]$periodIndex / 6)
                            if ($change.Kind -eq 'ScaleSeries') {
                                $cells[$column] *= 1 + ($endpoint / $initialEndpoint - 1) * $weight
                            }
                            elseif ($change.Kind -eq 'AddSeries') {
                                $cells[$column] += ($endpoint - $initialEndpoint) * $weight
                            }
                            else { throw "Unknown override $($change.Kind)." }
                            if ($column -le 1) { $cells[$column] = [decimal]::Round($cells[$column], 0) }
                            $series[$periodIndex] = ($cells | ForEach-Object { $_.ToString($invariant) }) -join ' '
                        }
                        $case.Data = $series -join "`n"
                    }
                }
            }
        }
    }
    if ($PrintChanges) { & $dcf -AdjustInputs $adjust -Markdown; return }
    & $dcf -AdjustInputs $adjust -AsResult -IncludeSensitivities:$Full
}

if ($Mode -eq 'Evidence') {
    $selectedAnnualizedMiles = [decimal]225000
    $paidMilesPrior = [decimal[]]@(220000, 200000, 175000)
    $paidMilesUpdated = [decimal[]]@(210000, 190000, 175000)
    $covenantExpeditedMiles = [decimal]177114
    $kodiakQuarterlySales = [decimal]2.969
    $kodiakDaasShare = [decimal]0.70
    $atlasOpeningFleet = [decimal]35
    $atlasClosingFleet = [decimal]37
    $mobileyeReported = [decimal]814
    $mobileyeIncentive = [decimal]162
    $mobileyeCustomerReimbursement = [decimal]76
    $mobileyePriorReported = [decimal]861
    $mobileyePriorReimbursement = [decimal]61
    for ($i = 0; $i -lt $paidMilesPrior.Count; $i++) {
        [pscustomobject]@{
            Case = ('A', 'B', 'C')[$i]
            PriorPaidMiles = $paidMilesPrior[$i]
            UpdatedPaidMiles = $paidMilesUpdated[$i]
            PriorAsShareOfSelectedRunRate = $paidMilesPrior[$i] / $selectedAnnualizedMiles
            UpdatedAsShareOfSelectedRunRate = $paidMilesUpdated[$i] / $selectedAnnualizedMiles
        }
    }
    [pscustomobject]@{
        Covenant2025ExpeditedMiles = $covenantExpeditedMiles
        AtlasAnnualizedSalesPerTruck = 1000000 * 4 * $kodiakQuarterlySales * $kodiakDaasShare / (($atlasOpeningFleet + $atlasClosingFleet) / 2)
        MobileyeNineMonthBeforeOffsets = $mobileyeReported + $mobileyeIncentive + $mobileyeCustomerReimbursement
        MobileyePriorNineMonthBeforeOffsets = $mobileyePriorReported + $mobileyePriorReimbursement
    }
    return
}

$baseline = Invoke-Model @()
if ([math]::Abs($baseline.Weighted - [decimal]1.314668657888) -gt [decimal]0.00000001) {
    throw 'Unmodified model did not reproduce stage 03.'
}

if ($Mode -eq 'Screen') {
    $rows = foreach ($definition in $definitions.Values) {
        $low = Invoke-Model @((New-Change $definition $definition.Low))
        $high = Invoke-Model @((New-Change $definition $definition.High))
        [pscustomobject]@{
            Assumption = $definition.Label; Low = $definition.Low; High = $definition.High
            AtLow = [decimal]::Round($low.Weighted, 4); AtHigh = [decimal]::Round($high.Weighted, 4)
            Spread = [decimal]::Round([math]::Abs($high.Weighted - $low.Weighted), 4)
            EarlierEvidence = $definition.Evidence
        }
    }
    $rows | Sort-Object Spread -Descending | Format-Table Assumption, Low, High, AtLow, AtHigh, Spread -AutoSize
    return
}

$activeChanges = @()
if ($Mode -ne 'Prior') {
    foreach ($decision in $decisions) {
        $activeChanges += New-Change $definitions[$decision.Assumption] $decision.Value
        if ($Mode -eq 'Sequence') {
            $step = Invoke-Model $activeChanges
            [pscustomobject]@{
                Finding = $decision.Finding; A = $step.Cases.A.Value.PerShare; B = $step.Cases.B.Value.PerShare
                C = $step.Cases.C.Value.PerShare; D = $step.Cases.D.Value.PerShare; Weighted = $step.Weighted
            }
        }
    }
}
if ($Mode -eq 'Sequence') { return }
if ($Markdown) { Invoke-Model $activeChanges -PrintChanges; return }
if ($Mode -eq 'Drivers') {
    $updated = Invoke-Model $activeChanges
    foreach ($id in 'A', 'B', 'C') {
        $before = $baseline.Cases[$id].Rows
        $after = $updated.Cases[$id].Rows
        for ($i = 0; $i -lt $after.Count; $i++) {
            [pscustomobject]@{
                ID = $id; P = $after[$i].P
                PriorMilesPerActiveTruck = [decimal]::Round(1000000 * $before[$i].DaasPaid / $before[$i].DaasTrucks)
                RevisedMilesPerActiveTruck = [decimal]::Round(1000000 * $after[$i].DaasPaid / $after[$i].DaasTrucks)
                PaidMillionMiles = [decimal]::Round($after[$i].DaasPaid, 1)
            }
        }
    }
    return
}

$updated = Invoke-Model $activeChanges -Full
foreach ($id in 'A', 'B', 'C', 'D') {
    $outcome = $updated.Cases[$id]
    [pscustomobject]@{
        ID = $id; Probability = $outcome.Probability; PerShare = $outcome.Value.PerShare
        Unfloored = $outcome.Value.UnflooredPerShare; LowRate = $outcome.Low.PerShare
        HighRate = $outcome.High.PerShare; NoBorrowing = $outcome.NoDebt.PerShare
        PreFade = $outcome.Frozen.PerShare
    }
}
[pscustomobject]@{ Weighted = $updated.Weighted; Baseline = $baseline.Weighted; Excess = $updated.Excess }
