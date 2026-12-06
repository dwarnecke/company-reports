# Broadcom (AVGO) weigh-stage probability and owner-cash calculations
# Units: USD billions for revenue; percentages of revenue for bridge margins.
# Outcome inputs are explicit research judgments, not management guidance unless
# stated in the accompanying report. The bridge follows the required policy:
# common net income + D&A - capex - working-capital investment - other
# identified reinvestment + net borrowing.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([object]$Value) { return [decimal]$Value }
function F([decimal]$Value, [int]$Places = 2) {
    return $Value.ToString("F$Places", [Globalization.CultureInfo]::InvariantCulture)
}

# Required decimal-arithmetic check.
$known = (D 3) / (D 2)
if ($known -ne (D 1.5)) { throw "Decimal arithmetic test failed" }

# Unconditional probabilities. Set from evidence before checking the sum; no
# rescaling is performed.
$probabilities = [ordered]@{
    O1_PlatformRenewal   = D 0.30
    O2_ContractHarvest   = D 0.36
    O3_DeploymentDeferral= D 0.21
    O4_ContractImpairment= D 0.10
    O5_CapitalWorkout    = D 0.03
}
[decimal]$probabilitySum = 0
foreach ($p in $probabilities.Values) { $probabilitySum += [decimal]$p }
if ($probabilitySum -ne (D 1)) { throw "Probabilities sum to $probabilitySum, not 1" }

Write-Output "Decimal test: 3 / 2 = $(F $known 1)"
Write-Output "Probabilities"
foreach ($key in $probabilities.Keys) {
    Write-Output "$key = $(F ([decimal]$probabilities[$key]) 2)"
}
Write-Output "Sum = $(F $probabilitySum 2)"
$timelyDelivery = $probabilities.O1_PlatformRenewal + $probabilities.O2_ContractHarvest
$noContractImpairment = $timelyDelivery + $probabilities.O3_DeploymentDeferral
$contractOrCapitalStress = $probabilities.O4_ContractImpairment + $probabilities.O5_CapitalWorkout
Write-Output "Timely delivery branch (O1 + O2) = $(F $timelyDelivery 2)"
Write-Output "No contract impairment branch (O1 + O2 + O3) = $(F $noContractImpairment 2)"
Write-Output "Contract impairment or workout branch (O4 + O5) = $(F $contractOrCapitalStress 2)"

# Revenue ranges derived by adding AI, software, and non-AI semiconductor
# components. FY2028 is used because management supplied an observable FY2028
# AI-revenue target; these are scenario-sizing judgments, not DCF schedules.
$revenueRanges = @(
    [ordered]@{ ID='O1'; AI_Low=D 215; AI_High=D 250; Software_Low=D 34; Software_High=D 38; NonAI_Low=D 17; NonAI_High=D 19 },
    [ordered]@{ ID='O2'; AI_Low=D 180; AI_High=D 230; Software_Low=D 32; Software_High=D 36; NonAI_Low=D 16; NonAI_High=D 19 },
    [ordered]@{ ID='O3'; AI_Low=D 105; AI_High=D 170; Software_Low=D 31; Software_High=D 35; NonAI_Low=D 16; NonAI_High=D 18 },
    [ordered]@{ ID='O4'; AI_Low=D 45;  AI_High=D 100; Software_Low=D 26; Software_High=D 32; NonAI_Low=D 15; NonAI_High=D 18 }
)

Write-Output ""
Write-Output "FY2028 revenue sizing (USD billions)"
Write-Output "ID | AI low-high | Software low-high | Non-AI semiconductor low-high | Total low-high"
foreach ($r in $revenueRanges) {
    $low = $r.AI_Low + $r.Software_Low + $r.NonAI_Low
    $high = $r.AI_High + $r.Software_High + $r.NonAI_High
    Write-Output "$($r.ID) | $(F $r.AI_Low 0)-$(F $r.AI_High 0) | $(F $r.Software_Low 0)-$(F $r.Software_High 0) | $(F $r.NonAI_Low 0)-$(F $r.NonAI_High 0) | $(F $low 0)-$(F $high 0)"
}

function OwnerCashMargin([Collections.IDictionary]$Inputs) {
    return [decimal]$Inputs.NetIncome + [decimal]$Inputs.DandA -
        [decimal]$Inputs.Capex - [decimal]$Inputs.WorkingCapital -
        [decimal]$Inputs.OtherReinvestment + [decimal]$Inputs.NetBorrowing
}

# Explicit bridge endpoints for the principal stress or delivery phase.
$bridgeRanges = @(
    [ordered]@{
        ID='O1-ramp-low'; NetIncome=D 30; DandA=D 6; Capex=D 4; WorkingCapital=D 8; OtherReinvestment=D 2; NetBorrowing=D 0
    },
    [ordered]@{
        ID='O1-ramp-high'; NetIncome=D 36; DandA=D 6; Capex=D 3; WorkingCapital=D 7; OtherReinvestment=D 1; NetBorrowing=D 0
    },
    [ordered]@{
        ID='O1-post-low'; NetIncome=D 35; DandA=D 4; Capex=D 3; WorkingCapital=D 2; OtherReinvestment=D 1; NetBorrowing=D 0
    },
    [ordered]@{
        ID='O1-post-high'; NetIncome=D 40; DandA=D 4; Capex=D 2; WorkingCapital=D 1; OtherReinvestment=D 0.5; NetBorrowing=D 0
    },
    [ordered]@{
        ID='O2-ramp-low'; NetIncome=D 31; DandA=D 6; Capex=D 3; WorkingCapital=D 7; OtherReinvestment=D 1; NetBorrowing=D 0
    },
    [ordered]@{
        ID='O2-ramp-high'; NetIncome=D 37; DandA=D 6; Capex=D 2.5; WorkingCapital=D 5; OtherReinvestment=D 0.5; NetBorrowing=D 0
    },
    [ordered]@{
        ID='O2-post-low'; NetIncome=D 34; DandA=D 4; Capex=D 2; WorkingCapital=D 2; OtherReinvestment=D 1; NetBorrowing=D 0
    },
    [ordered]@{
        ID='O2-post-high'; NetIncome=D 39; DandA=D 4; Capex=D 1.5; WorkingCapital=D 1; OtherReinvestment=D 0.5; NetBorrowing=D 0
    },
    [ordered]@{
        ID='O3-delay-low'; NetIncome=D 24; DandA=D 7; Capex=D 4; WorkingCapital=D 14; OtherReinvestment=D 3; NetBorrowing=D 2
    },
    [ordered]@{
        ID='O3-delay-high'; NetIncome=D 30; DandA=D 7; Capex=D 3; WorkingCapital=D 10; OtherReinvestment=D 2; NetBorrowing=D 2
    },
    [ordered]@{
        ID='O3-recovery-low'; NetIncome=D 30; DandA=D 5; Capex=D 3; WorkingCapital=D 2; OtherReinvestment=D 1; NetBorrowing=D -1
    },
    [ordered]@{
        ID='O3-recovery-high'; NetIncome=D 36; DandA=D 5; Capex=D 2; WorkingCapital=D 1; OtherReinvestment=D 1; NetBorrowing=D -2
    },
    [ordered]@{
        ID='O4-stress-low'; NetIncome=D -5; DandA=D 7; Capex=D 2; WorkingCapital=D 5; OtherReinvestment=D 20; NetBorrowing=D 5
    },
    [ordered]@{
        ID='O4-stress-high'; NetIncome=D 10; DandA=D 7; Capex=D 2; WorkingCapital=D 0; OtherReinvestment=D 15; NetBorrowing=D 5
    },
    [ordered]@{
        ID='O4-recovery-low'; NetIncome=D 20; DandA=D 6; Capex=D 2; WorkingCapital=D 0; OtherReinvestment=D 1; NetBorrowing=D -5
    },
    [ordered]@{
        ID='O4-recovery-high'; NetIncome=D 27; DandA=D 6; Capex=D 2; WorkingCapital=D 0; OtherReinvestment=D 1; NetBorrowing=D -5
    },
    [ordered]@{
        ID='O5-workout-low'; NetIncome=D -30; DandA=D 8; Capex=D 1; WorkingCapital=D 5; OtherReinvestment=D 50; NetBorrowing=D 0
    },
    [ordered]@{
        ID='O5-workout-high'; NetIncome=D -10; DandA=D 8; Capex=D 1; WorkingCapital=D 5; OtherReinvestment=D 30; NetBorrowing=D 0
    }
)

Write-Output ""
Write-Output "Owner-cash margin endpoints (% of revenue)"
Write-Output "ID | NI | D&A | Capex | WC invest | Other reinvest | Net borrowing | Owner cash"
foreach ($b in $bridgeRanges) {
    $ownerCash = OwnerCashMargin $b
    Write-Output "$($b.ID) | $(F $b.NetIncome 1) | $(F $b.DandA 1) | $(F $b.Capex 1) | $(F $b.WorkingCapital 1) | $(F $b.OtherReinvestment 1) | $(F $b.NetBorrowing 1) | $(F $ownerCash 1)"
}

# Research-stage TTM check for comparison.
$ttmOwnerCash = (D 38265) + (D 8764) - (D 1250) - (D 11018) - (D 287) + (D -4721)
$ttmRevenue = D 89104
$ttmMargin = (D 100) * $ttmOwnerCash / $ttmRevenue
Write-Output ""
Write-Output "Research-stage TTM owner cash = $(F $ttmOwnerCash 0); margin = $(F $ttmMargin 2)%"
