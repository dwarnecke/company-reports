# LPL Financial Holdings (LPLA) weigh-stage outcome economics.
# Dollar inputs are USD thousands. Outcome inputs are percentages of gross
# profit and are judgments sized from the research-stage baseline, not DCFs.
# Sources for the reported baseline: LPLA 2025 Form 10-K (filed 2026-02-23)
# and Q3 2026 Form 10-Q (filed 2026-10-29).

$ErrorActionPreference = 'Stop'

# Known-value decimal arithmetic test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { throw 'Zero denominator.' }
    return [decimal]100 * $numerator / $denominator
}

# TTM reported bridge carried from 01-research-baseline.ps1. SBC remains in
# net income. Advisor-loan amortization is added back only because the related
# cash deployment is deducted separately. Acquisition cash is shown both in
# and out so the model stage can decide whether it is recurring reinvestment.
$ttm = [ordered]@{
    Revenue = [decimal]20401557
    GrossProfit = [decimal]6414500
    NetIncome = [decimal]1392945
    TotalDandA = [decimal]731176
    Capex = [decimal]766578
    OrdinaryWorkingCapitalInvestment = [decimal]262665
    AdvisorLoanCashDeployment = [decimal]947159
    AdvisorLoanAmortization = [decimal]571333
    AcquisitionCash = [decimal]393810
    NetBorrowing = [decimal]272000
    SBCExpenseRetained = [decimal]89076
}

$ttmOwnerCashBeforeAcquisitions =
    $ttm.NetIncome + $ttm.TotalDandA - $ttm.Capex -
    $ttm.OrdinaryWorkingCapitalInvestment - $ttm.AdvisorLoanCashDeployment +
    $ttm.AdvisorLoanAmortization + $ttm.NetBorrowing
$ttmOwnerCashAfterAcquisitions = $ttmOwnerCashBeforeAcquisitions - $ttm.AcquisitionCash

# Year-5 bridge judgments, all as % of gross profit. Net income is attributable
# to common, after interest and SBC, and normalized for ordinary one-offs, but
# before the separately displayed advisor-loan-amortization normalization. A
# negative working-capital investment is a release. "Other reinvestment"
# includes cash acquisitions / Liquidity & Succession investments and
# remediation where applicable. No outcome adds back SBC.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Scaled flywheel'; Probability=[decimal]'0.24'
        NetIncomeBeforeAdvisorLoanNormalization=[decimal]28; DandA=[decimal]8
        AdvisorLoanAmortization=[decimal]7; Capex=[decimal]8
        WorkingCapitalInvestment=[decimal]3; AdvisorLoanCash=[decimal]10
        OtherReinvestment=[decimal]2; NetBorrowing=[decimal]0
        MarginLow=[decimal]18; MarginHigh=[decimal]22
    },
    [pscustomobject]@{
        ID='O2'; Name='Competitive balance'; Probability=[decimal]'0.45'
        NetIncomeBeforeAdvisorLoanNormalization=[decimal]25; DandA=[decimal]9
        AdvisorLoanAmortization=[decimal]8; Capex=[decimal]9
        WorkingCapitalInvestment=[decimal]3; AdvisorLoanCash=[decimal]13
        OtherReinvestment=[decimal]3; NetBorrowing=[decimal]0
        MarginLow=[decimal]12; MarginHigh=[decimal]17
    },
    [pscustomobject]@{
        ID='O3'; Name='Recruiting treadmill'; Probability=[decimal]'0.22'
        NetIncomeBeforeAdvisorLoanNormalization=[decimal]23; DandA=[decimal]10
        AdvisorLoanAmortization=[decimal]9; Capex=[decimal]9
        WorkingCapitalInvestment=[decimal]3; AdvisorLoanCash=[decimal]19
        OtherReinvestment=[decimal]3; NetBorrowing=[decimal]2
        MarginLow=[decimal]6; MarginHigh=[decimal]12
    },
    [pscustomobject]@{
        ID='O4'; Name='Service fracture'; Probability=[decimal]'0.07'
        NetIncomeBeforeAdvisorLoanNormalization=[decimal]8; DandA=[decimal]12
        AdvisorLoanAmortization=[decimal]10; Capex=[decimal]7
        WorkingCapitalInvestment=[decimal]0; AdvisorLoanCash=[decimal]6
        OtherReinvestment=[decimal]14; NetBorrowing=[decimal]0
        MarginLow=[decimal]-2; MarginHigh=[decimal]6
    },
    [pscustomobject]@{
        ID='O5'; Name='Funding break'; Probability=[decimal]'0.02'
        NetIncomeBeforeAdvisorLoanNormalization=[decimal]-18; DandA=[decimal]14
        AdvisorLoanAmortization=[decimal]5; Capex=[decimal]4
        WorkingCapitalInvestment=[decimal]-3; AdvisorLoanCash=[decimal]2
        OtherReinvestment=[decimal]18; NetBorrowing=[decimal]0
        MarginLow=[decimal]-30; MarginHigh=[decimal]-10
    }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $outcome | Add-Member -NotePropertyName OwnerCashMarginMid -NotePropertyValue (
        $outcome.NetIncomeBeforeAdvisorLoanNormalization + $outcome.DandA +
        $outcome.AdvisorLoanAmortization - $outcome.Capex -
        $outcome.WorkingCapitalInvestment - $outcome.AdvisorLoanCash -
        $outcome.OtherReinvestment + $outcome.NetBorrowing
    )
    $probabilitySum += $outcome.Probability
}
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

"Known decimal test: 2 + 3 = $known"
""
"TTM OWNER-CASH ANCHOR (reported, before normalization of other one-offs)"
"Net income + D&A - capex - ordinary WC - advisor-loan cash + advisor-loan amortization + net borrowing"
"$($ttm.NetIncome) + $($ttm.TotalDandA) - $($ttm.Capex) - $($ttm.OrdinaryWorkingCapitalInvestment) - $($ttm.AdvisorLoanCashDeployment) + $($ttm.AdvisorLoanAmortization) + $($ttm.NetBorrowing) = $ttmOwnerCashBeforeAcquisitions"
"Before-acquisition owner cash / gross profit = $([math]::Round([double](Pct $ttmOwnerCashBeforeAcquisitions $ttm.GrossProfit),2))%"
"After acquisition cash of $($ttm.AcquisitionCash): $ttmOwnerCashAfterAcquisitions"
"After-acquisition owner cash / gross profit = $([math]::Round([double](Pct $ttmOwnerCashAfterAcquisitions $ttm.GrossProfit),2))%"
"SBC added back = 0; expense retained = $($ttm.SBCExpenseRetained)"
""
"YEAR-5 OUTCOME BRIDGES (% OF GROSS PROFIT; JUDGMENTS)"
foreach ($outcome in $outcomes) {
    "{0} {1}: NI {2} + D&A {3} + advisor-loan amortization {4} - capex {5} - WC investment {6} - advisor-loan cash {7} - other reinvestment {8} + net borrowing {9} = owner-cash margin {10}% (range {11}% to {12}%); probability {13}" -f `
        $outcome.ID,$outcome.Name,$outcome.NetIncomeBeforeAdvisorLoanNormalization,$outcome.DandA,
        $outcome.AdvisorLoanAmortization,$outcome.Capex,
        $outcome.WorkingCapitalInvestment,$outcome.AdvisorLoanCash,
        $outcome.OtherReinvestment,$outcome.NetBorrowing,
        $outcome.OwnerCashMarginMid,$outcome.MarginLow,$outcome.MarginHigh,
        $outcome.Probability
}
"Probability sum = $probabilitySum"
