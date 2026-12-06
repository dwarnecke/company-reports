param(
    [switch]$Schedules,
    [scriptblock]$Revision
)

$ErrorActionPreference = 'Stop'
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$model = Get-Content -LiteralPath $modelPath -Raw

# The selected drivers and their evidence tests were recorded before the new
# search. Bounds use earlier evidence. Periods 5 and 10 anchor multi-year paths.
$tests = [ordered]@{
    'Respiratory net pricing' = @{ Lo = @(45, 42); Hi = @(73, 71); Base = '56/55 early/mature'; Why = 'Higher with premium COVID or combo realization and stronger tender pricing; lower with standard flu share, international mix or discounts. Prior CDC lists span $14.707 standard flu to $121.32 premium COVID before channel and mix.' }
    'Respiratory volume A-C' = @{ Lo = @(40, 34); Hi = @(60, 58); Base = '51/45m P5/P10'; Why = 'Higher with wider flu access, durable booster demand and retained awards; lower with fewer annual boosters, limited combo capture or substitution. Prior WHO/CDC demand and weigh case terminal share support 3.6%–6.1% of 945m.' }
    'Respiratory volume D' = @{ Lo = @(27, 16); Hi = @(38, 29); Base = '33/23m'; Why = 'Higher with replacement commercial orders; lower with weaker tenders and limited flu uptake. Retains roughly 1.7%–3.1% of weigh global volume after contract loss.' }
    'Respiratory gross cost' = @{ Lo = @(-0.08, -0.08); Hi = @(0.06, 0.07); Base = '60.5% A-C/52% D P10 GM'; Why = 'Higher margin with utilization and low write-offs; lower with fixed plant, waste, royalties or contract manufacturing. Historical 54.3% FY25 and 62.2% normalized TTM span the common base, and footprint cuts allow some additional recovery.' }
    'Intismeran net price' = @{ Lo = 110000; Hi = 230000; Base = '$170k worldwide per course'; Why = 'Higher with payer recognition of incremental recurrence benefit plus higher US mix; lower with add-on budget constraints, usual-care substitutes and negotiated market discounts. Prior $373k CAR-T WAC is an upper contextual marker; prior immunotherapy cost and price evidence brackets a materially lower net after commercial discounts.' }
    'Melanoma delivered courses' = @{ Lo = @(9, 13); Hi = @(23, 33); Base = '17.5/24k P5/P10'; Why = 'Higher with broad label, network capacity and high tissue-to-paid conversion; lower with payer, tissue or timing exclusions and neoadjuvant alternatives. Endpoints imply 14%–35% of previously estimated 95k serviceable patients.' }
    'Lung delivered courses' = @{ Lo = @(3, 23); Hi = @(14, 65); Base = '8.5/44k'; Why = 'Higher with multiple successful indications and good path uptake; lower with single initial label, narrower biomarker eligibility, or workflow constrained scale. Range is 8%–24% of 272k estimated addressable pool conditional on success.' }
    'Intismeran manufacturing cost' = @{ Lo = @(-0.20, -0.14); Hi = @(0.11, 0.10); Base = '31% launch; 60%/62.5% P10 GM'; Why = 'Higher margin with automated reliable released courses and low repeat processing; lower with validation, failed or unshipped work and fixed cost. Iovance launch accounting and prior site-capacity evidence anchor the asymmetric cost band.' }
    'R&D in oncology outcomes' = @{ Lo = @(2150, 1650, 1140, 800); Hi = @(3200, 2800, 1960, 1700); Base = 'A 2640/2200; B 1530/1190'; Why = 'Higher with long parallel pivotal programs, postmarketing and net share of partner spend; lower with earlier stops, staged expansions or lower co-funded lifecycle costs. Nov company cost framework and FY25 $3132m total R&D bracket continued programs and the narrow B path.' }
    'R&D in respiratory outcomes' = @{ Lo = @(530, 460, 320, 230); Hi = @(1100, 930, 780, 620); Base = 'C 750/650; D 520/370'; Why = 'Higher with confirmatory-trial, mRNA update and public readiness commitments; lower with program exits and partner-funded trials. Prior Novavax post-partner cash costs bound a smaller operation; Moderna retained activities set higher floor.' }
    'SG&A in oncology outcomes' = @{ Lo = @(970, 1180, 820, 720); Hi = @(1480, 1930, 1280, 1270); Base = 'A 1210/1500; B 1000/945'; Why = 'Higher with center onboarding, reimbursement and broader field work; lower with shared Merck channel and central services. FY25 about $1bn SG&A plus public comparator launch expense and conditional scale difference.' }
    'SG&A in respiratory outcomes' = @{ Lo = @(500, 425, 310, 190); Hi = @(785, 715, 620, 440); Base = 'C 625/555; D 460/270'; Why = 'Higher with maintaining independent field and contracting infrastructure; lower with distribution partners and headcount cuts. Prior Moderna SG&A around $1bn pre-pivot and Novavax partner examples provide bounds.' }
    'Readiness and other revenue' = @{ Lo = @(90, 75, 55, 35); Hi = @(275, 285, 205, 160); Base = 'A-C 190/175; D 150/100'; Why = 'Higher with contracted fees, earned royalties or license revenue; lower with expired public commitments and lumpy milestones. TTM other revenue 160 and FY25 126, with disclosed $50m individual licensing upfront.' }
    'Period-1 R&D' = @{ Lo = 2290; Hi = 2760; Base = 'Jan-Nov 2525'; Why = 'Higher with delayed savings or trial expansion; lower with early cuts. Links FY27 ~$4bn cash-cost framework and FY26 R&D guide.' }
    'Period-1 SG&A' = @{ Lo = 835; Hi = 1080; Base = 'Jan-Nov 950'; Why = 'Higher with oncology launch preparation and multinational vaccine contracting; lower with marketing efficiencies. Bracket FY26 $1bn SG&A guide.' }
    'Period-1 respiratory volume' = @{ Lo = 35; Hi = 49; Base = 'Jan-Nov 42.5m'; Why = 'Higher with first full season of flu access and international orders; lower with seasonal booster loss or delayed uptake. Bounds imply $1.96–2.74bn sales at $56 before December and other revenue, spanning recent total product sales and planned growth.' }
    'Period-1 respiratory cost' = @{ Lo = 795; Hi = 1040; Base = 'Jan-Nov 885'; Why = 'Higher with underused capacity and seasonal provisions; lower with utilization, and repeats no settlement charge. Brackets FY26 normalized cost of sales (~$0.8bn) and execution costs for new products.' }
    'Oct-Nov cash costs and collections' = @{ Lo = -100; Hi = 330; Base = 'Oct-Nov cash change +184'; Why = 'Higher with calendar collections and holiday deliveries; lower with older receivables, late shipments or more accrual settlement. September AR 1367 and Dec cash guide 8100–8300 allow redistribution across valuation date.' }
    'Operating cash reserve' = @{ Lo = 500; Hi = 900; Base = '600'; Why = 'Higher with covenants, seasonality and cash conversion demands; lower where liquid assets are available and weekly credit threshold is $500m.' }
    'Respiratory net working capital' = @{ Lo = @(-0.35, -0.15); Hi = @(-0.08, 0.04); Base = '-20% A-C/-5.5% D P10'; Why = 'More negative with customer advances and stronger seasonal collections; less negative with inventory ownership and weaker advance terms. September reclassified $127 after autumn shipments versus late-calendar negative model float and loss of advances in D.' }
    'Oncology net working capital' = @{ Lo = 0.03; Hi = 0.25; Base = '12% revenue'; Why = 'Higher with slow payer settlement, stock or partner receivables; lower with brief patient-specific inventory and large wholesaler payments. Prior launch comparator receivables/inventory differ sharply by commercialization structure.' }
    'Oncology capex' = @{ Lo = @(390, 450, 245, 255); Hi = @(740, 840, 520, 480); Base = 'A 525/625; B 365/340'; Why = 'Higher with additional dedicated buildings or localized capacity; lower with existing modular space and outsourced steps. Moderna historical build peaked at 1051; recent vaccine footprint stayed near 200.' }
    'Respiratory capex' = @{ Lo = @(142, 145, 45, 45); Hi = @(270, 300, 135, 120); Base = 'C 195/215; D 80/65'; Why = 'Higher with owned public-readiness equipment renewal; lower with partner filling or disposal. Latest cash PP&E 185 TTM, with D retaining a smaller footprint.' }
    'Depreciation and amortization' = @{ Lo = @(267, 315, 193, 169, 125, 98, 78, 32); Hi = @(374, 454, 315, 290, 231, 181, 157, 76); Base = 'A 310/380; B 255/215; C 175/140; D 115/50'; Why = 'Higher with short lives and more equipment in service; lower with longer useful lives and assets already depreciated. FY25/TTM D&A and filed useful-life ranges, with later net fixed balances checked.' }
    'Other investment A-C' = @{ Lo = 3; Hi = 55; Base = 'mature $5–20m'; Why = 'More reinvestment with bought commercial rights; less with internally funded or out-licensed growth. Disclosed purchased intangible and companion program rights indicate possible transaction scale.' }
    'Disposal proceeds D' = @{ Lo = 90; Hi = 420; Base = '280 cumulative'; Why = 'Higher where another producer buys completed assets with utilization; lower when facilities lack alternative use. Prior Novavax divestitures and Moderna facility balances indicate scale.' }
    'Sales milestone payable' = @{ Lo = 0; Hi = 250; Base = '0 separately; royalties in costs'; Why = 'Higher with signed lower Blackstone sales tiers and qualifying flu sales; lower if no tiers reached. Filing sets cumulative upper cap 750 and leaves tiers undisclosed; test partial payment in P4.' }
    'Patent contingency' = @{ Lo = 0; Hi = 1300; Base = 'A-C 0; D 1300'; Why = 'Higher with adverse qualifying appellate outcomes; lower if contract triggers fail. Executed Arbutus/Genevant sections 3.2–3.3 span $0–$1300m.' }
    'Credit commitment capacity' = @{ Lo = 0; Hi = 900; Base = '400; A/B actually draw 351/249'; Why = 'Higher upon satisfying approval and liquidity terms; lower where draw conditions or operating cash constraints bind. Executed Ares tranches 400 and 500.' }
    'Maturity note cash paydown' = @{ Lo = @(0, 0, 600, 2400); Hi = @(900, 1200, 2450, 3000); Base = 'A/B 0; C 1500; D 3000'; Why = 'Higher when coverage or funding reduces actual refinancing capacity; lower with profitable, demonstrably financeable business. Filed notes $3000m, conversion terms and modeled coverage bracket the replacement principal.' }
    'Term cash paydown' = @{ Lo = @(0, 0, 0, 50); Hi = @(250, 280, 300, 450); Base = 'A/B/C 0; D 200'; Why = 'Higher with lower secured borrowing base or weaker fixed-charge coverage; lower with validated operating collateral. Initial $600m principal and available liens bound the amounts.' }
    'Replacement credit spreads' = @{ Lo = @(-0.019, -0.018); Hi = @(0.025, 0.030); Base = 'stack by case, term 8.0–9.5%, notes 7.25–8.25% where refi used'; Why = 'Higher when coverage disappoints and secured debt commands a premium; lower after recurring positive cash and expansion of possible lenders. Existing Ares amended margin and current benchmark rate anchor rates.' }
    'Cash tax floor' = @{ Lo = 8; Hi = 40; Base = 'mature 20 A/B; 15 C; 10 D'; Why = 'Higher with non-US profits or minimum local tax; lower with operating losses in separate entities and NOL availability. FY25 consolidated cash taxes 26 and 9M26 provision 33.' }
    'Federal NOL available' = @{ Lo = @(4100, 0.50); Hi = @(6080, 1.00); Base = '5200 opening; 75% eligible new losses'; Why = 'Higher with more US-originated and deductible expenditure; lower with foreign or timing differences, limited loss use. FY25 filing reports 4100m before subsequent losses and IRS limit on use remains fixed.' }
    'Federal credit available' = @{ Lo = 0; Hi = 111; Base = '75'; Why = 'Higher with eligible vintages and taxable income before expiry; lower with expired credits or delayed domestic taxable income. Filed disclosed federal credits $111m.' }
    'Other normalized income tax rate' = @{ Lo = 0.02; Hi = 0.07; Base = '4%'; Why = 'Higher with earnings in higher-tax states or foreign jurisdictions; lower with income concentrated in a small number of US entities. Federal 21% held statutory.' }
    'Perpetual nominal growth' = @{ Lo = 0.015; Hi = 0.035; Base = '2.5%'; Why = 'Higher with sustainable nominal healthcare and population growth; lower with adult demography or lasting real price compression. Prior CBO inflation and mid-2030s growth outlook, with real company share roughly stable.' }
    'Distress cash' = @{ Lo = 500; Hi = 1100; Base = '600'; Why = 'Higher with earlier wind-down before liquidation and lower with prolonged cash losses. Use Ares cash requirements and reported burn as anchors.' }
    'Distress sale proceeds' = @{ Lo = 450; Hi = 1900; Base = '900'; Why = 'Higher with competitive bids for facilities and rights; lower with weak buyer universe or stranded assets. Prior Dendreon gross asset sale 495 and September owned facility costs anchor scale.' }
    'Distress net working realizations' = @{ Lo = 30; Hi = 350; Base = '200'; Why = 'Higher with collectible public and commercial receivables and transferable inventory; lower when claims outrank them. September balance sheet and seasonal receivable pattern anchor scale.' }
    'Distress priority and wind-down claims' = @{ Lo = 175; Hi = 400; Base = '250'; Why = 'Higher with remaining staff and facility exits; lower with short sale process and contract transfers. FY24 $238m exit charge and a larger potential wind-down inform judgment.' }
    'Distress patent claim' = @{ Lo = 0; Hi = 1300; Base = '1300'; Why = 'Higher with qualifying adverse court outcome; lower otherwise. Executed contract supplies endpoints.' }
    'Probability A versus B' = @{ Lo = -0.10; Hi = 0.10; Base = 'A .30, B .35'; Why = 'More A with distinct positive scalable lung evidence; less A with narrower, delayed or failed independent lung efficacy. Prior melanoma Phase 3 established, lung unreported, each direct transfer preserves total probability.' }
    'Probability melanoma franchise versus refocus' = @{ Lo = -0.10; Hi = 0.10; Base = 'B .35, C .20'; Why = 'More B with reimbursed repeat adoption; less B with regulatory, payer or workflow access failure. Prior favorable RFS and low absolute screening conversion bound shifts between adjacent causes.' }
    'Probability procurement erosion versus refocus' = @{ Lo = -0.05; Hi = 0.10; Base = 'D .10, C .20'; Why = 'More D with key bids awarded to competitors; less with firms retaining recurring orders and onshore advantages. Prior finite agreement and competitive tenders with replacement awards possible.' }
    'Probability distress versus erosion' = @{ Lo = -0.03; Hi = 0.03; Base = 'E .05, D .10'; Why = 'More E with documented covenant, litigation or funding impairment; less with enforceable acceptance or non-dilutive cover. Filed liquidity versus maturities makes creditor impairment a remote path.' }
}

function Set-Path($Array, [int]$Start, [decimal]$At5, [decimal]$At10) {
    $startValue = [decimal]$Array[$Start - 1]
    for ($period = $Start + 1; $period -le 10; $period++) {
        if ($period -le 5) {
            $Array[$period - 1] = $startValue + ($At5 - $startValue) * ($period - $Start) / (5 - $Start)
        } else {
            $Array[$period - 1] = $At5 + ($At10 - $At5) * ($period - 5) / 5
        }
    }
}

function Set-ScaledPath($Array, [decimal]$At5, [decimal]$At10, [int]$Start = 1) {
    $p5Scale = $At5 / [decimal]$Array[4]
    $p10Scale = $At10 / [decimal]$Array[9]
    for ($p = $Start; $p -le 10; $p++) {
        if ($p -le 5) { $factor = $p5Scale }
        else { $factor = $p5Scale + ($p10Scale - $p5Scale) * ($p - 5) / 5 }
        $Array[$p - 1] = [decimal]$Array[$p - 1] * $factor
    }
}

function Set-CasePaths($Ids, [string]$Field, $Bounds) {
    for ($i = 0; $i -lt $Ids.Count; $i++) {
        # Account for the model's common first-year expense/capex stub.
        $array = $cases[$Ids[$i]][$Field]
        $modelAt2 = [decimal]$array[1]
        Set-ScaledPath $array $Bounds[2 * $i] $Bounds[2 * $i + 1] 2
        $array[1] = ([decimal]$array[1] + $modelAt2) / 2
    }
}

# The source DCF stays intact. Inject input overrides before any derived inputs
# and expose the original annual and terminal valuation objects for comparisons.
$hook = 'function Get-DiscountDenominator'
$report = '[pscustomobject][ordered]@{' + [Environment]::NewLine + '    DiscountRate'
$reportStart = $model.IndexOf($report)
if ($reportStart -lt 0) {
    $report = '[pscustomobject][ordered]@{' + "`n" + '    DiscountRate'
    $reportStart = $model.IndexOf($report)
}
if ($reportStart -lt 0 -or !$model.Contains($hook)) { throw 'DCF source structure changed.' }
$model = $model.Substring(0, $reportStart)
$override = @'
$baseCorePrice = $core.Price.Clone()
$baseErosionPrice = $erosion.Price.Clone()
$baseOncologyPrice = $intismeranNetPrice
$loanCapacity = $firstDrawLimit
$milestone = [decimal]0
if ($Perturbation) { . $Perturbation }
'@
$model = $model.Replace($hook, $override + "`n`n" + $hook)
# Hold dollar cost constant for a price-only test. For the prospective revised
# vaccine price path, evidence can separately identify the variable royalty share.
$model = $model.Replace('$respProfit = $respRevenue * [decimal]$respiratory.GM[$index]', @'
        $basePrices = $baseCorePrice
        if ($Id -eq 'D') { $basePrices = $baseErosionPrice }
        $baseRespRevenue = [decimal]$respiratory.Doses[$index] * [decimal]$basePrices[$index] + $otherRevenue
        $respProfit = $respRevenue - $baseRespRevenue * (1 - [decimal]$respiratory.GM[$index])
'@.Trim())
$model = $model.Replace('$melanomaRevenue * [decimal]$melanomaMargin[$index] + $lungRevenue * [decimal]$lungMargin[$index]', @'
$oncologyRevenue - ($melanomaRevenue * (1 - [decimal]$melanomaMargin[$index]) + $lungRevenue * (1 - [decimal]$lungMargin[$index])) * $baseOncologyPrice / $intismeranNetPrice
'@.Trim())
$model = $model.Replace('$firstDrawLimit - $drawn,', '$loanCapacity - $drawn,')
$model = $model.Replace('$ebit = $gross - $rd - $sga', @'
$ebit = $gross - $rd - $sga
        if ($period -eq 4) { $gross -= $milestone; $ebit -= $milestone }
'@.Trim())
$footer = @'
$weighted = [decimal]0
$probability = [decimal]$recovery.Probability
$valuations = [ordered]@{}
foreach ($id in $cases.Keys) {
    $valuation = Get-CaseValue $id $discountRate $false $false
    $weight = [decimal]$cases[$id].Probability
    $probability += $weight
    $weighted += $valuation.Value * $weight
    $valuations[$id] = [pscustomobject]@{ Probability = $weight; Valuation = $valuation }
    if ($GetSensitivities) {
        $valuations[$id] | Add-Member NoteProperty Down (Get-CaseValue $id ($discountRate - [decimal]0.01) $false $false).Value
        $valuations[$id] | Add-Member NoteProperty Up (Get-CaseValue $id ($discountRate + [decimal]0.01) $false $false).Value
        $valuations[$id] | Add-Member NoteProperty NoNew (Get-CaseValue $id $discountRate $true $false).Value
        $valuations[$id] | Add-Member NoteProperty Hold (Get-CaseValue $id $discountRate $false $true).Value
    }
}
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to one.' }
$recoveryAssets = $recovery.Cash + $recovery.SaleableAssets + $recovery.NetWorkingRealizations
$recoveryClaims = $termPrincipal + $convertPrincipal + $recovery.PriorityAndWindDownClaims + $recovery.LitigationClaim
$rawRecovery = ($recoveryAssets - $recoveryClaims) / (Get-DiscountDenominator $discountRate $recovery.Period) / $shares
$recoveryValue = [math]::Max([decimal]0, $rawRecovery)
$valuations['E'] = [pscustomobject]@{
    Probability = $recovery.Probability
    Valuation = [pscustomobject]@{ Unfloored = $rawRecovery; Value = $recoveryValue }
}
$weighted += $recoveryValue * $recovery.Probability
[pscustomobject]@{ Weighted = $weighted; Outcomes = $valuations; Excess = $excessAssets; R = $discountRate }
'@
$engine = [scriptblock]::Create($model + "`n" + $footer)

function Update-Assumption($Name, $Value) {
    switch ($Name) {
        'Respiratory net pricing' {
            $firstElevenMonthsVaccinePrice = [decimal]$Value[0]
            foreach ($resp in @($core, $erosion)) {
                $resp.Price[1] = [decimal]$Value[0]
                Set-Path $resp.Price 2 $Value[0] $Value[1]
            }
        }
        'Respiratory volume A-C' { Set-ScaledPath $core.Doses $Value[0] $Value[1] 2 }
        'Respiratory volume D' { Set-ScaledPath $erosion.Doses $Value[0] $Value[1] 2 }
        'Respiratory gross cost' {
            for ($i = 1; $i -lt 10; $i++) {
                $core.GM[$i] = [decimal]$core.GM[$i] + [decimal]$Value[0]
                $erosion.GM[$i] = [decimal]$erosion.GM[$i] + [decimal]$Value[1]
            }
        }
        'Intismeran net price' { $intismeranNetPrice = [decimal]$Value }
        'Melanoma delivered courses' { Set-ScaledPath $melanomaCourses $Value[0] $Value[1] }
        'Lung delivered courses' { Set-ScaledPath $lungCourses $Value[0] $Value[1] 5 }
        'Intismeran manufacturing cost' {
            for ($i = 0; $i -lt 10; $i++) {
                $change = [decimal]$Value[0] + ([decimal]$Value[1] - [decimal]$Value[0]) * $i / 9
                $melanomaMargin[$i] = [decimal]$melanomaMargin[$i] + $change
                if ($i -ge 4) { $lungMargin[$i] = [decimal]$lungMargin[$i] + $change }
            }
        }
        'R&D in oncology outcomes' { Set-CasePaths @('A','B') RD $Value }
        'R&D in respiratory outcomes' { Set-CasePaths @('C','D') RD $Value }
        'SG&A in oncology outcomes' { Set-CasePaths @('A','B') SGA $Value }
        'SG&A in respiratory outcomes' { Set-CasePaths @('C','D') SGA $Value }
        'Readiness and other revenue' {
            Set-ScaledPath $core.OtherRevenue $Value[0] $Value[1] 2
            Set-ScaledPath $erosion.OtherRevenue $Value[2] $Value[3] 2
        }
        'Period-1 R&D' { $firstElevenMonthsRD = [decimal]$Value }
        'Period-1 SG&A' { $firstElevenMonthsSGA = [decimal]$Value }
        'Period-1 respiratory volume' { $firstElevenMonthsVaccineDoses = [decimal]$Value }
        'Period-1 respiratory cost' { $firstElevenMonthsVaccineCost = [decimal]$Value }
        'Oct-Nov cash costs and collections' { $priorStubWorkingCapitalRelease = [decimal]$Value + 611 }
        'Operating cash reserve' { $operatingCash = [decimal]$Value }
        'Respiratory net working capital' {
            Set-Path $core.Nwc 1 (($core.Nwc[4] + $Value[0]) / 2) $Value[0]
            Set-Path $erosion.Nwc 1 (($erosion.Nwc[4] + $Value[1]) / 2) $Value[1]
        }
        'Oncology net working capital' { $oncologyNetWorkingCapitalRate = [decimal]$Value }
        'Oncology capex' { Set-CasePaths @('A','B') Capex $Value }
        'Respiratory capex' { Set-CasePaths @('C','D') Capex $Value }
        'Depreciation and amortization' { Set-CasePaths @('A','B','C','D') DA $Value }
        'Other investment A-C' {
            foreach ($id in @('A','B','C')) {
                Set-ScaledPath $cases[$id].OtherInvestment $cases[$id].OtherInvestment[4] $Value 6
            }
        }
        'Disposal proceeds D' {
            foreach ($i in @(2,4,6)) {
                $cases.D.OtherInvestment[$i] = [decimal]$cases.D.OtherInvestment[$i] * [decimal]$Value / 280
            }
        }
        'Sales milestone payable' { $milestone = [decimal]$Value }
        'Patent contingency' { foreach ($id in $cases.Keys) { $cases[$id].Claim = [decimal]$Value } }
        'Credit commitment capacity' { $loanCapacity = [decimal]$Value }
        'Maturity note cash paydown' {
            $i = 0
            foreach ($id in $cases.Keys) { $cases[$id].NotePaydown = [decimal]$Value[$i]; $i++ }
        }
        'Term cash paydown' {
            $i = 0
            foreach ($id in $cases.Keys) { $cases[$id].TermPaydown = [decimal]$Value[$i]; $i++ }
        }
        'Replacement credit spreads' {
            foreach ($id in $cases.Keys) {
                $cases[$id].RefiTermRate = [decimal]$cases[$id].RefiTermRate + [decimal]$Value[0]
                $cases[$id].RefiNoteRate = [decimal]$cases[$id].RefiNoteRate + [decimal]$Value[1]
            }
        }
        'Cash tax floor' {
            foreach ($id in $cases.Keys) {
                Set-Path $cases[$id].TaxFloor 1 (($cases[$id].TaxFloor[4] + $Value) / 2) $Value
            }
        }
        'Federal NOL available' { $startNol = [decimal]$Value[0]; $lossCreationShare = [decimal]$Value[1] }
        'Federal credit available' { $startFederalCredits = [decimal]$Value }
        'Other normalized income tax rate' { $otherTaxRate = [decimal]$Value }
        'Perpetual nominal growth' { $terminalGrowth = [decimal]$Value }
        'Distress cash' { $recovery.Cash = [decimal]$Value }
        'Distress sale proceeds' { $recovery.SaleableAssets = [decimal]$Value }
        'Distress net working realizations' { $recovery.NetWorkingRealizations = [decimal]$Value }
        'Distress priority and wind-down claims' { $recovery.PriorityAndWindDownClaims = [decimal]$Value }
        'Distress patent claim' { $recovery.LitigationClaim = [decimal]$Value }
        'Probability A versus B' { $cases.A.Probability += [decimal]$Value; $cases.B.Probability -= [decimal]$Value }
        'Probability melanoma franchise versus refocus' { $cases.B.Probability += [decimal]$Value; $cases.C.Probability -= [decimal]$Value }
        'Probability procurement erosion versus refocus' { $cases.D.Probability += [decimal]$Value; $cases.C.Probability -= [decimal]$Value }
        'Probability distress versus erosion' { $recovery.Probability += [decimal]$Value; $cases.D.Probability -= [decimal]$Value }
        default { throw "Unknown assumption: $Name" }
    }
}

if ($Schedules) {
    & {
        $GetSensitivities = $true
        $Perturbation = $Revision
        & $engine
    }
    return
}

$results = foreach ($name in $tests.Keys) {
    $test = $tests[$name]
    $values = foreach ($value in @($test.Lo, $test.Hi)) {
        $Perturbation = { . ${function:Update-Assumption} $name $value }
        (& $engine).Weighted
    }
    [pscustomobject]@{
        Assumption = $name; Base = $test.Base; Lower = $test.Lo -join '/'; Upper = $test.Hi -join '/'
        ValueLow = $values[0]; ValueHigh = $values[1]
        Span = [math]::Abs($values[1] - $values[0]); EvidenceTests = $test.Why
    }
}
$results | Sort-Object Span -Descending
