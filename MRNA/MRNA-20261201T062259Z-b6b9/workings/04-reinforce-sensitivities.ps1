param([switch]$Schedules, [switch]$SkipScreen)

$ErrorActionPreference = 'Stop'
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$modelText = Get-Content -LiteralPath $modelPath -Raw
$modelStart = $modelText.IndexOf('$ErrorActionPreference =')
$modelEnd = $modelText.IndexOf('Write-Output "r=$r; L=$L')
if ($modelStart -lt 0 -or $modelEnd -le $modelStart) { throw 'Model entry point could not be identified.' }
$definitions = [scriptblock]::Create($modelText.Substring($modelStart, $modelEnd - $modelStart))

$all = @('A', 'B', 'C', 'D')
$oncology = @('A', 'B')
$refinance = @('A', 'B', 'C')
$matureOncologyStarts = @{ A = [decimal]72; B = [decimal]24 }
$weighMelanomaPatients = [decimal]60
$weighLungPatients = [decimal]140
$modelReceiptShare = [decimal]0.60
$revisedReceiptShare = [decimal]0.50
$modeledNetCourse = @{ A = [decimal]70 / $modelReceiptShare; B = [decimal]69 / $modelReceiptShare }
$englandVaccinated75Plus = 3339434
$englandVaccinatedImmunosuppressed = 360527

# Research tests specified before the new source search.
# Higher oncology starts require more eligible treated patients, category
# adoption or verified production slots. Lower starts follow from smaller
# stage-specific populations, lower uptake or persistent delivery attrition.
# Higher oncology booked price requires higher comparable course receipts
# and evidence Moderna books them. Lower price follows from payer benchmarks,
# incomplete treatment or a narrower share of booked geography and economics.
# Higher R&D follows from non-discretionary trials, recurring platform spend
# or demonstrably sticky costs. Lower R&D requires witnessed cuts, partner
# cost recovery or evidence that required postmarketing work is smaller.
# Higher COVID price follows from durable manufacturer receipts or payment
# protection. Lower price follows from realized tender/wholesale receipts,
# generic price competition or deductions that persist above the modeled mix.
# Higher COVID doses require defensible measured uptake and access, contract
# floors or observed channel share gains. Lower doses follow from declining
# uptake, constrained eligibility or contracts with smaller realized orders.

# Bound values are inputs, ordered by the cases noted. A mature-value change is
# phased in by P6 or P7. Actual or near-term anchors stay at the model inputs.
$ranges = @(
    @{Name='COVID net price'; Cases=$all; Field='CovidPrice'; Shape='Step'; Low=@(35,35,35,24); High=@(58,58,58,38); Anchor='Public vaccine price and net channel deductions'}
    @{Name='COVID dose volume'; Cases=$all; Field='CovidDoses'; Shape='Mature'; Low=@(21,18,25,8); High=@(42,35,45,18); Anchor='Seasonal uptake and the reach of commercial and sovereign channels'}
    @{Name='Other vaccine net price'; Cases=$all; Field='OtherPrice'; Shape='Step'; Low=@(25,25,25,20); High=@(49,49,49,36); Anchor='Published flu price schedule, combo and RSV mix'}
    @{Name='Other vaccine dose volume'; Cases=$all; Field='OtherDoses'; Shape='Mature'; Low=@(16,12,21,6); High=@(35,25,40,15); Anchor='Flu market volume, coverage and rollout in stated channels'}
    @{Name='Government readiness revenue'; Cases=$all; Field='Ready'; Shape='Step'; Low=@(85,50,120,0); High=@(200,155,255,45); Anchor='Existing service revenue, award renewals and volume floors'}
    @{Name='Other revenue'; Cases=$all; Field='OtherRevenue'; Shape='Mature'; Low=@(80,60,40,55); High=@(250,150,110,145); Anchor='Observed grant, collaboration and other receipts; no new franchise'}
    @{Name='Oncology booked revenue per start'; Cases=$oncology; Field='OncologyPrice'; Shape='Shift'; Low=@(44,44); High=@(91,91); Anchor='Treatment-course receipts, Merck economics and accounting uncertainty'}
    @{Name='Oncology paid starts'; Cases=$oncology; Field='OncologyStarts'; Shape='Volume'; Low=@(58,17); High=@(110,39); Anchor='Weigh addressable patients, continued uptake of current treatments and throughput'}
    @{Name='Oncology launch phasing'; Cases=$oncology; Field='OncologyStarts'; Shape='Ramp'; Low=@(1); High=@(-1); Anchor='Filing and review timing, buildout, and reimbursement contracting'}
    @{Name='Vaccine cost ratio'; Cases=$all; Field='VaxCost'; Shape='Step'; Low=@(.31,.32,.30,.33); High=@(.47,.49,.47,.50); Anchor='Normalized LTM and FY2025 product gross margins; continuing capacity costs'}
    @{Name='Oncology cost ratio'; Cases=$oncology; Field='OncCost'; Shape='Mature'; Low=@(.24,.28); High=@(.45,.52); Anchor='Personalized production, partner supply and Iovance at low utilization'}
    @{Name='R&D spending'; Cases=$all; Field='RD'; Shape='Mature'; Low=@(1750,850,450,160); High=@(2800,1600,1000,325); Anchor='Current portfolio expense, retained program scope and postmarketing requirements'}
    @{Name='R&D runoff timing'; Cases=$all; Field='RD'; Shape='Ramp'; Low=@(-1); High=@(1); Anchor='Observed line-item reductions and trial wind-downs'}
    @{Name='SG&A spending'; Cases=$all; Field='SGA'; Shape='Mature'; Low=@(1240,620,575,140); High=@(1940,1050,960,300); Anchor='FY2025, Q3 2026 and expansion or channel exit commitments'}
    @{Name='2027 operating plan'; Cases=$all; Field='RD'; Shape='First'; Low=@(2300,2250,1760,1620); High=@(2850,2800,2500,2350); Anchor='Approximately $4bn management cash-cost framework and early reprioritization'}
    @{Name='Capex'; Cases=$all; Field='Capex'; Shape='Mature'; Low=@(400,180,130,25); High=@(850,410,310,75); Anchor='Recent $185–192m run rate, prior site investment and owned scope'}
    @{Name='D&A'; Cases=$all; Field='DA'; Shape='Mature'; Low=@(300,160,90,15); High=@(495,285,185,45); Anchor='Recurring depreciation history, capital base and useful lives'}
    @{Name='Operating working capital'; Cases=$all; Field='WC'; Shape='Mature'; Low=@(-.02,-.045,-.20,-.02); High=@(.14,.10,-.045,.12); Anchor='Private receivable and inventory days versus government advances'}
    @{Name='Licenses and minor investments'; Cases=$refinance; Field='OtherInvestment'; Shape='Mature'; Low=@(20,5,0); High=@(105,60,35); Anchor='Cash purchased-intangible disclosures and retained development effort'}
    @{Name='Licensed-vaccine sale proceeds'; Cases=@('D'); Field='OtherInvestment'; Shape='Sales'; Low=@(150); High=@(500); Anchor='Installed network asset base and asset-sale comparables'}
    @{Name='Contingent litigation'; Cases=$all; Field='legalCash'; Shape='Scalar'; Low=@(0); High=@(1300); Anchor='Contractual minimum and announced contingent maximum'}
    @{Name='Opening operating cash reserve'; Cases=$all; Field='reserve'; Shape='Scalar'; Low=@(500); High=@(1000); Anchor='Conditional credit covenant and operating liquidity buffer'}
    @{Name='Opening seasonal collection'; Cases=$all; Field='octNovWorkingCapitalRelease'; Shape='Scalar'; Low=@(560); High=@(1000); Anchor='September A/R, seasonal release and year-end liquidity guidance'}
    @{Name='October–November operating cash use'; Cases=$all; Field='octNovOperatingCashUseExRelease'; Shape='Scalar'; Low=@(425); High=@(700); Anchor='Q3–Q4 operating expense run-rate and implied year-end cash guidance'}
    @{Name='December revenue stub'; Cases=$all; Field='December'; Shape='Scalar'; Low=@(96); High=@(166); Anchor='Calendar split of the Q4 sales implied by guidance and shipment seasonality'}
    @{Name='December operating cost stub'; Cases=$all; Field='DecemberCost'; Shape='Scalar'; Low=@(415); High=@(540); Anchor='Q4 residue implied by company cost, R&D and SG&A guidance'}
    @{Name='Opening term interest rate'; Cases=$all; Field='termRate'; Shape='Scalar'; Low=@(.0725); High=@(.105); Anchor='Filed term rate and floating reference exposure'}
    @{Name='Delayed-draw capacity'; Cases=$refinance; Field='drawLimit'; Shape='Scalar'; Low=@(0); High=@(900); Anchor='No qualifying draw versus meeting conditions for both published tranches'}
    @{Name='Refinancing cash rates'; Cases=$all; Field='Refinance'; Shape='Refi'; Low=@(.055,.065,.065,.075,.07,.085,.08,.095); High=@(.085,.105,.095,.115,.105,.135,.125,.095); Anchor='Current secured terms, collateral coverage and weaker unsecured debt capacity'}
    @{Name='Long-run growth'; Cases=$all; Field='Growth'; Shape='Direct'; Low=@(.015,.01,.01,.005); High=@(.035,.03,.03,.025); Anchor='Mature volumes, pricing and growth close to P10'}
    @{Name='Terminal return on new capital'; Cases=@('A','C'); Field='Return'; Shape='Direct'; Low=@(.10,.10); High=@(.1695,.13); Anchor='Required return and January pharma benchmark discounted by moat strength'}
    @{Name='Domestic taxable earnings share'; Cases=$all; Field='domesticMix'; Shape='Scalar'; Low=@(.60); High=@(1.0); Anchor='Geographic sales mix and uncertainty over allocation of taxable profit'}
    @{Name='Opening federal loss pools'; Cases=$all; Field='federalNolStart'; Shape='Scalar'; Low=@(4100); High=@(6000); Anchor='Filed FY2025 stock and likely eligible interim losses'}
    @{Name='Opening state loss pools'; Cases=$all; Field='stateNolStart'; Shape='Scalar'; Low=@(600); High=@(2600); Anchor='Filed state stock, jurisdictional restrictions and expiry'}
    @{Name='Eligible future losses'; Cases=$all; Field='EligibleLoss'; Shape='Scalar'; Low=@(.40,.30); High=@(.85,.70); Anchor='Allowance for limitations and differences between book and tax losses'}
    @{Name='Federal credit realization'; Cases=$all; Field='creditStart'; Shape='Scalar'; Low=@(0); High=@(111); Anchor='Fully reserved versus all disclosed federal credits available initially'}
    @{Name='Restructuring timing'; Cases=@('E'); Field='Period'; Shape='Distress'; Low=@(3); High=@(5); Anchor='2029 draw deadline and 2031–32 maturities'}
    @{Name='Restructuring cash burn'; Cases=@('E'); Field='AnnualCashBurn'; Shape='Distress'; Low=@(900); High=@(1450); Anchor='Severe losses with early cash cost cuts'}
    @{Name='Restructuring proceeds'; Cases=@('E'); Field='AssetSaleProceeds'; Shape='Distress'; Low=@(600); High=@(2100); Anchor='Discounted asset sale to roughly installed net asset book value'}
    @{Name='Restructuring priority costs'; Cases=@('E'); Field='OtherPriorityClaimsAndCosts'; Shape='Distress'; Low=@(350); High=@(850); Anchor='Lease, vendor, administration and wind-down claims'}
    @{Name='Restructuring legal payment'; Cases=@('E'); Field='LegalPayment'; Shape='Distress'; Low=@(0); High=@(1300); Anchor='Contractual minimum and announced contingent maximum'}
)

function Invoke-ReinforceModel {
    param($Range, [decimal[]]$Values, [scriptblock]$Update, [switch]$Details)
    . $definitions

    if ($null -ne $Range) {
        $field = $Range.Field
        if ($Range.Shape -eq 'Scalar') {
            switch ($field) {
                'December' {
                    $decCovid += $Values[0] - ($decCovid + $decOtherVaccines + $decReadiness + $decOther)
                }
                'DecemberCost' { $decRD += $Values[0] - ($decRD + $decSGA + $decCost) }
                'EligibleLoss' { $newFederalLossShare = $Values[0]; $newStateLossShare = $Values[1] }
                'drawLimit' { $drawLimit = $Values[0]; $conditionalDrawLimit = [decimal]900 - $drawLimit }
                default { Set-Variable -Name $field -Value $Values[0] }
            }
            $openingCash = $sepCash + $octNovWorkingCapitalRelease - $octNovOperatingCashUseExRelease - $octNovCapex - $octNovFinanceLeasePay
            $openingWC = $sepWorkingCapital - $octNovWorkingCapitalRelease
            $excess = $openingCash - $reserve
            $sepInvested = $sepBookEquity + $sepDebtCarrying - ($sepCash - $reserve)
            $L = $sepDebtCarrying / $sepInvested
            $normalTax = $domesticMix * ($federalRate + $stateRate) + (1 - $domesticMix) * $foreignRate
        } elseif ($Range.Shape -eq 'Distress') {
            $distress[$field] = $Values[0]
        } else {
            for ($c = 0; $c -lt $Range.Cases.Count; $c++) {
                $case = $cases[$Range.Cases[$c]]
                if ($Range.Shape -eq 'Refi') {
                    $case.TermRefi = $Values[2 * $c]
                    $case.NoteRefi = $Values[2 * $c + 1]
                    continue
                }
                if ($Range.Shape -eq 'Direct') { $case[$field] = $Values[$c]; continue }
                $previous = [decimal[]]$case[$field].Clone()
                switch ($Range.Shape) {
                    'First' { $case[$field][0] = $Values[$c] }
                    'Sales' {
                        for ($i = 1; $i -le 4; $i++) { $case[$field][$i] = $previous[$i] * $Values[0] / [decimal]320 }
                    }
                    'Ramp' {
                        for ($i = 1; $i -lt 9; $i++) { $case[$field][$i] = $previous[$i - [int]$Values[0]] }
                    }
                    'Volume' {
                        for ($i = 1; $i -lt 10; $i++) { $case[$field][$i] = $previous[$i] * $Values[$c] / $previous[-1] }
                    }
                    default {
                        $change = $Values[$c] - $previous[-1]
                        for ($i = 0; $i -lt 10; $i++) {
                            $fraction = switch ($Range.Shape) {
                                'Shift' { [decimal]1 }
                                'Step' { [math]::Min([decimal]1, [decimal]$i / 3) }
                                default { [math]::Min([decimal]1, [decimal]$i / 6) }
                            }
                            $case[$field][$i] = $previous[$i] + $fraction * $change
                        }
                    }
                }
            }
        }
    }
    if ($null -ne $Update) { . $Update }

    $weighted = [decimal]0
    $results = [ordered]@{}
    foreach ($id in $cases.Keys) {
        $case = $cases[$id]
        $result = Get-Forecast $case $r $true $false
        $weighted += $case.Probability * $result.PerShare
        if ($Details) {
            $minus = Get-Forecast $case ($r - [decimal]0.01) $true $false
            $plus = Get-Forecast $case ($r + [decimal]0.01) $true $false
            $noBorrow = Get-Forecast $case $r $false $false
            $noFade = Get-Forecast $case $r $true $true
            $results[$id] = [pscustomobject]@{
                Probability = $case.Probability; Base = $result
                Minus = $minus.PerShare; Plus = $plus.PerShare
                NoBorrow = $noBorrow.PerShare; NoFade = $noFade.PerShare
                MinusRaw = $minus.RawPerShare; PlusRaw = $plus.RawPerShare
                NoBorrowRaw = $noBorrow.RawPerShare; NoFadeRaw = $noFade.RawPerShare
            }
        }
    }
    $cash = $openingCash - $distress.Period * $distress.AnnualCashBurn - $distress.LegalPayment
    $residual = $cash + $distress.AssetSaleProceeds - $secTermOpening - $notesOpening - $distress.OtherPriorityClaimsAndCosts
    $factor = [decimal]1
    for ($i = 0; $i -lt $distress.Period; $i++) { $factor *= 1 + $r }
    $recoverable = [math]::Max([decimal]0, $residual / $factor / $shares)
    $weighted += $distress.Probability * $recoverable
    [pscustomobject]@{ Weighted = $weighted; Cases = $results; E = $recoverable }
}

function Set-OncologyStarts {
    param($Cases)
    foreach ($id in $matureOncologyStarts.Keys) {
        $case = $Cases[$id]
        $scale = $matureOncologyStarts[$id] / $case.OncologyStarts[-1]
        for ($i = 1; $i -lt 10; $i++) { $case.OncologyStarts[$i] *= $scale }
    }
}

function Set-OncologyReceipts {
    param($Cases, [decimal]$MatureReceipt = 0)
    $scale = $revisedReceiptShare / $modelReceiptShare
    foreach ($id in $oncology) {
        $case = $Cases[$id]
        $shift = $MatureReceipt - $case.OncologyPrice[-1]
        for ($i = 0; $i -lt 10; $i++) {
            $unitCost = $case.OncologyPrice[$i] * $case.OncCost[$i]
            if ($MatureReceipt -gt 0) { $case.OncologyPrice[$i] += $shift }
            else { $case.OncologyPrice[$i] *= $scale }
            $case.OncCost[$i] = $unitCost / $case.OncologyPrice[$i]
        }
    }
}

function Set-ReinforcedInputs {
    param($Cases)
    Set-OncologyStarts $Cases
    Set-OncologyReceipts $Cases
}

$base = Invoke-ReinforceModel -Details
if ([math]::Abs($base.Weighted - [decimal]'9.988837217298660481933350400') -gt [decimal]0.000000001) {
    throw "Base value differs from the model: $($base.Weighted)"
}
"Base weighted: $($base.Weighted)"
if (-not $SkipScreen) {
    $ranking = foreach ($range in $ranges) {
        $low = Invoke-ReinforceModel $range $range.Low
        $high = Invoke-ReinforceModel $range $range.High
        [pscustomobject][ordered]@{
            Assumption=$range.Name; Cases=$range.Cases -join ''
            LowInputs=$range.Low -join '/'; HighInputs=$range.High -join '/'
            LowValue=$low.Weighted; HighValue=$high.Weighted
            Span=[math]::Abs($high.Weighted - $low.Weighted); Basis=$range.Anchor
        }
    }
    $ranking | Sort-Object Span -Descending | ConvertTo-Csv -NoTypeInformation
}

$starts = Invoke-ReinforceModel -Details -Update { Set-OncologyStarts $cases }
$receipts = Invoke-ReinforceModel -Details -Update { Set-OncologyReceipts $cases }
$revised = Invoke-ReinforceModel -Details -Update { Set-ReinforcedInputs $cases }
$lowReceipts = Invoke-ReinforceModel -Update { Set-OncologyReceipts $cases 44 }
$highReceipts = Invoke-ReinforceModel -Update { Set-OncologyReceipts $cases 91 }
foreach ($id in @('C','D')) {
    if ($revised.Cases[$id].Base.Value -ne $base.Cases[$id].Base.Value) {
        throw "The oncology change affected scenario $id."
    }
}
if ($revised.E -ne $base.E) { throw 'The oncology change affected restructuring recovery.' }
"N1 weighted: $($starts.Weighted)"
"N2 alone weighted: $($receipts.Weighted)"
"N2 with fixed unit costs at original price bounds: $($lowReceipts.Weighted) / $($highReceipts.Weighted)"
"Reinforced weighted: $($revised.Weighted)"
$melanomaShare = $matureOncologyStarts.B / $weighMelanomaPatients
$lungShare = ($matureOncologyStarts.A - $matureOncologyStarts.B) / $weighLungPatients
"Revised P10 share of Weigh's denominators: melanoma=$melanomaShare; lung=$lungShare"
"Implied P10 end-market net course values in thousands: A=$($modeledNetCourse.A); B=$($modeledNetCourse.B)"
"UKHSA reported autumn 2026 vaccinations in the two studied cohorts: $($englandVaccinated75Plus + $englandVaccinatedImmunosuppressed)"
$change = foreach ($id in $revised.Cases.Keys) {
    $new = $revised.Cases[$id]
    [pscustomobject][ordered]@{
        ID=$id; Probability=$new.Probability
        Base=$base.Cases[$id].Base.PerShare; N1=$starts.Cases[$id].Base.PerShare
        N2Alone=$receipts.Cases[$id].Base.PerShare
        Revised=$new.Base.PerShare; Raw=$new.Base.RawPerShare; Value=$new.Base.Value
        Minus100=$new.Minus; Plus100=$new.Plus; NoBorrow=$new.NoBorrow; NoFade=$new.NoFade
        MinusRaw=$new.MinusRaw; PlusRaw=$new.PlusRaw; NoBorrowRaw=$new.NoBorrowRaw; NoFadeRaw=$new.NoFadeRaw
    }
}
$change | ConvertTo-Csv -NoTypeInformation
"E recovery: $($revised.E)"

if ($Schedules) {
    foreach ($id in $oncology) {
        $result = $revised.Cases[$id].Base
        "Operating and cash-flow schedules for $id"
        $result.Rows | ConvertTo-Csv -NoTypeInformation
        "Valuation bridge for $id"
        $result | Select-Object -Property * -ExcludeProperty Rows | ConvertTo-Csv -NoTypeInformation
        $weighRevenue = if ($id -eq 'A') { 5000, 9000 } else { 3800, 3800 }
        $gap5 = $result.Rows[4].Revenue / $weighRevenue[0] - 1
        $gap10 = $result.Rows[9].Revenue / $weighRevenue[1] - 1
        "Revised Weigh gaps for ${id}: P5=$gap5; P10=$gap10"
        $annualCashTotal = [decimal]0
        foreach ($year in $result.Rows) { $annualCashTotal += $year.OwnerCF }
        $last = $result.Rows[-1]
        $lastInvestment = $last.Capex - $last.DA + $last.WCI + $last.OtherI
        "Revised cash and investment for ${id}: summed owner cash=$annualCashTotal; P10 investment=$lastInvestment"
    }
    "Revised oncology inputs"
    $inputs = & {
        . $definitions
        Set-ReinforcedInputs $cases
        foreach ($id in $oncology) {
            for ($i = 0; $i -lt 10; $i++) {
                $case = $cases[$id]
                [pscustomobject][ordered]@{
                    ID=$id; Period=$i + 1; Starts=$case.OncologyStarts[$i]
                    Receipt=$case.OncologyPrice[$i]; CostPerStart=$case.OncologyPrice[$i] * $case.OncCost[$i]
                    OncologyCost=$case.OncologyStarts[$i] * $case.OncologyPrice[$i] * $case.OncCost[$i]
                }
            }
        }
    }
    $inputs | ConvertTo-Csv -NoTypeInformation
}
